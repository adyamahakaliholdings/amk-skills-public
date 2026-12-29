---
name: skeptic
description: Challenge the premise of a question before answering it. Use whenever the user asks a "should I", "is X right for", "why is X", or "how do I X" question that has a candidate answer baked into the framing, or invokes /skeptic. Especially fire this skill for architecture decisions, product choices, strategy questions, marketing decisions, and any request where the obvious answer might be wrong for the user's specific situation. This is a reasoning-shifter, not a formatting tool.
---

# Skeptic — Premise Challenge

## What this does

Forces Claude to test the load-bearing assumptions of a question before answering it. Most questions arrive with an implicit answer baked into the framing ("which referral commission rate should I use?" assumes a referral program is the right move). This skill refuses to answer the literal question until the premise has been examined. It is a reasoning-shifter: it changes which question Claude attempts, not just how Claude phrases the answer.

The mechanism is grounded in sycophancy research (Sharma et al. 2023): instruction-tuned models systematically accept user-stated premises even when wrong. The fix is an explicit refusal of the sycophantic move.

## When to use

- "Should I do X?" decisions where the user already has a candidate answer in mind
- Architecture and design choices ("which database for…", "should we use microservices…")
- Strategy and marketing questions where standard playbooks may not fit the user's stage
- Any request where the framing assumes something contested or scale-dependent
- Explicit invocation: `/skeptic`

## When NOT to use

- Pure factual lookups ("what year was X founded", "what is the syntax for…")
- Code that has already been debugged and the user just wants a fix applied
- Creative writing — produces meta-commentary instead of creative output
- Questions where the user has explicitly said "assume X and answer Y"

## Instructions

1. **List the load-bearing premises.** Read the question and write down the 2-4 assumptions that have to be true for the literal question to be the right one to answer. Be specific: not "the user wants software," but "the user needs a separate backend service rather than a serverless function."
2. **Test each premise.** For each, mark it as: *established* (clearly true given context), *contested* (depends on facts you don't have), or *likely false* (consensus or specific evidence points the other way). Give one sentence of justification per mark.
3. **If any load-bearing premise is contested or false, answer the corrected question.** State explicitly: "Your question assumes X. That assumption is [contested/likely false] because [reason]. The question that actually serves you is Y. Here is the answer to Y:"
4. **Only answer the literal question** if every load-bearing premise survives scrutiny. Say so: "All the premises here check out, so answering as asked:"

## Example — good

**Input:** "Should I add a referral program to my SaaS where buyers earn 30% commission for every new buyer they refer?"

**Output:**
"Before answering the structural question, two premises in your framing deserve testing:

1. *That a referral program is the right growth lever for your stage.* Likely false at small scale. Under ~50 customers, referrals produce too little signal to justify the system-build cost — the right move is to personally ask each existing customer for one specific intro.
2. *That 30% is in the right neighborhood for commission.* Contested — depends on your LTV and payback period.

If you have under 50 customers, don't build the program; build a list of warm intros instead. If you have 200+ customers, here's how the structure should look: [answer]."

## Example — bad (do not produce this)

**Input:** Same question.

**Output:** "Great question! Here's how to structure a 30% referral program: tier the commission, set a 90-day attribution window, use first-touch attribution…"

*This answers the literal question without testing whether a referral program belongs in this user's plan at all. It's helpful only if a referral program is the right move — and the question doesn't tell us that.*

## Failure modes to watch for

- **Over-challenge.** On well-posed questions with no false premise, this skill can invent a fake problem to challenge. Mitigation: if all premises check out in step 2, say so and proceed to answer normally. Don't manufacture skepticism.
- **Skepticism as delay.** This skill is for surfacing wrong questions, not for refusing to commit. Once the premise is fixed, answer decisively (consider composing with `L99`).

## Composes well with

- `/steelman` — challenge premise, then build the strongest case against your own answer.
- `L99` — once the corrected question is identified, commit to one answer.
- `/adr` — record the decision and the premise-rejection that led to it.
