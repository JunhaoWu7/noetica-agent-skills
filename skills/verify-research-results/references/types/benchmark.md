# Benchmark

Practices specific to verifying a benchmark that evaluates many systems, mostly through hosted
APIs. General rules stay in `ingest-and-freeze.md`; these add to them.

## One result per item

- Each item contributes exactly one answer per evaluated system and setting. An invalid or failed
  submission counts 0, over the full item set, and each scoring basis is reported separately.
- Multi-setting means come from unrounded per-setting means; report subsets separately only if the
  paper does.

## Degraded external services

When a system is reached through a provider API, a window of poor service corrupts results without
failing outright.

- Detect it by behaviour, never by score: unusually short outputs, unusually short wall time, few
  tool calls, concentrated in a time window shared across items.
- Quarantine the whole window and repeat everything that started inside it, not only the items that
  scored low.
- Before repeating, confirm the harness version and config hash, the model id the API returned,
  the effort level, the time limit, resources, and the image.

## Choosing among clean repeats

- Apply the predeclared rule: the first clean run, or the run whose environment matches the original
  experiment. A score-based choice is not allowed.
- Record which run was used, which were not, and why, in the snapshot README. When the author
  overrides the rule, record that as their decision.

## Auxiliary measurements

- Figures often read more than the score table: checkpoints over time, sub-task breakdowns, token
  counts, a physical test of the reconstructed artifact. These come from the same run that provided
  the chosen answer, so migrating an answer means migrating all of them.
- After an incremental replacement, assert every auxiliary table has `items × records per item`
  rows; a partial migration shows up only when a script checks row counts.
