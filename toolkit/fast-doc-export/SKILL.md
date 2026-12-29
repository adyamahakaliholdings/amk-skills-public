---
name: "fast-doc-export"
description: "Export Claude Docs tabs (like a game blueprint) to markdown files in a repo quickly, without pasting base64 through the model."
---

# Fast Claude Docs export

The slow way is to copy the export tool's base64 output through the Write tool. The model has to write out every character, which takes minutes per tab. The fast way never puts the bytes through the model.

## Steps
1. Read the doc (`read` with `ref {object: project, id}`) to get every tab's id, name and order. Sort the tabs by their order string and number them 00, 01, … Use the name in kebab-case as the slug.
2. Split the tabs into groups of about 5–7, one background agent per group, running in parallel. Each agent writes only its own files and never runs git.
3. In each agent, for each tab:
   - Call `mcp__Claude_Docs__export(container, file=<tab id>, format="markdown")`.
   - Small results come back inline but are also stored in the session's transcript log under `~/.claude/projects/`. Large results are saved to a file named in the result.
   - Pull the base64 out of that log or file with a short Python or jq script, then run `base64 -d` straight into `docs/blueprint/<NN>-<slug>.md`.
   - Check that the file size equals the byte count the export reported. Never truncate.
4. When all agents finish, the coordinator writes `docs/blueprint/README.md` with:
   - the export date;
   - the live doc link, as the source of truth;
   - a table of the files and tab names.

   Then it commits once and pushes.

## Timing
About 1 minute for 6 tabs per agent, compared with about 5 minutes per tab the slow way.