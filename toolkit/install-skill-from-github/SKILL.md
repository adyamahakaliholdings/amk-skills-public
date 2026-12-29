---
name: "install-skill-from-github"
description: "Use when the user asks to install, add, or find a skill from GitHub (e.g. impeccable, ponytail, design skills) — locate the repo, read its SKILL.md, and get it enabled in their account."
---

# Install a skill from GitHub

Done repeatedly (impeccable, ponytail, design-taste, frontend-design-anchors, web-design-guidelines, ux/ux-designer/ux-heuristics). Same steps every time; don't re-derive them.

## 1. Check it isn't already enabled
Scan the available-skills list in context first. If the name is there, say so and offer `/name` — don't reinstall. (impeccable was already installed when asked.)

## 2. Find the repo
- Load `mcp__github__search_repositories` via ToolSearch and search `<name> skill`. If the user gave a URL or owner/repo, skip the search.
- For "find me good X skills": WebSearch `claude skill SKILL.md github <topic>` (extended), filter for his use (artifacts, dashboards, ERP UIs, business ops — not marketing sites), and present 3–6 with one line each on why it fits and the install command. Prefer repos with real SKILL.md content over wrappers.

## 3. Read the skill
- `mcp__github__get_file_contents` on the repo root, then the `skills/<name>/SKILL.md` (or root `SKILL.md`). Note any supporting files (references/, scripts/) the skill depends on.
- Skim for anything that would conflict with his existing skills or ask for elevated permissions; flag it in one line.

## 4. Install
**Single-file skill (SKILL.md only):** call `propose_skills` with kind `new`, the full SKILL.md body, and a description that says when to use it. The card lets him save in one tap.

**Multi-file skill (has references/, assets/, scripts/):** zip the skill folder in the workspace (`skill-name/SKILL.md` + supporting files), then upload through Claude in Chrome: claude.ai Settings → Skills → Add skill → Upload skill → pick the zip → Upload. Wait for the security scan, confirm it shows in the Skills list, close the tab.

## 5. Confirm
One line per skill: name, slash command, and that it's active next session. If a local Claude Code install was what he meant, give the one-liner (`npx skills add owner/repo` or the repo's own init command) instead.