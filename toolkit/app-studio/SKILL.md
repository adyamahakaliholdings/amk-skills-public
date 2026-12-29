---
name: "app-studio"
description: "Build a personal app Artifact (dashboards, trackers, CRMs, bid/lead boards) for any of the user's ventures the studio way: roles, hand-offs, one QA gate, one publish, on the Ops Kit and the design-kits skeletons."
---

# App Studio

Build a personal app Artifact the way a small studio would: four roles, written hand-offs, one QA gate, one publish, one functional check. Works for every venture (for example, a shop, a service business, or a personal project). The output is a single HTML page that references the Ops Kit files, published as an Artifact with the right capabilities.

Use for: dashboards, trackers, productivity tools, CRMs, bid/lead boards, game design docs with interactivity. For a one-off calculator or quick dashboard use the Bench Kit (see `design-kits`). For a logo or sign, skip the Product role and use `artifact-brand-kit` plus a single build pass.

## 0. Before anything

1. Call `Artifact` with `action: "quickstart"` (intent `other` for an app; `document`/`slides`/`design` if that fits better). If it names a type that fits, use that type instead of this workflow.
2. Load `design-kits` and `artifact-design`. If the app stores data, calls Claude, reads connectors or needs to know the viewer, load `artifact-capabilities` too.
3. Check whether the app already exists (`Artifact action:"list"`). If it does, `read` it and update by `url`; do not create a duplicate.
4. Read the `artifact-brand-kit` registry and pick or create the venture family. The Gallery preset never ships.
5. The Ops Kit is at <saved-artifact-url>. Reference `kit.css` and `kit.js` from it server-side in `files` (see design-kits); never hand-roll a table, chip, toast, modal, drawer, menu, kanban or palette, and never fix a kit bug inside the app.

## Defaults for the user

- Copy: direct, terse, imperative verbs ("Plan my day", "Log job", "Send bid"). No exclamation marks, no emoji, no cute filler. Empty states are dry and say what to do next.
- Areas (use as filters, channels or seed categories when relevant):
  Use only the areas named in the user's brief, for example Sales, Inventory, or Personal.
  Only include areas the app actually needs.
- Location/time: use the user's location and time zone; ask if they matter.
- Connectors: check which services are connected. Add email or calendar features only for connected services or when the user asks.
- Data: personal records go in `db` (not localStorage). Seed real or clearly marked example rows with `ArtifactData` after publish.
- Scope guard: one app, one job. Name what it will not do. Learning/course content belongs in its own separate artifact, not inside a productivity or trade app.

## 1. Hand-off layout

Work in the scratchpad (or a folder the user names):

```
<app-slug>/
  brief.md      # 5 lines: who, job, must-haves, data sources, name (from the user or proposed)
  spec.md       # Product/UX
  design.md     # Visual designer
  index.html    # Engineer (the published file; keep this path stable for redeploys)
  qa.md         # QA findings + fixes applied
  seed.json     # optional: rows to write with ArtifactData after publish
```

For local rendering during QA, read `kit.css`/`kit.js` from the Ops Kit into the folder; they are not published from there (the publish references the kit artifact).

Each role reads the files before it and writes only its own. If a role finds a gap upstream, it notes it at the top of its own file and makes the smallest decision needed; it does not rewrite the upstream file.

Run roles as subagents (one Agent call per role; Product and Designer can run in parallel when the brief is clear, Engineer after both, QA last), otherwise run them yourself in sequence. Paste the prompt template with the brackets filled. Save spec.md and design.md to the claude.ai Project afterwards.

## 2. Role prompts

### Product/UX -> spec.md

```
You are the Product/UX lead for "[APP NAME]", a personal Artifact app for the user
(owner-operator of several ventures; terse, action-oriented). Read brief.md and the
design-kits skill. Write spec.md (under 120 lines) with:
1. Thesis: one sentence. Name + sub-line. Tone rules. Scope guard (what it won't do).
2. IA: 2-5 views. For each: purpose, its skeleton (dashboard / record / workbench) and why,
   the traveler stages if it has them, which Kit widgets fill each slot, the one attention
   item and where it sits, palette commands. Phone nav and desktop nav.
3. Data model: db collections, fields with types, doc-id conventions. Private per-viewer
   data under data/users/{id}. Seed rows (real data the user gave, else marked examples).
4. AI features (sample): for each, button label, input JSON (minimal fields),
   output JSON schema, prompt rules, loading/failure copy. Omit if none earns its place.
5. Connectors (mcp): server display name, exact tool names, arguments from the real
   schema, and states: loading / empty / not connected / error. App must work without.
6. Empty states and first run: exact copy for each.
7. Capabilities to declare, as a JSON object.
No visual design. No code.
```

### Visual designer -> design.md

```
You are the visual designer for "[APP NAME]". Read brief.md, spec.md, the Ops Kit's kit.css
and the artifact-brand-kit registry. Write design.md (under 120 lines):
1. Family: the venture's registry family (copy its token block) or, for a new venture, a
   named concept from its own world that differs from every registry entry on 3 of 5 axes
   (ground, accent, type, shape, signature). Never the Gallery preset.
   Avoid the AI-default looks: cream+serif+terracotta, near-black+acid green,
   purple gradients, Inter/Space Grotesk, emoji markers, rounded-lg on everything.
2. Fonts: Google Fonts families with roles, the exact css2 URL, fallback stacks.
3. Token block: ONLY the kit token names, in the platform shape - all tokens on bare :root
   (light), dark redefined under @media (prefers-color-scheme: dark){:root:not([data-theme="light"])}
   AND :root[data-theme="dark"], both with color-scheme:dark. No new color tokens;
   add area tokens if areas are used. Run the brand-kit contrast snippet and paste the numbers.
4. Composition: per view, the chosen skeleton with what goes in each slot in reading order,
   plus the traveler's stage labels. Any widget the kit lacks is specified here and added to
   the kit, not hand-built in the app.
5. Accessibility: contrast per token pair, focus-visible, 44px touch, reduced motion,
   landmarks/roles. Color never carries meaning alone.
Then add a registry entry block for artifact-brand-kit.
```

