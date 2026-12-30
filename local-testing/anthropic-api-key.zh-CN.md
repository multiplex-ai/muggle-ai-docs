# 使用自己的 Anthropic API 密钥

如果希望本机运行的模型调用由 Anthropic 计费，可以选择此选项。云端运行仍使用 Muggle AI 额度。模型密钥与登录 Muggle AI 的账号分开。

## 查看可用选项

在终端运行 `muggle llm-source --json`。如果没有 **My own Anthropic API key** 选项，请选择[其他模型来源](local-testing/model-sources.md)或更新 Muggle Works。

1. 在 [Claude Console](https://platform.claude.com/) 创建密钥。
2. 运行 `muggle llm-source`，选择 **My own Anthropic API key**，在隐藏输入提示处填写密钥。留空即可取消。请勿将密钥写进聊天或命令历史。
3. 运行 `muggle llm-source --show` 检查选择。要切换回 Muggle AI 额度并删除已保存的密钥，请运行 `muggle llm-source --use muggle-credit`。

## 本地存储和持续集成

Muggle Works 将密钥保存在 Muggle 数据目录中的 `llm-credentials.json`，来源选项保存在 `preferences.json`。在持续集成中，设置 `MUGGLE_LLM_PROVIDER=anthropic` 并通过密钥管理器注入 `MUGGLE_LLM_API_KEY`。环境变量优先于已保存的设置。
