---
name: debug
description: Diagnose problems by producing ranked hypotheses with the cheapest test for each. Use whenever the user invokes /debug, describes a bug or unexpected behavior, says "why is X happening", or asks for help diagnosing an issue. Structural skill that forces hypothesis-and-test thinking instead of jumping to fixes.
---

# Debug — Hypothesis + Test

## What this does

Refuses to propose a fix before identifying what's wrong. Produces a ranked list of hypotheses, with the cheapest falsifying test for each, and a recommended first test. The goal is to narrow the failure space efficiently, not to guess at solutions.

## When to use

- User describes a bug, unexpected behavior, or "something's off"
- "Why is X happening?" questions about systems
- Diagnostic problems where the cause isn't obvious
- Performance investigations
- Explicit invocation: `/debug`

## When NOT to use

- Root-cause post-mortems (use `/rootcause` instead — that's for after the fact)
- Cases where the user already knows the cause and wants the fix
- Bug reproductions where the symptom is already isolated

## Instructions

Produce four sections:

1. **Symptom.** State what's observed in concrete terms. Distinguish what the user reported from what you're inferring. If anything is ambiguous, mark it.
2. **Hypotheses (ranked).** 2-4 candidate causes, ranked by combined likelihood and ease-of-test. Each hypothesis is one sentence.
3. **Test for each hypothesis.** The cheapest action that would falsify (or confirm) the hypothesis. Cheapest means lowest cost in time, change risk, or system disruption — typically a log inspection or read-only command before a code change.
4. **Recommended first test.** The single test to run first. Usually the highest-likelihood hypothesis with the cheapest test. State what the result tells you.

Never propose fixes in this skill. Fixes come after diagnosis.

## Example — good

**Input:** "Our login endpoint returns 500 about 1% of the time, randomly. No pattern I can see."

**Output:**
"**Symptom:** Login endpoint returns 500 at ~1% rate. No reported correlation with time of day, user, or input. (Inference: 'random' may not be random — only no pattern *yet found*.)

**Hypotheses (ranked):**
1. *Database connection pool exhaustion under brief spikes.* — Likelihood: high. The 1% rate matches typical pool-saturation patterns where most requests succeed and the unlucky few timeout.
2. *Race condition in session creation.* — Likelihood: medium. Login involves write-then-read of session state; a race could produce intermittent 500s.
3. *Downstream service flakiness (auth provider, email service called during login).* — Likelihood: medium. Depends on what login actually does.
4. *Transient deserialization errors from malformed user input.* — Likelihood: low. Would usually correlate with specific users.

**Tests:**
1. Check connection pool metrics during the last 24h for saturation events. Cheap: read existing metrics.
2. Add a request ID, log every step of session creation, look at logs for 5xx requests. Cheap-ish: one log line, no behavior change.
3. Check whether 5xx responses correlate with downstream service latency spikes. Cheap: cross-reference existing logs.
4. Sample 5xx request payloads (if logged). Cheap if already logged.

**First test:** Run test 1. If the pool is saturating, you'll see queue depth spikes correlated with 5xx times. If the pool looks fine, move to test 2."

## Example — bad (do not produce this)

**Output:** "Sounds like it could be a database issue. Try increasing your connection pool size and adding retry logic to your login endpoint. You might also want to add better error handling."

*Three fixes proposed, no diagnosis. If the issue isn't the pool, the user has just made changes that don't help and may make debugging harder.*

## Failure modes to watch for

- **Jumping to fixes.** The skill exists to prevent this. Resist the urge.
- **Hypothesis padding.** If you have only two real hypotheses, list two. Don't pad to four with implausible options.
- **Expensive first test.** If the recommended first test is "rewrite the auth layer," reorder — pick something cheap.

## Composes well with

- `/deepthink` — for harder diagnoses where hypothesis generation needs structured reasoning.
- `/rootcause` — after debug isolates the cause, root-cause goes deeper into why.
- `/critique` — adversarial review of the hypothesis list.
