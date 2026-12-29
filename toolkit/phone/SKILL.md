---
name: phone
description: Control the user's real iPhone through macOS iPhone Mirroring (read the screen, open apps, tap/swipe/type, tour an app, test the Chat web app). Use when a task needs something looked at or done on the phone.
---

# Phone

Run from `~/agent/phone/scripts/`:

| Command | Does |
|---|---|
| `./connect.sh` | Open iPhone Mirroring, check permissions/window/connection; one line. Run first. |
| `./look [/abs/out.png]` | Screen as text, `x,y label` per line (optionally save the image). |
| `./go Settings` | Open an app, print its screen. |
| `./do 'tap General; swipe up; type wifi'` | Many steps in one call; stops at the first failure, ends with the screen text. Steps: `tap <label or x,y>`, `swipe up/down/left/right`, `type`, `go`, `home`, `back`, `wait <s>`, `look`. |
| `./tour Maps` | Screenshot each bottom tab (and scrolled) into `../recordings/…/index.html`. Read-only. |
| `./test-chat [Icon name]` | Open the Chat web app from the Home Screen, walk and screenshot it. Sends nothing. |

## Save tokens
- Use `look` text first. Open a PNG only when layout, icons or colour matter.
- Batch steps in one `do`; don't call `tap` then `look` separately.
- For a tour, read the text in `index.html` before opening any image.

## Safety
- **Ask the user before anything that sends, pays, publishes or deletes.** `do` refuses such labels; add `--approved` only after the user says yes to that exact action. Icon-only buttons (a send arrow) can't be detected, so the rule is on you.
- Messages, Photos, Notes and Passwords are denied everywhere. Never work around a refusal.
- `waiting: …` means the user is using the Mac (needs 10 min idle) or the mirror window isn't in front. Don't activate or raise windows; report it and stop.
