# 使用自己的 Anthropic API 金鑰

如果希望本機執行的模型呼叫由 Anthropic 計費，可以選擇此選項。雲端執行仍使用 Muggle AI 額度。模型金鑰與登入 Muggle AI 的帳號分開。

## 查看可用選項

在終端機執行 `muggle llm-source --json`。如果沒有 **My own Anthropic API key** 選項，請選擇[其他模型來源](local-testing/model-sources.md)或更新 Muggle Works。

1. 在 [Claude Console](https://platform.claude.com/) 建立金鑰。
2. 執行 `muggle llm-source`，選擇 **My own Anthropic API key**，在隱藏輸入提示處填入金鑰。留空即可取消。請勿將金鑰寫進聊天或指令記錄。
3. 執行 `muggle llm-source --show` 檢查選擇。若要切換回 Muggle AI 額度並刪除已儲存的金鑰，請執行 `muggle llm-source --use muggle-credit`。

## 本機儲存與持續整合

Muggle Works 將金鑰儲存在 Muggle 資料目錄中的 `llm-credentials.json`，來源選項儲存在 `preferences.json`。在持續整合中，設定 `MUGGLE_LLM_PROVIDER=anthropic` 並透過金鑰管理工具注入 `MUGGLE_LLM_API_KEY`。環境變數優先於已儲存的設定。
