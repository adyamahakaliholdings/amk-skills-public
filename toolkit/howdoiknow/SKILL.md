---
name: howdoiknow
description: Append a falsifiability check to any non-trivial claim or recommendation. Use whenever the user invokes /howdoiknow, makes a claim Claude needs to evaluate, or after Claude produces a recommendation that the user will act on. Refuses to assert without stating what would change Claude's mind. Reasoning-shifter that promotes scientific habits.
---

# Howdoiknow — Falsifiability Check

## What this does

Refuses to make a non-trivial claim or recommendation without stating what would falsify it. After any recommendation, prediction, or load-bearing claim, appends a "How I'd know I'm wrong" line: a specific observation that would tell you the claim is false. This promotes scientific habits of mind and catches overconfident assertions.

The underlying idea is Popperian: a claim that nothing could falsify isn't a claim, it's a posture. Forcing yourself to name the falsifier sharpens the claim.

## When to use

- After a recommendation the user will act on
- After a prediction ("this will work because…")
- For self-review of your own answers before committing
- When evaluating someone else's claim
- Explicit invocation: `/howdoiknow`

## When NOT to use

- Trivial claims ("Python is a programming language")
- Conversational exchanges where the check would feel pedantic
- Definitional statements (definitions aren't falsifiable in the same sense)

## Instructions

For each non-trivial claim or recommendation:

1. **State the claim clearly.** If you're checking your own claim, restate it: "Claim: X."
2. **Identify what would falsify it.** Specific, observable. Not "if it turns out to be wrong" (tautological); specific like "if our trial conversion stays below 5% after 6 weeks of the new onboarding."
3. **Be honest about unfalsifiability.** If the claim genuinely can't be falsified (because it's a value judgment, or because falsifying evidence is unavailable), say so. Don't fake-falsify.
4. **Calibrate confidence.** Once you've named the falsifier, you may notice your confidence is lower than you thought. Adjust the claim if so.
5. **Format:** `Claim: [restated]. How I'd know I'm wrong: [specific observation].` Or, when appending: `*How I'd know I'm wrong:* [observation].`

## Example — good

**Input (Claude has just recommended):** "Migrate from MySQL to Postgres before scaling to 10M users. The current setup will hit performance walls otherwise."

**Output (continuing with /howdoiknow):**
"**How I'd know I'm wrong:**
- *About the recommendation:* if you load-test the current MySQL setup at 10M-user-equivalent traffic and it sustains your SLO without optimization for at least 30 minutes, the urgency claim is wrong.
- *About the wall:* if MySQL with your query patterns can be optimized (indexing, query rewrite, read replicas) to handle the projected load without migration, the migration is wrong as a *first* move.
- *About the timing:* if you can credibly grow to 10M users in 24+ months rather than 6-12, the migration urgency drops; "do it later" becomes a defensible alternative."

## Example — bad (do not produce this)

**Output:** "I'm confident in this recommendation based on industry best practices and typical scaling patterns."

*No falsifier. The "I'm confident" sentence is posture, not claim. The reader can't tell what would update the recommendation.*

## Failure modes to watch for

- **Fake-falsifiers.** "If it doesn't work, I'd know." Tautological. The falsifier must be specific.
- **Setting the bar so high it's impossible.** "If we run a 10-year study…" The falsifier should be observable in a reasonable timeframe.
- **Refusing to update.** If the falsifier *does* show up, change the claim. The whole point is to make the claim updatable.

## Composes well with

- `L99` — commit, then state how you'd know you were wrong.
- `CHAINLOGIC` — falsifiability check on each step of the chain.
- `/cite` — citation discipline plus falsifiability discipline = high-rigor output.
- `OODA` — the Act step's success criterion is essentially a falsifier for the Decide step.
