# Topping Up and Auto Top-Up

When your token balance reaches zero, new runs are refused and scheduled runs are skipped until you add tokens. Muggle tells you in the notification bell and by email, and Hagrid shows the same notice when you open it on an affected project. Each notice links here.

## Topping Up a Personal Wallet

1. Open **Billing** in the dashboard.
2. Click **Top up** and choose a token package.
3. Pay by card.

The tokens are credited as soon as the payment succeeds, and runs can start again. Purchased tokens never expire. The card you pay with is saved for auto top-up, which you can turn off.

## Auto Top-Up

Auto top-up buys a package for you before your balance runs out, so scheduled and CI runs keep going.

1. Open **Billing** and find **Enable Auto Top-Up**.
2. Turn it on.
3. Under **When balance falls below**, set the level that triggers a purchase.
4. Select the package to buy.
5. Under **Payment method**, choose a saved card, or click **Add Payment Method**.
6. Click **Save Settings**.

When your balance falls below the level, the saved card is charged and the tokens are credited at once.

## When an Auto Top-Up Is Declined

A declined card is reported at the moment the charge fails, with the reminder "Your card was declined for the auto top-up." An auto top-up that cannot be attempted, for example because no card is saved, is reported the same way. For an organization, every Owner and Admin is emailed about it, whether or not low-balance emails are switched on.

1. Open **Billing**.
2. Click **Add Payment Method** and save a working card.
3. Select that card under **Payment method** and click **Save Settings**.

If your balance is already at zero, top up once by hand as well, so runs can start before the next auto top-up.

## Low-Balance Alerts

A low-balance alert opens when your balance falls below its alert threshold, so you can top up before runs stop. Runs keep working while the balance is low.

| Wallet | Default threshold | Who is alerted |
| :----- | :---------------- | :------------- |
| Personal | $2 | You, the wallet owner |
| Organization | 20% of the most recent purchase, top-up or grant, unless an Owner set a level | Every Owner and Admin |

The alert shows in the notification bell, by email, and in Hagrid: a notice when you open the panel on a project the wallet pays for, and a dot on the launcher while the panel is closed. Each drop below the threshold alerts once; runs that use more tokens while the balance stays low add no new alert. An organization's low-balance email is sent only while the Owner has low-balance emails switched on.

The alert clears when you top the balance back up above the threshold, or lower the threshold below the balance. The next drop alerts again.

### Alert Threshold

The threshold is set in US dollars. Set it, or switch alerts off, in any of three ways:

- **Dashboard:** open **Billing**. For a personal wallet, change the threshold or switch alerts off in the **Low-balance alert** section. For an organization, an Owner sets the level under **Low balance and auto top-up**; the same level triggers auto top-up. Other members see it read-only.
- **Hagrid:** ask, for example, "Alert me when my balance is below $10". Hagrid asks you to confirm, then sets the threshold of the wallet that pays for the current project. Only the wallet owner, or an Owner for an organization wallet, can change it; anyone else is told who can.
- **Muggle Works MCP:** your AI assistant reads your personal wallet's threshold with `muggle-remote-wallet-low-balance-alert-get` and an organization's with `muggle-remote-organization-wallet-settings-get`, which any member can use. It changes either with `muggle-remote-wallet-low-balance-alert-update`; for an organization's wallet, you must be an Owner.

A new threshold takes effect when it is saved: a balance already below it alerts at once, and a balance at or above it clears an open alert.

Switching alerts off stops low-balance alerts only. A declined auto top-up and an empty balance still alert you.

## Organization Wallets

Work on an organization's projects draws the organization's balance, not yours. Only the organization's Owner and Admins can buy tokens, so they are the ones reminded when it runs out.

- **Buy tokens:** the Owner or an Admin clicks **Buy tokens** on the organization's **Billing** page.
- **Auto top-up:** on by default. The Owner sets the level and the amount under **Low balance and auto top-up**.
- **Members without billing rights:** Hagrid shows the empty balance with "Ask the project owner". Ask an Owner or Admin to buy tokens.

The full rules are in [Enterprise Organizations](billing/enterprise-organizations.md).

## Related

| Topic | Guide |
| :---- | :---- |
| How a balance below zero is covered | [Quotas and Limits](billing/quotas-and-limits.md#overdraft) |
| Plan grants and purchased tokens | [Subscription Plans](billing/subscription-plans.md) |
