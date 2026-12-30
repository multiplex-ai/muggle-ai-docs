# Open a report and re-check a fix

Open the original report or test link in your email. Your project already contains the tests and results. You can review them without starting a new scan or installing a plugin. Keep the link private.

## Claim your project

Review any visible results first. Sign in or create an account when prompted. If you see **Claim this project**, check the project and the account shown. Confirm only if you recognize both. Choose **Use a different account** if needed.

| What you see | What to do |
| :--- | :--- |
| A request to confirm by email | Open the newest confirmation message. Check the destination account before selecting **Confirm**. |
| An expired confirmation | Request another confirmation from the page your original project email opens. |
| An expired report or project link | Reply to the sender to request a new link. |
| A project already claimed | Sign in to the account that owns it and open [Projects](https://muggle-ai.com/muggleTestV0/dashboard/projects). If you do not recognize the transfer, contact the sender. |

## Read the evidence

Your link may open a report, one test or a list of tests. Choose the journey you recognize and open the saved run. If you see the project instead, open **Test Cases** and expand the journey to find the case and its runs.

- **Passed.** Compare the final screenshot with the expected screen. For a pricing check, look for the plan names.
- **Failed or incomplete.** Find the first step where the screenshot differs from what you expected. If a login screen blocked the journey, [fix access](how-to/testing-login-wall.md) before drawing conclusions about the pricing page.

## Check again after a change

Runs use credit. Choose the scope before starting.

- **One test.** In **Test Cases**, select one case with a ready script and choose **Run tests (1)**. Open the newest run and compare the same step.
- **All tests in the report.** When available, **Re-check your fix** reruns the report’s tests. Compare **Latest result** and **Previous result** for the same case.

If a run stops early, [check the setup and recording](troubleshooting/common-issues.md). To run the same checks from your coding agent, [set up Muggle Works](getting-started/mcp-quickstart.md).
