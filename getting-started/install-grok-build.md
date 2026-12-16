# Muggle Test in Grok Build

Install the Muggle Works package to let xAI's Grok Build use your site in a real browser and fix what breaks. Grok Build gets the MCP tools and the skills, served by the MCP server. Requires Node.js 22 or later.

## Install

```bash
npm install -g @muggleai/works
```

The postinstall finds Grok Build by its home directory, `~/.grok` (or `$GROK_HOME`), and adds the `muggle` MCP server to `~/.grok/config.toml`. Every other server and setting in the file stays as it was. Restart Grok Build.

Installed Grok Build after Muggle Works? Register it on its own:

```bash
muggle host install --host grok-build
```

If `muggle host list` does not list Grok Build, update Muggle Works with the same `npm install -g @muggleai/works`, or add the server by hand.

### Add the Server by Hand

Append this table to `~/.grok/config.toml` (`$GROK_HOME/config.toml` when `GROK_HOME` is set):

```toml
[mcp_servers.muggle]
command = "muggle"
args = ["serve"]
env = { MUGGLE_MCP_HOST = "grok-build" }
```

`muggle host print --host grok-build` prints the same table.

### Confirm Grok Build Loads It

```bash
grok mcp list
grok mcp doctor muggle
```

`grok mcp list` shows `muggle: muggle serve`. `grok mcp doctor muggle` starts the server and reports the handshake and the number of tools it found; a healthy install ends with `Found 1 healthy, 0 failing`.

## Setup

```bash
muggle init
```

`muggle init` explains how the harness works, saves your preferences, and offers to install the pull-request walkthrough check. Then confirm the install is healthy:

```bash
muggle doctor
```

If something is broken, run `muggle setup --force`.

## First Test

Ask Grok Build to run the `muggle-test` skill:

> "Use muggle-test to test my changes"

`muggle-test` detects your changes (local diff, branch, or PR), maps them to the user flows they affect, and drives a real browser through those flows on localhost or a preview URL.

## Fixing What Breaks

Ask Grok Build to run the `muggle-do` skill with your request:

> "Use muggle-do to add a logout button to the header"

`muggle-do` takes a request from requirements to a pull request: it builds the change, runs the unit tests, runs browser acceptance on the affected flows, repairs failures, and opens the PR with screenshots attached.

## Sign-In

The first protected call opens a browser with a verification code. Sign in, and the call continues. Credentials persist in `~/.muggle-ai/`. To sign in ahead of time, run `muggle login`.

## Grok Build Differences

| Area | Behavior |
| :--- | :------- |
| Skills | Served by the MCP server: Grok Build's agent opens a skill by name through the `muggle-local-skill-get` tool, so nothing is copied into `~/.grok` |
| Guardrail hooks | None. The pull-request walkthrough check still gates every PR in CI |
| Long local runs | Grok Build allows 6,000 seconds per MCP call by default, so local browser runs are not cut off |
| PR watching | Run the `muggle-pr-followup` skill to handle what is outstanding on a PR; it does not wake Grok Build in the background |

## Uninstall

```bash
muggle host uninstall --host grok-build
```

This removes the `[mcp_servers.muggle]` table and nothing else from `~/.grok/config.toml`.

## Next Steps

- **[Agent Skills](local-testing/skills.md)** — Every skill and when to use it
- **[How Muggle Do Works](concepts/how-muggle-do-works.md)** — The build-test-fix cycle
- **[Common Issues](troubleshooting/common-issues.md)** — Fixes for frequent problems
