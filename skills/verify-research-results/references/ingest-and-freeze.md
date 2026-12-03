# Ingest, prune, and freeze

## Intake

- Take raw outputs exactly as the experiment side delivers them, and never edit them. Keep them in
  one `raw/` location, one directory per batch, named by date and setting.
- For every batch, write a short record: what ran (systems, settings, seeds), when, with which
  code commit and config, how many items, and who delivered it. A batch without a record cannot
  be used.
- Convert a batch into per-item tables once, into `snapshot/`. Delete scratch conversions and
  intermediate merges afterwards; they are not evidence and they drift.
- Accept late or partial deliveries the same way: they create a new record and new rows, not a
  second copy of an existing table.

## Prune

Intermediate products accumulate into contradictory numbers if nobody owns them.

- Keep exactly one live file per table, in `snapshot/`. When a table is rebuilt, replace the file
  in place.
- Move superseded versions, provisional exports, and abandoned attempts to `archive/<date>-<reason>/`
  or delete them. Never leave them beside live files, and never name anything `final_v2`.
- Ban hand-edited summary sheets and numbers copied by hand into documents; every summary is
  generated from per-item rows by a script kept with the snapshot.
- Keep a manifest: one line per live file saying what it holds and which paper table or figure it
  feeds. A file that feeds nothing is either needed by a figure or should go.
- At each ingest, list what is now archived or deleted, and confirm the summaries still recompute
  from the live files alone.

## Rules

Write the rule once, before applying it to new data:

- what counts as one result per item per setting;
- what a failed or invalid item contributes (usually 0, over the full item set);
- how subsets and settings are aggregated, and which means are reported separately;
- how missing components are treated (0 or skipped), applied consistently;
- rounding: exact arithmetic, round half up only at the last step; multi-setting means from
  unrounded per-setting means.

State the rule in the snapshot README. Keep a configuration-differences note for any unavoidable
deviation (different host, rebuilt image, different library version).

## Which run counts

- Two kinds of bad run. A run that failed for reasons outside the experiment (crashed process,
  lost job, preempted node, dead service, exceeded quota) may be repeated; the repeat is used
  whatever it shows. A run that produced a bad outcome is data: it stays, counted under the rule.
- Declare the policy for repeats before results arrive, and apply it equally to every system and
  setting: average over N repeats with a fixed spread, one fixed checkpoint, best on validation,
  first valid run, and so on. Changing the policy after seeing results is a decision to record, not
  a rerun.
- Repeats are comparable only if the environment matches: code commit, config, versions, hardware
  class, limits. Record unavoidable differences, and never blend an old and a new run in a way the
  reader cannot see.
- Keep every run, including the ones not used, and record which were used and why. Someone reading
  the snapshot later must be able to reconstruct the choice.
- Practices that belong to one kind of work (for example how to spot a degraded external service)
  go in `types/<kind>.md`, not here.

## Freeze

- Keep a gap ledger (item, setting, run, status, source, note) listing every cell that is
  missing, unscored, provisional, or filled by an exception. Remove rows when fixed; flip stale
  flags at the source when the author finalizes a cell.
- Match ledger rows by the full identity key (setting, run, seed or round, item id), not by
  directory or manifest names. Where names differ, keep an explicit mapping. "Fixed upstream"
  counts only when you can point to the row, the field source, and the commit.
- Compute every summary from per-item rows with a script; store the script next to the snapshot.

## Migrate

- Before replacing rows, recompute the current published summaries and assert they reproduce
  exactly; then apply the change and recompute.
- Replace rows in place across all coupled tables so every table refers to the same run.
- After an incremental replacement, assert each auxiliary table has exactly `items × records per
  item` rows and that every item's run id matches the main table. Partial migrations surface only
  when a script asserts full row counts.
- Use the original tools for auxiliary tables; if formatting differs from earlier recovered rows,
  verify the values are equal before replacing.
- Separate evaluation failures, rejections by a validity check, complete scores, and exporter
  crashes. When the table contract allows empty components, keep the total, status, and reason and
  leave the components missing instead of writing 0. If a valid score exists, fix the exporter
  rather than re-evaluating.
- Collaborators push to the same branch: fetch first, rebase on their latest, never delete rows
  you did not create.

## Gate checklist

- [ ] Every batch has a record; every batch is converted once into per-item rows.
- [ ] One live file per table; the manifest maps each file to what uses it.
- [ ] Nothing superseded or intermediate is left beside live files.
- [ ] Summaries recompute exactly from live files alone.
- [ ] Every cell traces to a row; gap ledger current; author has ruled on each open gap.
