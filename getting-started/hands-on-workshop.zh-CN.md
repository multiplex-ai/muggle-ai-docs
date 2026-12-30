# 试用示例项目

无需修改代码就能检查网站首页。先比较两次测试结果，再决定是否请智能体修改网页并提交拉取请求供你审阅。

## 准备工作

在终端中运行 `node --version` 确认 Node.js 版本为 22 或更高，再运行 `git --version` 检查 Git。示例需要 [GitHub CLI](https://cli.github.com)。运行 `gh auth status` 检查登录状态，必要时用 `gh auth login` 登录。

## Install

按指南安装并检查连接，选择 [Claude Code](getting-started/install-claude-code.md#install)、[Codex](getting-started/install-codex.md#install)、[Cursor](getting-started/install-cursor.md#install) 或[其他客户端](getting-started/mcp-quickstart.md)。完成后回到本页。

## 启动示例

在终端中运行以下命令。第一条会在你的 GitHub 账号下创建分叉并下载副本。稍后可以在自己的分叉中提交拉取请求。

```bash
gh repo fork multiplex-ai/company-website --clone
cd company-website
npm start
```

打开终端显示的地址，通常是 `http://localhost:8000`。保持终端运行，在智能体中打开 `company-website` 文件夹。如果已有应用，按平时的方式启动，把下文的地址和标题换成自己网页的内容。已上线的公开网站可以[直接从控制台检查](getting-started/quickstart-running-tests.md)。

## 只检查标题，不修改代码

确认所选项目、地址以及测试结果和拉取请求的[发布偏好](local-testing/preferences.md)。按提示登录 Muggle。本机测试的模型调用默认消耗 Muggle AI 额度。

在 Claude Code 中发送以下请求。使用 Codex 时，把开头的命令换成 `$muggle:muggle-test-feature-local`。使用 Cursor 时，以“请使用 muggle-test-feature-local”开头。

```
/muggle:muggle-test-feature-local 打开 http://localhost:8000 并检查首页标题是否为“Multiplex AI — Agentic AI for creators and teams.”。显示最后一张截图和结果，保持代码不变。
```

打开结果，将截图中可见的标题与预期文字比较。如果网站已更新，请确认应显示的标题。脚本就绪后，请智能体回放同一个已保存的测试用例，检查第二次运行是否到达相同页面。

## 可选步骤：修改网页并提交拉取请求

确认启动信息指向你自己的分叉。在 Claude Code 中发送以下请求。使用 Codex 时改用 `$muggle:muggle-do`，使用 Cursor 时以“请使用 muggle-do”开头。

```
/muggle:muggle-do 把首页标题改成“Multiplex AI workshop”。在真实浏览器中打开 http://localhost:8000 验证新标题，并在我的分叉中提交拉取请求。
```

如果创建了设计拉取请求，请先审阅，认可方案后再合并。智能体会修改代码并运行单元测试。实现代码的拉取请求会在浏览器验收结束前创建。

## 查看结果

在实现代码的拉取请求中查看操作步骤。确认最后一张截图显示 **Multiplex AI workshop**。原用例仍然检查旧标题，请先更新预期文字。下次修改网页后，回放更新后的用例。

## 排查问题

| 问题 | 下一步 |
| :--- | :--- |
| 端口 8000 已被占用 | 两条请求都要使用 `npm start` 显示的可用端口。 |
| 浏览器无法连接 | 保持服务器运行，并在本机打开终端显示的完整地址。 |
| 副本指向上游仓库 | 按 Ctrl+C 停止服务器。在项目文件夹运行 `gh repo fork --remote`，重新启动并确认目标。 |
| 智能体找不到 Muggle | 重启智能体并再次检查安装状态。 |
| 运行提前停止 | 检查第一处异常步骤和截图。修正设置后重试一个用例。 |

[查看更多任务](getting-started/what-you-can-do.md) · [了解 Muggle Do](concepts/how-muggle-do-works.md)
