# Paper link

This repository holds the code, experiment configs, plotting scripts and numeric result snapshots
for the paper "{{WORKING_TITLE}}" ({{VENUE}}).

- Paper clone (Overleaf git): `{{CLONE_PATH}}` on the server. It holds manuscript sources only.
- Plotting scripts live in `{{FIGURE_SCRIPTS_DIR}}` with a README that indexes each paper figure and
  the snapshot it reads. Generate and inspect figures here; copy only approved final files into the
  paper clone's `figures/` or `tables/`.
- Every number in the paper must trace to a committed snapshot in this repository.
- Never commit datasets, model weights, credentials, `.env` files or unpublished results. Keep
  run outputs in ignored directories.
- While the paper is under double-blind review, keep README bylines and public metadata anonymous.
- Scratch files stay inside this repository's ignored directories; anything created elsewhere is
  deleted before finishing. Delete only what you created.
