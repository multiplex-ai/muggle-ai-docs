# 在 Windsurf 和其他 MCP 用戶端 中用 Muggle Test 檢查網頁

安裝 Muggle Works 後，在真實瀏覽器中檢查一個標題。你可以直接測試，無需修改程式碼。

## Install

在終端機中確認 Node.js 版本為 22 或更高。

```bash
node --version
```

在終端機中安裝。安裝程序會自動為檢測到的受支援用戶端註冊 Muggle。

```bash
npm install -g @muggleai/works
```

重新啟動用戶端，然後在終端機中執行兩項檢查。

```bash
muggle doctor
muggle host list
```

檢查瀏覽器執行器和登入狀態。如果缺少執行器，請執行 `muggle setup --force`。手動新增伺服器之前，先檢視用戶端列表。

如果 Windsurf 顯示已安裝，請在 MCP 設定中確認 `muggle` 伺服器已連線。如果尚未註冊，請執行 `muggle host install --host windsurf` 並重新啟動 Windsurf。

如果列表中沒有你的用戶端，請執行 `muggle host print`，按照[手動設定指南](mcp/mcp-installation.md)新增一次伺服器。重新啟動用戶端並確認能看到 Muggle 工具。沒有原生技能的用戶端也可以使用自然語言請求。

## 首次執行前

1. 啟動應用程式，在AI 代理程式中開啟專案資料夾。確認本機能開啟網頁。如果沒有應用程式，可以[試用範例專案](getting-started/hands-on-workshop.md)。
2. 按瀏覽器提示登入 Muggle。如果應用程式本身也要求登入，請使用[單獨的測試帳號](how-to/testing-login-wall.md)。不要在提示中填寫密碼。
3. 確認專案和網址，檢視發佈結果、螢幕截圖和提取要求的[偏好設定](local-testing/preferences.md)。要在終端機中設定偏好，請執行 `muggle init`。可以稍後再新增 CI 檢查。
4. 瀏覽器在本機執行，模型呼叫預設消耗 Muggle AI 額度。執行前請檢視[模型選項](local-testing/model-sources.md)。

## 首次測試

把網址和標題換成你網頁上的實際內容，然後在AI 代理程式中傳送請求。

```
請用 Muggle 開啟 http://localhost:3000 並確認標題「Welcome」可見。顯示測試結果和螢幕截圖，保持程式碼不變。
```

開啟執行結果，在最後一張螢幕截圖中尋找「Welcome」。如果網頁未開啟，請[檢查網址和連接埠](troubleshooting/site-not-reachable.md)。如果文字不同，請檢視第一處與預期不符的步驟，確認預期文字後再試。

指令碼就緒後，請AI 代理程式**重播同一個已儲存的測試案例**。比較兩次螢幕截圖。修改應用程式後可以再次執行同一項檢查。

已有改動時，描述受影響的流程，請 Muggle 重播對應的測試案例。[檢視更多任務](getting-started/what-you-can-do.md)。

[檢視AI 代理程式技能](local-testing/skills.md) · [排解設定問題](troubleshooting/common-issues.md)
