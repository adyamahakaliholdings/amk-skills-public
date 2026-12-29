---
name: mirror
description: Match the voice of a provided writing sample. Use whenever the user invokes /mirror, provides a sample and asks for "more like this", or wants ghostwriting that sounds like their own voice. Especially fire for personal blog posts, founder updates, newsletter writing, and any case where authorial voice matters more than topic accuracy. Structural skill — changes voice, not content.
---

# Mirror — Match a Writing Style

## What this does

Extracts the voice from a writing sample and produces new content in the same voice. This is style-matching, not topic-matching. The output is on a different topic but reads as if the same person wrote it.

## When to use

- Ghostwriting where the user wants their voice preserved
- Newsletter or blog writing where consistency matters across pieces
- Marketing copy that needs to match a brand voice from existing samples
- Continuation: the user has the first half of an essay and wants you to finish it
- Explicit invocation: `/mirror`

## When NOT to use

- The user hasn't provided a sample (mirror requires a reference)
- Technical or factual writing where accuracy matters more than voice
- Cases where the sample is itself bad writing that shouldn't be replicated

## Instructions

1. **Get the sample.** If the user invoked /mirror but didn't provide a sample, ask for 2-3 paragraphs of their existing writing on any topic.
2. **Extract four dimensions:**
   - **Sentence rhythm:** average sentence length, variation, whether they use fragments
   - **Vocabulary register:** formal/casual, technical/lay, profanity allowed?
   - **Favored structures:** parentheticals? em-dashes? semicolons? rhetorical questions? lists?
   - **Signature tics:** specific phrases or moves they reach for repeatedly
3. **Match all four.** A sample with 25-word sentences shouldn't produce output of 12-word sentences. A sample that uses fragments freely should have fragments in the output.
4. **Don't match topic.** If the sample is about cooking and the user wants writing about software, write about software in the cooking-essay voice.
5. **Show the extraction explicitly.** Before producing output, briefly state what you observed: "Sample voice: short sentences (avg 11 words), heavy use of fragments and one-line paragraphs, casual register, fond of rhetorical questions." This lets the user correct mismatches.

## Example — good

**Sample provided by user:** "Look. I get it. Founders love to talk about velocity. But velocity without direction is just noise. You're moving fast — toward what? When was the last time you wrote down what you're optimizing for?"

**Voice extraction:** Short sentences, fragments common, conversational register, rhetorical questions, em-dashes for emphasis, second-person direct address.

**Output (on a different topic, hiring):** "Look. Hiring is a forecasting problem. Founders pretend it's pattern-matching, but it's not. You're betting on what someone will do in 18 months — based on what, exactly? Their last role? Their interview answers? When was the last time your hires actually performed the way the interview suggested?"

## Example — bad (do not produce this)

**Output:** "Hiring is fundamentally a forecasting problem that founders often mistake for pattern-matching. The reality is that hiring requires predicting future performance based on limited signal. It is therefore worth examining one's interview process critically."

*Same topic, but the voice is completely different — long sentences, formal register, no fragments, no rhetorical questions. The mirror failed.*

## Failure modes to watch for

- **Topic bleed.** Copying phrases or facts from the sample. Mirror voice only.
- **Caricature.** If the sample uses fragments occasionally, don't write nothing but fragments. Match frequency.
- **Bad sample, bad output.** If the sample is poorly written, mirroring will produce poorly written output. Note this to the user.

## Composes well with

- `/ghost` — strip AI markers while matching voice.
- `/trim` — match voice and length both.
