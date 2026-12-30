# What you can do with Muggle Works

[Check one page first](getting-started/mcp-quickstart.md) or [try the sample project](getting-started/hands-on-workshop.md). Use the table when you know which task comes next.

Copy the command for your agent. In Cursor and Grok Build, ask the agent to use the named skill. With other MCP clients, describe the task and the result you expect.

## Install

[Claude Code](getting-started/install-claude-code.md) · [Codex](getting-started/install-codex.md) · [Cursor](getting-started/install-cursor.md) · [Grok Build](getting-started/install-grok-build.md) · [Windsurf / MCP](getting-started/install-other-mcp-clients.md)

| Task | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| Check the installation | `/muggle:muggle-status` | `$muggle:muggle-status` | `muggle-status` |
| Sign in to Muggle | `/muggle:muggle-login` | `$muggle:muggle-login` | `muggle-login` |
| Save preferences and optionally add CI | `/muggle:muggle-init` | `$muggle:muggle-init` | `muggle-init` |

## Project setup

| Task | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| Create a project | `/muggle:muggle-project-create` | `$muggle:muggle-project-create` | `muggle-project-create` |
| Import existing tests | `/muggle:muggle-test-import` | `$muggle:muggle-test-import` | `muggle-test-import` |
| Import requirements | `/muggle:muggle-prd-import` | `$muggle:muggle-prd-import` | `muggle-prd-import` |

## Testing and building

| Task | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| Check local services | `/muggle:muggle-test-prepare` | `$muggle:muggle-test-prepare` | `muggle-test-prepare` |
| Check one local journey without editing code | `/muggle:muggle-test-feature-local` | `$muggle:muggle-test-feature-local` | `muggle-test-feature-local` |
| Test an existing diff | `/muggle:muggle-test` | `$muggle:muggle-test` | `muggle-test` |
| Open a local run result | `/muggle:muggle-run-view` | `$muggle:muggle-run-view` | `muggle-run-view` |
| Flag an incorrect step | `/muggle:muggle-feedback` | `$muggle:muggle-feedback` | `muggle-feedback` |
| Generate missing scripts | `/muggle:muggle-test-regenerate-missing` | `$muggle:muggle-test-regenerate-missing` | `muggle-test-regenerate-missing` |
| Request a code change and pull request | `/muggle:muggle-do` | `$muggle:muggle-do` | `muggle-do` |

## Pull requests

| Task | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| Post results with screenshots | `/muggle:muggle-pr-visual-walkthrough` | `$muggle:muggle-pr-visual-walkthrough` | `muggle-pr-visual-walkthrough` |
| Follow up on reviews and CI | `/muggle:muggle-pr-followup` | `$muggle:muggle-pr-followup` | `muggle-pr-followup` |
| Install the CI walkthrough check | `/muggle:muggle-ci-install` | `$muggle:muggle-ci-install` | `muggle-ci-install` |

## Account and maintenance

| Task | Claude Code | Codex | Cursor / Grok Build |
| :--- | :--- | :--- | :--- |
| Check a balance or review top-up options | `/muggle:muggle-billing` | `$muggle:muggle-billing` | `muggle-billing` |
| Change preferences | `/muggle:muggle-preferences` | `$muggle:muggle-preferences` | `muggle-preferences` |
| Repair an installation | `/muggle:muggle-repair` | `$muggle:muggle-repair` | `muggle-repair` |
| Update Muggle Works | `/muggle:muggle-upgrade` | `$muggle:muggle-upgrade` | `muggle-upgrade` |
| Remove old runner versions | `/muggle:muggle-cleanup` | `$muggle:muggle-cleanup` | `muggle-cleanup` |
| Sign out | `/muggle:muggle-logout` | `$muggle:muggle-logout` | `muggle-logout` |

## Other tasks

Ask your agent to scan a site you can test, edit a case, run a suite or suggest a schedule. Confirm the scope and credit before starting bulk runs. Use a [dedicated test login](how-to/testing-login-wall.md) for protected pages. Keep credentials out of chat.

- [Run tests from CI](mcp/mcp-cicd-integration.md)
- [Invite teammates under Organization → Members](billing/enterprise-organizations.md)
- [Resolve a setup problem](troubleshooting/common-issues.md)
