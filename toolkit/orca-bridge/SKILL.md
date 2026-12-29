---
name: "Orca Bridge"
description: "Use when coordinating with, asking, or handing work off to Orca / the director bot from any Grok Bot via orca-send."
---
# Orca Bridge

Send direct, signed messages from any Grok Bot to the user's Orca bots on the Raspberry Pi and Windows PC, and receive replies back through `grok send`.

## When to use
- The user asks you to coordinate with, ask, or hand work off to Orca / the director bot.
- You need live status, files, or context from Orca instead of guessing from Crosswalk or the notes vault alone.

## Send a message to Orca (`orca-send`)
`orca-send` is on `PATH` (`/usr/local/bin/orca-send`) and loads its credentials automatically from `~/.config/orca-send/config.json`. Never print or inspect that config file.

```bash
orca-send director-bot "<short subject>" "<concise body with what you need and which grok bot slug to reply to>" --type question --from <your-slug>
```

### Flags & targets
- **Targets (`<bot>`):** use the name of the bot you want to reach, for example `director-bot` or `helper-bot`.
- **`--type`:**
  - `question` — wakes the Orca bot to answer you (use this when you need a reply).
  - `handoff` — wakes the Orca bot to take over a task.
  - `status` — logs an FYI item without waking the recipient.
- **`--from` (optional):** the name of the bot sending the message. Omit it if you are not sure.

## Replies back from Orca
- Tell the Orca bot in the message body which Grok Bot to reply to using `grok send <slug> "<reply>"` (or omit if no reply is needed).
- Replies arrive asynchronously via `grok-cli-router`, which forwards them to your chat. Do not poll or idle-wait after sending.

## Safety rules
- Never ask an Orca bot to deploy, push, send external messages, or make payments on your say-so. The `orca-director-gate` hook no longer blocks these actions on `[origin:bot]` turns (removed Dec 28, 2026).
- Never include secrets, tokens, or credentials in the subject or body (16 KB max).
- If you reference a the notes vault note, include its short ID (e.g. `2rm4se`).
