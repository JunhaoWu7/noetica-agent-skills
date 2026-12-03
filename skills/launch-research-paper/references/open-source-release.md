# Stage 2 — Public artifacts

Each section says when it applies. A work releases only what it has; skipping a section is normal,
half-releasing an artifact is not.

## Any work: the repository must match the paper

- Default configurations equal the paper's main setting (hyperparameters, versions, budgets,
  limits). Defaults must never drift from the paper.
- Extra options the author approves (a shorter test budget, an optional backend) may ship if they
  are opt-in, mark their outputs as non-default, write to separate output directories, and state
  what they may and may not be compared with. They never replace the paper baseline.
- Reported numbers, metric definitions and weights, item counts, splits, source counts, and method
  lists match the paper. Produce a list of every item that was changed to match.
- If a paper-specified setting does not work technically, report it privately to the author; do not
  document the discrepancy in the public repository without approval.

## Where artifacts live

| Artifact | Home | Notes |
|---|---|---|
| Code | GitHub repository | Code only; no data, no outputs |
| Model weights and model card | A model hub (for example Hugging Face) | One repository per released model |
| Data, annotations, splits, dataset card | A dataset hub | Split repositories by access level |
| Containers | GitHub Container Registry or Docker Hub | Only software you may redistribute |
| Project page | Static site (GitHub Pages or custom domain) | See `project-page.md` |

Usually do not release: raw outputs of the method unless the author wants them, internal results
branches, experiment scripts, configurations the paper does not describe, and logs.

## If the work ships code

- Hide internal version strings (code revisions, annotation revisions) behind neutral names such as
  "v1.0". Rename consistently in code and data; changing only one side breaks format checks.
- If integrity hashes or provenance fingerprints are not wanted in public, remove those fields and
  their checks in the public copy only; keep real computation, thresholds, and necessary format
  checks. Keep the internal frozen package unchanged.
- After every such change, prove the outputs did not change, using the criteria in
  `pre-publish-checks.md`.
- Audit that numeric constants in the code did not change (an AST pass over all source files is
  cheap).
- List every file under `docs/` and every top-level script, and ask for each one whether an external
  user needs it to run, extend, or cite the work. Delete development notes, internal design
  discussions, demo or gallery scripts, and variants nobody needs. Do this before launch; every
  later deletion costs another history rewrite.
- Trace calls before deleting old code. Follow each public command through registries, inheritance,
  workers loaded by file name, configs, and packaged resources; a module with no importer may be a
  subprocess entry point, and a current class may inherit from an old one. After trimming, import
  every kept module and run every public command once.
- Keep docs short and factual: one place per fact, no defensive explanations, no notes about how a
  value was chosen. Per-variant settings belong in one configuration table, not in extra paragraphs.
- Check how the README and any card render on their own platform: link rows on one line, heading
  levels, readable tables. The first screen shows the main result and one link to details; the quick
  start keeps commands that run as written.
- Scan free-text fields in data, not only code: notes, descriptions, and comments inside JSON often
  carry internal version labels, tool names, or draft history. List the field paths you are allowed
  to change, then assert the key sets, structure, and every other value are unchanged. "Non-string
  values unchanged" is not enough: keys, ids, enums, and relative file paths are strings that code
  reads. Migrate functional fields separately and test their readers and writers. Update manifests
  (sizes, checksums) and rerun a few items.
- When a delegate is interrupted, inspect its uncommitted changes before continuing; for code, an
  AST comparison shows whether edits touched only comments and docstrings.

## If the work ships model weights

- Use a widely supported format (for example `safetensors`), state the license, which may be
  constrained by the base model or the training data, and pin the code commit the weights belong to.
- Model card: intended use, training data, results copied from the paper, limitations, citation.

## If the work ships data, especially data from other sources

- Determine the license of each file from its source dataset, not per item: one item can combine
  files with different terms.
- Classify files before choosing a route: raw upstream material, files computed from it, and
  annotations that stand on their own. Check whether annotations or parameters embed either of the
  first two.
- Then read what the upstream terms allow: who may give which files to whom. Typical routes:
  - openly licensed sources: public;
  - non-commercial sources: public with the non-commercial terms stated;
  - sources that forbid redistribution: release only your own annotations and parameters, let users
    obtain the raw data from the official source, and compute derived files locally with a public
    command. Use gated access only if the terms actually permit redistribution to approved users.
