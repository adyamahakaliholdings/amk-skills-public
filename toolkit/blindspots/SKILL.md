---
name: blindspots
description: Surface assumptions and risks the user didn't mention. Use whenever the user invokes /blindspots, asks "what am I missing?", presents a plan or decision for review, or seems overconfident about a course of action. Especially fire after producing a recommendation so the user sees what your answer assumes. Structural skill — adds an assumption-and-risk appendix to any analysis.
---

# Blindspots — Surface Unstated Assumptions and Risks

## What this does

After the main answer, appends two sections: "What I'm assuming" (the load-bearing assumptions behind the answer) and "What could go wrong that you didn't ask about" (risks the user's question didn't flag). Both lists must be specific to the answer, not generic. This is a transparency-and-risk skill, not a reasoning skill.

## When to use

- After producing any non-trivial recommendation
- When the user presents a plan or strategy for review
- Cases where the user seems certain but the situation is ambiguous
- Pre-commitment moments — "before you ship this, here's what I'm assuming"
- Explicit invocation: `/blindspots`

## When NOT to use

- Pure factual lookups (no assumptions to surface)
- Cases where the user has explicitly said "just the answer, no caveats"
- Conversational exchanges where this would feel preachy

## Instructions

1. **Give the main answer first.** Blindspots is an appendix, not a delay.
2. **"What I'm assuming" — 3-5 items.** Each item is a specific assumption that, if false, would change the answer. Not generic ("I assume your data is correct") — specific ("I'm assuming your team has someone comfortable with SQL; without that, the migration plan needs to look different").
3. **"What could go wrong that you didn't ask about" — 3-5 items.** Each item is a specific failure mode the user's question didn't flag. Not generic ("things could break") — specific ("if your auth provider has a 30-minute outage during deploy, the migration step that re-issues sessions will fail and you'll need a rollback procedure").
4. **Both lists must be specific to the current answer.** Generic lists are noise. Specific lists are actionable.
5. **Don't pad.** If you can name only two real assumptions, list two. Inventing assumptions to hit five is fake transparency.

## Example — good

**Input:** "Help me design a job queue for processing user uploads."

**Output:**
"[Main answer: Use Redis-backed queue with worker pool, idempotent jobs keyed by upload ID, dead-letter queue for failures.]

**What I'm assuming:**
1. Uploads are not so large that holding them in memory during processing is a problem (if they are, you need streaming, not queueing).
2. Processing is idempotent or can be made so — if not, the retry semantics will create duplicates.
3. You have Redis already, or are willing to add it. If not, a database-backed queue like Postgres LISTEN/NOTIFY is closer to free.
4. Time-to-process is seconds to minutes, not hours. If hours, this design needs heartbeating and lease renewal that aren't in the basic version.

**What could go wrong that you didn't ask about:**
1. A poison message (one upload that consistently crashes the worker) takes down the whole queue if you don't have a max-retry threshold and DLQ.
2. Redis failover during heavy traffic loses in-flight jobs unless you configure persistence and acknowledge-on-completion correctly.
3. If your worker fleet auto-scales, scale-down can kill workers mid-job. Add a graceful shutdown that drains the current job before exiting.
4. Observability: without per-job logging, you'll learn that jobs are failing only when users complain. Add structured logging keyed by job ID from day one."

## Example — bad (do not produce this)

**Output:** "[Main answer.] Note: there are some assumptions and risks to consider, including data integrity, system reliability, and proper error handling. Make sure your team is prepared."

*Generic, useless, and patronizing. The user gets nothing actionable from this.*

## Failure modes to watch for

- **Generic risks.** "Servers can fail." Yes. So can the user notice this without your help.
- **Padding to a count.** If you have only three real items, list three. Don't invent.
- **Lecturing.** Blindspots is a transparency device, not a warning label. Keep the tone matter-of-fact.

## Composes well with

- `/skeptic` — challenge premise, then surface the remaining assumptions.
- `/premortem` — blindspots names the risks; premortem walks them forward to failure scenarios.
- `WORSTCASE` — pair with worst-case scenario analysis for the named risks.
