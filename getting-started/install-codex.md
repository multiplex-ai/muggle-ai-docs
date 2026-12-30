# Check a page with Muggle Test in Codex

Install Muggle Works, then check one heading in a real browser. You can start without changing any code.

## Install

In a terminal, check for Node.js 22 or later.

```bash
node --version
```

Install the plugin in the terminal.

```bash
codex plugin marketplace add multiplex-ai/muggle-ai-works
codex plugin add muggle@muggle-works
```

Restart Codex. Review hook permissions when prompted or open `/hooks` later. Check the connection **in Codex**.

```
$muggle:muggle-status
```

Check the runner, MCP server and sign-in status. If the runner or server is unavailable, try `$muggle:muggle-repair`. You can use the plugin without a global `muggle` command.

## Before the first run

1. Start your app and open its folder in your agent. Check that the page opens on your computer. No app yet? [Try the sample project](getting-started/hands-on-workshop.md).
2. Sign in to Muggle when prompted in the browser. If the app itself requires login, use a [separate test account](how-to/testing-login-wall.md). Keep passwords out of prompts.
3. Confirm the project and address. Review [preferences](local-testing/preferences.md) for publishing results, screenshots and pull requests. To set preferences in a terminal, run `npx -y @muggleai/works init`. Adding the CI check is optional.
4. The browser runs on your computer. Model calls use Muggle AI credit by default. Review [model choices](local-testing/model-sources.md) before running.

## First Test

Replace the URL and heading with your own. Send the request in the agent.

```
$muggle:muggle-test-feature-local Open http://localhost:3000 and confirm that the heading “Welcome” is visible. Show the result and screenshot. Leave the code unchanged.
```

Open the run result and find “Welcome” in the final screenshot. If the page never opened, [check the address and port](troubleshooting/site-not-reachable.md). If the text differs, inspect the first unexpected step. Confirm the expected text before trying again.

Once the script is ready, ask your agent to **replay the same saved case**. Compare the two screenshots. You can repeat the check after a change.

## Check a change or request a build

For an existing diff, use `$muggle:muggle-test` to check affected journeys. To make a change, request a [build](concepts/how-muggle-do-works.md) with `$muggle:muggle-do` and describe the expected result. If a design pull request opens, review and merge it to approve the build. After unit tests, the implementation pull request opens before browser checks finish. Wait for the walkthrough and screenshots.

## Codex permissions and updates

Pick skills from `/skills`. Review requests for network or file access before approving them. Run `$muggle:muggle-pr-followup` for outstanding reviews and CI checks each time you want an update. In the terminal, update the marketplace with `codex plugin marketplace upgrade muggle-works`.

[Browse agent skills](local-testing/skills.md) · [Troubleshoot setup](troubleshooting/common-issues.md)
