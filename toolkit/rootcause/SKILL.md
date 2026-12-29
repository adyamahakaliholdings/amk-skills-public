---
name: rootcause
description: Post-hoc root-cause analysis with evidence at each layer. Use whenever the user invokes /rootcause, describes an incident or failure that already happened, or asks "why did this happen". Refuses to stop at the first plausible cause — applies five-whys with evidence required at each step. Reasoning-shifter for post-incident work.
---

# Rootcause — Five Whys With Evidence

## What this does

Refuses to stop at the first plausible cause. Applies the "five whys" technique — but with evidence required at each step. Each "why" must cite a specific observation (log line, code path, measurement, interview), not speculation. The output identifies the deepest cause that's evidence-supported, and explicitly marks the layers below it as unproven.

This is the post-hoc counterpart to `/debug`. Debug is diagnostic (the bug is happening, what is it?); rootcause is forensic (the bug happened, why was the system arranged such that it could?).

## When to use

- Post-incident reviews
- "Why did X go wrong" questions about events that already occurred
- Failure investigations where surface fixes aren't enough
- Pre-postmortem analysis
- Explicit invocation: `/rootcause`

## When NOT to use

- Active diagnostic situations (use `/debug` instead)
- Cases where the cause is obvious and a why-chain would be theater
- Blameful contexts — root cause finds *what*, not *who*

## Instructions

1. **State the observable failure.** Concrete, with timestamps and impact. "Login broke" is not enough; "Login endpoint returned 500 for 12% of requests between 14:02 and 14:31 UTC" is.
2. **Apply five whys, each with evidence.** Each "why?" gets a one-sentence answer plus a citation (log timestamp, code line, config value, measurement, interview).
3. **Stop when you run out of evidence.** If the fifth why has no evidence, stop at four. Mark the layer below explicitly: "Beyond this, we have hypotheses but not evidence — investigation paused here."
4. **Distinguish proximate from contributing causes.** Proximate is the immediate trigger; contributing are the conditions that made the proximate cause possible (e.g., why a bug got through review).
5. **End with the systemic cause, not the personal one.** "Engineer made a mistake" is a proximate observation, not a root cause. The root cause is the system that let that mistake reach production.
6. **Recommend changes at the deepest layer with evidence.** Surface fixes treat the symptom; deep fixes change the system.

## Example — good

**Input:** "/rootcause — our payment service deployed a bad config and rejected all card payments for 47 minutes."

**Output:**
"**Observable failure:** Payment service returned HTTP 503 for ~100% of card payment attempts from 16:14-17:01 UTC, affecting ~2,400 transactions worth ~$120K GMV.

**Why-chain:**

1. *Why did the service reject payments?* The new config had `gateway_endpoint: ""` (empty string). The service interpreted this as "no gateway available."
   *Evidence:* Service logs at 16:14:23 show `Error: gateway_endpoint not configured`.

2. *Why was the endpoint empty?* The config template substitution used `$STAGING_GATEWAY` for the production deploy. That variable is unset in production.
   *Evidence:* `deploy.sh` line 47 references `$STAGING_GATEWAY` unconditionally; production `env` output shows the variable unset.

3. *Why did the deploy script use a staging-specific variable?* The script was copied from staging deployment six months ago. Never generalized.
   *Evidence:* Git blame on `deploy.sh` shows PR #1247 with comment "copied from staging-deploy.sh"; no subsequent edits.

4. *Why didn't validation catch this?* Deployment validation checks YAML syntax but not required-field non-emptiness.
   *Evidence:* `deploy.sh` runs `yaml.safe_load` for validation; no integration test runs the resulting config against the service.

5. *Why didn't this fail in earlier deploys?* Earlier deploys used the manual runbook (different rendering pipeline). Friday was the first deploy via the new automation.
   *Evidence:* Deploy logs for prior production deploys show manual runbook path. Automation enabled the prior week per change log.

**Beyond this, we have hypotheses but not evidence:**
- Why was the manual-to-automation switch made without parallel-running validation?

**Proximate cause:** Staging-specific variable in production deploy script.
**Contributing causes:** No validation of substituted config values; recent automation rollout without parallel safety check.
**Root cause:** The deploy script copy-paste from staging was never reviewed for environment-specificity, and validation never caught the latent bug because the path was unused until Friday.

**Recommended changes:**
1. Generalize deploy script variable names; treat env-specific config as a parameter.
2. Add post-substitution validation: required keys must be non-empty before service start.
3. Run automation and manual processes in parallel for 2 weeks before retiring manual."

## Example — bad (do not produce this)

**Output:** "The payment service failed because of a bad config deployment. The team should add better testing and review processes to prevent this in the future."

*One layer deep, no evidence, generic recommendation.*

## Failure modes to watch for

- **Speculation as evidence.** If a "why" answer isn't backed by something specific, mark it as hypothesis and stop.
- **Blame, not system.** "Engineer was careless" is not a root cause.
- **Stopping early.** The first plausible cause is rarely the deepest one.

## Composes well with

- `/debug` — diagnostic counterpart, for live issues.
- `/adr` — record the systemic changes as an ADR.
- `/critique` — adversarial review of the why-chain.
