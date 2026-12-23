#!/usr/bin/env node
'use strict';
// repo 公開前的最後一道機械防線：掃描 git 追蹤的檔案是否含機密或不該公開的內容。
// 唯讀、離線、零相依。只報「檔案:行號 + 分類」，不印命中的原值。
// 用法：node check.js　　exit 0 = 乾淨；exit 2 = 有命中，不得 commit／push。
// 這不是同步工具——比對本機設定仍由 AI 依 POLICY.md 判斷，不要把那部分加進來。

const { execFileSync } = require('node:child_process');
const fs = require('node:fs');
const path = require('node:path');

const ROOT = __dirname;

/** 不得放入 repo 的設定檔與憑證檔名（POLICY.md 第 4、5、6 節）。 */
const FORBIDDEN_FILE_RE = /(^|\/)(config\.toml|\.?claude\.json|settings(\.local)?\.json|oauth_creds\.json|\.credentials\.json|auth\.json|google_accounts\.json|antigravity-oauth-token)$/;

/** 逐行比對的樣式。regex 原始碼刻意寫成不會命中自己。 */
const LINE_RULES = [
  ['token', /\b(sk-ant-[\w-]{20,}|sk_(?:live|test)_[A-Za-z0-9]{20,}|sk-(?:proj|svcacct|admin)-[\w-]{20,}|sk-[A-Za-z0-9]{32,}|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_\w{30,}|glpat-[\w-]{20,}|npm_[A-Za-z0-9]{30,}|AKIA[0-9A-Z]{16}|xox[baprs]-[\w-]{10,}|xapp-[\w-]{10,}|AIza[\w-]{35}|eyJ[\w-]{10,}\.eyJ[\w-]{10,}\.)/],
  ['私鑰', /-{5}BEGIN [A-Z ]*PRIVATE KEY-{5}/],
  ['家目錄路徑', /(\/home\/|\/Users\/|[A-Za-z]:\\{1,2}Users\\{1,2})[A-Za-z0-9_][\w.-]*|\/root\/[A-Za-z0-9_.]/],
  ['家目錄路徑', /\\{2,4}wsl(\.localhost|\$)\\{1,2}[\w.-]+\\{1,2}(home\\{1,2}\w|root\\)/],
];

function scanLines(file, text) {
  const hits = [];
  text.split('\n').forEach((line, i) => {
    for (const [kind, re] of LINE_RULES) {
      if (re.test(line)) hits.push(`${file}:${i + 1}  ${kind}`);
    }
  });
  return hits;
}

function main() {
  const files = execFileSync('git', ['ls-files', '-co', '--exclude-standard', '-z'], { cwd: ROOT, encoding: 'utf8' })
    .split('\0').filter(Boolean); // -z：非 ASCII 路徑不被 git 轉義，否則會讀不到檔而漏掃
  const hits = [];
  for (const file of files) {
    if (FORBIDDEN_FILE_RE.test(file)) {
      hits.push(`${file}  不得放進 repo 的檔案`);
      continue;
    }
    const abs = path.join(ROOT, file);
    if (!fs.existsSync(abs)) continue; // 已刪除但尚未 commit
    const text = fs.readFileSync(abs, 'utf8');
    hits.push(...scanLines(file, text));
  }
  if (hits.length === 0) {
    console.log(`check: ${files.length} 個檔案，無命中`);
    return;
  }
  console.error(hits.join('\n'));
  console.error(`check: ${hits.length} 項命中，不得 commit／push`);
  process.exitCode = 2;
}

main();
