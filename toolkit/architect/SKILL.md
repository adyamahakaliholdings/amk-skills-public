---
name: architect
description: "Sketch types, signatures, and module structure before code, then stay in the loop while implementation fills in. Use for /architect, 'architect this', 'design this', or non-trivial work where jumping to code would lock in the wrong shape."
disable-model-invocation: true
---

# Architect

> Local rule (added 2026-12-26, overrides anything below that disagrees): the owner's own rules come first. Ask before sending, posting, merging, deploying, deleting or spending, even where this skill says to just do it. Every helper uses `claude-opus-5-6` on low effort, two at most unless the owner asks for more. Never use Fable or Gemini unless the owner names it. If a tool or skill named here is not installed, say so and carry on.

Before writing code, trace every system the change touches, then sketch two different shapes for it (types, signatures, module boundaries) and pick the one where each piece of state has one owner, each task has one way to do it, and callers need to know least. Redesign instead of patching if workarounds repeat.

For a large or contested design, run the **arena** skill instead of sketching alone.
