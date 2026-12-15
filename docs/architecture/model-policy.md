# Model and effort policy

Select the **least expensive model and lowest effort that completes the task reliably**, keeping quality and safety primary.
Do not pick the strongest model by reflex, and do not raise effort merely because a task is large.

| Role | Claude Code | Use it for |
|---|---|---|
| Mechanical | Sonnet, effort Low | Text, renames, formatting, localized styling, tiny fixes, simple tests, docs/STATE/roadmap, mutation runs. |
| Implementation (default) | Sonnet, effort High | Normal and complex implementation in known seams; split big work into reviewed phases instead of changing model. |
| Deep reasoning | Opus, effort High (set explicitly) | Specs, plans, architecture, root-cause debugging, races, cache/state sync, security, money/auth correctness, pre-PR review. |

```text
Mechanical/localized                        → Sonnet Low
Normal work in established seams            → Sonnet High
Complex implementation, architecture known  → Sonnet High in reviewed phases
Hard why/how, architecture, debugging       → Opus High
```

- Model and effort are separate dials: lower effort first, switch model second.
- Fast mode is not a saving. Extra/Max effort and any model above Opus only with the owner's yes for a named task.
- If a plan is loose, fix the plan, do not raise the model. Do not repeat a failed speculative attempt: decide whether it
  needs smaller phases (Sonnet) or an unresolved root cause (Opus).
- Workers rank (owner's experience, update it): {{e.g. Opus > Sonnet > other agents; the weakest worker gets only simple PRs}}.
