# Claude project template

A portable copy of the way Fitcheck is built with Claude Code: the rules, the memory, the state files, the
spec → plan → branch path, the worker hand-off, the gates, the mutation tiers, the fresh-context Opus review and
the owner's "go". It is not tied to one stack: pick a **profile** (web, iOS, Android, backend, library/CLI,
data/ML, or non-code work such as research, writing or design) and the same process runs on top of it.

## What is inside

| Path | What it is |
|---|---|
| `CLAUDE.md` | Claude Code rules: session start, state updates, chat length, design fidelity, pre-PR review, tools, model policy, decisions record. |
| `AGENTS.md` | Shared rules for every agent: where detail lives, invariants, spec → plan → branch, gates, branch/release flow, PR text, comments. |
| `profiles/*.md` | One block per project type: gates, device checks, mutation tool, release steps, caution areas. Paste one (or several) into `AGENTS.md`. |
| `docs/STATE.md` | Newest-first log of what changed, what was decided, what is NEXT. |
| `docs/superpowers/plans/roadmap.md` | Dashboard + NEXT UP + the `# DETAIL (older notes)` line; history below it is grepped, not read. |
| `docs/superpowers/plans/PLAN-TEMPLATE.md` | Executable plan with tasks, TDD steps, verification and the review ledger (`Ruling:` lines). |
| `docs/architecture/` | `architecture.md` index, `AREA-TEMPLATE.md`, `model-policy.md`, `areas-requiring-caution.md`. How each area works today. |
| `docs/agents/` | Worker rules, the task-file template and the fixes-file template. |
| `docs/runbooks/` | Versioning and release runbooks. |
| `reports/handoff/TEMPLATE.md` | What a worker writes when it stops. |
| `memory-seed/` | Starting memory notes (feedback rules) and `MEMORY.md` index for `~/.claude/projects/<slug>/memory/`. |
| `tools/new-project.sh` | Copies the template into a folder, fills the placeholders, seeds memory. |
| `tools/test-new-project.sh` | Checks the script above in temporary folders; run it after changing the template. |
| `tools/chat-size.py` | Prints baseline / now / growth of the current Claude Code chat (the chat-length rule). |

## Start a new project

On GitHub: **Use this template** on `1curafu/claude-project-template`, clone the new repo, then run its own script on itself
(`tools/new-project.sh . "MyApp" web`): it fills the files in place and seeds memory. Or from a local copy of the template:

```bash
tools/new-project.sh ~/Developer/MyApp "MyApp" web
# profile: web | ios | android | backend | library | data | noncode (comma list for several, e.g. web,ios)
```

Then, in the new folder:

1. Fill every `{{…}}` left in `CLAUDE.md` and `AGENTS.md` (`grep -rn '{{' .`).
2. Decide what is gitignored. Fitcheck keeps `docs/` and `AGENTS.md` local (`.gitignore.example`) and backs them up in a separate
   private repo; a team repo usually commits them.
3. Open Claude Code there and send the first message from "First message" below.

## First message for a new project

> Read CLAUDE.md, AGENTS.md, docs/STATE.md and the roadmap. This is a new project: {{one paragraph about it}}.
> Start with the survey: what exists, what the first spec should cover, which profile gates apply, and a short plan
> for my yes. Measure the chat (tools/chat-size.py) and say baseline / now / growth.

## Adopt it in an existing project

Copy `CLAUDE.md`, `AGENTS.md`, `docs/`, `reports/` and `memory-seed/` by hand, then ask Claude: "Survey the repo and
fill AGENTS.md (overview, architecture, invariants, commands) and one `docs/architecture/` file per area from the code."
The code wins over the docs; the docs win on rejected approaches and owner decisions.

## The loop, in one picture

```text
owner idea → survey → spec (Opus High) → owner yes → plan (Opus High) → branch from fresh develop
  → build test-first (worker or Sonnet High, from a task file; plan first, then "go")
  → Claude re-runs every gate itself → device / visual pass → mutation run (tiered)
  → fresh-context Opus review → fixes test-first (ask before Important/Critical)
  → owner "go" → push → PR to develop → owner merges → release branch → main
STATE + roadmap + memory updated at each state change; new chat after a big PR or ~150k growth.
```
