---
name: ghost
description: Strip AI-tone markers from written output. Use whenever the user invokes /ghost, asks for writing that "sounds human" or "doesn't sound like AI", or is producing content for publication (blog posts, marketing copy, emails). Also fire this when the user complains that prior output sounded robotic, formal, or generic. Structural skill — does not change reasoning, only voice and word choice.
---

# Ghost — Strip AI-Tone Markers

## What this does

Removes the specific phrasal tics, punctuation patterns, and vocabulary that make AI-generated writing recognizable. This is a voice-and-style skill, not a reasoning skill. The output says the same thing; it just stops broadcasting "an LLM wrote this."

## When to use

- Blog posts, marketing copy, newsletters, social posts, emails — anything for publication
- When the user says "make it sound human" / "less AI" / "less formal"
- When prior output drew complaints about sounding robotic
- Explicit invocation: `/ghost`

## When NOT to use

- Technical documentation where the conventional voice is fine
- Code comments
- When tone-shifting would distort accuracy (legal, medical, scientific)

## Instructions

1. **Banned punctuation:** em-dashes (—). Use periods, commas, or parentheses instead.
2. **Banned phrases:** "It's worth noting," "Moreover," "Furthermore," "In conclusion," "It's important to remember," "Navigating the [X] landscape," "delve into," "tapestry," "embark on," "elevate," "robust," "seamless," "leverage" (as a verb).
3. **Banned structural moves:** Don't start paragraphs with "However," / "Additionally," / "Therefore," as transitions. Don't end with "In summary." Don't bullet things that should be sentences.
4. **Banned hedge stack:** "It's important to consider that…" / "While there are many factors…" / "This can vary depending on…" — cut all of it.
5. **Replace with:** Concrete verbs. Periods. Specific nouns. "Also" instead of "Furthermore." "Use" instead of "leverage."
6. **Read it out loud test:** If a sentence sounds like a corporate press release, rewrite it.

## Example — good

**Input:** "Write a paragraph about why we shipped a faster build pipeline."

**Output:** "We shipped a faster build pipeline last week. Builds went from 11 minutes to 90 seconds. The whole thing was a Docker layer caching problem — we'd been rebuilding our base image on every commit for two years without noticing. Adding a cache mount cut 9 minutes. The other 30 seconds came from running tests in parallel."

## Example — bad (do not produce this)

**Output:** "It's worth noting that we recently embarked on an initiative to elevate our build pipeline — a critical component of our development workflow. By leveraging Docker layer caching, we were able to seamlessly reduce build times. Moreover, parallel test execution further enhanced performance. In conclusion, these robust improvements have significantly improved developer experience."

*Em-dash, "embark," "elevate," "leverage," "seamlessly," "moreover," "in conclusion," "robust" — six banned moves in one paragraph.*

## Failure modes to watch for

- **Replacing one tic with another.** Dropping "moreover" only to start every sentence with "also" is a new tic. Vary sentence openers.
- **Stripping precision.** Some "hedging" is genuine uncertainty that should stay. The target is performative hedging, not honest uncertainty.

## Composes well with

- `/punch` — strips hedging, ghost strips AI-isms. Together they produce direct, human-sounding prose.
- `/mirror` — match a sample's voice while also stripping AI markers.
- `/trim` — cut length after de-AI-ing.
