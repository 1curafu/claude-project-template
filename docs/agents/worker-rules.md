# Worker rules

A worker (another agent, or a separate Sonnet chat) runs a whole branch from Claude's task file. Claude checks the plan,
verifies the result itself and runs the Opus review. Every task file links this file in section 0.

## The worker does
1. Reads the task file, answers with a short plan, edits nothing until "go".
2. Creates its branch: `git fetch origin {{INTEGRATION_BRANCH}}`, `git switch -c <type>/<name> origin/{{INTEGRATION_BRANCH}}`.
3. Builds test-first (RED shown, then GREEN), one commit per task with the message the task file gives.
4. Runs the gates and the heavy checks itself (unit, types, lint, build, e2e, device shots) through `{{WRAPPER_SCRIPT}}`.
   Visual checks run on the real device viewports the profile lists; a size skipped is reported NOT CHECKED, never SAME.
5. Restores every test toggle it flipped (flags, seeded data, servers, simulators) and says so.
6. Writes the hand-off in `reports/handoff/<branch>.md`, reports, stops.
7. Fixes review findings from the `*-fixes.md` file Claude writes, test-first, each new test failing on the old tip.

## The worker may write
{{folders}}. Not: {{auth, billing, deletion, migrations, secrets, CI config, release scripts}}.

## Never
- Read `.env*` or private assets. Push, merge, rebase, reset, delete a branch, `--force`, install dependencies, kill processes by name.
- Production, paid API calls, anything outside its folders.
- Review its own code (the review is always another model). Work while another agent edits the folder.
