# Project page

## Content

1. Title, authors with homepage links the author provides, affiliations, logos the institutions
   allow.
2. Buttons: Paper, arXiv, Code, Dataset, BibTeX. Keep placeholders out of the public version.
3. Teaser figure and a one-paragraph summary (the abstract or a shortened, faithful version).
4. Method or benchmark overview with the paper's figures.
5. Results: an interactive or tabbed leaderboard whose numbers are copied from the paper tables,
   plus the key ablations.
6. Qualitative examples.
7. Key findings phrased exactly as supported by the paper; no stronger claims.
8. Real-world or downstream results if the paper has them; videos only if the author provides
   them.
9. BibTeX with the final arXiv id.

## Build rules

- Static HTML/CSS/JS, no external requests, compressed images (WebP), responsive down to phone
  width, colors consistent with the paper's figures.
- Every number cross-checked against the paper source cell by cell; no internal version strings,
  paths, or hostnames.
- Image licensing: images that contain third-party data appear in public pages only with the
  author's decision (they are usually already in the paper PDF).
- Search indexing: follow the author's choice. Keep the repository private until launch; private
  repositories may not support free Pages hosting, so decide between a public repository with
  Pages and a custom domain before launch day.
- Use absolute URLs for social preview images (`og:image`) once the domain is known.
- A GitHub organization site lives in a public repository named `<org>.github.io`; the code and
  dataset can stay under personal accounts.
- Put scoring explanations behind a "How we score" button or panel rather than a note under the
  table.
- "Coming soon" rows are public promises. Keep them only for runs that are actually in progress.

## Gate checklist

- [ ] Numbers equal the paper; claims equal the paper.
- [ ] Links real; BibTeX final.
- [ ] Mobile and desktop screenshots reviewed by the author.
- [ ] Deployment method chosen; preview tested from a logged-out browser after launch.
