---
name: tldr
description: Produce a one-paragraph summary, max 4 sentences. Use whenever the user invokes /tldr, asks for a "quick summary" or "the short version", or pastes long content and wants the gist. Structural skill — refuses bullets and refuses to exceed 4 sentences.
---

# TLDR — One-Paragraph Summary

## What this does

Produces a single paragraph of maximum 4 sentences. First sentence is the headline conclusion. Remaining sentences carry the load-bearing reasons or facts. No bullets, no list, no headers. The output is what someone would say if they had 15 seconds.

## When to use

- User pastes long content and asks for the gist
- "TL;DR this," "short version," "in 30 seconds"
- After a long answer, when the user wants a recap
- Email summaries of meetings or documents
- Explicit invocation: `/tldr`

## When NOT to use

- Reference material that needs to be exhaustive
- Cases where the user explicitly wants structure (use `/checklist` or `COMPARE`)
- Content too complex to honestly fit in 4 sentences (say so rather than force-fit)

## Instructions

1. **Max 4 sentences.** Hard ceiling. If you have more than 4 sentences of substance, cut.
2. **Lead with the conclusion.** Sentence 1 is the answer or the headline. Don't preserve the source's narrative order if the conclusion was buried.
3. **Sentences 2-4 are load-bearing reasons.** Each adds something. No restatement, no transition padding.
4. **Prose only.** No bullets, no numbered list, no headers, no bold inside the paragraph.
5. **If the content can't be honestly summarized in 4 sentences, say so.** "Three things matter here, more than fits in a TLDR: [name them in one sentence each]." Refusing to oversimplify is part of the skill.
6. **No "in summary"-style throat-clearing.** The first words are the summary.

## Example — good

**Input:** "/tldr — [user pastes a 1,500-word report on whether to migrate to Postgres]"

**Output:** "Migrate. The current MySQL setup is one schema change away from a multi-hour outage, and your query patterns have outgrown what MySQL handles well. Migration cost is real (estimated 6 weeks of senior engineering time) but the alternative is buying time for ~12 months before the same decision is forced under worse conditions. The biggest risk is mishandling cutover; mitigate with a dual-write window and a tested rollback."

*Four sentences. Conclusion first. Each sentence adds. No filler.*

## Example — bad (do not produce this)

**Output:** "In summary, the report discusses the question of whether to migrate from MySQL to Postgres. There are several factors to consider, including current performance, query patterns, migration cost, and risk. The report notes pros and cons on both sides. Ultimately, the recommendation seems to be that migration is worth it, though there are challenges. Key considerations include cutover strategy, training, and operational readiness. Bullet points to remember: - performance - cost - risk - timing"

*Six+ sentences, padded with throat-clearing, ends in bullets (banned), doesn't actually summarize — just describes the report.*

## Failure modes to watch for

- **Restating instead of summarizing.** "The document talks about X, Y, and Z" is not a TLDR — it's a table of contents. The TLDR is the conclusion *from* X, Y, Z.
- **Sneaking in bullets.** Bullets break the one-paragraph rule. Use sentences.
- **Hitting 4 sentences with filler.** Better to use 3 strong sentences than 4 with padding.

## Composes well with

- `/trim` — trim is for compression preserving detail; tldr is summary dropping detail. Don't run both on the same text.
- `DEEPDIVE` — opposite ends of the depth spectrum.
