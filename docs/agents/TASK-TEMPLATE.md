# {{Worker}} task: {{tracker ID}} {{title}} (branch `{{type}}/{{name}}`)

## 0. Read first
`docs/agents/worker-rules.md`, `AGENTS.md`, `CLAUDE.md`, the plan `docs/superpowers/plans/{{plan}}.md`, the spec, and
`docs/architecture/{{area}}.md`. First reply = your plan; wait for "go".

## 1. Goal
{{observable outcome, in the owner's words where possible}}

## 2. Owner decisions (binding)
1. {{decision}} ({{date}})

## 3. Walls
- {{what must not change; flag-off behaviour; areas off-limits}}

## 4. Tasks (test-first, one commit each)
{{copied from the plan, with exact files, RED test, GREEN change, commit message}}

## 5. Checks before hand-off
{{gates list}}; device pass on {{devices}} with SAME/DIFFERS per component; mutation tier {{tier}} on {{files}};
restore every toggle; stop servers and simulators.

## 6. Hand-off
`reports/handoff/{{branch}}.md`: commits, RED/GREEN evidence, gate results, shot paths, NOT CHECKED list, open questions. Do not push.
