# CLAUDE.md

This file provides guidance to Claude Code when working with code in this repository.

> **{{PROJECT_NAME}}** — {{ONE_LINE_PITCH}}

**`AGENTS.md` holds the rules** — conventions, the spec → plan → branch workflow, the gates and the branch/release rules.
**How each area is built today lives in `docs/architecture/`** (index: `docs/architecture/architecture.md`).
Read `AGENTS.md` first. This file adds the Claude Code-specific rules and the engineering decisions record.
When code conflicts with either file, the code is the source of truth — update the file in the same change.

@AGENTS.md

---

## Session rules

0. **Read the memory notes first, every session:** open the project memory `MEMORY.md` and read the notes it lists that apply
   (workflow rules, owner preferences, open decisions). They are background context: verify a named file, branch or flag
   against the code before relying on it, and update or delete a note that turns out wrong.
1. **Read before working, every session:** `AGENTS.md`, the newest entry at the top of `docs/STATE.md`, and the roadmap
   (`docs/superpowers/plans/roadmap.md`) from its top down to the `# DETAIL (older notes)` line. The history below that line
   is searched, not read: grep it by the area's words before touching an area. Compare STATE's in-flight branch with
   `git branch --show-current`; git wins on facts, the docs win on rejected approaches and loose ends.
2. **Architecture files:** open `docs/architecture/architecture.md`, then read the file for the area you are about to change,
   debug, review or specify. Update that file in the same change when the code changes.
3. **Update `docs/STATE.md` and the roadmap at the moment state changes** — branch created, PR opened or merged, approach
   rejected, owner decision recorded. Not at session end. Bump `_Last updated:_`.
4. **No worktrees** (unless the owner says otherwise). Branch directly in this folder from a fresh `origin/{{INTEGRATION_BRANCH}}`
   so the branch stays visible in the owner's editor.
5. **Chat length:** every turn re-reads the whole chat, so keep chats short. A **big PR** (a feature, a migration,
   auth/billing/deletion, anything that gets the Opus review) gets its own chat: start a new chat once it is open and the
   owner has the result. **Small PRs** (a fix, a test, a script, a doc) go up to **3 per chat**. Either way, start a new chat
   when the chat's **growth** passes **~150k tokens**. Growth = context now minus the baseline (the context at the chat's
   first reply). Measure with `python3 tools/chat-size.py` and say baseline, now and growth after the required reading and
   at each PR boundary. The mark is a boundary for the NEXT piece of work, never a reason to stop a big PR in the middle.
   Before the chat ends, write the state to `docs/STATE.md`, the roadmap line and the memory notes, so the next chat starts
   from files, not from the old transcript. Never cut a quality step to save tokens.
6. **Language:** reply to the owner in {{OWNER_LANGUAGE}}; code, docs, commits, PRs and the tracker stay in English.
7. **Quiet progress:** no per-step or restart messages. One summary after a batch of work; speak up mid-way only for
   decisions, blockers or something important.

## Design fidelity (UI projects; delete this section otherwise)

Every UI change that has an approved prototype in `docs/design/<topic>/` is built from the prototype's own markup and
styles, never from the old component restyled. Before a UI PR is called ready, open the prototype and the build side by side
on every target device ({{DEVICE_LIST}}), list every visible difference per component (rows, marks, cards, buttons, links,
spacing, type sizes, colours, motion), fix them all, and report **SAME / DIFFERS per component**. A device not checked is
named NOT CHECKED, never SAME. Reduced motion is always checked. Final visual checks run on a real device viewport
(simulator/emulator), never only in a resized desktop browser.

## Pre-PR review

**Order, always:** gates → mutation run (tiered by risk: none for no-behaviour PRs, light by default, full only for
billing, deletion, auth/security, database and user-data writes) → fix every survivor test-first → THEN the Opus review →
fix its findings → push only when the owner says go. Reports the owner reads (mutation, review, eval, measurements) may be
HTML artifacts; repo docs and PR text stay markdown.

Before EVERY behaviour-changing PR (not a docs-only or copy-only PR), after the gates and the mutation run, start ONE
fresh-context reviewer subagent — the author's own review misses what a fresh reader catches:

