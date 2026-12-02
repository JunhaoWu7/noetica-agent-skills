# Stage 2 — Make the paper consistent

## Division of work

- Data edits (tables and figure regeneration) and prose edits can be split, but one person must
  own the final merge. Work on a separate branch or worktree of the paper repository; never push
  to the shared paper remote until verification and author approval are done.
- Ask the editor for a change log: file, location, old value, new value, source and formula.
- Apply the author's style rules exactly to the scope they name. A rule such as "no parentheses"
  for prose does not extend to math, citations, or tables; when the scope is unclear, ask
  before editing.
- Use the full official model names everywhere (paper, page, README, data card, images), with the
  exact version string the provider uses. Shorten only where layout forces it and say so to the
  author.
- Order rows in result tables by rank unless the paper's grouping needs another order, and keep
  the same order in figures and legends.
- When results change late (reruns absorbed after a draft), update every table, figure, and
  sentence, and describe the procedure neutrally in the paper (for example "every run is checked
  and runs affected by provider-side failures are re-run under the identical configuration").
  Do not add defensive wording about individual runs.

## Update tables and figures from the snapshot

- Search the whole source for numbers (main text, abstract, introduction, conclusion, captions,
  supplementary material) and map each to its source before changing anything.
- Regenerate statistical figures with scripts that read the pinned snapshot directly. Keep
  recovered or archived original scripts unchanged; place the current versions beside the other
  generators and document which inputs they read.
- Reproducibility test: regenerate every figure and compare with the paper's PDFs by extracted
  text and rendered pixels (`scripts/compare-pdf.sh`). Identical byte size does not prove the data
  changed; compare plotted values.
- Captions must state the rule actually used (for example, "early checkpoints without a valid scene
  count as zero" must mean those points enter the mean as 0 with a fixed denominator, not that
  they are dropped).
- Delete source files that are no longer referenced but still contain old numbers (stale tables,
  replaced figures); grep for references before deleting and confirm the PDF does not change.

## Verify independently

- Recompute every table cell from per-task data and compare, including which entries are bold
  (best) or underlined (second best) within each block.
- Verify figures by reproducing old values for models whose data did not change first; this pins
  the definition. Then compare the new values.
- Check prose numerically, sentence by sentence. Common writer errors:
  - a value copied from the wrong table or column (a main-table score placed in an ablation
    sentence);
  - ranges that do not cover all the models the sentence names ("five models drop 5.5 to 7.3"
    when two of them drop 2.2 and 2.7);
  - spreads or deltas rounded the wrong way (4.20 described as "within 4");
  - qualitative claims that no longer hold after updates ("most models peak on X", "the best
    harness is Y", "performance drops at the default effort").
- Re-check the headline claims in the abstract, introduction, and conclusion against the new
  numbers and say explicitly whether each still holds.

## Report narrative changes to the author

For each changed sentence give location, original, new, and reason. Apply only approved wording.
After the author approves, run the full verification again on the final commit, compile, merge
into the paper remote by fast-forward or merge (fetch web edits first; never force-push), and push
the figure scripts to the code repository.

## Gate checklist

- [ ] Zero mismatches between tables and recomputed values; marks correct.
- [ ] Figures regenerate exactly from the snapshot.
- [ ] Every number in prose traced and correct; headline claims re-validated.
- [ ] Author approved every narrative change.
- [ ] Clean compile: no undefined references, no new overfull boxes, page count as expected.

When judging warnings, compile from a fresh copy of the source (no stale build directory) and check
the compiler's exit status and the produced page count before trusting "no warnings"; a failed
compile or a cached build can hide or invent overfull boxes. Overfull boxes that do not show in the
rendered page can be left as they are if the author accepts the look.
