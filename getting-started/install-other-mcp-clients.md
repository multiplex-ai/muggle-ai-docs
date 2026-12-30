# Check a page with Muggle Test in Windsurf and other MCP clients

Install Muggle Works, then check one heading in a real browser. You can start without changing any code.

## Install

In a terminal, check for Node.js 22 or later.

```bash
node --version
```

Install in the terminal. The installer registers Muggle in supported clients it detects.

```bash
npm install -g @muggleai/works
```

Restart your client, then run both checks in the terminal.

```bash
muggle doctor
muggle host list
```

Check the runner and sign-in status. If the runner is missing, run `muggle setup --force`. Check the host list before adding a server yourself.

If Windsurf appears as installed, check for the connected `muggle` server in its MCP settings. For a missing registration, run `muggle host install --host windsurf` and restart Windsurf.

For a client absent from the list, run `muggle host print`. Add the server once using the [manual setup guide](mcp/mcp-installation.md). Restart the client and check that Muggle tools appear. Clients without native skills can use plain-language requests.

## Before the first run

1. Start your app and open its folder in your agent. Check that the page opens on your computer. No app yet? [Try the sample project](getting-started/hands-on-workshop.md).
2. Sign in to Muggle when prompted in the browser. If the app itself requires login, use a [separate test account](how-to/testing-login-wall.md). Keep passwords out of prompts.
3. Confirm the project and address. Review [preferences](local-testing/preferences.md) for publishing results, screenshots and pull requests. To set preferences in a terminal, run `muggle init`. Adding the CI check is optional.
4. The browser runs on your computer. Model calls use Muggle AI credit by default. Review [model choices](local-testing/model-sources.md) before running.

## First Test

Replace the URL and heading with your own. Send the request in the agent.

```
Use Muggle to open http://localhost:3000 and confirm that the heading “Welcome” is visible. Show the result and screenshot. Leave the code unchanged.
```

Open the run result and find “Welcome” in the final screenshot. If the page never opened, [check the address and port](troubleshooting/site-not-reachable.md). If the text differs, inspect the first unexpected step. Confirm the expected text before trying again.

Once the script is ready, ask your agent to **replay the same saved case**. Compare the two screenshots. You can repeat the check after a change.

For an existing change, describe the affected journey and ask Muggle to replay its saved case. [Explore more tasks](getting-started/what-you-can-do.md).

[Browse agent skills](local-testing/skills.md) · [Troubleshoot setup](troubleshooting/common-issues.md)
