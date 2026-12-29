---
name: test-our-apps
description: Use before saying a change works in the dashboard, chat app, server code, router or a skill - the command that tests each one.
---
# How to test each app
| What | Where | Command |
|---|---|---|
| Dashboard UI | ~/agent/dashui | `npm run build`, then `npm run uxgate` (must pass before a UI commit); `npm run verify:fast` |
| Chat app | ~/agent/chatapp | `npm run build`, `npm test` |
| Chat or dashboard on my-windows-pc | ~/agent | `bin/wintest chat` or `bin/wintest os` (flags such as `--fresh` go before the app name) |
| Server Python | ~/agent | `venv/bin/pytest test_<name>.py` for the file you changed |
| Router, economizer | work/lanes/router (and /economizer) | `python3 -m unittest test_<name>` from that folder |
| Team skills | work | `bin/skillcheck.sh` must say "skills ok" |

- UI changes also need screenshots you actually look at, phone and desktop size (~/agent/dashui/TESTING.md).
- Report the route, size and state you checked. A test that was not run is "not run".
- Compare failures with the unchanged code before blaming your change; some tests already fail.
- Agent tests: MAX_*TOKENS is not a secret for guard_hook; clear the 30s job cache (`mn._JOBS`); bot tests point NIGHT_FILE at a temp file. Run python under `-I` needs sys.path.insert of the script dir.
