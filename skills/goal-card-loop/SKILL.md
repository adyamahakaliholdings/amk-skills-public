---
name: "Goal card loop"
description: "Use for non-trivial coding or multi-step work: one Goal Card with pass/fail checks, one branch, and a preview before live."
---
# Goal Card Loop

A Goal Card is a tiny recipe for one job. It says what "finished" looks like, and it lists checks that are either pass or fail. Like a recipe card taped to the fridge.

This skill works on its own. The build gate, merge gate, and notes vault below are optional. If you do not have them, skip those lines and ask the person before merging.

## Before starting
1. Optional notes vault. If you keep shared notes, look up the workflow note for this project and read it. If you do not, skip this.
2. Read the repo's `AGENTS.md` or `CLAUDE.md` if it has one. Those are the house rules.
3. Optional build gate. If you have `agent-build-gate`, run it before an autonomous build. Start only on `AUTO_BUILD` (exit 0). If you do not have it, ask the person before a big build.
   Why I turned this on: it stops a helper from starting work nobody agreed to. Without it, surprise changes pile up.

## The loop
- **One job per branch and draft pull request.** Do not commit straight to `main`. Do not force-push.
  Why I turned this on: if one change breaks something, you can throw away just that piece. Without it, five ideas tangle into one mess.
- **Goal Card and pass/fail scorecard.** Keep going: build, check every box, fix what failed, repeat, until every box is green.
  Why I turned this on: without a checklist, the helper guesses what "done" means.
- **Pull request template, if the repo has one.** Fill `Goal`, `Scorecard`, `Verification`, and `Preview URL` for web repos. If you have `agent-lever-audit`, use it to turn repeat rules into checks.
- **Optional merge gate.** If you have `agent-merge-gate`, run `agent-merge-gate --repo owner/repo --pr <num> --dry-run` once checks are green. Merge only on `AUTO_MERGE`. Otherwise leave the draft for the person.
  Why I turned this on: the merge gate is a bouncer. It will not let a change into the main code until its checks pass, so one bad change cannot break everyone's work.
- **Preview before live.** For a website, look at the preview link before merging.
  Why I turned this on: a preview is a practice stage. You can see the show before the audience does. Without it, visitors see the broken page first.
- **Keep going on safe follow-ups.** If a safe, reversible follow-up is clearly needed to finish, do it instead of stopping to ask.

## Hard stops
Stop and ask the person before: merging something risky, sending email or messages, spending money, deleting data, letting a cloud robot touch the code (ask first; see the optional cloud-robot rule in `big-three`), or when the goal itself is unclear.

Why I turned this on: these actions are hard to undo. Without the stop, a helper can send, spend, or publish before anyone says yes.
