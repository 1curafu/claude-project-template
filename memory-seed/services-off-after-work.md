---
name: services-off-after-work
description: "When work is finished, stop local CI runners, containers/databases, dev servers and simulators that Claude started"
metadata:
  type: feedback
---

**How to apply:** first check no CI run is queued or running and nothing still needs the service; stop by process id or
port, never `pkill` by name on a machine that also runs CI; keep data volumes. Restore any test toggles (flags, seeded data).
