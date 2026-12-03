# Theory or analysis

A theory or analysis paper contributes proofs, analyses, or empirical studies, with little or no
software for others to run.

## Stages and artifacts

- Stage 1 applies only to the numbers the paper reports (simulations, empirical checks, survey or
  study statistics); freeze them as in `results-freeze.md`.
- Stages 2, 3, and 5 apply in full.
- Stage 4 is light: release the scripts that produce the paper's figures and numerical results,
  and a project page only if the author wants one.

## Making the paper consistent

- Check that every theorem, lemma, and assumption is referenced by the label it has in the final
  version, and that the appendix proves exactly the statements in the main text (same constants,
  same conditions).
- Keep notation consistent between main text and appendix; build a notation table if symbols are
  reused.
- Numbers from simulations follow the same tracing rules as experimental results.

## Release

- One script per figure or numerical table, with fixed seeds and the expected run time; test it
  from a fresh environment.

## Announcement

- State the result in one plain sentence (what is proven or found, under which assumptions)
  before any formula; add one figure that shows the intuition.
- Do not round a conditional result into an unconditional claim in short posts.
