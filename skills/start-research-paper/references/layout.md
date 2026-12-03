# Stage 2 — Repository layout

```text
main.tex             entry point: class, venue package with the review / preprint / final options
                     (two commented), title block, \input of sections, statements, bibliography, appendix
preamble.tex         \projectname, draft-note macros and their switch, extra table packages
main.bib             verified entries only
<official *.sty *.cls *.bst>   unchanged, at the root
sec/0_abstract.tex  1_intro  2_related_work  3_<core>  4_experiments  5_conclusion
sec/6_statements.tex           venue-required unnumbered statements, in the official order
sec/X_appendix.tex
figures/  tables/              kept with .gitkeep
notes/WRITING_GUIDE.md  notes/pdfbuild.sh  notes/<venue>-template/  (official example + PDF)
AGENTS.md  README.md  .gitignore
```

## Why style files stay at the root

LaTeX searches the main file's directory, not subdirectories. Venue packages often load packages
bundled in the same ZIP (`fancyhdr`, `algorithm`); if those are moved, the distribution's versions
are used silently and the layout may no longer match. A `latexmkrc` search-path workaround is not
honored by arXiv.

## Converting the example

- Keep the example's preamble packages. Remove only packages that conflict with your macros (for
  example `todonotes` defines `\todo`) and say so in the commit message.
- Keep the author-block macros with placeholder authors; review mode hides them automatically.
- Copy the headings of required statements verbatim, in the official order, at the official place
  (often before the bibliography). Reduce their bodies to draft notes.
- Drop example-only content such as `\nocite` of example references.
- Running head: the official default is the paper title. Set the short-form macro to the full title
  and shorten it only if the compile shows that it does not fit on one line. Never put a macro
  (draft notes, line breaks) inside it. Update it whenever the title changes.

## preamble.tex draft-note convention

The uppercase draft note disappears when notes are hidden; the lowercase one keeps its text and
loses the color. One boolean switch turns all notes off. Hiding is not resolving: a submission
must contain none.
