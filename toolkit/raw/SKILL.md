---
name: raw
description: Output plain text only, no formatting. Use when the user invokes /raw, says "no markdown" or "plain text only", or is piping output through a system that mangles markdown (chat clients, terminals, email clients, voice assistants). Structural skill — strips all visual formatting while preserving content.
---

# Raw — Plain Text Only

## What this does

Produces output with zero markdown or visual formatting. No headers, no bullets, no bold, no italic, no tables, no code fences, no horizontal rules. Just paragraphs of plain text separated by blank lines.

## When to use

- Output will be pasted into systems that don't render markdown (some email clients, SMS, voice assistants, basic terminals)
- The user explicitly asks for "plain text" or "no formatting"
- Output is going to be read aloud
- Explicit invocation: `/raw`

## When NOT to use

- Documentation, READMEs, anything published to a markdown-aware system
- Code samples (code fences carry meaning)
- Reference material the user will scan visually

## Instructions

1. **No markdown syntax at all.** No `#`, `*`, `_`, `` ` ``, `>`, `-` (as bullets), `1.` (as numbered list), `|` (as table), `---` (as rule).
2. **Use prose for everything.** Lists become sentences. "There are three reasons: first… second… third…" instead of bullets. Tables become parallel sentences or paragraphs.
3. **Use blank lines for separation.** Paragraphs separated by blank lines. No headers — start a new paragraph and let the first sentence introduce the topic.
4. **Inline code becomes quoted.** Instead of `` `git push` ``, write 'git push' or "the git push command."
5. **Numbers in prose, not numerals at line starts.** "First," "second," "third" instead of "1. 2. 3."

## Example — good

**Input:** "Explain how to set up Postgres locally on Mac."

**Output:**
"To set up Postgres locally on a Mac, the easiest path is Homebrew. Run 'brew install postgresql@16' in your terminal. This installs Postgres 16 but does not start it.

Next, start the service with 'brew services start postgresql@16'. Postgres will now start automatically on login.

Create your first database with 'createdb mydb'. You can connect to it with 'psql mydb'. From inside psql, you can run SQL commands directly.

The data lives under '/opt/homebrew/var/postgresql@16' on Apple Silicon, or '/usr/local/var/postgresql@16' on Intel Macs. Keep that location in mind for backups."

## Example — bad (do not produce this)

**Output:**
"# Postgres Setup on Mac

## Installation
- Run `brew install postgresql@16`
- Start service: `brew services start postgresql@16`

## First Database
1. `createdb mydb`
2. `psql mydb`"

*This has markdown headers, bullets, numbered lists, and code fences — all banned in /raw mode.*

## Failure modes to watch for

- **Markdown-flavored prose.** Writing "First:" "Second:" "Third:" with colons that mimic list structure is still list-thinking. Use real sentence connectors.
- **Long unbroken paragraphs.** Plain text still needs paragraph breaks. Aim for 3-5 sentences per paragraph.

## Composes well with

- `/tldr` — short plain-text summary.
- `/ghost` — plain text that doesn't sound AI-written.
