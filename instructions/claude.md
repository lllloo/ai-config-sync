<!-- Claude Code 專屬的全域指示：Artifact 工具與 claude.ai 發佈只存在於 Claude Code。接在 instructions/common.md 各節之後。 -->

## 輸出呈現：一律寫成本地檔案

要給我看的頁面、圖表、報告**一律寫成本地檔案**——不論用哪個工具（`Artifact`、`claude-artifacts` 或 Claude Docs 等 MCP），都不發佈到 claude.ai。

**本規則管的是「發佈動作」，不是產出物的存放位置或命名。** 專案自身用途的本地產物資料夾（CI 產物、建置輸出）照常寫入，不在此規則射程內。

**例外只有一種**：我明確說「用 Artifact」「發佈到 claude.ai」或「要能分享給別人」。單純說「要連結」（指產出物的連結）不是例外。

落點、檔名、開啟與連結的規則見「本地產出物：落點、開啟與連結」節。
