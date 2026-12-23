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

A declined card is reported at the moment the charge fails, with the reminder "Your card was declined for the auto top-up."

1. Open **Billing**.
2. Click **Add Payment Method** and save a working card.
3. Select that card under **Payment method** and click **Save Settings**.

If your balance is already at zero, top up once by hand as well, so runs can start before the next auto top-up.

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
