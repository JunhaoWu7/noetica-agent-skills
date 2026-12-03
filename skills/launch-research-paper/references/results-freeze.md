# Stage 1 — Freeze results

## Build one results snapshot

- Keep raw outputs where they are; build a separate, clean results branch or directory that holds
  only per-item tables (per task, per seed, per example: scores, runs, diagnostics, auxiliary
  measurements) plus summaries and a README that states the rules. No agent conversations,
  internal host paths, credentials, or informal notes in it. Use neutral, consistent names for
  runs before migrating.
- Write the aggregation rule once and apply it everywhere, for example: each item contributes
  exactly one result per setting; failed items count 0; means are over the full item set (and
  over each named subset); report each scoring basis separately.
- Compute with exact arithmetic (fractions/decimals) and round half up only at the last step.
  Multi-setting means use the unrounded per-setting means. State the convention for missing
  component values (count as 0 or skip) and apply it consistently.
- Keep a gap ledger (item, setting, run, status, source, note) that lists every cell that is
  missing, unscored, provisional, or filled by an exception. Keep it current; remove rows when
  fixed; flip stale "provisional" flags at the source when the author finalizes a cell.
- Match ledger rows by the full identity key (setting, run, seed or round, item id), not by
  directory or manifest names; where names differ, keep an explicit mapping. "Fixed upstream"
  counts only once you can point to the row, the field source, and the commit.

## Decide reruns by cause, not by result

- Infrastructure failures (crashes, lost jobs, preempted nodes that did not resume, service
  outages) are rerun or resumed, and the new result is used whatever it is.
- Outcomes of the evaluated system (wrong answers, divergence, invalid outputs) are results.
  Count them under the rule.
- When multiple clean reruns exist for one item, prefer the predeclared rule (first clean run, or
  the run whose environment matches the original). If the author chooses otherwise, record the
  choice and the unused runs in the README.
- Before rerunning, confirm the environment matches the original: code commit, config, versions,
  hardware class, time and compute limits. Record any unavoidable difference in a
  configuration-differences note.

## Run reruns safely

- Size concurrency from CPU, memory, disk, and GPU together, including peaks from checkpoint
  copies, exports, and later evaluation. Leave headroom and spread work evenly over devices; the
  number of GPUs is not a safe concurrency on its own.
- When the author replaces a credential mid-run, check what running controllers and derived
  configs have cached. Stop the old batch, keep its records, and start a new, separately named
  batch that reads the new credential; never merge the two into one run.

## Migrate carefully

- Before replacing rows, recompute the current published summaries from the branch and assert they
  reproduce exactly; then apply the change and recompute.
- Replace rows in place for all coupled tables (scores, runs, diagnostics, auxiliary
  measurements, checkpoints) so every table refers to the same run.
- After an incremental replacement, assert that every auxiliary table has exactly
  `items × records per item` rows and that each item's run id matches the main table. Partial
  migrations (only the replaced items written) surface only when a figure script asserts full
  row counts.
- Use the original tools to compute auxiliary tables; if formatting differs from earlier recovered
  rows, verify values are equal before replacing them with the canonical output.
- Separate evaluation failures, rejections by a validity check, complete scores, and exporter
  crashes. When the table contract allows empty components, keep the total, status, and reason
  and leave the components missing rather than writing 0. If a valid score already exists, fix
  the exporter instead of re-evaluating.
- Collaborators may push to the same branch: fetch first, rebase your change on their latest,
  and never delete rows you did not create.
- Scan every commit for internal paths, hostnames, tokens, and hidden-truth files before pushing.

## Gate checklist

- [ ] Every table and figure value has exactly one result per item under the written rule.
- [ ] Summaries recompute exactly from per-item tables.
- [ ] Gap ledger reviewed with the author; each gap fixed, accepted, or ruled out.
- [ ] Auxiliary data needed by figures exists in the snapshot for the selected runs with full row
      counts, so figures reproduce from the snapshot alone.
