---
name: verify-research-results
description: Turn a research project's raw experiment outputs into one verified, citable set of numbers and keep the paper consistent with it. Use when experiments finish, when a paper's numbers are finalized, when reruns or extra seeds arrive, when a results table or figure must be rebuilt, when prose has to be revised after numbers change, or when a cleaned public copy of the data or code must be shown not to change any result.
---

# Verify Research Results

Every number the project publishes passes through this skill. Raw experiment outputs come in; one
frozen snapshot, a paper consistent with it, and a handoff package go out.

Scope: this skill decides which run counts and whether a number is correct. It does not run
experiments, build release artifacts, or write announcements.

Some practices belong to one kind of work. `references/types/<kind>.md` holds them (currently
`types/benchmark.md` for benchmarks that evaluate many systems); read it when the project
matches, and keep one-off practices there rather than in the general rules.

```text
1 Ingest and prune → 2 Settle the rules → 3 Freeze the snapshot
                   → 4 Check the paper, rewrite when numbers move → 5 Hand off
```

## Rules

- Everything passes through. Every experiment batch enters here: main runs, ablation runs, extra
  seeds, reruns, auxiliary measurements, and anything a figure reads. No number is reported
  anywhere without a row in the snapshot.
- One authoritative file per table. Two files describing the same numbers is a defect, not a
  convenience; resolve it on ingest, not later.
- Rules before results. Write the aggregation and selection rule once, apply it to old and new
  data alike, and only change it as a deliberate, recorded decision.
- Ask why a run is excluded, never whether a number is nice. Reruns are for failed runs.
- Verify independently. Whoever edits a number is not the only one who checks it. Recompute from
  per-item data with exact arithmetic and compare cell by cell, including bold and underline.
- Report gaps as they are. A bad outcome of the evaluated method is a result; something lost on the
  measurement side (a crashed job, a missing log, a timeout in the evaluator) is a gap. Keep "complete", "checked", and "approved" apart, and never call a table finished
  while a known gap is open.
- Prose follows numbers. A number change is not done until every sentence that depends on it has
  been rewritten, shown to the author, and approved.

## Stage 1 and 2 — Ingest, prune, settle rules

Read `references/ingest-and-freeze.md`. Gate: every batch is recorded and converted, exactly one
live file holds each table, superseded and intermediate products are archived or deleted, and the
rules are written before they are applied to anything new.

## Stage 3 — Freeze the snapshot

Read `references/ingest-and-freeze.md` (freezing and migration). Gate: every cell in every table
and figure traces to a row, summaries recompute exactly, the gap ledger is current, and the author
has ruled on each open gap.

## Stage 4 — Check the paper, rewrite when numbers move

Read `references/paper-check.md`. Gate: zero mismatches between tables, figures, and prose;
headline claims re-validated; every rewrite shown to the author as original → new → reason; the
paper compiles cleanly.

## Stage 5 — Hand off

Read `references/release-checks.md`. Gate: the package is complete and the standards the release
side must meet are agreed.

## Handoff package

- The frozen snapshot, with a manifest that maps each file to the table or figure it feeds.
- The rule statement (aggregation, selection, missing values) and the gap ledger with the
  author's decision on every row.
- The scripts and inputs needed to recompute the summary from per-item data.
- The paper at the commit whose numbers match the snapshot.
- A statement of what was checked and how, and what was not checked.

## Delegating

- A data owner converts batches and migrates tables; a verifier recomputes independently; a writer
  revises prose. Keep one person responsible for the final merge.
- Give each a brief with the pinned snapshot, the rules, the scope, what not to touch, and what to
  report.
- Shared worktrees: check the staging area before committing and commit your own files by path.
- Handoff: on "stop, someone else takes over", stop all writes and commits at once and report only
  the last commit and `git status`.
