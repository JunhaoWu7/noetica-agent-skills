# Check the paper, rewrite when numbers move

## Work on a branch, keep a change log

- Work on a separate branch or worktree; never push to the shared paper remote before verification
  and author approval.
- Keep the change log in the worktree root but untracked: file, location, old value, new value,
  source and formula, the list of narrative changes, and what was deliberately left unchanged. It
  is for the verifier, not for the paper's history.

## Update tables and figures

- Search the whole source for numbers (main text, abstract, introduction, conclusion, captions,
  supplements) and map each to its snapshot row before editing anything.
- Regenerate figures with scripts that read the snapshot directly. Keep recovered original scripts
  unchanged; place current versions beside the other generators and document which inputs they
  read.
- Do not trust derived summaries found in figure directories. Re-aggregate from per-item rows and
  assert that the item-weighted mean of the unrounded subset means equals the unrounded overall
  mean; old summaries may have skipped failed items instead of counting them as 0.
- Captions state the rule actually used (for example "an early checkpoint without a valid result
  counts as zero" means it enters the mean as 0 with a fixed denominator, not that it is dropped).
- Delete stale source files that still hold old numbers. Find them from the entry point: follow
  non-comment `\input`/`\include` recursively to get the reachable set, then search the
  comment-stripped text for each candidate's path, base name, and labels. Macros pass paths as
  arguments (title figures, logos), so do not search `\includegraphics` alone. Confirm the PDF is
  unchanged after deletion.
- Reproducibility: regenerate every figure and compare with the paper by extracted text and
  rendered pixels (`scripts/compare-pdf.sh`). Identical
  byte size proves nothing.
- Order rows by rank unless the grouping needs another order, and keep figure legends in the same
  order.
- Full official names with exact version strings everywhere. Shorten only where layout forces it,
  and say so to the author.

## Rewrite claims when numbers move

Find the paragraph's job before rewriting it.

- A lower-bound control (a stripped-down setup that shows the result comes from the method, not the
  scaffolding) stays a lower bound even if it now edges past the default. Say that performance does
  not collapse without the scaffolding, name the setup with the best total, and explain the
  trade-off by the configuration differences. Do not present the control as the better method.
- A mechanism paragraph keeps its topic sentence. Support it with a range over most cases plus the
  instructive exception; do not turn it into a list of every number.

## Verify independently

- Recompute every cell from per-item data, including bold (best) and underlined (second best)
  within each block.
- Check each column's stage before recomputing. A table can legitimately mix columns computed at
  different stages (for example original runs in one column, re-runs in another), as its caption
  says; applying one filter to the whole table breaks the reproduction of unchanged rows.
- Verify figures by reproducing old values for the entries whose data did not change first; this
  pins the definition. Then compare the new values.
- Check prose sentence by sentence. Common errors:
  - a value from the wrong table or column;
  - a range that does not cover every entry the sentence names;
  - a delta or spread rounded the wrong way;
  - a qualitative claim that no longer holds ("most systems peak on X", "the best setup is Y").
- Re-check the headline claims in the abstract, introduction, and conclusion, and say for each
  whether it still holds.

## Report to the author

- For each changed sentence give location, original, new, and reason. Show source snippets in
  plain code blocks.
- When the author reads the paper's language less fluently than their own, add a faithful
  translation of both versions; shifts in emphasis become visible that way.
- Apply only approved wording, then re-run the full check on the final commit.

## Gate checklist

- [ ] Zero mismatches between tables and recomputed values; marks correct.
- [ ] Figures regenerate exactly from the snapshot.
- [ ] Every number in prose traced; headline claims re-validated.
- [ ] Author approved every rewrite.
- [ ] Clean compile: no undefined references, no new overfull boxes, expected page count.

When judging warnings, compile from a fresh copy with no stale build directory and check the exit
status and page count before trusting "no warnings".
