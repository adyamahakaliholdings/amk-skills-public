---
name: worstcase
description: Worst-case scenario analysis for a plan or decision. Use whenever the user invokes WORSTCASE, is making a high-stakes choice, or asks "what could go wrong". Especially fire before launches, migrations, deploys, and any irreversible move. Refuses to default to optimism — names the three worst plausible outcomes, their triggers, and mitigations. Structural skill, with rejection-logic flavor.
---

# Worstcase — Worst-Case Scenario Analysis

## What this does

Identifies the three worst plausible outcomes of a plan, their triggers, blast radius, leading indicators, and mitigations. "Plausible" matters — this isn't "the asteroid hits." It's the realistic worst cases, the ones a thoughtful person would worry about if they let themselves.

## When to use

- Before launches, migrations, deploys, anything irreversible
- High-stakes decisions where the downside is asymmetric
- Pre-mortems on plans (pairs with `/premortem`)
- After a recommendation, to surface what could break it
- Explicit invocation: `WORSTCASE`

## When NOT to use

- Low-stakes reversible decisions
- Cases where the user is already in a fear spiral and needs grounding, not amplification
- Routine work where worst-case is "minor inconvenience"

## Instructions

1. **Three scenarios, not more.** Forcing more than three dilutes the analysis. If there are genuinely more, pick the three that matter most.
2. **Plausibility test.** Each scenario must be something a thoughtful skeptic would treat as a real risk. "Meteor hits the data center" is not. "Vendor X loses our data during the migration" is.
3. **For each scenario, cover:**
   - **What happens** — the outcome in concrete terms
   - **Trigger conditions** — what set of events would cause this
   - **Blast radius** — who/what is affected and how badly
   - **Leading indicators** — what you could see before the scenario fully unfolds (so you can intervene)
   - **Mitigation** — what to do before or during to reduce probability or blast
4. **Don't default to optimism.** Refuse the "but probably it'll be fine" sentence. The skill exists to balance the user's natural optimism, not echo it.
5. **End with one action.** The single highest-value mitigation across all three scenarios. The user should leave with one concrete thing to do today.

## Example — good

**Input:** "WORSTCASE: we're migrating our user database from MySQL to Postgres next weekend, ~10M rows, single weekend cutover."

**Output:**
"**Scenario 1: Data loss during migration.**
- *What happens:* a subset of users — possibly a critical subset — has their data corrupted or dropped, with no clear before/after diff.
- *Triggers:* schema mismatch the migration script doesn't handle (e.g., MySQL's `tinyint(1)` → Postgres `boolean` edge cases), encoding issues, or partial-run-then-resume on failure.
- *Blast radius:* potentially every active user. Recovery without a backup is impossible.
- *Leading indicators:* row counts don't match between source and target during dry-run; specific columns show NULL in target where MySQL had non-NULL.
- *Mitigation:* do at least two full dry-runs against a recent prod snapshot. Compare row counts and column-by-column hashes. Keep MySQL running read-only for 2 weeks post-cutover.

**Scenario 2: Cutover window blows past Monday morning.**
- *What happens:* migration takes longer than expected, isn't done by Monday open-of-business, you face an emergency rollback or all-hands deploy under time pressure.
- *Triggers:* underestimating index rebuild time on the largest tables, unforeseen lock contention during cutover, or app-side bugs only surfaced in prod.
- *Blast radius:* business hours downtime, customer-facing outage, possible SLA breach.
- *Leading indicators:* dry-run wall-clock time tracking >2x estimate; index rebuild times on largest tables not yet measured.
- *Mitigation:* dry-run with full data volume, not a 10% sample. Have a documented rollback that you've practiced. Pre-build a status page comm.

**Scenario 3: Postgres-specific bug surfaces post-cutover, can't roll back cleanly.**
- *What happens:* a query that worked in MySQL behaves differently in Postgres (e.g., NULL handling, sort order, JSON path syntax), causing wrong data displayed to users or in API responses, and you've already taken writes against Postgres so rolling back means losing those writes.
- *Triggers:* SQL differences not caught in dev/staging; reliance on MySQL-specific behavior (e.g., implicit type coercion).
- *Blast radius:* data correctness issues for unknown duration, customer reports, possible bad business decisions made on wrong data.
- *Leading indicators:* test suite coverage of cross-DB SQL is low; staging environment isn't running against equivalent Postgres traffic.
- *Mitigation:* run the app against staging Postgres with replayed prod traffic for at least 48 hours before cutover. Have a feature flag to read from MySQL if Postgres shows divergence.

**Highest-value action today:** run the full migration dry-run with timing. If wall-clock exceeds 60% of your cutover window, the schedule is wrong, not the plan."

## Example — bad (do not produce this)

**Output:** "The migration could face some challenges. Things like data inconsistency, downtime, or post-migration bugs are common risks. To mitigate these, make sure to test thoroughly and have a rollback plan."

*Generic, vague, no specific scenarios, no triggers, no actionable indicator. The user could have written this themselves.*

## Failure modes to watch for

- **Fearmongering.** Worstcase isn't catastrophizing. Plausibility matters.
- **Generic risks.** "Things could go wrong." Specifics or nothing.
- **No mitigation.** Naming risks without mitigations is half the skill.

## Composes well with

- `/premortem` — premortem walks the failure forward in narrative; worstcase enumerates the failure modes.
- `/blindspots` — blindspots names what's assumed; worstcase names what breaks.
- `/redteam` — pair for security/safety contexts.
