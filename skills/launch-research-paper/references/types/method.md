# Method or model

A method paper contributes a new method, architecture, or trained model and compares it with
baselines.

## Stages and artifacts

All five stages apply. Release: training and inference code (code repository), trained weights
with a model card (model repository, one per released model), configs and scripts that
reproduce the main tables, and optionally a hosted demo. Data only if the paper created it (then
also read `dataset.md`).

## Freezing results

- Fix the seed set, checkpoint-selection rule (last, best on validation), and number of runs
  before looking at test results. Report mean and spread over seeds the same way in every table.
- Baselines: record for each one whether its number is reproduced by you or copied from its
  paper, with the source, and use the same data split and metric implementation for all.
- Keep per-run, per-seed, per-dataset results in the snapshot, not only the aggregated table.

## Release

- Weights: use a safe format (`safetensors`), state the license (which may be constrained by the
  base model's or training data's license), and pin the code commit the weights belong to.
- Model card: intended use, training data, evaluation results copied from the paper, known
  limitations, and the citation.
- Give one command per main table that downloads the weights and reproduces the numbers, and
  state the hardware and expected run time. Test it from a fresh environment
  (`release-verification.md`).
- Strip internal checkpoints, optimizer states, and experiment-tracker links from what you
  publish unless the author wants them.
- A hosted demo (for example a Hugging Face Space) has a resource and cost limit; decide who pays
  and what happens when it is overloaded before announcing it.

## Project page and announcement

- Lead with a visual comparison against the strongest baseline on the same input.
- Compare with baselines only with the paper's numbers and settings; credit their authors.
