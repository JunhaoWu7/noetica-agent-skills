# Dataset

A dataset paper contributes new data together with its collection process, annotation, and
documentation. If the paper also defines tasks and evaluates systems on them, read
`benchmark.md` too.

## Stages and artifacts

All five stages apply; stage 1 covers the dataset statistics and any baseline results. Release:
the data with splits and a dataset card (dataset repository), loading and preprocessing code
(code repository), and the tools used to compute the statistics in the paper.

## Freezing the data

- Freeze one data version and compute every statistic in the paper (counts, distributions,
  agreement scores) from it with a script kept in the code repository.
- Record per-file checksums for the frozen version; the paper, card, and loader all refer to the
  same version name.

## Licenses, consent, and privacy

- Follow `open-source-release.md` for per-source licenses and distribution routes; when upstream
  terms forbid redistribution, release annotations plus a script that regenerates derived files
  from the official source.
- Check for personal data (faces, names, license plates, voices, locations) and the consent basis
  for collecting it. Blur, remove, or gate as the author and institution decide, and say so in
  the card.
- Give a contact for takedown requests and say how they are handled.

## Dataset card

- Motivation, composition, collection process, annotation process and annotator information,
  preprocessing, intended and out-of-scope uses, license per part, maintenance plan, and the
  citation.
- Machine-readable metadata (for example Croissant on Hugging Face) helps discovery.

## Testing the release

- Download through the public route into an empty directory, load every split with the public
  loader, and recompute the paper's statistics; they must match exactly.
- For data regenerated locally from upstream sources, run the public command end to end on a
  clean machine and compare checksums of the outputs.
