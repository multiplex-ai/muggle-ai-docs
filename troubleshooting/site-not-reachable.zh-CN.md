# Muggle Test 无法访问网站时怎么办

检查项目网址的协议、主机名和端口。云端浏览器需要能从公网访问的网址。如果网页只能在你的电脑、内网或 VPN 中打开，请使用本机浏览器，无需公开网站。

## 在本机测试

在能打开应用的电脑上[选择编程智能体](getting-started/mcp-quickstart.md)并安装 Muggle Works。请把下面的网址和标题换成实际值。

> 请用 Muggle 打开 http://localhost:3000 并确认标题“欢迎”可见。展示结果和截图，保持代码不变。

对照预期标题查看截图。如果无法连接，请确认应用已启动，并在同一台电脑上打开网址检查。

## 更改项目网址

如果应用也有公开的预发布或预览网址，请先确认哪些测试会改用新网址。原网址下的用例会保留路径，例如 `http://localhost:3000/checkout` 会变为 `https://staging.example.com/checkout`。指向其他站点的测试保持原样。

1. 登录后打开[项目列表](https://muggle-ai.com/muggleTestV0/dashboard/projects)，选择项目名称。

   ![已保存的项目列表](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/projects-list.jpg)

2. 在页首选择**项目详情**。

   ![项目名称旁的项目详情按钮](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-details-button.jpg)

3. 在**项目信息**中的**项目 URL** 字段填写公开网址。

   ![项目网址字段](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-field.jpg)

4. 选择**保存**，重新打开**项目详情**，核对新网址。

   ![已保存的项目网址](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-saved.jpg)

如果网站需要登录，请[设置测试账户](how-to/project-login-method.md)。[运行一个用例](getting-started/quickstart-running-tests.md)，查看第一张截图，确认打开了正确的网站。

## 获取更多帮助

通过应用内聊天或 **support@muggle-ai.com** 联系支持团队，提供项目 ID 和尝试访问的网址。请先移除私密查询参数和凭据。
