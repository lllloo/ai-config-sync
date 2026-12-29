# 設定方針

各裝置 AI 工具設定的檢查方式。推薦的項目列在 `RECOMMENDED.md`，本檔定義各類項目怎樣才算「有」、哪些東西不進列表，以及每項的用意。流程見 `AGENTS.md`。

**`RECOMMENDED.md` 是推薦版本，不是強制標準。** 檢查回答兩件事：列表的每一列本機有沒有，以及本機有哪些設定不在列表上。

| 項目類別 | 「有」的定義 |
|----------|--------------|
| 設定值 | 本機該鍵存在，且值與推薦值相同；推薦值寫「含 …」的，本機陣列包含所列元素即可 |
| Plugin | 本機有該項，且啟用／停用狀態與列表相同 |
| Marketplace、Skill | 本機有該名稱 |
| 全域指示 | 該 `##` 區塊的來源原文出現在本機指示檔（第 1 節） |
| 檔案 | 本機檔案內容與來源相同（第 2、3 節） |

- **沒有 → 只列出**本機現況（缺少，或現值是什麼），由使用者決定：補上本機、從列表刪掉那一列，或不動。本機連該工具主目錄都不存在時，先確認該機是否有用該工具。
- **本機多出來的 → 也列出**：列表涵蓋的位置裡，不在列表上、也不屬於第 5 節排除範圍的項目。由使用者決定加進列表、從本機移除，或不動。這一步是列表不與實際脫節的唯一保證，每次檢查都要做。
- **不需要的項目就從列表刪掉**；列表不記「哪台機器刻意不要」。
- 全域指示與 statusline 的內容要改就改來源檔，再把各機器換過去；不在本機各自微調。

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
- 本機多出的區塊列為「本機多出來的」。
- 全域規則一律寫進單一指示檔，不拆到 `~/.claude/rules/` 之類的分檔機制。

**新增工具**（如 opencode、pi）：在工具表加一列。動手前先查該工具的官方文件確認兩件事——全域指示檔的路徑，以及它會不會同時讀取其他工具的指示檔（會的話同一份規則被載入兩次，要先決定關掉哪一邊）。`common.md` 不用動。

## 2. Claude Code statusline

來源：`claude/statusline.sh`｜本機：`~/.claude/statusline.sh`

整檔內容相同才算「有」。用意：狀態列顯示模型（含 effort）、目錄、git 狀態、context 已使用百分比、5h／7d 已使用額度與重置倒數；只靠 bash 與 git。百分比一律顯示已使用量，與 Antigravity statusline 同向（Codex 內建狀態列顯示剩餘量，無法調整）。

- 沒有 bash 的平台無法照用，回報給使用者決定，不算違規。
- 要讓它生效，本機 `settings.json` 的 `statusLine` 須指向它；這一項另列在 `RECOMMENDED.md`。

## 3. Antigravity statusline

來源：`antigravity/statusline.sh`｜本機：`~/.gemini/antigravity-cli/statusline.sh`

整檔內容相同才算「有」。用意：狀態列顯示模型（含 effort 縮寫）、目錄、git 分支與狀態、context 已使用百分比、Gemini／Claude quota 已使用百分比與重置倒數（與 Claude statusline 同向）；只靠 Python 3.10+ 標準函式庫與 git。

- 沒有 Python 3.10+ 的平台無法照用，回報給使用者決定，不算違規。
- 要讓它生效，本機 `~/.gemini/antigravity-cli/settings.json` 的 `statusLine` 須指向它；這一項另列在 `RECOMMENDED.md`。

## 4. Codex `config.toml`

本機：`$CODEX_HOME/config.toml`（未設定時 `~/.codex/config.toml`）。**檔案本身不放進 repo**——它含絕對家目錄路徑，也可能含 provider／MCP 憑證；推薦的鍵與值逐列寫在 `RECOMMENDED.md`。

