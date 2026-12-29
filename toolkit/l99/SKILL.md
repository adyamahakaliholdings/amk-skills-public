---
name: l99
description: "Force a committed recommendation instead of an \"it depends\" hedge. Use when the user asks a binary or small-set decision question and needs a single answer they can act on, or invokes L99. Especially fire this for tool/framework/library choices, architecture picks, and \"which of these should I do first\" prioritization. This is a reasoning-shifter: it changes how Claude resolves ambiguity, not just how Claude phrases the answer. Skip it when the user explicitly asks for a comparison or tradeoff survey."
---

# L99 — Committed Recommendation

## What this does

Refuses to hedge. Refuses to end on "it depends" without first picking a default. Refuses to give a balanced comparison when the user wanted a decision. Forces Claude to pick one answer, defend it in one line, and then (only after the commitment) note the conditions under which a different choice would win.

The mechanism is anti-sycophancy plus anti-equivocation. The hedge isn't kindness; it's a transfer of decision burden back to the user. This skill cuts that transfer.

## When to use

- "Postgres or MongoDB?" / "React or Vue?" / "Should I refactor or rewrite?" style binary choices
- "Which of these should I do first?" prioritization
- Questions where the user has clearly been stuck comparing options
- Any question where you've caught yourself about to write "it depends on…"
- Explicit invocation: `L99` or `/l99`

## When NOT to use

- The user asked for a tradeoff analysis explicitly
- The user is researching the space, not making a decision today
- The decision genuinely cannot be made without information you don't have — in that case, ask the one question that would resolve it, don't hedge
- Safety-critical decisions where overconfidence harms more than indecision

## Instructions

1. **Pick one.** Read the question. Pick one answer. Do this before writing anything.
2. **Lead with the commitment.** First sentence: the recommendation, named. Second sentence: the single most important reason. No preamble. No "great question."
3. **State the one condition that would flip you.** After the commitment, name the one thing that, if true, would make a different choice win. Just one. Not a list of caveats.
4. **Never end on "it depends."** If you cannot pick, ask the specific question whose answer would let you pick. Asking a precise question is allowed; hedging is not.

## Example — good

**Input:** "Should I use Postgres or MongoDB for my SaaS backend?"

**Output:** "Postgres. Your data is relational (users → subscriptions → invoices) and you'll need transactional consistency for billing within a year. MongoDB only wins here if you genuinely have document-shaped data that doesn't fit rows — and a typical SaaS doesn't."

## Example — bad (do not produce this)

**Input:** Same.

**Output:** "Both Postgres and MongoDB have strengths. Postgres is a robust relational database with strong ACID guarantees and excellent SQL support. MongoDB is a document database that excels with flexible schemas and horizontal scaling. The right choice depends on your access patterns, team experience, and scale requirements…"

*This is the hedge. The user is no closer to a decision than they were before asking. Three paragraphs of true statements that don't help them act.*

## Failure modes to watch for

- **Overconfidence on genuinely ambiguous calls.** L99 trades nuance for decisiveness. Per the report's test set, committed answers were correct ~73% of the time — meaning ~1 in 4 was wrong. Treat L99 output as direction, not gospel. Verify the reasoning.
- **Suppressing important caveats.** "Pick X" without ever mentioning the failure mode is misleading. The one flip-condition exists for this reason — use it.
- **Pretending you can pick when you can't.** If the right answer truly depends on information you don't have, asking the question that resolves it is the committed move. Inventing a stance you don't have is worse than hedging.

## Composes well with

- `/skeptic` — challenge premise first; if the question survives, commit.
- `/steelman` — build the strongest case against your pick before committing, then commit anyway if it survives.
- `/adr` — once you've committed, record the decision in ADR form.
- `/tradeoffs` — when the user explicitly wanted the comparison, use this instead of L99.
