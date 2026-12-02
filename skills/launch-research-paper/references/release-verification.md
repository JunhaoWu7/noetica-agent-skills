# Testing the release

## Equivalence

- Score a representative set of existing submissions with the original evaluator and data and
  with the public ones; totals and every component must match for each task. Cover several
  models, every simulator or setting available, every access tier of the data, and edge cases
  (gate failures, invalid submissions, tasks with and without the optional components). Also
  compare auxiliary tools' outputs line by line. Where a setting has no local submissions,
  compare the values its loaders read.
- Score against the data users will get: install the candidate dataset with the public install
  command into an empty directory, reuse the existing answers, and write scores to a new
  directory. Confirm that every scorer input (annotations, depth, masks, shared files) resolves
  into the fresh install. Include at least one task that takes a special code path (a dedicated
  reference file, an exception rule); the ordinary path alone can match while the special one is
  broken.
- Record privately which answers, which data, and which special paths were used so the check can
  be repeated.
- Run long checks from a separate copy exported from one pinned commit, with output in another
  private directory. Collaborators keep pushing fixes; a shared checkout changes under a running
  test. Use file digests to prove the source did not change.

## Environments

- Know which component runs where: the answering runtime and the independent scoring environment
  usually have different dependencies. Classify a missing-dependency failure only after that.
- Verify the install docs from a fresh environment created exactly as documented, not from a
  development environment that already has everything. When the definition of the acceptance
  environment changes, keep old results and redo the affected checks.

## Smoke matrix

Split the release smoke test into stages with separate verdicts, and record pass, fail, or not
covered with evidence for each:

1. artifacts can be fetched (images, data, code);
2. free framework checks;
3. minimal API or interface probe;
4. a restricted real task;
5. checkpoints;
6. time-limit wrap-up;
7. sealing;
8. every scoring path.

- A checkpoint file existing does not mean it holds a valid submission, and a clean exit does not
  mean a scorable answer was produced. A run that exercised the machinery but submitted nothing
  verifies the machinery only; report the answer-scoring path as not covered.
- Make short-run budgets longer than the timed events you want to test (for example the default
  checkpoint interval), using the production parameters otherwise. Read the effective answer
  clock, pause compensation, non-default flags, and the sealed record, not just wall time or a
  trigger log line.
- Run startup checks for each image serially before running them in parallel. Startup locks can
  make parallel initialization fail even when the tasks themselves can run in parallel; keep lock
  contention, resource waits, and application errors as separate states.
- When a safety probe (for example one that detects private files inside the runtime) produces
  false positives, fix the rule with exact path segments or structured conditions instead of
  substring matches, submit the concrete counterexample, and rerun in every affected
  environment. Never bypass the probe to get a pass.

## Rendering and numeric backends

Repeat stability on one backend, image difference across backends, and score difference are three
separate measurements:

- Save both frames before changing any tolerance, and record the number and fraction of differing
  pixels, the maximum absolute channel difference, and the value scale; reload the images and
  recompute independently.
- Do not infer the difference of an unsaved earlier frame from a new rerun.
- Identical repeated renders on one backend can still differ in appearance scores from another
  backend; report score equivalence separately from functional success.
