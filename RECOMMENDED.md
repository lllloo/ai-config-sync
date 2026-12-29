# 推薦列表

每台機器 AI 設定的推薦版本，一列一個項目。檢查時逐列回報本機「有／沒有」，並列出本機多出來的項目（流程見 `AGENTS.md`，各類項目怎樣算「有」見 `POLICY.md`）。

- **推薦，不是必須**：沒有的項目只列出，補不補由使用者決定。
- **不需要的就刪掉那一列**；想讓每台都看到的就加一列。
- 哪些東西不進列表，見 `POLICY.md` 第 5 節。

## Claude Code

### 設定

位置：`~/.claude/settings.json`

| 項目 | 推薦值 |
|------|--------|
| `language` | `繁體中文` |
| `model` | `fable` |
| `theme` | `dark` |
| `tui` | `fullscreen` |
| `autoUpdatesChannel` | `latest` |
| `remoteControlAtStartup` | `false` |
| `skipDangerousModePermissionPrompt` | `true` |
| `skipWorkflowUsageWarning` | `true` |
| `permissions.defaultMode` | `auto` |
| `permissions.deny` | 含 `Read(~/.ssh/**)` |
| `permissions.deny` | 含 `Bash(git push --force*)` |
| `permissions.deny` | 含 `Bash(git push -f*)` |
| `attribution` | `commit` 與 `pr` 為空字串、`sessionUrl` 為 `false` |
| `statusLine` | `type` 為 `command`、`command` 為 `bash ~/.claude/statusline.sh` |
| `env.CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS` | `1` |
| `env.CLAUDE_CODE_DISABLE_MOUSE_CLICKS` | `1` |
| `env.EDITOR` | `code --wait` |

### Plugin

位置：`~/.claude/settings.json` 的 `enabledPlugins`

| 項目 | 推薦值 |
|------|--------|
| `codex@openai-codex` | 啟用 |
| `eli5@claude-community` | 啟用 |
| `notion-workspace-plugin@notion-plugin-marketplace` | 啟用 |
| `pstack@cursor-plugins` | 啟用 |
| `bb@bb` | 啟用 |
| `better-icons@synced` | 停用 |
| `web-design-guidelines@synced` | 停用 |
| `ui-ux-pro-max@synced` | 停用 |

### Marketplace

位置：`~/.claude/plugins/known_marketplaces.json` 的鍵名

| 項目 | 來源 |
|------|------|
| `claude-plugins-official` | 內建 |
| `openai-codex` | GitHub `openai/codex-plugin-cc` |
| `notion-plugin-marketplace` | GitHub `makenotion/claude-code-notion-plugin` |
| `cursor-plugins` | GitHub `cursor/plugins` |
| `claude-community` | GitHub `anthropics/claude-plugins-community` |
| `bb` | GitHub `lllloo/bb` |
| `diagram-design` | — |

### Skill

位置：`~/.claude/skills/<名稱>` 存在

| 項目 |
|------|
| `closeout-doc` |
| `defuddle` |
| `herdr` |
| `orca-cli` |
| `orchestration` |
| `playwright-cli` |

### 快捷鍵

位置：`~/.claude/keybindings.json`

| 項目 | 推薦值 |
|------|--------|
| `Chat` 的 `ctrl+alt+g` | `command:orca-agent-view` |

### 全域指示

位置：`~/.claude/CLAUDE.md`｜來源：`instructions/common.md`、`instructions/claude.md`

| 項目 |
|------|
| `## 語言規範` |
| `## 回應風格` |
| `## 本地產出物：落點、開啟與連結` |
| `## 檢視低污染慣例（git）` |
| `## 輸出呈現：一律寫成本地檔案` |

### 檔案

| 項目 | 來源 |
|------|------|
| `~/.claude/statusline.sh` | `claude/statusline.sh` |

## Codex

位置以生效的 Codex 主目錄為準（見 `POLICY.md` 第 4 節），以下寫作 `~/.codex/`。

### 設定

位置：`~/.codex/config.toml`

| 項目 | 推薦值 |
|------|--------|
| `personality` | `"pragmatic"` |
| `web_search` | `"live"` |
| `model` | `"gpt-6.3-astra"` |
| `model_reasoning_effort` | `"high"` |
| `approval_policy` | `"never"` |
| `default_permissions` | `":danger-full-access"` |
| `tui.status_line` | 含 `"model-with-reasoning"`、`"project-name"`、`"git-branch"`、`"five-hour-limit"`、`"weekly-limit"`、`"permissions"` |
| `tui.status_line_use_colors` | `true` |
| `features.hooks` | `true` |
| `features.memories` | `true` |
| `features.goals` | `true` |
| `memories.generate_memories` | `true` |
| `memories.use_memories` | `true` |

### Plugin

位置：`~/.codex/config.toml` 的 `[plugins."<名稱>"]`，`enabled = true`

| 項目 |
|------|
| `browser-use@openai-bundled` |
| `browser@openai-bundled` |
| `chrome@openai-bundled` |
| `documents@openai-primary-runtime` |
| `github@openai-curated` |
| `google-drive@openai-curated` |
| `presentations@openai-primary-runtime` |
| `spreadsheets@openai-primary-runtime` |
| `diagram-design@diagram-design` |

### Marketplace

位置：`~/.codex/config.toml` 的 `[marketplaces.<名稱>]`

| 項目 | 來源 |
|------|------|
| `diagram-design` | git `https://github.com/cathrynlavery/diagram-design.git` |

### 全域指示

位置：`~/.codex/AGENTS.md`｜來源：`instructions/common.md`

| 項目 |
|------|
| `## 語言規範` |
| `## 回應風格` |
| `## 本地產出物：落點、開啟與連結` |
| `## 檢視低污染慣例（git）` |

## Gemini／Antigravity

### 設定

位置：`~/.gemini/antigravity-cli/settings.json`

| 項目 | 推薦值 |
|------|--------|
| `model` | `Gemini Helium (Medium)` |
| `statusLine` | `type` 為 `command`、`enabled` 為 `true`、`command` 指向 `~/.gemini/antigravity-cli/statusline.sh` |

### 全域指示

位置：`~/.gemini/GEMINI.md`｜來源：`instructions/common.md`

| 項目 |
|------|
| `## 語言規範` |
| `## 回應風格` |
| `## 本地產出物：落點、開啟與連結` |
| `## 檢視低污染慣例（git）` |

### 檔案

| 項目 | 來源 |
|------|------|
| `~/.gemini/antigravity-cli/statusline.sh` | `antigravity/statusline.sh` |
