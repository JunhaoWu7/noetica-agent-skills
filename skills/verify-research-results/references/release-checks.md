# Hand off, and the standards the release side must meet

## What you hand over

- The frozen snapshot with its manifest, the rule statement, the gap ledger with the author's
  decision on every row, and the recomputation scripts.
- The paper at the commit whose numbers match the snapshot.
- One line of what was checked, how, and what was not checked.

## Standards the release side must meet

These are the criteria. The release side runs the checks on the artifacts it builds; this skill
defines what counts as "unchanged".

**Cleanup changed nothing.** Whenever a public copy differs from the internal one (renamed
versions, removed fields, trimmed code, rewritten data text):

- Run a representative set of inputs through the original and the public pipeline; final values
  and every component must match per item. Cover every setting, every access tier, and edge cases
  (failures, invalid inputs, optional components present and absent).
- Compare auxiliary tools' outputs line by line. Where a setting has no local inputs, compare the
  values its loaders read.
- Use the artifacts users will get: install the candidate data or model with the public command
  into an empty directory and point the run there. Confirm every input resolves into the fresh
  install, and include at least one item that takes a special code path; the ordinary path alone
  can match while the special one is broken.
- Record which inputs, which data, and which special paths were used, so the check is repeatable.

**A fresh environment reproduces the paper.** Create an environment exactly as the docs describe,
install from the public source, and run the quick start and one headline result. A development
environment that already has everything proves nothing.

**Every public surface agrees.** The page, README, and any dataset or model card carry the same
numbers as the paper, to the same precision, with the same names and settings; so does any image
that shows results.

**Differences are measured, not assumed.** Where results can vary with hardware or environment
(for example rendering backends, GPU nondeterminism), measure three things separately:
repeatability in one environment, output differences across environments, and differences in final
numbers. Save the outputs before changing any tolerance, quantify the difference, and recompute
from the saved files.

## What to do with a surprise

If a check on the public side disagrees, the number does not get patched there: the finding comes
back here, the snapshot or the rule is examined, and the paper is corrected if needed. The release
side may re-run a check to confirm, never to adjust a value.

## Gate checklist

- [ ] Package complete: snapshot, manifest, rules, ledger, scripts, paper commit.
- [ ] The author has the statement of what was checked and what was not.
- [ ] The standards above have been given to the release side in writing.
