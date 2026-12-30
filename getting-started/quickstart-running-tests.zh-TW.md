# 執行一項網站測試

訪客開啟價格頁後能看到方案名稱嗎？第一次測試可以從這個問題著手，也可以在你的網站上選擇類似的唯讀操作。如果已收到測試連結，請[開啟報告](getting-started/open-a-report.md)，直接使用已儲存的測試。

## 開始之前

- 選擇你有權測試的網站。雲端瀏覽器需要能從網際網路存取的網址。如果使用 localhost、VPN 或內部網站，請在能存取網站的電腦上[於本機執行](getting-started/mcp-quickstart.md)。
- 掃描和執行測試會消耗 Token。請先在**Billing**中檢查專案擁有者的餘額。
- 保持登入保護開啟。先選擇公開網頁，或為受保護的網頁[設定測試帳戶](how-to/testing-login-wall.md)。

## 錄製一條使用者旅程並重播一個案例

1. [開啟網站設定](https://muggle-ai.com/muggleTestV0/dashboard/projects/create/website?quickStart=1)，依提示登入。核對網址後選擇**開始掃描**。如果進入完整設定流程，依提示選擇網站測試。公開網頁可以略過專案背景，留空登入資訊。已開始的掃描可以在[專案清單](https://muggle-ai.com/muggleTestV0/dashboard/projects)中找到。
2. 在**使用者旅程**中，核准一條開啟價格頁並檢查方案名稱的候選旅程。核准後會自動產生測試案例和指令碼。一條旅程可能產生多個案例。如果沒有合適的候選項目，請[用指示描述旅程](concepts/generating-from-instructions.md)，寫明預期看到的方案名稱。
3. 開啟**測試案例**，展開旅程，勾選一個指令碼已就緒的案例。選擇**執行測試（1）**，手機上可在**操作**中找到。錄製成功時可能已顯示通過。重播可以驗證已儲存的步驟能否再次成功執行。
4. 開啟該案例的最新執行記錄。在最後一張螢幕截圖中尋找預期的方案名稱。只有首頁截圖還無法證明價格頁已開啟。開啟**測試報告**可查看專案概況。
5. 下次變更後，再次執行同一案例。比較兩次執行中的同一步驟，判斷變更是否有效。

## 查看結果

| 你看到的情況 | 處理方式 |
| :--- | :--- |
| 掃描無法開啟網站 | 檢查通訊協定、主機名稱和連接埠。[改在本機執行或更正已儲存的網址](troubleshooting/site-not-reachable.md)。 |
| 第一步顯示登入頁 | 設定[測試帳戶](how-to/testing-login-wall.md)，確認是否支援所需的[雙重驗證](how-to/testing-two-factor-login.md)或[人機驗證](how-to/testing-captcha-wall.md)。請勿在提示詞中輸入金鑰或密碼。 |
| 錢包或方案限制執行 | 檢查目前工作區的[配額](billing/quotas-and-limits.md)和[帳單狀態](billing/billing-suspension-and-recovery.md)。確認餘額不足後，再查看[儲值方式](billing/topping-up.md)。 |
| 錄製失敗 | 檢查起始頁、帳戶和指示，修正後重新產生指令碼，再重播。 |
| 重播失敗 | 找到第一個異常畫面，檢查網址和測試資料。如果設定正確且問題可重現，請提供預期結果、實際結果和該步驟的截圖。 |
| 測試通過 | 對照預期畫面檢查最後一張螢幕截圖，保留案例以便變更後重播。 |

僅憑未完成的執行記錄無法確定產品有缺陷。如需協助，請查看[常見問題](troubleshooting/common-issues.md)。

## 擴大測試範圍

[上傳需求文件](concepts/prd-upload.md)以探索更多旅程，或[為上傳測試提供檔案](concepts/workflow-files.md)。如果每次發佈都需要檢查，可以[設定排程或串接 CI](mcp/mcp-cicd-integration.md)，也可以[透過 API 啟動測試](api/running-tests-via-api.md)。
