---
name: "game-milestone-check"
description: "Run the Director's proxy playtest when a game milestone's last PR merges: headless client screenshots, test count, RECONCILE entry, Mac sync. Use at the end of each milestone M3–M9."
---

# Game milestone check

Run from `~/my-game` on a fresh `git pull`. Only when no open PRs remain for the milestone.

1. **Tests.** `tools/gametest.sh 2>&1 | tail -2` must end "All N required tests passed". Record N.
2. **World smoke.** `Xvfb :83 -screen 0 1280x720x24 & XP=$!; sleep 2; DISPLAY=:83 GAME_SMOKE=world timeout 1200 ./gradlew runClient --console=plain > /tmp/game-check/smoke.log 2>&1; kill $XP`. Screenshots land in `run/screenshots/m2_*.png`. Read 2 of them (spawn, valley) with the Read tool and confirm daylight, terrain, no missing textures. `grep -ci exception /tmp/game-check/smoke.log` should only count the OpenAL/auth lines.
3. **Milestone-specific shot.** If the milestone added a HUD or screen, run its smoke too (`GAME_SMOKE=hud` saves `build/screens/hud_*.png`).
4. **Gate conditions.** Compare against the Ready tab's human-gate line for the milestone (docs/ready-for-development.md). Every condition must map to a passing GameTest or a screenshot; list any that don't.
5. **Log.** Append to `<scratch>/RECONCILE.md`: `<n>. <MILESTONE> PROXY CHECK PASSED/FAILED: <tests>, <shots seen>, <unmet conditions>. <MILESTONE> CLOSED.` A FAILED check holds the next milestone until fixed.
6. **Mac sync (if the device bridge is up).** Build the jar `./gradlew build -q`, then copy `build/libs/my-game-*.jar` to the Mac's `Desktop/Game Development/my-game/build/libs/` through device_commit_files from `<private-path>`. Skip silently if the bridge is absent.
7. **Tell the user** in ≤5 lines: milestone closed, test count, what they could play, what's next.