# Benchmark

A benchmark paper contributes tasks, an evaluator, and results of many evaluated systems (models,
agents, or methods), usually with a leaderboard.

## Stages and artifacts

All five stages apply. Release: the runner and evaluator with checkers and adapters (code
repository), task inputs, annotations, and splits (dataset), runtime images for evaluated
systems, and a project page with a leaderboard. Usually not released: evaluated systems' raw
outputs, unless the author wants them.

## Freezing results

- Each task contributes exactly one answer per evaluated system and setting; invalid or failed
  submissions count 0; report each scoring basis separately.
- Treat as infrastructure failures, to be rerun: API stream disconnects, provider-side
  degradation, quota errors, crashes before the answer is sealed. Treat as results: the
  submission does not load, fails a validity gate, is wrong, or stops early.
- Detect provider degradation by behavior, not by score alone: unusually low output tokens, short
  wall time, few tool calls, and a time window shared across tasks. Quarantine the window and
  rerun everything that started inside it.
- Before rerunning, confirm harness version and config hash, the model id returned by the API,
  effort level, time limit, resources, and image.

## Evaluated-system configuration

- The public default for every evaluated system equals the paper's main setting (native harness,
  effort, context window, output limit). Write those defaults in code, and list every system in
  one configuration table, with no per-system paragraphs in the README or docs.
- Raw results can hold ablation runs with another harness next to the main runs, and internal
  checkpoints that must never be published. Name the run set and harness in every handoff and
  confirm with the author which set the leaderboard uses.

## Testing the release

Add to `release-verification.md`:

- Smoke matrix with a separate verdict per stage: artifacts fetchable; free framework checks;
  minimal API probe; a restricted real task; checkpoints; time-limit wrap-up; sealing; every
  scoring path. A checkpoint file existing does not mean it holds a valid submission, and a clean
  exit does not mean a scorable answer was produced.
- Make short-run budgets longer than the timed events you want to test (for example the default
  checkpoint interval), using the production parameters otherwise. Read the effective answer
  clock, pause compensation, non-default flags, and the sealed record.
- Run startup checks for each image serially before running them in parallel; startup locks can
  make parallel initialization fail. Keep lock contention, resource waits, and application errors
  as separate states.
- When a safety probe (for example one detecting private files inside the runtime) produces false
  positives, fix the rule with exact path segments or structured conditions, submit the
  counterexample, and rerun in every affected environment. Never bypass the probe.
- Accept each harness against a local mock model server, running the real launcher in the built
  image through one streamed conversation. Check the answer state directory (context window,
  compaction), the requests the mock server received (model id, output limit, effort, streaming),
  and whether the session ended cleanly; also check that native error events lead to the
  intended "discard and re-answer" or "resumable" branch.
- For rendered observations, measure repeat stability on one backend, image differences across
  backends, and score differences separately; save frames before changing tolerances.

## Leaderboard page

- One data file drives every view (interactive scene, charts, main table, model cards). Adding a
  system is "fill in the scores":
  - an entry is ranked only when all settings have scores;
  - incomplete entries are hidden or shown as a "Coming soon" row inside the ranking, not as a
    separate banner, and only while their runs are actually in progress; such rows are public
    promises;
  - multi-setting means come precomputed from unrounded per-setting means; if absent, the page
    averages rounded values and says the last digit may differ by 0.01;
  - layout adapts to the number of entries while keeping today's appearance unchanged.
- Test with two or three more entries than today by intercepting the data file in the browser
  and injecting fake scores; the file on disk stays untouched.
- Order tables by rank and use the full official system names with exact version strings.
