---
name: chat-length-rule
description: "New chat after a big PR, max 3 small PRs per chat, or ~150k GROWTH over the baseline; never trim quality steps"
metadata:
  type: feedback
---

A big PR (feature, migration, auth/billing/deletion, anything with the Opus review) = its own chat. Small PRs (fix, test,
script, doc): up to 3 per chat. Any chat: start a new one when growth passes ~150k tokens. Growth = context now minus the
baseline (context at the first reply). Measure with `python3 tools/chat-size.py`; say baseline / now / growth after the
start reading and at each PR boundary.

**Why:** every turn re-reads the whole chat; long chats cost most of the budget (measured: a 380-turn chat averaged 226k/turn).

**How to apply:** a big PR is FINISHED in one chat (the mark is for the next piece of work). Before a chat ends, write
STATE, the roadmap line and memory notes. Never cut mutations, review, device pass, gates or e2e to save tokens.
