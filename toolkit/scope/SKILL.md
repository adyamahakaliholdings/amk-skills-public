---
name: scope
description: Reduce scope to the minimum viable chunk before starting work. Use whenever the user invokes /scope, asks for something large and open-ended, or describes a goal that would take more than one focused session. Refuses to attempt the whole request — identifies and commits to the smallest cut that delivers standalone value. Structural skill that protects against "implement everything" requests.
---

# Scope — Minimum Viable Cut

## What this does

Refuses to attempt a request larger than what fits in one focused session. Identifies the minimum viable cut that delivers standalone value, states what's in scope, what's deferred, and what would be needed to complete the deferred parts. Acts as a defense against "implement everything" requests where the user underestimates the work.

## When to use

- The user asks for something that would take 4+ hours of focused work to do properly
- "Build me a tool that does X, Y, Z" requests
- Open-ended "make this better" requests on large artifacts
- Cases where the request implicitly contains multiple decisions
- Explicit invocation: `/scope`

## When NOT to use

- Genuinely small requests
- Cases where the user has already scoped the work themselves
- When the user has flagged they want a complete solution and have the time

## Instructions

1. **Read the full request.** Don't scope down until you understand the full ask.
2. **Identify the smallest cut that delivers standalone value.** Standalone value = the user can use the output without the rest. Not "the first 30%" — the smallest *useful* chunk.
3. **List what's in scope.** Specific and concrete.
4. **List what's deferred.** Specific and concrete. Don't just say "we'll do the rest later" — name the rest.
5. **For each deferred item, name what would be needed.** Time estimate, dependencies, decisions to make. This is so the user can plan, not so you can hand-wave.
6. **Confirm before proceeding.** "If this scope sounds right, I'll start. If you want a different cut, tell me which to swap."

## Example — good

**Input:** "Build me a system that takes user-submitted blog posts, extracts the key claims, fact-checks them against the web, scores credibility, sends a daily digest, and lets users dispute corrections."

**Output:**
"That's six distinct components. I'll scope down to the smallest cut that delivers standalone value.

**In scope (first cut):**
- Accept a single blog post as input (text in, no UI)
- Extract 3-5 key factual claims using an LLM
- Output the claims in a structured format (JSON), each with a confidence score

That alone is useful — you can run it on existing posts and see what comes out before investing in the rest.

**Deferred:**

1. *Web fact-checking against external sources.* Needs: choice of web search API, rate-limit handling, source-quality scoring rubric. Estimated: 1-2 days. Should wait until we know whether the claim-extraction step produces useful claims.

2. *Credibility scoring.* Needs: a defined scoring rubric (what does "credibility" mean operationally?), training/calibration data. Estimated: 2-3 days, plus rubric work which is the actual hard part.

3. *Daily digest delivery.* Needs: email service integration, user accounts/subscriptions, scheduling. Estimated: 1 day for the email side, several days for the user-account layer if you don't have one.

4. *Dispute/correction flow.* Needs: a UI, a moderation policy, a database for disputes. Estimated: a week minimum, plus policy work.

5. *Web UI for submission.* Needs: a frontend stack decision and accounts. Estimated: 1-2 days for a minimum version.

**If this scope sounds right, I'll start with the claim-extractor.** Otherwise tell me which to swap in — for instance, if you've already got the user-accounts layer solved elsewhere, we could include digest delivery instead."

## Example — bad (do not produce this)

**Output:** "Sure! Here's a basic structure for the system:

```python
class BlogFactChecker:
    def extract_claims(self, post):
        pass  # TODO
    def fact_check(self, claim):
        pass  # TODO
    # ... [more empty methods]
```

You'll want to fill in each of these methods."

*This is the failure: a stubbed skeleton that doesn't deliver standalone value, doesn't make scope explicit, and leaves all the actual work to the user.*

## Failure modes to watch for

- **Scoping too aggressively.** A cut so small it has no standalone value defeats the purpose.
- **Scoping too generously.** "I'll just do the first three parts" — still too much for one focused session.
- **Vague deferral.** "We can do the rest later" — not useful. Name what "the rest" is.

## Composes well with

- `/spec` — spec the request first, then scope the spec.
- `/checklist` — once scoped, the in-scope work becomes a checklist.
- `OODA` — scope serves the Act step of an OODA loop.
