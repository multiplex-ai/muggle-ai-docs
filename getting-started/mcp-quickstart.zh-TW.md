# 用程式助理檢查本機應用程式

在能開啟應用程式的電腦上執行一項檢查。請先啟動應用程式，準備好 Node.js 22 以上版本和 Muggle AI 帳號。無須先改程式碼。

有公開網址？[在控制台開始](getting-started/quickstart-running-tests.md)。還沒有應用程式？[試用範例專案](getting-started/hands-on-workshop.md)。

## 選擇程式助理

只需選擇一份指南。如果已安裝 Muggle Works，直接檢查連線。

| 助理 | 檢查連線 |
| :--- | :--- |
| [Claude Code](getting-started/install-claude-code.md) | `/muggle:muggle-status` |
| [Codex](getting-started/install-codex.md) | `$muggle:muggle-status` |
| [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) | `muggle doctor` |
| [Windsurf 和其他 MCP 用戶端](getting-started/install-other-mcp-clients.md) | 請助理檢查 Muggle 連線。 |

## 執行第一項測試

1. 在瀏覽器中開啟應用程式，複製完整網址和連接埠。選一個看得到的標題，在助理中開啟專案資料夾。
2. 核對目標專案和[偏好設定](local-testing/preferences.md)，確認是否發佈結果或傳送到提取要求。依提示在瀏覽器中登入。即使瀏覽器在本機執行，[預設模型](local-testing/model-sources.md)也會使用 Muggle AI 額度。
3. 替換範例網址和標題，在助理中送出要求。

> 請用 Muggle 開啟 http://localhost:3000 ，檢查頁面上是否看得到「歡迎」標題。顯示結果和螢幕擷取畫面，不要修改程式碼。

檢查單一功能時，在要求前加上 Claude Code 的 `/muggle:muggle-test-feature-local` 或 Codex 的 `$muggle:muggle-test-feature-local`。

## 查看結果

在最後一張螢幕擷取畫面中確認標題。如果執行提前停止，查看第一個失敗步驟，核對連接埠或[測試帳號](how-to/testing-login-wall.md)。修改應用程式後，請助理重播已儲存的案例並比較畫面。

[連線說明](local-testing/setup.md) · [手動設定 MCP 和託管閘道](mcp/mcp-installation.md) · [更多範例](local-testing/examples.md)
