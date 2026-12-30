# 本地测试安装与配置

首次运行请先[选择编程助手](getting-started/mcp-quickstart.md)。本页供手动配置时查阅。如果插件能用，请跳过全局安装和手动注册。

## 本页内容

| 章节 | 说明 |
| :------ | :---------- |
| [前提条件](#前提条件) | 开始之前需要准备的内容 |
| [第 1 步：安装](#第-1-步安装) | 安装包 |
| [第 2 步：配置你的 AI 助手](#第-2-步配置你的-ai-助手) | 各平台的 MCP 配置（Claude Code、Cursor、Antigravity） |
| [第 3 步：重启你的 AI 助手](#第-3-步重启你的-ai-助手) | 加载新配置 |
| [第 4 步：验证连接](#第-4-步验证连接) | 确认连接正常 |
| [运行你的第一个测试](#运行你的第一个测试) | 创建项目并测试 |
| [CLI 命令](#cli-命令) | 可用的命令行工具 |
| [配置选项](#配置选项) | 环境变量和自定义设置 |
| [身份验证](#身份验证) | 登录以运行测试 |
| [数据存储](#数据存储) | 本地数据的存储位置 |
| [故障排除](#故障排除) | 常见问题和解决方法 |
| [后续步骤](#后续步骤) | 延伸阅读 |

## 前提条件

| 要求 | 详情 |
| :---------- | :------ |
| **Node.js** | 22 或更高版本 |
| **MCP 客户端** | Claude Code、Cursor、Antigravity 或任何兼容 MCP 的助手 |
| **磁盘空间** | 包约占 500MB（含内置的浏览器引擎） |

## 第 1 步：安装

只需选择一份指南。如果已安装 Muggle Works，直接检查连接。

| 助手 | 检查连接 |
| :--- | :--- |
| [Claude Code](getting-started/install-claude-code.md) | `/muggle:muggle-status` |
| [Codex](getting-started/install-codex.md) | `$muggle:muggle-status` |
| [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) | `muggle doctor` |
| [Windsurf 和其他 MCP 客户端](getting-started/install-other-mcp-clients.md) | 请助手检查 Muggle 连接。 |

要使用独立命令行工具，请在终端运行 `npm install -g @muggleai/works`。用 `muggle host list` 检查注册情况。

## 第 2 步：配置你的 AI 助手

### Cursor IDE

**无需手动配置。** npm 安装会自动将 muggle 服务器添加到 `~/.cursor/mcp.json`。安装后重启 Cursor 即可。

如需自定义（例如仅本地模式），请编辑 `~/.cursor/mcp.json`：

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve", "--local"]
    }
  }
}
```

### Antigravity

编辑 `~/.gemini/antigravity/mcp_config.json`（或打开 Agent 面板 → **MCP Servers** → **Manage MCP Servers** → **View raw config**）：

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve"]
    }
  }
}
```

**仅用于本地测试**（不含云端功能）：

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve", "--local"]
    }
  }
}
```

### Claude Desktop

编辑 Claude Desktop 的配置：

| 平台 | 配置文件位置 |
| :------- | :------------------- |
| macOS | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| Windows | `%APPDATA%\Claude\claude_desktop_config.json` |

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve"]
    }
  }
}
```

## 第 3 步：重启你的 AI 助手

重启你的 MCP 客户端（Cursor、Antigravity 或 Claude Desktop），以加载新的 MCP 服务器配置。Claude Code 用户可以跳过此步骤。

## 第 4 步：验证连接

| 平台 | 验证方式 |
| :------- | :------------ |
| **Claude Code** | 运行 `/muggle:muggle-status` |
| **Cursor** | 对你的助手说：**“检查 Muggle Test 的状态”** |
| **Antigravity** | 对你的智能体说：**“检查 Muggle Test 的状态”** |
| **Claude Desktop** | 对你的助手说：**“检查 Muggle Test 的状态”** |

## 运行你的第一个测试

1. 在浏览器中打开应用，复制完整地址和端口。选一个能看到的标题，在助手中打开项目文件夹。
2. 核对目标项目和[偏好设置](local-testing/preferences.md)，确认是否发布结果或发送到拉取请求。按提示在浏览器中登录。即使浏览器在本机运行，[默认模型](local-testing/model-sources.md)也会使用 Muggle AI 额度。
3. 替换示例地址和标题，在助手中发送请求。

> 请用 Muggle 打开 http://localhost:3000 ，检查页面上是否能看到“欢迎”标题。显示结果和截图，不要修改代码。

检查单个功能时，在请求前加上 Claude Code 的 `/muggle:muggle-test-feature-local` 或 Codex 的 `$muggle:muggle-test-feature-local`。

## CLI 命令

`muggle` 命令提供以下实用功能：

| 命令 | 说明 |
| :------ | :---------- |
| `muggle serve` | 启动 MCP 服务器（默认：全部工具） |
| `muggle serve --local` | 仅启用本地工具启动 |
| `muggle serve --e2e` | 仅启用云端 E2E 验收工具启动 |
| `muggle setup` | 下载并安装浏览器引擎 |
| `muggle setup --force` | 即使已安装也强制重新下载 |
| `muggle doctor` | 检查安装并诊断问题 |
| `muggle login` | 向 Muggle AI 进行身份验证 |
| `muggle logout` | 清除已存储的凭据 |
| `muggle status` | 显示身份验证状态 |

## 配置选项

### 环境变量

你可以在 MCP 配置中通过环境变量自定义行为：

| 变量 | 默认值 | 说明 |
| :------- | :------ | :---------- |
| `LOG_LEVEL` | `info` | 日志详细程度（`debug`、`info`、`warn`、`error`） |
| `ELECTRON_APP_PATH` | （自动下载） | 浏览器引擎可执行文件的自定义路径 |
| `MUGGLE_API_KEY` | - | 用于云端功能的 API 密钥 |
| `PROMPT_SERVICE_BASE_URL` | （生产环境） | 覆盖 Prompt Service 的网址 |
| `MUGGLE_LLM_*` | - | 使用你自己的模型运行本地测试；参见[模型来源](local-testing/model-sources.md) |

## 身份验证

在浏览器中登录后即可使用已保存的项目。无人值守运行 `muggle serve` 时，通过密钥管理器提供 `MUGGLE_API_KEY`，或将密钥通过管道传入 `muggle login --api-key-stdin`。环境变量优先于已保存的登录信息。如果密钥过期，请移除旧值并重启客户端，然后重新登录。托管网关使用 `x-api-key` 请求头。请勿将密钥发到聊天中或提交到代码仓库。

### 设备码流程

1. 对你的助手说：“登录 Muggle Test”
2. 你会收到一个网址和一个设备码，需要在浏览器中打开
3. 在浏览器中完成登录
4. 助手会自动轮询登录是否完成

## 数据存储

运行结果、偏好设置和凭据存储在本地的 `~/.muggle-ai/` 中。项目、用户旅程和测试用例保存在你的 Muggle Test 云端账户中，而不是磁盘上。

```
~/.muggle-ai/
├── auth.json                    # Authentication tokens
├── credentials.json             # API credentials
├── preferences.json             # Your testing preferences
├── electron-app/                # Browser automation engine
│   └── {version}/
└── sessions/                    # Local run results and screenshots
    └── {session_id}/
        ├── result.json
        └── screenshots/
```

## 故障排除

### 工具未显示

| 检查项 | 解决方法 |
| :---- | :------- |
| 是否已安装包？ | 运行 `npm list -g @muggleai/works` |
| 配置是否正确？ | 检查对应平台配置文件中的 JSON 语法 |
| 是否已重启客户端？ | 修改配置后重启 MCP 客户端 |
| Node 版本是否符合要求？ | 确保已安装 Node.js 22 或更高版本（`node --version`） |

**各平台的配置文件路径：**

| 平台 | 配置文件 |
| :------- | :---------- |
| Claude Code | 由插件系统管理 |
| Cursor | `~/.cursor/mcp.json` |
| Antigravity | `~/.gemini/antigravity/mcp_config.json` |
| Claude Desktop（macOS） | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| Claude Desktop（Windows） | `%APPDATA%\Claude\claude_desktop_config.json` |

### “Electron-app not found”

浏览器引擎会在安装过程中自动下载。如果你看到此错误：

| 检查项 | 解决方法 |
| :---- | :------- |
| 下载失败？ | 运行 `muggle setup` 重新下载 |
| 网络问题？ | 检查网络连接和代理设置 |
| 自定义位置？ | 设置 `ELECTRON_APP_PATH` 环境变量 |
| 平台是否受支持？ | 支持 macOS（arm64、x64）、Windows（x64）和 Linux（x64） |

### “Download failed with status 404”

这表示未找到对应的发布资源。常见原因：

| 原因 | 解决方法 |
| :---- | :------- |
| 新版本尚未发布 | 查看[可用的发布版本](https://github.com/multiplex-ai/muggle-ai-works/releases) |
| 开发版本 | 本地开发时请手动构建（见下文） |

**从源码构建（面向开发者）：**

```bash
git clone https://github.com/multiplex-ai/muggle-ai-works
cd muggle-ai-works
npm install
npm run build
```

或者在 MCP 配置中设置 `ELECTRON_APP_PATH` 环境变量。

### 身份验证错误

| 错误 | 解决方法 |
| :---- | :------- |
| “Device code expired” | 设备码的有效期为 15 分钟。请重新登录。 |
| “Authorization pending” | 先在浏览器中完成登录，再检查状态。 |
| 令牌已过期 | 运行 `muggle login` 获取新令牌。 |

如需更多故障排除帮助，请参阅[常见问题](troubleshooting/common-issues.md)。

## 后续步骤

- **[本地测试概览](overview.md)**——了解架构
- **[可用工具](tools-reference.md)**——了解有哪些工具可用
- **[示例工作流](examples.md)**——常见的测试模式
- **[智能体技能](skills.md)**——预置的测试工作流
