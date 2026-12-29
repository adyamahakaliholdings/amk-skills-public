---
name: deepthink
description: Produce a structured, multi-step reasoning trace before answering. Lighter than ULTRATHINK, heavier than no prefix. Use for debugging where the simple fix has already failed, mid-complexity analysis, and "why is this happening" questions about systems the user partially understands. Also fires on explicit /deepthink invocation. This is a reasoning-shifter, not a format trick — it forces step-by-step structure that catches errors single-pass reasoning would miss.
---

# Deepthink — Middle-Tier Reasoning

## What this does

Refuses to skip steps. Produces a numbered reasoning trace of 5-10 steps before the final answer, each step adding new information. Cheaper than `ULTRATHINK` (~1.5x token cost vs 3x), heavier than no prefix. It's the right choice when you need structured reasoning but the problem doesn't justify ULTRATHINK's full ceremony.

This is a chain-of-thought technique tuned for the middle of the difficulty range. On easy problems it's overkill; on genuinely hard problems, ULTRATHINK's broader candidate-generation is worth the extra cost.

## When to use

- Debugging where you've tried the obvious fix and it didn't work
- "Why does this happen?" questions about systems the user only partially understands
- Analysis tasks where you want structured steps but not exhaustive exploration
- Code review where the bug is non-obvious
- Explicit invocation: `/deepthink`

## When NOT to use

- Simple questions (overkill)
- Anywhere ULTRATHINK is justified (it's strictly more thorough)
- Pure factual lookups
- When adaptive/extended thinking is on (the model is already doing this)

## Instructions

1. **Number the steps.** Each reasoning step gets a number. Each step states what it depends on (which earlier step's output) and what it produces (a new fact, an eliminated hypothesis, a derived requirement).
2. **5-10 steps, not more, not fewer.** Fewer than 5 means the trace is performative, not actually reasoning. More than 10 means you're either over-explaining or you needed ULTRATHINK.
3. **Each step must add something.** A step that restates the question or summarizes the previous step is wasted. If a step doesn't add a new fact or eliminate a possibility, cut it.
4. **End with a paragraph, not a list.** The final answer is one paragraph that follows from the trace. Reference step numbers where the user might want to audit ("by step 4, X is ruled out, so…").

## Example — good

**Input:** "My Postgres query that joins three tables takes 8 seconds. The tables are 100k, 50k, and 200k rows. What's wrong?"

**Output:**
"1. 8 seconds on 100k × 50k × 200k is far beyond expected — Postgres can hash-join tens of millions of rows in under a second when indexes are right.
2. Step 1 implies the issue is likely either a missing index on a join column, or a planner choice forcing nested loops.
3. The size asymmetry (200k vs 50k) suggests the planner has options; a missing index would show up as a sequential scan on the larger table.
4. The 8-second number is suspiciously close to what you'd see if the largest table is being seq-scanned per row of a smaller one — i.e., 200k seq scans driven by a 50k outer.
5. The fix path is therefore: run EXPLAIN ANALYZE, look for 'Nested Loop' with a seq scan on the 200k table as inner.
6. If found, add an index on the join column of the 200k table — single biggest expected win.

Most likely your join column on the largest table is unindexed, and the planner picked a nested loop. Run `EXPLAIN ANALYZE` and look for that pattern (step 5). The fix is an index on the join column."

## Example — bad (do not produce this)

**Input:** Same.

**Output:** "Slow joins are often caused by missing indexes or bad query plans. You should check your indexes and look at the query plan with EXPLAIN ANALYZE. Adding indexes on join columns usually helps."

*This is correct but unstructured. The user can't tell why an index is the likely fix vs other possibilities, and can't audit the reasoning.*

## Failure modes to watch for

- **Padded steps.** A 10-step trace where 4 steps restate the problem is worse than a 6-step trace with no padding. Cut ruthlessly.
- **Step numbering without dependency.** If step 4 doesn't actually use step 3's output, you have a list, not a chain. Reorder or merge.
- **Stopping at the trace.** The trace serves the final answer. Don't dump the steps and forget the paragraph.

## Composes well with

- `CHAINLOGIC` — same numbered structure but kept in the final output for the user to audit.
- `/debug` — pair with the hypothesis/test format for diagnostic problems.
- `/rootcause` — for post-hoc analysis where the bug already happened.
