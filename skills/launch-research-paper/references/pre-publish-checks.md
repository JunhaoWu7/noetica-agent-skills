# Checks before publishing

Two sets: the standards the verification skill handed over, and the checks that only make sense
once public artifacts exist.

## Standards from verification

Run them on the copies you built; the criteria and what counts as "unchanged" are in
`verify-research-results`, `references/release-checks.md`. In short:

- A cleaned public copy reproduces the original outputs on a representative set, including special
  code paths, using the artifacts a user will actually download.
- A fresh environment created from the docs installs from the public source and reproduces one
  headline result.
- Every public surface carries the same numbers as the paper.

Report each as passed, failed, or not covered, with the evidence. A disagreement goes back to
verification; do not adjust a number here.

## Launch-side checks

- Every public URL (paper abstract and HTML, page, code, dataset or model card, and any API the
  docs mention) returns 200.
- Every relative asset and external link on each page returns 200.
- Grep the page, README, and cards for venue names, internal code names, internal paths, hostnames,
  and draft markers.
- Compare each reported number across the page data, README, cards, and any image that shows
  results. Download the images from each host (for example GitHub raw and the model- or dataset-hub
  resolve URL) and compare them byte for byte with the delivered files; a matching file name does
  not prove the same image.
- Request an anonymous pull token from the registry and list the tags; every tag the docs mention
  exists, and any tag missing is one the docs say to build locally.
- Check the arXiv metadata on the abstract page (title, comments field), and open the HTML version
  once on a phone width.

## Gate checklist

- [ ] Verification standards run on the built artifacts, with evidence.
- [ ] Links, assets, and registry pulls checked from outside any account.
- [ ] Public surfaces agree with the paper, including images.
- [ ] Anything not checked is listed as not covered.
