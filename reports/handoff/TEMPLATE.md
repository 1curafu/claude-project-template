# Hand-off: `{{branch}}`

- **Tip:** `{{sha}}` (not pushed) · **Base:** `origin/{{INTEGRATION_BRANCH}}` `{{sha}}`
- **Commits:** {{sha — message}} …

## What was built
{{per task, one line each}}

## Evidence
- RED → GREEN: {{test, failing output on old tip, passing on new}}
- Gates: unit {{n files}}, types, lint {{0 errors}}, build, e2e {{passed/failed/skipped}}
- Mutation ({{tier}}): {{killed/total}}, survivors: {{list, equivalent or not}}
- Device/visual: {{device → SAME/DIFFERS per component, shot paths}}; NOT CHECKED: {{list}}

## Restored
{{flags, seeded data, servers, simulators}}

## Open questions / risks
{{…}}
