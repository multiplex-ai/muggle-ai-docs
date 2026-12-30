# 使用 Muggle Works 完成任务

先[检查一个网页](getting-started/mcp-quickstart.md)，也可以[试用示例项目](getting-started/hands-on-workshop.md)。确定下一步后，在下表中查找对应命令。

复制智能体对应的命令。在 Cursor 和 Grok Build 中，请智能体使用表中列出的技能。使用其他 MCP 客户端时，描述任务和预期结果。

## Install

[Claude Code](getting-started/install-claude-code.md) · [Codex](getting-started/install-codex.md) · [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) · [Windsurf / MCP](getting-started/install-other-mcp-clients.md)

| 任务 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 检查安装状态 | `/muggle:muggle-status` | `$muggle:muggle-status` | `muggle-status` |
| 登录 Muggle | `/muggle:muggle-login` | `$muggle:muggle-login` | `muggle-login` |
| 保存偏好，可选择添加 CI | `/muggle:muggle-init` | `$muggle:muggle-init` | `muggle-init` |

## 项目设置

| 任务 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 创建项目 | `/muggle:muggle-project-create` | `$muggle:muggle-project-create` | `muggle-project-create` |
| 导入已有测试 | `/muggle:muggle-test-import` | `$muggle:muggle-test-import` | `muggle-test-import` |
| 导入需求 | `/muggle:muggle-prd-import` | `$muggle:muggle-prd-import` | `muggle-prd-import` |

## 测试与开发

| 任务 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 检查本机服务 | `/muggle:muggle-test-prepare` | `$muggle:muggle-test-prepare` | `muggle-test-prepare` |
| 检查一条本机流程，不修改代码 | `/muggle:muggle-test-feature-local` | `$muggle:muggle-test-feature-local` | `muggle-test-feature-local` |
| 测试已有改动 | `/muggle:muggle-test` | `$muggle:muggle-test` | `muggle-test` |
| 打开本机运行结果 | `/muggle:muggle-run-view` | `$muggle:muggle-run-view` | `muggle-run-view` |
| 反馈错误步骤 | `/muggle:muggle-feedback` | `$muggle:muggle-feedback` | `muggle-feedback` |
| 补齐缺少的脚本 | `/muggle:muggle-test-regenerate-missing` | `$muggle:muggle-test-regenerate-missing` | `muggle-test-regenerate-missing` |
| 请求修改代码并提交拉取请求 | `/muggle:muggle-do` | `$muggle:muggle-do` | `muggle-do` |

## 拉取请求

| 任务 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 发布结果和截图 | `/muggle:muggle-pr-visual-walkthrough` | `$muggle:muggle-pr-visual-walkthrough` | `muggle-pr-visual-walkthrough` |
| 跟进审阅和 CI | `/muggle:muggle-pr-followup` | `$muggle:muggle-pr-followup` | `muggle-pr-followup` |
| 安装 CI 验收检查 | `/muggle:muggle-ci-install` | `$muggle:muggle-ci-install` | `muggle-ci-install` |

## 账户与维护

| 任务 | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| 检查余额或查看充值选项 | `/muggle:muggle-billing` | `$muggle:muggle-billing` | `muggle-billing` |
| 更改偏好 | `/muggle:muggle-preferences` | `$muggle:muggle-preferences` | `muggle-preferences` |
| 修复安装 | `/muggle:muggle-repair` | `$muggle:muggle-repair` | `muggle-repair` |
| 更新 Muggle Works | `/muggle:muggle-upgrade` | `$muggle:muggle-upgrade` | `muggle-upgrade` |
| 删除旧版运行器 | `/muggle:muggle-cleanup` | `$muggle:muggle-cleanup` | `muggle-cleanup` |
| 退出登录 | `/muggle:muggle-logout` | `$muggle:muggle-logout` | `muggle-logout` |

## 其他任务

可以请智能体扫描获准测试的网站、编辑用例、运行整套测试或推荐测试计划。批量运行前请确认范围和额度。受保护的网页请使用[专用测试账号](how-to/testing-login-wall.md)。不要在聊天中填写凭据。

- [从 CI 运行测试](mcp/mcp-cicd-integration.md)
- [在 Organization → Members 中邀请团队成员](billing/enterprise-organizations.md)
- [排查设置问题](troubleshooting/common-issues.md)
