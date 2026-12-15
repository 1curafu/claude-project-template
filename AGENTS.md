# AGENTS.md

The working architecture guide for {{PROJECT_NAME}}. It records how the repository currently works, not a generic
template. Before changing code, verify the relevant pattern in the implementation; when this file and the code disagree,
the code wins: correct this file for rules and conventions, and the matching `docs/architecture/` file for how an area works,
in the same change.

> **{{PROJECT_NAME}}** — {{TWO_LINE_PRODUCT_SUMMARY: who it is for, the core loop}}

## Where the detail lives

This file is the core: rules, workflow, conventions, commands. The detailed reference lives in `docs/architecture/`
(index: `docs/architecture/architecture.md`). **Before changing, debugging, reviewing or specifying an area, read its file**,
and update that file when the code changes.

- `docs/architecture/model-policy.md`: choosing a model and effort for a task, or writing a spec or plan.
- `docs/architecture/areas-requiring-caution.md`: anything listed there (security seams, data deletion, money, releases, backups).
- `docs/architecture/<area>.md`: one file per area ({{AREA_LIST}}).

## Invariants (always)

Rules that cut across areas; the file named at the end of each line has the reasons.
- {{e.g. Secrets: server-side only; never in client code, logs, tests or docs.}}
- {{e.g. Tenant boundary: every table has row-level security; policies flat, no recursion (database.md).}}
- {{e.g. Old clients keep working: ship the server first, new fields optional, removals a release later (api.md).}}
- {{e.g. Production: read-only access for agents; the owner runs production writes (areas-requiring-caution.md).}}

## Project overview

- {{Stack: language, framework, runtime, data store, external services.}}
- {{Where business logic lives, where UI lives, what the mutation boundary is.}}

## Architecture

```text
{{entry point → request/session → domain modules → persistence / external APIs}}
```

Responsibilities per top-level folder: {{…}}. Domain logic lives in pure, tested modules; do not invent a broad
service/repository layer without repeated evidence.

## Specification to implementation workflow

For every substantial, multi-step, architectural, security-sensitive, data-integrity-sensitive or cross-system change:

```text
repository investigation → specification → owner approval → implementation plan → scoped branch → code
```

- Investigation includes the matching `docs/architecture/` file for every area the spec touches.
- An approved spec is not permission to skip planning: write an executable plan under `docs/superpowers/plans/`
  (`PLAN-TEMPLATE.md`) before changing application code. The plan maps exact files and interfaces, orders tasks by
  dependency, uses TDD steps, and includes verification, doc/roadmap updates, the whole-branch review and the mutation tier.
- Tiny localized fixes, copy changes and mechanical renames need no artificial spec or plan.
- If implementation shows the approved design is wrong or incomplete, stop and amend/re-approve the spec and plan.

## Quality gates

The commands, device pass, mutation tool and caution areas for this project type are under **Profile gates** at the end
of this file (added by `tools/new-project.sh` from `profiles/`). Fill in the exact commands once they exist.

- **Run the gates once on the final code;** repeat when code changes, a check fails, or a concern is unresolved.
- **Report failures; never weaken tests, typing, lint, security or privacy checks** to get green output.
- **Mutation testing, tiered by risk:** none for docs, translations, design-only, scripts and contract-only PRs; **light**
  by default (mutate the changed files, check module-level constants by hand); **full** for billing, deletion, auth and
  security, database and user-data writes. Say the tier in the PR text and report survivors; an equivalent survivor is named.

## Branch and release workflow

`{{MAIN_BRANCH}}` is production. Never develop directly on `{{MAIN_BRANCH}}`, `{{INTEGRATION_BRANCH}}` or a release branch.

```text
feat|fix|test|chore/* from fresh origin/{{INTEGRATION_BRANCH}} → PR to {{INTEGRATION_BRANCH}}
{{INTEGRATION_BRANCH}} → release/x.y.z → PR to {{MAIN_BRANCH}}
```

- Fetch first, branch from current `origin/{{INTEGRATION_BRANCH}}`, in this folder.
- Finish implementation and verification on the branch, update docs, STATE and roadmap, then open the PR.
- Before opening any PR, review the complete branch diff including the unchanged producers/consumers at its boundaries
  (fresh-context reviewer, CLAUDE.md "Pre-PR review").
- Push once per PR when CI minutes or local runners are limited: all local gates first.
- Version numbers: `docs/runbooks/versioning.md`. Releases: `docs/runbooks/release.md`.
- A release that carries a migration applies it to production as part of the release (snapshot, dry run, apply).
- After a release, check what it costs to run (hosting/functions/usage) on day one.
- Release-only fixes go back into `{{INTEGRATION_BRANCH}}` before dependent work starts.

## PR descriptions

100–200 words for a normal PR: a short summary, changed behaviour grouped by function, compact validation results, the
mutation tier, risks only when relevant. Do not repeat the diff, plan, commit history or test logs; link local-only files
honestly. Keep material behaviour, security/data risks, migrations and rollout steps even if more words are needed.

## Comments and token efficiency

- Code comments usually 1–2 lines: a non-obvious reason, invariant or edge case. Keep security and data-integrity warnings.
- Concise updates; link artifacts instead of repeating them. Focused searches and file ranges; batch independent checks.
- Save long logs to files and show summaries or failures.
- Keep edits scoped; no speculative abstractions, redundant tests or unnecessary docs. Readability beats code golf.

## Sources of truth

- How each area works: `docs/architecture/*.md` (may lag the code, which always wins).
- Runtime behaviour: code, migrations, config.
- Branch/commit/merge state: git, never prose.
- Rejected approaches, superseded plans, loose ends, owner decisions: `docs/STATE.md` (newest first) and the roadmap.

## Commands

```bash
{{install, dev/run, test, single test, type check, lint, build, e2e, mutation, release helpers}}
```

## Implementation checklist

Before: read STATE top + roadmap, verify branch facts with git; read the relevant code, tests, consumers and the area's
architecture file; search for an existing helper, schema, component or flow; identify source of truth, trust boundary,
invalidation and expected failures.

While: keep scope tight; validate untrusted input at the boundary; extend existing seams; add tests that fail when the
behaviour is removed; update every reader/writer of a persisted field together.

After: review the diff and consumers; run focused tests, then the full gates; update this file, the architecture file,
STATE and the roadmap where their content changed.
