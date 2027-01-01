# What Is a Muggle Brain?

A Muggle Brain is your own knowledge base, kept where both you and your AI agents can read it. It holds what you decided and why, so an agent can look up the answer instead of guessing or asking you again.

It isn't something Muggle AI hosts. You choose the place and you own the files.

```mermaid
flowchart LR
    You([You]) -->|ask for work| Agent[Your AI agent]
    Brain[("Your Muggle Brain<br/>map, decisions, designs")] -->|past decisions| Agent
    Agent -->|drafts new ones| Brain
    You -->|approve| Brain
    Agent -->|builds| Product[Your product]
```

## Why You Need One

AI agents make a lot of decisions quickly, and most of the reasoning disappears when the chat ends.

| Without a brain | With a brain |
| :-- | :-- |
| Each session starts from zero | The agent reads past decisions first |
| You explain the same background again | You write it down once |
| Two agents solve the same problem in different ways | Both follow the same decision |
| Design docs end up wherever the agent put them | Each kind of document has one home |
| Switching AI tools means starting over | Your files work with any tool |

## Brain, Taste, and Repository Instructions

They answer different questions, so keep them separate.

```mermaid
flowchart LR
    Brain[("Muggle Brain<br/>what we decided, and why")] --> Agent[Your AI agent]
    Taste["Muggle Taste<br/>how I like work done"] --> Agent
    Repo["Repository instructions<br/>how to work in this code"] --> Agent
    Agent --> Work[Finished work]
```

| Where | Question it answers | Example |
| :-- | :-- | :-- |
| **Muggle Brain** | What did we decide, and why? | "Guests can check out without an account, because sign-up lost us orders" |
| **Muggle Taste** | How do I like work done? | "Error messages tell the reader what to do next" |
| **Repository instructions**, such as `AGENTS.md` or `CLAUDE.md` | How do I work in this codebase? | "Run the linter before you push" |

You write or approve what goes in your brain. Muggle Taste learns from your corrections.

## Where to Keep It

Pick the place you already use. A brain you keep up to date beats a better tool you don't open.

| Place | Good for | Keep in mind |
| :-- | :-- | :-- |
| Folder on your computer | Working alone | Back it up |
| Synced folder, such as Dropbox | Several computers or a small team | Two people editing one file can create conflicting copies |
| Git repository | Teams that review changes | Everyone who contributes needs access |
| Online documents, such as Google Docs | Teams that already write there | Your agent needs its own connection to the service |

## Recommended Approach

1. **Start with what you have.** Use your existing notes as they are. Don't reorganize them first.
2. **Write a map.** Add one short page that says what lives where. Your agents read it first.
3. **Give each fact one home.** Link to it from elsewhere instead of copying it, so there is only one version to update.
4. **Record the reason, not just the choice.** The reason tells an agent when a decision no longer applies.
5. **Approve what goes in.** Let agents draft, but check a decision before it counts.
6. **Replace, don't pile up.** When a decision changes, update it and say what it replaced.
7. **Keep secrets out.** Never store passwords, API keys, or customers' personal data.

### A Map to Copy

This example is for an invented online plant shop:

```markdown
# Map

- Decisions: one page each in `decisions/`. Say what we chose, why, and what we rejected.
- Designs: one page per feature in `designs/`, written before the work starts.
- Customers: who buys from us and what they ask for, in `customers.md`.

If a page is out of date, fix it or flag it. Don't write a second one.
```

### A Decision to Copy

From the same invented shop:

```markdown
# Guests can check out without an account

Decided: 3 March

We let people buy without signing up. Half of the people who left at checkout
left on the sign-up page.

Rejected: asking for an account after payment. It confused people about whether
the order went through.

Look at this again if we add subscriptions.
```

## Use It With Your Agents

Tell your agents where your brain is. Add a few lines to the instructions file in each repository, `AGENTS.md` or `CLAUDE.md`:

```markdown
## Project knowledge

Our knowledge base is at <folder path or repository>. Read its map before you start.
Follow the decisions there. If a request conflicts with one, tell me which.
Design docs go in <repository>, under `designs/`.
```

Any AI coding tool that reads the file can follow it. In a public repository, leave out private paths and names.

[Muggle Do](concepts/how-muggle-do-works.md) also uses the design docs line. When a change needs a design, it opens a pull request with the design in the place you named, and starts building after you merge it. For this, design docs need to be in a Git repository. Your other notes can live anywhere your agent can read.

## Common Problems

| Problem | What to do |
| :-- | :-- |
| The agent ignores a decision | Check that the instructions file names your brain and that the map lists the page |
| A design doc lands in the wrong place | Add the design docs line to the instructions file of the repository you're changing |
| The agent can't open your online documents | Connect the service in your AI tool, or keep the pages it needs in a folder |
| Two pages disagree | Keep one, and replace the other with a link |
