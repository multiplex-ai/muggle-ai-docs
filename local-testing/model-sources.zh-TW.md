# 模型來源

Studio 是執行你本機測試的瀏覽器引擎，它會呼叫 AI 模型來選擇每個步驟、摘要所發生的情況，並判定結果。模型來源決定在你的電腦上由誰的模型處理這些呼叫。

## 來源

| 來源 | 模型 | 付費者 | 狀態 |
| :----- | :---- | :------- | :----- |
| Token 錢包（預設） | Muggle 指定的模型 | 從你的 Token 錢包扣除 | ✅ 可用 |
| 本機或自行託管模型 | 你的相容 OpenAI 端點 | 模型呼叫由你自己負擔；Token 錢包只支付進階功能呼叫 | ✅ `@muggleai/works` 5.11.0 以上版本可用 |
| 你自己的 Anthropic API 金鑰 | Muggle 指定的模型，使用你的金鑰 | 由 Anthropic 向你收費 | 尚未推出 |
| Claude Pro 或 Max 訂閱 | — | — | ❌ 不提供——請參閱[常見問題](#faq) |

模型來源僅適用於在你電腦上進行的執行。雲端 E2E 執行一律使用 Muggle 指定的模型與你的 Token 錢包。

## 本機或自行託管模型

### 一個指令完成設定

`muggle local setup` 會在你的電腦上設定一個模型，並讓 Studio 與 Claude Code 都使用它：

1. 讀取你的 GPU、記憶體與可用磁碟空間，並推薦一個模型。
2. 如果尚未安裝 Ollama，就安裝它。
3. 下載模型，並依你的 GPU 調整其上下文長度。
4. 檢查模型每秒至少產生 60 個 token；達不到時，在 Studio 或 Claude Code 使用它之前停止。
5. 將 Muggle Works 安裝到你的程式設計助理中。
6. 將 Studio 的模型來源設為該本機模型。
7. 透過本機模型傳送一則提示給 Claude Code，確認它能回答。

在做出任何變更之前，它會先顯示一份計畫，列出模型、下載大小與你的可用磁碟空間，並只詢問一次。`--dry-run` 只顯示計畫。再次執行會完成尚未完成的步驟。在你的 AI 助理中，執行 `/mlocalsetup`。

| 你的電腦 | 推薦模型 |
| :------------ | :---------------- |
| 顯示記憶體 24 GB 以上的 NVIDIA GPU | `qwen3.8:27b` |
| 記憶體 64 GB 以上的 Apple Silicon | `qwen3.8:27b`，Muggle 尚未在這類硬體上測量 |
| 其他 | 目前沒有推薦。用 `--model` 指定模型，或用 `--base-url` 指向你網路中的模型伺服器。 |

Claude Code 本身的設定不會被變更。要讓 Claude Code 使用本機模型，請用 `ollama launch claude --model <model>` 開啟它；以一般方式啟動的 Claude Code 仍使用原本的模型。

`@muggleai/works` 5.39.0 以上版本可用。

### 手動設定

| 需求 | 詳細資訊 |
| :---------- | :------ |
| `@muggleai/works` | 5.26.0 以上版本。可用 `muggle --version` 查看。 |
| 端點 | 在 `/v1` 下提供相容 OpenAI 的 Chat Completions API 的伺服器——Ollama、LM Studio、vLLM 或 Text Generation Inference |
| 模型 | 必須支援影像輸入：Studio 每個步驟都會傳送一張螢幕截圖 |

測試品質取決於你選擇的模型。

讓 Muggle 使用你的端點與模型：

```sh
muggle llm-source --use local-model --base-url http://localhost:11434/v1 --model qwen3.8:27b
```

在儲存之前，Muggle 會檢查端點是否能連線、是否提供該模型，以及該模型是否接受影像。在你的 AI 助理中，`/mmodel` 的作用相同。要改回使用你的 Token 錢包，請執行 `muggle llm-source --use muggle-credit`。

這個選擇會以 `llmEnv` 區塊的形式儲存在 `~/.muggle-ai/preferences.json` 中，位於最上層、與 `preferences` 並列。你可以在該區塊中加入下列任何設定。再次選擇本機模型時會保留它們；切換到其他來源時會移除它們。

| 設定 | 必填 | 預設值 | 說明 |
| :------ | :------: | :------ | :---------- |
| `MUGGLE_LLM_PROVIDER` | ✓ | — | `local` |
| `MUGGLE_LLM_BASE_URL` | ✓ | — | 端點網址，以 `/v1` 結尾 |
| `MUGGLE_LLM_MODEL` | ✓ | — | 端點提供的模型 ID |
| `MUGGLE_LLM_API_KEY` | | — | 端點要求的金鑰（若端點會檢查金鑰） |
| `MUGGLE_LLM_MODEL_PREDICTION` | | `MUGGLE_LLM_MODEL` | 選擇每個步驟的模型 |
| `MUGGLE_LLM_MODEL_SUMMARIZER` | | `MUGGLE_LLM_MODEL` | 摘要步驟與執行的模型 |
| `MUGGLE_LLM_MODEL_EVAL` | | `MUGGLE_LLM_MODEL` | 評估候選使用者旅程的模型 |
| `MUGGLE_LLM_MAX_TOKENS` | | `8192` | 每次回覆的 Token 上限 |
| `MUGGLE_LLM_TEMPERATURE` | | `0.1` | 取樣溫度 |
| `MUGGLE_LLM_TOP_P` | | 端點預設值 | 核取樣 |
| `MUGGLE_LLM_TIMEOUT_MS` | | `60000` | 每個請求的逾時時間（毫秒）。大多數本機硬體需要 `300000`。 |

你指定的每個模型都必須支援影像輸入。影像檢查只涵蓋 `MUGGLE_LLM_MODEL`。

### 端點

| 執行環境 | 預設 `MUGGLE_LLM_BASE_URL` |
| :------ | :---------------------------- |
| Ollama | `http://localhost:11434/v1` |
| LM Studio | `http://localhost:1234/v1` |
| vLLM | `http://localhost:8000/v1` |
| Text Generation Inference | `http://<host>:<port>/v1` |

將 `MUGGLE_LLM_MODEL` 設為伺服器提供的確切 ID。大多數伺服器會在 `<base URL>/models` 列出其模型 ID。

### 環境變數

每項設定也可以設為 Muggle MCP 伺服器的環境變數，例如 MCP 設定中 `env` 區塊裡的一個項目（請參閱[本機測試安裝與設定](local-testing/setup.md)）。在該處設定的變數會覆寫 `llmEnv` 中的同名設定。

你的 AI 助理能讀取 `preferences.json`。如果你的端點需要金鑰，請將 `MUGGLE_LLM_API_KEY` 設為環境變數，而不要寫在檔案中。

### 行為

- **影像檢查。** 在一次執行首度呼叫模型之前，Studio 會傳送一張小圖片給你的模型。如果該請求失敗，執行就會停止。
- **不會改用雲端。** 如果你的端點無法連線或回傳錯誤，執行就會失敗。Studio 絕不會改用 Muggle 的模型。
- **計費。** 由你的端點處理的呼叫，不會從你的 Token 錢包扣款。除後端代理之外，唯一按次計費的是進階功能呼叫：每次傳回權杖的 CAPTCHA 驗證、每次傳回郵件的測試收件匣讀取、每次在共用號碼上傳回簡訊的讀取，各計 5,000 Token，與模型來源無關（[訂閱方案](billing/subscription-plans.md)）。
- **Token 用完。** 錢包中沒有 Token 時，需要進階功能的步驟會停止，並說明所需的功能、5,000 Token 以及加值位置。該測試結果為無法判定，而不是你的應用程式出錯。使用你自己模型的步驟不受影響。

### 資料處理

每次模型呼叫（包括每個步驟傳送的螢幕截圖）都會傳送到你的端點。Muggle 不會記錄由你的端點處理的提示詞或回覆。

本機模型並不會讓 Muggle Test 離線執行。以下內容仍會傳送到 Muggle：

- 登入 Muggle Test
- 你的專案與測試案例，以及執行所記錄的腳本
- 執行結果（當你或你的 AI 助理發布它們時）
- 來自 Studio 與 Muggle CLI 的使用遙測資料
- Muggle 的測試收件匣、電話號碼與驗證碼辨識（當測試用到它們時）；每次使用都是一次進階功能呼叫

你所測試的網站照常連線。

### 疑難排解

來自你端點的錯誤可能會出現在前綴 `Failed to check or debit tokens:` 之後，即使實際上並未扣款。請閱讀前綴後面的內容。

| 症狀 | 原因 | 解決方法 |
| :------ | :---- | :-- |
| 每次執行都立即失敗：`Local LLM provider selected but no baseURL is configured`（或 `no model`） | 缺少 `MUGGLE_LLM_BASE_URL` 或 `MUGGLE_LLM_MODEL` | 重新執行 `muggle llm-source` |
| `Model "<id>" does not accept image input: Connection error` | 端點未執行，或網址錯誤 | 啟動伺服器；確認網址以 `/v1` 結尾 |
| `Model "<id>" does not accept image input: 404 …` | 端點不提供該 ID | 使用 `<base URL>/models` 中列出的 ID |
| `Model "<id>" does not accept image input`，且為其他原因 | 該模型不支援視覺輸入 | 改用視覺模型 |
| 請求逾時 | 模型或硬體速度太慢 | 將 `MUGGLE_LLM_TIMEOUT_MS` 設為 `300000` |
| 模型呼叫仍從你的 Token 錢包扣款 | `llmEnv` 放在 `preferences` 內、`MUGGLE_LLM_PROVIDER` 不是 `local`，或 `@muggleai/works` 版本早於 5.11.0 | 重新執行 `muggle llm-source`，或升級 |

## 常見問題

**我可以使用自己的 Claude Pro 或 Max 訂閱嗎？**
目前不行。Anthropic 的條款禁止第三方產品處理訂閱憑證：「Anthropic 不允許第三方開發人員在自己的應用程式中提供 Claude.ai 登入，也不允許代表其使用者透過 Free、Pro 或 Max 方案的憑證轉送請求」，而且開發人員「不得收集、儲存或中介 Claude.ai 憑證或工作階段權杖」（[Claude Code 法律與法規遵循](https://code.claude.com/docs/en/legal-and-compliance)）。Muggle Test 絕不會要求你登入 Claude 或提供工作階段權杖。

相同條款允許你以自己的訂閱登入未經修改的 Claude Code。不過，Muggle Test 的模型呼叫目前並不會透過它執行。

**我可以使用自己的 Anthropic API 金鑰嗎？**
目前還不行。相關支援仍在開發中，尚未包含在任何已發布的 `@muggleai/works` 版本中。

**本機模型適用於雲端 E2E 執行嗎？**
不適用。雲端 E2E 執行一律使用 Muggle 指定的模型與你的 Token 錢包。

## 後續步驟

| 目標 | 資源 |
| :--- | :------- |
| `preferences.json` 中的其他設定 | [偏好設定](local-testing/preferences.md) |
| MCP 伺服器環境變數 | [本機測試安裝與設定](local-testing/setup.md) |
| Token 錢包如何計費 | [訂閱方案](billing/subscription-plans.md) |
