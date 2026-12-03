#!/usr/bin/env bash
# Build the paper with pdfLaTeX from a clean copy of the tracked files.
# Output: _build/pdf/main.pdf (git-ignored). Run from anywhere inside the paper clone:
#   bash notes/pdfbuild.sh                       # pdflatex on PATH
#   LATEX_IMAGE=<docker-image> bash notes/pdfbuild.sh   # TeX Live inside Docker, no network
set -uo pipefail

SRC=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
MAIN=${MAIN:-main}
OUT="$SRC/_build/pdf"
rm -rf "$OUT"; mkdir -p "$OUT"
(cd "$SRC" && git ls-files | tar cf - -T -) | (cd "$OUT" && tar xf -)

steps="pdflatex -interaction=nonstopmode $MAIN.tex >/dev/null
bibtex $MAIN >bibtex.log 2>&1
pdflatex -interaction=nonstopmode $MAIN.tex >/dev/null
pdflatex -interaction=nonstopmode $MAIN.tex >/dev/null
echo \"pdflatex rc=\$?\""

if [[ -n "${LATEX_IMAGE:-}" ]]; then
  docker run --rm --network none -v "$OUT":/w -w /w --user "$(id -u):$(id -g)" \
    --entrypoint sh "$LATEX_IMAGE" -c "$steps"
elif command -v pdflatex >/dev/null; then
  (cd "$OUT" && sh -c "$steps")
else
  echo "No pdflatex found. Set LATEX_IMAGE to a Docker image with TeX Live." >&2
  exit 1
fi

grep -E "^!|LaTeX Warning|Overfull|Title exceeds" "$OUT/$MAIN.log" | sort | uniq -c | head -20
pdfinfo "$OUT/$MAIN.pdf" | grep -E "Pages|Producer"
echo "fonts:"; pdffonts "$OUT/$MAIN.pdf" | tail -n +3 | awk '{print "  " $1}' | sed 's/  [A-Z]*+/  /' | sort -u
echo "page2 header: $(pdftotext -f 2 -l 2 "$OUT/$MAIN.pdf" - 2>/dev/null | head -1)"
