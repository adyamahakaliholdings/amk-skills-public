---
name: how
description: "Use for how X works, code walkthroughs, architecture, runtime flow, or where code should live and which package owns it."
disable-model-invocation: true
---

# How

> Local rule (added 2026-12-26, overrides anything below that disagrees): the owner's own rules come first. Ask before sending, posting, merging, deploying, deleting or spending, even where this skill says to just do it. Every helper uses `claude-opus-5-6` on low effort, two at most unless the owner asks for more. Never use Fable or Gemini unless the owner names it. If a tool or skill named here is not installed, say so and carry on.

Explore the codebase to answer "how does X work?" questions.

If the scope is ambiguous, state your interpretation and explore. The user can redirect.

## 1. Explain

Spawn one read-only general-purpose subagent that explores and explains in one pass: `Task` with `subagent_type: generalPurpose` and `readonly: true` in Cursor, `Agent` in Claude Code (`subagent_type: general-purpose`), `task` in OpenCode (`subagent_type: general`), `spawn_agent` in Codex. If your harness has no subagent tool, as in Pi without an extension, do the exploring and writing yourself. Give it the user's question and this brief:

> You are writing an architectural explanation for a senior engineer. Explore the codebase and write an explanation that a senior engineer unfamiliar with this area could read and walk away with a solid mental model. They should understand the architecture well enough to start working in it confidently. You have read-only access to the codebase.

## 2. Present

Present the subagent's output. Light edits for clarity or context from the conversation are fine. Do not substantially rewrite it.
