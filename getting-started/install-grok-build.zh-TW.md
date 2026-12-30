# 在 Grok Build 中用 Muggle Test 檢查網頁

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

如果後來才安裝 Grok Build，請執行 `muggle host install --host grok-build` 並重新啟動 Grok Build。在終端機中驗證連線。

```bash
grok mcp list
grok mcp doctor muggle
```

確認列表中有 `muggle: muggle serve` 且連線正常。Grok Build 按需從 MCP 伺服器載入技能，不提供 Muggle 防護鉤子。

## 首次執行前

1. 啟動應用程式，在AI 代理程式中開啟專案資料夾。確認本機能開啟網頁。如果沒有應用程式，可以[試用範例專案](getting-started/hands-on-workshop.md)。
2. 按瀏覽器提示登入 Muggle。如果應用程式本身也要求登入，請使用[單獨的測試帳號](how-to/testing-login-wall.md)。不要在提示中填寫密碼。
3. 確認專案和網址，檢視發佈結果、螢幕截圖和提取要求的[偏好設定](local-testing/preferences.md)。要在終端機中設定偏好，請執行 `muggle init`。可以稍後再新增 CI 檢查。
4. 瀏覽器在本機執行，模型呼叫預設消耗 Muggle AI 額度。執行前請檢視[模型選項](local-testing/model-sources.md)。

## 首次測試

把網址和標題換成你網頁上的實際內容，然後在AI 代理程式中傳送請求。

```
請用 muggle-test-feature-local 開啟 http://localhost:3000 並確認標題「Welcome」可見。顯示測試結果和螢幕截圖，保持程式碼不變。
```

開啟執行結果，在最後一張螢幕截圖中尋找「Welcome」。如果網頁未開啟，請[檢查網址和連接埠](troubleshooting/site-not-reachable.md)。如果文字不同，請檢視第一處與預期不符的步驟，確認預期文字後再試。

指令碼就緒後，請AI 代理程式**重播同一個已儲存的測試案例**。比較兩次螢幕截圖。修改應用程式後可以再次執行同一項檢查。

## 檢查改動或請求開發

如果已有改動，用 `muggle-test` 檢查受影響的流程。需要修改程式碼時，用 `muggle-do` 描述預期結果並[請求開發](concepts/how-muggle-do-works.md)。如果收到設計提取要求，請先審查，確認後合並以批準開發。單元測試後會建立實現程式碼的提取要求。請等待瀏覽器檢查完成，再檢視步驟和螢幕截圖。

## 手動註冊和解除安裝

如果自動註冊失敗，請執行 `muggle host print --host grok-build`。確認沒有重複條目後，將下表新增到 `~/.grok/config.toml` 或 `$GROK_HOME/config.toml`。重新啟動並再次檢查連線。

```toml
[mcp_servers.muggle]
command = "muggle"
args = ["serve"]
env = { MUGGLE_MCP_HOST = "grok-build" }
```

要移除註冊資訊，請執行 `muggle host uninstall --host grok-build`。

[檢視AI 代理程式技能](local-testing/skills.md) · [排解設定問題](troubleshooting/common-issues.md)
