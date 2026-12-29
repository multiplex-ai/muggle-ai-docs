# 在 Docker 中執行 Muggle Works

建置一個 Linux Docker 映像檔，執行完整的 Muggle Works，並以無頭模式執行 Studio，讓你電腦上或 CI 中的任何 MCP 用戶端或代理程式都能在容器內使用每一個 Muggle 工具。

## 本頁內容

| 章節 | 說明 |
| :------ | :---------- |
| [必要條件](#prerequisites) | 開始之前需要準備的項目 |
| [檔案](#files) | 需要下載的三個檔案 |
| [建置映像檔](#build-the-image) | 使用你想要的 works 版本建置映像檔 |
| [容器旗標](#container-flags) | Studio 需要的安全性設定檔與共用記憶體 |
| [連接 MCP 用戶端](#connect-an-mcp-client) | 任何用戶端都能使用的伺服器項目 |
| [以無頭模式執行代理程式](#run-an-agent-headless) | 由腳本中的代理程式 CLI 驅動容器 |
| [GitHub Actions](#github-actions) | 針對容器執行提示的 CI 工作 |
| [費用與結果](#costs-and-results) | 一次執行如何計費，以及結果會出現在哪裡 |
| [疑難排解](#troubleshooting) | 兩種已知的失敗情況 |

## 必要條件

| 需求 | 詳細資訊 |
| :---------- | :------ |
| **主機** | 安裝了 Docker 的 x64 Linux。不支援 arm64。 |
| **Muggle 專案** | 包含你要執行的使用者旅程或已錄製測試的專案 |
| **API 金鑰** | 供容器專用的 Muggle AI API 金鑰。可用 `muggle login --key-name docker-ci` 或從儀表板建立。 |
| **Muggle Works** | 5.39.1 以上版本。較舊的版本無法透過 `MUGGLE_API_KEY` 登入。 |

## 檔案

將這三個檔案全部下載到同一個目錄，也就是 Docker 建置內容：

| 檔案 | 用途 |
| :--- | :------ |
| [`Dockerfile`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/Dockerfile) | Ubuntu 24.04，含 Studio 所需的系統程式庫、Node 22、非 root 使用者 `studio` 與 Muggle Works |
| [`entrypoint.sh`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/entrypoint.sh) | 啟動桌面工作階段原本會提供的元件：X 顯示器、D-Bus 工作階段與已解鎖的金鑰圈，然後執行指令 |
| [`seccomp-chromium.json`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/seccomp-chromium.json) | Docker 的預設安全性設定檔，加上 Chromium 沙箱所需的命名空間呼叫 |

```bash
base=https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/local-testing/docker
mkdir muggle-docker && cd muggle-docker
for file in Dockerfile entrypoint.sh seccomp-chromium.json; do curl -fsSLO "$base/$file"; done
```

這些正是 Muggle 自己的 CI 所建置與執行的檔案，因此會與在 CI 中通過的內容保持一致。

## 建置映像檔

```bash
docker build -t muggle-works --build-arg MUGGLE_WORKS_VERSION=5.39.1 .
```

works 安裝程序會下載該 works 版本所固定的 Studio 發行版本並驗證其簽章，因此遭竄改的下載會讓建置失敗。將 `MUGGLE_WORKS_VERSION` 固定為某個發行版本，讓你的映像檔每次都以相同方式重新建置。

若要加入你自己的工具（例如代理程式 CLI 或你應用程式的相依套件），請另建一個以 `FROM muggle-works` 開頭的 Dockerfile。

## 容器旗標

每次以 `docker run` 執行此映像檔都需要兩個旗標：

| 旗標 | 原因 |
| :--- | :-- |
| `--security-opt seccomp=seccomp-chromium.json` | Chromium 的沙箱會建立命名空間，而 Docker 的預設設定檔會封鎖此操作。`--cap-add=SYS_ADMIN` 也可行，但授予的權限多得多。 |
| `--shm-size=2g` | Chromium 會將算繪的頁面保留在共用記憶體中；Docker 預設的 64 MB 會讓分頁當機。 |

以 `-e MUGGLE_API_KEY` 傳入 API 金鑰，它會從你的環境複製該值。切勿將它寫入 Dockerfile 或映像檔層。

## 連接 MCP 用戶端

映像檔的預設指令是 `muggle serve`，也就是透過 stdio 通訊的 Muggle Works MCP 伺服器。任何 MCP 用戶端（例如 Claude Code、Cursor、Codex 或你自己的用戶端）都能將此容器當作其伺服器啟動：

```json
{
  "mcpServers": {
    "muggle": {
      "command": "docker",
      "args": [
        "run", "-i", "--rm",
        "--security-opt", "seccomp=/absolute/path/to/seccomp-chromium.json",
        "--shm-size=2g",
        "-e", "MUGGLE_API_KEY",
        "muggle-works"
      ],
      "env": { "MUGGLE_API_KEY": "mai_sk_..." }
    }
  }
}
```

之後用戶端就能看到每一個 Muggle 工具，與本機安裝時相同：專案與使用者旅程工具、測試產生、重播、執行結果與 bug 回報。本機工具會視需要在容器內啟動 Studio。`-i` 會讓 stdin 保持開啟以傳遞 MCP 訊息；請以絕對路徑指定設定檔，因為用戶端可能從任何目錄啟動 Docker。

若要連線到在主機上執行的應用程式，請使用 `--add-host=host.docker.internal:host-gateway`，並以 `http://host.docker.internal:<port>` 作為應用程式的位址。

## 以無頭模式執行代理程式

代理程式 CLI 可以在無人在場的情況下，透過腳本驅動容器。在主機上使用 Claude Code 時，將上方的伺服器項目儲存為 `muggle-mcp.json`（金鑰交由環境變數提供），然後執行一則提示：

```bash
export MUGGLE_API_KEY=mai_sk_...
export ANTHROPIC_API_KEY=sk-ant-...
claude -p "Use the muggle tools to replay every recorded test in project <project-id>, publish each run, and report each result." \
  --mcp-config muggle-mcp.json \
  --allowedTools "mcp__muggle"
```

任何會讀取 MCP 伺服器項目的代理程式，都能以相同方式運作。

## GitHub Actions

```yaml
jobs:
  muggle:
    runs-on: ubuntu-latest
    steps:
      - name: Download the Muggle Docker files
        run: |
          base=https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/local-testing/docker
          for file in Dockerfile entrypoint.sh seccomp-chromium.json; do curl -fsSLO "$base/$file"; done
      - name: Build the image
        run: docker build -t muggle-works --build-arg MUGGLE_WORKS_VERSION=5.39.1 .
      - name: Write the MCP server entry
        run: |
          cat > muggle-mcp.json <<EOF
          {"mcpServers":{"muggle":{"command":"docker","args":["run","-i","--rm","--security-opt","seccomp=$PWD/seccomp-chromium.json","--shm-size=2g","-e","MUGGLE_API_KEY","muggle-works"]}}}
          EOF
      - name: Run the tests through an agent
        env:
          MUGGLE_API_KEY: ${{ secrets.MUGGLE_API_KEY }}
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          npm install --global @anthropic-ai/claude-code
          claude -p "Use the muggle tools to replay every recorded test in project <project-id>, publish each run, and report each result." \
            --mcp-config muggle-mcp.json --allowedTools "mcp__muggle"
```

將 `MUGGLE_API_KEY` 儲存為儲存庫 secret。GitHub 會在記錄中遮蔽它。

## 費用與結果

在容器中的執行屬於本機執行：除非你設定了其他[模型來源](model-sources.md)，否則它會像在你自己電腦上的執行一樣，從你組織的 Token 錢包扣款。執行的步驟與螢幕截圖必須透過 `muggle-remote-local-run-upload` 工具發布後，才會出現在 Muggle 儀表板的專案中，因此請要求你的代理程式發布每次執行。容器結束後，其本機執行資料就會消失；若要保留，請在 `/home/studio/.muggle-ai` 掛接一個磁碟區。

## 疑難排解

| 症狀 | 原因 | 解決方法 |
| :------ | :---- | :-- |
| Studio 在啟動時以代碼 133 結束，即 Chromium 沙箱當機 | Docker 的預設安全性設定檔封鎖了 Chromium 的沙箱 | 使用 `--security-opt seccomp=seccomp-chromium.json` 執行 |
| 每個 Muggle 工具都失敗並顯示 `Missing authentication` | 映像檔中的 works 版本早於 5.39.1，不會讀取 `MUGGLE_API_KEY` | 使用 `--build-arg MUGGLE_WORKS_VERSION=5.39.1` 或更新版本重新建置 |
| 頁面在執行途中當機或變成空白 | 共用記憶體為 Docker 預設的 64 MB | 使用 `--shm-size=2g` 執行 |
| 用戶端沒有列出任何 Muggle 工具 | 容器啟動時未使用 `-i`，因此 stdin 已關閉 | 在 `docker run` 引數中加入 `-i` |
