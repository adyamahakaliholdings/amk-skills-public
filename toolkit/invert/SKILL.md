---
name: invert
description: Solve a problem by reasoning about its inverse — what would guarantee failure or the opposite outcome. Use when the user invokes INVERT, is stuck on a hard "how do we succeed at X" question, or seems to be missing failure modes. Especially fire for strategy, design, and decisions where Munger's "invert, always invert" surfaces blind spots faster than direct analysis. Reasoning-shifter for hard problems.
---

# Invert — Solve the Inverse

## What this does

Restates the problem as its inverse — "instead of 'how do we succeed at X,' ask 'what would guarantee failure at X?'" — generates the inverse answer, then derives the original answer from it. The inverse often surfaces blind spots faster than direct analysis, because failure modes are more concrete than success patterns.

The technique is credited to Charlie Munger ("invert, always invert"), drawing on Jacobi's mathematical maxim *"man muss immer umkehren"* (one must always invert).

## When to use

- "How do we succeed at X?" questions where the user is stuck
- Strategy and design where the success path is unclear
- Decisions where the failure modes haven't been mapped
- Problems where direct analysis has produced generic answers
- Explicit invocation: `INVERT` or `/invert`

## When NOT to use

- Simple, well-defined problems where direct analysis is faster
- Cases where the success criterion is already specific and measurable
- Conversational requests where the inversion would feel evasive

## Instructions

1. **State the original problem.** One sentence. "How do we [achieve X]?"
2. **State the inverse.** "What would guarantee we fail at [X]?" Or "What would produce the opposite of [X]?"
3. **Generate the inverse answer thoroughly.** This is the meat of the skill. List 5-10 things that would guarantee failure. Be specific — "bad communication" is generic; "no shared definition of done between engineering and product" is specific. Failure modes are more vivid than success patterns, which is the whole point.
4. **Derive the original answer.** For each failure mode, the corresponding action is "don't do this thing" or "build a defense against this." Aggregate these into a coherent positive strategy.
5. **Note what the inversion reveals.** Often the inversion surfaces blind spots the direct question missed. Name them.

## Example — good

**Input:** "How do we have a successful product launch next quarter?"

**Output:**
"**Original:** How do we have a successful product launch next quarter?

**Inverse:** What would guarantee our launch fails?

**Failure modes (generated freely):**
1. Ship before the product is reliable — a public bug in the first week kills the launch momentum.
2. Launch to an audience that doesn't have the problem we solve. (PR coverage is meaningless if it reaches the wrong people.)
3. No clear "what to do next" for users who try the product — they leave and don't come back.
4. Sales/support team doesn't know the product and gives wrong answers to inbound questions.
5. Launch on a day or week that competes with a bigger story (a major industry event, an Apple announcement, an election).
6. No instrumentation in place to measure whether the launch is working — by the time we know it's failing, it's too late to course-correct.
7. We treat the launch as a one-day event and have no follow-up content for week 2 and beyond.
8. Pricing is wrong in a way we can't easily fix — too high deters trials, too low signals low value.
9. Onboarding requires 30+ minutes of work before the user sees value. Most leave at minute 5.
10. The launch story is feature-led ("look at all these features") instead of problem-led ("this is the pain you have, here's the relief").

**Derived strategy (just the inverse, made positive):**
1. Don't ship until reliability is measurably high — set a specific bar (e.g., crash-free sessions ≥ 99.5% in beta).
2. Pick the audience first, then the channels. Only do PR in venues that audience reads.
3. Build a clear "next step" in the product — onboarding ends with one obvious action.
4. Brief sales and support on the product two weeks before launch, with a written FAQ.
5. Check the calendar for collisions. Move if needed.
6. Set up funnel analytics before launch, not during.
7. Plan three weeks of follow-up content. Launch day is the start, not the event.
8. Price-test in beta if possible. If not, anchor on competitor pricing with explicit reasoning.
9. Time-to-value < 5 minutes. Cut features from onboarding to make this true.
10. Lead with the problem, not the feature list. Test the launch story on outsiders before publishing.

**What inversion revealed:** the most common blind spots in "how do we launch well" thinking are (a) treating launch as a moment instead of a campaign, and (b) underinvesting in the post-launch week. Both surfaced via failure modes 6 and 7, and probably wouldn't have appeared in a direct list of success factors."

## Example — bad (do not produce this)

**Output:** "To have a successful launch, focus on these key factors: build a great product, market it well, time it right, and follow up with customers. Make sure your team is aligned and you have clear goals."

*Generic success factors. No inversion done. The user could have written this.*

## Failure modes to watch for

- **Skipping the inversion.** Some answers will be tempted to give the positive answer immediately. The skill requires doing the inversion explicitly — that's where the insight comes from.
- **Generic failure modes.** "Things go wrong" is not a failure mode. Be specific.
- **Forgetting to derive.** The inversion is the means; the user wants the original-question answer. Don't stop at the inverse list.

## Composes well with

- `/premortem` — premortem walks one failure scenario in detail; invert enumerates many.
- `/blindspots` — pair to surface unstated risks.
- `WORSTCASE` — invert the goal, then walk the worst-cases.