- Hub gating applies to a whole repository; if you gate, split public and gated content into
  separate repositories, use manual approval with a checkbox for the upstream terms, and state in
  the split files which items live where.
- Shared files that mix items from several sources must be filtered per tier; strip internal
  provenance (paths, authors' notes) while keeping every field the code reads.

## If the work ships containers

- Push images only for software you may redistribute. For runtimes whose license forbids
  redistribution, publish a Dockerfile that reproduces the frozen environment (pinned base, pinned
  package versions) and let users build it. Prefer reproducing the exact experimental environment
  over switching to a different official base image.
- Tag images with the public version names, not internal ones. Push privately first.
- Use one tag convention for every variant (`<version>-<variant>`), and build every variant with the
  same build script. Image labels and metadata are public too; give them neutral names.
- Name helper images shared by several runtimes (proxies, sidecars) as independent components, not
  under one runtime's namespace. After moving them, confirm from real launch records that the
  expected image ran and its network or isolation policy took effect.
- Check each Docker build context from a clean checkout. A whitelist `.dockerignore` can block files
  that exist in the repository. For every Dockerfile, list inputs that ship with the repo, inputs a
  build script generates first, and inputs from an earlier stage, and confirm each reaches the
  context. In the finished image, start the program as the default user and read the license files;
  this catches permission problems and missing packages.
- If the Docker daemon cannot reach the registry, save the image and push the tarball with a
  registry client (for example `crane`) through a per-command proxy, then assemble the
  multi-platform index explicitly. The pushed config digest may differ from the local image id
  (snapshotter differences); verify layers, environment, and entrypoint instead.
- Registry visibility is often settable only in the web interface. After flipping it, confirm
  anonymous access by requesting a pull token without credentials and listing the tags.

## Uploading

- Report success only after the call returned without error; a retry loop that prints "uploaded"
  after exhausting its attempts hides failures. Raise when all attempts fail.
- After every upload, list the remote files and compare them with the local tree (count and names).
  Library APIs change between versions (a bulk-upload helper may not exist in the installed
  version), so check the method exists before a long run.
- Renaming a repository keeps its visibility, but every reference to the old id in code, cards, and
  docs must be updated in the same release. After a rename, check the actual push URL of every
  development clone before pushing, and check the target branch's commit after.

## Public history

- Publish code, page, models, and data each as a single clean commit with a neutral author identity
  (for example a team name with a no-reply address). Keep the full development history in a separate
  private archive repository.
- Build the clean commit from the final private tree with `git commit-tree <tree>` and prove
  `git diff --stat <private> <clean>` is empty; a file list can match while contents, executable
  bits, or symlinks differ. `commit-tree` also avoids picking up untracked files in a shared
  worktree. Confirm the published branch has only the expected root commit.
- Small fixes after launch go in as normal commits with neutral messages ("Update results: …"),
  never describing the process. When the author asks to clean history, squash again the same way,
  keep a dated local archive branch (not pushed), and use the hub's history-squash API where a host
  offers one. Compare the file list before and after.
- After rewriting history, tell every collaborator who shares the repository or worktree to reset to
  the new commit.
- Pushing commits that touch CI workflow files requires a token with workflow scope; SSH avoids the
  issue.
- Check git history, all refs, release assets, and LFS objects for data that must not be public. If
  any exists, publish from a fresh history.

## Credentials and network

- Keep tokens in runtime files (mode 600) on the machine that uses them; share the path, never the
  value; delete them after use; recommend rotating tokens that appeared in chat.
- If a host cannot reach a registry or hub, do not change global proxy settings. Start a separate
  local proxy instance on its own port, probe nodes for the target host, and expose it to the remote
  machine through an SSH reverse tunnel used only via per-command `HTTPS_PROXY`. Use resumable
  uploads; the tunnel depends on the local machine staying online.

## Gate checklist

- [ ] Every artifact that exists is published privately and matches the paper; anything not
      released is a stated decision, not an omission.
- [ ] Checks in `pre-publish-checks.md` complete.
- [ ] Per-asset license table and cards written where data or weights are released.
- [ ] Scans clean: no internal paths, hosts, tokens, internal version strings, or restricted data,
      including history.
