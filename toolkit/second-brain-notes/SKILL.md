---
name: "Second brain notes"
description: "MANDATORY on every meaningful turn across all bots: BEFORE cross-agent work (run brain-active / brain-recent first so shelved projects are never confused for active ones), BEFORE saying any work is finished (run notes coverage), and AFTER to auto-save what the user asked for and what you learned to the notes vault and the notes librarian across Grok Bots, Claude Duet, Orca, the director bot, ChatGPT, and Muse."
---
# Second brain (notes)

Shared Git-backed Markdown vault (`<owner>/<notes-repo>`, mounted at `NOTES_VAULT=~/second-brain`) synced every 5 minutes across Mac, Windows PC, Pi, and this box for all of the user's agents (Grok Bots, Claude Duet Second Brain channel, Orca bots, the director bot, ChatGPT, Muse).

Grok Bot librarian & bridge: **the notes librarian**.

## Mandatory triggers (the user's standing rule, Dec 28 2026)
- **Before naming a project or dispatching a teammate on an unnamed ask ("our roblox game", "our app", "current project"):** run `<notes-tools>/brain-active` (and `<notes-tools>/brain-active --check <slug>` before acting on a project — exits `2` on shelved projects and names the active replacement, for example old-project replaced by new-project). Never guess a project name from old memory without checking `brain-active` / `brain-recent` first.
- **Before cross-agent/project work or saying "waiting on a file/agent":** run `<notes-tools>/brain-recent --days 3` or `<notes-tools>/brain-find <topic>`. Never ask the user or claim a doc/decision is missing without checking the notes vault first.
- **Before non-trivial repo or multi-step work:** read `workflow-contract` (`xcbz60`, your project) and follow the `Goal card loop` skill.
- **Automatic capture on every meaningful turn (so the user never copies anything manually):** ALWAYS save both:
  1. **What the user asked for:** durable requests, goals, preferences, decisions, ideas, links, or specs.
  2. **What you learned:** findings, research, root causes, fixes, PRs/SHAs, answers, or tool quirks.
  Skip only trivial chit-chat ("thanks", "ok") with nothing durable.
  Steps:
  1. Check `<notes-tools>/brain-find <topic>` first to avoid duplicating an existing note.
  2. Run `echo "<body>" | <notes-tools>/brain-add "<Title>" --project <slug> --tag <tag>` with a concise dated summary plus exact path, PR, commit SHA, or URL, and confirm `sync: pushed`.
  3. Send a quiet `SendToAgent(target_id="<notes-librarian-id>", priority=false)` to **the notes librarian** with the short note ID + 1-line summary (never use `priority=true` for passive captures; use `priority=true` only when you need a lookup or cross-agent brief back).
  4. Include the short note ID (e.g. `xcbz60`) in any handoff to Claude Duet, Orca, the director bot, or another Grok Bot.

## Before you say work is finished (coded check)
Work isn't finished until `notes coverage` exits `0`. It fails with exit `4` and names each piece of work that has no up-to-date note.

1. **Save first:** one short note for the work, with `brain-add`. Write each pull request number out, as in `shop-app#14`. "PRs 3 to 6" names only 3.
2. **Check merged pull requests:** `notes coverage --git <path to the repo> --days 7`. Run `git fetch` first.
3. **Check everything else from a list:** the check can't see chats, tasks, emails or files. Write one JSON line for each thing you finished, then run `notes coverage --work finished.jsonl`. Keep the list out of the vault and out of any repo.

   ```json
   {"id":"shop-app-logo","title":"New logo picked","finished_at":"2026-12-28T23:00:00Z","source":"chat","note":"e99afa"}
   {"id":"friend-site","title":"A friend's website","finished_at":"2026-12-28T23:00:00Z","source":"chat","skip":"not the user's project"}
   ```

4. **On exit 4:** save each gap with `brain-add` (`--supersedes <id>` when an older note covers it), put the new id in the list, and run it again until it passes.

- `finished_at` is when the work really ended. Never change it, or add `skip`, just to get a pass.
- Use `skip` only for work that must stay out of the vault: other people's projects, school, personal matters, customers and suppliers.
- A pass means that a note names the work, not that the note is good. Read your note once more.
- Files and code need a home in a private GitHub repo. The note holds the link, not the file.
- If the shell doesn't know `notes coverage`, that computer has an older notes vault. Check each piece of work with `brain-find`, and say in your report that the coded check didn't run.

## Commands (Shell, full paths so non-interactive PATH never breaks)
- `<notes-tools>/brain-active [--days N] [--json]` — live active projects + owners vs shelved projects; `--check <slug-or-text>` exits `2` on shelved projects unless `--allow-shelved` is passed.
- `<notes-tools>/brain-recent [--days N] [--project slug] [--limit N]` — recent changes (start here for current work).
- `<notes-tools>/brain-find <words...> [--project slug] [--limit N]` — search notes.
- `<notes-tools>/brain-read <id>` — read one note in full (`short_id` or `id` from `find`/`recent`).
- `echo "body" | <notes-tools>/brain-add "Title" [--kind note|contact|business] [--project slug] [--tag t]` — write, commit, and push to all devices (`kind` defaults to `note`; use `contact` for people, `business` for company facts). If duplicate reported, read that note instead of re-adding.
- Active project slugs: use the slugs from your own notes vault, for example `website` or `shop-app`.
- Standard tags: `decision`, `handoff`, `spec`, `bugfix`, `learning`, `research`, `status`.
- Media: pass `--media-url <https link> --media-kind video` to `brain-add` (files live in object storage, not git).

## Hard rules
- **Never** read or edit the vault with raw `cat`, `rg`, `grep`, or `git`; only `brain-*` / `notes` commands enforce privacy.
- **Never** dump raw chat transcripts or save work files to Crosswalk (Crosswalk is only for messages/tasks; durable code lives in private GitHub repos, durable context lives in the notes vault).
- **Privacy locks:** `private-customer` and `supplier` notes are intentionally refused; never work around them.
- **Zero secrets:** never store passwords, API keys, tokens, or card numbers in a note.

## Failures
- Missing `<notes-tools>/brain-add` or `~/second-brain` → box was replaced; tell the setup helper.
- Sync errors → GitHub unreachable or `GH_SECOND_BRAIN_TOKEN` missing in Shell; local reads still work.
