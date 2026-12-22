# Claude project template

A ready-made way to run a project with Claude Code: rules, memory, state files, plans, reviews and model choices.
You make the decisions; Claude plans, builds, checks its own work and asks before anything that matters.

It is the process Fitcheck is built with, without the Fitcheck code. It fits a web app, iOS, Android, a backend, a library,
data work, or work without code such as research and writing.

**On this page:** [Quick start](#quick-start) · [How the work flows](#how-the-work-flows) · [Which model to use](#which-model-to-use) ·
[Workers](#workers-a-second-chat-that-builds) · [Quality checks](#quality-checks) · [Chats, state and memory](#chats-state-and-memory) ·
[Messages to copy](#messages-to-copy) · [What each file is for](#what-each-file-is-for) · [Existing project](#use-it-in-an-existing-project) ·
[Problems](#problems-and-answers) · [Keep the template healthy](#keep-the-template-healthy)

## Quick start

**You need:** macOS (tested) or Linux, `git`, `python3` and [Claude Code](https://code.claude.com/docs). The spec, plan and test-first steps use the
`superpowers` plugin: `claude plugin install superpowers@claude-plugins-official`.

**1. Create the project** from a local copy of this template:

```bash
git clone https://github.com/1curafu/claude-project-template.git
claude-project-template/tools/new-project.sh ~/Developer/MyApp "MyApp" web English
#                                            folder            name    profile  language Claude answers in
```

| Profile | For |
|---|---|
| `web` | Next.js, React, Vite with a backend service |
| `ios` · `android` | Native apps |
| `backend` | API or service in any language |
| `library` | Library, CLI or SDK |
| `data` | Data, ML or AI features |
| `noncode` | Research, writing, design, operations |

Several at once: `web,ios`. Without a language, Claude answers in Russian (the template owner's default).
The script never changes a file that was already there, and running it twice is safe.

*Or on GitHub:* press **Use this template**, clone your new repo, and inside it run `tools/new-project.sh . "MyApp" web English`.
Then replace this README with your own.

**2. Decide what goes into git.** In a team, commit everything. Working alone, you can keep the docs local: copy `.gitignore.example`
to `.gitignore`. Then back them up in a separate **private** repo, because git no longer protects them.

**3. Make the first commit and the working branch.** `main` is production, `develop` collects finished work:

```bash
cd ~/Developer/MyApp
git add -A && git commit -m "Project rules from the template"
git switch -c develop
```

**4. Open Claude Code there** (`claude --model opus --effort high`) and send the [first message](#messages-to-copy). Claude surveys the
project and fills the `{{…}}` fields in `CLAUDE.md` and `AGENTS.md` with you: what the product is, the stack, the commands, the devices to check,
the tracker. To see what is left: `grep -n '{{' CLAUDE.md AGENTS.md`.

## How the work flows

```text
idea → survey → spec → YOU: yes → plan → YOU: yes, and who builds → branch from develop
     → build, tests first → all checks → device check → mutation run → fresh review → fixes
     → YOU: "go" → push → pull request to develop → YOU merge → release branch → main
```

| Step | Who | Result |
|---|---|---|
| Survey | Claude | What exists today, read from the code |
| Spec | Claude, Opus High | What we build and why: `docs/superpowers/specs/` |
| Plan | Claude, Opus High | Exact files, tasks and tests: `docs/superpowers/plans/` |
| Build | Sonnet High, here or in a worker chat | Commits; each test is seen failing first |
| Checks | Claude | Tests, types, lint, build, device pass, mutation run |
| Review | A fresh Opus that did not write the code | Findings: Critical, Important, Minor |
| Push, merge, release | **You** say go; you merge | Pull request, then a release |

**A small job skips the paperwork.** A typo, a rename or an obvious one-file fix needs no spec and no plan.

**What always needs your yes:** a spec, a plan, a Critical or Important finding, a push, a merge, and anything in production.

## Which model to use

There are two separate dials. **Model** is how capable it is. **Effort** is how long it thinks. Turn effort first and change the model second.

### The short answer

| Your task | Model | Effort |
|---|---|---|
| Fix a text, rename, format, update docs, run mutation tests | Sonnet | Low |
| **Build a feature, fix a bug with a known cause, write tests** | **Sonnet** | **High** |
| Write a spec or a plan, choose an architecture | Opus | High |
| Find out *why* something breaks; races, cache, state | Opus | High |
| Login, payments, deletion, migrations, security | Opus | High |
| Review before a pull request | Opus, in a fresh context | Medium; High for login, payments, deletion, security, database |

One question decides it: **is the hard part knowing what to do, or doing it?** Knowing → Opus. Doing → Sonnet.

Example, "add a coupon field to checkout": Opus High writes the plan, because money is involved. Sonnet High builds it from the plan.
Opus High reviews it, again because of the money. Sonnet Low updates the docs.

### Switch in Claude Code

```text
/model sonnet        /model opus        in a running chat
/effort high         /effort low
claude --model sonnet --effort high     when you start one
```

Set High yourself for everything but an ordinary review: Sonnet 5.6 and Opus 5.6 both start at Medium. Claude says at the start of each task which model and effort fit and why;
you switch.

### Model ranking

My own rating next to the independent one from [Artificial Analysis](https://artificialanalysis.ai/) (Intelligence Index v5.1, read 2026-12-21).

| Model | My rating | Artificial Analysis: at High / at its best effort |
|---|---|---|
| Opus 5.6 | **Top.** Plans, hard bugs, every review | **61** / **65** |
| Astra 6.3 | **Top.** As good as Opus 5.5 or better; I have not compared it with 5.6 | 58 / 61 |
| Sonnet 5.6 | **Strong.** Builds most of my code | 54 / 59 |
| Gemini 4 Neon | **Strong.** Great at UI; as a second reviewer it found two real bugs that Opus had missed | 57 / 59 |
| Sol 6.2 | **Junior.** Only simple, exactly described work | 51 / 54 |
| Fable 5.2 | Not rated: I rarely use it because of the price | 58 / 62 |
| Haiku 5.5 | Not rated: it runs inside my product, not on the repository | 26 / 34 |

**My rating decides.** It comes from real pull requests (December 2026); models with the same rating are not in order, and my Claude ratings were made
with the 5.5 versions. Artificial Analysis is a general test: good for noticing a new model, not for choosing one. Compare the *High* numbers, because that is
the effort we work at.

### Who is good at what (checked 2026-12-21)

| Model | Good for | Not for | Price per million tokens, in / out |
|---|---|---|---|
| **Opus 5.6** | Specs, plans, hard bugs, security, every review | Mechanical edits | $4 / $20 |
| **Sonnet 5.6** | Building from a plan, tests, docs | Deciding risky architecture | $2 / $10 |
| **Haiku 5.5** | AI features *inside* your product: tags, short answers | Work on the repository | $0.10 / $0.50 (prompts up to 100K tokens) |
| **Fable 5.2** | A named task you approve | Routine work: twice the price of Opus 5.6 | $8 / $40 |
| **Gemini 4 Neon** | A worker for UI and faithful porting; an extra reviewer | Login, payments, deletion, migrations, secrets | see Google |
| **Astra 6.3** | Hard builds, a second opinion | Simple tasks | see OpenAI |
| **Sol 6.2** | Very simple, well-described pull requests | Anything subtle | see OpenAI |

The full table with the owner's ranking is `docs/architecture/model-policy.md`. This is one owner's experience, so adjust it to yours.

**What we measured.** Two finished pull requests were rebuilt from scratch by four variants and graded with hidden tests and a blind review
(one run each, so only large differences count):

| Variant | Review score, task 1 / task 2 | Cost of both at API prices |
|---|---|---|
| **Sonnet 5.6 High** | 83 / 90 | $2.42 |
| Sonnet 5.6 Medium | 78 / 82 | $1.84 |
| Opus 5.6 Medium | 74 / 84 | $4.50 |
| Opus 5.6 Low | 68 / 91 | $4.20 |

So code stays on Sonnet High. Sonnet Medium is fine for small, clearly described jobs.

Then Opus 5.6 reviewed three finished pull requests again, at High and at Medium (one run each), graded against the bugs already known:

| Review | Serious bugs found (of 7) | Minor bugs found (of 16) | Cost of all three at API prices |
|---|---|---|---|
| **Opus 5.6 Medium** | 4 | 9 | $6.15 |
| Opus 5.6 High | 4 | 6 | $8.06 |

So ordinary reviews run at Medium. No pull request about login, payments or deletion was in that test, so those stay at High. Specs and plans were not tested.

### Spend less without losing quality

- Keep chats short; every turn re-reads the whole chat ([why](#chats-state-and-memory)).
- When a result is poor, fix the plan or split the task before you reach for a stronger model.
- Fast mode costs more; it is not a saving. Extra and Max effort only for a named task.
- Subagents and multi-agent runs use a lot. Keep them for the review and for large audits before a release.
- Never save on tests, the review or the device check.

### When a new model comes out

1. Change the table in `docs/architecture/model-policy.md` and the one above, with the date.
2. Rebuild two merged pull requests with the old and the new model, in separate copies.
3. Compare the tests, a blind review, tokens and time. Move a tier only if the difference is large.

## Workers: a second chat that builds

One chat can plan while another builds. The builder is a *worker*: usually a separate Sonnet High chat, or another vendor's agent.

1. Claude writes a task file from `docs/agents/TASK-TEMPLATE.md` and proposes one worker with a reason. You pick.
2. Open the worker chat in the same folder and send: `Read docs/agents/<task>.md completely and do what it says.`
3. The worker answers with a short plan. Bring it to the main chat; Claude checks it and gives you the answer to send back.
4. The worker builds, writes `reports/handoff/<branch>.md` and stops. It never pushes.
5. Claude runs every check again, reads the code itself, and starts the review.

**Rules:** one worker per pull request · one agent edits the folder at a time · login, payments, deletion, migrations and secrets stay with
Claude · never give another vendor's agent `.env` files, keys or user data.

## Quality checks

| Check | What it catches | When |
|---|---|---|
| Tests, types, lint, build | Broken code | Every change, on the final code |
| Device pass | A screen that differs from the approved design | Every visible change, on a real device or simulator |
| Mutation run | Tests that pass even when the code is wrong | None for docs · light by default · full for money, login, deletion and user data |
| Fresh review | What the author no longer sees | Every pull request that changes behaviour |

A *mutation run* breaks the code on purpose, one small change at a time, and looks at whether a test fails. If none does, a test is missing.

Every finding is fixed with a test first, Minor ones too. A finding left as it is gets a `Ruling:` line in the plan with the reason.

## Chats, state and memory

Claude forgets everything between chats, so whatever matters goes into files:

| Where | Holds |
|---|---|
| `docs/STATE.md` | What happened, newest first, and what is next |
| `docs/superpowers/plans/roadmap.md` | The big picture and the order of work |
| `docs/architecture/` | How each area works today |
| Memory (`~/.claude/projects/<folder>/memory/`) | Your preferences and rules, on this computer only |

**Start a new chat** after a big pull request, after three small ones, or when the chat has grown by about 150k tokens
(`python3 tools/chat-size.py`). First say: *"Write the state and prepare the next chat."*

When a note is wrong, say so and Claude corrects the file. Ask for a memory check now and then: finished topics pile up and mislead.

## Messages to copy

**First message in a new project**

> Read CLAUDE.md, AGENTS.md, docs/STATE.md and the roadmap. This is a new project: *(one paragraph about it)*.
> Survey what exists, fill the `{{…}}` fields and ask me what you cannot know. Then propose the first spec and wait for my yes.

**Every next chat**

> Read the rules, the top of STATE and the roadmap. Tell me where we are and what is next, with the model you recommend.

| You want | Say |
|---|---|
| A new feature | "I want … Survey first, then write the spec." |
| A bug fixed | "This is broken: … Find the cause before you change anything." |
| To approve | "Yes" for a spec or plan; "go" for a push |
| An honest check | "What did you not check?" |
| To end the chat | "Write the state and prepare the next chat." |

## What each file is for

| Path | What it is |
|---|---|
| `CLAUDE.md` | Rules for Claude Code: session start, review, workers, models, decisions |
| `AGENTS.md` | Rules for every agent: workflow, invariants, branches, commands, your profile's checks |
| `docs/STATE.md` | The log |
| `docs/superpowers/specs/` · `plans/` | Specs, plans and the roadmap, with templates |
| `docs/architecture/` | One file per area, the model policy and the areas that need caution |
| `docs/agents/` | Worker rules and task templates |
| `docs/runbooks/` | How to release and how to number versions |
| `reports/handoff/` | What a worker writes when it stops |
| `tools/chat-size.py` | How much the current chat has grown |

These stay in the template and are not copied into a project the script creates:

| Path | What it is |
|---|---|
| `profiles/` | The checks per project type; the script adds yours to `AGENTS.md` |
| `memory-seed/` | The first memory notes; the script puts them where Claude Code reads them |
| `tools/new-project.sh` | The setup script |
| `tools/test-new-project.sh` | Its test |

## Use it in an existing project

1. Commit your work first, then run `tools/new-project.sh /path/to/project "Name" web English` from the template. Files you already have stay as they are.
2. If you already had a `CLAUDE.md` or `AGENTS.md`, ask Claude to merge the template's rules into it, with the matching file from `profiles/`.
3. Send: *"Survey the repo and fill AGENTS.md and one `docs/architecture/` file per area from the code. The code wins over any document."*

## Problems and answers

| Problem | Do this |
|---|---|
| Claude ignores a rule | Check that the chat was opened in the project folder and that `CLAUDE.md` is there. Then quote the rule. |
| The memory notes are not read | The script printed their folder (`memory: …`). It depends on the project path, so after moving the project copy them to the new one. |
| `unknown profile` | Use a name from the profile table. Nothing was created. |
| `this is the template itself` | Give the script another folder, or work in a repo made with *Use this template*. |
| Answers get slow or worse | The chat is too long. Save the state and start a new one. |
| The docs disagree with the code | The code wins. Ask Claude to correct the document in the same change. |
| Two agents changed the same files | Stop both and read `git status`. From then on, one agent in the folder at a time. |

## Keep the template healthy

- After any change here run `tools/test-new-project.sh`. It works in temporary folders and touches none of your projects.
- When a rule changes in a real project, bring it back here.
- This repository is public: no keys, no private data, no names of customers.
