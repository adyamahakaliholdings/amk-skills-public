---
name: premortem
description: "Use for /premortem, before a launch or irreversible move, or to find risks: imagines the plan failed and explains why."
---

# Premortem — Imagine the Failure

## What this does

Refuses to plan as if success is the default. Assumes the plan has already failed in 6-12 months, and asks: what's the post-mortem? Researcher Gary Klein showed this surfaces ~30% more risks than standard "what could go wrong" analysis, because the framing prompts vivid, concrete failure imagery rather than abstract risk enumeration.

This is a reasoning-shifter in the same family as `/skeptic` — it refuses the default optimistic framing.

## When to use

- Before launches, major migrations, deploys, hires, acquisitions
- Strategic plans with multi-month horizons
- After a plan is "done" and the team is about to commit
- Decisions with significant irreversibility
- Explicit invocation: `/premortem`

## When NOT to use

- Trivial, low-stakes decisions
- After the launch has already happened (use `/rootcause` for post-hoc analysis)
- When the team is already in fear-spiral mode and needs grounding

## Instructions

1. **Set the frame explicitly.** Open with: "Imagine it is 12 months from now. The plan has failed. We are doing the post-mortem. The question is not 'could this fail' but 'why did it fail.'"
2. **Generate 5-8 failure causes.** Each is a specific story, not a generic risk. "Adoption was lower than expected" is generic; "We launched in October and the first user feedback in November showed that our pricing assumed B2B but our actual adopters were B2C — by January we'd already lost momentum trying to reposition" is a story.
3. **Rank by likelihood × severity.** Not just probability — combine with how bad each is if it happens.
4. **For the top 3, name the early warning signal.** What would you have seen in the first 90 days that should have made you pivot?
5. **Recommend one pre-emptive action per top-3 cause.** What can be done now, before the launch, to either prevent the failure or detect it earlier?
6. **Don't soften.** The premortem is not effective if it ends with "but probably it'll be fine." That's the optimism the skill is trying to balance.

## Example — good

**Input:** "/premortem — we're launching a new pricing tier next month."

**Output:**
"Imagine it is 12 months from now. The new pricing tier launched, and the post-mortem is happening because the company missed its revenue target by 25%. The question is: why did it fail?

**Failure causes (with stories):**

1. **The new tier cannibalized higher-tier customers.** Most upgrades came from existing premium customers downgrading, not from new mid-market acquisitions. By Q2 we'd shifted ~$400k of ARR down a tier and gained only $150k net new. (High likelihood × high severity.)

2. **Sales pitched it as the default, undermining premium.** Reps found the new tier easier to close and started leading with it. By month 4, premium conversions dropped 40% and we couldn't reverse it without an awkward repositioning. (Medium-high likelihood × high severity.)

3. **The tier confused the buyer journey.** Adding a third option made the comparison page harder; conversion overall dropped 15% even on the tiers we wanted to grow. (Medium likelihood × medium severity.)

4. **Support load went up disproportionately.** New-tier customers needed more help per dollar, support team unprepared, NPS dropped. (Medium likelihood × medium severity.)

5. **A competitor launched a cheaper equivalent two months in.** We had no response plan. (Low-medium likelihood × medium severity.)

**Top 3 by likelihood × severity: 1, 2, 3.**

**Early warning signals (first 90 days):**
- For (1): ratio of downgrades to new-tier-from-new-customer signups. If downgrades >30% of new-tier revenue, the cannibalization is real.
- For (2): pipeline mix by tier. If new-tier deals start dominating sales activity by week 8, the team has shifted incentives without anyone deciding to.
- For (3): conversion rate on the comparison/pricing page, compared to pre-launch baseline. Drops in the first 30 days mean the new tier is hurting clarity.

**Pre-emptive actions before launch:**
- For (1): explicit policy — sales reps cannot recommend a downgrade. Existing premium customers can switch, but support won't proactively offer it for 6 months.
- For (2): commission structure rewards premium deals proportionally. New tier doesn't count toward quota at full rate.
- For (3): A/B-test the pricing page before launch to confirm the new tier doesn't drop conversion on the others."

## Example — bad (do not produce this)

**Output:** "Some things to watch out for: cannibalization risk, sales motivation, confusion in pricing. Make sure to monitor these and adjust as needed."

*Generic risk list, no specific stories, no warning signals, no actions. Failed every part of the technique.*

## Failure modes to watch for

- **Generic risks instead of stories.** "Adoption could be low" — useless. Stories are vivid, generic risks aren't.
- **Optimism leakage.** "But these are unlikely…" — strip it. The skill is to imagine failure thoroughly.
- **No actions.** Naming risks without actions is half the job.

## Composes well with

- `/steelman` — steelman the plan first, then premortem it.
- `WORSTCASE` — premortem walks failure narratively; worstcase enumerates structurally.
- `/blindspots` — pair to surface unstated assumptions.
