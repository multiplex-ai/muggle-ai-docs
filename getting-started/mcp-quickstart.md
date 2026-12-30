# Check a local app with your coding agent

Run one check where your app opens. You need a running app, Node.js 22 or later and a Muggle AI account. You can start without changing any code.

Have a public URL? [Start in the dashboard](getting-started/quickstart-running-tests.md). No app yet? [Try the workshop](getting-started/hands-on-workshop.md).

## Choose your coding agent

Follow one guide. If Muggle Works is already installed, check the connection and skip installation.

| Agent | Check the connection |
| :--- | :--- |
| [Claude Code](getting-started/install-claude-code.md) | `/muggle:muggle-status` |
| [Codex](getting-started/install-codex.md) | `$muggle:muggle-status` |
| [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) | `muggle doctor` |
| [Windsurf and other MCP clients](getting-started/install-other-mcp-clients.md) | Ask the assistant to check the Muggle connection. |

## Run your first test

1. Open the app in your browser. Copy its exact address, including the port. Pick a visible heading and open the project folder in your agent.
2. Review the target project and [preferences](local-testing/preferences.md) for publishing results or posting to a pull request. Sign in through the browser when prompted. The [default model](local-testing/model-sources.md) uses Muggle AI credit even when the browser runs locally.
3. Replace the example address and heading. Send the request in your agent.

> Use Muggle to open http://localhost:3000 and check that the heading “Welcome” is visible. Show the result and screenshot. Leave the code unchanged.

For a single feature, prefix the request with `/muggle:muggle-test-feature-local` in Claude Code or `$muggle:muggle-test-feature-local` in Codex.

## Read the result

Look for the expected heading in the final screenshot. If the run stopped early, inspect the first failed step and check the port or [test login](how-to/testing-login-wall.md). After a change, ask your agent to replay the saved case and compare screenshots.

[Connection help](local-testing/setup.md) · [Manual MCP setup and hosted gateway](mcp/mcp-installation.md) · [More examples](local-testing/examples.md)
