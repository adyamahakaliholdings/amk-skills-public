---
name: "operations-app-update"
description: "Use when changing or adding features to a single-file HTML operations app and its VPS web server: setup, code layout, low-token workflow, testing, packaging and saving."
---

# Updating a single-file operations app

This example operations app is one large HTML file (`claude/files/operations-app.html` in the the operations app project) plus a Node server (`claude/files/web/server.js`, no packages). It runs at the project's live domain. The file names below are examples; use the equivalent files in your project. Updates replace the app and server only, never the data.

## 1. Get the files (cheaply)
- `project_read` the big HTML: it returns a `local_file` path. Copy it to `~/af/operations-app.html`. Never print it.
- Small files (server.js, install.sh, README.txt, build-web.py, decisions.md) come back inline: write them to `~/af/web/` etc. once.
- Tests live in `claude/files/tests/` (run.js harness, flows, perms, alltabs, web, web3, restart.sh). Copy them to `~/af/t/`.

## 2. Find code without reading the file
- Several lines are huge embedded data (map polygons, images). Always pipe through `cut -c1-300`.
- Map with targeted greps: `grep -n "^function render\|^const .*ById" | cut -c1-120`, `grep -n "can('"`, `grep -n "UI.role ==="`.
- Then `sed -n 'A,Bp' | cut -c1-500` only the region you need.
- Key anchors: `render()` dispatch map, `TABS`/`NAV`/`ROLES`/`PERMS`, `ensureAll`, `todayItemsV16`, `/* ================= Web server mode` (new code goes just above it), `afSend`/`afDiff` (sync), `renderOdoo`/`odooRows`/`applyOdoo` (Odoo files).

## 3. How to add code
- Write the new block in `~/af/src/vNN*.js` files, then insert them with a small python script just before the `Web server mode` marker. Patch existing lines with python `replace` that asserts the old text appears exactly once.
- Wrap, don't rewrite: `const _x = fn; fn = function(){ ... _x() ... }` (function declarations are reassignable). New tabs: push to TABS, NAV, a `<section class="view split" id="v-tab">`, and wrap `render`.
- Screens check `can('perm')`, never `UI.role`. A new permission needs: PERMS entry, ROLES defaults, PERM_TABS entry, server ROLE_PERMS and (if it guards a collection) server WRITE.
- New collections: create in `ensureVNN`, store dates as 'YYYY-MM-DD' strings, give records stable ids (deterministic ids when every client may auto-create the same record).
- Server: collections with money fields go in FIELDS; write rules in WRITE; never send secrets (NEVER_USER).

## 4. Test (headless Chromium, CDN served locally)
- cdnjs is blocked from the sandbox. Once per session: `npm i pdfjs-dist@3.11.174 xlsx@0.18.5 d3@7.8.5 jsbarcode@3.11.5 qrcode-generator@1.4.4` in the scratchpad `libs` folder; run.js routes cdnjs URLs to those files.
- Prototype: `node t/alltabs.js` (every tab, every role, must print "no errors"), plus feature tests.
- Server: `python3 build-web.py` then `bash t/restart.sh` (fresh data dir, uses a pid file; never `pkill -f server.js`, it kills your own shell), then `node t/web.js`, `node t/web3.js`.
- Screenshots only for screens whose layout changed; read 2 or 3, not every one.

## 5. Ship
- Pack `web/` (server.js, install.sh, README.txt, public/index.html) as `operations-app-web.tgz` with top folder `operations-app-web/` into `<private-path>`, SendUserFile it.
- Save to the project with `project_write` + `local_path` (contents never enter context): operations-app.html, web files, tests, and new rows at the top of decisions.md.
- Bump the version label in the header (`· vNN`).

## 6. Use helpers to save effort
- One Explore agent ("medium") to locate where a behavior lives when greps don't find it in 2 tries; ask for line numbers only.
- One general-purpose agent to review a finished diff for role-vs-permission checks, silent server drops and missing ensure defaults, while you package.
- Don't delegate the edits themselves: the file needs one consistent author.