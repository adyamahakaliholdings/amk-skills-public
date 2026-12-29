---
name: "design-kits"
description: "Use before building any artifact, one-off tool, dashboard or generated PDF for the user's ventures: picks the kit (Ops, Bench, Paper), the page skeleton (dashboard, record, workbench), and the venture token block."
---

# Design Kits

Three kits replace stock widgets. They are venture-neutral (Example Business, Example Flooring Business, Example Construction Business, scrap trade, vending, import resale, personal): a venture is a token block, never a different kit.

| Surface | Kit | Artifact |
|---|---|---|
| Business apps: CRM, ERP companions, trackers, boards, multi-view dashboards | **Ops Kit** (`kit.css` + `kit.js`) | <saved-artifact-url> |
| One-off tools, calculators, quick single-file dashboards, explainers with a result | **Bench Kit** (inline `<style>` + `<script>`) | <saved-artifact-url> |
| Generated PDFs: checklists, bid summaries, SOPs, reports, closeout packets | **Paper Kit** (`paper/paper.css` + `paper/render_pdf.py`) | files on the Ops Kit artifact |

Use these URLs; do not search by title (a renamed or duplicated artifact is a known failure). If a URL is dead, say so and ask; do not rebuild silently.

## Ops Kit (business apps)

- Reference the kit server-side so apps track kit updates; copying is the exception, not the rule:
  `files: {"kit.css": {"artifact": "<saved-artifact-url>", "path": "kit.css"}, "kit.js": {"artifact": "...same...", "path": "kit.js"}}`
  Any fix to a kit widget is made on the Ops Kit artifact and republished there, never in one app's copy.
- `index.html`: `<title>`, then `<link rel="stylesheet" href="kit.css">`, then `<style>` holding only the venture token block, then markup, then `<script src="kit.js">`, then the app script.
- Components: `.k-btn` (primary/ghost/danger/sm/icon/loading), `.k-chip` (good/warn/bad/accent/outline), `.k-tag` (+`stamp`), `.k-stripe`, `.k-meter`, `.k-seg`, `.k-tabs`, `.k-field`/`.k-input`/`.k-toggle`/`.k-select`, `.k-callout`, `.k-kv`, `.k-list`, `.k-timeline`, `.k-steps`, `.k-empty`, `.k-skel`, `.k-board`/`.k-col`/`.k-kcard`, `.k-traveler`, shell (`.k-shell`, `.k-side`, `.k-topbar`, `.k-main`).
- Behavior (`window.Kit`): `table()` (sort/filter/paginate/select/bulk/loading/emptyAction), `stat()`, `sparkline()`, `segmented()`, `tabs()`, `modal()`, `drawer()`, `menu()`, `toast()` (with `action` for Undo), `confirm()` (inline), `palette()` (Cmd/Ctrl-K), `kanban()` (drag + arrow keys), `validate()`, `tooltips()`, `themeToggle()`, `fmt.*`, `h()`.
- Rules: every list of records is `Kit.table`; every destructive action is `Kit.confirm` or a toast with Undo; detail views are drawers or a record page; summaries are `Kit.stat`; never `alert/confirm/prompt`.

## Page skeletons (pick one per view; never invent a fourth)

| View type | Skeleton | Classes |
|---|---|---|
| Overview of many things (home, pipeline, week) | **Dashboard** | `k-page` > `k-pagehead` > `k-traveler` (optional) > `k-topline` (2-4 equal tiles) > `k-body` (main + `k-aside`, 3 cards max, attention item last with a stripe) |
| One entity (a PO, a job, a vendor, a lead) | **Record** | `k-record` > `k-rechead` (identity + chips + actions) > `k-traveler` (its stages) > `k-recbody` (two detail cards, `rail` for activity, full-width `flush` card for line items) |
| A canvas you work in (board, calendar, editor, map) | **Workbench** | `k-workbench` > `k-bar` (sticky actions) > `canvas` |

A dashboard with nothing worth a topline drops `k-topline`; it never fills tiles to satisfy the shape. An aside that would need a filler card loses the aside and the main spans full width.

