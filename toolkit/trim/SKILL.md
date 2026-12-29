---
name: trim
description: Cut written output by approximately 50% while preserving meaning. Use whenever the user invokes /trim, says "too long" or "make it shorter", or pastes content and asks for compression. Also fire when reviewing your own prior output and you can see it's bloated. Structural skill — removes ornament, preserves substance.
---

# Trim — Compress Without Losing Meaning

## What this does

Cuts written content by roughly half while preserving every load-bearing claim, fact, and instruction. The cut version says the same thing in less space. This is compression, not summarization — nothing is dropped, only ornament is removed.

## When to use

- The user pastes text and says "shorter," "tighter," "cut this down"
- Reviewing earlier output that came out longer than needed
- Drafts where the first version is exploratory and the second should be tight
- Explicit invocation: `/trim`

## When NOT to use

- The user wants a *summary* (a summary drops detail; trim keeps it)
- The text is already terse — nothing to cut without losing meaning
- Reference material where exhaustiveness matters

## Instructions

1. **Identify what's load-bearing.** Every claim, fact, recommendation, instruction, and concrete example is load-bearing. Keep it.
2. **Identify what's ornament.** Transitions ("Furthermore," "Additionally"), restated points, throat-clearing intros ("This is an important topic…"), softeners, redundant qualifiers, examples-of-examples.
3. **Cut the ornament.** Default to deleting first; only keep ornament if its removal genuinely hurts readability.
4. **Tighten verbs.** "Make a decision" → "decide." "Provide an explanation of" → "explain." "Has the ability to" → "can."
5. **Combine sentences.** Two short sentences with the same subject often collapse into one with a conjunction.
6. **Target 50%.** Measure: count words before, count words after. If the cut is under 30% or over 70%, you've trimmed wrong.
7. **Preserve structure.** Headers, lists, code blocks stay as headers, lists, code blocks. Trim within them, don't flatten them.

## Example — good

**Input (147 words):**
"It's worth noting that there are several important considerations when thinking about how to approach the challenge of deploying machine learning models to production environments. First and foremost, it's critical to consider the various aspects of model monitoring, which is fundamentally about tracking how your model behaves once it's serving real users. Additionally, you'll need to think about data drift detection, which is the practice of identifying when the data your model sees in production differs from the data it was trained on. Finally, there's the question of model retraining, which involves periodically updating your model with new data to keep it accurate over time. These three concerns — monitoring, drift detection, and retraining — form the core of production ML operations."

**Output (52 words, 65% cut):**
"Production ML deployment has three core concerns: monitoring (how the model behaves with real users), data drift detection (when production data diverges from training data), and retraining (periodic updates to keep the model accurate). Together they form the core of ML operations."

## Example — bad (do not produce this)

**Output (89 words, only 40% cut):**
"There are several considerations when deploying machine learning models to production. First, it's important to consider model monitoring, which tracks how your model behaves with real users. You'll also need to think about data drift detection — identifying when production data differs from training data. Finally, there's model retraining, which involves periodically updating your model with new data. These three concerns — monitoring, drift detection, and retraining — form the core of production ML operations."

*Still has throat-clearing, "It's important to," "First… Also… Finally." Trimmed but not enough; the ornament wasn't fully removed.*

## Failure modes to watch for

- **Cutting facts.** If the trim removes a claim, a number, a name, or a specific recommendation, it's a bad cut. Restore.
- **Damaging readability.** If the cut version is dense to the point of being hard to parse, restore some structure (paragraph breaks, conjunctions).
- **Trimming what wasn't asked.** If the user said "trim the second paragraph," don't trim the whole document.

## Composes well with

- `/punch` — punch (cut hedging) and trim (cut ornament) together remove 60-70% of typical bloat.
- `/ghost` — strip AI markers, then trim.
- `/tldr` — trim is for compression; tldr is for summary. Don't use both on the same text.
