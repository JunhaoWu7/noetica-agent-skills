---
name: init-research-paper
description: Initialize the working setup for a new research paper, from an empty venue template to a synced Overleaf git clone and a linked code repository. Use when starting a new paper or switching an existing draft to a new venue template (ICML, NeurIPS, ICLR, CVPR, CoRL, arXiv preprint), when cloning an Overleaf project over git onto a server, when restructuring a template into main.tex plus sec/ figures/ tables/ notes/, when writing AGENTS.md, README.md and a writing guide that records verified submission rules, when checking that the layout compiles exactly like the official example, or when creating or linking the code repository that will produce the paper's figures and results.
---

# Initialize a Research Paper

Set up a paper once, carefully, so every later edit by a person or an agent follows the same rules.
Each stage ends with a gate; do not start the next stage until the gate passes.

```text
0 Author creates the Overleaf project → 1 Clone and verify the template → 2 Restructure
→ 3 Guidance files → 4 Compile check → 5 Sync to Overleaf → 6 Code repository → 7 Clean up and hand off
```

## Operating rules

- Overleaf is the source of truth; the server clone is a working copy. Fetch and merge before every
  edit and again before every push. Never force-push, reset, or overwrite edits made on the website.
- Never edit official style or bibliography-style files. Keep them at the repository root.
- Submission rules come only from the venue's official author instructions and template. Quote
  them with source URL and check date. Do not add rules from memory or "common practice".
- Do not invent results, citations, contributions, or venue rules. Empty content stays as a visible
  draft-note macro.
- Verify every edit before reporting it (grep the file, compile, read the rendered page). Report
  something as synced only after the push succeeded.
- Check layout only with the engine the venue and Overleaf use (pdfLaTeX for most ML/CV venues).
  Other engines change fonts and break checks such as the running head.
- Work only inside the paper clone. Scratch files and build output go in its git-ignored `_build/`.
  Anything created elsewhere (local temp dirs, scp staging, Docker) is deleted before finishing;
  delete only what you created.
- Outward actions need the author's approval: creating a GitHub repository, changing visibility,
  inviting collaborators. Confirming the code repository name in Stage 0 approves creating that
  private repository; anything public needs a separate approval.
- Explain every change to the author briefly, in the author's language.

## Stage 0 — Author creates the Overleaf project

Overleaf git tokens can clone and push but cannot create projects. Ask the author to create it on
the website: New Project → Upload Project with the official template ZIP. Collect the inputs in
`references/inputs.md`. Gate: an Overleaf project URL and every required input.

## Stage 1 — Clone and verify the template

Read `references/overleaf-clone.md`. Clone onto the paper root on the server, download the official
ZIP into `_build/template/`, and run `scripts/check-paper-repo.sh <clone> _build/template` to prove
the style files are byte-identical to the official release. Gate: clean clone tracking
`origin/main`; style files identical; official example compiles.

## Stage 2 — Restructure

Read `references/layout.md`. Split the official example into `main.tex`, `preamble.tex`, `sec/`,
`figures/`, `tables/`, `notes/`; keep the official example and its PDF in `notes/<venue>-template/`.
Gate: every structural element of the example (class, package options for review/preprint/final,
title block, required statements in the official order, bibliography style, appendix) is present
in `main.tex`, and no example prose remains in `sec/`.

## Stage 3 — Guidance files

Copy `assets/paper-repo/` into the clone (rename `gitignore` to `.gitignore`) and
`scripts/pdfbuild.sh` to `notes/pdfbuild.sh`. Replace every `{{...}}` placeholder; fill the writing
guide only with verified rules and label the idea status as unverified. Gate: no `{{` left
(`grep -rn '{{' .`); AGENTS.md covers submission constraints, repository organization, workspace
hygiene, and Overleaf sync.

## Stage 4 — Compile check

Read `references/compile-check.md`. Run `bash notes/pdfbuild.sh` (set `LATEX_IMAGE` when pdfLaTeX
is only available in Docker), then `scripts/check-paper-repo.sh <clone> _build/template`. Gate: no
errors; fonts match the official example PDF; page 2 running head shows the intended title; first
page looks like the official example when rendered.

## Stage 5 — Sync to Overleaf

Fetch, diff against what you are about to write, fast-forward, commit, fetch again, push. Ask the
author to set Main document to `main.tex` and recompile on the website. Gate: `git status` shows
`main...origin/main` with nothing pending, and the author confirms the website compiles.

## Stage 6 — Code repository

Read `references/code-repo.md`. Name it after the idea: the paper clone name without the venue
prefix (`ICML27-AI4VLA` → `AI4VLA`). If it does not exist yet, create the private GitHub repository
first, then clone it into `~/code/<Idea>`; if it exists, link it instead of recreating. Add its
AGENTS.md from `assets/code-repo/AGENTS.md`. Gate: `~/code/<Idea>` tracks `origin/main` of a
private repository; the paper's AGENTS.md names the code repository and the figure pipeline; the
code repository names the paper clone; neither holds the other's files.

## Stage 7 — Clean up and hand off

Delete every temporary location you created, list them again to prove they are gone, and leave the
paper clone with no untracked files outside `_build/`. Record the project URL, clone path, code
repository, and check command in the agent's memory if available. Report to the author: what was
created, where, what was verified, and what remains for them. Read `references/pitfalls.md` before
reporting.
