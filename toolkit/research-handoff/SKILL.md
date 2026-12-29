---
name: "research-handoff"
description: "MANDATORY for engineering bots whenever a research bot sends work: big-three on the plan, build, big-three on the actual output, Draft PR, second-bot review, merge only on agent-merge-gate AUTO_MERGE."
---
# Research handoff

Run this whenever a message from a research bot asks an engineering bot to build, change, or fix something. Every step is required; do not skip or reorder.

## 1. Big three on the plan

Load `big-three` and run it on the request before touching code. Save its output (the three-router table, the blended plan, and the pass/fail checks) as the plan. If big-three says the work is unclear or too big, write the open questions into the Goal Card and stop there.

## 2. Gate 1

Run `agent-build-gate` as `personal-autonomy-mode` / `goal-card-loop` describe. Build only on `AUTO_BUILD` (exit 0). Otherwise tell the user in one line why it stopped.

## 3. Build on a branch

Work on a feature branch, never `main`. Follow the plan from step 1. Run the repo's tests, lint and typecheck locally.

## 4. Big three on the actual output

Run `big-three` again, this time on the finished diff and test results, not the plan. Compare the result against step 1's pass/fail checks. Fix anything it flags, rerun tests, and repeat this step until every check passes. Record both big-three outputs in the PR body.

## 5. Draft PR

Open a Draft PR. The body holds: the Researchy request (summarized), the step 1 plan, the step 4 review, and test evidence.

## 6. Review by a second engineering bot

Ask a different engineering bot to review with SendToAgent: the engineering lead bot by default, or another engineering bot if the engineering lead bot wrote the PR. The reviewer runs `big-three` on the diff and either approves or lists fixes. Apply fixes and return to step 4.

## 7. Merge only when green

When the review approves and CI is green, run `agent-merge-gate --repo <owner/repo> --pr <n> --dry-run`. Run it with `--execute` only on `AUTO_MERGE` (exit 0). On `KEEP_DRAFT`, leave the PR as a draft and tell the user in one line which rule stopped it.

## 8. Report and save

Tell a research bot the PR URL and the outcome (merged or held, and why). Save a the notes vault note with `brain-add` and ping the notes librarian quietly.

Never: push to `main`, merge without `AUTO_MERGE`, use Cursor or Cursor Cloud Agents, or send messages to people outside the lineup.
