# Pinning an Account to a Test

Pinning makes a test always sign in as one saved account. Pin a test when it must see one account's data, such as an admin dashboard or a seeded order history, or when several tests should share one signed-in session.

## Pin an Account

1. Open your project and go to **Test Cases**.
2. Click **Details** on the test's row to open **Test Case Details**.
3. In the **Run as** dropdown, choose the account.
4. Optionally turn on **Always start a fresh session** (see [Fresh Sessions](#fresh-sessions)).
5. Click **Save Changes**.
6. Regenerate the test's script. The pin applies from the next script generation; an existing script keeps replaying as the account it was recorded with.

Pinning needs edit access to the project. With view access, the fields are disabled and **Save Changes** is hidden.

To unpin, choose **Not pinned** and save.

## Accounts You Can Pin

The **Run as** dropdown lists **Not pinned**, then every saved account in the project. Each entry shows the account's email, followed by the names of the secrets that hold its email and password.

| Account                                  | How it gets into the list                                                                  |
| :--------------------------------------- | :----------------------------------------------------------------------------------------- |
| A **Login credential** secret            | Add it under **Credentials** → **Add New Secret**, secret type **Login credential**, with **Username or email** and **Password** |
| A pair of **Ad-hoc** secrets             | Name them with a shared prefix and a login and password suffix, such as `admin_email` and `admin_password` |
| An account Muggle Test creates           | Each lane (**Local** and **Remote**) has one, listed as its own entry                      |

For an **Ad-hoc** pair, the prefix and suffix are joined by `_` or `-`, and the suffixes must come from these lists:

| Part     | Accepted suffixes                                    |
| :------- | :--------------------------------------------------- |
| Login    | `email`, `username`, `user_name`, `login`, `user`    |
| Password | `password`, `pwd`, `pass`                            |

A pin points at project secrets, so it applies to both local and cloud runs.

## Run-Time Behavior

| Situation                      | Pinned                                                                                     | Not pinned                                                                 |
| :----------------------------- | :----------------------------------------------------------------------------------------- | :------------------------------------------------------------------------- |
| Account the test signs in as   | Only the pinned account; if the page is signed in as someone else, the test signs out first | The account Muggle Test creates for the lane, or a saved login the test names |
| Browser session                | Shared by every test pinned to the same account; kept apart from other accounts           | Shared by unpinned tests, on the lane's Muggle-created account            |
| Pinned secret was deleted      | The run fails before the browser opens, with **Pinned account secrets are missing**; it never falls back to another account | —                                                                          |

On local runs, a pinned account's signed-in session is kept on your machine, per user, project, and account, so later runs start signed in.

### Automatic Pinning

When Muggle Test generates a test whose instruction names exactly one saved login, by its username or its secret name, it pins that account for you. Check **Run as** after generating if you meant a different account.

> "Log in as `admin@example.com`, open **Orders**, and verify the export button downloads a CSV."

## Fresh Sessions

**Always start a fresh session** clears cookies and storage before the run, so the test begins signed out even when its account has a saved session.

| Label beside the switch       | Meaning                                                    |
| :---------------------------- | :--------------------------------------------------------- |
| *(inferred from the test)*    | Muggle Test set the value from the test's instruction      |
| *(set by the test graph)*     | The value comes from the test's place in a chain of tests  |

When a test starts from a brand-new account on every run, the dialog notes that it regenerates every run: Muggle Test generates its script each time instead of replaying a recording, because the recorded account no longer exists.

## Chained Tests

When tests run as a chain, each child test continues from its parent:

- A child that runs as the **same account** as its parent continues the parent's signed-in session.
- A child that runs as a **different account** starts a fresh session, unless you set **Always start a fresh session** yourself.
- When the chain assigns the test an account you supply for a role, such as **Admin** or **Patient**, that account replaces the test's own pin for the run.

## Pinning From Your AI Assistant

Ask your assistant in plain language:

> "Pin the test case *Admin exports orders* to the `admin@example.com` login, and make it always start a fresh session."

The assistant calls `muggle-remote-test-case-update` with:

| Field                      | Type   | Description                                                         |
| :------------------------- | :----- | :------------------------------------------------------------------ |
| `pinnedAccount`            | object | `{ emailSecretId, passwordSecretId }` of the account; `null` unpins |
| `alwaysStartsFreshSession` | boolean | Clears cookies and storage before every run                        |

A secret id that isn't in the project is rejected with `Pinned account secret <id> was not found in project <id>`.

## Emailed Codes on a Pinned Account

A test pinned to an account Muggle Test creates can read that account's inbox for codes and sign-in links. A test pinned to your own account can read its email only after you connect the address under **Project Details** → **Connected Gmail inboxes**. See [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md).

## Troubleshooting

| Message or symptom                       | Solution                                                                                  |
| :--------------------------------------- | :---------------------------------------------------------------------------------------- |
| **Pinned account unavailable**           | The pinned secret was deleted or renamed; choose another account, or re-create the secret  |
| **Pinned account secrets are missing**   | Same cause, reported by a run; re-pin the test and regenerate its script                   |
| **Couldn't load project accounts.**      | Reload the dialog; if it persists, check that you can open **Credentials**                 |
| Account isn't in the **Run as** list     | Store it as a **Login credential**, or rename the **Ad-hoc** pair to the suffixes above    |
| Test still signs in as the old account   | Regenerate the script; existing scripts replay as the account they were recorded with     |

## Related

| Topic                          | Guide                                                              |
| :----------------------------- | :----------------------------------------------------------------- |
| How a project signs in         | [Setting a Project's Login Method](how-to/project-login-method.md)        |
| Storing test credentials       | [Testing Behind a Login Wall](how-to/testing-login-wall.md)               |
| Emailed, texted, and app codes | [Testing Two-Factor (2FA) Login](how-to/testing-two-factor-login.md)      |
