# Help readers check one customer journey and run it again

A reader should be able to answer three questions after the first visit. Did the customer reach the expected screen? Where is the evidence? How can I check again after a change?

## Findings and decisions

The review covers the [published source at ee842f5](https://github.com/multiplex-ai/muggle-ai-docs/tree/ee842f5) and the current [Muggle Works guides](https://github.com/multiplex-ai/muggle-ai-works/tree/543f005e). The observations concern the instructions. They do not measure user behavior.

| Priority | Obstacle | Decision and reason |
| :--- | :--- | :--- |
| P0 | [Welcome](../../getting-started/welcome.md) asks for a role before the reader can choose a task. A founder with a report and a founder with only a URL need different steps. | Lead with four starting points. Move role examples below the task links. Keep the existing role article for bookmarks. |
| P0 | [The first run](../../getting-started/quickstart-running-tests.md) begins by creating a project even for a reader with an existing report. | Add a report guide that starts from the original link and ends with a new run of a saved case. A reader who already has results should never have to scan again to find them. |
| P0 | The first run assumes a reachable URL, skips the cost of scanning and advises disabling login protections. | Put reachability, permission and credit before the scan button. Use a public, read-only journey. Link protected flows to account and verification setup. |
| P0 | The guide presents three input methods as two, skips approval and points to **Generate Tests** and **Run All**. | Use one website scan and one approved journey. Explain automatic generation, then select one ready case for replay. Move requirements and instruction-based generation after the example. |
| P0 | [MCP Quickstart](../../getting-started/mcp-quickstart.md) and [Local setup](../../local-testing/setup.md) give the wrong local key variable. [Skills](../../local-testing/skills.md) lists obsolete commands. | Lead with browser sign-in. Separate local credentials, hosted gateway and model billing. Use exact commands from the installed host. |
| P0 | [Plugin setup](../../getting-started/install-codex.md) assumes a global command. Asking to check changes gives a new user with no diff an ambiguous first task. | Verify the integration inside the agent first. Give a single local feature check with an address and expected text. Keep change detection as the next action. |
| P1 | The result section describes filters but leaves readers to interpret a recording, failed setup or failed replay. | Teach the difference with one example, one recovery action per state and a repeat check after a fix. |
| P1 | The English headings linked from both Chinese Welcome pages are absent from the translated role guides. Seven Getting Started articles fall back to English in both locales. | Translate the complete path, align anchors with rendered headings, and preserve externally linked install fragments. |
| P1 | Searching titles and summaries for “claim”, “replay” or “pull request” misses relevant guides. | Put reader terms in titles and summaries in all three languages. Tags alone cannot fix sidebar search. |

## A. Choose a first task

Keep `getting-started/welcome` first in the manifest and first by order. Retain the approved company introduction on Overview. Give Welcome a task title and a direct path for each starting point.

> **Check one thing a customer should be able to do**
>
> Pick a result you can see. For example, after a visitor opens Pricing, the plan names should be visible. Muggle Test shows the steps and screenshots so you can check the result and repeat the same journey after a change.

| Starting point | First link | What the reader gets |
| :--- | :--- | :--- |
| I received a report or test link | Open an existing report | Inspect the saved steps and re-check a fix |
| I have a public website or preview | Run one website check | Approve a journey and replay one case |
| My app runs on localhost or a private network | Choose a coding agent | Run a browser where the app is reachable |
| I need a sample project | Try the workshop | Run the sample locally, then optionally change it |

Use `getting-started/open-a-report.md` for the new guide. Link the other rows to `quickstart-running-tests.md`, `mcp-quickstart.md` and `hands-on-workshop.md` under Getting Started. Use section-qualified paths. Below the table, link to common problems and saved projects. Explain that Muggle Works connects a coding agent to the acceptance loop. A website visitor can use the dashboard without installing a plugin.

Update `overview.md` and `quickstart-by-role.md` to point back to those same actions. For a PM, give the expected outcome and evidence to inspect. For a developer, show how to repeat the check before merging. For a builder with a preview, check reachability before suggesting an install. Keep existing inbound section names where possible.

## B. Continue from an emailed report

Use the following sequence in the report guide. Link directly to the guide from Welcome, the hosted quickstart and common issues.

1. **Open the original link.** A link may take you to a report, a single test or a list of tests. Review any visible result first. Sign in or create an account when prompted to save or open the project.
2. **Check the account before claiming.** Confirm only if you recognize the project and the destination account. If asked to confirm by email, use the newest message. For an expired confirmation, request another from the original project page. For an expired project offer, ask the sender for a new link. If the project already belongs to an account, sign in with the owning account.
3. **Open a result.** Find the customer action and the expected screen. On a pass, inspect the final screenshot. On a failed run, open the first step where the actual screen differs. Decide whether the run reached the feature at all.
4. **Check again.** Choose one case in **Test Cases** to repeat only that case. When **Re-check your fix** is available, it reruns the report’s tests. Compare **Latest result** and **Previous result** for the same journey. Explain scope before asking the reader to spend credit.

Keep private links in the reader’s original message. Do not embed sample claim tokens or ask for a particular registration address.

## C. Run a check from a website address

Use one worked example in `quickstart-running-tests.md`. Replace the time promise and branching chart with the following instructions.

> **Before you start**
> Choose a site you have permission to check. The cloud browser must be able to open the address. For localhost, a VPN or an internal address, use the local guide on a computer that can reach the app. Scanning uses tokens. Check your balance before starting. Keep login protections on.

1. [Open the website setup page](https://muggle-ai.com/muggleTestV0/dashboard/projects/create/website?quickStart=1). Sign in if prompted. Review the address and select **Start the scan**. In the full setup form, you can leave login details empty for a public page. Find a scan already in progress under [Projects](https://muggle-ai.com/muggleTestV0/dashboard/projects).
2. In **User Journeys**, approve one read-only journey you recognize. For example, open Pricing and check for the plan names your site displays. Approval starts generating cases and scripts. One journey can produce several cases. If there is no match, describe the desired journey using [instructions](../../concepts/generating-from-instructions.md).
3. Open **Test Cases**, expand the journey and select one case with a ready script. Choose **Run tests (1)**. On mobile, look under **Actions**. A successful recording may already show a pass. The new run checks whether the saved steps work again.
4. Open the latest run. Compare the final screenshot with the plan names you expected. A screenshot of the homepage alone cannot establish that Pricing opened. Use the recovery table below if the run stopped earlier.
5. After the next change, rerun the same case and compare the result. When the check is useful repeatedly, link to [CI and scheduled runs](../../mcp/mcp-cicd-integration.md). Keep [PRD upload](../../concepts/prd-upload.md) as an optional way to expand coverage.

### Recovery at the point of failure

| What you see | Next action |
| :--- | :--- |
| The scan cannot open the site | Check the scheme, host and port. [Run locally or correct the saved URL](../../troubleshooting/site-not-reachable.md). |
| The first step is a sign-in screen | Use a [dedicated test login](../../how-to/testing-login-wall.md). For [verification codes](../../how-to/testing-two-factor-login.md) or a [CAPTCHA](../../how-to/testing-captcha-wall.md), check the supported method before retrying. Keep secrets out of prompts. |
| The wallet or plan prevents a run | Check [limits](../../billing/quotas-and-limits.md) and [billing status](../../billing/billing-suspension-and-recovery.md) for the current workspace. Explain [top-up](../../billing/topping-up.md) only for a confirmed balance shortfall. |
| Recording failed | Correct the starting state or instructions and regenerate the script. There is no usable recording to replay. |
| Replay failed | Check the first failed step, the URL and test data. If the setup is right and the behavior repeats, share the expected and observed outcomes with the relevant screenshot. |
| The check passed | Verify the final screen and keep the case to run again after a release. |

Reuse the same labels in `troubleshooting/common-issues.md`. Link to the targeted fix beside the affected step. An incomplete run alone cannot establish a product defect.

## D. Check a running app without a code change

Turn `mcp-quickstart.md` into a short installer chooser with a shared first exercise. Keep manual configuration and gateway details in `mcp/mcp-installation.md`. Each install page must also work when opened directly from a product link.

| Reader | Install and verify |
| :--- | :--- |
| Claude Code | Check Node.js 22+ in a terminal. Install the plugin inside Claude Code, reload and invoke `/muggle:muggle-status`. |
| Codex | Check Node.js 22+ and run the plugin install commands in a terminal. Restart Codex, review hook permissions and invoke `$muggle:muggle-status` in Codex. |
| Cursor, Grok Build or Windsurf | Install `@muggleai/works` with Node.js 22+, restart the client and use `muggle doctor` and `muggle host list` before manual registration. Explain each host’s available commands. |
| Other MCP clients | If the client is absent, follow the manual server configuration once. Verify the connection in the client and use a plain-language request when host skills are unavailable. |

For plugin-only installs, do not require a global CLI. Offer `npx -y @muggleai/works init` for optional setup. Explain preference changes and optional CI separately. Distinguish the Muggle sign-in from the test account used to enter the reader’s own app.

> Start your app and open the project folder in your coding agent. Replace the address and heading below with values from your page. Ask for a check only.
>
> “Use Muggle to open http://localhost:3000 and confirm that the heading ‘Welcome’ is visible. Show the result and the screenshot. Leave the code unchanged.”

Give the explicit feature command for Claude Code (`/muggle:muggle-test-feature-local`) and Codex (`$muggle:muggle-test-feature-local`). Tell readers to check the selected project, target and publishing preferences before running. Sign in when prompted. Compare the screenshot with the expected heading and replay the saved case. Introduce checking a diff next. In the workshop, put a read-only exercise on the existing sample at port 8000 before requesting a change. Explain when a design PR requires approval and where to find evidence after a build.

Reconcile `local-testing/{setup,skills,examples,model-sources,anthropic-api-key}.md`, `getting-started/what-you-can-do.md` and troubleshooting with the installers.

- Prefer interactive browser sign-in. For unattended local `muggle serve`, use `MUGGLE_API_KEY` from a secret store or `muggle login --api-key-stdin`. A stale environment value can override saved sign-in. Keep the remote gateway’s `x-api-key` header separate. Remove obsolete `MCP_API_KEY` examples.
- Distinguish the browser location from the model provider. Muggle AI credit is the default. Cloud runs use that credit. Describe optional local model choices only when supported by the installed release. Avoid promises about unreleased functionality or zero total cost.
- Use current host commands throughout. Keep terminal and agent instructions in separate blocks. Reserve automatic repair or changes to a repository for readers who explicitly choose the build workflow.

## E. Make the paths searchable in all three languages

In `manifest.json`, preserve existing IDs and paths. Order Welcome, report, website, agent chooser and workshop first, then installers, role examples, Overview and reference material. Keep the physical array and numeric order consistent. Update version and date with the content.

| English | 简体中文 | 繁體中文 |
| :--- | :--- | :--- |
| Open a report and re-check a fix | 打开报告并复查修复结果 | 開啟報告並複查修正結果 |
| Run one website check | 运行一项网站测试 | 執行一項網站測試 |
| Check an app on localhost | 在本机测试应用 | 在本機測試應用程式 |
| Try the sample project | 试用示例项目 | 試用範例專案 |

Use natural search phrases in titles and summaries. For the report, use “Sign up, claim a project from an email and rerun a saved test.” For the website, use “Approve one journey, replay a test and review screenshots.” Mention “pull request” in the workshop and “free” in the plan summary. Translate the phrases and match current button labels, including **开始扫描** / **開始掃描** and **运行测试（1）** / **執行測試（1）**.

Translate the five installer articles, workshop, task catalog, new report guide and missing recovery pages into both Chinese variants. Supply localized metadata and files together. Preserve the literal `## Install` target where external links use `#install`. Match other fragments to the actual heading slug in the selected language, including repeated headings. Repair translated fragments across the linked docs using the same rule. Do not invent HTML anchors that the renderer may strip.

## Parallel delivery and acceptance

| Workstream | Files owned | Check before integration |
| :--- | :--- | :--- |
| Entry and report | Welcome, Overview, role guide, new report article | All four paths lead to one next step. The report path handles expired and already claimed links without starting a scan. |
| Dashboard and recovery | Website quickstart and troubleshooting | The example selects one case. Each blocked state leads to a specific action. No instruction weakens login controls. |
| Coding agents | Five installers, workshop, MCP and local references, task catalog | A user with no diff and no global CLI can begin. Compare command names, prerequisites and credential examples with the shipped package. |
| Languages and navigation | Manifest, Chinese variants and fragment review | Each guide opens in the selected language. Validate unique IDs, file paths, headings, install links, query terms, code fences and table structure. |

Use one shared list of routes, commands and UI labels. Reconcile translated text after the source copy settles. Compare existing links against both the original and revised manifest. Verify the four paths in the docs viewer using the proposed content, including a mobile action and a Chinese deep link. Do not treat a test of the unchanged public site as proof of the revision.

The scope is customer documentation. Product interface changes, tracking code, pricing changes, changes to authentication and a new CI workflow are excluded. The design file stays outside the customer manifest.
