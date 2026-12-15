# Release runbook

1. `{{INTEGRATION_BRANCH}}` green and release-ready → `release/x.y.z` from it (version per `versioning.md`).
2. Release notes / store text; owner decides anything user-facing (e.g. whether a "what's new" sheet shows).
3. Full gates on the release branch; release-only fixes on `fix/*` branches into the release branch.
4. Migrations: snapshot/backup → dry run (lists exactly the release's migrations) → apply → verify. Owner runs production steps.
5. PR `release/x.y.z` → `{{MAIN_BRANCH}}`; owner merges after every check passes.
6. After it is live: tag `vx.y.z`; smoke check; day-one cost check (hosting, functions, third-party usage); merge back to `{{INTEGRATION_BRANCH}}`.
7. STATE + roadmap updated; tracker issues moved by the owner.
