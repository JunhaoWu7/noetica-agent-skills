# Stage 3 — Package for arXiv

arXiv publishes the LaTeX source. Treat the source as public material.

## Clean the source

- Comments leak internal data: snapshot ids, internal note paths, version strings, TODO markers,
  reviewer notes. Remove them with `scripts/strip-tex-comments.py`:
  - delete full-line comments entirely (a blank line would add a paragraph break);
  - for trailing comments keep the `%` itself and drop only the text after it (a trailing `%`
    often suppresses a space);
  - skip escaped `\%` (odd number of preceding backslashes).
  Run it only on your own `.tex`/`.bib` files, not on venue style files.
- Prove nothing changed: compile before and after and run `scripts/compare-pdf.sh before.pdf
  after.pdf` (same page count, identical text, zero pages with pixel differences).
- Turn off draft-note macros and confirm the PDF has no TODO markers.
- Fill real links (code, data, project page). If a destination is not public yet, either wait or
  remove the link; do not ship placeholders.

## Select files

Include only what the build needs: main and section `.tex`, tables, referenced figures, style and
bibliography-style files, and either the `.bib` or the generated `.bbl`. Exclude repository
notes, agent or collaboration guides (`AGENTS.md`, `CLAUDE.md`), `README.md`, writing notes,
literature-review notes, build directories, and unreferenced figures. Build the archive from an
explicit file list, then compile the archive in a clean directory.

## Policies

- License: if collaborators, funders, and the target venue impose nothing else, the arXiv
  perpetual non-exclusive license keeps copyright with the authors and does not grant broad reuse
  of third-party images inside the paper. Choose a CC license only when everything in the paper
  may be reused under it.
- Venue anonymity: many venues allow preprints during review but forbid advertising the
  submission. Do not write "under review at <venue>" in the PDF or the arXiv comments field, keep
  the review copy anonymous, and do not publicize the work as a submission.

## Gate checklist

- [ ] No comments, internal paths, or draft markers in any uploaded file.
- [ ] Archive compiles in a clean directory; PDF identical to the reviewed one except intended
      link changes.
- [ ] Links resolve publicly.
- [ ] License and comments field chosen deliberately.
