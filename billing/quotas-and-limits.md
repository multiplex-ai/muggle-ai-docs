# Quotas and Limits

Every plan includes unlimited use cases and test cases per project; usage is metered in tokens. Two limits apply to your account: your token balance and your concurrent workflow limit. For each plan's values, see [Subscription Plans](billing/subscription-plans.md).

## Token Metering

The AI work behind scans, test generation, replays, and reports draws tokens from your wallet as it runs.

| Wallet Balance | Result |
| :------------- | :----- |
| Above zero | Work runs and is debited as it completes |
| Zero or below | New AI work is refused until your balance is above zero again |

### Overdraft

Your balance is checked before each AI step. A step that starts while your balance is above zero finishes and is charged in full, even when it costs more than the tokens you have left, so your balance can show a negative number. Steps already running in other workflows at that moment also finish, so the balance can go further below zero. Each workflow then stops at its next AI step (a test run shows "Run stopped: insufficient balance"), and new AI work is refused until your balance is above zero again.

Your grant balance is spent first, so the amount below zero is recorded against your purchased balance.

| What happens next | Effect on a negative balance |
| :---------------- | :--------------------------- |
| You buy tokens, by a package or an auto top-up | The purchase covers the negative amount first; the rest is yours to use |
| Your monthly grant refills (Starter and Professional) | Your grant balance is refilled to your plan amount, and the negative purchased balance still counts against your total, so you can use your plan amount minus the negative amount |
| You are on Free | The grant is never refilled, so only a purchase covers the negative amount |

### Premium on Free and Starter

On Free and Starter, the Premium model runs only on purchased tokens, and only while your purchased balance is above zero. When it is zero or below, Premium work is refused with a message to buy tokens or upgrade your plan; it is never charged to your plan's included tokens. Standard work on your included tokens is unaffected.

[Subscription Plans](billing/subscription-plans.md) covers how grants refill, how purchased tokens work, and which balance is spent first.

## Concurrent Workflows

Your plan sets how many workflows (scans, test generations, replays) can run at the same time.

```mermaid
flowchart LR
    start["Start Workflow"] --> check["Check Concurrent Limit"]
    check -->|"Slot free"| run["✅ Run"]
    check -->|"All slots busy"| wait["Wait in Queue"]
    wait -->|"Slot frees up"| run
    wait -->|"30 minutes pass"| fail["❌ Never Started"]
```

| Situation | Result |
| :-------- | :----- |
| Under your limit | The workflow starts immediately |
| At your limit | The workflow waits and starts when a running workflow finishes |
| Still waiting after 30 minutes | The run fails without starting |

## Enterprise Organizations

An organization's concurrency blocks form **one pool** of 20 workflows per block, shared by every run on every org project, whoever starts it. A run that finds the pool full waits for a free slot, as above. Enterprise runs start ahead of Free and Starter runs when the shared runners are busy.

### Enterprise quotas

| Resource | Enterprise limit |
| :------- | :--------------- |
| Projects | Unlimited |
| Use cases and test cases per project | Unlimited |
| Concurrent workflows | 20 per block; 1 to 3 blocks self-serve, more through sales |
| Per-project concurrency and monthly tokens | Optional cap on each org project, set by the Owner or an Admin |
| Tokens | Prepaid balance, no monthly grant |
| Seats | As purchased (minimum 3); members who only view use none |

### How quota enforcement applies

| Scope | What it counts against |
| :--- | :--- |
| Workflow runs against an org project | The organization's block pool, the project's caps if set, and the organization's token balance |
| Workflow runs against a personal project | The running member's personal plan concurrency, and their personal wallet |

A project at its monthly token cap refuses new work until the calendar month (UTC) turns. When the organization's balance reaches zero, new work on org projects is refused until tokens are bought.

For the full picture of seats, roles, billing, and the personal-vs-org model, see the [Enterprise Organizations guide](billing/enterprise-organizations.md).

## Error Messages

| Message | Meaning | Solution |
| :------ | :------ | :------- |
| "Your token balance is used up. Top up your wallet, then try again." | Your wallet balance is zero or below | Buy a token package or upgrade your plan |
| "Run stopped: insufficient balance. Top up your Muggle Test balance, then run the test again." | Your balance reached zero or below during the run; the step in progress finished and was charged | Buy a token package, then run the test again |
| "You can't use Premium on the Free or Starter plan without purchased tokens." | Premium work on Free or Starter needs a purchased balance above zero | Run on Standard, buy tokens, or upgrade your plan |
| "Never started: the account's concurrent workflow limit was saturated" | Every concurrency slot stayed busy for the 30 minutes the run could wait | Start the run again once running workflows finish, or upgrade for a higher limit |

## FAQ

### Is there a limit on use cases or test cases?

No. Every plan includes unlimited use cases and test cases per project.

### What happens to my tests if I downgrade?

Your use cases and test cases are unaffected. The new plan's concurrency limit applies, and a downgrade never takes tokens away.

### Do plan changes take effect immediately?

Yes. A new plan's concurrency limit applies as soon as the plan changes.

## Next Steps

| Goal | Resource |
| :--- | :------- |
| Compare plans | [Subscription Plans](subscription-plans.md) |
| Set up a team account | [Enterprise Organizations](enterprise-organizations.md) |
| Upgrade your plan | [Billing Dashboard](https://www.muggle-ai.com) |
| Learn about use cases | [How Muggle Test Works](concepts/how-muggle-test-works.md) |
