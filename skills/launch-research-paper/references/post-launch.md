# After launch — audits and new results

## Launch-day audit

Run from a machine that is not logged in to any of the accounts:

- Every public URL (paper abstract and HTML, page, leaderboard, code, dataset, dataset API)
  returns 200.
- Every relative asset and external link on each page returns 200.
- Grep the page, README, and data card for venue names, internal code names, internal paths,
  hostnames, and draft markers.
- Compare each model's score across the page data, README, data card, and any ranking images.
- Request an anonymous pull token from the registry and list the tags; compare with the tags the
  docs mention, and make sure any tag missing from the registry is one the docs say to build
  locally.
- Check the arXiv metadata (title, comments field) on the abstract page.

## Adding a model after the paper

The paper stays unchanged; the page, README, and data card carry the new results.

1. Score the new runs under the paper's rules from the pinned results branch; never publish
   internal or fine-tuned checkpoints that happen to sit in the raw results.
2. Integrate the new harness through the standard path: an adapter in code, defaults
   (context window, output limit, effort) written in code, an image built with the same build
   script and tag convention. Verify the image: base layers are a prefix of the shared base
   image, the harness version is the one used in the experiment, licenses are present.
3. Add one row to the configuration table. Do not add model-specific paragraphs to the README or
   docs.
4. Update together: leaderboard data, README table and ranking images, data card table and
   images, a dated news line in the README and on the page.
5. Run the launch-day audit again.

Announce a model as "coming soon" only while its runs are actually in progress.
