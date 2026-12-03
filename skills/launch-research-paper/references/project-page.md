# Project page

## Before designing

- Ask the author for one or two project pages they like. Borrow their structure, but give the title
  and author block the project's own style. A generic academic template tends to be rejected on
  sight.
- Add nothing the author did not ask for: no findings section, no extra explanatory paragraphs.

## Content

1. Title, authors with homepage links the author provides, affiliations, logos the institutions
   allow.
2. Buttons: Paper, arXiv, Code, Dataset, Model, BibTeX — only those that have a destination. Keep
   placeholders out of the public version.
3. Teaser figure and a one-paragraph summary (the abstract or a shortened, faithful version).
4. Method or benchmark overview with the paper's figures.
5. Results: interactive or tabbed views whose numbers are copied from the paper tables, plus the key
   ablations.
6. Qualitative examples.
7. No findings or conclusions section by default; add one only when the author asks, using the
   paper's sentences.
8. Real-world or downstream results if the paper has them; videos only if the author provides them.
9. BibTeX with the final arXiv id.

## If the page shows results

- Bars and progress meters use the metric's real range as full scale on every view, never "best
  value rounded up".
- Methodology statements on the page quote the paper. If the paper says something different or
  nothing, change the paper first.
- Do not hard-code facts that will age, such as a no-JS fallback saying "numbers match Table 3".
- Metadata about third-party models or methods (organization, release date) comes from official
  sources; logos come from the icon the official site actually serves or the official GitHub or
  model-hub organization avatar. Never redraw them or take them from third-party icon sites. Write
  names exactly as their owners do.
- Put metric explanations behind a "How we score" button or panel rather than a note under the
  table.
- Type files add views for their kind of work; for a benchmark with a ranking, see the leaderboard
  section of `types/benchmark.md`.

## Build rules

- Static HTML/CSS/JS, compressed images (WebP), responsive down to phone width, colors consistent
  with the paper's figures. No external requests except web fonts, with a system-font fallback.
- Every number cross-checked against the paper source cell by cell; no internal version strings,
  paths, or hostnames.
- Version every CSS/JS reference with `?v=` and bump it on each change; prefetch links on other
  pages must use the same version or the prefetch is wasted. Preview locally with a server that
  disables caching. Stale caches make the author think a change did not land.
- After every CSS change, check that braces balance, then render at desktop and phone widths before
  showing the author or pushing. One unclosed media query can break the whole desktop layout.
- The author confirms changes in a local preview before they are pushed. Demonstrations with fake
  data use a separate preview file that git ignores and that carries a visible "LOCAL PREVIEW" mark;
  fake numbers never go into the real data file.
- Interactive pages draw the first frame first and load non-critical assets (models, decorative
  animation) after it; cache repeated startup work; measure cold and warm first-frame time. When the
  live site is slow, compare it with the same version served locally before blaming the code; the
  hosting network can be the cause.
- Every animation honors a URL "freeze" parameter (for reproducible screenshots) and
  `prefers-reduced-motion`.
- Before reporting a subtle visual effect as done, confirm it is visible from the default view by
  pixel measurement or a debug render with exaggerated colors.
- Favicons: SVG, 32 px PNG, and apple-touch-icon; check them at 16, 32, and 64 px on light, grey, and
  dark tab bars.
- Image licensing: images that contain third-party data appear in public pages only with the
  author's decision (they are usually already in the paper PDF).
- Search indexing: follow the author's choice.
- Use absolute URLs for social preview images (`og:image`) once the domain is known.

## Deployment

- Keep the repository private until launch; some hosting does not serve Pages from private
  repositories, so decide between a public repository with Pages and a custom domain before launch
  day.
- For GitHub, an organization site lives in a public repository named `<org>.github.io`, while code
  and data can stay under personal accounts. Order: transfer the repository, rename it, make it
  public, enable Pages. Wait until the Pages build reports "built" for the current commit, then
  check from outside with a cache-busting parameter.
- Before going public, remove development comments (placeholder notes, file guides, debug
  parameters) and cut the repository README to a public version: one sentence, links, and
  third-party asset credits; no local preview steps, file layout, or deployment notes. Scan the
  whole history for internal paths, hostnames, and version strings.

## Gate checklist

- [ ] Numbers equal the paper; claims equal the paper.
- [ ] Links real; BibTeX final.
- [ ] Mobile and desktop screenshots reviewed by the author.
- [ ] Deployment method chosen; preview tested from a logged-out browser after launch.
