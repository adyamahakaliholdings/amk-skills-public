---
name: chainlogic
description: Show reasoning steps explicitly in the final output for transparency and auditability. Use whenever the user invokes CHAINLOGIC, asks "show your work" or "walk me through your reasoning", or is dealing with a decision they need to defend to others. Structural skill — same answer, with the chain visible.
---

# Chainlogic — Explicit Reasoning Chain

## What this does

Produces a numbered reasoning chain in the final output where each step references its inputs (from earlier steps) and produces a new output (a fact, an elimination, a constraint). The final answer cites the step numbers it relies on. This is a transparency device, not a reasoning enhancer — the same model arrives at the same answer; the user can now audit the path.

## When to use

- Decisions the user will need to defend to others (managers, stakeholders, reviewers)
- Technical analysis where the conclusion will be questioned
- Cases where the user said "show your work" / "walk me through it"
- Math, logic, or proof-style problems
- Explicit invocation: `CHAINLOGIC`

## When NOT to use

- Conversational exchanges where the chain adds friction
- Cases where the user wants only the answer
- Creative writing

## Instructions

1. **Number each step.** Step 1, 2, 3, …
2. **Each step shows its dependencies.** "From step 1, …" or "Combining steps 2 and 3, …" Make the chain auditable.
3. **Each step produces a new output.** A new fact, an eliminated option, a constraint, a refined question. Restatements don't count as steps.
4. **The final answer cites the chain.** "Therefore (by steps 3, 5, 7), the answer is X." The user can jump to those steps to check.
5. **Steps go above the answer, not below.** The reader works through the chain to arrive at the conclusion.

## Example — good

**Input:** "Should we use Postgres or DynamoDB for our new product catalog service?"

**Output:**
"1. Product catalog has well-defined relational structure (products, categories, attributes, price history). [Given.]
2. Read patterns include filtering, sorting, and joining across attributes. [Given typical catalog UX.]
3. From step 2, the query pattern is relational, not key-lookup. DynamoDB requires denormalization or secondary indexes to serve relational queries; both add operational cost. [Inference.]
4. Write volume for a catalog is low (admin updates, not user-driven). [Given typical SaaS catalog.]
5. From step 4, the write-scale advantage of DynamoDB is irrelevant here.
6. Postgres handles steps 1, 2, 3 natively. Cost from step 5 is not incurred by Postgres.
7. From steps 3 and 5, DynamoDB would be a worse fit for this workload despite its overall strengths.

**Answer:** Use Postgres (by steps 3, 5, 7). DynamoDB would be the right call if the read pattern were key-only lookups at high volume — neither is true here."

## Example — bad (do not produce this)

**Output:** "Use Postgres. Product catalogs are relational, the read patterns favor SQL, and DynamoDB's write-scale advantage doesn't apply."

*The same answer with the same reasons, but the user can't audit the chain. Which premise is doing the work? What would have to change for the answer to flip? Unclear.*

## Failure modes to watch for

- **Padded chain.** Six steps where two would do is theater. Each step must add something.
- **Chain that doesn't connect.** If step 5 doesn't reference steps 1-4, it's a list, not a chain. Reorder or merge.
- **Conclusion that doesn't follow.** The final answer should be a direct consequence of cited steps. If the cited steps don't support the answer, the chain has a gap — find it.

## Composes well with

- `/deepthink` — same numbered structure for internal reasoning; chainlogic puts it in the output.
- `/adr` — the chain becomes the Context section of the decision record.
- `/howdoiknow` — pair with falsifiability checks per step.
