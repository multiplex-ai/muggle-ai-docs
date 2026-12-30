# Try the sample project

Check the homepage of a working website without editing code. Compare two runs, then decide whether to ask your agent for a change and review a pull request.

## Before You Start

In a terminal, check `node --version` for Node.js 22 or later and `git --version` for Git. For the sample, install the [GitHub CLI](https://cli.github.com) and check `gh auth status`. If needed, sign in with `gh auth login`.

## Install

Follow the install and connection check for [Claude Code](getting-started/install-claude-code.md#install), [Codex](getting-started/install-codex.md#install), [Cursor](getting-started/install-cursor.md#install) or [another client](getting-started/mcp-quickstart.md). Return here for the example.

## Start the sample

Run these commands in a terminal. The first creates a fork in your GitHub account and downloads a copy. You can use the fork for a pull request later.

```bash
gh repo fork multiplex-ai/company-website --clone
cd company-website
npm start
```

Open the printed URL, usually `http://localhost:8000`. Keep the terminal open. Open the `company-website` folder in your agent. Already have an app? Start it as usual and substitute the address and heading from your own page. For a public deployment, [check the site from the dashboard](getting-started/quickstart-running-tests.md).

## Check the heading without editing code

Confirm the selected project, URL and [publishing preferences](local-testing/preferences.md) for results and pull requests. Sign in to Muggle when prompted. Local runs use Muggle AI credit for model calls by default.

Send the following request in Claude Code. In Codex, replace the first command with `$muggle:muggle-test-feature-local`. In Cursor, start with `Use muggle-test-feature-local to`.

```
/muggle:muggle-test-feature-local Open http://localhost:8000 and check that the homepage heading reads “Multiplex AI — Agentic AI for creators and teams.” Show the final screenshot and result. Leave the code unchanged.
```

Open the result and compare the visible heading with the expected text. If the site has changed, confirm what the heading should say. Once the script is ready, ask the agent to replay the same saved test case. Check that the second run reaches the same screen.

## Optional change and pull request

Confirm the startup message points to your fork. Send the request in Claude Code. For Codex use `$muggle:muggle-do`. For Cursor start with `Use muggle-do to`.

```
/muggle:muggle-do Change the homepage heading to “Multiplex AI workshop”. Verify the new heading in a real browser at http://localhost:8000. Open a pull request on my fork.
```

If a design pull request opens, review it and merge it only when you approve the plan. The agent builds the change and runs unit tests. The implementation pull request opens before browser acceptance finishes.

## Review your result

Read the walkthrough on the implementation pull request. Check that the final screenshot shows **Multiplex AI workshop**. The original case expects the old heading, so update its expectation before using it to check the new wording. Replay the updated case after your next change.

## Troubleshooting

| Problem | Next step |
| :--- | :--- |
| Port 8000 is busy | Use the free port printed by `npm start` in both prompts. |
| Browser cannot connect | Keep the server running and open the exact printed URL on your computer. |
| The clone points upstream | Stop the server with Ctrl+C. Run `gh repo fork --remote` in the folder, restart and confirm the target. |
| The agent cannot find Muggle | Restart the agent and repeat its install check. |
| The run stopped early | Check the first unexpected step and screenshot. Correct the setup, then retry one case. |

[Find another task](getting-started/what-you-can-do.md) · [How Muggle Do works](concepts/how-muggle-do-works.md)
