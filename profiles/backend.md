# Profile: backend / API service (Node, Python, Go, …)

## Gates
- Unit + integration tests against a local database/container; type check (tsc / mypy / go vet); lint (0 errors); build/image.
- Contract tests for the public API (OpenAPI/schema snapshot); migration up/down on a scratch database; database policy tests.

## Verification pass
Run the service locally, hit the changed endpoints with real requests, read the logs. Load/latency check when a hot path changes.

## Mutation
StrykerJS / mutmut (Python) / go-mutesting on changed modules; full tier for auth, money, deletion, data writes.

## Caution areas
Auth and tenancy, rate limits, idempotency of webhooks and retries, migrations and locks, secrets, PII in logs and
telemetry, background jobs, timeouts and cost of long-running functions, backups and restore.

## Release
Backward-compatible first (expand → migrate → contract); migrations with the release; dashboards and alerts checked after deploy.
