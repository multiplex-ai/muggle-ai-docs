# Muggle Test 無法存取網站時怎麼辦

檢查專案網址的通訊協定、主機名稱和連接埠。雲端瀏覽器需要能從網際網路存取的網址。如果網頁只能在你的電腦、內部網路或 VPN 中開啟，請使用本機瀏覽器，無須公開網站。

## 在本機測試

在能開啟應用程式的電腦上[選擇程式設計代理程式](getting-started/mcp-quickstart.md)並安裝 Muggle Works。請把下方的網址和標題換成實際值。

> 請用 Muggle 開啟 http://localhost:3000 並確認標題「歡迎」可見。顯示結果和截圖，保持程式碼不變。

對照預期標題查看截圖。如果無法連線，請確認應用程式已啟動，並在同一台電腦上開啟網址檢查。

## 變更專案網址

如果應用程式也有公開的預備環境或預覽網址，請先確認哪些測試會改用新網址。原網址下的案例會保留路徑，例如 `http://localhost:3000/checkout` 會變為 `https://staging.example.com/checkout`。指向其他網站的測試保持原樣。

1. 登入後開啟[專案清單](https://muggle-ai.com/muggleTestV0/dashboard/projects)，選擇專案名稱。

   ![已儲存的專案清單](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/projects-list.jpg)

2. 在頁首選擇**專案詳細資料**。

   ![專案名稱旁的專案詳細資料按鈕](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-details-button.jpg)

3. 在**專案資訊**中的**專案 URL** 欄位填入公開網址。

   ![專案網址欄位](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-field.jpg)

4. 選擇**儲存**，重新開啟**專案詳細資料**，核對新網址。

   ![已儲存的專案網址](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-saved.jpg)

如果網站需要登入，請[設定測試帳戶](how-to/project-login-method.md)。[執行一個案例](getting-started/quickstart-running-tests.md)，查看第一張截圖，確認開啟了正確的網站。

## 取得更多協助

透過應用程式內聊天或 **support@muggle-ai.com** 聯絡支援團隊，提供專案 ID 和嘗試存取的網址。請先移除私人查詢參數和憑證。
