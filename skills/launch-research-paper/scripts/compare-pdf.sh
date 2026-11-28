#!/usr/bin/env bash
# Compare two PDFs by page count, extracted text, and rendered pixels.
# Usage: compare-pdf.sh BEFORE.pdf AFTER.pdf [DPI]
# Requires poppler-utils (pdfinfo, pdftotext, pdftoppm). Exit status 0 only when identical.
set -euo pipefail

if [[ $# -lt 2 ]]; then
  echo "usage: $0 BEFORE.pdf AFTER.pdf [DPI]" >&2
  exit 2
fi
before=$1
after=$2
dpi=${3:-60}
for tool in pdfinfo pdftotext pdftoppm cmp; do
  command -v "$tool" >/dev/null || { echo "missing tool: $tool" >&2; exit 2; }
done

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

pages_before=$(pdfinfo "$before" | awk '/^Pages:/ {print $2}')
pages_after=$(pdfinfo "$after" | awk '/^Pages:/ {print $2}')
echo "pages: $pages_before -> $pages_after"
status=0
[[ "$pages_before" == "$pages_after" ]] || status=1

pdftotext -layout "$before" "$work/before.txt"
pdftotext -layout "$after" "$work/after.txt"
if cmp -s "$work/before.txt" "$work/after.txt"; then
  echo "text: identical"
else
  echo "text: DIFFERENT"
  status=1
fi

pdftoppm -r "$dpi" -png "$before" "$work/b"
pdftoppm -r "$dpi" -png "$after" "$work/a"
differ=0
for page in "$work"/b-*.png; do
  other="$work/a-${page##*/b-}"
  if [[ ! -f "$other" ]] || ! cmp -s "$page" "$other"; then
    differ=$((differ + 1))
    echo "pixels differ: page ${page##*/b-}"
  fi
done
echo "pages with pixel differences: $differ"
[[ $differ -eq 0 ]] || status=1
exit $status
