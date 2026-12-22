# Model and effort policy

Select the **least expensive model and lowest effort that completes the task reliably**, keeping quality and safety primary.
Do not pick the strongest model by reflex, and do not raise effort merely because a task is large.

| Role | Claude Code | Use it for |
|---|---|---|
| Mechanical | Sonnet, effort Low | Text, renames, formatting, localized styling, tiny fixes, simple tests, docs/STATE/roadmap, mutation runs. |
| Implementation (default) | Sonnet, effort High (set explicitly) | Normal and complex implementation in known seams; split big work into reviewed phases instead of changing model. |
| Deep reasoning | Opus, effort High (set explicitly) | Specs, plans, architecture, root-cause debugging, races, cache/state sync, security, money/auth correctness, the pre-PR review of a risky PR. |

```text
Mechanical/localized                        → Sonnet Low
Normal work in established seams            → Sonnet High
Complex implementation, architecture known  → Sonnet High in reviewed phases
Hard why/how, architecture, debugging       → Opus High
Pre-PR review: money, login, deletion, data → Opus High
Pre-PR review: every other PR               → Opus Medium
```

- Model and effort are separate dials: lower effort first, switch model second.
- Fast mode is not a saving. Extra/Max effort and any model above Opus only with the owner's yes for a named task.
- If a plan is loose, fix the plan, do not raise the model. Do not repeat a failed speculative attempt: decide whether it
  needs smaller phases (Sonnet) or an unresolved root cause (Opus).

## Model roster: which model, for what (owner's experience, 2026-12-15)

Owner experience in this kind of work outranks public benchmarks; update this table when it changes and date the line.
Names change fast: confirm the current model names before a new project starts. In the template, the README guide repeats the names; `tools/test-new-project.sh` fails when the two differ.

| Vendor / tool | Model | Level (owner's ranking) | Use it for | Do not use it for |
|---|---|---|---|---|
| Anthropic · Claude Code | **Opus 5.6**, effort High (set it; default is Medium) | top tier | Specs, plans, architecture, root-cause debugging, security and money correctness, **every pre-PR review** (fresh subagent; Medium for ordinary PRs, High for risky ones), checking a worker's plan and result | Mechanical edits (waste) |
| Anthropic · Claude Code | **Sonnet 5.6**, effort High (set it; default is Medium) | strong | Default implementation and default worker (owner, 2026-12-19); a separate Sonnet chat as a worker run like any other worker (task file, plan, "go") | Specs/plans of risky systems |
| Anthropic · Claude Code | **Sonnet 5.6**, effort Low | — | Docs, STATE/roadmap, renames, formatting, mutation runs | Anything that needs judgement |
| Anthropic · API | **Haiku 5.5** | cheap | In-product AI calls (tagging, short structured outputs) | Repository work |
| Anthropic | **Fable 5.2** | twice the price of Opus 5.6, behind it in Anthropic's launch benchmarks (2026-12-21) | Only with the owner's yes for a named task (e.g. a security audit) | Routine work |
| OpenAI · Codex | **Astra 6.3** | **Opus 5.5 level or higher (owner, 2026-12-15; not yet compared with 5.6)** | Hard whole-PR builds, a second opinion on a spec or plan, a complex worker task; watch the Codex limits and price | Simple tasks (cost) |
| OpenAI · Codex | **Sol 6.2**, effort high | junior, weakest | Only maximally simple, well-scoped whole PRs (a guard test, a script, a small refactor) | Anything subtle, security, multi-area work |
| Google · Antigravity CLI | **Gemini 4 Neon** | strong worker | UI and faithful porting; whole branches from a task file (branch, TDD, commits, gates, e2e, simulator shots, hand-off) through a wrapper that keeps secrets out; **extra independent reviewer** next to Opus (`high` for routine, `xhigh` for risky diffs) | Auth, billing, deletion, migrations, secrets (everything it reads goes to Google); replacing the Opus review |

**Rules across vendors**
- One PR = Claude + ONE worker; never split a PR between workers. One agent edits the folder at a time.
- A worker never reviews its own code; the fresh Opus subagent review is mandatory, an extra reviewer (Neon, Astra) is optional and its findings are verified with a probe before acting.
- Each plan proposes ONE worker with one honest reason (an "Executor" line per task when they differ in difficulty); the owner picks.
- Sensitive areas (auth, billing, deletion, migrations, secrets, production) stay with Claude unless the owner opens them.
- No secrets, `.env`, user data or private assets go to an outside vendor's agent; give it env only through a wrapper script.
- Tried and dropped: Opus reviews inside Antigravity (limits too low). Re-propose only if the limits change.
