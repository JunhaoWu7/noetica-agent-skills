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
appear in the paper; quote the setting (benchmark size, simulators, metric) next to each number.

- X/Twitter thread (5–8 posts): hook with the problem and one striking figure → what we built →
  headline result with the key number → one surprising finding → ablation or analysis insight →
  limitations or open problems → links (paper, code, data, page) → thanks and co-author handles
  the authors approve.
- Xiaohongshu: cover image with a short headline, 3–6 image carousel (teaser, pipeline, results
  chart, qualitative examples), plain-language body, hashtags for the field.
- WeChat article / Zhihu: longer structured write-up — motivation, method, results with tables
  as images, findings, limitations, resources, citation.
- Hugging Face Papers and community lists: submit the arXiv id, link the dataset and code.
- Optional: short demo video or GIF, poster, slide deck, mailing lists, lab website news.

## Writing the copy

- Open by saying plainly what the work is and what question it answers; metaphors and slogans
  come after the reader knows what was built. Use a metaphor tied to the project name at most
  once, and only where it reads naturally.
- Keep the core message to three beats the reader can repeat: the problem, how it is tested, the
  headline result. Every platform version carries the same three beats.
- Do not disparage baselines or other method families ("far ahead of X", "N× better than Y").
  Researchers of those methods are part of the audience. Say that both families were evaluated
  and state the result neutrally.
- Titles and hooks may be playful but must not overclaim ("defeats every model" when the best
  model scores well). Check each hook against the numbers.
- Before calling a model "past halfway" or "best", check its exact score in the published table.
- English copy should read like a native post, not a translation; drop Chinese-style emoji
  density. Chinese copy should avoid both stiff, machine-like phrasing and forced slang.
- Use few emoji: one icon per section heading is enough.
- Prepare high-resolution images of key paper figures by rendering the vector PDFs (about 4000 px
  on the long side), and crop them per platform (3:4 for Xiaohongshu, 16:9 or 1:1 for X).

## Platform constraints

- X/Twitter: free accounts get 280 characters per post; CJK characters and emoji count as 2,
  every URL counts as 23. Links in the main post reduce its reach, so put the hook and the core
  message in the main post with media, and the links (and any extra detail) in a reply. "1/" post
  numbering is optional; a thread is formed by replying to your own post. Paid accounts can post
  long text but the feed folds it after the first lines, so the opening still decides.
- Xiaohongshu: titles are limited to 20 characters. Notes accept only images and video, not files.
  Links in the body are not clickable and external-link promotion may reduce distribution, so
  write identifiers as text ("arXiv 2xxx.xxxxx") and put the full addresses in the last image.
- Video: before re-editing a promotional video, describe its current narrative, then write a cut
  script with timestamps, shot content, caption text, and music intensity per section. When
  results change after the video was made, give an incremental list of shots and captions to
  update instead of a new script.

## Rules

- Respect venue policies during review. Read the venue's current policy: many allow arXiv and
  project pages but forbid mentioning the submission. Never name the venue in posts, videos, or
  page text while the work is under review.
- Credit data sources and licenses as the paper does.
- Get the author's approval on every post before publishing; schedule posts at times the target
  audience is active (an evening slot in China overlaps the US East Coast morning).
- Track questions and issues after launch and answer them from the paper.
