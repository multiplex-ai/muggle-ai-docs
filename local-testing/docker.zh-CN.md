# 在 Docker 中运行 Muggle Works

构建一个 Linux Docker 镜像，运行完整的 Muggle Works，并以无头模式运行 Studio，让你计算机上或 CI 中的任何 MCP 客户端或智能体都能在容器内使用每一个 Muggle 工具。

## 本页内容

| 章节 | 说明 |
| :------ | :---------- |
| [前提条件](#prerequisites) | 开始之前需要准备的内容 |
| [文件](#files) | 需要下载的三个文件 |
| [构建镜像](#build-the-image) | 使用你想要的 works 版本构建镜像 |
| [容器参数](#container-flags) | Studio 所需的安全配置文件和共享内存 |
| [连接 MCP 客户端](#connect-an-mcp-client) | 任何客户端都能使用的服务器条目 |
| [以无头模式运行智能体](#run-an-agent-headless) | 由脚本中的智能体 CLI 驱动容器 |
| [GitHub Actions](#github-actions) | 针对容器运行提示词的 CI 作业 |
| [费用与结果](#costs-and-results) | 一次运行如何计费，以及结果显示在哪里 |
| [故障排除](#troubleshooting) | 两种已知故障 |

## 前提条件

| 要求 | 详情 |
| :---------- | :------ |
| **主机** | 安装了 Docker 的 x64 Linux。不支持 arm64。 |
| **Muggle 项目** | 包含你要运行的用户旅程或已录制测试的项目 |
| **API 密钥** | 供容器专用的 Muggle AI API 密钥。可通过 `muggle login --key-name docker-ci` 或在控制台中创建。 |
| **Muggle Works** | 5.39.1 或更高版本。更早的版本无法通过 `MUGGLE_API_KEY` 登录。 |

## 文件

将这三个文件全部下载到同一个目录，即 Docker 构建上下文：

| 文件 | 用途 |
| :--- | :------ |
| [`Dockerfile`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/Dockerfile) | Ubuntu 24.04，包含 Studio 所需的系统库、Node 22、非 root 用户 `studio` 以及 Muggle Works |
| [`entrypoint.sh`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/entrypoint.sh) | 启动桌面会话原本会提供的组件：X 显示、D-Bus 会话和已解锁的密钥环，然后运行命令 |
| [`seccomp-chromium.json`](https://github.com/multiplex-ai/muggle-ai-docs/blob/main/local-testing/docker/seccomp-chromium.json) | Docker 的默认安全配置文件，外加 Chromium 沙箱所需的命名空间调用 |

```bash
base=https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/local-testing/docker
mkdir muggle-docker && cd muggle-docker
for file in Dockerfile entrypoint.sh seccomp-chromium.json; do curl -fsSLO "$base/$file"; done
```

这些正是 Muggle 自己的 CI 所构建和运行的文件，因此它们与在 CI 中通过的内容保持一致。

## 构建镜像

```bash
docker build -t muggle-works --build-arg MUGGLE_WORKS_VERSION=5.39.1 .
```

works 安装过程会下载该 works 版本所固定的 Studio 发布版本并验证其签名，因此被篡改的下载会导致构建失败。将 `MUGGLE_WORKS_VERSION` 固定为某个发布版本，让你的镜像每次都以相同方式重新构建。

如需添加你自己的工具（例如智能体 CLI 或你的应用依赖），请新建一个以 `FROM muggle-works` 开头的 Dockerfile。

## 容器参数

该镜像的每次 `docker run` 都需要两个参数：

| 参数 | 原因 |
| :--- | :-- |
| `--security-opt seccomp=seccomp-chromium.json` | Chromium 的沙箱会创建命名空间，而 Docker 的默认配置文件会阻止这一操作。`--cap-add=SYS_ADMIN` 也可行，但授予的权限要多得多。 |
| `--shm-size=2g` | Chromium 将渲染的页面保存在共享内存中；Docker 默认的 64 MB 会导致标签页崩溃。 |

以 `-e MUGGLE_API_KEY` 传入 API 密钥，它会从你的环境中复制该值。切勿将其写入 Dockerfile 或镜像层。

## 连接 MCP 客户端

该镜像的默认命令是 `muggle serve`，即通过 stdio 通信的 Muggle Works MCP 服务器。任何 MCP 客户端（例如 Claude Code、Cursor、Codex 或你自己的客户端）都可以将该容器作为其服务器启动：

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

之后，客户端就能看到每一个 Muggle 工具，与本地安装时相同：项目和用户旅程工具、测试生成、回放、运行结果和 bug 报告。本地工具会按需在容器内启动 Studio。`-i` 会保持 stdin 打开以传递 MCP 消息；请使用绝对路径指定配置文件，因为客户端可能从任意目录启动 Docker。

要访问在主机上运行的应用，请使用 `--add-host=host.docker.internal:host-gateway`，并以 `http://host.docker.internal:<port>` 作为应用地址。

## 以无头模式运行智能体

智能体 CLI 可以在无人值守的情况下通过脚本驱动容器。在主机上使用 Claude Code 时，将上面的服务器条目保存为 `muggle-mcp.json`（密钥交由环境变量提供），然后运行一条提示词：

```bash
export MUGGLE_API_KEY=mai_sk_...
export ANTHROPIC_API_KEY=sk-ant-...
claude -p "Use the muggle tools to replay every recorded test in project <project-id>, publish each run, and report each result." \
  --mcp-config muggle-mcp.json \
  --allowedTools "mcp__muggle"
```

任何能读取 MCP 服务器条目的智能体都可以用同样的方式工作。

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

将 `MUGGLE_API_KEY` 存储为仓库 secret。GitHub 会在日志中屏蔽它。

## 费用与结果

容器中的运行属于本地运行：除非你设置了其他[模型来源](model-sources.md)，否则它会像在你自己计算机上的运行一样，从你组织的 Token 钱包中扣费。运行的步骤和截图通过 `muggle-remote-local-run-upload` 工具发布后，才会进入 Muggle 控制台中的项目，因此请让你的智能体发布每次运行。容器退出后，其本地运行数据就会消失；如需保留，请在 `/home/studio/.muggle-ai` 挂载一个卷。

## 故障排除

| 症状 | 原因 | 解决方法 |
| :------ | :---- | :-- |
| Studio 启动时以代码 133 退出，即 Chromium 沙箱崩溃 | Docker 的默认安全配置文件阻止了 Chromium 的沙箱 | 使用 `--security-opt seccomp=seccomp-chromium.json` 运行 |
| 每个 Muggle 工具都失败并报错 `Missing authentication` | 镜像中的 works 版本低于 5.39.1，不会读取 `MUGGLE_API_KEY` | 使用 `--build-arg MUGGLE_WORKS_VERSION=5.39.1` 或更高版本重新构建 |
| 页面在运行中途崩溃或变为空白 | 共享内存为 Docker 默认的 64 MB | 使用 `--shm-size=2g` 运行 |
| 客户端未列出任何 Muggle 工具 | 容器启动时未使用 `-i`，因此 stdin 已关闭 | 在 `docker run` 参数中添加 `-i` |
