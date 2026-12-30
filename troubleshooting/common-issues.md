# Common Issues & Fixes

If you received a link, [open your saved report](getting-started/open-a-report.md). For a new check, start with [one website test](getting-started/quickstart-running-tests.md). A run that stops before reaching the feature cannot confirm a defect in it.

| What you see | What to try |
| :--- | :--- |
| The scan cannot open the site | Check the scheme, host and port. [Run locally or correct the saved URL](troubleshooting/site-not-reachable.md). |
| The first step is a sign-in screen | Set up a [test login](how-to/testing-login-wall.md). Check support for [verification codes](how-to/testing-two-factor-login.md) or [CAPTCHA](how-to/testing-captcha-wall.md). Keep secrets out of prompts. |
| The wallet or plan prevents a run | Check [limits](billing/quotas-and-limits.md) and [billing status](billing/billing-suspension-and-recovery.md) for the current workspace. If the balance is too low, [review top-up options](billing/topping-up.md). |
| Recording failed | Check the starting page, account and instructions. Correct them and regenerate the script before replaying. |
| Replay failed | Find the first unexpected screen. Check the URL and test data. If the problem repeats with the correct setup, share what you expected, what happened and a screenshot of that step. |
| The check passed | Compare the final screenshot with the expected screen. Keep the case to replay after a change. |

## On This Page

