---
name: big-three
description: "Use for which skill to use, how to approach a task, or any non-trivial job: combines pstack, Matt Pocock, and Addy Osmani."
---

# Big Three

Run all three help skills every time, show what each one says, and blend them into one plan. Nothing a router recommends is dropped.

## 1. Classify the task

Decide whether the user wants an **answer** (a help question) or **work done**, and note the phase: idea, spec/plan, build, bug, review, ship, upkeep, or pstack help. This only tells each router where to look; it does not pick skills.

## 2. Run all three help skills

Load all three, every time, even when one looks like it covers the task:

1. `poteto-help` (pstack)
2. `ask-matt` (Matt Pocock)
3. `using-agent-skills` (Addy Osmani)

Read the section of each that matches the task, plus any linked reference that affects it (for example `ask-matt/PHASE-BOUNDARIES.md`, `using-agent-skills/references/shared/definition-of-done.md`, `poteto-help/references/recipes.md`). Do not answer from memory. If one cannot be loaded, read its `SKILL.md` directly; if it is not installed, say so plainly and continue with the other two.

Write down each router's full recommendation: the skills it names, their order, and any rule it adds.

## 3. Show each router's take

Before the plan, show one short row per router so the user sees all three voices:

| Router | What it recommends |
|---|---|
| pstack (`poteto-help`) | skills + order + rules it adds |
| Matt (`ask-matt`) | skills + order + rules it adds |
| Addy (`using-agent-skills`) | skills + order + rules it adds |

## 4. Blend into one plan

Keep every recommended skill. Fit them together by what each router is best at:

- **Order comes from Matt:** grill, spec, tickets, implement, review, ship, retro. Place every recommended skill at the step where it does its work. Keep grilling through ticketing in one context and change context only at phase boundaries.
- **Discipline inside each step comes from Addy:** surface assumptions, keep changes small and in scope, add any specialist skill he names for that step (for example `frontend-ui-engineering`, `api-and-interface-design`, `security-and-hardening`), and finish against his Definition of Done.
- **Proof and pressure come from pstack:** run `poteto-mode` across the flow, not as a second flow; add `blast-radius`, `interrogate`, and `principle-prove-it-works` where it says they belong; use `no-prose` for agent-facing rules.

When two routers name different skills for the same step, **run both in the same step**: the one from the router that owns that layer drives, and the other runs as a second pass or checklist. Examples:

| Step | Driver | Also run |
|---|---|---|
| Clarify an idea | `grill-with-docs` | `interview-me` / `idea-refine` questions it missed |
| Spec | `to-spec` | `spec-driven-development` acceptance criteria |
| Tickets | `to-tickets` | `planning-and-task-breakdown` sizing check |
| Test-first build | `pocock-tdd` | `test-driven-development` checklist |
| Bug | `diagnosing-bugs` | `debugging-and-error-recovery` guard step |
| Review | `code-review-and-quality` | `interrogate` (adversarial) and `blast-radius` |
| Retro | `retro` | `reflect` for skill edits |

Only skip a second pass when it would repeat the exact same check; say which one you skipped and why. The user's explicit constraints win over all three routers.

Prefer turning recurring mistakes into automated checks (`principle-build-the-lever`).

**Optional cloud-robot rule.** Ask the person before any cloud robot (a coding agent that runs on someone else's computer, such as a Cursor Cloud Agent) touches their code. If they have not said yes, do the work locally. Skip cloud-only steps, such as `swarm` cloud agents, and use local workers instead.

Why I turned this on: I wanted to say yes myself before any cloud robot touched my code. Without it, a far-away robot can change code you never watched, and you find out later.

## Find the chosen skills

Only `skills/` is installed by default. When a named skill is not installed, follow this symlink back to the pack and read the pack's `toolkit/INDEX.md`. Load or install a toolkit skill **only when this plan routes to it**: read its `SKILL.md` directly, or run `bash install.sh --toolkit <name>` from the pack (Windows: `install.ps1 -Toolkit <name>`). Do not install the whole toolkit by default. The other tools are for the agent; do not ask the person to learn them.

## 5. Answer or start

**Help question:** show the three-router table, the blended plan, and one exact prompt in a code block that the user can send. The prompt states the goal, the done check, the proof to show, and any constraints. Do not start the work.

**Work request:** show the table and blended plan once, then start without waiting for approval.

**Optional extras, if you have them:** `personal-autonomy-mode`, `goal-card-loop`, `agent-build-gate`, and `agent-merge-gate`. The plan still works without them. If they are missing, follow the project's own rules and ask the person before merging. A missing gate never means "yes, merge."

1. **Goal Card** (optional, from `goal-card-loop`). A short card: the finished result, plus a checklist of pass/fail checks.
   Why I turned this on: without a written finish line, the helper guesses what "done" means and stops too early or builds the wrong thing.
2. **Build gate** (optional). If you have `agent-build-gate`, run it before building. Start only on `AUTO_BUILD`. Otherwise ask the person.
   Why I turned this on: it is a guard at the door before work starts, so a helper does not begin a big change nobody agreed to. Without it, surprise work piles up.
3. Build on a branch, review, and verify. Store no secrets.
4. **Merge gate** (optional). If you have `agent-merge-gate`, run `agent-merge-gate --repo owner/repo --pr <number> --dry-run` before any merge. Merge only on `AUTO_MERGE` and only if the person allows it. Otherwise leave the change unmerged.
   Why I turned this on: the merge gate is a bouncer. It will not let a change into the main code until its checks pass, so one bad change cannot break everyone's work. Without it, a broken change can land on main.
5. **`personal-autonomy-mode`** (optional). Personal rules for how much the helper may do alone.
   Why I turned this on: I wanted helpers to keep going on safe work, and to stop before anything risky. Without it, helpers either freeze and ask about every small step, or they do risky things without asking.

For a full loop, plan with this skill, then check the finished work with `big-three-review`. `big-three-loop` ties those two together.

## 6. Verify

Before showing the plan, check every chosen skill exists and write the plan as a table:

| Step | Skill(s) | From which router | File | Pass/fail check |
|---|---|---|---|---|

Mark a skill as missing if its file is not found, and say so. Confirm all three routers appear in the table above step 4; if one is missing, say why. After the work, rerun the checks and report the actual evidence for each.