- **Model:** `model: "opus"`, `effort: "high"`. Its prompt says "do not call advisor".
- **Give it:** the branch diff as a file (`git diff <base>...HEAD`), the spec and plan paths, `AGENTS.md`, `CLAUDE.md`, the
  `docs/architecture/` file for every area the diff touches, the plan's `Ruling:` lines and the boundary producers/consumers to read.
- **Ask for:** findings ranked Critical / Important / Minor, each with `file:line` and a concrete failure scenario, verified
  against the code (no speculation, PLAUSIBLE when unconfirmed), plus what it declined to judge.
- **Then:** fix every finding test-first (RED → GREEN) BEFORE the push, Minor included; **ask the owner before acting on an
  Important or Critical one**. A finding not fixed is a `Ruling:` line in the plan, named in the PR body. One review per PR;
  review again (scoped to the fix diff) only when a fix changes the design.

## Workers

Build work goes to ONE worker per PR ({{WORKER_NAME}}: another agent or a separate Sonnet chat) from a task file in
`docs/agents/` (template there). The worker replies with a plan first and edits nothing until "go". Claude checks the plan
against the owner's answers, then **re-runs every gate and reads the code itself** when the worker reports — never trusts the
report alone — then runs the device pass, the Opus review and the push. Sensitive areas (auth, billing, deletion, migrations,
secrets) stay with Claude unless the owner opens them. One agent edits the folder at a time.

## Tools

- **Monitors for long local jobs** (tests, e2e, builds, mutation runs); never a monitor on remote CI. After a push, check CI
  only when the owner asks, with one call. No sleep-polling.
- **Local CI runners / containers** ({{RUNNERS_OR_NONE}}): start them for a push that needs them, switch them off when the
  work is finished (check no run is queued first).
- **Tracker** ({{TRACKER}}): Claude moves an issue to In Progress when its branch starts; In Review and Done are the owner's.
- **Merge** only after every check passes; merges and production steps are the owner's unless they say otherwise.
- **Skills on demand:** spec → plan → TDD (`superpowers`), UI critique, research, cleanup passes. Use the project's own skills first.

## Model & effort policy

Use the **least expensive model and lowest effort that completes the task reliably**; quality and safety stay primary.
Long form: `docs/architecture/model-policy.md`.

| Tier | Claude Code | Use it for |
|---|---|---|
| **Mechanical** | Sonnet at effort Low | Text, renames, formatting, tiny isolated fixes, simple tests, docs/STATE/roadmap, mutation runs. |
| **Implementation (default)** | Sonnet at effort High (set High explicitly) | Components, services, CRUD, forms, validation, tests, multi-file work, scoped refactors. |
| **Deep reasoning** | Opus at effort High (set High explicitly) | Specs, plans, architecture, root-cause debugging, races, cache/state sync, security, auth/payment correctness, every pre-PR review. |

**Workers and other vendors** (full roster: `docs/architecture/model-policy.md`): Gemini 4 Neon (Antigravity CLI) = main
worker for whole branches and an extra reviewer; Codex **Astra 6.3** = Opus 5.5 level or higher (owner, 2026-12-15; not yet compared with 5.6), for
hard builds and second opinions; Codex **Sol 6.2** = junior, simplest PRs only; a separate Sonnet 5.6 chat = worker without
sandbox limits; Haiku 5.5 = in-product AI calls only; Fable 5.2 = only with the owner's yes. The Opus review stays mandatory.

- Before every substantive task, state the recommended model + effort + one honest sentence why, once per task. The owner
  decides; never claim a switch happened unless the owner confirms it. Lead with "switch to X" when the tier changes.
- Lower effort first, switch model second. Fast mode is not a saving. Extra/Max effort only with the owner's yes for a named task.
- Subagents only when the owner asks — the standing exception is the pre-PR reviewer. A mechanical subtask runs on `sonnet`.
- Advisor (if available): only when really needed — before committing to a risky design, when stuck, before calling a
  behaviour-changing branch done. {{ADVISOR_RULE}}

---

## Commands

The project commands are under **Commands** in `AGENTS.md`. Environment and secrets: {{ENV_NOTES}}.

---

## Key architectural decisions

Record each decision here as it is made: the choice, the date, the evidence, the rejected alternative and when to revisit.

### Decision 1: {{TITLE}}
{{What was decided, why, what it costs, and the condition that would reopen it.}}

---

## Conventions

{{Project-wide conventions that are Claude-specific; the shared ones live in AGENTS.md.}}
