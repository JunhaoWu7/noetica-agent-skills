# Stage 1 — Clone and verify the template

## Clone

The Overleaf git URL is `https://git.overleaf.com/<project-id>`. On the server, reuse the credential
helper that the other paper clones use. Inspect an existing clone's `.git/config`; never print the
token.

```bash
cd ~/overleaf-paper
git -c credential.helper= -c credential.helper=<helper-path> clone https://git.overleaf.com/<id> <Dir>
cd <Dir>
git config credential.helper "" && git config --add credential.helper <helper-path>
git log --oneline | head; git status -sb
```

If the remote URL in other clones has a different form (a proxy or rewritten host), copy that form.

## Verify against the official release

```bash
mkdir -p _build/template && cd _build/template
curl -sSL -o template.zip <official-zip-url> && unzip -oq template.zip
cd ../.. && bash <skill-dir>/scripts/check-paper-repo.sh . _build/template
```

The check compares every `*.sty`, `*.cls` and `*.bst` byte for byte. A difference means the website
project was not created from the official ZIP; stop and ask the author.

Read the whole official example once before restructuring. Note the package options (review,
preprint, final), the title block macros, which unnumbered statements are required and in what
order, where the appendix goes, and the page-limit wording. Quote these in the writing guide with
the source URL and the date you checked.
