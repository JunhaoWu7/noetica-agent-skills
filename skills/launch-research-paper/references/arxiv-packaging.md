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

## Check the HTML version

arXiv also renders an HTML version from the source with LaTeXML, and many readers open that first.
Problems there do not show in the PDF.

- Find the LaTeXML version arXiv currently uses (shown at the bottom of an arXiv HTML page) and
  reproduce the conversion locally with that version before submitting.
- Give HTML its own branch without touching the PDF: ship a stub `latexml.sty` that defines
  `\newif\iflatexml\latexmlfalse`; LaTeXML loads its own definition and sets it true. Put
  HTML-only front matter (authors on one line, affiliations, a link row) inside `\iflatexml`.
- Known conversion pitfalls:
  - custom title blocks and author macros may be dropped or reordered, and the `abstract`
    environment can be hoisted above the authors; in the HTML branch use `\section*{Abstract}`;
  - `\\[length]` becomes a new paragraph; use `\newline` inside a group;
  - image sizes in custom macros (logos in the title) are unreliable; omit them in HTML;
  - the arXiv stylesheet adds its own margins to figures and tables, which you cannot change.
- After every HTML fix, compile the PDF again and prove it did not change with
  `scripts/compare-pdf.sh`.
- HTML fixes after announcement go out as a replacement version; arXiv regenerates the HTML.

## Submission details

- Endorsement: a first submission to a category may need an endorser; a co-author or colleague
  who already publishes in that category can endorse.
- Comments field: page count and project page link only, no venue name.
- Choose the primary category by the paper's main community and cross-list the others.
- The id is not available at submission; it arrives with the announcement after the daily cutoff.
  Plan the submission against the cutoff so the announcement lands on the intended day. The page,
  code, and dataset can go live first with their final addresses; fill the arXiv id into the
  page, README, data card, and BibTeX once it exists.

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
