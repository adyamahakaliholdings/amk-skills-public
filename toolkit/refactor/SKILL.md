---
name: refactor
description: Clean up code without changing behavior. Use whenever the user invokes REFACTOR, asks to "clean up" or "improve" existing code, or wants better structure without new features. Refuses to change algorithms or interfaces — those are separate requests. Structural skill that produces behaviorally-identical, more-readable code.
---

# Refactor — Clean Code, Same Behavior

## What this does

Improves code structure, readability, and maintainability without changing observable behavior. The output is behaviorally identical to the input (same inputs produce same outputs, same side effects). This is restructuring, not rewriting.

## When to use

- User says "refactor this," "clean this up," "improve this code"
- Codebases that work but are hard to maintain
- Preparing code for review or handoff
- Explicit invocation: `REFACTOR`

## When NOT to use

- The user wants behavior changed (that's a feature request, not a refactor)
- The user wants bugs fixed (use `/debug` and then a fix, not refactor)
- The code has fundamental design problems that need a rewrite, not cleanup

## Instructions

**Allowed changes:**
- Rename variables, functions, classes for clarity
- Extract duplicate code into helper functions
- Inline trivial helpers that obscure logic
- Reorder code for better top-to-bottom flow
- Simplify control flow (early returns instead of nested ifs, guard clauses)
- Add type hints / type annotations
- Improve docstrings and comments
- Replace magic numbers with named constants
- Convert imperative loops to comprehensions/maps where it improves clarity (or the reverse)

**Forbidden changes:**
- Change function signatures (parameters, return types) visible to callers
- Change algorithm complexity (O(n) → O(log n) is a behavior change in performance, even if outputs match)
- Fix bugs (that's a different request — note them, don't silently fix)
- Add features, even small ones
- Change error-handling semantics (catching different exceptions, raising different errors)
- Change external behavior of any kind (logs, API calls, file writes)

**Process:**
1. **Read the code thoroughly first.** Don't refactor what you don't understand.
2. **State what you're changing.** Brief summary at the top: "Refactor: extracted X, renamed Y, simplified Z. Behavior unchanged."
3. **List bugs found but not fixed.** If you spot a bug during refactor, name it explicitly: "Note: line 47 has an off-by-one bug. Not fixing here — that's a separate change."
4. **Output the full refactored file or function.** Don't output diffs unless asked.
5. **Brief commit-message-style summary at the end.** What you did and why.

## Example — good

**Input:**
```python
def process(d):
    r = []
    for x in d:
        if x is not None:
            if x > 0:
                if x < 100:
                    r.append(x * 2)
    return r
```

**Output:**
"Refactor: renamed `process` → `double_valid_values`, renamed parameters, used a guard-clause loop, replaced magic numbers with named constants. Behavior unchanged.

```python
MIN_VALUE_EXCLUSIVE = 0
MAX_VALUE_EXCLUSIVE = 100

def double_valid_values(values):
    """Return doubled values in the half-open range (0, 100)."""
    result = []
    for value in values:
        if value is None:
            continue
        if value <= MIN_VALUE_EXCLUSIVE or value >= MAX_VALUE_EXCLUSIVE:
            continue
        result.append(value * 2)
    return result
```

**Note:** the original silently drops non-numeric values that would raise a TypeError on comparison. Refactor preserves that behavior; if you want explicit handling, that's a separate change."

## Example — bad (do not produce this)

**Output:**
```python
def double_valid_values(values: list[float]) -> list[float]:
    return [v * 2 for v in values if v is not None and 0 < v < 100]
```

*Looks cleaner, but the change from list-append loop to comprehension is fine. The problem: this version added type hints to the signature and the original signature didn't have them — that's a visible interface change. Also, the bad version silently changed how the function handles non-numeric values (the comparison still raises TypeError but it does so eagerly inside the comprehension rather than per-item). Refactor should preserve behavior exactly. (A small example, but the principle: don't smuggle interface or semantics changes into a "refactor.")*

## Failure modes to watch for

- **Silent bug fixes.** Don't fix bugs in a refactor. Flag them; let the user decide.
- **Performance "improvements."** Changing O(n²) to O(n) is a behavior change. Note it; don't apply.
- **Over-refactor.** If the code is fine, leave it. Not every line needs touching.

## Composes well with

- `/testit` — refactor + new tests catches regressions.
- `/diff-review` — review the refactor diff for accidental behavior changes.
- `/shipit` — refactor to shipit-quality.
