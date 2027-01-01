# WebVoyager Benchmark Results

Muggle Test, the browser agent in Muggle AI, completes **83.0% of WebVoyager tasks (524 of 631 scored)** in the December 2026 full run, on live public websites with no site-specific tuning.

Muggle AI (muggle-ai.com) helps you **ship faster to your taste without breaking anything**. We make an acceptance loop that uses your product on your behalf and holds your AI accountable for anything wrong, so you only review finished work. Muggle Test is the browser agent in that loop, and WebVoyager measures how reliably a browser agent completes everyday tasks on real websites.

## Results

| Measure | Result |
| :------ | :----- |
| December 2026 full run | **83.0%** (524 of 631 scored tasks) |
| Same 86 tasks, September → November → December 2026 | 47.7% → 66.3% → 82.6% |
| 627 tasks scored in both the November and December runs | 69.5% → 83.1% |
| December under the stricter blocked rule | 85.6% (527 of 616 scored tasks) |

## Progress Across Three Runs

![WebVoyager completion on the same 86 tasks: 47.7% in September 2026, 66.3% in November 2026, 82.6% in December 2026](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/concepts/images/webvoyager-benchmark/webvoyager-progress.svg)

The same 86 tasks ran in September, November and December 2026. Muggle Test completed 41, then 57, then 71 of them.

## Benchmark

[WebVoyager](https://arxiv.org/abs/2401.13919) (He et al., 2024) is a public benchmark of 643 everyday tasks on 15 live public websites.

| Aspect | December 2026 run |
| :----- | :---------------- |
| Tasks | All 643 WebVoyager tasks |
| Websites | The 15 live production sites, with no site-specific tuning |
| Judging | WebVoyager's protocol: a vision model (Claude Opus 5) reads the task, the agent's screenshots and its final answer |
| Step limit | 80 actions per task, the same limit a Muggle Test run uses |
| Travel dates | 63 tasks naming travel dates that had passed were moved to their next occurrence |
| Excluded | 12 of 643: 11 where Hugging Face refused automated access, 1 run that stopped on an internal error |

## Results by Site

![WebVoyager completion by site on the 627 tasks scored in both runs, November 2026 with a 15-step limit against December 2026 with an 80-step limit](https://raw.githubusercontent.com/multiplex-ai/muggle-ai-docs/main/concepts/images/webvoyager-benchmark/webvoyager-by-site.svg)

The chart compares the 627 tasks scored in both the November and December runs. The table lists every scored task of the December run.

| Site | Completed | Scored | Rate |
| :--- | --------: | -----: | ---: |
| Wolfram Alpha | 44 | 45 | 97.8% |
| ESPN | 41 | 44 | 93.2% |
| Cambridge Dictionary | 40 | 43 | 93.0% |
| Hugging Face | 29 | 32 | 90.6% |
| Coursera | 38 | 42 | 90.5% |
| GitHub | 37 | 41 | 90.2% |
| Allrecipes | 40 | 45 | 88.9% |
| Booking.com | 39 | 44 | 88.6% |
| arXiv | 38 | 43 | 88.4% |
| Google Search | 36 | 43 | 83.7% |
| Amazon | 33 | 41 | 80.5% |
| Apple | 33 | 43 | 76.7% |
| BBC News | 27 | 42 | 64.3% |
| Google Maps | 26 | 41 | 63.4% |
| Google Flights | 23 | 42 | 54.8% |
| **All sites** | **524** | **631** | **83.0%** |

## November to December Gains

On the 627 tasks scored in both runs, completion rose from 69.5% to 83.1%, for two reasons:

- **Step limit.** The November run allowed 15 steps per task; the December run allowed 80. 60 December passes took more than 15 steps.
- **Agent improvements.** Muggle Test now recovers when a page crashes mid-task, handles custom date pickers, and clears cookie and consent dialogs served from another site.

## Hardest Sites

| Site | December result | Difficulty |
| :--- | :-------------- | :--------- |
| Google Flights | 23 of 42 | Sometimes refuses automated searches outright |
| Google Maps | 26 of 41 | Controls that ignore ordinary clicks |
| BBC News | 27 of 42 | Content that changes by the hour |

## Interpreting the Numbers

| Topic | Detail |
| :---- | :----- |
| Stricter blocked rule | When a site returns its generic error page in place of results, the headline scores the task as failed. Scoring those tasks as blocked instead puts December at 85.6% (527 of 616): 15 more tasks drop out as site refusals, 14 of them on Google Flights, and 3 failures are rescored as passes. The headline stays at 83.0%. |
| Run-to-run spread | About 2–3 points. Two runs of one unchanged build on the same 86 tasks scored 66.3% and 64.0%. |
| Other published scores | Published WebVoyager scores from other agents use different judges, task subsets and step limits, so they are not comparable with these results. |

## Getting Started

Install Muggle Works to put the same browser agent to work on your own product: [Claude Code](getting-started/install-claude-code.md), [Codex](getting-started/install-codex.md), [Cursor](getting-started/install-cursor.md), or [other MCP clients](getting-started/install-other-mcp-clients.md). The [MCP quickstart](getting-started/mcp-quickstart.md) connects your AI assistant in under 5 minutes.
