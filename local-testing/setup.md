# Local Testing Setup

For a first run, [choose your coding agent](getting-started/mcp-quickstart.md). Use this reference for manual setup. If your plugin works, skip the global install and manual registration.

## On This Page

| Section | Description |
| :------ | :---------- |
| [Prerequisites](#prerequisites) | What you need before starting |
| [Step 1: Install](#step-1-install) | Install the package |
| [Step 2: Configure Your AI Assistant](#step-2-configure-your-ai-assistant) | Per-platform MCP config (Claude Code, Cursor, Antigravity) |
| [Step 3: Restart Your AI Assistant](#step-3-restart-your-ai-assistant) | Load the new config |
| [Step 4: Verify the Connection](#step-4-verify-the-connection) | Confirm it works |
| [Running Your First Test](#running-your-first-test) | Create a project and test |
| [CLI Commands](#cli-commands) | Available command-line utilities |
| [Configuration Options](#configuration-options) | Environment variables and custom settings |
| [Authentication](#authentication) | Sign in to run tests |
| [Data Storage](#data-storage) | Where local data lives |
| [Troubleshooting](#troubleshooting) | Common issues and fixes |
| [Next Steps](#next-steps) | Further reading |

## Prerequisites

| Requirement | Details |
| :---------- | :------ |
| **Node.js** | Version 22 or later |
| **MCP Client** | Claude Code, Cursor, Antigravity, or any MCP-compatible assistant |
| **Disk Space** | ~500MB for packages (includes bundled browser engine) |

## Step 1: Install

Follow one guide. If Muggle Works is already installed, check the connection and skip installation.

| Agent | Check the connection |
| :--- | :--- |
| [Claude Code](getting-started/install-claude-code.md) | `/muggle:muggle-status` |
| [Codex](getting-started/install-codex.md) | `$muggle:muggle-status` |
| [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) | `muggle doctor` |
| [Windsurf and other MCP clients](getting-started/install-other-mcp-clients.md) | Ask the assistant to check the Muggle connection. |

For the standalone CLI, run `npm install -g @muggleai/works` in a terminal. Use `muggle host list` to check registration.

## Step 2: Configure Your AI Assistant

### Cursor IDE

**No manual configuration needed.** The npm install automatically adds the muggle server to `~/.cursor/mcp.json`. Just restart Cursor after install.

To customize (e.g., local-only mode), edit `~/.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve", "--local"]
    }
  }
}
```

### Antigravity

Edit `~/.gemini/antigravity/mcp_config.json` (or open the Agent panel → **MCP Servers** → **Manage MCP Servers** → **View raw config**):

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve"]
    }
  }
}
```

**For local testing only** (no cloud features):

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve", "--local"]
    }
  }
}
```

### Claude Desktop

Edit your Claude Desktop configuration:

| Platform | Config File Location |
| :------- | :------------------- |
| macOS | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| Windows | `%APPDATA%\Claude\claude_desktop_config.json` |

```json
{
  "mcpServers": {
    "muggle": {
      "command": "muggle",
      "args": ["serve"]
    }
  }
}
```

## Step 3: Restart Your AI Assistant

Restart your MCP client (Cursor, Antigravity, or Claude Desktop) to load the new MCP server configuration. Claude Code users can skip this step.

## Step 4: Verify the Connection

| Platform | How to verify |
| :------- | :------------ |
| **Claude Code** | Run `/muggle:muggle-status` |
| **Cursor** | Ask your assistant: **"Check the Muggle Test status"** |
| **Antigravity** | Ask your agent: **"Check the Muggle Test status"** |
| **Claude Desktop** | Ask your assistant: **"Check the Muggle Test status"** |

## Running Your First Test

1. Open the app in your browser. Copy its exact address, including the port. Pick a visible heading and open the project folder in your agent.
2. Review the target project and [preferences](local-testing/preferences.md) for publishing results or posting to a pull request. Sign in through the browser when prompted. The [default model](local-testing/model-sources.md) uses Muggle AI credit even when the browser runs locally.
3. Replace the example address and heading. Send the request in your agent.

> Use Muggle to open http://localhost:3000 and check that the heading “Welcome” is visible. Show the result and screenshot. Leave the code unchanged.

For a single feature, prefix the request with `/muggle:muggle-test-feature-local` in Claude Code or `$muggle:muggle-test-feature-local` in Codex.

## CLI Commands

The `muggle` command provides helpful utilities:

| Command | Description |
| :------ | :---------- |
| `muggle serve` | Start the MCP server (default: all tools) |
| `muggle serve --local` | Start with local tools only |
| `muggle serve --e2e` | Start with cloud E2E acceptance tools only |
| `muggle setup` | Download/install the browser engine |
| `muggle setup --force` | Force re-download even if installed |
| `muggle doctor` | Check installation and diagnose issues |
| `muggle login` | Authenticate with Muggle AI |
| `muggle logout` | Clear stored credentials |
| `muggle status` | Show authentication status |

## Configuration Options

### Environment Variables

You can customize behavior with environment variables in your MCP config:

| Variable | Default | Description |
| :------- | :------ | :---------- |
| `LOG_LEVEL` | `info` | Logging verbosity (`debug`, `info`, `warn`, `error`) |
| `ELECTRON_APP_PATH` | (auto-downloaded) | Custom path to browser engine executable |
| `MUGGLE_API_KEY` | - | API key for cloud features |
| `PROMPT_SERVICE_BASE_URL` | (production) | Override the prompt service URL |
| `MUGGLE_LLM_*` | - | Run local tests on your own model; see [Model Sources](local-testing/model-sources.md) |

## Authentication

Sign in through the browser to use your saved projects. For unattended runs with `muggle serve`, supply `MUGGLE_API_KEY` through a secret manager or pipe a key into `muggle login --api-key-stdin`. An environment key overrides the saved login. Remove an expired value and restart the client before signing in again. The hosted gateway uses the `x-api-key` header. Keep keys out of chat and version control.

### Device Code Flow

1. Ask your assistant: "Log in to Muggle Test"
2. You'll receive a URL and code to open in your browser
3. Complete login in your browser
4. The assistant polls for completion automatically

## Data Storage

Run results, preferences, and credentials are stored locally in `~/.muggle-ai/`. Projects, use cases, and test cases live in your Muggle Test cloud account, not on disk.

```
~/.muggle-ai/
├── auth.json                    # Authentication tokens
├── credentials.json             # API credentials
├── preferences.json             # Your testing preferences
├── electron-app/                # Browser automation engine
│   └── {version}/
└── sessions/                    # Local run results and screenshots
    └── {session_id}/
        ├── result.json
        └── screenshots/
```

## Troubleshooting

### Tools Not Appearing

| Check | Solution |
| :---- | :------- |
| Package installed? | Run `npm list -g @muggleai/works` |
| Config correct? | Verify JSON syntax in your platform's config file |
| Client restarted? | Restart your MCP client after config changes |
| Node version? | Ensure Node.js 22+ is installed (`node --version`) |

**Platform config paths:**

| Platform | Config file |
| :------- | :---------- |
| Claude Code | Managed via plugin system |
| Cursor | `~/.cursor/mcp.json` |
| Antigravity | `~/.gemini/antigravity/mcp_config.json` |
| Claude Desktop (macOS) | `~/Library/Application Support/Claude/claude_desktop_config.json` |
| Claude Desktop (Windows) | `%APPDATA%\Claude\claude_desktop_config.json` |

### "Electron-app not found"

The browser engine is downloaded automatically during installation. If you see this error:

| Check | Solution |
| :---- | :------- |
| Download failed? | Run `muggle setup` to retry download |
| Network issues? | Check your internet connection and proxy settings |
| Custom location? | Set `ELECTRON_APP_PATH` environment variable |
| Platform supported? | macOS (arm64, x64), Windows (x64), and Linux (x64) are supported |

### "Download failed with status 404"

This means the release asset wasn't found. Common causes:

| Cause | Solution |
| :---- | :------- |
| New version not published | Check [available releases](https://github.com/multiplex-ai/muggle-ai-works/releases) |
| Development version | For local development, build manually (see below) |

**Building from source (for developers):**

```bash
git clone https://github.com/multiplex-ai/muggle-ai-works
cd muggle-ai-works
npm install
npm run build
```

Or set the `ELECTRON_APP_PATH` environment variable in your MCP config.

### Authentication Errors

| Error | Solution |
| :---- | :------- |
| "Device code expired" | Codes are valid for 15 minutes. Start login again. |
| "Authorization pending" | Complete the browser login, then check status. |
| Token expired | Run `muggle login` to get a new token. |

For more troubleshooting help, see [Common Issues](troubleshooting/common-issues.md).

## Next Steps

- **[Local Testing Overview](overview.md)** — Understanding the architecture
- **[Available Tools](tools-reference.md)** — Learn what tools are available
- **[Example Workflows](examples.md)** — Common testing patterns
- **[Agent Skills](skills.md)** — Pre-built testing workflows
