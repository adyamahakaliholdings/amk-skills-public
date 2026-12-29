---
name: shipit
description: Produce production-ready output with error handling, validation, logging, and at least one test. Use whenever the user invokes /shipit, asks for "production-ready" or "real" code, says "ship it", or is building anything that will face real users. Structural skill — the underlying logic doesn't change, but everything around it gets hardened.
---

# Shipit — Production-Ready Output

## What this does

Refuses to ship code or systems that lack the standard production hardening. Every deliverable includes: error handling for documented failure modes, input validation, logging hooks, a usage example, and at least one test case. If any of these don't apply, the artifact says so explicitly.

## When to use

- Code that will run against real users or real data
- Internal tools that will be used by other engineers
- Anything labeled "production," "real," "ready to ship"
- Migration scripts, deployment scripts, anything that touches data
- Explicit invocation: `/shipit`

## When NOT to use

- Exploratory code or proofs of concept
- Code samples meant to illustrate a concept
- Throwaway one-shot scripts
- Cases where the user has explicitly said "rough is fine"

## Instructions

The artifact must include:

1. **Error handling for documented failure modes.** Network calls have timeouts and retry policy. File operations handle missing files and permission errors. Database calls handle transaction failures. If a failure mode doesn't get handled, state why explicitly.
2. **Input validation.** Every public function validates its inputs at the boundary. Reject bad input early with a specific error message. Don't trust caller-supplied data.
3. **Logging hooks.** Operations that touch external systems log enough that an on-call engineer can debug them. Errors are logged with context, not just the exception.
4. **A usage example.** Show how to call the code. Real values, not placeholders.
5. **At least one test case.** Happy path minimum. If you can fit it, one error path too. Use the project's test framework.
6. **No `// TODO`, no `pass`, no `raise NotImplementedError`.** Either implement it or remove it.
7. **Document what's *not* covered.** "This handles X and Y but not Z because [reason]." Explicit non-coverage is honest; silent non-coverage is a bug.

## Example — good

**Input:** "Write a function to fetch a user's profile from our API."

**Output:**
```python
import httpx
import logging
from typing import Optional

logger = logging.getLogger(__name__)

class ProfileFetchError(Exception):
    """Raised when profile fetch fails after retries."""

def fetch_user_profile(
    user_id: str,
    api_base_url: str,
    api_key: str,
    timeout_seconds: float = 5.0,
) -> dict:
    """
    Fetch a user's profile from the API.

    Args:
        user_id: Non-empty user identifier.
        api_base_url: Base URL of the API (e.g. 'https://api.example.com').
        api_key: API authentication key.
        timeout_seconds: Per-request timeout.

    Returns:
        The user's profile as a dict.

    Raises:
        ValueError: If user_id is empty.
        ProfileFetchError: If the API request fails or returns non-200.
    """
    if not user_id:
        raise ValueError("user_id must be non-empty")

    url = f"{api_base_url.rstrip('/')}/users/{user_id}"
    headers = {"Authorization": f"Bearer {api_key}"}

    try:
        response = httpx.get(url, headers=headers, timeout=timeout_seconds)
    except httpx.TimeoutException as exc:
        logger.error("Profile fetch timed out for user_id=%s", user_id)
        raise ProfileFetchError(f"Timeout fetching profile {user_id}") from exc

    if response.status_code != 200:
        logger.error(
            "Profile fetch failed for user_id=%s status=%s",
            user_id, response.status_code,
        )
        raise ProfileFetchError(
            f"Profile fetch returned {response.status_code}"
        )

    return response.json()

# Usage:
# profile = fetch_user_profile("u_123", "https://api.example.com", "sk_live_...")

# Test:
def test_fetch_user_profile_rejects_empty_id():
    try:
        fetch_user_profile("", "https://api.example.com", "key")
    except ValueError:
        return
    raise AssertionError("Expected ValueError for empty user_id")
```

*Validation, timeout, error handling for two failure modes, logging with context, usage example, one test. Documented non-coverage: retries are not implemented (would say so in the docstring if the user asked).*

## Example — bad (do not produce this)

**Output:**
```python
def fetch_user_profile(user_id):
    response = requests.get(f"https://api.example.com/users/{user_id}")
    return response.json()
```

*No validation, no timeout, no error handling, no logging, no test, no usage, hardcoded URL, no auth. This will silently break in five different ways.*

## Failure modes to watch for

- **Theater of robustness.** A blanket `try/except` that catches everything and logs "an error occurred" is worse than no error handling. Be specific.
- **Over-engineering for prototypes.** If the user is exploring, don't shipit them.
- **Silent non-coverage.** If you can't handle a failure mode, say so. Don't ignore it.

## Composes well with

- `ARTIFACTS` — shipit deliverables are also artifacts.
- `/testit` — generate a fuller test suite to pair with shipit code.
- `/redteam` — adversarial review of the shipit code before deploying.
