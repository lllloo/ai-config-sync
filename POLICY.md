# 設定方針

各裝置 AI 工具全域設定的標準。AI 依本檔檢查本機、提出修改意見（流程見 `AGENTS.md`）。

**repo 裡寫的就是每台機器都必須有的東西。** 檢查只問一件事：repo 列的每一項，本機有沒有。

| 對象 | repo 來源 | 「有」的定義 |
|------|-----------|--------------|
| 全域指示 | `instructions/` | 每個 `##` 區塊的原文出現在本機指示檔 |
| Claude statusline | `claude/statusline.sh` | 本機檔案內容相同 |
| Antigravity statusline | `antigravity/statusline.sh` | 本機檔案內容相同 |
| Codex `config.toml` | 本檔第 4 節的表 | 表列的每個值本機都有 |

- **沒有 → 建議改本機**，換成 repo 的內容（若本機留有 repo 改寫前的舊版，配對建議替換）。沒有判斷空間，也不分必要或建議。本機連該工具主目錄都不存在時除外——先確認該機是否有用該工具。
- **本機多出來的不算違規**，另列一份「僅供參考」清單（標註是否 repo 曾有、後來移除）、不附建議；由你決定要加進 repo、從本機移除或保留不動。
- **不想要求每台機器都有的東西，就不要放進 repo。**
- 要改內容就改 repo，再把各機器換過去；不在本機各自微調。

## 1. 全域指示

**專案只寫一份**，不為每個工具各存一個成品檔：

| 來源 | 內容 |
|------|------|
| `instructions/common.md` | 所有工具共用的規則 |
| `instructions/<工具>.md` | 只對該工具有意義的規則；沒有專屬規則就不建檔 |

| 工具 | 本機指示檔 | 組法 `<工具名>` | 專屬檔 |
|------|------------|----------------|--------|
| Claude Code | `~/.claude/CLAUDE.md` | `Claude Code` | `instructions/claude.md` |
| Codex | `$CODEX_HOME/AGENTS.md`（未設定時 `~/.codex/AGENTS.md`） | `Codex` | — |
| Gemini／Antigravity | `~/.gemini/GEMINI.md` | `Antigravity` | — |

**組法固定**，讓每台機器組出來的結果相同：

```
# 全域 <工具名> 指示

此檔案定義所有專案通用的全域規則與慣例。

<common.md 的所有 ## 節，依原順序、原文>

<專屬檔的所有 ## 節，依原順序、原文>（若有）
```

來源檔開頭的 HTML 註解不帶進本機。

**一條規則 = 一個 `##` 區塊**（標題加底下的內文，到下一個非 code block 內的 `##` 之前）。來源檔就是一串這樣的區塊。

**檢查只看一件事：來源的每個區塊，有沒有原文出現在本機指示檔裡**（比對時忽略區塊首尾空行，檔頭引言不納入比對，新建或重組時依上列組法產生）。

- 來源的每個區塊本機都要有，文字一字不差。缺少或文字不同都算「沒有」。
- **措辭要改就改來源**，再把各機器換成新原文；不在本機各自微調。
- **規則預設寫進 `common.md`**，用工具中立的說法；只有依賴某工具獨有功能的規則才進專屬檔，並在檔頭註解寫明為何不共用。
- 每個區塊自成一條規則、能單獨讀懂，不依賴前後區塊的順序。
- 區塊在本機的順序不檢查。
- 本機多出的區塊列入「僅供參考」。
- 全域規則一律寫進單一指示檔，不拆到 `~/.claude/rules/` 之類的分檔機制。

**新增工具**（如 opencode、pi）：在工具表加一列。動手前先查該工具的官方文件確認兩件事——全域指示檔的路徑，以及它會不會同時讀取其他工具的指示檔（會的話同一份規則被載入兩次，要先決定關掉哪一邊）。`common.md` 不用動。

## 2. Claude Code statusline

來源：`claude/statusline.sh`｜本機：`~/.claude/statusline.sh`

整檔內容相同才算「有」。用意：狀態列顯示模型（含 effort）、目錄、git 狀態、context 已使用百分比、5h／7d 已使用額度與重置倒數；只靠 bash 與 git。百分比一律顯示已使用量，與 Antigravity statusline 同向（Codex 內建狀態列顯示剩餘量，無法調整）。

