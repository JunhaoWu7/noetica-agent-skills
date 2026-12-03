# Stage 6 — Code repository

## Name

The code repository is named after the idea, not the venue: the paper clone's directory name without
the venue prefix. `ICML27-AI4VLA` → `AI4VLA`. The same name is used for the GitHub repository and
for the folder under `~/code/`, so resubmitting to another venue never renames the code. Confirm
the name with the author in Stage 0.

## Prerequisite: a current gh

Run `gh` through a login shell on the server (`bash -lc "gh ..."` over ssh): non-interactive ssh
commands often lack `~/.local/bin` in PATH and pick up an old system `gh`. Check:

```bash
bash -lc 'which gh; gh --version | head -1; gh repo create --help | grep -c -- --add-readme'
```

If `--add-readme` is missing, the `gh` is too old for this flow. With the author's approval, install
the latest release for the user only, without sudo and without touching the system package:

```bash
v=$(curl -sS https://api.github.com/repos/cli/cli/releases/latest | python3 -c 'import sys,json;print(json.load(sys.stdin)["tag_name"].lstrip("v"))')
t=$(mktemp -d); cd "$t"; f=gh_${v}_linux_amd64.tar.gz
curl -sSLO https://github.com/cli/cli/releases/download/v$v/$f
curl -sSLO https://github.com/cli/cli/releases/download/v$v/gh_${v}_checksums.txt
grep " $f\$" gh_${v}_checksums.txt | sha256sum -c -        # must print OK
tar xzf "$f" && install -m 755 gh_${v}_linux_amd64/bin/gh ~/.local/bin/gh
cd && rm -rf "$t"
```

If downloads from github.com time out, use the server's configured proxy for these commands only.
Afterwards confirm `gh auth status` still works, back up `~/.gitconfig`, run `gh auth setup-git` so
git's credential helper points at the new binary, and test with `git ls-remote` on an https remote.

## Check first

On the server, check both places before creating anything:

```bash
ls -d ~/code/<Idea> 2>/dev/null
gh repo view <owner>/<Idea> --json name,visibility 2>/dev/null
```

- Both exist: link them (see "Link" below); do not recreate.
- Only the GitHub repository exists: clone it into `~/code/<Idea>`.
- Only a local folder exists, or the name is taken by an unrelated repository: stop and ask the
  author which name to use.

## Create: GitHub first, then clone into ~/code

One command creates the private repository on GitHub with an initial commit on `main` and clones it
into `~/code/<Idea>`. Confirming the name and the "create new" choice in Stage 0 is the approval;
visibility stays private unless the author says otherwise.

```bash
cd ~/code && gh repo create <owner>/<Idea> --private --add-readme --description "<one-line idea>" --clone
cd ~/code/<Idea> && git status -sb            # main...origin/main
```

Keep the description neutral: no author names or venue while the paper is under double-blind review.

Then add the initial files and push:

- `AGENTS.md` from `assets/code-repo/AGENTS.md`, filled;
- `.gitignore` covering data, results, runs, checkpoints, virtual environments and `.env*`;
- `README.md` replacing the generated one, with an anonymous byline while under review.

```bash
git add AGENTS.md .gitignore README.md && git commit -m "Initialize <Idea> code repository"
git push
```

Gate: `git status -sb` shows `main...origin/main` with nothing pending, and
`gh repo view <owner>/<Idea> --json visibility` reports `PRIVATE`.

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
