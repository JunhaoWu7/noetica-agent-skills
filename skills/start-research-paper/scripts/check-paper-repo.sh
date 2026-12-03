#!/usr/bin/env bash
# Check a paper clone against its official template and the layout rules of start-research-paper.
# Usage: check-paper-repo.sh <paper-clone> [<unzipped-official-template-dir>]
# Exit status is non-zero when any check fails.
set -uo pipefail

repo=${1:?usage: check-paper-repo.sh <paper-clone> [<template-dir>]}
template=${2:-}
fail=0
ok()  { printf 'OK    %s\n' "$1"; }
bad() { printf 'FAIL  %s\n' "$1"; fail=1; }

cd "$repo" || exit 2
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || { echo "not a git clone: $repo"; exit 2; }

# 1. Official style files: present at the root and byte-identical to the release.
if [[ -n "$template" ]]; then
  shopt -s nullglob
  found=0
  for f in "$template"/*.sty "$template"/*.cls "$template"/*.bst; do
    found=1; name=$(basename "$f")
    if [[ ! -f "$name" ]]; then bad "style file missing at root: $name"
    elif cmp -s "$f" "$name"; then ok "identical to official: $name"
    else bad "differs from official: $name"; fi
  done
  [[ $found == 1 ]] || bad "no .sty/.cls/.bst found in $template"
fi

# 2. Expected layout.
for p in main.tex preamble.tex main.bib sec figures tables notes AGENTS.md .gitignore notes/WRITING_GUIDE.md notes/pdfbuild.sh; do
  [[ -e "$p" ]] && ok "exists: $p" || bad "missing: $p"
done

# 3. Build output is ignored and nothing compiled is tracked.
grep -qx '_build/' .gitignore 2>/dev/null && ok ".gitignore has _build/" || bad ".gitignore lacks _build/"
tracked=$(git ls-files | grep -E '\.(aux|log|out|blg|bbl|synctex\.gz)$|^main\.pdf$|^_build/' || true)
[[ -z "$tracked" ]] && ok "no compiled artifacts tracked" || bad "compiled artifacts tracked: $tracked"

# 4. No untracked files outside _build/.
untracked=$(git status --porcelain --untracked-files=all | grep -v ' _build/' || true)
[[ -z "$untracked" ]] && ok "working tree clean (outside _build/)" || { bad "uncommitted or untracked changes:"; echo "$untracked"; }

# 5. Running head has no macros or line breaks.
rh=$(grep -E '^[^%]*\\[a-z]*titlerunning\{' main.tex | head -1 || true)
if [[ -n "$rh" ]]; then
  inner=${rh#*titlerunning\{}
  [[ "$inner" =~ \\ ]] && bad "running head contains a macro or line break: $rh" || ok "running head is plain text"
fi

# 6. Sync state with the remote.
if git rev-parse --abbrev-ref '@{u}' >/dev/null 2>&1; then
  ahead=$(git rev-list --count '@{u}..HEAD'); behind=$(git rev-list --count 'HEAD..@{u}')
  [[ $ahead == 0 && $behind == 0 ]] && ok "in sync with upstream (last fetch)" || bad "ahead $ahead / behind $behind of upstream"
else
  bad "no upstream branch configured"
fi

exit $fail