## Signature device

`.k-traveler`: the routing-strip that names the stages of whatever the page tracks (quote > prep > base > flake > topcoat; draft > approved > production > crated > shipped). One per page, under the head. It is the one element that makes an app recognizably ours in any venture's colors.

## Venture looks

The Ops Kit gallery ships presets for Ledger (Trade Dashboard), Console (Example Business command center), Example Flooring Business, Example Construction Business, Scrap, Vending, Import. `Gallery` is the neutral look for the gallery page only and never ships in an app. Copy the matching preset's token block (both dark blocks included) into the app's `<style>` as the `:root` overrides; the registry in `artifact-brand-kit` is the source of truth for families and additions. Every preset passed contrast (ink-1 >= 7:1, ink-2/ink-3/accent-text >= 4.5:1 on bg, surface and sunk; button text >= 4.5:1); re-run the brand-kit contrast snippet after any token change.

## Bench Kit (one-off tools)

- Single file. Copy the `<style>` block (tokens + components) and the `B` script block from the Bench Kit artifact (`Artifact action:"read"` on its URL).
- Layout: `.bench` = inputs panel left, `.readout` right (the one number to trust). `.panel`, `.field`, `.unit`, `.seg`, `.toggle`, `.chip`, `.callout`, `.meter`, `.kv`, `.tbl`, `.tabs`, `.copy`, `.empty`, `details.note`.
- Charts: `B.bars()` and `B.line()` draw to scale with nice round ticks (`B.nice`). Never estimate chart data; compute it.
- Any rate, price or constant that is not from the user is labeled EXAMPLE in the code and in a callout; when the tool is for real use, the first step is replacing them from their sheet.
- A one-off that a person will come back to, share or edit is a Bench artifact. An inline Visualizer drawing is for a picture inside an explanation only; it never carries a calculator or a table of someone's data.

## Paper Kit (generated PDFs)

- Pull `paper/paper.css`, `paper/render_pdf.py`, `paper/README.md` from the Ops Kit artifact (`Artifact action:"read"` with `paths`). Write the document as markdown with front matter (`title, subtitle, venture, org, docid, date, prepared, for, signoff`), then `python3 render_pdf.py doc.md doc.pdf` (Playwright + Chromium). Output: Letter, running header (org · docid / title), footer (date / Page x of y).
- Type is Inter Display / Carlito / DejaVu Sans Mono on purpose: web fonts are blocked where the renderer runs, so the kit is designed for the installed faces. Do not add Google Fonts links to it.
- Extras: `- [ ]`/`- [x]` tick boxes, `@Name` owner, `^REF` reference, `> !warn:` callouts, `{good:Done}` status, `#Col` numeric columns, final `Total` row as foot, `::: two … :::`, `::: break :::`.
- Checklists follow the `checklist` skill. Add `signoff` whenever someone on site accepts the work. Send the PDF with SendUserFile and keep the `.md` so it can be regenerated.

## Composition rules (all kits)

1. One skeleton per view from the table above. No other top-level layout.
2. One gutter (`--s4`, 16px; 10pt on paper). Boxes never set their own margins.
3. Matching boxes: same radius, same padding, same header row. Tiles in a row are equal width and share a baseline. Tables inside cards are `flush`.
4. Summary before detail; the attention item sits in a fixed slot with a stripe, not a modal.
5. Never a lone box in a row and never a filler box to avoid one: the single item spans, or the row goes.
6. Phone: one column at 900px; tables scroll inside their frame; the page never scrolls sideways.
7. State is text + color, never color alone. Numbers are tabular and right-aligned.
8. Copy is terse and imperative; empty states say what to do next. No emoji, no exclamation marks, no kicker labels above headings.

## Before publishing

- `node --check` on every script; one Playwright render at 1280 and 400 wide, light and dark; fix overflow and errors once.
- Both themes: all tokens on bare `:root`, dark redefined in both dark blocks with `color-scheme:dark`.
- Warning signs to act on immediately: two apps for different ventures shipping the same preset; a kit fix made in an app's copy; a session that cannot find a kit by URL.