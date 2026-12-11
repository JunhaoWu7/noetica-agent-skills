# Stage 5 — Go public and announce

## Launch order

1. Datasets public (gated ones open for requests).
2. Code repository public; release tag; images public.
3. Project page live.
4. arXiv version with final links (or a replacement version if links were added later).
5. Announcements.

After each step, open every link from a logged-out browser and from another network.

## Announcement content

Write one master summary from the paper, then adapt it per platform. Every number and claim must
appear in the paper. Results added after the paper are attributed to where they were published
(for example "on the leaderboard" or "in the model card"); tell the author where those numbers
differ from the paper.

- X/Twitter: a main post with the hook and media, details and links in replies (see platform
  constraints below).
- Xiaohongshu: cover image with a short headline, 3–6 image carousel (teaser, pipeline, results
  chart, qualitative examples), plain-language body, hashtags for the field.
- WeChat moments and group chats: two or three short sentences and the links.
- WeChat article / Zhihu: longer structured write-up — motivation, method, results with tables
  as images, findings, limitations, resources, citation.
- Hugging Face Papers and community lists: use the discovery and submission workflow below.
- Optional: short demo video or GIF, poster, slide deck, mailing lists, lab website news.

## Community directories and GitHub awesome lists

Treat relevant community listings as a promotion channel alongside social posts. For a full
launch, proactively prepare a shortlist; for a focused listing request, work from the existing
public paper, code, data, and project page.

### Find useful destinations and check existing coverage

- Search across the work's research topic, task, evaluation setting, and implementation community.
  For a benchmark, this can include domain-specific paper lists, benchmark catalogs, and agent
  evaluation or harness lists. Prefer reader fit, substantive maintenance, and a clear contribution
  route. Record current stars as an audience proxy, not a quality score or a promise of traffic.
- Inspect the live repository, its contribution instructions, and recent changes. Search the full
  title, acronym, arXiv ID, and official URLs in the README, source catalog, and existing issues/PRs.
  Check identifiers to distinguish similarly named work. Search-engine snippets alone do not
  establish whether a project is listed.
- Return a short ranked table: destination/link, why it fits, maintenance evidence, submission
  route, and existing listing or pending request. Skip duplicate submissions; suggest corrections
  to an existing entry only when needed. A paper page being indexed does not establish that it has
  been selected for a platform's daily or featured feed.

### Prepare and submit in each repository's format

- A request to find channels authorizes research and drafts. A request to submit to the agreed
  destinations authorizes the batch: prepare, validate, fork, push, and open the requested PRs
  without asking again for each one. Existing authorization still applies after routine fixes.
- Read `CONTRIBUTING`, repository instructions, issue/PR templates, and neighboring entries.
  Adapt the category and explanation to the actual contribution: generating a simulation is
  different from controlling a robot; a benchmark is different from a reconstruction method.
  Keep publication dates, metric meanings, and reported results attached to their primary sources.
- Add one concise entry per destination. Disclose the submitter's authorship or affiliation in
  the PR body. Use official paper, repository, dataset, and project links as the format permits;
  explain access restrictions when the entry could otherwise imply unrestricted data availability.
- If the list is generated, edit its JSON/YAML source, run its documented generator and checks,
  and include the required generated files. Keep unrelated entries and metadata out of the diff.
  Preserve existing encoding and line endings; verify that a small addition has not rewritten
  the whole file. Do not copy private project files into a submission checkout.
- Verify links, uniqueness, placement, and the actual diff. Run the repository's relevant checks.
  If a check fails on unrelated existing content, reproduce it on the unchanged base and describe
  both results in the PR; do not claim a clean pass or weaken the validator to obtain one.
- Use a separate contribution branch per destination and the upstream's correct base branch.
  For multiline descriptions, use structured API input or a UTF-8 body file. Before retrying a
  failed create call, check whether the fork, branch, or PR was already created.

### Verify delivery and follow up

- Keep a lightweight submission record with destination, category, issue/PR URL, submitted commit,
  validation result, state, and last-checked time. Read back the remote PR to confirm its head,
  body, and files match the intended submission. Report links and any unresolved limitations.
- When asked for progress, check comments, reviews, inline requests, checks, and merge state for
  every submitted destination, including directory issues. Distinguish pending, changes requested,
  merged, and closed without acceptance. Automated labels and notification emails are not human
  reviews; a successful merge is stronger evidence than an acknowledgement. For directory issues,
  confirm the actual catalog entry when claiming inclusion.
