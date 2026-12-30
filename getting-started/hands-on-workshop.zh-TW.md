# 試用範例專案

無需修改程式碼就能檢查網站首頁。先比較兩次測試結果，再決定是否請AI 代理程式修改網頁並提交提取要求供你審查。

## 準備工作

在終端機中執行 `node --version` 確認 Node.js 版本為 22 或更高，再執行 `git --version` 檢查 Git。範例需要 [GitHub CLI](https://cli.github.com)。執行 `gh auth status` 檢查登入狀態，必要時用 `gh auth login` 登入。

## Install

按指南安裝並檢查連線，選擇 [Claude Code](getting-started/install-claude-code.md#install)、[Codex](getting-started/install-codex.md#install)、[Cursor](getting-started/install-cursor.md#install) 或[其他用戶端](getting-started/mcp-quickstart.md)。完成後回到本頁。

## 啟動範例

在終端機中執行以下指令。第一條會在你的 GitHub 帳號下建立分叉並下載副本。稍後可以在自己的分叉中提交提取要求。

```bash
gh repo fork multiplex-ai/company-website --clone
cd company-website
npm start
```

開啟終端機顯示的網址，通常是 `http://localhost:8000`。保持終端機執行，在AI 代理程式中開啟 `company-website` 資料夾。如果已有應用程式，按平時的方式啟動，把下文的網址和標題換成自己網頁的內容。已上線的公開網站可以[直接從控制臺檢查](getting-started/quickstart-running-tests.md)。

## 只檢查標題，不修改程式碼

確認所選專案、網址以及測試結果和提取要求的[發佈偏好](local-testing/preferences.md)。按提示登入 Muggle。本機測試的模型呼叫預設消耗 Muggle AI 額度。

在 Claude Code 中傳送以下請求。使用 Codex 時，把開頭的指令換成 `$muggle:muggle-test-feature-local`。使用 Cursor 時，以「請使用 muggle-test-feature-local」開頭。

```
/muggle:muggle-test-feature-local 開啟 http://localhost:8000 並檢查首頁標題是否為「Multiplex AI — Agentic AI for creators and teams.」。顯示最後一張螢幕截圖和結果，保持程式碼不變。
```

開啟結果，將螢幕截圖中可見的標題與預期文字比較。如果網站已更新，請確認應顯示的標題。指令碼就緒後，請AI 代理程式重播同一個已儲存的測試案例，檢查第二次執行是否到達相同頁面。

## 可選步驟：修改網頁並提交提取要求

確認啟動資訊指向你自己的分叉。在 Claude Code 中傳送以下請求。使用 Codex 時改用 `$muggle:muggle-do`，使用 Cursor 時以「請使用 muggle-do」開頭。

```
/muggle:muggle-do 把首頁標題改成「Multiplex AI workshop」。在真實瀏覽器中開啟 http://localhost:8000 驗證新標題，並在我的分叉中提交提取要求。
```

如果建立了設計提取要求，請先審查，認可方案後再合並。AI 代理程式會修改程式碼並執行單元測試。實現程式碼的提取要求會在瀏覽器驗收結束前建立。

## 檢視結果

在實現程式碼的提取要求中檢視操作步驟。確認最後一張螢幕截圖顯示 **Multiplex AI workshop**。原案例仍然檢查舊標題，請先更新預期文字。下次修改網頁後，重播更新後的案例。

## 排解問題

| 問題 | 下一步 |
| :--- | :--- |
| 連接埠 8000 已被占用 | 兩條請求都要使用 `npm start` 顯示的可用連接埠。 |
| 瀏覽器無法連線 | 保持伺服器執行，並在本機開啟終端機顯示的完整網址。 |
| 副本指向上游儲存庫 | 按 Ctrl+C 停止伺服器。在專案資料夾執行 `gh repo fork --remote`，重新啟動並確認目標。 |
| AI 代理程式找不到 Muggle | 重新啟動AI 代理程式並再次檢查安裝狀態。 |
| 執行提前停止 | 檢查第一處異常步驟和螢幕截圖。修正設定後重試一個案例。 |

[檢視更多任務](getting-started/what-you-can-do.md) · [了解 Muggle Do](concepts/how-muggle-do-works.md)
