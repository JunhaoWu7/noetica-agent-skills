# Inputs to collect before starting

Ask once, in one message, and record the answers in the writing guide.

| Input | Example | Notes |
|---|---|---|
| Venue and year | ICML 2027 | Determines template, page limit, required statements. |
| Official template URL | `https://media.icml.cc/Conferences/ICML2027/styles/icml2027.zip` | Use the venue site, not a mirror. |
| Author instructions URL | `https://icml.cc/Conferences/2027/AuthorInstructions` | Source for every rule in the writing guide. |
| Overleaf project URL | `https://www.overleaf.com/project/<id>` | Created by the author (Stage 0). |
| Server and paper root | `<ssh-alias>:~/overleaf-paper/` | Where all paper clones live. |
| Clone directory name | `ICML27-<ShortName>` | `<Venue><YY>-<ShortName>`, no spaces. |
| Working title | `Can AI Agents ...?` | Mark as a working title until the author confirms. |
| Project macro | `\projectname` = `<Name>` | Used in prose so renaming is one edit. |
| Code repository | existing path/URL, or "create new" | New repositories need approval and default to private. |

Do not ask for credentials. Use the credential helpers already configured on the server; if none
exists, ask the author to configure one themselves.
