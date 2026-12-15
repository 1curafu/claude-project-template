# {{Feature}} — implementation plan

- **Spec:** `docs/superpowers/specs/{{date}}-{{topic}}.md` (approved {{date}} by the owner)
- **Branch:** `{{feat|fix}}/{{name}}` from fresh `origin/{{INTEGRATION_BRANCH}}` · **Tracker:** {{ID}} · **Builder:** {{Claude / worker}}
- **Size:** {{big → own chat / small}} · **Mutation tier:** {{none / light / full}} because {{reason}}
- **Areas touched:** {{architecture files to read and update}}

## Goal and non-goals

- Goal: {{observable outcome}}.
- Not in this PR: {{…}} (named so the reviewer does not ask for it).

## Owner decisions this plan relies on

1. {{question}} → **{{answer}}** ({{date}}).

## Walls (must not change)

- {{e.g. old design unchanged to the pixel; generator untouched; no new reads when the flag is off}}.

## Tasks (dependency order, each test-first)

### Task 1 — {{name}}
- Files: `{{path}}` (new/changed), interface: `{{signature}}`.
- RED: {{the test that fails first, and why it fails today}}.
- GREEN: {{the smallest change}}.
- Verify: `{{focused command}}`.
- Commit: `{{type(scope): message}}`.

## Verification

- Gates: {{from AGENTS.md}}. Device/visual pass: {{devices}}, SAME/DIFFERS per component.
- Mutation: {{files, tier}}. Review: fresh Opus with diff, this plan, spec, AGENTS.md, CLAUDE.md, {{architecture files}}.
- Docs: architecture file(s), STATE, roadmap, memory note.

## Ledger

Dated lines while the work runs: findings, fixes, survivors. A finding that is not fixed becomes:

- Ruling ({{date}}, owner): {{what stays as it is and why}} — named in the PR body.
