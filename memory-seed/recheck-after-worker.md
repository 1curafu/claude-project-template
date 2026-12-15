---
name: recheck-after-worker
description: "When a worker reports done, Claude re-runs every gate and reads the code itself; never trust the report alone"
metadata:
  type: feedback
---

**Why:** worker reports have missed regressions that only a re-run or a device pass caught.
**How to apply:** re-run unit/types/lint/build/e2e on the worker's tip, read the diff, look at the shots, do the device
pass, then the Opus review. Report the owner my own numbers, not the worker's.
