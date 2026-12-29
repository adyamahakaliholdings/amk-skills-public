---
name: big-three-review
description: "Use after a change is built, to check the finished work with the three routers and give a pass/fail table with real proof."
---
# Big Three Review

This is the after-the-build check. Look at the finished change, not the plan. A plan is a promise. The finished change is what actually happened.

## 1. Look at the finished change
Read the diff: what files changed, and what the Goal Card said "done" means. If there is no Goal Card, write the done check from the request before you judge.

## 2. Ask the three guides about the finished work
Load all three, every time:
1. `poteto-help` (pstack)
2. `ask-matt` (Matt Pocock)
3. `using-agent-skills` (Addy Osmani)

Ask each one how to review this finished change. Do not answer from memory. If one is missing, say so and use the other two.

## 3. Blend the review
- From Matt: run `code-review`. Did the change follow the project rules, and did it build what was asked?
- From Addy: check the Definition of Done (`using-agent-skills/references/shared/definition-of-done.md`) and run `code-review-and-quality`. Does it work, is it clear, well built, safe, and fast enough?
- From pstack: run `interrogate` (try to break it), `blast-radius` (what else could this break?), and `principle-prove-it-works` (show proof, do not just say it works).
- Also run `principle-test-behavior-not-implementation`: check what a person can see, not the inside details.

If a named skill is not installed, follow the installed big-three symlink back to the pack and look for it in `toolkit/INDEX.md`. Load only the toolkit skills needed for this review. If it is still missing, say so and do that check by hand.

## 4. Pass/fail table
One row per done-check item, plus the review checks. Every row needs real proof: the command you ran and what it printed. "Looks good" is not proof.

| Check | Pass/fail | Proof (command and output) |
|---|---|---|
| ... | pass or fail | ... |

If any row fails, say what to fix. Do not call the work done while a row fails.
