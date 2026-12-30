# Quickstart by Role

Already have a report? [Open the saved tests](getting-started/open-a-report.md). To start without a site, [try the sample project](getting-started/hands-on-workshop.md).

## Quick Navigation

| Role | Best For | Jump To |
| :--- | :------- | :------ |
| **Developers** | Build locally, test in CI/CD, ship with confidence | [Developer Guide](#developers) |
| **Vibe Coders** | Prompt-driven development with preview URL testing | [Vibe Coder Guide](#vibe-coders) |
| **Product Team** | PRD-based test generation and triage workflows | [Product Team Guide](#product-team) |

**Common Resources:** [Investigating Failures](#investigating-failures) | [Managing Discovered Flows](#managing-discovered-flows) | [Reviewing Results](#reviewing-results) | [Next Steps](#next-steps)

---

## Developers

1. [Connect your coding agent](getting-started/mcp-quickstart.md) and start your app. Ask Muggle Works to open a page on localhost and verify a heading you expect.
2. Check the screenshot, then make your change. Before merging the pull request, replay the saved case against the updated app and compare both runs.
3. [Repeat on staging](getting-started/quickstart-running-tests.md) and [add a CI check](mcp/mcp-cicd-integration.md) for the journey your team relies on.

## Vibe Coders

Check whether your preview URL opens outside your network. If so, [test the preview in the dashboard](getting-started/quickstart-running-tests.md). For a private preview, [run locally](getting-started/mcp-quickstart.md) on a computer with access.

Try asking your agent, “Open my preview, follow Pricing, and show me a screenshot with the plan names. Leave the code unchanged.” After publishing a new preview, check the target URL before replaying.

## Product Team

Write the expected outcome first. For example, a visitor who opens Pricing should see every published plan name. [Run a website check](getting-started/quickstart-running-tests.md) or [upload requirements](concepts/prd-upload.md) and approve the matching journey. Compare the last screenshot with the expected names. If any are missing, check the first unexpected step and share its screenshot and run link with the responsible teammate.

## Common Reference

### Investigating Failures

For each failing test, you can see:

| Information | Purpose |
| :---------- | :------ |
| **Action** | Exact step that failed |
| **Screenshot** | Visual state at failure time |
| **Error message** | Technical details for debugging |
| **Page URL** | Where the failure occurred |

### Managing Discovered Flows

| Action | When to Use |
| :----- | :---------- |
| **Rename** | Match your domain language |
| **Disable** | Exclude flows you don't care about |
| **Prioritize** | Mark critical business flows |

### Reviewing Results

Use filters to focus on what matters:

| Filter | Use Case |
| :----- | :------- |
| **Status** | Show only passed or failed tests |
| **Flow name** | Focus on specific user journeys |
| **Severity** | Prioritize high-impact issues |

---

## Next Steps

| Goal | Resource |
| :--- | :------- |
| Understand how Muggle Test works | [How Muggle Test Works](concepts/how-muggle-test-works.md) |
| Set up automated testing | [CI/CD Integration](mcp/mcp-cicd-integration.md) |
| Learn about quotas and pricing | [Subscription Plans](billing/subscription-plans.md) |
| Fix a problem | [Common Issues](troubleshooting/common-issues.md) |
