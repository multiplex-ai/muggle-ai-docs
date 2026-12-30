# 在 Windsurf 和其他 MCP 客户端 中用 Muggle Test 检查网页

安装 Muggle Works 后，在真实浏览器中检查一个标题。你可以直接测试，无需修改代码。

## Install

在终端中确认 Node.js 版本为 22 或更高。

```bash
node --version
```

在终端中安装。安装程序会自动为检测到的受支持客户端注册 Muggle。

```bash
npm install -g @muggleai/works
```

重启客户端，然后在终端中运行两项检查。

```bash
muggle doctor
muggle host list
```

检查浏览器运行器和登录状态。如果缺少运行器，请运行 `muggle setup --force`。手动添加服务器之前，先查看客户端列表。

如果 Windsurf 显示已安装，请在 MCP 设置中确认 `muggle` 服务器已连接。如果尚未注册，请运行 `muggle host install --host windsurf` 并重启 Windsurf。

如果列表中没有你的客户端，请运行 `muggle host print`，按照[手动设置指南](mcp/mcp-installation.md)添加一次服务器。重启客户端并确认能看到 Muggle 工具。没有原生技能的客户端也可以使用自然语言请求。

## 首次运行前

1. 启动应用，在智能体中打开项目文件夹。确认本机能打开网页。如果没有应用，可以[试用示例项目](getting-started/hands-on-workshop.md)。
2. 按浏览器提示登录 Muggle。如果应用本身也要求登录，请使用[单独的测试账号](how-to/testing-login-wall.md)。不要在提示中填写密码。
3. 确认项目和地址，查看发布结果、截图和拉取请求的[偏好设置](local-testing/preferences.md)。要在终端中设置偏好，请运行 `muggle init`。可以稍后再添加 CI 检查。
4. 浏览器在本机运行，模型调用默认消耗 Muggle AI 额度。运行前请查看[模型选项](local-testing/model-sources.md)。

## 首次测试

把地址和标题换成你网页上的实际内容，然后在智能体中发送请求。

```
请用 Muggle 打开 http://localhost:3000 并确认标题“Welcome”可见。显示测试结果和截图，保持代码不变。
```

打开运行结果，在最后一张截图中查找“Welcome”。如果网页未打开，请[检查地址和端口](troubleshooting/site-not-reachable.md)。如果文字不同，请查看第一处与预期不符的步骤，确认预期文字后再试。

脚本就绪后，请智能体**回放同一个已保存的测试用例**。比较两次截图。修改应用后可以再次运行同一项检查。

已有改动时，描述受影响的流程，请 Muggle 回放对应的测试用例。[查看更多任务](getting-started/what-you-can-do.md)。

[查看智能体技能](local-testing/skills.md) · [排查设置问题](troubleshooting/common-issues.md)
