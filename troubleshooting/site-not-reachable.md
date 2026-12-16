# When Muggle Test Can't Reach Your Site

Muggle Test runs your tests in a browser in our cloud. That browser can only open addresses that are reachable from the public internet. If your project points at an address that only opens on your own machine or network, such as `http://localhost:3000`, `http://192.168.1.20:8080` or `http://myapp.local`, the tests can't reach it.

There are two ways around it.

## On This Page

| Section | Description |
| :------ | :---------- |
| [Test on Your Own Machine](#test-on-your-own-machine) | Run the same checks locally with Muggle Works |
| [Change Your Project's Address](#change-your-projects-address) | Point the project at a public address, step by step |
| [Getting More Help](#getting-more-help) | Support channels |

## Test on Your Own Machine

Muggle Works runs the same checks in a browser on your machine, where your local address opens. Install it in your coding agent, then ask the agent to **"test my changes"**.

| Coding agent | Install guide |
| :----------- | :------------ |
| Claude Code  | [Install: Claude Code](getting-started/install-claude-code.md) |
| Codex        | [Install: Codex](getting-started/install-codex.md) |
| Cursor       | [Install: Cursor](getting-started/install-cursor.md) |
| Grok Build   | [Install: Grok Build](getting-started/install-grok-build.md) |

## Change Your Project's Address

Use this when your app also runs at a public address, such as a staging site or a preview link.

1. Sign in to the [Muggle Test dashboard](https://www.muggle-ai.com/muggleTestV0/dashboard).
2. In the sidebar, click **Projects**, then click your project's name. If a tour pops up, click **Skip**.

   ![The Projects page lists your projects](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/projects-list.jpg)

3. In the project header, click **Project Details**.

   ![The project header with the Project Details button next to the project name](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-details-button.jpg)

4. Under **Project Information**, replace the **Project URL** with the public address, for example `https://staging.example.com`.

   ![The Project Details dialog with the Project URL field under Project Information](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-field.jpg)

5. Click **Save**.
6. To check, click **Project Details** again: the **Project URL** shows the new address.

   ![Project Details reopened, showing the new Project URL](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/troubleshooting/images/site-not-reachable/project-url-saved.jpg)

Use cases and tests whose address sits under the old one move to the new address and keep their paths: a test of `http://localhost:3000/checkout` becomes a test of `https://staging.example.com/checkout`. A test you pointed at another address on purpose keeps it. The next time a moved test runs, it opens the public address.

If the public address sits behind a sign-in, add a test account under **Credentials** in the same project header so the tests can get in.

## Getting More Help

| Resource                  | When to Use                     |
| :------------------------ | :------------------------------ |
| **In-app chat**           | Quick questions, account issues |
| **support@muggle-ai.com** | Detailed technical issues       |

Include your project ID and the address you tried, so we can check what our cloud sees.
