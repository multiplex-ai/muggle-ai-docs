# Common Issues & Fixes

This page lists frequent issues and quick checks to resolve them.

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

**Symptoms:**

- Tests fail on pages with CAPTCHA challenges
- Agent requests user intervention for CAPTCHA

**Diagnosis & Solutions:**

| Check                       | Solution                                                              |
| :-------------------------- | :-------------------------------------------------------------------- |
| Supported CAPTCHA type?     | See [Automated CAPTCHA Handling](concepts/automated-captcha-handling.md) for supported types |
| Slider or audio CAPTCHA?    | These are not yet supported; consider testing on staging without them |
| New CAPTCHA implementation? | Contact support with details about the CAPTCHA type                   |
| Frequent CAPTCHA triggers?  | Your test account may be flagged; try a new account or whitelist IP   |

**Tip:** If possible, disable CAPTCHAs on your staging environment for faster, more reliable test execution.

## MCP & Local Testing Issues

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
| Custom binary? | Set `ELECTRON_APP_PATH` environment variable |

### Download Failed with 404

**Symptoms:**

- Setup fails with "Download failed with status 404"
- Cannot install electron-app binary

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Release published? | Check [releases page](https://github.com/multiplex-ai/muggle-ai-works/releases) |
| Version mismatch? | Ensure package version matches available releases |
| Development version? | Build from source (see [setup docs](local-testing/setup.md)) |

### MCP Tools Not Appearing

**Symptoms:**

- AI assistant doesn't recognize `muggle-local-*` or `muggle-remote-*` tools
- "Tool not found" errors

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Package installed? | Run `npm list -g @muggleai/works` |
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

**Symptoms:**

- "Not authenticated" errors
- Cloud features unavailable

**Diagnosis & Solutions:**

| Check | Solution |
| :---- | :------- |
| Auth status? | Run `muggle status` to check |
| Credentials expired? | Run `muggle login` to re-authenticate |
| API key configured? | Set `MCP_API_KEY` in your MCP config |
| Network issues? | Check firewall/proxy settings |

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