| Section | Description |
| :------ | :---------- |
| [Login Keeps Failing](#login-keeps-failing) | Test account and credential issues |
| [Pages Not Discovered by Website Scan](#pages-not-discovered-by-website-scan) | Missing flows in scan results |
| [Tests Are Flaky](#tests-are-flaky) | Intermittent pass/fail |
| [API Authentication Errors](#api-authentication-errors) | 401/403 responses |
| [Timeouts During Test Runs](#timeouts-during-test-runs) | Stuck or hanging tests |
| [Reports Not Generating](#reports-not-generating) | Empty or missing reports |
| [CAPTCHA Blocking Tests](#captcha-blocking-tests) | CAPTCHA challenges during tests |
| [MCP &amp; Local Testing Issues](#mcp--local-testing-issues) | Electron, downloads, tools, browser, auth |
| [Getting More Help](#getting-more-help) | Support channels |

## Login Keeps Failing

**Symptoms:**

- Tests cannot get past the login page
- Reports show repeated failures on the first step

**Diagnosis & Solutions:**

| Check                | Solution                                               |
| :------------------- | :----------------------------------------------------- |
| Base URL correct?    | Verify URL is reachable from public internet           |
| Credentials current? | Update under **Credentials**; see [Setting a Project's Login Method](how-to/project-login-method.md) |
| 2FA enabled?         | Follow [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md) |
| SSO-only login?      | Point to a staging environment that allows password login |
| Wrong account?       | Check the test's **Run as** pin; see [Pinning an Account to a Test](how-to/pinning-test-account.md) |
| Account locked?      | Reset test account or create new one                   |

## Pages Not Discovered by Website Scan

**Symptoms:**

- Important areas of your app never appear as candidate flows
- Critical features missing from discovered scenarios

**Diagnosis & Solutions:**

| Check                    | Solution                                     |
| :----------------------- | :------------------------------------------- |
| Pages reachable?         | Ensure links/buttons lead to important flows |
| Need more starting URLs? | Add additional URLs (e.g., `/app/dashboard`) |
| Permissions missing?     | Enable feature flags for test account        |
| Behind authentication?   | Provide valid credentials                    |

## Tests Are Flaky

**Symptoms:**

- Same script sometimes passes, sometimes fails
- No code changes between runs

**Diagnosis & Solutions:**

| Check                     | Solution                              |
| :------------------------ | :------------------------------------ |
| Live data changing?       | Use stable test data or seed data     |
| Background jobs running?  | Ensure UI is stable during tests      |
| Timing issues?            | Contact support with failing run link |
| Third-party dependencies? | Mock or stub external services        |

## API Authentication Errors

**Symptoms:**

- `401 Unauthorized` responses
- `403 Forbidden` responses

**Diagnosis & Solutions:**

| Check                  | Solution                                            |
| :--------------------- | :-------------------------------------------------- |
| API key correct?       | Verify key matches dashboard                        |
| Key expired?           | Regenerate in **Settings → API Keys**               |
| Wrong environment?     | Check key matches target environment                |
| Header format correct? | Use `Authorization: Bearer KEY` or `x-api-key: KEY` |

## Timeouts During Test Runs

**Symptoms:**

- Tests never complete
- Status stuck on `running`

**Diagnosis & Solutions:**

| Check            | Solution                            |
| :--------------- | :---------------------------------- |
| Site responding? | Verify target environment is up     |
| Too many tests?  | Run smaller batches                 |
| Network issues?  | Check firewall/proxy settings       |
| Heavy pages?     | Simplify flows or increase timeouts |

## Reports Not Generating

**Symptoms:**

- Report tab shows no data
- API returns empty report

**Diagnosis & Solutions:**

| Check              | Solution                                |
| :----------------- | :-------------------------------------- |
| Run completed?     | Wait for `completed` or `failed` status |
| Permissions?       | Verify account has report access        |
| Recent runs exist? | Run tests first before viewing reports  |

## CAPTCHA Blocking Tests

Keep login protections enabled. [Check which challenges are supported](how-to/testing-captcha-wall.md) and review the [CAPTCHA guide](concepts/automated-captcha-handling.md). If a supported challenge blocks the run, send support the run ID and challenge type.

## MCP & Local Testing Issues

Check the [guide for your agent](getting-started/mcp-quickstart.md) first. In Claude Code use `/muggle:muggle-status`. In Codex use `$muggle:muggle-status`. The terminal commands below assume the global CLI. With a plugin alone, replace `muggle` with `npx -y @muggleai/works`, for example `npx -y @muggleai/works doctor`.

### Electron-app Not Found

**Symptoms:**

- Error: "Electron-app not found"
- Test execution fails immediately

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Installation complete? | Run `muggle doctor` to check status |
| Download failed? | Run `muggle setup` to retry |
| Network blocked? | Check firewall/proxy settings |

### Download Failed with 404

**Symptoms:**

- Setup fails with "Download failed with status 404"
- Cannot install electron-app binary

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Release published? | Check [releases page](https://github.com/multiplex-ai/muggle-ai-works/releases) |
| Version mismatch? | Ensure package version matches available releases |

### MCP Tools Not Appearing

**Symptoms:**

- AI assistant doesn't recognize `muggle-local-*` or `muggle-remote-*` tools
- "Tool not found" errors

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Config correct? | Verify JSON syntax in your platform's config file |
| Client restarted? | Restart your MCP client after config changes |
| Node version? | Ensure Node.js 22+ is installed |
| Run diagnostics | Execute `muggle doctor` to identify issues |

### Browser Engine Not Available

**Symptoms:**

- Error: "Browser engine not available"
- Test execution hangs

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Browser engine installed? | Run `muggle setup` |
| Port conflict? | Check if another process is using the port |
| Permissions? | Ensure electron-app has execute permissions |

### Authentication Issues

Sign in to Muggle AI in the browser when prompted, or run `muggle login`. Your app’s [test login](how-to/project-login-method.md) is separate. For unattended `muggle serve`, supply `MUGGLE_API_KEY` from a secret store or use `muggle login --api-key-stdin`. A stale environment value can override a saved sign-in. Check the proxy and firewall if sign-in cannot connect. The [remote gateway](mcp/mcp-installation.md) uses the `x-api-key` header. Never paste secrets into a prompt or support ticket.

## Getting More Help

If these solutions don't resolve your issue:

| Resource                  | When to Use                     |
| :------------------------ | :------------------------------ |
| **In-app chat**           | Quick questions, account issues |
| **support@muggle-ai.com** | Detailed technical issues       |
| **Include run link**      | Helps us investigate faster     |

When contacting support, include:

- Project ID
- Run ID (if applicable)
- Steps to reproduce
- Screenshots or error messages
