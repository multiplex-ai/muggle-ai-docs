# Muggle Test Overview

Muggle AI (muggle-ai.com) helps you **ship faster to your taste without breaking anything**. We make an acceptance loop that uses your product on your behalf and holds your AI accountable for anything wrong, so you only review finished work. Your taste profile gets applied to every project, agent and platform. Our own team went from **3 to 37 merged pull requests a day** with Muggle Works, our AI agent harness.

In Muggle Test, the loop uses your web app in a real browser, discovers user flows, turns plain-English descriptions into replayable test scripts, and checks that features like signup, checkout, and dashboards work correctly — with screenshots as evidence.

## Try a first check

| What you have | Where to start |
| :--- | :--- |
| A report or test link in your email | [Open your report](getting-started/open-a-report.md) to check the saved screenshots and re-check a fix. |
| A public website or preview URL | [Run one website check](getting-started/quickstart-running-tests.md) to approve a journey and replay one test in the cloud. |
| An app on localhost or a private network | [Choose your coding agent](getting-started/mcp-quickstart.md) to run a browser on a computer that can reach your app. |
| No project yet | [Try the sample project](getting-started/hands-on-workshop.md) to check a local page before changing it. |

## On This Page

| Section | Description |
| :------ | :---------- |
| [When to Use Muggle Test](#when-to-use-muggle-test) | Scenarios where Muggle Test helps |
| [What You Get](#what-you-get) | Auto-discovered flows, test scripts, reports |
| [How It Fits Into Your Workflow](#how-it-fits-into-your-workflow) | Development, staging, and production |

## When to Use Muggle Test

| Scenario                                     | Muggle Test Helps By                                |
| :------------------------------------------- | :-------------------------------------------------- |
| You ship changes weekly or faster            | Catching regressions before they reach users        |
| You don't want to maintain browser scripts by hand | Auto-generating and updating test scripts           |
| You care about realistic coverage            | Using your product along real user journeys, not brittle selectors |

## What You Get

| Feature                     | Description                               |
| :-------------------------- | :---------------------------------------- |
| **Auto-discovered flows**   | Login, CRUD, search, dashboards, and more |
| **Executable test scripts** | Re-run on every change                    |
| **Human-readable reports**  | Share results with your whole team        |

## How It Fits Into Your Workflow

```mermaid
flowchart LR
    subgraph dev["Development"]
        code["Code Changes"]
    end
    
    subgraph staging["Staging"]
        deploy["Deploy"]
        test["Run Muggle Tests"]
    end
    
    subgraph prod["Production"]
        release["Release"]
        monitor["Scheduled Tests"]
    end
    
    code --> deploy
    deploy --> test
    test -->|Pass| release
    test -->|Fail| code
    release --> monitor
    monitor -->|Issues| code
```

| Stage                  | How Muggle Test Helps                                     |
| :--------------------- | :-------------------------------------------------------- |
| **Before release**     | Run tests against staging to catch regressions            |
| **After release**      | Schedule regular runs to verify critical flows            |
| **During development** | Quickly verify new features don't break existing journeys |
