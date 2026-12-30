# Use your Anthropic API key

Choose this option if you want Anthropic to bill model calls for runs on your computer. Cloud runs still use Muggle AI credit. Your model key is separate from the account you use to sign in to Muggle AI.

## Check available options

In a terminal run `muggle llm-source --json`. If **My own Anthropic API key** is missing, use [another model source](local-testing/model-sources.md) or update Muggle Works.

1. Create a key in the [Claude Console](https://platform.claude.com/).
2. Run `muggle llm-source`, choose **My own Anthropic API key** and enter the key at the hidden prompt. Leave the prompt empty to cancel. Keep the key out of chat and shell history.
3. Run `muggle llm-source --show` to verify your selection. To switch back and remove the stored key, use `muggle llm-source --use muggle-credit`.

## Local storage and CI

Muggle Works stores the key in `llm-credentials.json` under your Muggle data directory. The source choice lives in `preferences.json`. For CI, set `MUGGLE_LLM_PROVIDER=anthropic` and inject `MUGGLE_LLM_API_KEY` through a secret store. Environment variables override saved settings.
