# 在 Grok Build 中用 Muggle Test 检查网页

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

如果后来才安装 Grok Build，请运行 `muggle host install --host grok-build` 并重启 Grok Build。在终端中验证连接。

```bash
grok mcp list
grok mcp doctor muggle
```

确认列表中有 `muggle: muggle serve` 且连接正常。Grok Build 按需从 MCP 服务器加载技能，不提供 Muggle 防护钩子。

## 首次运行前

1. 启动应用，在智能体中打开项目文件夹。确认本机能打开网页。如果没有应用，可以[试用示例项目](getting-started/hands-on-workshop.md)。
2. 按浏览器提示登录 Muggle。如果应用本身也要求登录，请使用[单独的测试账号](how-to/testing-login-wall.md)。不要在提示中填写密码。
3. 确认项目和地址，查看发布结果、截图和拉取请求的[偏好设置](local-testing/preferences.md)。要在终端中设置偏好，请运行 `muggle init`。可以稍后再添加 CI 检查。
4. 浏览器在本机运行，模型调用默认消耗 Muggle AI 额度。运行前请查看[模型选项](local-testing/model-sources.md)。

## 首次测试

把地址和标题换成你网页上的实际内容，然后在智能体中发送请求。

```
请用 muggle-test-feature-local 打开 http://localhost:3000 并确认标题“Welcome”可见。显示测试结果和截图，保持代码不变。
```

打开运行结果，在最后一张截图中查找“Welcome”。如果网页未打开，请[检查地址和端口](troubleshooting/site-not-reachable.md)。如果文字不同，请查看第一处与预期不符的步骤，确认预期文字后再试。

脚本就绪后，请智能体**回放同一个已保存的测试用例**。比较两次截图。修改应用后可以再次运行同一项检查。

## 检查改动或请求开发

如果已有改动，用 `muggle-test` 检查受影响的流程。需要修改代码时，用 `muggle-do` 描述预期结果并[请求开发](concepts/how-muggle-do-works.md)。如果收到设计拉取请求，请先审阅，确认后合并以批准开发。单元测试后会创建实现代码的拉取请求。请等待浏览器检查完成，再查看步骤和截图。

## 手动注册和卸载

如果自动注册失败，请运行 `muggle host print --host grok-build`。确认没有重复条目后，将下表添加到 `~/.grok/config.toml` 或 `$GROK_HOME/config.toml`。重启并再次检查连接。

```toml
[mcp_servers.muggle]
command = "muggle"
args = ["serve"]
env = { MUGGLE_MCP_HOST = "grok-build" }
```

要移除注册信息，请运行 `muggle host uninstall --host grok-build`。

[查看智能体技能](local-testing/skills.md) · [排查设置问题](troubleshooting/common-issues.md)
