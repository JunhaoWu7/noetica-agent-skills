# Stage 4 — Compile check

## Use the venue's engine

Overleaf and most ML/CV venues compile with pdfLaTeX. XeTeX-based tools (tectonic, xelatex) fall
back to Computer Modern for packages such as `times`, so width checks like the running head fail
("Title Suppressed Due to Excessive Size") and page counts drift. Their output says nothing about
layout.

Find a pdfLaTeX before building:

1. `pdflatex` on PATH, or
2. a Docker image that already contains TeX Live (`docker images | grep -i -E "tex|latex|ar5iv"`;
   the arXiv HTML image `latexml/ar5ivist` ships TeX Live). Pass it as `LATEX_IMAGE`.

Prefer the pdfTeX version that produced the official example PDF (`pdfinfo` → Producer). Do not
install a TeX distribution system-wide without the author's approval.

## Build and compare

```bash
bash notes/pdfbuild.sh                          # local pdflatex
LATEX_IMAGE=<image> bash notes/pdfbuild.sh      # inside Docker, network disabled
```

The script builds a clean copy of the tracked files in `_build/pdf/` and prints errors and
warnings, page count, producer, embedded fonts and the page-2 running head.

Compare fonts with the official example:

```bash
fonts() { pdffonts "$1" | tail -n +3 | awk '{print $1}' | sed 's/^[A-Z]*+//' | sort -u; }
fonts notes/<venue>-template/example_paper.pdf
fonts _build/pdf/main.pdf
```

Body fonts must match. Missing italic, monospace or math faces are expected while the draft does
not use them yet. Extra faces in the example may come from its embedded figures; check those PDFs
before drawing a conclusion. Render page 1 (`pdftoppm -r 60 -png -f 1 -l 1`) and look at it.

An empty `main.bib` makes BibTeX report an error; that is expected until the first citation.
