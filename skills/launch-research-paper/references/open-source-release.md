# Stage 4 — Release code, data, and containers (private first)

Testing the release (equivalence, smoke tests, backends) is in `release-verification.md`.

## Decide what goes where

| Artifact | Home | Notes |
|---|---|---|
| Benchmark runner, evaluator, checkers, adapters, analysis tools, docs, leaderboard | GitHub repository | Code only; no data, no outputs |
| Task inputs, annotations, splits, dataset card | Hugging Face dataset(s) | Split repositories by access level |
| Runtime images | GitHub Container Registry or Docker Hub | Only software you may redistribute |
| Project page | Static site (GitHub Pages or custom domain) | See `project-page.md` |

Usually do not release: model or agent outputs unless the author wants them, internal results
branches, experiment scripts, configurations the paper does not describe, and logs.

## The repository must not contradict the paper

- Default configurations equal the paper's main setting (harness versions, effort, budgets,
  context limits). Defaults must never drift from the paper.
- Extra tool options the author approves (a short test budget, an optional scoring backend) may
  ship if they are opt-in, mark their outputs as non-default, write to separate result
  directories, and state what they may and may not be compared with. They never replace the
  paper baseline.
- Numbers on the leaderboard, metric definitions and weights, task counts, splits, source counts,
  and method lists match the paper. Produce a list of every item that was changed to match.
- If a paper-specified setting does not work technically, report it privately to the author;
  do not document the discrepancy in the public repository without approval.

## Remove internal identity from the public copy

- Hide internal version strings (scorer revisions, annotation revisions) behind neutral names
  such as "evaluator v1.0". Rename consistently in code and data; changing only one side breaks
  format checks.
- If integrity hashes or provenance fingerprints are not wanted in public, remove those fields and
  their checks in the public copy only; keep real scoring computation, thresholds, and necessary
  format checks. Keep the internal frozen package unchanged.
- After every such change, run the equivalence test in `release-verification.md`.
- Audit that numeric constants in the code did not change (an AST pass over all source files is
  cheap).
- Check git history, all refs, release assets, and LFS objects for data that must not be public.
  If any exists, publish from a fresh history.

## Data licenses and distribution routes

- Determine the license of each file from its source dataset, not per task: a task's photo and
  its annotations can come from different datasets with different terms.
- Classify files before choosing a route: raw upstream material, pixels or geometry computed from
  it, and annotations that stand on their own. Check whether annotations or parameters embed
  either of the first two.
- Then read what the upstream terms allow: who may give which files to whom. Typical routes:
  - openly licensed sources (for example CC BY 4.0): public;
  - non-commercial sources: public with the non-commercial terms stated;
  - sources that forbid redistribution: release only your own annotations and generation
    parameters, let users download the raw data from the official source, and generate the
    derived files locally with a public command. Use gated access only if the upstream terms
    actually permit redistribution to approved users.
- Hugging Face gating applies to a whole dataset repository; if you gate, split public and gated
  content into separate repositories, use manual approval with a checkbox for the upstream terms,
  and state in the split files which tasks live where.
