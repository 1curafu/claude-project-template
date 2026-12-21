---
name: model-roster
description: "Which model or worker for what: the one table is in docs/architecture/model-policy.md; the owner's ranking outranks benchmarks"
metadata:
  type: feedback
---

The versions, the vendors and the owner's ranking are in the roster table of `docs/architecture/model-policy.md`, nowhere else.

**How to apply:** each plan proposes one worker with one reason, Sonnet at High unless something else fits better; the owner
picks. One worker per PR; the Opus review stays mandatory. When a new model comes out, change the table, date the line, and
test it on two merged PRs before moving a tier.
