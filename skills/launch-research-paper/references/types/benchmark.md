# Benchmark

A benchmark paper contributes tasks, an evaluator, and results of many evaluated systems, usually
with a leaderboard. The numbers themselves are settled by the verification skill; this file covers
what the benchmark presents publicly.

## What it releases

- Code repository: runner, evaluator, checkers, adapters for the evaluated systems, analysis tools,
  and the docs.
- Dataset: task inputs, annotations, splits, and the dataset card, split by access level when
  licenses require it.
- Containers: runtime images for the evaluated systems, one variant per system or harness.
- Project page: overview, examples, and the leaderboard.

Usually not released: the evaluated systems' raw outputs, unless the author wants them.

## Evaluated-system configuration

- The public default for every system equals the paper's main setting (native harness, effort,
  context window, output limit), written in code.
- One configuration table lists every system, its harness and version, and the non-default values.
  No per-system paragraphs in the README or docs.
- Raw results can hold ablation runs with another harness next to the main runs. Name the run set
  and harness in every handoff, and confirm with the author which set the leaderboard shows.

## Leaderboard page

- One data file drives every view (interactive scene, charts, main table, cards). Adding a system
  is "fill in the scores": an entry is ranked only when every setting has scores; incomplete
  entries are hidden or shown as a "Coming soon" row inside the ranking, not as a separate banner,
  and only while the runs are actually in progress.
- Multi-setting means come precomputed from unrounded per-setting means; if absent, the page
  averages rounded values and says the last digit may differ by 0.01.
- Layout adapts to the number of entries while keeping today's appearance unchanged.
- Test with two or three more entries than today by intercepting the data file in the browser and
  injecting fake scores; the file on disk stays untouched.
- Order tables by rank; use full official names with exact version strings.

## Announcing

- Results added after the paper are attributed to the leaderboard.
- The evaluated systems' owners (model providers, harness maintainers, authors of compared
  methods) are the natural amplifiers: tag their official accounts and invite submissions.
