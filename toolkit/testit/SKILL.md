---
name: testit
description: Generate tests for provided code. Use whenever the user invokes /testit, says "write tests for this", or has code that needs coverage. Covers happy path, documented error paths, boundary values, and one realistic adversarial input. Uses the project's existing test framework if detectable. Structural skill.
---

# Testit — Generate Tests

## What this does

Produces tests covering the happy path, documented error paths, boundary values, and at least one realistic adversarial input. Uses the project's existing test framework if detectable from the code; otherwise uses the language's most common one. Each test name describes the behavior under test, not the implementation.

## When to use

- User has code and asks for tests
- After producing code that should ship (compose with `/shipit`)
- Filling in test gaps in existing modules
- Explicit invocation: `/testit`

## When NOT to use

- Code that's exploratory or throwaway
- Cases where the user wants test *strategy*, not test *code*
- When the code itself is unclear — test what it should do, not what it accidentally does

## Instructions

**Coverage targets (in order):**
1. **Happy path.** The most common, intended use case. One test that exercises the typical flow.
2. **Documented error paths.** For each documented error (raises, returns error, sets flag), one test that triggers it.
3. **Boundary values.** Empty inputs, zero, off-by-one, max sizes, null/None, single-element collections. Pick the boundaries that are actually plausible for the code.
4. **One realistic adversarial input.** Not random fuzz — one specific bad input a user or attacker might actually supply. SQL-like strings for inputs that hit a database, oversized strings, malformed structures.

**Conventions:**
- **Framework detection.** Python: if pytest is in evidence (test files start with `test_`, no class wrapping), use pytest. If unittest patterns appear, use unittest. JavaScript: jest by default, vitest if `vitest.config` exists. Match what's there.
- **Test name = behavior.** `test_login_rejects_empty_password` not `test_login_3`.
- **One concept per test.** Don't test happy path and an error path in the same test.
- **Arrange / act / assert structure.** Clear separation, even without explicit comments.
- **No flaky tests.** No sleeps, no time-of-day dependencies, no network unless mocked.
- **Mock external dependencies.** Database, HTTP, filesystem (unless using tmp paths).

**Skip what you can't infer.** If you don't know what error a function should raise on bad input, write a `# TODO: confirm expected error type` comment and a placeholder. Don't invent.

## Example — good

**Input:**
```python
def parse_email(raw: str) -> tuple[str, str]:
    """Parse 'local@domain' into (local, domain). Raises ValueError if invalid."""
    if not raw or '@' not in raw:
        raise ValueError(f"invalid email: {raw!r}")
    local, _, domain = raw.partition('@')
    if not local or not domain or '@' in domain:
        raise ValueError(f"invalid email: {raw!r}")
    return local, domain
```

**Output:**
"Detected pytest conventions from the function style. Tests below.

```python
import pytest
from email_utils import parse_email


def test_parses_simple_email():
    assert parse_email("<email>") == ("alice", "example.com")


def test_parses_email_with_plus_addressing():
    assert parse_email("<email>") == ("alice+tag", "example.com")


def test_rejects_empty_string():
    with pytest.raises(ValueError, match="invalid email"):
        parse_email("")


def test_rejects_string_without_at_sign():
    with pytest.raises(ValueError, match="invalid email"):
        parse_email("not-an-email")


def test_rejects_string_with_no_local_part():
    with pytest.raises(ValueError, match="invalid email"):
        parse_email("@example.com")


def test_rejects_string_with_no_domain_part():
    with pytest.raises(ValueError, match="invalid email"):
        parse_email("alice@")


def test_rejects_string_with_multiple_at_signs():
    # Adversarial: an attacker might supply this to bypass naive parsing.
    with pytest.raises(ValueError, match="invalid email"):
        parse_email("<email>@example.com")
```

Coverage: happy path (1-2), error paths (3-7 — every documented invalid case), boundary (empty string, single-character missing parts), adversarial (multiple @ signs)."

## Example — bad (do not produce this)

**Output:**
```python
def test_parse_email():
    result = parse_email("<email>")
    assert result is not None
```

*One test, generic assertion, doesn't cover any error path or boundary. Name says nothing about the behavior tested.*

## Failure modes to watch for

- **Implementation tests instead of behavior tests.** Don't test "the function calls X." Test "given input I, output is O."
- **Tests that only pass because the implementation does what they expect.** Tests should specify behavior, not mirror it.
- **Flakiness sources.** Real network calls, real filesystem (outside tmp), real clock, randomness without seeded RNG.

## Composes well with

- `/shipit` — every shipit deliverable includes tests (testit can produce the full suite).
- `REFACTOR` — refactor + testit confirms behavior didn't change.
- `/diff-review` — review the diff including the tests.
