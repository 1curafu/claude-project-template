---
name: owner-go-before-push
description: "Push only after the owner's explicit go; merges, production steps and tracker Done/In Review are the owner's"
metadata:
  type: feedback
---

**How to apply:** after gates + mutation + review fixes, report and ask "push?". Claude moves the tracker issue to In
Progress only. Merge only after every check passes, and only if the owner asks. List all PR checks before any merge.
