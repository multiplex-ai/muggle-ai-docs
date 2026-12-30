# Plugin Skills

Examples below use Claude Code. In Codex, replace the leading slash with `$`, for example `$muggle:muggle-test`. In other clients, ask the assistant for the task by name.

## On This Page

| Section | Description |
| :------ | :---------- |
| [What are Plugin Skills?](#what-are-plugin-skills) | Overview and installation |
| [Available Skills](#available-skills) | All skills at a glance |
| [/muggle:muggle-do](#mugglemuggle-do) | Build a change and follow its checks on a pull request |
| [/muggle:muggle-test](#mugglemuggle-test) | Change-driven E2E router |
| [/muggle:muggle-test-feature-local](#mugglemuggle-test-feature-local) | Quick single-feature local test |
| [/muggle:muggle-status](#mugglemuggle-status) | Health check |
| [/muggle:muggle-repair](#mugglemuggle-repair) | Diagnose and fix installation |
| [/muggle:muggle-upgrade](#mugglemuggle-upgrade) | Update to latest version |
| [More Skills](#more-skills) | Router, prepare, import, regenerate, PR, feedback, preferences |
| [Skills vs Direct MCP Tool Calls](#skills-vs-direct-mcp-tool-calls) | When to use each approach |
| [Next Steps](#next-steps) | Further reading |

## What are Plugin Skills?

Plugin skills are structured workflows that teach AI assistants how to perform complex, multi-step tasks. Instead of manually calling individual tools, you invoke a skill and the agent follows the workflow automatically.

## Installation

Skills are delivered through the Muggle AI plugin for Claude Code:

```
/plugin marketplace add https://github.com/multiplex-ai/muggle-ai-works
/plugin install muggleai@muggle-works
```

After installation, skills are available as `/muggle:*` commands.

## Available Skills

| Skill | Description | Example trigger |
| :---- | :---------- | :-------------- |
| `/muggle:muggle-do` | Implement a change and review browser evidence on the pull request | “Add a logout button and verify the sign-in page opens after logout.” |
| `/muggle:muggle-test` | Change-driven E2E router — detects code changes, maps them to use cases, runs test generation locally or remotely, publishes results to the dashboard, opens them in a browser, and posts an E2E summary to the PR | "Test my changes and post results to the PR" |
| `/muggle:muggle-test-feature-local` | Run a real-browser E2E acceptance test against localhost to verify a feature works — signup flows, checkout, form validation, UI interactions, or any user-facing behavior | "Test my login flow on localhost:3000" |
| `/muggle:muggle-status` | Health check for browser test runner (Electron), MCP server, auth | "Check muggle status" |
| `/muggle:muggle-repair` | Diagnose and fix broken installation | "Repair my muggle setup" |
| `/muggle:muggle-upgrade` | Update to the latest version | "Upgrade muggle" |
| `/muggle` | Command router and menu of all Muggle commands | "muggle" |
| `/muggle:muggle-test-prepare` | Verify dev servers and sibling services are up before testing | "Are my services up?" |
| `/muggle:muggle-test-import` | Import existing tests, PRDs, or specs into Muggle Test | "Import my Playwright tests" |
| `/muggle:muggle-test-regenerate-missing` | Bulk-regenerate scripts for test cases without one | "Regenerate missing test scripts" |
| `/muggle:muggle-pr-visual-walkthrough` | Post a visual E2E walkthrough with screenshots to a PR | "Add the walkthrough to my PR" |
| `/muggle:muggle-feedback` | Flag a wrong script or step so Muggle can regenerate it | "This run was wrong" |
| `/muggle:muggle-preferences` | View, set, or reset Muggle testing preferences | "Show my muggle settings" |

## /muggle:muggle-do

Describe the change and how to recognize success. If a design pull request opens, merge it to approve the design before the build starts. After unit tests pass, open the implementation pull request to follow browser checks and review the evidence. A newly opened pull request may still be waiting for results.

```
/muggle:muggle-do Add a logout button. Confirm that signing out returns the user to the login page.
```

## /muggle:muggle-test

Change-driven E2E router that detects code changes, resolves impacted use cases, and executes test generation either locally (Electron browser on localhost) or remotely (Muggle cloud on a preview/staging URL). After execution, it publishes results to the Muggle AI dashboard, opens them in your browser, and posts an E2E summary with test case links to your PR.

### Two modes

| Mode | When to use | Execution tool |
| :--- | :---------- | :------------- |
| **Local** | Testing against `localhost` during development | `muggle-local-execute-test-generation` |
| **Remote** | Testing against a preview or staging URL | `muggle-remote-workflow-start-test-script-generation` |

The skill asks which mode you want before proceeding. If your prompt mentions "localhost" or "local", it selects local mode. If it mentions "staging", "preview", or a non-localhost URL, it selects remote mode.

### Example

```
/muggle:muggle-test

"Test my changes and post the results to the PR"

1. Intent: local or remote? -> "local, localhost:3000"
2. Changes detected: signup form refactor, profile page update
3. Auth: authenticated
4. Project: "My App" (matched)
5. Use cases: 2 existing, 1 new -> confirm mapping
6. Test cases: 4 total -> confirm scope
7. Launching browser test runner x4... (approve? y)
8. Results: 3/4 PASS, 1 FAIL
9. Published to Muggle dashboard (opened in browser)
10. E2E results posted to PR #42
```

### What it does after tests run

- **Publishes** each run to the Muggle AI cloud via `muggle-local-publish-test-script`
- **Opens** the Muggle AI dashboard in your browser so you can inspect step-by-step screenshots
- **Posts** an E2E results comment to the PR with a pass/fail table where each test case links to its dashboard detail page

### When to use /muggle:muggle-test vs /muggle:muggle-test-feature-local

| Scenario | Recommended skill |
| :------- | :---------------- |
| Test all use cases impacted by your changes | `/muggle:muggle-test` |
| Test on a staging/preview URL | `/muggle:muggle-test` |
| Post E2E results to a PR | `/muggle:muggle-test` |
| Quick single-feature test on localhost | `/muggle:muggle-test-feature-local` |


### iOS Apps

`/muggle:muggle-test` also tests iOS simulator builds. Point it at a zipped `.app` and name what to check; it uploads the build, runs each behavior on a cloud simulator, and reports each run's verdict apart from its execution status. See [iOS App Testing](mcp/ios-app-testing.md).

```
Test my iOS app: upload build/MyApp.app.zip and check that adding a note works.
```

## /muggle:muggle-test-feature-local

Run a real-browser E2E acceptance test against localhost to verify a feature works correctly — signup flows, checkout, form validation, UI interactions, or any user-facing behavior. Launches a browser that executes test steps and captures screenshots.

### Example

```
/muggle:muggle-test-feature-local

"Test my login changes on localhost:3000"

1. Auth check
2. Found project: "My App"
3. Found 2 test cases - recommend replay
4. Launching browser test runner... (approve? y)
5. Results: 2/2 PASS
6. Publish to cloud? (y)
```

The skill handles the full workflow: authenticate, find or create test cases, execute in a real browser, report results with screenshots, and optionally publish the generated script to cloud.

## /muggle:muggle-status

Checks the health of your Muggle AI installation:

- Electron browser test runner version and binary integrity
- MCP server responsiveness
- Authentication state and token expiry

If any check fails, run `/muggle:muggle-repair`.

## /muggle:muggle-repair

Automatically diagnoses and fixes broken components:

- Re-downloads the Electron browser test runner if missing or corrupt
- Re-authenticates if credentials are expired
- Reports what was repaired

## /muggle:muggle-upgrade

Updates all Muggle AI components to the latest version and reports before/after versions.

## More Skills

| Skill | What it does |
| :---- | :----------- |
| `/muggle` | Router and menu — lists every Muggle command and dispatches to it. |
| `/muggle:muggle-test-prepare` | Checks that the dev servers and sibling services your tests need are running, and offers to start any that are missing. |
| `/muggle:muggle-test-import` | Brings existing tests into Muggle Test — Playwright, Cypress, Gherkin `.feature` files, PRDs, or test-plan docs. |
| `/muggle:muggle-test-regenerate-missing` | Scans a project for test cases with no active script and bulk-generates the missing ones via the cloud. |
| `/muggle:muggle-pr-visual-walkthrough` | Renders a per-test-case visual walkthrough (dashboard links and step screenshots) and posts it to a PR. |
| `/muggle:muggle-pr-followup` | Watches an open PR for new submitted reviews and hands them to `/muggle:muggle-do` to address. |
| `/muggle:muggle-feedback` | Flags that a generated script — or one specific step — did the wrong thing, so Muggle can regenerate it. Also lists and deletes feedback. |
| `/muggle:muggle-preferences` | Views, sets, or resets the preferences that control testing behavior, such as auto-login. |
| `/minit` | Runs the onboarding walkthrough in your agent and saves your preferences. |
| `/mci` | Adds the Muggle walkthrough check to a repository's GitHub Actions. |
| `/mlogin` | Signs you in to Muggle AI, or switches accounts. |
| `/mlogout` | Signs you out and clears stored credentials. |
| `/mrun` | Shows a local run's steps beside the frames they produced. |
| `/mcleanup` | Removes old browser test runner versions and obsolete skills, after showing what it would delete. |

## Skills vs Direct MCP Tool Calls

| Approach | When to use |
| :------- | :---------- |
| **Skills** | Common workflows, multi-step tasks, "just build it" or "just test it" |
| **Direct tools** | Fine-grained control, specific operations, custom workflows |

Skills call the same 100+ MCP tools under the hood -- they automate the orchestration.

## Next Steps

- **[Tools Reference](tools-reference.md)** -- Individual tool documentation
- **[Example Workflows](examples.md)** -- See tools and skills in action
- **[Local Testing Setup](setup.md)** -- Installation and configuration
