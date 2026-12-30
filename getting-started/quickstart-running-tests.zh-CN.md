# 运行一项网站测试

访客打开价格页后能看到套餐名称吗？第一次测试可以从这个问题入手，也可以在你的网站上选择类似的只读操作。如果已收到测试链接，请[打开报告](getting-started/open-a-report.md)，直接使用已保存的测试。

## 开始之前

- 选择你有权测试的网站。云端浏览器需要能从公网访问的网址。如果使用 localhost、VPN 或内网站点，请在能访问网站的电脑上[本地运行](getting-started/mcp-quickstart.md)。
- 扫描和运行测试会消耗 Token。请先在**Billing**中检查项目所有者的余额。
- 保持登录保护开启。先选择公开页面，或为受保护的页面[设置测试账户](how-to/testing-login-wall.md)。

## 录制一条用户旅程并回放一个用例

1. [打开网站设置](https://muggle-ai.com/muggleTestV0/dashboard/projects/create/website?quickStart=1)，按提示登录。核对网址后选择**开始扫描**。如果进入完整设置流程，按提示选择网站测试。公开页面可以跳过项目背景，留空登录信息。已开始的扫描可以在[项目列表](https://muggle-ai.com/muggleTestV0/dashboard/projects)中找到。
2. 在**用户旅程**中，批准一条打开价格页并检查套餐名称的候选旅程。批准后会自动生成测试用例和脚本。一条旅程可能生成多个用例。如果没有合适的候选项，请[用指令描述旅程](concepts/generating-from-instructions.md)，写明预期看到的套餐名称。
3. 打开**测试用例**，展开旅程，勾选一个脚本已就绪的用例。选择**运行测试（1）**，手机上可在**操作**中找到。录制成功时可能已显示通过。回放可以验证保存的步骤能否再次成功执行。
4. 打开该用例的最新运行记录。在最后一张截图中查找预期的套餐名称。只有首页截图还无法证明价格页已打开。打开**测试报告**可查看项目概况。
5. 下次改动后，再次运行同一用例。对比两次运行中的同一步骤，判断改动是否有效。

## 查看结果

| 你看到的情况 | 处理方法 |
| :--- | :--- |
| 扫描无法打开网站 | 检查协议、主机名和端口。[改在本机运行或更正保存的网址](troubleshooting/site-not-reachable.md)。 |
| 第一步显示登录页 | 设置[测试账户](how-to/testing-login-wall.md)，确认是否支持所需的[双重验证](how-to/testing-two-factor-login.md)或[人机验证](how-to/testing-captcha-wall.md)。请勿在提示词中输入密钥或密码。 |
| 钱包或套餐限制运行 | 检查当前工作区的[配额](billing/quotas-and-limits.md)和[账单状态](billing/billing-suspension-and-recovery.md)。确认余额不足后，再查看[充值方式](billing/topping-up.md)。 |
| 录制失败 | 检查起始页、账户和指令，修正后重新生成脚本，再回放。 |
| 回放失败 | 找到首个异常画面，检查网址和测试数据。如果设置正确且问题可复现，请提供预期结果、实际结果和该步骤的截图。 |
| 测试通过 | 对照预期画面检查最后一张截图，保留用例以便改动后回放。 |

仅凭未完成的运行无法确定产品有缺陷。如需帮助，请查看[常见问题](troubleshooting/common-issues.md)。

## 扩大测试范围

[上传需求文档](concepts/prd-upload.md)以发现更多旅程，或[为上传测试提供文件](concepts/workflow-files.md)。如果每次发布都需要检查，可以[设置定时运行或接入 CI](mcp/mcp-cicd-integration.md)，也可以[通过 API 启动测试](api/running-tests-via-api.md)。
