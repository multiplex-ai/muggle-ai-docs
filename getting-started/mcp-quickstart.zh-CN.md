# 用编程助手检查本地应用

在能打开应用的电脑上运行一项检查。请先启动应用，准备好 Node.js 22 或更高版本和 Muggle AI 账号。无需先改代码。

有公开网址？[在控制台开始](getting-started/quickstart-running-tests.md)。还没有应用？[试用示例项目](getting-started/hands-on-workshop.md)。

## 选择编程助手

只需选择一份指南。如果已安装 Muggle Works，直接检查连接。

| 助手 | 检查连接 |
| :--- | :--- |
| [Claude Code](getting-started/install-claude-code.md) | `/muggle:muggle-status` |
| [Codex](getting-started/install-codex.md) | `$muggle:muggle-status` |
| [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) | `muggle doctor` |
| [Windsurf 和其他 MCP 客户端](getting-started/install-other-mcp-clients.md) | 请助手检查 Muggle 连接。 |

## 运行第一项测试

1. 在浏览器中打开应用，复制完整地址和端口。选一个能看到的标题，在助手中打开项目文件夹。
2. 核对目标项目和[偏好设置](local-testing/preferences.md)，确认是否发布结果或发送到拉取请求。按提示在浏览器中登录。即使浏览器在本机运行，[默认模型](local-testing/model-sources.md)也会使用 Muggle AI 额度。
3. 替换示例地址和标题，在助手中发送请求。

> 请用 Muggle 打开 http://localhost:3000 ，检查页面上是否能看到“欢迎”标题。显示结果和截图，不要修改代码。

检查单个功能时，在请求前加上 Claude Code 的 `/muggle:muggle-test-feature-local` 或 Codex 的 `$muggle:muggle-test-feature-local`。

## 查看结果

在最后一张截图里确认标题。如果运行提前停止，查看首个失败步骤，核对端口或[测试账号](how-to/testing-login-wall.md)。修改应用后，请助手回放保存的用例并比较截图。

[连接帮助](local-testing/setup.md) · [手动配置 MCP 和托管网关](mcp/mcp-installation.md) · [更多示例](local-testing/examples.md)
