# Stage 6 — Code repository

## Name

The code repository is named after the idea, not the venue: the paper clone's directory name without
the venue prefix. `ICML27-AI4VLA` → `AI4VLA`. The same name is used for the GitHub repository and
for the folder under `~/code/`, so resubmitting to another venue never renames the code. Confirm
the name with the author in Stage 0.

## Check first

On the server, check both places before creating anything:

```bash
ls -d ~/code/<Idea> 2>/dev/null
gh repo view <owner>/<Idea> --json name,isPrivate 2>/dev/null
```

- Both exist: link them (see "Link" below); do not recreate.
- Only the GitHub repository exists: clone it into `~/code/<Idea>`.
- Only a local folder exists, or the name is taken by an unrelated repository: stop and ask the
  author which name to use.

## Create: GitHub first, then clone into ~/code

Create the private repository on GitHub, then clone it, so the local folder tracks the remote from
the first commit. Confirming the name and the "create new" choice in Stage 0 is the approval;
visibility stays private unless the author says otherwise.

```bash
gh repo create <owner>/<Idea> --private --description "<one-line idea>"
cd ~/code && gh repo clone <owner>/<Idea>     # → ~/code/<Idea>, an empty clone
cd ~/code/<Idea> && git switch -c main        # empty clones start on the git default (often master)
```

Older `gh` (2.4 on Ubuntu 22.04) has no `--add-readme` and no `visibility` JSON field; the commands
here work with it.

Then add and push the initial files:

- `AGENTS.md` from `assets/code-repo/AGENTS.md`, filled;
- `.gitignore` covering data, results, runs, checkpoints, virtual environments and `.env*`;
- `README.md` with an anonymous byline while the paper is under double-blind review.

```bash
git add AGENTS.md .gitignore README.md && git commit -m "Initialize <Idea> code repository"
git push -u origin main                       # the first push makes main the default branch
```

Gate: `git status -sb` shows `main...origin/main` with nothing pending, and
`gh repo view <owner>/<Idea> --json isPrivate` reports `true`.

## Existing repository

Inspect it: remote, default branch, top-level layout, `.gitignore`, any AGENTS.md or CLAUDE.md, and
where figure and result scripts live. Follow its conventions. Add only an AGENTS.md section that
links the paper; do not restructure the repository as part of paper setup.

## Link

- The paper clone's AGENTS.md names `~/code/<Idea>` and its GitHub URL as the code repository.
- The code repository's AGENTS.md names the paper clone path (`~/overleaf-paper/<Venue><YY>-<Idea>`).
- Commit and push the link on both sides; for the paper clone, follow the Overleaf sync rules.

## Boundary between the two repositories

- Code, experiment configs, plotting scripts and the numeric snapshots they read live in the code
  repository (for example `scripts/paper_figures/` with a README that indexes each figure).
- The paper clone receives only final, approved figure files and table sources.
- Each repository's AGENTS.md names the other one's path, so an agent working in either one knows
  where results come from and where figures go.
- Never commit datasets, model weights, credentials or unpublished results to either repository.
