---
name: quiet-progress-updates
description: "Short progress lines: one when a long step starts or the plan changes, no per-command narration, full summary at the end"
metadata:
  type: feedback
---

**Why:** "work silently, one summary at the end" left the owner without news for long stretches; narrating every command is noise.

**How to apply:** one plain line when a long step starts (a build, e2e, a review) or something changes the plan. At the end one
summary: results, what was NOT done, what needs the owner. Stop and ask only for a decision that is theirs.