- 沒有 bash 的平台無法照用，回報給使用者決定，不算違規。
- 要讓它生效，本機 `settings.json` 的 `statusLine` 須指向它（`bash ~/.claude/statusline.sh`）。`settings.json` 不在本專案範圍，這一步由使用者自行設定；檢查時不讀、不提報。

## 3. Antigravity statusline

來源：`antigravity/statusline.sh`｜本機：`~/.gemini/antigravity-cli/statusline.sh`

整檔內容相同才算「有」。用意：狀態列顯示模型（含 effort 縮寫）、目錄、git 分支與狀態、context 已使用百分比、Gemini／Claude quota 已使用百分比與重置倒數（與 Claude statusline 同向）；只靠 Python 3.10+ 標準函式庫與 git。

- 沒有 Python 3.10+ 的平台無法照用，回報給使用者決定，不算違規。
- 要讓它生效，本機 `~/.gemini/antigravity-cli/settings.json` 的 statusline 設定須指向它。`settings.json` 不在本專案範圍，這一步由使用者自行設定；檢查時不讀、不提報。

## 4. Codex `config.toml`

本機：`$CODEX_HOME/config.toml`（未設定時 `~/.codex/config.toml`）。**沒有來源檔、也不得放進 repo**——它可能含 provider／MCP 憑證與絕對家目錄路徑。只看下表，其餘內容不檢查、不列入「僅供參考」：

| 設定 | 必須有的值 | 用意 |
|------|------------|------|
| `personality` | `"pragmatic"` | 務實直接；預設不套用風格 |
| `web_search` | `"live"` | 即時搜尋；預設 `cached` 只查索引、不連外 |
| `features.memories` | `true` | 跨對話記憶；預設關閉 |
| `tui.status_line` | 含 `"model-with-reasoning"`、`"project-name"`、`"git-branch"`、`"five-hour-limit"`、`"weekly-limit"` | 預設只顯示模型與當前目錄；本機多顯示其他項目不算違規 |

修改時以官方 CLI 或逐鍵編輯，不整檔覆蓋。鍵名與預設值可能隨版本變動，對不上時查 [Codex config reference](https://learn.chatgpt.com/docs/config-file/config-reference)，不要憑印象改。

**先確認生效位置再檢查**：`CODEX_HOME` 可能只設在互動式 shell 的 rc 檔，AI 跑指令的 shell 不一定看得到。除了看環境變數，也要查 `~/.zshrc`、`~/.bashrc`、`~/.profile`（Windows 查使用者環境變數）有沒有設定。WSL 以 `CODEX_HOME` 指向 Windows 家目錄時，兩端共用一份 Codex 設定，`~/.codex` 不是生效位置。

## 5. 不在本專案範圍

AI 檢查時不必提報、也不要動：

- **`~/.claude.json`**：含 OAuth token 與專案歷史，不讀不寫。
- **`~/.claude/settings.json`**：權限、plugin、env、語言等皆由各裝置自行設定，不讀、不比對，也不放進 repo（它可能帶 `hooks`、憑證 helper、env 值與本機路徑）。
- **MCP server 定義**：各裝置以 `claude mcp add --scope user …`／`codex mcp add …` 自行維護。OAuth、headers、env 值、token 一律不得進 repo。
- **Skills**：自寫全域 skill 住在 [lllloo/skills](https://github.com/lllloo/skills)，各裝置以 `npx skills add lllloo/skills -g --skill <name>` 安裝、`npx skills update -g` 更新。本 repo 不記安裝清單。
- **Agents、Commands**：目前不要求各機一致。
- **Codex／Gemini 的其他設定檔**：裝置綁定，不比對。

## 6. repo 內容的安全底線

repo 公開，push 後即公開可見。任何寫進 repo 的內容不得含：

- token、API key、私鑰片段
- 絕對家目錄路徑或使用者名稱（含 Windows、macOS、Linux、WSL UNC 各種寫法）——一律寫成 `~/`
- `config.toml`、`~/.claude.json`、`settings.json` 的任何內容

**由 `node check.js` 機械把關**（exit 2 即不得 commit／push）。它擋得住 token、私鑰、家目錄路徑的已知樣式，以及誤放進 repo 的 `config.toml`／`.claude.json`／`settings.json` 與各工具憑證檔（`auth.json`、`oauth_creds.json` 等）的檔名，但擋不住沒見過的機密格式或貼進其他檔案的片段，所以 AI 仍須讀過 `git diff` 的新增內容。
