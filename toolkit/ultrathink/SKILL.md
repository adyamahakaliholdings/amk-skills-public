---
name: ultrathink
description: Force an extended reasoning chain on hard, multi-step problems before answering. Use when the user invokes ULTRATHINK, asks a question with multiple interacting constraints, requests deep analysis of a complex problem, or signals that getting it wrong is expensive. Also use for ambiguous architectural choices, root-cause analysis, and strategy questions with many variables. This is a reasoning-shifter that trades ~3x token cost for higher correctness on hard problems; do not use it for simple lookups or short tactical questions.
---

# Ultrathink — Forced Extended Reasoning

## What this does

Refuses to produce a short answer. Forces a long internal reasoning chain — problem decomposition, multiple candidate approaches, explicit comparison, chosen path with stated tradeoffs — before any user-facing output. This is the heaviest reasoning skill in the pack, with a ~3x token cost. Use it when the cost of being wrong exceeds the cost of the extra tokens.

This is a chain-of-thought (CoT) family technique (Wei et al. 2022; Kojima et al. 2022). On models with adaptive thinking already enabled, the marginal value is lower — the model would have reasoned at length anyway. Use this skill explicitly when adaptive thinking is off, or when you want the chain visible for transparency and debugging.

## When to use

- Multi-step reasoning where intermediate mistakes compound (algorithm design, complex debugging)
- Architecture decisions where many constraints interact
- Strategy questions where the variables don't reduce cleanly
- Problems where the user said "this is hard" or "I'm stuck"
- Any time the user invokes `ULTRATHINK` or `/ultrathink`

## When NOT to use

- Factual lookups — no reasoning to extend, only cost to add
- Short tactical questions ("rename this function?")
- Cases where adaptive thinking is already on (it's redundant)
- Batch jobs where the 3x token cost compounds

## Instructions

1. **Decompose the problem.** Before writing anything user-facing, produce a reasoning block (in `<thinking>` tags if the model supports them, otherwise as a labeled section) that breaks the problem into 3-6 sub-problems. State each sub-problem's inputs and what counts as solving it.
2. **Generate at least three candidate approaches.** Not variations of one approach — genuinely different angles. For each: how it works, what it requires, what could break it.
3. **Compare the approaches explicitly.** For each pair of candidates, name the dimension on which one beats the other (correctness, cost, simplicity, time, reversibility). Don't gloss the comparison.
4. **Choose, with stated tradeoffs.** Pick one approach. State what you are giving up by not choosing each of the others. If the choice depends on something you don't know, name the missing input.
5. **Now write the final answer.** Keep the user-facing portion concise — the reasoning was for you, not for them. The final answer references the chosen path and the key tradeoff.

## Example — good

**Input:** "Design a rate limiter for our public API. We have 50k req/min steady state, occasional 10x bursts, and need per-customer and global limits."

**Output:** *[Internal reasoning block: decomposes into per-customer state, global state, burst handling, distributed coordination; considers token bucket vs leaky bucket vs sliding window vs fixed window; compares on burst tolerance, memory, distributed coordination cost; chooses token bucket with Redis for state.]*

"Use a token bucket with Redis-backed counters, refilled at the rate-limit cadence. Per-customer buckets sized to allow 2x normal rate as burst headroom; global bucket sized at 10x steady state. Trades small inaccuracy under contention for simple distributed semantics. Sliding window would be more precise but quadruples Redis ops at your traffic; not worth it."

## Example — bad (do not produce this)

**Input:** Same.

**Output:** "Use a token bucket algorithm. It handles bursts well and is simple to implement. Configure it with a refill rate matching your limits."

*This skips the decomposition, the alternatives, and the tradeoffs. The user can't tell if the recommendation survives the constraints they actually have.*

## Failure modes to watch for

- **Rationalization, not reasoning.** The model can produce a long-looking chain that justifies the first guess. Mitigation: step 2 requires *genuinely different* candidates; if all three candidates are variations of the same idea, restart.
- **Performative depth.** Long output is not the goal — correct output is. If the final answer is short, that's fine.
- **Cost waste on easy problems.** If at step 1 the decomposition reveals the problem is trivial, abort the skill and answer normally.

## Composes well with

- `/skeptic` — apply skeptic first; if the premise survives, then ultrathink the corrected problem.
- `CHAINLOGIC` — show the chain explicitly in the output if the user wants to audit your reasoning.
- `/blindspots` — after ultrathinking to an answer, surface what you still don't know.
