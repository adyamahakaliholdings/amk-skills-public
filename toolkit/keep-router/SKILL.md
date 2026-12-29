---
name: keep-router
description: Keeps the model router rule and the second brain/the notes vault and carry-on and Muse rules in every Orca bot's SOUL.md on the Pi, Mac and Windows PC. Use when a bot is added, the rule changes, or the daily check reports something.
---
Run `python3 skills/keep-router/ensure.py` from the bot home. It adds the rules from `rule.md` (model router), `brain.md` (second brain and the notes vault), `carryon.md` (do the whole job without asking again) and `muse.md` (Muse credits for pictures and video, subscription for thinking) where missing and saves the old file in `~/.orca/soul-before-router` on that computer. It never rewrites a rule that is already there; `incomplete` means the bot's own version lacks the model or effort part, so ask the owner. Exit 1 means all fine.
