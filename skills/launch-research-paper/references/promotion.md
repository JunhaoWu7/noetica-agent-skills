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
- Hugging Face Papers and community lists: submit the arXiv id, link the dataset and code.
- Optional: short demo video or GIF, poster, slide deck, mailing lists, lab website news.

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
- Get the author's approval on every post before publishing; schedule posts at times the target
  audience is active (an evening slot in China overlaps the US East Coast morning).
- Track questions and issues after launch and answer them from the paper.
