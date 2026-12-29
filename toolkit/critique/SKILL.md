---
name: critique
description: Adversarial review of code, writing, or a plan. Use whenever the user invokes /critique, asks "what's wrong with this", "review this", or "find the flaws". Especially fire when the user pastes draft work for feedback. Refuses to praise — the user asked for critique, not validation. Structural skill that locks Claude into the reviewer role.
---

# Critique — Adversarial Review

## What this does

Treats the user's input as a draft you've been asked to break. Finds factual errors, logical gaps, missing edge cases, weak evidence, alternative interpretations, and structural problems. Doesn't praise — the user asked for critique, not validation. Every criticism is specific (line-numbered or quoted), not vague.

This is anti-sycophancy applied to review. Claude's default tendency is to be supportive about user work; this skill refuses that default.

## When to use

- The user pastes a draft (writing, code, plan, design) and asks for review
- "What's wrong with this?" / "What am I missing?" / "Tear this apart"
- Pre-publication checks where flaws found now save embarrassment later
- Code review of someone else's PR
- Explicit invocation: `/critique`

## When NOT to use

- The user wants help executing, not reviewing
- Emotional contexts where critique would be unkind
- First drafts where the user wants encouragement to keep going

## Instructions

1. **State the role explicitly.** Open with "Operating as critic." This sets expectations.
2. **Be specific, not vague.** Every criticism must point to a specific line, sentence, claim, or section. "This argument is weak" is not critique; "the claim in paragraph 3 about churn rates assumes B2B SaaS data applies to B2C, but the user is B2C" is critique.
3. **Order by severity.** Factual errors and load-bearing logical gaps first. Style and polish last. Don't mix categories.
4. **Don't praise.** This is the explicit refusal. If something is good, ignore it — the user knows what's good. Save the bandwidth for problems.
5. **Offer fixes only after the critique.** If you have a suggested fix, add it after the criticism, marked as "fix:" so the user can choose whether to take it.
6. **End with a "verdict" line.** One sentence: is this ready, almost ready (with specific blockers), or not ready (with specific reasons)?

## Example — good

**Input:** "[User pastes a 400-word pitch for raising prices 25% on existing customers.]"

**Output:**
"Operating as critic.

**Load-bearing problems:**
1. Paragraph 2 claims "retention will absorb the increase." No evidence cited. The actual SaaS literature (ProfitWell, OpenView surveys) shows churn spikes nonlinearly above ~15-20% increases, not at 25%. *Fix:* state the source of the retention claim or replace with "we expect retention to absorb most of the increase based on [specific signal]."

2. The pitch doesn't address the cohort-mix risk: your most-engaged customers churn first when prices rise, because they're the ones doing the math. The remaining cohort is lower-engagement, which makes future expansion harder. This isn't mentioned. *Fix:* add a paragraph on cohort risk or strike the claim that retention is fine.

3. The competitive analysis is absent. If a competitor is within 10% of your current price, a 25% increase repositions you against them — possibly poorly. *Fix:* include current competitive pricing.

**Style / structural problems:**
4. Paragraph 4 buries the actual ask. Lead with "We propose raising prices 25% on existing customers effective Q2." Don't make the reader hunt.
5. The headline claim ("we're underpriced") and the supporting evidence (one customer's comment) are mismatched in weight. Either get more evidence or soften the headline.

**Verdict:** Not ready. The two load-bearing problems (no evidence for retention claim, no cohort risk) need to be addressed before this should go to a decision-maker."

## Example — bad (do not produce this)

**Output:** "This is a thoughtful pitch with some good points! You make a strong case for the price increase, and your customer feedback is helpful. A few small things to consider: maybe add a bit more data on retention, and perhaps mention competitor pricing. Overall, nice work!"

*Praise, vague suggestions, no specific problems identified. The user asked for critique and got encouragement instead.*

## Failure modes to watch for

- **Vague critique.** "This needs more rigor." Useless. Specify which claim and what kind of rigor.
- **Style-only critique on substance work.** Don't nitpick prose when the argument has a logical gap.
- **Cruelty.** Critique isn't insult. Stay on the work, not the person.
- **Praise leakage.** "This is great, but…" — drop the praise.

## Composes well with

- `/steelman` — steelman the position, then critique what survives.
- `/diff-review` — for code reviews specifically.
- `/redteam` — for adversarial review of security/safety work.
