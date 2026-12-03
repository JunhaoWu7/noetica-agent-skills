# Stage 6 — Code repository

## Existing repository

Inspect it: remote, default branch, top-level layout, `.gitignore`, any AGENTS.md or CLAUDE.md, and
where figure and result scripts live. Follow its conventions. Add only an AGENTS.md section that
links the paper; do not restructure the repository as part of paper setup.

## New repository (approval required)

Ask for the name and visibility; default to private. On the server where `gh` is authenticated:

```bash
cd ~/code && gh repo create <owner>/<Name>-dev --private --clone
```

Then add `assets/code-repo/AGENTS.md` (filled), a `.gitignore` covering data, results, runs,
checkpoints, virtual environments and `.env*`, and an anonymous README byline while the paper is
under double-blind review.

## Boundary between the two repositories

- Code, experiment configs, plotting scripts and the numeric snapshots they read live in the code
  repository (for example `scripts/paper_figures/` with a README that indexes each figure).
- The paper clone receives only final, approved figure files and table sources.
- Each repository's AGENTS.md names the other one's path, so an agent working in either one knows
  where results come from and where figures go.
- Never commit datasets, model weights, credentials or unpublished results to either repository.
