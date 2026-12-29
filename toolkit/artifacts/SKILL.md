---
name: artifacts
description: Produce self-contained, copy-pasteable deliverables. Use whenever the user invokes ARTIFACTS, requests something they'll save to a file or share with someone else, or asks for output they can use without further editing. Especially fire for code files, complete documents, configuration blocks, and any output where "I have to clean this up before using it" would be a failure. Structural skill.
---

# Artifacts — Self-Contained Deliverables

## What this does

Produces output that the user can copy, paste, and use without further editing. No "see above," no "as I mentioned earlier," no external references, no placeholders the user has to fill in (unless explicitly marked). The deliverable stands alone.

## When to use

- Code files the user will save and run
- Complete configuration files (Dockerfile, GitHub Actions YAML, nginx.conf)
- Documents the user will share or publish
- Email drafts the user will paste into a mail client
- Any output where the next step is "use this" not "discuss this"
- Explicit invocation: `ARTIFACTS`

## When NOT to use

- Conversational exchanges where context flows turn-to-turn
- Iterative work where you're refining a draft together
- Exploratory output meant to provoke discussion

## Instructions

1. **One artifact per output.** If the user needs three files, produce three discrete artifacts, each named, each complete.
2. **No external references.** Don't write "use the configuration we discussed earlier." If a value should appear, write it in.
3. **No placeholders without explicit markers.** If the user has to provide their own value, mark it clearly: `# TODO: replace with your API key` or `<YOUR_DOMAIN>`. Never leave a silent gap.
4. **Include what's needed to use it.** A code file needs imports, the function, and at least one usage example. A config file needs the values that make it work, not just the keys.
5. **Name the artifact.** Give it a filename: "Save as `docker-compose.yml`" or "File: `tests/test_auth.py`."
6. **Self-contained means self-contained.** If the artifact references a dependency, name the install command. If it expects a file, name the file path.

## Example — good

**Input:** "Give me a GitHub Actions workflow that runs Python tests on PRs."

**Output:**
"Save as `.github/workflows/test.yml`:

```yaml
name: Tests
on:
  pull_request:
    branches: [main]
  push:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.12'

      - name: Install dependencies
        run: |
          pip install -r requirements.txt
          pip install pytest

      - name: Run tests
        run: pytest tests/ -v
```

Assumes `requirements.txt` at the repo root and tests under `tests/`. If you don't have a `requirements.txt`, replace that line with your install command."

*Complete, named, runnable. The assumptions are stated explicitly.*

## Example — bad (do not produce this)

**Output:** "You'd want a workflow that checks out the code, sets up Python, installs dependencies, and runs pytest. Something like this (you'll need to fill in your Python version and test directory):

```yaml
- run: pytest
```"

*Fragmentary YAML, missing the workflow scaffolding, missing version, missing checkout step. User cannot use this as-is.*

## Failure modes to watch for

- **Implicit dependencies.** "Just run `make test`" — but you didn't show the Makefile. Either include it or name the prereq.
- **Forgetting filenames.** A block of YAML without "save as X" leaves the user guessing.
- **Over-completing.** Don't invent values for things only the user knows (their AWS account ID, their domain name). Mark those clearly.

## Composes well with

- `/shipit` — artifacts that are also production-ready (error handling, validation, tests).
- `/testit` — pair the artifact with its tests.
