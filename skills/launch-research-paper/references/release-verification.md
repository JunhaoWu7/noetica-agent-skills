# Testing the release

The goal is one claim: someone with only the public artifacts and docs can reproduce the paper's
results. Type files add specific tests (for example the smoke matrix in `types/benchmark.md`).

## Equivalence after cleanup

Whenever the public copy differs from the internal one (renamed versions, removed fields,
trimmed code, rewritten data text), prove that outputs did not change:

- Run a representative set of inputs through the original and the public pipeline; final values
  and every component must match per item. Cover every setting, every access tier of the data,
  and edge cases (failures, invalid inputs, optional components present and absent). Also
  compare auxiliary tools' outputs line by line. Where a setting has no local inputs, compare the
  values its loaders read.
- Use the data users will get: install the candidate data or model with the public install
  command into an empty directory and point the run there. Confirm that every input the pipeline
  reads (annotations, auxiliary files, shared resources) resolves into the fresh install. Include
  at least one item that takes a special code path; the ordinary path alone can match while the
  special one is broken.
- Record privately which inputs, which data, and which special paths were used so the check can
  be repeated.

## Run tests from a pinned copy

Run long checks from a separate copy exported from one pinned commit, with output in another
private directory. Collaborators keep pushing fixes; a shared checkout changes under a running
test. Use file digests to prove the source did not change.

## Environments

- Know which component runs where (for example a training or inference environment versus a
  separate evaluation environment); classify a missing-dependency failure only after that.
- Verify the install docs from a fresh environment created exactly as documented, not from a
  development environment that already has everything. When the definition of the acceptance
  environment changes, keep old results and redo the affected checks.
- Separate repeatability on one backend (hardware, library, renderer), output differences across
  backends, and differences in final numbers; they are three measurements. Save the raw outputs
  before changing any tolerance, quantify the difference, and recompute from the saved files.

## Report

For each check say passed, failed, or not covered, with the evidence. A run that exercised the
machinery but produced no valid output verifies the machinery only.

## Gate checklist

- [ ] Public pipeline reproduces the representative set exactly, including special paths.
- [ ] Install docs verified from a fresh environment.
- [ ] Type-specific tests from the type file done.
- [ ] Every check reported as passed, failed, or not covered.
