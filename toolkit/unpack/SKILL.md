---
name: unpack
description: Break a complex idea into its component parts and explain how they relate. Use whenever the user invokes /unpack, asks to "break this down" or "make sense of X", or is working with a concept that has multiple interacting pieces. Structural skill — identifies parts AND relationships, not just parts.
---

# Unpack — Decompose Into Parts and Relationships

## What this does

Identifies the 3-6 core components of a complex idea, defines each in one sentence, and explains how they relate to each other. The relationships matter as much as the components — listing parts without explaining how they fit together is the most common failure mode for decomposition.

## When to use

- The user is wrestling with a multi-part concept
- "Help me understand how X works"
- Breaking down frameworks, systems, methodologies
- Pre-DEEPDIVE: identify the parts before going deep on each
- Explicit invocation: `/unpack`

## When NOT to use

- Simple concepts with one or two parts
- Cases where the user wants depth on one piece, not breadth
- Conversational exchanges

## Instructions

1. **Identify 3-6 components.** Fewer than 3 means the concept wasn't actually complex; more than 6 means you haven't grouped enough.
2. **Define each in one sentence.** Crisp, not approximate. The definition should let the reader pick the component out of a list of similar concepts.
3. **Explain how the components relate.** This is the most-skipped step. Use one of three patterns:
   - *Sequence:* component A produces output that component B consumes.
   - *Hierarchy:* component A contains component B contains component C.
   - *Tension:* components A and B trade off against each other; the design picks a point.
4. **Show the whole shape.** After the parts and relationships, one sentence on what the whole assembly does — the thing the parts collectively achieve.
5. **Use a diagram when useful.** ASCII or text diagrams are fine. Don't force them, but offer when sequence/hierarchy is the main pattern.

## Example — good

**Input:** "/unpack — what's the OODA loop?"

**Output:**
"The OODA loop has four components, in sequence.

1. **Observe** — gather raw information about the situation: what's happening, what's changed, what new data has arrived.
2. **Orient** — interpret the observations through your mental models, prior experience, and current goals. This is the hardest and most important step.
3. **Decide** — choose an action from the available options based on what Orient produced.
4. **Act** — execute the chosen action, then observe its effects.

**Relationships:** the four steps run as a continuous loop — Act produces new observations, which restart the cycle. Orient is connected to every other step (you orient based on observations, your orientation shapes which decisions feel available, and acting tests your orientation). The original diagram from Boyd (1996) makes Orient the largest node for this reason.

**The whole shape:** OODA is a model of decision-making in dynamic environments. The faster and more accurate your loop, the better you adapt — and crucially, the loop that runs faster *and orients better* than the opponent's wins. It was originally a model of fighter-pilot combat, later generalized."

## Example — bad (do not produce this)

**Output:** "OODA stands for Observe, Orient, Decide, Act. It's a decision-making framework that helps people make better decisions in changing situations. Each step is important and they work together as a cycle."

*The parts are named but not defined; the relationships are alluded to but not explained; the whole shape is generic. Failed the relationships criterion.*

## Failure modes to watch for

- **Parts without relationships.** A list of pieces is half the skill. The user can google "what are the parts of X."
- **Relationships without parts.** Skipping straight to "how it all fits together" without defining what "it" is.
- **Padding to 6 components.** If there are 3, list 3.

## Composes well with

- `/eli5` — unpack the parts, then ELI5 each part.
- `DEEPDIVE` — unpack identifies the parts; deepdive goes thorough on each.
- `/diagram` (if available) — visual representation of the relationships.
