# Stage 1 — Freeze results

## Build one results snapshot

- Keep raw outputs where they are; build a separate, clean results branch or directory that holds
  only per-task tables (scores, runs, diagnostics, auxiliary tests) plus summaries and a README
  that states the rules. No agent conversations, internal host paths, credentials, or informal
  notes in it. Use neutral, consistent names for run roots and answers before migrating.
- Write the scoring rule once and apply it everywhere, for example: each task contributes exactly
  one answer per setting; invalid or failed submissions count 0; means are over the full task set
  (and over each named subset); report each scoring basis separately.
- Compute with exact arithmetic (fractions/decimals) and round half up only at the last step.
  Multi-setting means use the unrounded per-setting means. State the convention for missing
  component values (count as 0 or skip) and apply it consistently.
- Keep a gap ledger (task, setting, round, status, source, note) that lists every cell that is
  missing, unscored, provisional, or filled by an exception. Keep it current; remove rows when
  fixed; flip stale "provisional" flags at the source when the author finalizes a cell.

## Decide reruns by cause, not by score

- Infrastructure failures: API stream disconnects, provider-side degradation, crashes before
  sealing, host resource interruptions that did not resume. Rerun or resume, then use the result
  whatever it scores.
- Submission properties: scene does not load, gate not passed, wrong geometry, early stopping.
  These are results. Count them under the rule.
- Detect provider degradation by behavior, not by score alone: unusually low output tokens, short
  wall time, few tool calls, and a time window shared across tasks. Quarantine the window and
  rerun everything that started inside it.
- When multiple clean reruns exist for one task, prefer the predeclared rule (first clean answer,
  or the run whose environment matches the original). If the author chooses otherwise, record the
  choice and the unused runs in the README.
- Before rerunning, confirm the environment matches: harness version and config hash, model id
  returned by the API, effort level, time limit, resources, image. Record any unavoidable
  difference (host, rebuilt image, gateway) in a configuration-differences note.

## Migrate carefully

- Before replacing rows, recompute the current published summaries from the branch and assert they
  reproduce exactly; then apply the change and recompute.
- Replace rows in place for all coupled tables (scores, runs, diagnostics, reproduction, robot or
  auxiliary tests, checkpoints) so every table refers to the same answer.
- Use the original tools to compute auxiliary tables; if formatting differs from earlier recovered
  rows, verify values are equal before replacing them with the canonical output.
- Collaborators may push to the same branch: fetch first, rebase your change on their latest,
  and never delete rows you did not create.
- Scan every commit for internal paths, hostnames, tokens, and hidden-truth files before pushing.

## Gate checklist

- [ ] Every main and ablation cell has exactly one answer per task under the written rule.
- [ ] Summaries recompute exactly from per-task tables.
- [ ] Gap ledger reviewed with the author; each gap fixed, accepted, or ruled out.
- [ ] Auxiliary data needed by figures (checkpoints, robot tests, token counts) exists in the
      snapshot for the selected answers, so figures reproduce from the snapshot alone.
