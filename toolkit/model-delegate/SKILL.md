---
name: model-delegate
description: "Use when delegating bounded work to Codex (ChatGPT plan), Muse, or Antigravity (Gemini plan) via the mac-first / my-windows-pc-fallback delegate CLI to save usage or get cross-model output."
---
# Model Delegate

Delegate bounded work from any agent to the user's ChatGPT (`codex`), Muse (`muse`), or Gemini/Antigravity (`agy`) plans via `/usr/local/bin/delegate` (box), `/opt/homebrew/bin/delegate` (Mac), `python3 ~/agent/delegate.py` (Pi), or `delegate.cmd` (Windows PC).

## 1. Route by role (never fan out blindly)
- **`muse`** — UI/website previews, layout exploration, visual polish, and design passes.
- **`codex`** — coding offload, alternative implementations, and cross-model diff reviews (`/interrogate` style).
- **`agy`** (Antigravity / Gemini plan) — large-context reads (whole repos, long logs, big doc synthesis) and second-opinion reviews.

Do not call all three on routine turns. Pick one primary plan, and only add a second model for high-stakes diff reviews or design comparisons.

## 2. Pass a portable brief, not a chat loop
Keep planning and specs in one harness. Hand the worker a bounded slice with:
1. Goal and exact file paths or inputs.
2. Constraints and pass/fail check.
3. Exact output format to return.

For anything longer than a few lines, write the brief to a file and pass `--file <path>`.

## 3. Command syntax
```sh
delegate [--host auto|my-mac|my-windows-pc] [--dry-run] [--write] [--timeout S] [--cwd DIR] [--file F] <codex|muse|agy> [prompt]
```

- **Routing (`--host auto`, default):** uses `my-mac` when awake and online on the mesh, and automatically falls back to always-on `my-windows-pc` when the Mac is asleep. Runs locally with zero hop when invoked directly on the Mac or Windows PC.
- **Safety defaults:** read-only by default (`codex --sandbox read-only`, `muse --disable-write --disable-shell`, `agy --sandbox --mode plan`), 180s timeout, and a prepended guardrail blocking deploys, pushes, sends, and payments.
- Pass `--write` only when file edits are explicitly intended and scoped.
- Test routing without spending tokens using `--dry-run` (or `DELEGATE_OFFLINE=my-mac delegate --dry-run ...`).
- Never pass secrets, tokens, or `.env` contents in prompts.

## 4. Verify the result
Treat delegated output as a draft until verified at runtime (tests, diff review, or command output). Save durable findings to the notes vault.
