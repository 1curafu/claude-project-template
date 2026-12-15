# Profile: library / CLI / SDK

## Gates
- Unit tests on every supported runtime version (matrix); type check; lint; build/package; docs build.
- Public API report (api-extractor / snapshot of exports) — a change to it is reviewed as a contract change.
- CLI: golden-output tests for `--help` and main commands; exit codes.

## Verification pass
Install the packed artifact into a scratch project and run the README examples.

## Mutation
Light by default on changed modules; full for parsing, security or data-loss paths.

## Release
SemVer strictly by the public API; changelog entry per PR; pre-releases `-rc.n`; publish from CI with provenance.
