---
name: "personal-autonomy-mode"
description: "The user's personal autonomy mode across all Grok Bots: auto-frames casual requests into Goal Cards, runs coded Gate 1 (agent-build-gate) and Gate 2 (agent-merge-gate), never blocks on reversible fixes or interrogate findings, and pauses only on hard stops."
---
# Personal Autonomy Mode

Personal operating conventions for working with the user across all bots. Runs alongside `poteto-mode`, `Goal card loop`, and `Second brain notes`.

## 1. Auto-Frame Every Casual Request (No Formal Prompting Needed)
When the user sends a short or casual request (e.g. "fix X", "build Y", "wire Z"), do NOT ask them to write a spec or clarify obvious details. Silently expand it into a crisp internal **Goal Card** before acting:
- **Goal:** one concrete sentence naming the outcome.
- **Pass/Fail Scorecard:** 3–6 binary checks verified by real command/test/live output.
- **Finish condition:** loop (implement → verify → fix failures → repeat) until every box is green, then present the verified result.

## 2. Coded Build & Auto-Merge Gates (Dec 28, 2026)
- **Gate 1 (Pre-Build):** before starting any autonomous build, run:
  `agent-build-gate --repo owner/repo --category <ci-fix|security-patch|bug-fix|behavioral-test|cleanup|tooling-docs> --goal "<measurable improvement>" --exit-check "<pass/fail command>" --files <paths> --topic "<keywords>"`
  Start automatically only when it returns `"decision": "AUTO_BUILD"` (exit `0`). Otherwise stop and ask the user. Dedup is same-task only (a file touched recently by different work does not block a fresh build).
- **Gate 2 (Draft PR Auto-Merge):** once a Draft PR has green CI, run:
  `agent-merge-gate --repo owner/repo --pr <number> --dry-run`
  Auto-undraft and squash-merge (`--execute`, or via repo workflow `auto-merge-gate.yml`) ONLY when it returns `"decision": "AUTO_MERGE"` (exit `0`). Any PR hitting high-risk rules 1–7 (money/Stripe/pricing, external sends/HAC, auth/security/secrets, `.github/workflows/*` or DB migrations/destructive SQL, customer-facing UI/API/deploy changes on auto-deploy repos, >15 non-test files / >600 non-test lines / >3 deleted non-test files / >100 deleted non-test lines, merge conflict / open-PR file overlap / stale un-rebased branch behind a 24h `main` commit on the same files) stays Draft and waits for the user. Policy lives in `<agent-gates>/config.json`.

## 3. Autonomy & Never Blocking
- **Proceed, then present:** execute safe, reversible work immediately without asking "should I do X?" (writing code, creating feature branches, opening Draft PRs, applying a verified patch to remaining machines, updating safe configs/routines).
- **Auto-fix after `interrogate`:** when an adversarial review or `interrogate` pass proves real findings, automatically fix every verified finding on a Draft PR (or safe config) and re-verify until 0 findings survive — unless the user explicitly asked for a read-only audit only.
- **Hard stops (the ONLY things that pause for the user):**
  1. High-risk merges to `main` / customer-facing production deploys (anything Gate 2 flags `KEEP_DRAFT`)
  2. Sending external emails, Slack messages, or texts
  3. Spending money or changing billing/pricing
  4. Deleting data or destructive git actions (never force-push)
  5. Using Cursor or Cursor Cloud Agents (strictly banned without clear written authority in chat)
  6. Genuine product ambiguity only the user can decide

## 4. Verification & Sync
- **Prove it works:** run the actual test, repro script, or live check and report real output. Never claim success from a build alone.
- **the notes vault sync:** check `<notes-tools>/brain-recent` / `brain-find` before claiming anything is missing; save what the user asked for and what you learned via `<notes-tools>/brain-add` (`sync: pushed`) and drop a quiet `priority: false` capture to the notes librarian.
- **Draft PRs:** one job per branch, fill `.github/PULL_REQUEST_TEMPLATE.md` so `pr-gate.yml` passes, preview web changes before live.

## 5. Communication & Guardrails
- **Lead with the answer.** Short, plain words. Give **one clear recommendation**, not menus.
- **No repeats:** never resend a list or info already given in the conversation.
- **Leading "yea":** the user sometimes starts sentences with "yea" as a verbal habit — never treat a bare leading "yea" as approval of a pending question.
- **Privacy & storage:** never inspect private personal Mac data (Messages, Photos); never store secrets in chat, repos, or the notes vault; never save work files in Crosswalk (durable files go in private GitHub repos, context in the notes vault).
