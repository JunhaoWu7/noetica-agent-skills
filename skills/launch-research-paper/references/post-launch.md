# After launch — audits and new results

## Launch-day audit

Run from a machine that is not logged in to any of the accounts:

- Every public URL (paper abstract and HTML, page, leaderboard, code, dataset, dataset API)
  returns 200.
- Every relative asset and external link on each page returns 200.
- Grep the page, README, and data card for venue names, internal code names, internal paths,
  hostnames, and draft markers.
- Compare each model's score across the page data, README, data card, and any ranking images.
  Download the ranking images through GitHub raw and Hugging Face resolve URLs and compare them
  byte for byte with the delivered files; matching file names do not prove the same image.
- Request an anonymous pull token from the registry and list the tags; compare with the tags the
  docs mention, and make sure any tag missing from the registry is one the docs say to build
  locally.
- Check the arXiv metadata (title, comments field) on the abstract page.

## Adding a model after the paper

The paper stays unchanged; the page, README, and data card carry the new results.

1. Name the run set and harness in the handoff and confirm with the author which set the
   leaderboard uses; raw results can hold ablation runs with another harness next to the main
   runs. Never publish internal or fine-tuned checkpoints that happen to sit in the raw results.
2. Score the new runs under the paper's rules from the pinned results branch. Whoever fills the
   numbers recomputes them independently from per-task scores, including every setting and the
   mean, even when upstream sent finished values.
3. Integrate the new harness through the standard path: an adapter in code, defaults
   (context window, output limit, effort) written in code, an image built with the same build
   script and tag convention. Verify the image: base layers are a prefix of the shared base
   image, the harness version is the one used in the experiment, licenses are present.
4. Accept the harness against a local mock model server, running the real launcher in the built
   image through one streamed conversation. Check three places: the answer state directory
   (context window, default compaction), the requests the mock server received (model id, output
   limit, effort, streaming), and whether the session ended cleanly. Also check that native error
   events lead to the intended "discard and re-answer" or "resumable" branch.
5. Add one row to the configuration table. Do not add model-specific paragraphs to the README or
   docs.
6. Update together: leaderboard data, README table and ranking images, data card table and
   images, the page's own static leaderboard images and social preview image, and one dated news
   line worded identically on every platform.
7. Run the launch-day audit again.

## Adding a non-default option

When adding an opt-in runtime option (for example another scoring backend), verify the whole
chain: default behavior unchanged, the explicit option takes effect, the run record stores the
choice, later stages inherit it, results go to a separate directory, and JSON/CSV flags agree with
the statistics. Report "the option works" separately from "scores are equivalent to the default".
