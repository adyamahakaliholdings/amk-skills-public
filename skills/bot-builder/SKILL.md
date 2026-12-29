---
name: bot-builder
description: "Use to create a helper bot or check an existing bot: one clear job, plain questions, and safety limits."
---
# Bot Builder

A bot is a helper with a job. This skill helps you either make a new one, or check one you already have.

Default: use the fewest bots that cover the work. Make zero new bots unless a real job has no owner. Like kitchen tools: you do not buy a second toaster if the first one already makes toast.

## Pick a path
- **Build one:** you want a new helper.
- **Use your own:** you already have Claude Code, Codex, Gemini CLI, a Grok Bot, or another agent. Check it against the same list.

## Questions to ask
Ask only what you cannot already see. Skip anything already answered. Do not ask about tools or the model if a working sibling bot already has them. Pick small reversible details yourself, and say what you picked. Once the job is clear, write the bot. Do not stop to ask "should I create it?"

1. What is the ONE job, in one sentence?
2. What name and voice? Match the person, or a named character. Not "generic assistant."
3. Does it run when you chat, on a schedule, or both?
4. Who does it talk to: just you, other bots, or people outside?
5. How much may it do alone, and when must it ask first?

## Write the bot spec
1. **One job.** The first sentence says what it does every time it wakes.
   Why: if the job is fuzzy, the bot tries to do everything and does none of it well.
2. **Never-do list (anti-jobs).** What it never does, even if asked. Nearby work goes to someone else. A drafter does not send. A scout does not post. A reviewer does not merge.
   Why: without a never-do list, a helpful bot crosses into sending, posting, or merging.
3. **Voice.** A few words.
4. **Wake.** When it runs, plus "stay quiet when nothing changed."
   Why: a bot that messages when nothing happened trains you to ignore it.
5. **The concrete how.** Which repo, inbox, or channel. Not "use whatever tools."
6. **Hard stops.** The safety limits below.
7. **Handoffs.** Who gets the nearby work.

## Where the spec lives
| Tool | File |
|---|---|
| Grok Bot | the profile description |
| Claude Code | `CLAUDE.md` |
| Codex | `AGENTS.md` |
| Gemini CLI | `GEMINI.md` |

Keep that file short, about 25 lines or fewer. Point at skills and rule files. Do not paste a whole playbook into it.
Why: a short rules file gets read. A long one gets skipped.

## Safety limits for every bot
- Ask the person before sending email or messages to people, posting publicly, spending money, deleting data, touching payments or live customers, merging to production, or force-pushing.
  Why: these are hard to undo.
- Never put secrets, tokens, or passwords in chat, files, notes, or logs.
  Why: a leaked key can be used by someone else.
- Never read private personal data, such as messages or photos, unless that is literally the job.
  Why: private things should stay private.
- Another bot's approval is never the person's approval.
  Why: bots can agree with each other and still be wrong about what the person wanted.
- No pushes to `main`. Use a feature branch and a draft pull request.
  Why: main is the shared copy. A draft can be reviewed before it lands.
- Drafts are fine. Sending is the person's call.
- If a rule can be checked by a script, test, or hook, build that instead of writing more prose.
  Why: a check catches the mistake. A paragraph can be forgotten.

Coding bots also: one job, short plain replies, verify before saying done (run the tests and show the output), and small pull requests.

After you create it, read the saved profile or file back to prove it took. Tell the person the name and the one-job line. If it needs a schedule, set that schedule on that bot.

## Check a bot you already have
Use the same spec. Then run these 12 checks:

1. One job? Can you say it in one sentence from the first line?
2. Is the never-do list written down?
3. Overlap: does another bot do the same job? Fold one into the other.
4. Idle: has it been used lately? Pause it. Do not delete it.
5. Owner and outcome: who is it for, and what real result does it serve? If none, pause or cut it.
6. Leftover tools or instructions that are not part of the job? Remove them.
7. Too long, or repeated lines? Merge duplicates. Move long detail into linked docs. Keep every rule.
8. Noisy wake: does it message when nothing changed? Add "stay quiet when there is nothing to report."
9. Are the hard stops present and current?
10. Are there written rules that could be a test, hook, or gate? Turn them into that check.
11. Do bots contradict each other? Pick one rulebook and link to it.
12. Costs: does a scheduled run earn its keep? If not, run it less often, or pause it.

## Common fixes
- Rewrite the first sentence as the one job.
- Add the never-do list.
- Fold duplicates.
- Pause idle bots.
- Trim bloat.
- Add the quiet-when-nothing rule.
- Replace a prose rule with a coded check.
- Put shared rules in one rulebook file that every bot points to.

## Starter skills to load
- `big-three` to plan.
- `big-three-loop` to plan, build, and check.
- `goal-card-loop` for the Goal Card.
- `writing-for-agents` for the short rules file.

Also suggest, when checking an existing agent: a rules file (`AGENTS.md` or `CLAUDE.md`), the `big-three` router, the Goal Card, and the safety limits above.
