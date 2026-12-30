# Model Sources

Studio, the browser engine that runs your local tests, calls an AI model to choose each step, summarize what happened, and judge the result. The model source decides whose model serves those calls on your computer.

## Sources

| Source | Model | Who pays | Status |
| :----- | :---- | :------- | :----- |
| Token wallet (default) | Muggle's designated models | Debited from your token wallet | ✅ Available |
| Local or self-hosted model | Your OpenAI-compatible endpoint | You for model calls; your token wallet only for advanced feature invocations | ✅ Available in `@muggleai/works` 5.11.0 and later |
| Your own Anthropic API key | Muggle's designated models, on your key | Anthropic bills you | Not yet released |
| Claude Pro or Max subscription | — | — | ❌ Not offered — see [FAQ](#faq) |

The source applies only to runs on your computer. Cloud E2E runs always use Muggle's designated models and your token wallet.

## Local or Self-Hosted Model

### One-Command Setup

`muggle local setup` sets up a model on your computer and points Studio and Claude Code at it:

1. Reads your GPU, memory and free disk, and recommends a model.
2. Installs Ollama if it is missing.
3. Downloads the model and sizes its context to fit your GPU.
4. Checks the model generates at least 60 tokens a second, and stops before Studio or Claude Code use it when it does not.
5. Installs Muggle Works into your coding agents.
6. Sets Studio's model source to the local model.
7. Sends Claude Code one prompt through the local model to confirm it answers.

Before it changes anything, it shows a plan with the model, its download size and your free disk, and asks once. `--dry-run` shows the plan only. Running it again finishes any step still missing. From your AI assistant, run `/mlocalsetup`.

| Your computer | Recommended model |
| :------------ | :---------------- |
| NVIDIA GPU with 24 GB or more | `qwen3.8:27b` |
| Apple Silicon with 64 GB or more | `qwen3.8:27b`, not yet measured by Muggle on this hardware |
| Anything else | None yet. Name a model with `--model`, or a model server on your network with `--base-url`. |

Claude Code's own settings are not changed. Open Claude Code on the local model with `ollama launch claude --model <model>`; Claude Code started the usual way keeps its usual model.

Available in `@muggleai/works` 5.39.0 and later.

### Manual Setup

| Requirement | Details |
| :---------- | :------ |
| `@muggleai/works` | 5.26.0 or later. Check with `muggle --version`. |
| Endpoint | A server exposing the OpenAI-compatible chat completions API under `/v1` — Ollama, LM Studio, vLLM, or Text Generation Inference |
| Model | Must accept image input: Studio sends a screenshot with every step |

Test quality depends on the model you choose.

Point Muggle at your endpoint and model:

```sh
muggle llm-source --use local-model --base-url http://localhost:11434/v1 --model qwen3.8:27b
```

Muggle checks that the endpoint answers and serves the model, and that the model accepts an image, before it saves the choice. From your AI assistant, `/mmodel` does the same. To return to your token wallet, run `muggle llm-source --use muggle-credit`.

The choice is saved as an `llmEnv` block in `~/.muggle-ai/preferences.json`, at the top level beside `preferences`. Add any of the settings below to that block. Choosing a local model again keeps them; switching to another source removes them.

| Setting | Required | Default | Description |
| :------ | :------: | :------ | :---------- |
| `MUGGLE_LLM_PROVIDER` | ✓ | — | `local` |
| `MUGGLE_LLM_BASE_URL` | ✓ | — | Endpoint URL, ending in `/v1` |
| `MUGGLE_LLM_MODEL` | ✓ | — | Model id the endpoint serves |
| `MUGGLE_LLM_API_KEY` | | — | Key the endpoint expects, if it checks one |
| `MUGGLE_LLM_MODEL_PREDICTION` | | `MUGGLE_LLM_MODEL` | Model that chooses each step |
| `MUGGLE_LLM_MODEL_SUMMARIZER` | | `MUGGLE_LLM_MODEL` | Model that summarizes steps and runs |
| `MUGGLE_LLM_MODEL_EVAL` | | `MUGGLE_LLM_MODEL` | Model that judges candidate use cases |
| `MUGGLE_LLM_MAX_TOKENS` | | `8192` | Maximum tokens per reply |
| `MUGGLE_LLM_TEMPERATURE` | | `0.1` | Sampling temperature |
| `MUGGLE_LLM_TOP_P` | | endpoint default | Nucleus sampling |
| `MUGGLE_LLM_TIMEOUT_MS` | | `60000` | Per-request timeout in milliseconds. Most local hardware needs `300000`. |

Every model you name must accept images. The image check covers only `MUGGLE_LLM_MODEL`.

### Endpoints

| Runtime | Default `MUGGLE_LLM_BASE_URL` |
| :------ | :---------------------------- |
| Ollama | `http://localhost:11434/v1` |
| LM Studio | `http://localhost:1234/v1` |
| vLLM | `http://localhost:8000/v1` |
| Text Generation Inference | `http://<host>:<port>/v1` |

Set `MUGGLE_LLM_MODEL` to the exact id the server serves. Most servers list their ids at `<base URL>/models`.

### Environment Variables

Each setting can also be an environment variable of the Muggle MCP server, such as an entry in the `env` block of your MCP config (see [Local Testing Setup](local-testing/setup.md)). A variable set there overrides the same name in `llmEnv`.

Your AI assistant can read `preferences.json`. If your endpoint needs a key, set `MUGGLE_LLM_API_KEY` as an environment variable rather than in the file.

### Behavior

- **Image check.** Before a run's first model call, Studio sends your model a small image. If that request fails, the run stops.
- **No cloud fallback.** If your endpoint is unreachable or returns an error, the run fails. Studio never switches to Muggle's models.
- **Billing.** Calls served by your endpoint are not debited from your token wallet. Besides the backend's agents, the only per-use charges are advanced feature invocations: each CAPTCHA solve that returns a token, test inbox read that returns a message and SMS read on the shared number that returns a message costs 5,000 tokens, whatever the model source ([Subscription Plans](billing/subscription-plans.md)).
- **Out of tokens.** When your wallet has no tokens left, a step that needs an advanced feature stops, naming the feature, the 5,000 tokens it needs and where to top up. The test's result is inconclusive, not a failure of your app. Steps on your own model are not affected.

### Data Handling

Every model call, including the screenshot sent with each step, goes to your endpoint. Muggle does not record the prompts or replies your endpoint serves.

A local model does not take Muggle Test offline. These still reach Muggle:

- Signing in to Muggle Test
- Your projects and test cases, and the scripts a run records
- Run results, when you or your AI assistant publish them
- Usage telemetry from Studio and the Muggle CLI
- Muggle's test inboxes, phone numbers and captcha solving, when a test uses them; each use is an advanced feature invocation

The site you test is reached as usual.

### Troubleshooting

Errors from your endpoint can appear after the prefix `Failed to check or debit tokens:` even though nothing is debited. Read the text after it.

| Symptom | Cause | Fix |
| :------ | :---- | :-- |
| Every run fails immediately: `Local LLM provider selected but no baseURL is configured` (or `no model`) | `MUGGLE_LLM_BASE_URL` or `MUGGLE_LLM_MODEL` missing | Run `muggle llm-source` again |
| `Model "<id>" does not accept image input: Connection error` | Endpoint not running, or wrong URL | Start the server; check the URL ends in `/v1` |
| `Model "<id>" does not accept image input: 404 …` | The endpoint does not serve that id | Use an id from `<base URL>/models` |
| `Model "<id>" does not accept image input` with any other cause | The model has no vision support | Switch to a vision model |
| Requests time out | Slow model or hardware | Set `MUGGLE_LLM_TIMEOUT_MS` to `300000` |
| Model calls still debit your token wallet | `llmEnv` placed inside `preferences`, `MUGGLE_LLM_PROVIDER` not `local`, or `@muggleai/works` older than 5.11.0 | Run `muggle llm-source` again, or upgrade |

## FAQ

**Can I use my Claude Pro or Max subscription?**
Not today. Anthropic's terms bar third-party products from handling subscription credentials: "Anthropic does not permit third-party developers to offer Claude.ai login into their own applications, or to route requests through Free, Pro, or Max plan credentials on behalf of their users," and developers "may not collect, store, or intermediate Claude.ai credentials or session tokens" ([Claude Code legal and compliance](https://code.claude.com/docs/en/legal-and-compliance)). Muggle Test never asks for a Claude sign-in or session token.

The same terms let you sign in to the unmodified Claude Code with your own subscription. Muggle Test's model calls do not currently run through it.

**Can I use my own Anthropic API key?**
Not yet. Support is in development and not in any released version of `@muggleai/works`.

**Does a local model apply to cloud E2E runs?**
No. Cloud E2E runs always use Muggle's designated models and your token wallet.

## Next Steps

| Goal | Resource |
| :--- | :------- |
| Other settings in `preferences.json` | [Preferences](local-testing/preferences.md) |
| MCP server environment variables | [Local Testing Setup](local-testing/setup.md) |
| How the token wallet is billed | [Subscription Plans](billing/subscription-plans.md) |
