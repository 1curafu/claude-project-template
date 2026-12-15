# Areas requiring caution

Each entry: what it is, why it is dangerous, the incident that taught us, the guard (test/check), who may change it.

- **Secrets and environment.** Never read or print values; agents get env only through a wrapper script.
- **Production data.** Read-only access for agents; the owner runs production writes, migrations and backfills.
- **Deletion and money.** Fixed order, fail closed, full mutation tier, Opus review always.
- **Releases.** Migrations ship with their release; check running costs on day one.
- {{project-specific}}
