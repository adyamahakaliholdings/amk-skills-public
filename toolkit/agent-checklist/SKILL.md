---
name: agent-checklist
description: Use before building, changing or scheduling any agent job, loop or automation. Decides whether it needs an agent at all, then sets acceptance criteria, evals, shadow mode, go/no-go, budget and stop rule before it acts.
---
# Agent checklist (Anthropic FDE playbook, I-2026-12-13-2)

Go in order. Stop at the first step that says "plain code" or "delay".

## A. Is it agent-shaped? (all must be yes or mostly yes)
Technical:
- Steps: several steps or systems with reasoning between them?
- Judgment: messy language, images or policy to interpret, not fixed rules?
- Steerable: a written SOP, template or example exists, or one can be written in a day?
- Checkable: output is structured and a script or person can check it?
- Definable: trigger, inputs and "done" each in one sentence?
Commercial:
- Money or time: a number we care about moves (revenue, hours, cost, risk)?
- Volume: runs often enough to beat its token cost? (estimate cost per run)
- Error tolerance: what happens when it is wrong, and what check sits after it?
- Durability: still worth it in a year, or will a newer model make it moot?

## B. Plain code first
Fixed rules, counts, date checks, file moves, copying, formatting, scheduled sends: write a script (bin/ or lane folder). One model call is enough for a single classify or summarize pass. Agent only for the step code cannot do. Route: build agent / plain code / use an existing tool / delay.

## C. Ready to build? (else delay with a list of what is missing)
Inputs and access named and working; a test setup that mirrors the real one; the SOP and edge cases written; one owner who settles disputes; a person with weekly review time; any security or approval path started now, not at go-live.

## D. Requirement doc (lanes/loops/ARD-TEMPLATE.md)
Problem and baseline number, current steps, agent scope, guardrails, success criteria, owner, risks. Write it before building.

## E. Acceptance criteria, before the build
One success number, one kill number, one date, and never-do errors (wrong recipient, invented fact, sent unapproved, spend over budget). Any never-do error fails the run, whatever the score.

## F. Evals and hillclimb
- Frozen set of real inputs, never invented ones; keep about a quarter held out and never tune on it.
- A grader per criterion, code where possible, one command to run it.
- Change one thing, rerun, keep it only if the score rises and no never-do error appears. Log each score.

## G. Shadow mode (anything that acts outside the house)
Run draft-only next to what the team or the user really does. Compare. Act only when the match rate meets E. See DIRECTOR.md "Shadow mode".

## H. Go / no-go
Name the owner, budget per run and per week, stop rule (the number that switches it off) and review date. Record with bin/log. Reduce review only as the score earns trust.

## Verify
The eval runs from one command, the stop rule has been forced once, and the shadow log exists.
