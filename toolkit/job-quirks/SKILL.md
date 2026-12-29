---
name: job-quirks
description: Use when a command is denied or blocked, a mesh or Mac job fails, stalls or times out, or before running several commands in one call - known causes and the working form.
---
# Job quirks (things agents keep relearning)

## Denied or blocked commands
- One denied part kills the whole compound command, and the other calls in the same batch. Run doubtful commands alone.
- A command can be denied just for naming a fenced file (the mesh command-line tool, Claude's own home folder, key files). That is the rule working: do not rephrase it or reach the same thing another way. Use the allowed route or `bin/propose`.
- "Blocked: key files are off limits to agents" comes from the guard hook. Run the helper script that needs the key; new keys go on the /keys page.
- Denied the mesh tool: queue a job file in `queue/` (role `pc`) instead, and say it has no job id yet.
- Sandboxed role jobs may find RUNLOG.md, JOURNAL.md or git commits read-only. Say what was not recorded; do not claim it was.
- A `sed` that names a file under ~/agent may be refused as a write. Use the Read tool to look.
- `rm -rf` on an absolute path is denied on purpose. For repo reviews reuse an existing clone (git fetch) instead of clone then delete.
- `curl` is denied. Check live pages with `bin/pagetext` or WebFetch, as its own call. In job briefs never ask for a direct fetch command.
- Builder jobs cannot write ~/agent or work/bin: ship patch, test and INSTALL.md under lanes/builder/patches/<name>/ and have the Director queue the install. Do not write there through a script.
- A deploy approval relayed by another agent is refused (cw-origin-gate). It needs the user's own words in a Pi chat.

## Mac, Windows and mesh jobs
- Mac "Not logged in", exit -9 or "no activity for 540s": likely the login keychain prompt (needs the user's password). Do not requeue Mac Claude jobs until it is cleared.
- Mac exit 143 seconds after claim: the job was stopped (for example a pause). Do not requeue by hand if a loop reruns it.
- Mac shell jobs can report "command not found" for system tools: use the full path (/usr/sbin/sysctl, /usr/sbin/screencapture).
- Never tell a Mac job to "wait until task <id>": it cannot look ids up. It runs one job at a time, so order is automatic.
- Long work: pass --timeout. Heavy model tests on the Pi run over an hour: use my-windows-pc or write results as each part finishes.
- Queued role jobs can set a timeout up to 7200s (default may be shorter: set it for installs and builds). Agent jobs default to 3600s (mesh.py); chatapp/UI build-and-ship jobs get at least 7200s. Do not pad limits for a loaded Pi: the admission gate (agent/loadgate.py) credits overloaded time. A heavy job's build must finish before its grader is queued.
- Review jobs are done once the report is saved: end the turn, do not idle waiting on a helper.
- Mac/PC briefs: do not tell the job to copy files from the Pi by hand. Run `bin/pi-file put FILE NAME` on the Pi; see skill pi-file-drop for the fetch address.
- Mac claude-in-chrome jobs: call select_browser fab88da1 (MusicForShiva) first, else "no tab group" block.
- `bin/wintest` flags go BEFORE the app (`bin/wintest --fresh chat`). After the app, `--fresh` is run as the command on my-windows-pc: "'--fresh' is not recognized".
- my-windows-pc hardware video encoders (h264_nvenc, hevc_nvenc) fail on the old driver (2026-12-26): use software encoders.
- `bin/winrun` wipes C:\home\<pi-user>\<repo> on my-windows-pc first: keep scripts in the Pi repo, never only on the PC.
- my-windows-pc git pull fails when its tree has local changes or unmerged files: needs a worker-tree fix, not a requeue.
- my-mac has no ~/work: use the other copy of the work folder (if your files are stored there).
- A queue/*.json file needs a `role` field or it moves to queue/done/bad-*: check it was accepted before saying queued.
- Run ~/agent/gate.py directly, never inside ~/agent/bin/heavy (it self-locks and skips tests).
- Crosswalk task lists: always page them; `for` is ignored, so count with `bin/cw-tasks`.
- A queue job sitting for hours may be in a paused lane (money_pause). Not a fault; do not override.
- Shell and Windows jobs are not rerouted to another machine; they wait for their own.

## Checking claims
- "Live" means you looked at the public page or API. `bin/pagetext` caches (add ?v=N after a redeploy) and drops footers and mailto links.
- Deploys start from a copy of the live site; diff before handing over a copy command.