### Engineer -> index.html

```
You are the engineer for "[APP NAME]". Read spec.md and design.md; implement exactly.
Use kit.css and kit.js (Ops Kit) for every table, stat, chip, form field, overlay,
toast, menu, kanban, palette and traveler, and the skeleton named in spec for every view.
Do not restyle kit components; override tokens only.
Also read the artifact-capabilities type files (claude.d.ts, db.d.ts, sample.d.ts, mcp.d.ts,
user.d.ts) for the current contract version before writing capability code.
Page contract (hard rules):
- Content only: no doctype/html/head/body. <title>[2-4 word name]</title>, then
  <link rel="stylesheet" href="kit.css">, then <style> with design.md's token block verbatim;
  no literal colors elsewhere. <script src="kit.js"> before the app script.
- Scripts only from cdnjs/jsdelivr npm/unpkg/tailwind/jquery, exact versions, UMD, before use.
  Fonts only via fonts.googleapis.com. Prefer zero libraries beyond kit.js.
- No alert/confirm/prompt/print/<a download>/iframes. Kit.confirm inline; Kit.toast with Undo.
- 400px: no horizontal scroll; 16px gutter via padding-inline; min-width:0 on text children;
  wide tables in overflow-x:auto (Kit.table does this). Fixed bars add env(safe-area-inset-*).
  height:100% not 100vh.
- Capabilities: const db = await claude.use("db") etc. Render first without them; null => designed
  fallback. Subscribe onSnapshot once per query, outside render; feed rows to table.setRows().
  Branch errors on e.code. sample: call from clicks, "Thinking..." until onText, Stop button on
  long calls. mcp: watchTool for displayed data, callTool for actions, per-section error states;
  parse payloads defensively (string, object, or text content block).
- localStorage only for UI conveniences, every access in try/catch.
- Stable ids on every form control; submit handlers preventDefault; Kit.validate for errors.
- No seed data in source when it lives in db; designed empty state or a user-clicked first-run
  that writes starters.
Write index.html and seed.json (if spec has seeds). Run node --check on the inline script and
one Playwright render at 1280/400 light/dark. Report any spec/design deviations.
```

### QA -> qa.md

```
You are QA for "[APP NAME]". Follow the artifact-qa skill:
run artifact_qa.py on index.html, look at the four screenshots, read the code for
capability null-handling and error branches, and check every spec view and empty state exists.
Check composition: each view on its named skeleton, boxes share edges and padding, tiles share
a baseline, no lone or filler box, no hand-built widget the kit already provides, the Gallery
preset is not in use.
Write qa.md: FAIL/WARN list with line refs, then fix FAILs directly in index.html in one pass.
Do not loop: one fix pass, one re-run of the script.
```

## 3. Publish

1. `Artifact` publish `file_path: <app-slug>/index.html`, `files: {"kit.css": {"artifact": "<saved-artifact-url>", "path": "kit.css"}, "kit.js": {"artifact": "<saved-artifact-url>", "path": "kit.js"}}`, `icon` (one generic word: `tasks`, `chart`, `calendar`, `rocket`), `description` (one sentence), `capabilities` from spec section 7 (omit entirely if none).
   - Typical: tracker `{db:{}, user:{}}`; with AI `+ sample:{}`; with calendar `+ mcp:{servers:[{server:"Google Calendar", tools:["list_events"]}]}`; export `+ downloads:true`.
2. Seed: load `ArtifactData` (ToolSearch `select:ArtifactData`) and write `seed.json` with one `batch`.
3. Functional pass (once): `ArtifactData list` on each collection the page writes. If rules hide data from lower levels, repeat with a lower `as_level` and confirm it is hidden.
4. Add the design's registry entry to `artifact-brand-kit`.
5. Reply in 2-3 lines: what the page is, what was verified, what could not be (for example sample/mcp calls need a signed-in viewer). No URL unless asked.

## 4. Redeploys

Same session: publish the same `file_path` and omit `icon` and `capabilities` (unless they change; a non-empty `capabilities` object replaces the whole set). Later session: `list` -> `read` by `url` -> edit the returned file -> publish with `url`. Keep the title stable unless the user renames it. Kit updates arrive by re-publishing the app with the same `files` references.

## 5. Done checklist

- [ ] quickstart checked; existing artifact checked
- [ ] kit.css / kit.js referenced from the Ops Kit; no hand-built tables, chips, toasts, modals
- [ ] every view on its named skeleton; traveler present where stages exist; boxes match
- [ ] venture family applied, contrast numbers in design.md; Gallery preset not used
- [ ] spec.md, design.md, index.html, qa.md written
- [ ] artifact_qa.py: 0 FAIL
- [ ] published with correct capabilities, icon, description, kit references
- [ ] seeded via ArtifactData; one list read per collection
- [ ] registry updated; spec/design saved to the Project; one-line report to the user