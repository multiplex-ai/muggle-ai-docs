# Setting a Project's Login Method

A project has no single login-method switch. Muggle Test signs in the way your app's login page asks, using the accounts you store, the inboxes it can read, and the account each test runs as. Set those three things up once and every test in the project follows them.

## Choose an Approach

Find your app's login method, then follow its row.

| Your app signs in with                  | Set up                                                                                                   |
| :-------------------------------------- | :------------------------------------------------------------------------------------------------------- |
| Email and password, new accounts        | Nothing; Muggle Test signs up with an account it creates                                                 |
| Email and password, an existing account | [Store a login](#login-credentials), then [pin](#account-per-test) the tests that need it               |
| Magic link or emailed code              | Nothing for accounts Muggle Test creates; for your own account, [connect its inbox](#inboxes)           |
| Authenticator app (TOTP)                | See [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md#authenticator-app)                      |
| Texted (SMS) code                       | See [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md#texted-codes-and-push-approvals)        |
| Several kinds of user, such as admin and member | [Store one login per account](#login-credentials) and [pin each test](#account-per-test), or [define roles](#roles) |
| SSO or social sign-in only (Google, Apple) | Not supported; point the project at a staging environment that also allows password login             |

## Login Credentials

Store each existing test account as a **Login credential** secret. Use dedicated test accounts, never a real user's.

**When you create the project:** the **Add Login Credentials** step asks for **Username/Email** and **Password**. Click **Save Test Account**.

**Any time after:**

1. Open your project and click **Credentials**.
2. Click **Add New Secret**.
3. Choose the secret type **Login credential**.
4. Enter **Username or email** and **Password**, and save.

Secret values are never shown to the AI agents that run your tests; they reference each secret by name. Editors can also manage secrets from **Project Details** → **Credentials**.

## Inboxes

Muggle Test reads emailed codes and sign-in links from two kinds of inbox:

| Inbox                                   | Setup                                                                                 |
| :-------------------------------------- | :------------------------------------------------------------------------------------ |
| An account Muggle Test creates          | None; each account comes with its own inbox                                           |
| Your own account's Gmail address        | **Project Details** → **Connected Gmail inboxes** → **Connect Gmail**                 |

Mail sent to any other provider can't be read. When a test's sign-in sends a code to an inbox Muggle Test cannot read, the test is held with a message saying so; add a login whose inbox it can read, or connect the Gmail inbox. Full steps: [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md#emailed-codes-and-sign-in-links).

## Account per Test

Each test signs in as one of these:

| Test setting           | Account it signs in as                                                        |
| :--------------------- | :---------------------------------------------------------------------------- |
| **Not pinned**         | The account Muggle Test creates for the lane (**Local** or **Remote**)         |
| Pinned to a saved login | Only that account                                                            |

To pin, open the test's **Details** and choose the account under **Run as**. When a test's instruction names exactly one saved login, Muggle Test pins it automatically. Full steps: [Pinning an Account to a Test](how-to/pinning-test-account.md).

To see or replace the account Muggle Test creates, open a test's **Run settings · Remote** (or **Local**). Editors can click **Regenerate profile** to give the lane a brand-new account.

## Roles

For flows with several kinds of user, such as a doctor and a patient, define a **test role** per kind of account. Ask your AI assistant, for example:

> "Create a test role *Patient* that Muggle signs up itself, and a role *Doctor* that uses our own account."

| Role source | Meaning                                                                                        |
| :---------- | :--------------------------------------------------------------------------------------------- |
| `CREATED`   | Muggle Test signs each account up itself; the account is disposable                            |
| `SUPPLIED`  | You provide the account, and it is never used up; `allowsChanges` lets tests change its account-wide settings when they can restore them |

The assistant calls `muggle-remote-test-role-create`, and `muggle-remote-test-role-update` to change a role. In a chain of tests, the account supplied for a role replaces a test's own pin for that run.

## In Your Instructions

You rarely need to describe the login in a test's instruction. Name the account when it matters, and Muggle Test picks the matching saved login:

> "Log in as `admin@example.com`, open **Team settings**, and verify a new member can be invited."

## Not Supported

| Login method                         | Alternative                                                   |
| :----------------------------------- | :------------------------------------------------------------ |
| SSO or social sign-in only           | A staging environment that also allows password login         |
| Voice-call codes                     | Email or an authenticator app on the test account             |
| Passkeys and hardware security keys  | A password-based test account                                 |

## Related

| Topic                          | Guide                                                         |
| :----------------------------- | :------------------------------------------------------------ |
| Storing test credentials       | [Testing Behind a Login Wall](how-to/testing-login-wall.md)          |
| Emailed, texted, and app codes | [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md) |
| One account per test           | [Pinning an Account to a Test](how-to/pinning-test-account.md)       |
| Login form shows a CAPTCHA     | [Testing Behind a CAPTCHA Wall](how-to/testing-captcha-wall.md)      |
