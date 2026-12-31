# 模型来源

Studio 是运行你本地测试的浏览器引擎，它会调用 AI 模型来选择每一步操作、总结所发生的情况，并判定结果。模型来源决定了在你的计算机上由谁的模型来处理这些调用。

## 来源

| 来源 | 模型 | 付费方 | 状态 |
| :----- | :---- | :------- | :----- |
| Token 钱包（默认） | Muggle 指定的模型 | 从你的 Token 钱包中扣除 | ✅ 可用 |
| 本地或自托管模型 | 你的 OpenAI 兼容端点 | 模型调用由你自己承担；Token 钱包仅支付高级功能调用 | ✅ 在 `@muggleai/works` 5.11.0 及更高版本中可用 |
| 你自己的 Anthropic API 密钥 | Muggle 指定的模型，使用你的密钥 | 由 Anthropic 向你收费 | 尚未发布 |
| Claude Pro 或 Max 订阅 | — | — | ❌ 不提供——参见[常见问题](#faq) |

模型来源仅适用于在你计算机上进行的运行。云端 E2E 运行始终使用 Muggle 指定的模型和你的 Token 钱包。

## 本地或自托管模型

### 一条命令完成设置

`muggle local setup` 会在你的计算机上设置一个模型，并让 Studio 和 Claude Code 都使用它：

1. 读取你的 GPU、内存和可用磁盘空间，并推荐一个模型。
2. 如果尚未安装 Ollama，则安装它。
3. 下载模型，并按你的 GPU 调整其上下文长度。
4. 检查模型每秒至少生成 60 个 token；达不到时，在 Studio 或 Claude Code 使用它之前停止。
5. 将 Muggle Works 安装到你的编程助手中。
6. 将 Studio 的模型来源设为该本地模型。
7. 通过本地模型向 Claude Code 发送一条提示，确认它能作答。

在做出任何更改之前，它会先展示一份计划，列出模型、下载大小和你的可用磁盘空间，并只询问一次。`--dry-run` 只展示计划。再次运行会补完尚未完成的步骤。在你的 AI 助手中，运行 `/mlocalsetup`。

| 你的计算机 | 推荐模型 |
| :------------ | :---------------- |
| 显存 24 GB 或以上的 NVIDIA GPU | `qwen3.8:27b` |
| 内存 64 GB 或以上的 Apple Silicon | `qwen3.8:27b`，Muggle 尚未在这类硬件上测量 |
| 其他 | 暂无推荐。用 `--model` 指定模型，或用 `--base-url` 指向你网络中的模型服务器。 |

Claude Code 自身的设置不会被更改。要让 Claude Code 使用本地模型，请用 `ollama launch claude --model <model>` 打开它；以常规方式启动的 Claude Code 仍使用原来的模型。

在 `@muggleai/works` 5.39.0 及更高版本中可用。

### 手动设置

| 要求 | 详情 |
| :---------- | :------ |
| `@muggleai/works` | 5.26.0 或更高版本。可用 `muggle --version` 查看。 |
| 端点 | 在 `/v1` 下提供 OpenAI 兼容 Chat Completions API 的服务器——Ollama、LM Studio、vLLM 或 Text Generation Inference |
| 模型 | 必须支持图像输入：Studio 在每一步都会发送一张截图 |

测试质量取决于你选择的模型。

让 Muggle 使用你的端点和模型：

```sh
muggle llm-source --use local-model --base-url http://localhost:11434/v1 --model qwen3.8:27b
```

在保存之前，Muggle 会检查端点是否可访问、是否提供该模型，以及该模型是否接受图像。在你的 AI 助手中，`/mmodel` 的作用相同。要改回使用你的 Token 钱包，请运行 `muggle llm-source --use muggle-credit`。

该选择会以 `llmEnv` 块的形式保存在 `~/.muggle-ai/preferences.json` 中，位于顶层、与 `preferences` 并列。可以在该块中添加下列任意设置项。再次选择本地模型时会保留它们；切换到其他来源时会移除它们。

| 设置项 | 必填 | 默认值 | 说明 |
| :------ | :------: | :------ | :---------- |
| `MUGGLE_LLM_PROVIDER` | ✓ | — | `local` |
| `MUGGLE_LLM_BASE_URL` | ✓ | — | 端点网址，以 `/v1` 结尾 |
| `MUGGLE_LLM_MODEL` | ✓ | — | 端点所提供模型的 ID |
| `MUGGLE_LLM_API_KEY` | | — | 端点要求的密钥（如果端点会校验密钥） |
| `MUGGLE_LLM_MODEL_PREDICTION` | | `MUGGLE_LLM_MODEL` | 选择每一步操作的模型 |
| `MUGGLE_LLM_MODEL_SUMMARIZER` | | `MUGGLE_LLM_MODEL` | 总结步骤和运行的模型 |
| `MUGGLE_LLM_MODEL_EVAL` | | `MUGGLE_LLM_MODEL` | 评判候选用户旅程的模型 |
| `MUGGLE_LLM_MAX_TOKENS` | | `8192` | 每次回复的最大 Token 数 |
| `MUGGLE_LLM_TEMPERATURE` | | `0.1` | 采样温度 |
| `MUGGLE_LLM_TOP_P` | | 端点默认值 | 核采样 |
| `MUGGLE_LLM_TIMEOUT_MS` | | `60000` | 单次请求的超时时间（毫秒）。大多数本地硬件需要 `300000`。 |

你指定的每个模型都必须支持图像输入。图像检查只覆盖 `MUGGLE_LLM_MODEL`。

### 端点

| 运行时 | 默认 `MUGGLE_LLM_BASE_URL` |
| :------ | :---------------------------- |
| Ollama | `http://localhost:11434/v1` |
| LM Studio | `http://localhost:1234/v1` |
| vLLM | `http://localhost:8000/v1` |
| Text Generation Inference | `http://<host>:<port>/v1` |

将 `MUGGLE_LLM_MODEL` 设置为服务器所提供的确切 ID。大多数服务器会在 `<base URL>/models` 列出其模型 ID。

### 环境变量

每个设置项也可以设为 Muggle MCP 服务器的环境变量，例如 MCP 配置中 `env` 块里的一项（参见[本地测试安装与配置](local-testing/setup.md)）。在那里设置的变量会覆盖 `llmEnv` 中的同名设置。

你的 AI 助手可以读取 `preferences.json`。如果你的端点需要密钥，请将 `MUGGLE_LLM_API_KEY` 设置为环境变量，而不是写在该文件中。

### 行为

- **图像检查。** 在一次运行首次调用模型之前，Studio 会向你的模型发送一张小图片。如果该请求失败，运行就会停止。
- **不回退到云端。** 如果你的端点无法访问或返回错误，运行就会失败。Studio 绝不会切换到 Muggle 的模型。
- **计费。** 由你的端点处理的调用不会从你的 Token 钱包中扣费。除后端智能体外，唯一按次计费的是高级功能调用：每次返回令牌的 CAPTCHA 验证、每次返回邮件的测试收件箱读取、每次在共享号码上返回短信的读取，各计 5,000 Token，与模型来源无关（[订阅套餐](billing/subscription-plans.md)）。
- **Token 用完。** 钱包中没有 Token 时，需要高级功能的步骤会停止，并说明所需的功能、5,000 Token 以及充值位置。该测试结果为无法判定，而不是你的应用出错。使用你自己模型的步骤不受影响。

### 数据处理

每次模型调用（包括每一步发送的截图）都会发送到你的端点。Muggle 不会记录由你的端点处理的提示词或回复。

本地模型并不会让 Muggle Test 离线运行。以下内容仍会发送到 Muggle：

- 登录 Muggle Test
- 你的项目和测试用例，以及运行所记录的脚本
- 运行结果（当你或你的 AI 助手发布它们时）
- 来自 Studio 和 Muggle CLI 的使用遥测数据
- Muggle 的测试收件箱、电话号码和验证码识别（当测试用到它们时）；每次使用都是一次高级功能调用

你所测试的网站照常访问。

### 故障排除

来自你端点的错误可能会出现在前缀 `Failed to check or debit tokens:` 之后，即使实际上并没有扣费。请阅读该前缀后面的内容。

| 症状 | 原因 | 解决方法 |
| :------ | :---- | :-- |
| 每次运行都立即失败：`Local LLM provider selected but no baseURL is configured`（或 `no model`） | 缺少 `MUGGLE_LLM_BASE_URL` 或 `MUGGLE_LLM_MODEL` | 重新运行 `muggle llm-source` |
| `Model "<id>" does not accept image input: Connection error` | 端点未运行，或网址错误 | 启动服务器；确认网址以 `/v1` 结尾 |
| `Model "<id>" does not accept image input: 404 …` | 端点不提供该 ID | 使用 `<base URL>/models` 中列出的 ID |
| `Model "<id>" does not accept image input`，且为其他原因 | 该模型不支持视觉输入 | 换用视觉模型 |
| 请求超时 | 模型或硬件速度慢 | 将 `MUGGLE_LLM_TIMEOUT_MS` 设为 `300000` |
| 模型调用仍从你的 Token 钱包扣费 | `llmEnv` 被放在了 `preferences` 内部、`MUGGLE_LLM_PROVIDER` 不是 `local`，或 `@muggleai/works` 版本低于 5.11.0 | 重新运行 `muggle llm-source`，或升级 |

## 常见问题

**我可以使用自己的 Claude Pro 或 Max 订阅吗？**
目前不行。Anthropic 的条款禁止第三方产品处理订阅凭据：“Anthropic 不允许第三方开发者在其自己的应用中提供 Claude.ai 登录，也不允许代表其用户通过 Free、Pro 或 Max 套餐的凭据转发请求”，并且开发者“不得收集、存储或中转 Claude.ai 凭据或会话令牌”（[Claude Code 法律与合规](https://code.claude.com/docs/en/legal-and-compliance)）。Muggle Test 绝不会要求你登录 Claude 或提供会话令牌。

同一条款允许你使用自己的订阅登录未经修改的 Claude Code。但 Muggle Test 的模型调用目前并不经由它运行。

**我可以使用自己的 Anthropic API 密钥吗？**
暂时不行。相关支持正在开发中，尚未包含在任何已发布的 `@muggleai/works` 版本中。

**本地模型适用于云端 E2E 运行吗？**
不适用。云端 E2E 运行始终使用 Muggle 指定的模型和你的 Token 钱包。

## 后续步骤

| 目标 | 资源 |
| :--- | :------- |
| `preferences.json` 中的其他设置 | [偏好设置](local-testing/preferences.md) |
| MCP 服务器环境变量 | [本地测试安装与配置](local-testing/setup.md) |
| Token 钱包如何计费 | [订阅套餐](billing/subscription-plans.md) |
