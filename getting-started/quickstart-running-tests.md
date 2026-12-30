# Run one website check

Can a visitor open Pricing and see the plan names? Use that question for your first check, or choose a similar read-only journey on your site. If you already received a test link, [open your report](getting-started/open-a-report.md) and use the saved tests.

## Before you start

- Choose a site you have permission to test. The cloud browser needs a publicly reachable URL. For localhost, a VPN or an internal site, [run locally](getting-started/mcp-quickstart.md) on a computer with access.
- Scanning and running tests use tokens. Check the project owner’s balance under **Billing** before you start.
- Keep login protections enabled. Start with a public page or [set up a test account](how-to/testing-login-wall.md) for a protected page.

## Record a journey and replay one case

1. [Open website setup](https://muggle-ai.com/muggleTestV0/dashboard/projects/create/website?quickStart=1). Sign in if prompted. Check the address and select **Start the scan**. In the full setup form, choose website testing if asked. You can skip project context and leave login details blank for a public page. If scanning has started, find your project under [Projects](https://muggle-ai.com/muggleTestV0/dashboard/projects).
2. In **User Journeys**, approve one candidate that opens Pricing and checks the plan names. Approval starts generating test cases and scripts. One journey may produce several cases. If no candidate matches, [describe the journey](concepts/generating-from-instructions.md) and include the names you expect to see.
3. Open **Test Cases**, expand the journey and select one case with a ready script. Choose **Run tests (1)**, under **Actions** on mobile. A successful recording can already show a pass. Replaying checks whether the saved steps work again.
4. Open the latest run for that case. Look for the expected plan names in the final screenshot. A screenshot of the homepage alone cannot establish that Pricing opened. For a project summary, open **Test Report**.
5. After the next change, select the same case and run it again. Compare the same step in both runs before deciding whether the change worked.

## Read the result

| What you see | What to try |
| :--- | :--- |
| The scan cannot open the site | Check the scheme, host and port. [Run locally or correct the saved URL](troubleshooting/site-not-reachable.md). |
| The first step is a sign-in screen | Set up a [test login](how-to/testing-login-wall.md). Check support for [verification codes](how-to/testing-two-factor-login.md) or [CAPTCHA](how-to/testing-captcha-wall.md). Keep secrets out of prompts. |
| The wallet or plan prevents a run | Check [limits](billing/quotas-and-limits.md) and [billing status](billing/billing-suspension-and-recovery.md) for the current workspace. If the balance is too low, [review top-up options](billing/topping-up.md). |
| Recording failed | Check the starting page, account and instructions. Correct them and regenerate the script before replaying. |
| Replay failed | Find the first unexpected screen. Check the URL and test data. If the problem repeats with the correct setup, share what you expected, what happened and a screenshot of that step. |
| The check passed | Compare the final screenshot with the expected screen. Keep the case to replay after a change. |

An incomplete run alone cannot establish a product defect. For more help, [troubleshoot a run](troubleshooting/common-issues.md).

## Expand coverage

[Upload requirements](concepts/prd-upload.md) to propose more journeys or [provide files for an upload test](concepts/workflow-files.md). Once a check is useful on every release, [schedule runs or connect CI](mcp/mcp-cicd-integration.md). You can also [start runs through the API](api/running-tests-via-api.md).
