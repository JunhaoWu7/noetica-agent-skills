---
name: launch-research-paper
description: Plan and execute the launch of one's own research paper end to end, from freezing results to publicity, adapted to the kind of work (benchmark, method or model, dataset, system or tool, theory). Use when preparing a paper for arXiv or camera-ready, checking that every number in tables, figures, and prose matches one frozen results source, cleaning LaTeX sources for public release, releasing code, models, datasets, or containers, building a project page, or writing announcement posts (X/Twitter, Xiaohongshu, WeChat, Zhihu) for a paper. Also use when deciding how to handle reruns, missing results, licenses of redistributed data, or credentials during a release.
---

# Launch a Research Paper

## Step 1 — Identify the kind of work

Decide from the paper's main contribution, and confirm with the author when unsure. A paper can
be several kinds at once (a dataset with a benchmark on it); then read every matching file.

| Kind | Main contribution | Read |
|---|---|---|
| Benchmark | Tasks, an evaluator, and results of many systems; usually a leaderboard | `references/types/benchmark.md` |
| Method or model | A new method, architecture, or trained model compared with baselines | no type file yet |
| Dataset | New data with collection, annotation, and documentation | no type file yet |
| System or tool | Software others install and use (library, framework, platform) | no type file yet |
| Theory or analysis | Proofs, analyses, or studies with little or no released software | no type file yet |

A type file says which stages apply, which artifacts to release, and what is specific to that
kind of work. Then follow the common stages below; type rules add to them and win where they are
more specific. Kinds without a type file follow the common stages only. Type files hold only
lessons from real launches; add one when a launch of that kind produces them.

## Step 2 — Common stages

Each stage ends with a gate; do not start the next stage's public step until the previous gate
passes. Everything is built privately first and made public in one coordinated step that the
author approves.

```text
1 Freeze results → 2 Make the paper consistent → 3 Package for arXiv
                 → 4 Release artifacts and project page (private first)
                 → 5 Go public and announce
```

### Stage 1 — Freeze results

Read `references/results-freeze.md`. Gate: a results snapshot where every table and figure value
is complete under one written rule, a gap ledger lists every remaining gap, and the author has
ruled on each one.

### Stage 2 — Make the paper consistent

Read `references/paper-consistency.md`. Gate: tables, figures, and prose all reproduce from the
pinned snapshot; an independent check finds zero mismatches; every changed sentence has been
shown to the author as original → new → reason; the paper compiles with no undefined references.

### Stage 3 — Package for arXiv

Read `references/arxiv-packaging.md`. Use `scripts/strip-tex-comments.py` to remove comments
safely and `scripts/compare-pdf.sh` to prove the PDF did not change. Gate: the upload contains only
the files needed to build the paper, no internal notes, no comments, no draft markers, links
point to real destinations, and the HTML rendering has been checked.

### Stage 4 — Release artifacts privately

Read `references/open-source-release.md` for repositories, data, models, and containers,
`references/release-verification.md` for testing them, and `references/project-page.md` for the
website. Gate: private artifacts match the paper exactly (configs, numbers, definitions); the
public artifacts reproduce the paper's results from a fresh environment; every file has a
distribution route its license allows; no internal paths, hosts, credentials, hidden version
strings, or unreleasable data remain anywhere, including git history.

### Stage 5 — Go public and announce

Read `references/promotion.md`. Flip visibility in a fixed order (data → code and models → images
→ page → arXiv links → posts), verify every link from a logged-out browser, then publish
announcements whose claims are copied from the paper.

## Operating rules

- One source of truth. Every reported number must trace to one pinned results snapshot (a commit
  of a results branch, a tagged table). Record the pin in the paper-update log, not in the paper.
- Decide selection rules (seeds, checkpoints, runs) before seeing the results they affect. Rerun
  only when the run itself failed (crash, lost job, infrastructure fault), never because a result
  looked bad. If you deviate on the author's instruction, record which run was used and why.
- Verify independently. Whoever edits numbers must not be the only one who checks them. Recompute
  from raw per-item data with exact arithmetic and compare cell by cell, including bold/underline.
- When freezing results, report only measurement-side gaps to the author (lost logs, evaluation
  timeouts, missing fields). Bad outcomes of the evaluated system count under the rule; do not
  escalate them or ask for selective reruns. Release testing is different: report every path
  that was not exercised.
- Never call a stage "complete" while it still has a known gap. Keep "the test ran", "the test
  passed", and "the release is approved" apart.
- Nothing becomes public without the author's explicit approval: repository visibility, dataset
  and model visibility, image visibility, Pages, posts, and links.
- Credentials never go into chat, commits, logs, configs, or command lines. Store them in runtime
  files with mode 600, pass only the path to collaborators, and recommend rotating any token the
  author pasted into a conversation.

## Delegating

Large launches benefit from separate roles: a data owner who reruns and migrates results, a writer
who edits prose, a release engineer for repositories and data, a page builder, and a verifier.

- Give each a written brief with the pinned snapshot, the rules above, the exact scope, what not
  to touch, and what to report. Keep one person responsible for the final merge and push.
- Ask for an early plan and visible progress. Executors post a short plan (items found, order,
  current step) before long background work and a line after each stage; silent stretches make
  the author chase status. If a delegate shows no concrete change after a reasonable interval,
  re-scope or take the work over.
- Handoff of a branch or worktree: on "stop, someone else takes over", the previous owner stops
  all writes and commits at once and reports only the last commit and `git status`. The new owner
  inspects uncommitted changes before continuing.
- Shared worktrees: check the staging area before committing and commit your own files by path;
  never sweep in a collaborator's staged or untracked changes.
- Reports follow "what was done → how it was verified (the concrete method: cell-by-cell
  recomputation, byte comparison, pixel measurement) → what the author still has to decide".
- Hand over identifiers the next person can act on directly: commits, full image tags and
  digests, run-set names, and which checks ran, were skipped, or only partly covered.
- When an instruction conflicts with what the code or data shows (the brief names one
  configuration, the raw runs show another), stop and report to both the author and the
  collaborator; do not pick one and publish.
