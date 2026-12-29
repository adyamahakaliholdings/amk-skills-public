---
name: compare
description: Produce a side-by-side comparison ending with a named winner. Use whenever the user invokes COMPARE, asks "X vs Y", or wants to choose between options. Refuses to end the comparison without picking a winner and stating the one condition under which a different choice would win. Structural skill — preserves the comparison format the user asked for while still being decisive.
---

# Compare — Side-by-Side With a Winner

## What this does

Produces a structured comparison of 2-5 options on consistent dimensions, ending with a single named winner and the one condition under which a different choice would win. This is the comparison-format counterpart to `L99`. The user asked to see the comparison; this skill provides it without ending in indecisive hedge.

## When to use

- "X vs Y" questions where the user wants to see both sides
- "Which of [A, B, C] should I…" with 2-5 options
- Tool evaluations, vendor selections, technology choices
- Explicit invocation: `COMPARE`

## When NOT to use

- The user wanted just a recommendation (use `L99` instead)
- More than 5 options (compress the field first, then compare the survivors)
- Cases where the options aren't actually comparable (apples-and-tractors)

## Instructions

1. **Pick the dimensions before evaluating.** 3-6 evaluation dimensions, named explicitly: correctness, performance, cost, simplicity, time-to-ship, reversibility, ecosystem maturity, etc. Choose dimensions that matter for the user's actual decision.
2. **Evaluate every option on every dimension.** Don't skip cells. If a dimension doesn't apply to one option, say so explicitly.
3. **Use parallel structure.** Each cell is one sentence or one phrase. The reader should be able to scan a row across all options.
4. **Pick a winner.** After the comparison, state: "Winner: X." One sentence on why.
5. **State the one flip-condition.** "Pick Y instead only if [specific condition]." This is the diagnostic that tells the user which assumption their choice depends on.
6. **Don't end on "it depends."** If you cannot pick, ask the specific question whose answer would let you pick.

## Example — good

**Input:** "COMPARE: SQLite, Postgres, MySQL for a new SaaS product."

**Output:**
"| Dimension | SQLite | Postgres | MySQL |
|---|---|---|---|
| Concurrency model | Single-writer, file-locked | MVCC, true multi-writer | MVCC, true multi-writer |
| Operational cost | Zero — no server | Medium — managed services available | Medium — managed services available |
| Feature richness | Minimal | Maximal (JSON, full-text, GIS, etc.) | Strong, slightly less than Postgres |
| Replication | Limited (LiteFS, etc., niche) | Mature (streaming, logical) | Mature (binlog-based) |
| Ecosystem for SaaS | Limited | Largest in 2026 | Strong but trailing |
| Migration cost later | High (you'll eventually outgrow) | None for normal growth | None for normal growth |

**Winner:** Postgres. Best feature set for SaaS workloads, mature managed offerings (RDS, Neon, Supabase), and you won't outgrow it. The ecosystem advantage compounds over years.

**Pick SQLite instead only if** this is a single-user desktop or mobile app — concurrency makes it wrong for a SaaS backend.
**Pick MySQL instead only if** you have specific team expertise in MySQL operations and no Postgres skills — Postgres's features and tooling have surpassed MySQL for typical SaaS use cases."

## Example — bad (do not produce this)

**Output:** "All three are solid choices. SQLite is great for simplicity. Postgres has the most features. MySQL has been around for a long time. The right choice depends on your specific needs, team experience, and future requirements."

*Three sentences of true statements that don't compare and don't pick.*

## Failure modes to watch for

- **Asymmetric dimensions.** Listing only the dimensions where your chosen option wins. Test: pick dimensions before scoring, not after.
- **Vague cells.** "It's good." → useless. Be specific.
- **No winner.** The whole point. If you can't pick, ask a clarifying question or use a different skill.

## Composes well with

- `L99` — when the user wanted just the answer, not the comparison.
- `/tradeoffs` — when the user wants the comparison with explicit axis scores.
- `/adr` — record the comparison's winner as a decision.
