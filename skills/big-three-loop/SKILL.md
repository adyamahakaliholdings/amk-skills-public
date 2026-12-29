---
name: big-three-loop
description: "Use to plan a job with big-three, build it, then check the finished work with big-three-review."
---
# Big Three Loop

Two halves. First plan. Then build. Then check the finished thing, not the plan.

Like measuring a shelf before you cut the wood, then measuring the finished shelf before you hang it.

## Before building
1. Run `big-three`. It asks three expert guides how to approach the job and blends them into one plan.
2. Write a Goal Card: one sentence for the finished result, and 3 to 6 pass/fail checks. Those checks are the done check.
3. If you have the optional extras (`goal-card-loop`, `personal-autonomy-mode`, the build gate), use them. If you do not, keep going. Ask the person before anything risky.

Why I turned this on: planning first stops the helper from building the wrong thing quickly. Without a done check, nobody can tell when to stop.

## Build
Build on a branch. One job only. Keep the change small.

## After it is built
Run `big-three-review` on the finished change. It checks the real result against the done check from the Goal Card.

Why I turned this on: a plan can look perfect and the result can still be wrong. Checking the finished work catches that. Without this half, "I think it works" gets treated as proof.

## Done
Show the pass/fail table from `big-three-review`. If any row fails, fix it and run `big-three-review` again.