- Handle requested corrections within the authorized submission scope. A rejected or out-of-scope
  submission should be reported without repeated reposting or pressure. Perform later checks on
  request or through an explicitly requested monitoring schedule; do not promise unattended follow-up
  unless it has actually been arranged.

## Writing the copy

- Open by saying plainly what the work is and what question it answers, in one sentence a reader
  outside the field would understand; metaphors and slogans come after the reader knows what was
  built. Use a metaphor tied to the project name at most once, and only where it reads
  naturally.
- Keep the core message to three beats the reader can repeat: the problem, how it is tested, the
  headline result. Every platform version carries the same three beats.
- Long-form posts put the setting (data size, environments, metric) next to key numbers.
  Short posts keep every number faithful but describe the setting in plain words; do not pack
  task counts, source counts, and sub-metrics into the opening.
- Compare method families only with numbers the paper supports, without judgmental words
  ("crushes", "far ahead"). Researchers of those methods are part of the audience.
- Titles and hooks may be playful but must not overclaim ("defeats every model" when the best
  model scores well). Check each hook against the numbers, including whether a model really is
  "past halfway" or "best".
- English copy should read like a native post, not a translation; drop Chinese-style emoji
  density. Chinese copy should avoid both stiff summary tone and forced slang: no parallel
  "▪️ heading: …" bullets or ornate set phrases; tell it the way a researcher would explain it to
  a friend.
- Use few emoji: one icon per section heading is enough.
- Deliver copy as plain text ready to paste, without Markdown markers or extra commentary.
- When the author says "condense", compress the existing text: keep the structure and every
  point, remove repetition, merge sentences. Ask before dropping a point.

## Images and video

- Render key paper figures from the vector PDFs at about 4000 px on the long side. Capture page
  screenshots at 2–4× device scale (lift any canvas pixel-ratio cap only locally), hide sticky
  headers, use the page's freeze mode, and deliver a short manifest that says what each file is.
- To fit a 16:9 image into 3:4 or 4:3 without cropping content, scale the whole image to fit and
  fill the empty space with the same image enlarged, blurred, and darkened; blur 3:4 backgrounds
  more so enlarged titles are no longer readable.
- Platforms use a video's first frame as its thumbnail. If the video opens on black, insert about
  one second of the cover, fade to the original opening, pad the audio with the same length of
  silence, and verify the audio offset by waveform cross-correlation and a mid-video frame check.
- When picking a cover frame from a video, inspect neighboring frames and avoid frames where
  captions or transitions are still animating; offer the author a few candidates.
- Before re-editing a promotional video, describe its current narrative, then write a cut script
  with timestamps, shot content, caption text, and music intensity per section. When results
  change after the video was made, give an incremental list of shots and captions to update
  instead of a new script.
- When rendering or transcoding on a machine the author is using, run at low priority (children
  inherit it), open one browser at a time and close it after each batch, reduce scale for very
  long screenshots, and use the GPU's hardware encoder.

## Platform constraints

- X/Twitter: free accounts get 280 characters per post; CJK characters and emoji count as 2,
  every URL counts as 23. Links in the main post reduce its reach, so put the hook and the core
  message in the main post with media, and the links (and any extra detail) in a reply. "1/" post
  numbering is optional; a thread is formed by replying to your own post. Paid accounts can post
  long text but the feed folds it after the first lines, so the opening still decides.
- Xiaohongshu: titles are limited to 20 characters. Notes accept only images and video, not files.
  Links in the body are not clickable and external-link promotion may reduce distribution. End
  the body with the arXiv id and short addresses without `https://` as the author prefers, and
  put the full addresses (or QR codes) in the last image.

## Rules

- Respect venue policies during review. Read the venue's current policy: many allow arXiv and
  project pages but forbid mentioning the submission. Never name the venue in posts, videos, or
  page text while the work is under review.
- Credit data sources and licenses as the paper does.
- Get the author's approval for public posts or submissions; an explicit batch submission
  instruction supplies that approval for the agreed destinations. Schedule social posts at times
  the target audience is active (an evening slot in China overlaps the US East Coast morning).
- Track questions and issues after launch and answer them from the paper.
