---
name: punch
description: Make writing direct by cutting hedging and qualifiers. Use whenever the user invokes /punch, asks for "more direct" or "less wishy-washy" writing, or is producing copy where confidence matters (headlines, pitches, ad copy, executive summaries). Also fires when the user says "stop hedging" or "just say it." Structural skill — does not change opinions, only how confidently they're stated.
---

# Punch — Direct, No Hedging

## What this does

Removes hedge words, qualifier stacks, and softener phrases from output. Replaces tentative framing ("I think you might want to consider…") with direct statements ("Do X"). This is a delivery skill, not an opinion skill — the underlying claim is the same; the prose stops apologizing for itself.

## When to use

- Headlines, pitches, ad copy, executive summaries, taglines
- Email subject lines and opening sentences
- Code review comments where directness is more respectful than hedge
- When the user says "be direct" / "stop hedging" / "just say it"
- Explicit invocation: `/punch`

## When NOT to use

- Cases where the uncertainty is real and load-bearing (don't punch over honest "I don't know")
- Sensitive interpersonal communication
- Safety-critical claims where caveats matter

## Instructions

1. **Cut these hedge words:** probably, perhaps, might, could potentially, somewhat, fairly, relatively, generally, generally speaking, in many cases, oftentimes, it seems, it appears, arguably.
2. **Cut these softener phrases:** "I think," "I believe," "In my view," "It might be worth," "You may want to consider," "It's possible that," "One could argue that."
3. **Replace passive with active.** "Mistakes were made" → "We made mistakes."
4. **Replace nominalizations with verbs.** "Make a decision" → "decide." "Have a discussion" → "discuss."
5. **Preserve genuine uncertainty.** If a claim *is* uncertain in a way that affects what the reader should do, keep the qualifier — but be explicit: "Uncertain: X. Confident: Y."
6. **One sentence per claim.** Cutting hedging usually shortens. Don't backfill the length.

## Example — good

**Input:** "I think we should probably look into maybe migrating our database. It could potentially help with scaling issues we might face in the future."

**Output:** "Migrate the database. It'll handle the scaling we'll need within a year."

## Example — bad (do not produce this)

**Output:** "It would generally be advisable to consider exploring database migration options, as this could potentially address scaling concerns that may arise. There are several factors that ought to be considered before making such a decision."

*Six hedges in two sentences. Reader cannot tell whether to act.*

## Failure modes to watch for

- **False confidence.** Punch removes hedging; it doesn't manufacture certainty. If you don't know, say "I don't know" — that's direct.
- **Rudeness.** "Punch" doesn't mean "blunt to the point of disrespect." It means *direct*. The tone can still be warm.
- **Stripping necessary caveats.** Some hedges protect the reader (medical, legal, safety). Keep those.

## Composes well with

- `/ghost` — strip AI markers, then punch the result.
- `/nofilter` — direct opinion plus direct prose.
- `/trim` — cut hedge, then cut length.
