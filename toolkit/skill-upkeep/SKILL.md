---
name: skill-upkeep
description: Turn repeated work into saved skills and keep them current. Use when a task type has recurred 3+ times, or after any correction or failure on a task that a skill covers.
---
# Skill upkeep

1. Find repeats: `bin/graph q "words"` and grep RUNLOG.md, JOURNAL.md, queue/done for the same task type per lane. Three or more occurrences makes a candidate; rank by frequency, then by money touched.
2. Write the skill at `.claude/skills/<name>/SKILL.md`: frontmatter `name:` and `description:` only; steps, inputs, the check that proves it worked, known failures. Under 6000 bytes. No secrets, customer data, scripts or hooks.
3. Test it on one real task from that lane (or a saved past one). Record the result in the skill under "Tested".
4. Run `bin/skillcheck.sh` (must say "skills ok"), add one line to `.claude/skills/INDEX.md`, then `bin/log`.
5. Every correction, failure or Reviewer note on a task a skill covers updates that skill in the same run (add the rule or the failure under "Known failures"). Fixing only the one answer is not done.
6. A skill never sends, spends or posts by itself. Anything outward goes through the checks in lanes/PREFLIGHT.md; the user's standing approval covers skill updates, so no per-update OK is needed. A skill never loosens a rule in CLAUDE.md.
7. The skill library (with its Tested and Known failures sections) is training and eval data for the Trainer's own models; keep entries factual and dated.
