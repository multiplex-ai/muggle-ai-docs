# Hands-On Workshop: Your First Acceptance Loop

**SEAMATE attendees** can [follow the Fieldnotes exercise](#seamate-workshop) with just a browser.

To work on your own product or the sample company website, follow Steps 1–5. Your agent makes a change, Muggle Test checks the result in a browser, and you review the evidence.

## On This Page

| Section | Description |
| :------ | :---------- |
| [SEAMATE workshop](#seamate-workshop) | Try signup, save a check and set your AI ground rules |
| [Before You Start](#before-you-start) | What your laptop needs |
| [Step 1: Install Muggle Works](#step-1-install-muggle-works) | One command per coding agent |
| [Step 2: Start a Project](#step-2-start-a-project) | Your own app, or our sample site |
| [Step 3: Request a Change](#step-3-request-a-change) | The one command that starts the loop |
| [Step 4: Watch Muggle Test Use It](#step-4-watch-muggle-test-use-it) | What you see while it runs |
| [Step 5: Review Your Result](#step-5-review-your-result) | Decide from the evidence |
| [Troubleshooting](#troubleshooting) | Fixes for the common snags |

## Before You Start

| Requirement | Check it with |
| :---------- | :------------ |
| Node.js 22 or later | `node --version` |
| Git | `git --version` |
| A coding agent: Claude Code, Codex, or Cursor | Open it and send one message |
| GitHub CLI, signed in (needed for the sample site) | `gh auth status` |

No GitHub CLI yet? Install it from [cli.github.com](https://cli.github.com), then run `gh auth login`.

## Step 1: Install Muggle Works

Run the lines for your coding agent, then run its check.

| Agent | Where to type | Install | Check |
| :---- | :------------ | :------ | :---- |
| Claude Code | Inside Claude Code | `/plugin marketplace add multiplex-ai/muggle-ai-works`<br>`/plugin install muggleai@muggle-works` | `/muggle:muggle-status` |
| Codex | A terminal | `codex plugin marketplace add multiplex-ai/muggle-ai-works`<br>`codex plugin add muggle@muggle-works` | `$muggle:muggle-status` |
| Cursor | A terminal | `npm install -g @muggleai/works` | `muggle doctor` |

- **Claude Code:** reload when it asks.
- **Codex:** restart Codex and trust the plugin's hooks when it asks.
- **Cursor:** restart Cursor.

The check should report Muggle as healthy. The first time Muggle needs your account, a browser opens with a code: sign in with the email you registered with.

## Step 2: Start a Project

### Your Own Project

Start your app the way you normally do, then open its page in your browser. Note the address, for example `http://localhost:3000`.

### No Project? Use Ours

Our company website is public and runs with one command. In a terminal:

```bash
gh repo fork multiplex-ai/company-website --clone
cd company-website
npm start
```

You see:

```
Muggle AI workshop site is running.
  Open:   http://localhost:8000
  Pull requests go to your fork: <your-account>/company-website
```

Open `http://localhost:8000`. Keep this terminal open; open your coding agent in the same `company-website` folder.

The fork matters: it gives your agent somewhere to open its pull request. If you cloned without forking, the start message tells you the one command that fixes it.

## Step 3: Request a Change

In your coding agent, opened in the project folder, send the request for your agent.

**Sample site, Claude Code:**

```
/muggle:muggle-do Change the homepage headline to "Multiplex AI — Ship faster with an acceptance loop." Check it in a real browser at http://localhost:8000. Done when the new headline is visible at the top of the homepage. Then open a pull request.
```

**Sample site, Codex:** the same request, starting with `$muggle:muggle-do` instead of `/muggle:muggle-do`.

**Sample site, Cursor:** send `Use muggle-do to` followed by the same request.

**Your own project:** keep the shape, swap in your change, your address and what you should see:

```
/muggle:muggle-do <your change>. Check it in a real browser at <your address>. Done when <what you should see>. Then open a pull request.
```

When the agent asks you to confirm the scope, confirm it.

### Deployed Site Instead (Studio)

No local app, only a deployed site? Use Studio:

1. Open Studio and your Muggle AI project.
2. Confirm the deployed address.
3. Pick one test case and run it on your laptop.

## Step 4: Watch Muggle Test Use It

Leave the agent running. It reports each stage as it goes:

| Stage | What happens |
| :---- | :----------- |
| Pre-flight | Picks the repository, branch, and address to test |
| Build | Makes the change and its unit tests |
| Acceptance | Muggle Test uses the change in a real browser |
| Pull request | Opens the pull request and posts the walkthrough |

The pull request can open before acceptance finishes. Wait for the walkthrough comment.

On Studio, watch the browser work through the case, then open the report.

## Step 5: Review Your Result

Open the Muggle walkthrough comment on your pull request (Studio: the run report) and answer three questions:

1. What did the run check?
2. What passed, and what failed?
3. Which screenshot helps you decide?

Then decide: would you approve it?

## Troubleshooting

| Problem | Fix |
| :------ | :-- |
| Muggle doesn't show up in your agent | Restart the agent and run the Step 1 check again |
| `gh: command not found` | Install GitHub CLI from [cli.github.com](https://cli.github.com), then `gh auth login` |
| Port 8000 is busy | Nothing to do: `npm start` takes the next free port and prints it |
| The browser can't open your app | Open the exact address yourself; for localhost, check the app is still running on that port |
| The project you were invited to is missing | Sign in with the email that received the invitation |
| The run is inconclusive | Read the last step and its screenshot, fix the setup or the expected result, and run one case again |

## SEAMATE workshop

**Start with [Fieldnotes](https://multiplex-ai.github.io/muggle-workshop/).** You only need a browser. The app uses a sample address and a simulated inbox. No email leaves the page.

1. Leave the sample address in place and select **Create account**.
2. Select **Verify email** in the inbox. A new customer should reach **Dashboard** without signing in again.
3. Save a screenshot of the next page. Which heading did you see? Choose **Start over** to try again.

### Run the same check with Muggle Test

Open your workshop project in Studio on your laptop. Check the website address against `https://multiplex-ai.github.io/muggle-workshop/`. Select the signup case in your test plan. If you need a case, use the instructions below or ask a facilitator to help you add one.

> Use the sample address. Select Create account, then Verify email in the demo inbox. Show me the next page. Pass only if Dashboard opens without another sign-in.

Run the check locally and open the report. The shared demo deliberately returns to **Sign in**. Save the check so you can run it again. If you're using your own product, choose one customer task and write down the result you expect before you run the check.

### Make a change in your own copy

Skip this section if you're following along in a browser. To make the fix, install Muggle Works using [Step 1](#step-1-install-muggle-works), then return here. You'll also need Git, Node.js 22 or later and a GitHub account.

1. [Create a copy of Fieldnotes](https://github.com/multiplex-ai/muggle-workshop/generate) under your own GitHub account. Name the repository `my-fieldnotes`. Leave **Include all branches** unchecked.
2. Replace `YOUR-USERNAME` with your GitHub username and run the commands in a terminal.

```sh
git clone https://github.com/YOUR-USERNAME/my-fieldnotes.git
cd my-fieldnotes
git switch -c fix/verification
node server.mjs
```

Keep the terminal open. Visit [your local copy](http://127.0.0.1:4173/) and open the `my-fieldnotes` folder in your coding agent. Sign in to Muggle AI when prompted and select your project. Start Muggle Do with `/muggle:muggle-do` in Claude Code or `$muggle:muggle-do` in Codex. In Cursor, ask the agent to use Muggle Do. Give your agent this request.

> At http://127.0.0.1:4173/ select Create account and then Verify email in the simulated inbox. Capture the result. If Sign in appears, fix only the redirect and repeat the check. Show me Dashboard, then select Save walk and confirm it changes to Walk saved. Open a pull request against main in my own my-fieldnotes repository with the before and after screenshots. Leave the pull request open for review.

### Review the result and save your rules

Compare your screenshot or report with the [before and after example](https://github.com/multiplex-ai/muggle-workshop/pull/1). Check the first page the customer saw after verification. The shared site keeps the original behavior, so use your local address to check your fix.

Save a starter taste profile with three rules. Adapt the examples for your product and share them with your agent.

- **Customer experience** — After email verification, take the customer straight to their dashboard.
- **Evidence** — Before calling the task complete, show me the page the customer reached.
- **Permission** — Ask me before promising a customer that I'll follow up.

## Next Steps

- **[What You Can Do](getting-started/what-you-can-do.md)**: Everything the agent skills cover
- **[How Muggle Do Works](concepts/how-muggle-do-works.md)**: The build-test-fix cycle behind Step 3
