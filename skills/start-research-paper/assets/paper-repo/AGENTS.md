# Paper collaboration

Before editing this manuscript, read `notes/WRITING_GUIDE.md` for the verified {{VENUE}} submission requirements and the current state of the idea.
Keep the official style and bibliography-style files ({{STYLE_FILES}}) unchanged. Do not invent results, citations, supported configurations, or contribution claims.
Explain changes in concise Chinese. Display LaTeX examples in `text` code fences because this client's `latex` fences render incorrectly.
Synchronize with Overleaf before editing and preserve concurrent changes. Never commit credentials or compiled artifacts.

## Submission constraints ({{VENUE}})

{{SUBMISSION_CONSTRAINTS}}

## Repository organization

- Do not scatter files throughout the repository or add miscellaneous files to its root.
- Put manuscript sections in `sec/`, figures in `figures/`, table sources in `tables/`, and writing/research/planning notes in `notes/`.
- Keep the root limited to compilation entry points, shared settings, official style files, the bibliography, and repository guidance/configuration.
- Keep plotting scripts and experiment code in the code repository ({{CODE_REPO}}); copy only approved final figure assets here.
- Update an existing relevant document instead of creating redundant notes. Keep scratch scripts and compiled artifacts out of tracked files: use the git-ignored `_build/` directory inside this clone.
- When the title changes, update the running head in `main.tex` in the same edit and check page 2 with `bash notes/pdfbuild.sh`.

## Workspace and temporary files

- The paper workspace is this clone only (on the server: `{{CLONE_PATH}}`). Do not put paper-related files anywhere else on the server (home directory, tool directories, `/tmp`, data disks).
- Scratch files, compile output and downloaded templates go in `_build/` (git-ignored). Reusable helper scripts the paper needs are tracked under `notes/`; do not leave them in other directories.
- If something genuinely has to live outside the clone (a local-machine temp directory, an `scp` staging file, a Docker build directory), create it under a uniquely named temporary directory and delete it before finishing the task, including after a failed attempt. Run Docker with `--rm`.
- Delete only what you created in this session. Never touch other people's files, even when they sit in the same directory. List the target and confirm it is yours before deleting.
- After cleanup, list the locations you used and confirm nothing is left; tell the user about anything you could not remove.
- The workspace extends beyond this repository only when interacting with the code repository. Work in that repository's own directory and follow its rules; copy only approved final assets into `figures/` or `tables/` here, and never put code or its outputs into this clone.
- `_build/` exists only locally. Overleaf (this repository) is the source of truth; do not keep anything there that must survive.

## Overleaf synchronization

- The user edits on the Overleaf website. Local files do not update automatically.
- Before editing, inspect local changes, fetch the Overleaf remote, and integrate its latest commits. Preserve uncommitted work; never discard it to make a pull succeed.
- After preparing local commits, fetch again before pushing to catch edits made on the website during this work. Integrate new remote commits and recheck affected files before a normal push.
- Never force-push, reset away user edits, or resolve conflicts by blindly choosing one entire version. If the intended wording cannot be reconciled safely, ask about that specific conflict.
- If synchronization fails, report that explicitly; do not claim the website is updated.
