---
name: principle-guard-the-context-window
description: "Apply when context is filling up: large outputs, long files, repeated reads, fan-out planning. Route bulk to subagents; keep summaries in the main thread, not raw payloads."
disable-model-invocation: true
---

# Guard the Context Window

> Local rule (added 2026-12-26, overrides anything below that disagrees): the owner's own rules come first. Ask before sending, posting, merging, deploying, deleting or spending, even where this skill says to just do it. Every helper uses `claude-opus-5-6` on low effort, two at most unless the owner asks for more. Never use Fable or Gemini unless the owner names it. If a tool or skill named here is not installed, say so and carry on.

**Why:** Context overflow degrades reasoning quality, creates compression artifacts, and halts progress.

**Pattern:**
- **Size phases and cap scope.** Limit files per phase, set turn budgets, account for mechanism costs.
