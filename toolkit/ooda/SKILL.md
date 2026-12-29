---
name: ooda
description: "Apply Boyd's OODA loop (Observe, Orient, Decide, Act) to decision questions with multiple moving parts. Use when the user invokes OODA, faces a strategic question under uncertainty, is doing incident response, or describes an ambiguous tactical situation. This is a reasoning-shifter: it forces separating observation from inference and refuses to jump from Observe to Act without an explicit Orient phase. Skip for simple execution tasks and well-specified code changes."
---

# OODA — Structured Decision Under Ambiguity

## What this does

Forces Boyd's four-stage decision cycle: Observe (what's actually happening), Orient (what mental models apply, what biases to watch for), Decide (chosen action with explicit alternatives rejected), Act (concrete next step with a success criterion). Refuses to skip directly from Observe to Act — which is the most common failure mode in ambiguous decisions.

Boyd's own emphasis (visible in his only hand-drawn diagram, 1996): Orient is the most important stage. It's where mental models, prior experience, and observations get reconciled. This skill enforces that emphasis.

## When to use

- Strategic decisions with multiple interacting variables
- Incident response (what's happening, what does it mean, what do we do, how do we know we fixed it)
- Tactical decisions under uncertainty (ambiguous user feedback, unclear root cause)
- Decisions where missing context is more dangerous than decision paralysis
- Decisions where reasoning needs to be auditable by other people
- Explicit invocation: `OODA` or `/ooda`

## When NOT to use

- Simple questions or well-specified tasks
- Decisions with no real ambiguity
- Pure code changes where the spec is clear
- Time-critical situations where you need an answer in one paragraph (use `L99` instead)

## Instructions

1. **Observe.** State what is actually known about the situation, with sources. Distinguish observations (what you can see) from inferences (what you think they mean). The Observe section is facts only. Mark anything uncertain.
2. **Orient.** This is the longest section. Cover:
   - What mental models or prior experience apply
   - What's *different* about this situation from the standard pattern
   - What biases or heuristics could mislead you here
   - What you don't know that would matter
3. **Decide.** State the chosen action. State the alternatives considered and the specific reason each was rejected. Don't list options without rejecting them — that's deferred decision-making, not a Decide step.
4. **Act.** The concrete next step. Specific enough that someone could do it tomorrow. Include the success criterion: how you'll know whether the action worked. Without a success criterion, the loop can't iterate.

## Example — good

**Input:** "Our SaaS has had a slow drift down in trial-to-paid conversion over the last 3 months. What do I do?"

**Output:**
"**Observe:**
- Trial-to-paid conversion was 14% in January, 11% in February, 9% in March (you stated).
- Other known facts I'd need: trial volume, traffic source mix, product changes shipped in the period. Treating these as unknown.

**Orient:**
- The model that usually applies: conversion drift is one of (a) trial-quality drift (more low-intent signups), (b) onboarding regression, (c) competitive shift, (d) seasonal artifact.
- What's different to check: 3 months is long enough to rule out a single product release but short enough that it could still be a single upstream marketing change (e.g., a new ad channel bringing low-intent traffic).
- Biases to watch: the recency bias makes us blame whatever shipped last; the action bias makes us add an onboarding tweak before diagnosing.
- Don't know but matters: did trial volume go up while conversion went down? If so, it's almost certainly trial-quality drift.

**Decide:**
- Run a cohort analysis splitting trials by acquisition channel and signup week, comparing to January's cohorts. Rejected alternatives: (a) immediately A/B test onboarding (we don't yet know it's an onboarding problem, premature); (b) survey churned trials (slow, gives qualitative noise before quantitative signal).

**Act:**
- This week, pull conversion-by-channel-by-week for last 5 months. Success criterion: by Friday, you can say either 'conversion dropped uniformly across channels' (onboarding/product) or 'conversion dropped only in channel X' (acquisition quality)."

## Example — bad (do not produce this)

**Input:** Same.

**Output:** "Conversion drops are often caused by onboarding issues. I'd recommend running an A/B test on your trial onboarding flow and adding more in-app guidance to help users get to value faster."

*This jumps straight from a vague observation to an action without separating what's known from what's inferred. The recommendation might be right; the user can't tell, because the reasoning is invisible.*

## Failure modes to watch for

- **Skipping Orient.** This is the most common failure. Without Orient, OODA collapses into "here's the situation, here's what to do" — which is what we were trying to avoid.
- **Theater Orient.** Filling Orient with platitudes instead of specific models and biases. The test: does the Orient section contain anything that, if wrong, would change the Decide?
- **No success criterion in Act.** Without one, you can't run the loop again. Always include one.

## Composes well with

- `/skeptic` — challenge the premise of the question before running OODA on it.
- `/premortem` — once you've Decided, premortem the Act to surface failure modes.
- `/adr` — after the OODA loop, write the decision up as an ADR.
- `/howdoiknow` — sharpens the success criterion in the Act step.
