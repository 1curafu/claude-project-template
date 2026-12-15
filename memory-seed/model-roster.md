---
name: model-roster
description: "Which model for what: Opus 5.5 brain/review, Sonnet 5.5 build, Neon main worker + extra reviewer, Astra 6.3 Opus-level, Sol 6.2 junior"
metadata:
  type: feedback
---

Owner's ranking (2026-12-15), it outranks benchmarks: Opus 5.5 High = specs, plans, hard debugging, every pre-PR review;
Sonnet 5.5 High = default build (or a separate Sonnet worker chat); Gemini 4 Neon (Antigravity CLI) = main worker + extra
reviewer (high routine, xhigh risky); Codex Astra 6.3 = Opus 5.5 level or higher, for hard builds/second opinions (watch
limits and price); Codex Sol 6.2 = junior, simplest PRs only; Haiku 5.5 = in-product calls; Fable 5.2 = owner's yes only.

**How to apply:** offer the executor choice per plan, recommended first; one worker per PR; the Opus review stays
mandatory. Full table: `docs/architecture/model-policy.md`.
