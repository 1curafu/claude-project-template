# {{Worker}} task: {{tracker ID}} fixes (branch `{{branch}}`)

Same branch, same rules as `docs/agents/{{task file}}`. Owner approved these fixes on {{date}}.
Test-first: each new test FAILS on the current tip `{{sha}}` and PASSES after the fix; for a regression, also show it
PASSES on `origin/{{INTEGRATION_BRANCH}}` (detached run), then switch back and rebuild before the gates.

## F1 ({{Critical/Important/Minor}}): {{title}}
**Found by:** {{who, where, device}} · **Cause:** {{file:line, why}} · **Fix:** {{pattern}} · **Tests:** {{RED test}}.

## Checks and hand-off
As in the task file; append a "Fixes" section to the hand-off. Do not push. First reply = plan.
