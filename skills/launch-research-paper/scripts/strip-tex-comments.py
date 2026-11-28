#!/usr/bin/env python3
"""Remove LaTeX comments without changing the typeset output.

Full-line comments are deleted (not blanked, which would add a paragraph break).
Trailing comments keep the '%' and lose only the text after it, because a trailing
'%' often suppresses an end-of-line space. Escaped percent signs are left alone.

Usage: strip-tex-comments.py [--dry-run] FILE [FILE ...]
Run it on your own .tex/.bib files only, then compare PDFs with compare-pdf.sh.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path


def first_comment(line: str) -> int:
    start = 0
    while True:
        index = line.find("%", start)
        if index < 0:
            return -1
        backslashes = 0
        k = index - 1
        while k >= 0 and line[k] == "\\":
            backslashes += 1
            k -= 1
        if backslashes % 2 == 0:
            return index
        start = index + 1


def strip(text: str) -> tuple[str, int, int]:
    newline = "\r\n" if "\r\n" in text else "\n"
    kept: list[str] = []
    deleted = trimmed = 0
    for line in text.split(newline):
        index = first_comment(line)
        if index < 0:
            kept.append(line)
        elif line[:index].strip() == "":
            deleted += 1
        else:
            new = line[: index + 1]
            trimmed += new != line
            kept.append(new)
    return newline.join(kept), deleted, trimmed


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--dry-run", action="store_true", help="report counts without writing")
    parser.add_argument("files", nargs="+", type=Path)
    args = parser.parse_args()
    for path in args.files:
        text = path.read_text(encoding="utf-8")
        new, deleted, trimmed = strip(text)
        if new != text and not args.dry_run:
            path.write_text(new, encoding="utf-8", newline="")
        print(f"{path}: {deleted} comment lines removed, {trimmed} trailing comments trimmed")
    return 0


if __name__ == "__main__":
    sys.exit(main())
