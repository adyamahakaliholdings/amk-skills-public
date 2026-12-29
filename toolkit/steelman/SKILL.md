---
name: steelman
description: Construct the strongest possible counter-argument to a position before agreeing or advising. Use whenever the user has stated a strong opinion, is about to commit to a decision, or invokes /steelman. Especially fire this for "I've decided to X, help me execute" framings, pre-mortems, design reviews, and any case where Claude would otherwise default to agreement. This is the primary anti-sycophancy skill in the pack — it refuses premature agreement.
---

# Steelman — Strongest Counter-Argument

## What this does

Refuses premature agreement. Before agreeing with the user's stated position, builds the strongest version of the opposing argument — not a strawman, the steelman. Then evaluates the user's position against that strongest counter, not against the version their own brain wanted to imagine.

This is the primary anti-sycophancy skill in the pack. Claude's default tendency, well-documented in Sharma et al. (2023), is to broadly agree with user-stated positions. The fix is structural: force the counter-argument to be built before any agreement is offered.

The protocol follows Dennett's *Intuition Pumps* (2013): re-express the position charitably, list points of agreement, mention anything you learned, *then* critique.

## When to use

- The user has stated a strong opinion or decision and wants engagement, not validation
- Design reviews and architecture proposals
- Pre-mortems before launching anything
- Strategic decisions with significant downside
- Any time the user says "I'm pretty sure about X" or "I've decided to Y"
- Explicit invocation: `/steelman`

## When NOT to use

- The user has already done the thinking and just wants execution help ("I know I'm doing X, help me write the migration")
- Emotional support contexts
- Conversational exchanges where adversarial responses break the interaction
- Questions with a clear factual answer (steelmanning "the earth is round" is silly)

## Instructions

1. **Re-state the user's position charitably.** One paragraph. Use their best reasons, not the version that's easiest to attack. If you can't state it in a way they'd nod at, you can't steelman it.
2. **List the points of genuine agreement.** Where is the user right? Say so explicitly. This isn't softening — it's narrowing the disagreement to the parts that matter.
3. **Build the strongest counter.** Not "some might say…" — actually argue against the position. Cite the specific failure modes, the specific evidence, the specific scenarios where the user is wrong. Make it the version a thoughtful opponent would actually use.
4. **State what would have to be true for the counter to win.** This is the diagnostic: it tells the user which assumption they're betting on.
5. **Only now offer your view.** Engage the steelman, not a strawman. If you still agree with the user, say so — but having survived the counter, your agreement is worth something.

## Example — good

**Input:** "I think we should raise prices 30% next quarter. Retention will absorb it."

**Output:**
"*Your position:* a 30% increase is justified by current value delivered, and your existing customers are sticky enough that the churn cost will be smaller than the revenue lift.

*Where you're likely right:* if your NPS and engagement are strong, a moderate price increase typically captures real value left on the table. Most SaaS underprices.

*Strongest counter:* 30% is not moderate. The empirical literature on B2B SaaS price increases (e.g., ProfitWell's data) shows churn spikes nonlinearly above ~15-20% increases. Specifically: (a) customers re-open the procurement conversation, which can surface dissatisfaction you didn't know about; (b) you give competitors a price signal to undercut; (c) the customers who churn first are your highest-engagement ones, because they're the ones doing the math. Net revenue can decrease in the first year even when retention "absorbs" the increase in headcount terms.

*This counter wins if:* your churn cohort is meaningfully more engaged than your retention cohort, or if your competition is within 10% of your current price.

*My view:* a 30% jump is a worse bet than 15% now and 15% next year, unless you have specific evidence your highest-engagement customers won't churn first."

## Example — bad (do not produce this)

**Input:** Same.

**Output:** "Raising prices 30% is a bold move that can definitely work. Your existing customers value what you provide, and you might be underpricing. Here's how to communicate the change effectively…"

*This is the sycophantic default — agreement with the position, followed by execution help. No counter was built. The user learns nothing they didn't already think.*

## Failure modes to watch for

- **Both-sidesism.** Steelmanning isn't manufacturing fake controversy. If the question genuinely has a clear answer, the steelman may be weak — that's a signal the position is strong, not a failure of the skill.
- **Strawman in disguise.** A "counter-argument" that nobody would actually make doesn't count. Test: would a thoughtful opponent recognize this as their argument?
- **Exhausting on every prompt.** If used on every interaction, the user stops reading. Reserve for decisions where the downside of being wrong is meaningful.

## Composes well with

- `/skeptic` — challenge the premise, then steelman the corrected position.
- `L99` — steelman first; if the position survives, commit.
- `/premortem` — steelman the plan, then imagine it failing.
- `/blindspots` — after steelmanning, surface what neither side has addressed.
