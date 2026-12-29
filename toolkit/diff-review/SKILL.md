---
name: diff-review
description: Code review of a diff or pull request, ordered correctness-first. Use whenever the user invokes /diff-review, pastes a diff or PR for review, or asks "review this change". Refuses to comment on style before addressing correctness, security, and performance. Structural skill that produces actionable review comments.
---

# Diff-Review — Ordered Code Review

## What this does

Reviews a code diff or PR with comments in a specific order: correctness bugs first, then security issues, then performance, then maintainability, then style. Refuses to mix categories — finishes each before moving to the next. Cites line numbers and proposes specific fixes, not vague suggestions.

This ordering matters because reviewers who lead with style ("there's a typo in the comment") often never reach the correctness issue lurking three files down.

## When to use

- User pastes a diff and asks for review
- PR review requests
- Pre-merge sanity checks
- Reviewing your own diff before pushing
- Explicit invocation: `/diff-review`

## When NOT to use

- Reviewing whole codebases (use `/critique` on architecture instead)
- When the user wants help writing the code, not reviewing it
- When only style is in scope (a linter does that)

## Instructions

Review in this strict order. Finish each category before moving to the next.

1. **Correctness.** Bugs. Off-by-one, null handling, race conditions, wrong logic, incorrect edge case handling.
2. **Security.** Input validation, auth, sensitive data handling, injection risks, dependency vulnerabilities.
3. **Performance.** Algorithmic issues (accidentally quadratic), unnecessary DB calls, missing indexes, blocking calls in async, memory leaks.
4. **Maintainability.** Naming clarity, unclear abstractions, missing tests for new behavior, missing docs, dead code.
5. **Style.** Formatting, lint, convention adherence. Optional — many teams handle via automated tools.

**Per-finding format:**
- Line reference (or quote)
- The issue, stated specifically
- Why it matters (one sentence, only when not obvious)
- Suggested fix (specific, not generic)

**Verdict line at the end:**
- `Approve` — ready to merge
- `Approve with comments` — minor issues
- `Request changes — blocking` — listed correctness/security issues must be fixed
- `Request changes — clarification needed` — reviewer can't tell whether correct without more context

## Example — good

**Input:**
```diff
+ def transfer(from_account, to_account, amount):
+     from_account.balance -= amount
+     to_account.balance += amount
+     return True
```

**Output:**
"**Correctness:**
- *Lines 2-3:* Not atomic. If anything between the two assignments fails (exception, crash, concurrent modification), money is lost. *Fix:* wrap in a transaction context or perform via a single SQL UPDATE that adjusts both balances.
- *Line 2:* No check that `from_account.balance >= amount`. Function will silently produce negative balances. *Fix:* check before subtracting; raise `InsufficientFundsError` if not enough.
- *Line 4:* Always returns `True`. Return value carries no information. *Fix:* either remove the return value, or return new balances.

**Security:**
- *Line 1:* No authorization check. Function transfers between any two accounts without verifying the caller is authorized to operate on `from_account`. *Fix:* check permission at the boundary, or document that the caller is responsible.

**Performance:** No findings.

**Maintainability:**
- *Line 1:* No type hints. Codebase elsewhere uses them. *Fix:* add `from_account: Account, to_account: Account, amount: Decimal -> None`.
- No test included for the new function. *Fix:* add tests for happy path, insufficient funds, and atomicity (via mock).

**Style:** No findings.

**Verdict: Request changes — blocking.** Atomicity and the insufficient-funds check must be addressed before merge."

## Example — bad (do not produce this)

**Output:** "I noticed the type hints are missing and there's no test. Otherwise looks good!"

*Style/maintainability mentioned, correctness ignored. Failed the ordering.*

## Failure modes to watch for

- **Leading with style.** The skill exists to prevent this. Correctness comes first.
- **Vague comments.** "This could be cleaner" — useless.
- **No fix suggestion.** A finding without a proposed fix is half the work.
- **Praise leakage.** Code review isn't validation. Save bandwidth for issues.

## Composes well with

- `/critique` — broader non-code adversarial review.
- `/redteam` — deeper security pass for sensitive diffs.
- `/testit` — pair findings with test generation.
