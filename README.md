# ai-config-sync

讓多台裝置的 AI 工具（Claude Code／Codex／Gemini・Antigravity）設定看得出哪裡不一樣的公開 Git repo。

**repo 放一份推薦列表，不做檔案複製。** AI 檢查本機：列表上的每一項有沒有，以及本機有哪些設定不在列表上。每一項由你決定要不要改。repo 內唯一的程式是 commit 前的機密掃描 `check.js`（Node 內建模組、零相依）。

## 運作方式

```
repo：RECOMMENDED.md（推薦列表）、instructions/（全域指示）、claude/ antigravity/（statusline）
        │
        ▼  AI 唯讀檢查本機 ~/.claude ~/.codex ~/.gemini
        │
        ├─ 列表有、本機沒有 → 列出，你決定補上本機、從列表刪掉，或不動
        └─ 本機有、列表沒有 → 列出，你決定加進列表、從本機移除，或不動
        │
        ▼  你確認後才動手
```

列表是推薦版本，不要求每台機器 100% 相同。不需要的項目，從列表刪掉那一列即可。

## 快速開始

在本 repo 開 Claude Code／Codex／Antigravity，說「檢查」或「同步」。AI 依 `AGENTS.md` 的流程回報，你逐項確認後才會寫入。新裝置 clone 後做法相同。

## 檔案

| 路徑 | 說明 |
|------|------|
| `RECOMMENDED.md` | 推薦列表：一列一個項目，依工具分節 |
| `POLICY.md` | 各類項目怎樣算「有」、哪些東西不進列表、每項的用意 |
| `instructions/common.md` | 所有工具共用的全域指示，只寫這一份 |
| `instructions/<工具>.md` | 單一工具專屬的全域指示（目前只有 `claude.md`） |
| `claude/`（無點） | Claude Code 的 `statusline.sh` 來源 |
| `antigravity/` | Antigravity CLI 的 `statusline.sh` 來源 |
| `check.js` | 機密掃描：`node check.js`，exit 2 表示有不該進 repo 的內容 |
| `AGENTS.md` | 給 AI 的檢查流程與守則 |

## 涵蓋範圍

只收會改變 AI 行為或能力的設定：三個工具的權限與功能開關、plugin、marketplace、skill 名稱、全域指示，另加自寫的 statusline。完整項目見 `RECOMMENDED.md`。

全域指示不為每個工具各存一份：一條規則一個 `##` 區塊，本機指示檔 = 標題 + `instructions/common.md` 的區塊 + 該工具專屬檔的區塊。

**不進列表**：外觀與操作手感（主題、快捷鍵等）、模型選擇、與工具預設值相同的設定、憑證與帳號（`~/.claude.json` 與各工具憑證檔不讀不寫）、機器狀態（專案記錄、信任路徑、快取）、工具自行寫入的 hook 與 marketplace 副本、會自行變動的設定、帳號雲端同步的 skill／plugin。細節見 `POLICY.md` 第 5 節。

## 安全

repo 公開，寫進來的一切 push 後即公開可見，包含列表上的設定名稱與開關值。commit 前跑 `node check.js`，擋 token、私鑰、家目錄路徑與禁入檔名；它只認得已知樣式，所以 AI 仍會讀過新增內容，push 前需你明確同意。

## Fork

內容是作者的個人設定。Fork 後把 `RECOMMENDED.md`、`instructions/`、`claude/`、`antigravity/` 換成你自己的內容。
