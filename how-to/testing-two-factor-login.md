# Testing Two-Factor (2FA) Login

Muggle Test completes two-factor sign-in during a run. It reads emailed codes and sign-in links, receives texted codes, and generates authenticator-app codes, so a test gets past the second step without a mail stub, a test-only backdoor, or 2FA turned off.

You don't mention the code in your instruction. When the page asks for one, Muggle Test fetches or generates it and types it in.

## Supported Methods

What you set up depends on whose account the test signs in with.

| Second factor                        | Account Muggle Test creates | Your own test account                                    |
| :----------------------------------- | :-------------------------: | :------------------------------------------------------- |
| Emailed code or magic link           |      ✅ No setup needed      | ✅ After you [connect its Gmail inbox](#emailed-codes-and-sign-in-links) |
| Authenticator app (TOTP)             |      ✅ No setup needed      | ✅ After you [store its setup key](#authenticator-app)    |
| Texted (SMS) code                    |  ✅ To a US virtual number   | Local runs only, [with your help](#texted-codes-and-push-approvals) |
| Push approval (Duo, Okta Verify)     |              ❌              | Local runs only, [with your help](#texted-codes-and-push-approvals) |
| Voice-call code                      |              ❌              | ❌                                                        |
| Passkey or hardware security key     |              ❌              | ❌                                                        |
| Social sign-in only (Google, Apple)  |              ❌              | ❌                                                        |

```mermaid
flowchart LR
    A[Enter email and password] --> B{App asks for a second factor}
    B -->|Emailed code or link| C[Read the newest message in the inbox]
    B -->|Authenticator code| D[Generate the current code from the stored setup key]
    B -->|Texted code| E[Read the newest text to the account's number]
    C --> F[Type the code or open the link]
    D --> F
    E --> F
    F --> G[Continue the test signed in]
```

## Accounts Muggle Test Creates

When a test needs a new account, such as a sign-up flow, Muggle Test signs up with its own login profile. Each project keeps one profile per lane, one for **Local** runs and one for **Remote** runs, and the profile comes with a real email inbox that Muggle Test reads.

| Second factor     | How Muggle Test handles it                                                                                     |
| :---------------- | :------------------------------------------------------------------------------------------------------------- |
| Emailed code      | Reads the newest message in the profile's inbox, finds the code or sign-in link, and enters or opens it        |
| Authenticator app | On your app's 2FA setup screen, reads the setup key or QR code, saves it to the profile, and generates codes from it on later sign-ins |
| Texted code       | Enters a US virtual number when the app asks for a phone, then reads the code texted to the number             |

Nothing needs configuring. Write the flow as a user would describe it:

> "Sign up for a new account, turn on two-factor authentication with an authenticator app, sign out, sign back in, and verify the dashboard loads."

> "Sign in as the test user, enter the verification code from the email, and verify the account page shows the user's name."

To see the profile, open a test case and go to **Run Settings** → **Run settings · Remote** (or **Local**). Editors can click **Regenerate profile** to give the lane a new identity. The tests then use a brand-new account, so data the old account built up is no longer reached.

> 💡 The number is a US virtual number, and some services refuse to text virtual numbers. If your app's texted code never arrives, use email or an authenticator app for that test.

## Your Own Test Account

Use a dedicated test account, never a real user's. Store its email and password as described in [Testing Behind a Login Wall](how-to/testing-login-wall.md), then set up its second factor below.

### Emailed Codes and Sign-In Links

Muggle Test reads mail sent to your own address once you connect that address's Gmail inbox. Other mail providers can't be connected, so give the test account a Gmail address or use an account Muggle Test creates.

**Cloud and local runs (dashboard):**

1. Open your project and click **Project Details**.
2. Under **Connected Gmail inboxes**, click **Connect Gmail**.
3. Sign in with the test account's Google account and allow read access.
4. Confirm the inbox shows **Connected**.

If the inbox later shows **Needs reconnect**, click **Reconnect** and sign in again. Click **Disconnect** to stop Muggle Test reading it.

**Local runs only (from your machine):**

A local connection keeps the Gmail grant on your computer instead of in your Muggle project. Ask your AI assistant to "connect Gmail for local runs", or run:

```bash
muggle gmail connect --project <project-id>
```

| Command                    | What it does                                  |
| :------------------------- | :-------------------------------------------- |
| `muggle gmail connect`     | Connects a Gmail inbox for local runs         |
| `muggle gmail connections` | Lists the inboxes connected on this machine   |
| `muggle gmail disconnect`  | Removes a connection from this machine        |

The local connection needs your own Google Cloud OAuth client of type **Desktop app**, with the Gmail API enabled and the read-only Gmail scope (`gmail.readonly`). The grant is stored under `~/.muggle-ai/gmail/`. Local runs try the local connection first, then the dashboard connection.

### Authenticator App

Muggle Test generates authenticator codes from the account's setup key, the secret your app shows when 2FA is first turned on.

1. **Get the setup key.** In your app, sign in as the test account, open its security settings, and start authenticator-app setup. Instead of scanning the QR code, choose the option to enter the key manually (often **Can't scan the QR code?**). Copy the key, a string such as `JBSWY3DPEHPK3PXP`.
2. **Keep a copy for yourself.** Add the same key to your own authenticator app before you finish setup, so you can still sign in to the test account by hand. One key can feed several authenticator apps.
3. **Finish setup** in your app by entering the code your authenticator shows.
4. **Store the key as a project secret.** Open **Project Details** → **Credentials**, click **Add New Secret**, choose the **Ad-hoc** secret type, and enter a **Secret Name** such as `Test account authenticator key` and the key as the **Secret Value**.
5. **Attach the key to the lane.** Ask your AI assistant:

   > "Use the secret `Test account authenticator key` as the authenticator secret for the Remote login profile of my project."

   The assistant calls `muggle-remote-managed-profile-field-set` with the field `managed_profile_totp_secret`. Say **Local** instead of **Remote** for local runs, or ask for both.

From the next run on, Muggle Test types the current code whenever the app asks for one. If fewer than 5 seconds of the current code remain, it waits for the next code so the app doesn't reject an expiring one.

| Key requirement | Detail                                                                 |
| :-------------- | :--------------------------------------------------------------------- |
| Format          | Base32 text; lowercase, spaces, and trailing `=` padding are accepted  |
| Code settings   | 6 digits, 30-second period, SHA-1 (the default for Google Authenticator and most apps) |
| Per lane        | One authenticator key per lane; attaching yours replaces any key a run captured for an account Muggle Test created |

> ⚠️ Don't paste the setup key into a chat with your assistant. Store it in **Credentials** and refer to it by name, as in step 4.

### Texted Codes and Push Approvals

A code texted to your own phone, or a push prompt on your phone, can only be completed by you. On a local run with the browser open, the run pauses at that step and asks you to enter the code or approve the prompt in the browser, then click **Resume**. A cloud run can't wait for you, so it stops at that step.

To run these tests in the cloud, switch the test account's second factor to email or an authenticator app.

## Timing

| Step                 | Limit                                                                  |
| :------------------- | :--------------------------------------------------------------------- |
| Emailed code or link | Muggle Test waits up to 5 minutes for the message to arrive            |
| Texted code          | Muggle Test waits up to 5 minutes for the text to arrive               |
| Shared inbox         | Runs that share an inbox take turns, and each run claims its own message, so parallel runs don't use each other's codes |

## Troubleshooting

| Problem                                       | Solution                                                                                               |
| :-------------------------------------------- | :----------------------------------------------------------------------------------------------------- |
| Run stops while waiting for an emailed code   | Check that your app sends the email, and that the inbox under **Connected Gmail inboxes** shows **Connected** |
| Code goes to a non-Gmail address              | Give the test account a Gmail address, or use an account Muggle Test creates                           |
| Texted code never arrives                     | The service may refuse virtual or US numbers; use email or an authenticator app                        |
| Authenticator code is rejected                | Re-copy the setup key, and check your app uses 6-digit, 30-second, SHA-1 codes                         |
| Cloud run stops at a texted code or push step | Run the test locally with the browser open, or switch the account to email or an authenticator app      |
| Sign-in itself keeps failing                  | See [Login Keeps Failing](troubleshooting/common-issues.md#login-keeps-failing)                        |

## Related

| Topic                      | Guide                                                    |
| :------------------------- | :------------------------------------------------------- |
| Storing test credentials   | [Testing Behind a Login Wall](how-to/testing-login-wall.md)     |
| Project-wide login setup   | [Setting a Project's Login Method](how-to/project-login-method.md) |
| One account per test       | [Pinning an Account to a Test](how-to/pinning-test-account.md)  |
| Login form shows a CAPTCHA | [Testing Behind a CAPTCHA Wall](how-to/testing-captcha-wall.md) |
| More example instructions  | [Local Testing Examples](local-testing/examples.md)      |
