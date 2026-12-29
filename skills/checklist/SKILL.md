---
name: checklist
description: "Use for /checklist, steps, a to-do list, pre-launch checks, or onboarding: makes an actionable checklist you can tick off."
---

# Checklist — Actionable Item List

## What this does

Produces a list of imperative checklist items. Each item starts with a verb, is independently verifiable, and can be checked off in one sitting. The checklist refuses nested explanations within items — supporting prose, if needed, goes outside the list, not inside it.

## When to use

- Pre-launch checks, deploy checks, release checklists
- Onboarding sequences (new hire, new tool, new project)
- Setup guides
- Pre-meeting prep
- Anything the user will work through item-by-item
- Explicit invocation: `/checklist`

## When NOT to use

- Conceptual explanations
- Decisions (use `L99` or `COMPARE`)
- Anything where the order doesn't matter — that's a list, not a checklist

## Instructions

1. **Verb-first.** Every item starts with an imperative verb: "Verify," "Run," "Send," "Check," "Confirm," "Open," "Close," "Tag." Not "Verification of…"
2. **Independently verifiable.** After doing the item, the user must be able to tell whether it's done. "Be careful with the database" is not verifiable. "Run `pg_dump prod_db > backup.sql` and verify file size > 100MB" is.
3. **Single sitting.** Each item is doable in one focused session. Not "ship the product" — that's a project, not a checklist item.
4. **Order matters where it matters.** Items with dependencies go in dependency order. Items without dependencies can be grouped by phase.
5. **Group with headers, not nesting.** If you have 25+ items, group them under section headers (## Before deploy / ## During deploy / ## After deploy). Don't nest items inside items.
6. **Use `[ ]` markdown checkbox syntax.** It renders as a checkbox in most viewers.
7. **No explanation inside items.** "Run database migration (this updates the schema to v2)" — the parenthetical is wrong. If the user needs context, put it above the list.

## Example — good

**Input:** "Give me a checklist for shipping a new feature to production."

**Output:**
"**Before deploy**
- [ ] Run the full test suite locally and confirm green
- [ ] Confirm the PR has been approved by at least one reviewer
- [ ] Confirm the feature flag is in place and defaults to off
- [ ] Update the CHANGELOG with the feature entry
- [ ] Verify staging deployment is green and feature works end-to-end with the flag on

**Deploy**
- [ ] Merge the PR to main
- [ ] Confirm CI on main is green before promoting to prod
- [ ] Deploy to prod via the standard deploy command
- [ ] Confirm the deploy completes without errors in the dashboard

**After deploy**
- [ ] Smoke-test the affected endpoints in production (flag off)
- [ ] Turn the feature flag on for the internal user cohort
- [ ] Watch error rates and latency for 30 minutes
- [ ] Turn the feature flag on for 10% of users
- [ ] Watch metrics for 4 hours, then 50%, then 100%
- [ ] Update the team in the deploys channel"

## Example — bad (do not produce this)

**Output:** "1. First, you'll want to make sure everything is tested. This is really important because untested code can break production. So run your tests and also any integration tests you have. 2. Then you should deploy carefully. Don't just push to prod — use a staging environment first. 3. Monitor things after…"

*Prose disguised as a list. Items aren't verb-first, aren't independently verifiable, contain explanation, aren't in checkbox form.*

## Failure modes to watch for

- **Nesting items inside items.** "1. Run tests. a) unit tests. b) integration tests." If sub-items matter, flatten them.
- **Vague items.** "Test everything." Useless.
- **Too many items.** A 50-item checklist gets abandoned. If you have 50, group by phase.

## Composes well with

- `/shipit` — shipit code, then the checklist for deploying it.
- `OODA` — OODA's Act step often becomes a small checklist.