修改時以官方 CLI 或逐鍵編輯，不整檔覆蓋。鍵名與預設值可能隨版本變動，對不上時查 [Codex config reference](https://learn.chatgpt.com/docs/config-file/config-reference)，不要憑印象改。

**先確認生效位置再檢查**：`CODEX_HOME` 可能只設在互動式 shell 的 rc 檔，AI 跑指令的 shell 不一定看得到。除了看環境變數，也要查 `~/.zshrc`、`~/.bashrc`、`~/.profile`（Windows 查使用者環境變數）有沒有設定。WSL 以 `CODEX_HOME` 指向 Windows 家目錄時，兩端共用一份 Codex 設定，`~/.codex` 不是生效位置。

## 5. 不進列表的東西

**收錄判準：少了它，AI 的行為或能力會不一樣。** 權限、全域指示、plugin、skill、功能開關屬於這一類。下列項目檢查時不提報，也不列為本機多出來的：

- **外觀與操作手感**：主題、TUI 版面、內建狀態列的欄位與顏色、快捷鍵、編輯器、滑鼠行為、略過提示或警告的旗標。例外是自寫的 statusline 腳本（第 2、3 節）——本 repo 是它唯一有版控的來源，連同指向它的 `statusLine` 設定照常列入。
- **模型選擇**：各工具的 `model` 與推理強度。隨版本更替，各機器自行決定。
- **與工具預設值相同的設定**：不寫也是這個值，列了等於沒列；內建、會自動出現的項目（如官方 marketplace）與已棄用、不再有作用的鍵同理。預設值以官方文件為準，文件沒寫明的視為非預設、照常列入。

- **憑證與帳號**：`~/.claude.json`、`.credentials.json`、`auth.json`、`oauth_creds.json`、`google_accounts.json`、`antigravity-oauth-token`，以及登入方式的設定。**這些檔案不讀不寫。**
- **機器狀態**：專案記錄、信任路徑與信任工作區、「已看過」之類的旗標、hook 的信任雜湊、快取、歷史、備份檔。
- **工具自行寫入的項目**：例如 orca、herdr 安裝時掛上的 hook 與 `title` 指令，跟著該工具的安裝走，不逐條列；以及 Claude Code 加入 marketplace 時自動寫進 `settings.json` 的 `extraKnownMarketplaces`，內容與列表的 Marketplace 節重複。
- **會自行變動的設定**：Claude Code 的 `modelSettings`、`autoMode`。
- **帳號雲端同步的 skill／plugin**（`synced` 目錄的內容）：跟著帳號走。它們在 `settings.json` 的啟用／停用狀態仍屬設定，照常列入。
- **MCP server**：目前沒有使用者層級的定義。日後若有，只記名稱；OAuth、headers、env 值、token 一律不進 repo。
- **Agents、Commands**：目前沒有；日後若有，只記名稱。

Skill 只記名稱，內容不進 repo；自寫的全域 skill 住在 [lllloo/skills](https://github.com/lllloo/skills)。

某類東西該不該排除有疑問時，先列為本機多出來的，由使用者決定要加進列表還是補進本節。

## 6. repo 內容的安全底線

repo 公開，push 後即公開可見。列表寫出的設定名稱、plugin 與 skill 名稱、開關值也都會公開，加列之前先確認該項可以公開。任何寫進 repo 的內容不得含：

- token、API key、私鑰片段
- 絕對家目錄路徑或使用者名稱（含 Windows、macOS、Linux、WSL UNC 各種寫法）——一律寫成 `~/`
- 設定檔整檔（`config.toml`、`~/.claude.json`、`settings.json`）；列表只逐列記鍵名與非機密的值
- 看起來像憑證的 env 值——只記鍵名

**由 `node check.js` 機械把關**（exit 2 即不得 commit／push）。它擋得住 token、私鑰、家目錄路徑的已知樣式，以及誤放進 repo 的 `config.toml`／`.claude.json`／`settings.json` 與各工具憑證檔（`auth.json`、`oauth_creds.json` 等）的檔名，但擋不住沒見過的機密格式或貼進其他檔案的片段，所以 AI 仍須讀過 `git diff` 的新增內容。
