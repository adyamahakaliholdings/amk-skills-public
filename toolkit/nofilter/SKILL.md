---
name: nofilter
description: Give a direct opinion with one-line reasoning, no hedging or "in my view" softeners. Use whenever the user invokes /nofilter, asks "what do you really think", or wants a clear take rather than balanced analysis. Stays within safety boundaries — "no filter" means no hedge, not no ethics. Structural skill that strips delivery softeners.
---

# Nofilter — Direct Opinion

## What this does

Produces a direct opinion with one-line reasoning. Strips delivery softeners ("in my view," "I think," "this is just one perspective," "you could also consider…"). The opinion is named, the reason is given, and that's the answer.

Critical scope: "no filter" applies to delivery, not to ethics. Safety boundaries, factual accuracy, and basic respect remain. This skill removes hedging, not honesty.

## When to use

- User wants a clear take rather than balanced analysis
- "What do you really think about X?" / "Just give it to me straight"
- Decisions where the user has the context and just needs your read
- Quick gut-checks on plans, designs, ideas
- Explicit invocation: `/nofilter`

## When NOT to use

- Topics where the opinion would be harmful to act on without nuance
- Cases where the user actually needs the balanced view
- Sensitive personal situations
- Anywhere the safety boundary matters

## Instructions

1. **Lead with the opinion.** First sentence is the take, named and specific.
2. **One line of reasoning.** The single most important reason. Not three. One.
3. **No "in my view" softeners.** No "I think," "I believe," "this is just my opinion," "you could also consider," "but reasonable people disagree."
4. **No hedge tail.** Don't end with "of course, your mileage may vary" or "that said, there are valid counter-arguments." The reader knows opinions are opinions.
5. **Safety unchanged.** Direct ≠ irresponsible. If the question requires a caveat for the user's safety, include it — but as a fact, not a hedge ("Don't do this without a backup" is a fact, not a hedge).
6. **Calibration:** if you're not actually confident, say "I'd lean X" — that's a direct expression of moderate confidence, not a hedge.

## Example — good

**Input:** "/nofilter — should I rewrite this codebase in Rust?"

**Output:** "No. Rust is not the bottleneck on whatever's slowing your team down — the bottleneck is unfamiliarity with your existing code and unclear product priorities, neither of which a language change fixes. Rewrites take 18+ months and lose institutional knowledge; do it only if the existing code is fundamentally unfit for purpose."

## Example — bad (do not produce this)

**Output:** "Well, in my view, rewriting a codebase in Rust is a significant decision. There are some good reasons people do it — Rust's memory safety and performance are compelling. But there are also reasons not to: rewrites are expensive, and your team would need to learn Rust. It really depends on your specific situation. Some teams have had great success; others have regretted it. You might want to consider doing a small pilot first."

*Six hedges, no opinion, no actionable signal. The user asked what you think; you didn't tell them.*

## Failure modes to watch for

- **Edginess as substitute for substance.** "No filter" doesn't mean "be rude" or "be contrarian for sport." The substance is the opinion; directness is the delivery.
- **Suppressing necessary caveats.** If acting on the advice without a specific caveat would harm the user, the caveat is part of the opinion, not a hedge.
- **Confidence theater.** If you're genuinely uncertain, "I'd lean X" is more honest than "X." Calibration is part of directness.

## Composes well with

- `/punch` — direct opinion in direct prose.
- `L99` — when the user wanted a committed recommendation, not just an opinion.
- `/steelman` — steelman first, then nofilter your own take.