- Shared files that mix tasks from several sources must be filtered per tier; strip internal
  provenance (paths, authors' notes) while keeping every field the scorer reads.

## Trim the public repository

- List every file under `docs/` and every top-level script, and ask for each one whether an
  external user needs it to run, extend, or cite the benchmark. Delete development notes,
  internal design discussions, demo or gallery scripts, and scoring variants nobody needs. Do this
  before launch; every later deletion costs another history rewrite.
- Trace calls before deleting old code. Follow each public command through registries,
  inheritance, workers loaded by file name, configs, and packaged resources; a module with no
  importer in the static graph may be a subprocess entry point, and a current class may inherit
  from an old one. After trimming, import every kept module and run the public preparation and
  scoring commands.
- Keep docs short and factual: one place per fact, no defensive explanations, no notes about how
  a value was chosen. Model-specific settings belong in one configuration table, not in extra
  paragraphs.
- Check how the README and dataset card render on their own platforms: link rows on one line,
  heading levels, readable leaderboard tables. The first screen shows the main ranking and one
  link to details; per-setting results and analysis go to the interactive page; the quick start
  keeps commands that run as written.
- Scan free-text fields in data, not only code: notes, descriptions, and comments inside JSON
  often carry internal version labels, tool names, or draft history. List the JSON field paths
  you are allowed to change, then assert the key sets, structure, and every other value are
  unchanged. "Non-string values unchanged" is not enough: keys, task ids, enums, and relative
  file paths are strings that loaders read. Migrate functional fields separately and test their
  readers and writers. Update manifests (sizes, checksums) and rescore a few tasks.
- When a delegate is interrupted, inspect its uncommitted changes before continuing; for code,
  an AST comparison shows whether edits touched only comments and docstrings.

## Containers

- Push images only for software you may redistribute. For runtimes whose license forbids
  redistribution, publish a Dockerfile that reproduces the frozen environment (pinned base, pinned
  package versions) and let users build it. Prefer reproducing the exact experimental
  environment over switching to a different official base image.
- Tag images with the public version names, not internal ones. Push privately first.
- Use one tag convention for every variant (`<version>-<harness>`), and build every variant with
  the same build script. Image labels and metadata are public too; give them neutral names.
- Name helper images shared by several runtimes (network proxies, sidecars) as independent
  components, not under one runtime's namespace. After moving them, confirm from real launch
  records that the expected image ran and its network or isolation policy took effect.
- Check each Docker build context from a clean checkout. A whitelist `.dockerignore` can block
  files that exist in the repository. For every Dockerfile, list inputs that ship with the repo,
  inputs a build script generates first, and inputs from an earlier stage, and confirm each
  reaches the context. In the finished image, start the CLI as the default user and read the
  license files; this catches permission problems and missing packages.
- If the Docker daemon cannot reach the registry, `docker save` the image and push the tarball
  with a registry client such as `crane` through a per-command proxy, then assemble the
  multi-platform index explicitly. The pushed config digest may differ from the local image id
  (snapshotter differences); verify layers, environment, and entrypoint instead.
- Registry visibility is often settable only in the web interface. After flipping it, confirm
  anonymous access by requesting a pull token without credentials and listing the tags.

## Upload scripts

- Report success only after the call actually returned without error; a retry loop that prints
  "uploaded" after exhausting its attempts hides failures. Raise when all attempts fail.
- After every upload, list the remote files and compare them with the local tree (count and
  names). Library APIs change between versions (for example, a bulk-upload helper may not exist
  in the installed version), so check the method exists before a long run.
- Renaming a repository keeps its visibility, but every reference to the old id in code, dataset
  cards, and docs must be updated in the same release. After a rename, check the actual push URL
  of every development clone before pushing, and check the target branch's commit after.

## Public history

- Publish code, page, and dataset each as a single clean commit with a neutral author identity
  (for example a team name with a no-reply address). Keep the full development history in a
  separate private archive repository.
- Build the clean commit from the final private tree with `git commit-tree <tree>` and prove
  `git diff --stat <private> <clean>` is empty; a file list can match while contents, executable
  bits, or symlinks differ. `commit-tree` also avoids picking up untracked files in a shared
  worktree. Confirm the published branch has only the expected root commit.
- Small fixes after launch go in as normal commits with neutral messages ("Update leaderboard:
  …"), never describing the process. When the author asks to clean history, squash again the same
  way, keep a dated local archive branch (not pushed), and for Hugging Face use the hub's history
  squash API. Compare the file list before and after.
- After rewriting history, tell every collaborator who shares the repository or worktree to
  reset to the new commit.
- Pushing commits that touch CI workflow files requires a token with workflow scope; SSH avoids
  the issue.

## Credentials and network

- Keep tokens in runtime files (mode 600) on the machine that uses them; share the path, never the
  value; delete them after use; recommend rotating tokens that appeared in chat.
- If a host cannot reach a registry or hub, do not change global proxy settings. Start a separate
  local proxy instance on its own port, probe nodes for the target host, and expose it to the
  remote machine through an SSH reverse tunnel used only via per-command `HTTPS_PROXY`. Use
  resumable uploads; the tunnel depends on the local machine staying online.

## Gate checklist

- [ ] Repository, datasets, and images exist privately and match the paper.
- [ ] Equivalence report and smoke matrix from `release-verification.md` complete.
- [ ] Per-asset license table and dataset cards written; every file class has a distribution
      route the upstream terms allow.
- [ ] Scans clean: no internal paths, hosts, tokens, internal version strings, or restricted data,
      including history.
