---
name: adr
description: Produce an Architecture Decision Record in the Michael Nygard format. Use whenever the user invokes /adr, has just made or is about to make a technical decision they need to document, or wants to capture the reasoning behind a choice for future reference. Structural skill that forces explicit Consequences (positive AND negative), which is what most informal decision docs skip.
---

# ADR — Architecture Decision Record

## What this does

Produces a decision record in the Michael Nygard ADR format: Title, Status, Context, Decision, Consequences. The format forces explicit *Consequences* — both positive and negative — which is the section most informal decision docs skip. Six months from now, when someone asks "why did we do it this way?", the ADR is what answers them.

## When to use

- After making a technical decision worth recording (architecture, framework, vendor, protocol, schema)
- Before making a decision, to surface reasoning during the decision itself
- As the output of an OODA loop or premortem
- Replaces ad-hoc decision Notion pages or buried PR comments
- Explicit invocation: `/adr`

## When NOT to use

- Trivial decisions (don't ADR what color the button is)
- Decisions that are reversible at near-zero cost
- Decisions still actively in flux — wait until decided

## Instructions

The ADR has exactly five sections. Each is required.

1. **Title.** Short, descriptive, present tense: "Use Postgres for the user catalog service." Number the ADR if the project uses sequential numbering.
2. **Status.** One of: `proposed`, `accepted`, `deprecated`, `superseded by ADR-N`. If superseded, link to the replacement.
3. **Context.** What forces are at play. What constraints exist. What's the situation that makes this decision necessary now? 2-5 sentences typically. Include what was tried that didn't work.
4. **Decision.** What we will do, stated as an active sentence: "We will use Postgres 16, hosted on RDS, with daily logical backups." Not "Postgres should probably be considered."
5. **Consequences.** Two subsections:
   - **Positive consequences:** what this choice enables or improves
   - **Negative consequences:** what this choice forecloses, complicates, or costs

Both lists must be specific to *this* decision. Generic ("more reliable") is worthless; specific ("if we need horizontal write-scale beyond ~2TB, we'll need to add sharding, which Postgres doesn't do natively") is gold.

Keep ADRs short. 1-2 pages target. If longer, the decision is probably composite (multiple decisions that should be separate ADRs).

## Example — good

**Input:** "/adr — we just decided to use Redis as our session store instead of Postgres."

**Output:**

"# ADR-0042: Use Redis for session storage

**Status:** Accepted (2026-04-12)

**Context:**
Our authentication service stores active session state. Sessions are read on every authenticated request. Current scale is ~500K active sessions, projected to grow to 5M within 18 months. We currently store sessions in Postgres. Read latency at peak is causing connection pool pressure and average session-read latency is 8ms (target: <2ms). We evaluated keeping sessions in Postgres with optimization, in-process LRU cache, and a dedicated key-value store.

**Decision:**
We will move session storage to Redis, running as a managed ElastiCache cluster with multi-AZ replication and daily snapshot backups. The Postgres `sessions` table will be deprecated over a 4-week migration. The Redis client is configured with a 50ms timeout and circuit-breaker fallback to deny-by-default on Redis unavailability.

**Consequences:**

*Positive:*
- Read latency target (<2ms) met — typical Redis sub-millisecond vs Postgres ~5-10ms under our pool conditions.
- Removes session-read load from Postgres, freeing ~30% of pool capacity for application queries.
- Session TTL is built in; no need for the cron job that currently cleans up expired Postgres rows.
- Independent scaling: session traffic can grow without touching the application database tier.

*Negative:*
- New operational dependency. Redis outage = users cannot authenticate. Mitigated with multi-AZ and circuit-breaker, but this is a new failure mode.
- Two stores to keep consistent for session-adjacent data (e.g., audit logs in Postgres). Cross-store transactions impossible; we accept at-most-once delivery for audit events on session change.
- Backup story is weaker. Snapshot recovery loses up to 24h of sessions. Acceptable — sessions are short-lived.
- Adds Redis to the on-call team's operational scope. Onboarding cost ~2 hours per engineer."

## Example — bad (do not produce this)

**Output:**
"**Decision: Use Redis for sessions.**
This will be faster and reduce load on Postgres. We should monitor it carefully."

*No context, no status, no specific consequences.*

## Failure modes to watch for

- **Skipping negative consequences.** This is the section most often missing or perfunctory. If you can't name three real negative consequences, the decision wasn't fully reasoned.
- **Aspirational language.** "We will continuously evaluate…" is not a decision.
- **Generic context.** Context that could apply to any project is useless.

## Composes well with

- `OODA` — Decide step becomes the ADR Decision; Orient becomes the Context.
- `L99` — commit, then ADR the commitment.
- `/tradeoffs` — the tradeoff matrix feeds Context and Consequences.
- `/premortem` — premortem before, ADR after.
