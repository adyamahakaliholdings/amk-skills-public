---
name: mac-save
description: Save edited notes and lists in the Mac's work folder to the private GitHub, after checking them for passwords and keys. Run it in every morning check.
---

# Mac save

Use this only after the owner has approved saving the Mac's edited files to their private GitHub. Check for passwords or keys first. Unsaved edits can block a daily sync.

Run: `bash skills/mac-save/run.sh`

- It saves only files git already tracks that end in .md, .csv, .json, .jsonl or .txt. It never saves anything under `.claude/`, code, or new files. It lists those as LEFT.
- It stops without saving if an added line looks like a password or key. Read the file names it gives, never print the value, and tell my owner.
- If GitHub has newer work that clashes, it saves the commit on the Mac, undoes the merge, and says CLASH. Tell my owner.
- No force push, no reset, no stash.

Say one line when it saved something. Say nothing when there was nothing to save.
