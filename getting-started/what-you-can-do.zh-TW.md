# 使用 Muggle Works 完成任務

先[檢查一個網頁](getting-started/mcp-quickstart.md)，也可以[試用範例專案](getting-started/hands-on-workshop.md)。確定下一步後，在下表中尋找對應指令。

複製AI 代理程式對應的指令。在 Cursor 和 Grok Build 中，請AI 代理程式使用表中列出的技能。使用其他 MCP 用戶端時，描述任務和預期結果。

## Install

[Claude Code](getting-started/install-claude-code.md) · [Codex](getting-started/install-codex.md) · [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) · [Windsurf / MCP](getting-started/install-other-mcp-clients.md)

| 任務 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 檢查安裝狀態 | `/muggle:muggle-status` | `$muggle:muggle-status` | `muggle-status` |
| 登入 Muggle | `/muggle:muggle-login` | `$muggle:muggle-login` | `muggle-login` |
| 儲存偏好，可選擇新增 CI | `/muggle:muggle-init` | `$muggle:muggle-init` | `muggle-init` |

## 專案設定

| 任務 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 建立專案 | `/muggle:muggle-project-create` | `$muggle:muggle-project-create` | `muggle-project-create` |
| 匯入已有測試 | `/muggle:muggle-test-import` | `$muggle:muggle-test-import` | `muggle-test-import` |
| 匯入需求 | `/muggle:muggle-prd-import` | `$muggle:muggle-prd-import` | `muggle-prd-import` |

## 測試與開發

| 任務 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 檢查本機服務 | `/muggle:muggle-test-prepare` | `$muggle:muggle-test-prepare` | `muggle-test-prepare` |
| 檢查一條本機流程，不修改程式碼 | `/muggle:muggle-test-feature-local` | `$muggle:muggle-test-feature-local` | `muggle-test-feature-local` |
| 測試已有改動 | `/muggle:muggle-test` | `$muggle:muggle-test` | `muggle-test` |
| 開啟本機執行結果 | `/muggle:muggle-run-view` | `$muggle:muggle-run-view` | `muggle-run-view` |
| 回饋錯誤步驟 | `/muggle:muggle-feedback` | `$muggle:muggle-feedback` | `muggle-feedback` |
| 補齊缺少的指令碼 | `/muggle:muggle-test-regenerate-missing` | `$muggle:muggle-test-regenerate-missing` | `muggle-test-regenerate-missing` |
| 請求修改程式碼並提交提取要求 | `/muggle:muggle-do` | `$muggle:muggle-do` | `muggle-do` |

## 提取要求

| 任務 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 發佈結果和螢幕截圖 | `/muggle:muggle-pr-visual-walkthrough` | `$muggle:muggle-pr-visual-walkthrough` | `muggle-pr-visual-walkthrough` |
| 跟進審查和 CI | `/muggle:muggle-pr-followup` | `$muggle:muggle-pr-followup` | `muggle-pr-followup` |
| 安裝 CI 驗收檢查 | `/muggle:muggle-ci-install` | `$muggle:muggle-ci-install` | `muggle-ci-install` |

## 帳戶與維護

| 任務 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 檢查余額或檢視充值選項 | `/muggle:muggle-billing` | `$muggle:muggle-billing` | `muggle-billing` |
| 變更偏好 | `/muggle:muggle-preferences` | `$muggle:muggle-preferences` | `muggle-preferences` |
| 修正安裝 | `/muggle:muggle-repair` | `$muggle:muggle-repair` | `muggle-repair` |
| 更新 Muggle Works | `/muggle:muggle-upgrade` | `$muggle:muggle-upgrade` | `muggle-upgrade` |
| 刪除舊版執行器 | `/muggle:muggle-cleanup` | `$muggle:muggle-cleanup` | `muggle-cleanup` |
| 登出 | `/muggle:muggle-logout` | `$muggle:muggle-logout` | `muggle-logout` |

## 其他任務

可以請AI 代理程式掃描獲準測試的網站、編輯案例、執行整套測試或推薦測試計畫。批量執行前請確認范圍和額度。受保護的網頁請使用[專用測試帳號](how-to/testing-login-wall.md)。不要在聊天中填寫憑據。

- [從 CI 執行測試](mcp/mcp-cicd-integration.md)
- [在 Organization → Members 中邀請團隊成員](billing/enterprise-organizations.md)
- [排解設定問題](troubleshooting/common-issues.md)
