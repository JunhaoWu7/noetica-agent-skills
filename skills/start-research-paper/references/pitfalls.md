# Pitfalls seen in practice

- Claiming success before checking. A `sed` replacement sent through nested `ssh` quoting silently
  did nothing, and the unchanged file was pushed. Write scripts locally, copy them over, and grep
  the result before committing.
- Guessing the cause of an anomaly. Reproduce it on the official example first; if the example
  shows it too, the toolchain is the cause, not your edit.
- Using a convenient but different engine for layout checks (see `compile-check.md`).
- Adding format rules that are not in the official instructions, for example shortening the
  running head "to be safe". Quote the source before changing format.
- Calling the font "Times New Roman". The `times` package embeds URW Nimbus Roman, which is what
  the venue expects.
- Leaving staging directories, build output or helper scripts in `/tmp`, `~/tools` or the home
  directory on either machine. Clean up before reporting and list the locations to prove it.
- Expecting a git token to create Overleaf projects. It cannot; ask the author.
- Stating server paths from memory. Run `echo ~` on the server and copy the real path.
- Reading another agent's transcript with Python on Windows: `-I` ignores `PYTHONIOENCODING`; use
  `-X utf8`.
- Running `gh` over non-interactive ssh and getting an old system binary. Old `gh` (2.4) lacks
  `--add-readme` and the `visibility` field. Use `bash -lc` and update `gh` per `code-repo.md`
  instead of working around the old version.
