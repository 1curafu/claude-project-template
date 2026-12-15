# Profile: data / ML / AI features

## Gates
- Unit tests for transforms; schema validation of inputs/outputs; notebook-free pipelines (scripts) in CI.
- **Evals** for anything model-driven: a fixed eval set, a scored baseline, and a pass bar agreed with the owner before
  changing prompts, models or features. Judge visual output by eye on contact sheets, not by tag text.

## Cost discipline
No paid model call without an estimate the owner approved; stub providers in tests and local runs (`{{STUB_FLAG}}=1`).
Structured outputs with a schema, never prompt-and-parse. Record cost per call in the architecture file.

## Caution areas
Data licences, PII in prompts, refusals and truncation handled as errors, eval leakage, silent model upgrades.

## Release
Model/prompt version recorded with each result; rollback path to the previous prompt/model.
