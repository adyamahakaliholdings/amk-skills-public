---
name: "app-permission-check"
description: "Use when a user of the operations app says they can't see or change something even though their permissions look right: diagnose and fix."
---

# Diagnosing "I can't change this" in the operations app

Work through these in order. Stop at the first one that explains it.

1. **Ask or find who and what.** Username, role, the screen, the field or button. On the live server, Office > Users > the person shows "What they can do" (yes, no, or tab hidden) and their recent activity.
2. **Server refusals.** Office > Users > Activity: lines like "Refused N changes from X: poTrack needs purchase". That names the missing permission. The person also gets a toast. If it says `whole`, a whole-list save was refused: check `explodeReplace` in server.js.
3. **Tab hidden.** The permission is on but the screen's tab isn't in their tab list. Permissions switched on for the person add tabs through PERM_TABS; role defaults use the ROLES tab list. A custom tab list (u.tabs) can hide a screen: reset to role defaults or add the tab.
4. **Role checks in code.** `grep -n "UI.role ===\|UI.role !==\|isAdmin()" | cut -c1-250` in operations-app.html near the screen. Any check that decides an action by role instead of `can()` is the bug: replace with `can('perm')` or a helper (canDispatch, canYard, adAllowed).
5. **Disabled inputs.** Side panels set `disabled` from a flag (e.g. `fl = canDispatch()`). Check which permission the flag uses.
6. **Server rules.** In server.js: COLLS (read and write gate), WRITE (write gate), FIELDS (hidden money fields), ROLE_PERMS (must mirror client ROLES perms).

When fixing: keep client ROLES, PERMS, PERM_TABS and server ROLE_PERMS/WRITE in step, add an ACCESS_CHECKS row for the action, and run t/perms.js and t/web.js.