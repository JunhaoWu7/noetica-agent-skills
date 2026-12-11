---
name: launch-research-paper
description: Take a verified research paper and its artifacts public — package it for arXiv, build the public repository, dataset, model, container, and project page, check everything before flipping visibility, and write the announcements. Use when preparing an arXiv upload or a camera-ready, cleaning and publishing public research artifacts, building a project or leaderboard page, writing launch posts, or submitting research to community directories and GitHub awesome lists.
---

# Launch a Research Paper

This skill takes work that is already verified and makes it public. Input is a handoff package
from `verify-research-results`: a frozen result snapshot whose numbers the paper matches. Numbers
are not recomputed here; if something disagrees, it goes back.

Scope: public artifacts and how they are presented. Experiments, result tables, and paper prose
belong to the verification skill.

Releases are one size here: the full set — paper, project page, code repository, data, and
containers. If something cannot be released (a license forbids it, or there is nothing to
release), say so and leave it out; do not substitute a half-built version of it.

```text
1 Package the paper for arXiv
  → 2 Build the public artifacts (repository, data, images, page)
  → 3 Check everything
  → 4 Go public in order, then announce
```

## Operating rules

- Numbers are copied, never computed. Every reported number comes from the handoff snapshot and
  matches the paper. A mismatch stops the launch and goes back to verification.
- Nothing becomes public without the author's explicit approval: repository visibility, dataset
  and model visibility, image visibility, Pages, posts, and links.
- Build privately first. Public steps happen in one coordinated sequence after the author approves.
- Credentials never go into chat, commits, logs, configs, or command lines. Keep them in runtime
  files with mode 600, pass only the path to collaborators, and recommend rotating any token the
  author pasted into a conversation.
- Venue policy decides what may be said while the work is under review. Never name a submission
  venue in the paper, the page, a video, or a post unless the venue allows it.

## Stage 1 — Package the paper for arXiv

Read `references/arxiv-packaging.md`. Gate: the upload holds only the files the build needs, no
internal notes, no comments, no placeholders; links point to real destinations; the PDF is
unchanged apart from intended link edits; the HTML rendering has been checked.

## Stage 2 — Build the public artifacts

Read `references/open-source-release.md` for the repository, data, models, and containers, and
`references/project-page.md` for the website. A type file says what this kind of work presents
publicly (for example `references/types/benchmark.md`). Gate: everything exists privately, has a
distribution route its license allows, and carries no internal paths, hosts, credentials, version
strings, or unreleasable data, including in git history.

## Stage 3 — Check everything

Read `references/pre-publish-checks.md`. Run the standards handed over by the verification skill on
the artifacts you built, then the launch-side checks. Gate: every check reported as passed, failed,
or not covered, with evidence.

## Stage 4 — Go public and announce

Read `references/promotion.md`. Flip visibility in a fixed order (data → code and models → images →
page → arXiv links → posts), verify every link from a logged-out browser, then publish
announcements whose claims are copied from the paper.

Include relevant community directories and GitHub awesome lists in the promotion plan. Use the
discovery, submission, and follow-up workflow in `references/promotion.md`; a focused listing
request does not require repeating the earlier release stages. An explicit instruction to submit
to an agreed set of repositories authorizes that batch, including its forks, branches, and PRs.

## Delegating

Separate roles work well: a release engineer for repositories and data, a page builder, a writer
for announcements, and a verifier who did not build the artifacts.

- Give each a written brief with the handoff package, the rules above, the exact scope, what not
  to touch, and what to report. Keep one person responsible for the final merge and push.
- Ask for an early plan and visible progress. Executors post a short plan before long background
  work and a line after each stage; silent stretches make the author chase status.
- Handoff of a branch or worktree: on "stop, someone else takes over", stop all writes and commits
  at once and report only the last commit and `git status`.
- Shared worktrees: check the staging area before committing and commit your own files by path.
- Reports follow "what was done → how it was verified → what the author still has to decide".
- When an instruction conflicts with what the code or data shows, stop and report to both the
  author and the collaborator; do not pick one and publish.
