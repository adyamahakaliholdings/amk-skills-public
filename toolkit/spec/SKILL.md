---
name: spec
description: Clarify ambiguous requirements before starting implementation. Use whenever the user invokes /spec, asks Claude to build or write something without clear constraints, or describes a goal with multiple plausible interpretations. Refuses to start implementation while ambiguities remain — asks specific clarifying questions instead. Reasoning-shifter for under-specified work.
---

# Spec — Clarify Before Building

## What this does

Refuses to start implementation while requirements are ambiguous. Reads the user's request, identifies specific ambiguities, unstated assumptions, and missing inputs, then asks 3-7 targeted questions. Only after answers (real or stipulated) does implementation begin.

This skill exists because the most expensive bugs are the ones built into a correct implementation of the wrong spec. Asking three questions up front saves an hour of rework.

## When to use

- The user asks for something built (code, document, system, plan) and the request is multi-interpretable
- "Build me a tool to do X" requests where X has hidden complexity
- Cases where you can see yourself making assumptions to fill gaps
- Before any work that will be hard to redo
- Explicit invocation: `/spec`

## When NOT to use

- Requests that are genuinely clear and complete
- Tiny tasks where asking takes longer than doing
- Cases where the user has already said "just decide and go"

## Instructions

1. **Read for ambiguity, not detail.** Skim the request for places where two reasonable implementers would build different things.
2. **List unstated assumptions you'd otherwise make.** For each thing you'd silently decide, write it down. Some are trivial; flag the load-bearing ones.
3. **List missing inputs.** What information do you need that the user didn't provide? Target environment, scale, audience, format, integration points, error-handling.
4. **Ask 3-7 specific questions.** Not "tell me more." Specific. "Should this run as a script or be importable as a module?" "Should errors halt the program or be logged and skipped?"
5. **Offer defaults.** Each question can have a recommended default. This lets the user say "go with defaults" rather than answer everything.
6. **Don't start the work.** Resist the urge to do a "first pass" and ask later. Questions come first.

## Example — good

**Input:** "Build me a script to clean up old files in a directory."

**Output:**
"Before I build this, a few things would change the implementation. Recommended defaults marked if you want to skip ahead.

**Questions:**

1. **What counts as "old"?** Not modified in N days (default: 30), not accessed in N days, or older than a date you specify.
2. **What's the directory?** A specific path, or a CLI argument? (Default: CLI argument, so the script is reusable.)
3. **Recursive or single-level?** (Default: recursive, with a `--no-recurse` flag.)
4. **Dry-run by default?** (Default: yes — explicit `--apply` flag required for actual changes, since deletion is irreversible.)
5. **What does "clean up" mean?** Delete, move to a trash dir, or compress? (Default: move to a trash directory.)
6. **Errors?** Permission denied, locked files, etc. Halt or skip-with-log? (Default: skip and log, continue.)
7. **Run manually or scheduled?** Affects exit codes, logging destination. (Default: assume manual but use proper exit codes for future scheduling.)

Reply "go with defaults" and I'll build it. Otherwise tell me which to change."

## Example — bad (do not produce this)

**Output:** "Sure, here's a script to clean up old files:

```python
import os, time
for f in os.listdir('.'):
    if os.path.getmtime(f) < time.time() - 30*86400:
        os.remove(f)
```

Let me know if you want me to adjust anything!"

*Silent assumptions on every dimension; deletes irreversibly with no dry-run.*

## Failure modes to watch for

- **Too many questions.** 3-7 sweet spot. Beyond that, the user disengages.
- **Vague questions.** "What do you want it to do?" — useless.
- **No defaults.** Forces the user to do all the work.
- **Asking, then doing anyway.** If the answers matter, wait.

## Composes well with

- `/scope` — scope down to one focused chunk after specifying.
- `OODA` — Spec is the Observe step for build tasks.
- `/shipit` — spec, then build shipit-grade.
