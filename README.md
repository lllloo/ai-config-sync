# ai-config-sync

讓多台裝置的 AI 工具（Claude Code／Codex／Gemini・Antigravity）全域設定維持同一個方向的公開 Git repo。

**repo 寫的是每台機器都必須有的東西，不做檔案複製。** AI 檢查本機有沒有：沒有的建議補上，本機多出來的只列出、不干涉。每一項由你決定要不要改。repo 內唯一的程式是 commit 前的機密掃描 `check.js`（Node 內建模組、零相依）。

## 運作方式

```
repo：instructions/（全域指示）、claude/（statusline）、antigravity/（statusline）、POLICY.md（定義與用意）
        │
        ▼  AI 唯讀檢查本機 ~/.claude ~/.codex ~/.gemini：repo 的每一項，本機有沒有
        │
        ├─ 沒有 → 建議改本機，換成 repo 的內容（舊版改寫則配對替換）
        └─ 本機多出來的 → 僅供參考（分標 repo 曾有／本機獨有），你點名才加進 repo 或從本機移除
        │
        ▼  你確認後才動手
```

## 快速開始

在本 repo 開 Claude Code／Codex／Antigravity，說「檢查」或「同步」。AI 依 `AGENTS.md` 的流程列出修改意見，你逐項確認（或說「照建議」）後才會寫入。

新裝置：

```bash
git clone <your-repo-url>
cd <your-repo>
# 開 AI 工具，說「檢查」
```

## 檔案

| 路徑 | 說明 |
|------|------|
| `POLICY.md` | 標準的定義：檢查哪些對象、怎樣算「有」、每項的用意 |
| `instructions/common.md` | 所有工具共用的全域指示，只寫這一份；內容本身就是標準 |
| `instructions/<工具>.md` | 單一工具專屬的全域指示（目前只有 `claude.md`） |
| `claude/`（無點） | Claude Code 的 `statusline.sh`：本機檔案內容要相同 |
| `antigravity/` | Antigravity CLI 的 `statusline.sh`：本機檔案內容要相同 |
| `check.js` | 機密掃描：`node check.js`，exit 2 表示有不該公開的內容 |
| `AGENTS.md` | 給 AI 的檢查流程與守則 |
| `.claude/`（有點） | 本 repo 自身的 Claude Code 設定，與來源無關 |

## 涵蓋範圍

| 項目 | Claude Code<br>`~/.claude/` | Codex<br>`~/.codex/`（跟隨 `CODEX_HOME`） | Gemini／Antigravity<br>`~/.gemini/` |
|------|------|------|------|
| 全域指示 | `CLAUDE.md` | `AGENTS.md` | `GEMINI.md` |
| 主設定檔 | —（`settings.json` 各裝置自行設定） | `config.toml`（只看 `POLICY.md` 列的四項，不放進 repo） | — |
| Statusline | `statusline.sh` | — | `antigravity-cli/statusline.sh` |

全域指示不為每個工具各存一份：一條規則一個 `##` 區塊，本機指示檔 = 標題 + `instructions/common.md` 的區塊 + 該工具專屬檔的區塊；檢查只看每個區塊有沒有原文出現在本機。要支援新工具（如 opencode、pi），照 `POLICY.md` 第 1 節「新增工具」查過官方文件後，在工具表加一列。

**不在範圍**：`~/.claude.json`、`~/.claude/settings.json`、MCP server 定義、Skills（見 [lllloo/skills](https://github.com/lllloo/skills)）、Agents、Commands。細節見 `POLICY.md`。

## 安全

repo 公開，寫進來的一切 push 後即公開可見。commit 前先跑 `node check.js`，擋 token、私鑰、家目錄路徑與禁入檔名；它只認得已知樣式，所以 AI 仍會依 `POLICY.md`「repo 內容的安全底線」讀過新增內容，push 前需你明確同意。別把 token、私鑰、家目錄路徑或 `config.toml` 放進 repo。

## Fork

內容是作者的個人設定。Fork 後把 `instructions/`、`claude/`、`antigravity/` 換成你要每台機器都有的內容，並更新 `POLICY.md` 的說明。
