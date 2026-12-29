---
name: "front-a11y"
description: "Audit or fix accessibility issues (WCAG 2.1 AA) in an HTML file: images, links/buttons, forms, ARIA, keyboard, semantics, color. Usage: /front-a11y [fix]"
---

(From Effeilo/claude-code-frontend-skills, MIT. Bundled: shared rules + HTML notes. JSX/Vue/Svelte/Astro variants omitted — for those, say the variant isn't bundled.)

Audit or fix accessibility issues in the file that is currently open or explicitly mentioned by the user.

- Default (no arguments): **Audit mode** — analyse the file and produce a structured report of all accessibility issues found.
- If `$ARGUMENTS` contains `fix`: **Fix mode** — apply all automatically-fixable issues directly to the file, then report what was fixed and what requires manual attention.

Read the target file entirely before reporting, collect all issues first, then output the report. Apply the shared rules below using the HTML syntax notes at the end.

## Output rules

### Audit mode
Do **not** modify the file. Output:

```
## Accessibility Audit : filename.ext

### 🔴 Critical
**[line N] Short issue title**
Element: `<img src="hero.jpg">`
Problem: The `alt` attribute is missing.
Fix: Add `alt="[description]"` for meaningful images, or `alt=""` for decorative ones.

---
### 🟠 Major
...
### 🟡 Minor
...
---
### Summary
| Severity | Count |
|---|---|
| 🔴 Critical | N |
| 🟠 Major | N |
| 🟡 Minor | N |
| **Total** | **N** |
```
Group by severity Critical → Major → Minor; omit empty sections.

### Fix mode
Apply all auto-fixable issues directly. Output the **complete corrected file** (never truncate), preserve formatting, then:

```
## Fix Report : filename.ext
### ✅ Fixed
- [line N] Short description of applied fix
### ⚠️ Requires manual attention
- [line N] Short description + suggested action
```

---

# Shared accessibility rules

## Category 1: Images

**IMG-1: Missing `alt` (🔴 Critical).** Every `<img>` must have `alt`. Detect: `<img>` with no `alt`. Fix: clearly decorative (inside a button/link that already has a text label, or filename contains `icon`, `deco`, `divider`, `separator`, `bg`, `background`) → add `alt=""` (auto). Otherwise flag for manual: a meaningful description is required.

**IMG-2: Decorative icon image missing `alt=""` (🟡 Minor).** Detect: `<img>` without `alt=""` inside a `<button>`/link that already contains visible text. Fix: add `alt=""` (auto).

## Category 2: Links & Buttons

**LNK-1: Link with no accessible name (🔴).** Detect: link whose text is empty/whitespace, no `aria-label`/`aria-labelledby`, only children are `alt=""` images or `aria-hidden` SVGs. Fix: manual, add descriptive `aria-label`.

**LNK-2: Generic link text (🟡).** Detect: trimmed lowercased text is one of `click here`, `here`, `read more`, `more`, `learn more`, `link`, `download`, `this`. Fix: manual, rewrite text or add `aria-label`.

**LNK-3: New-tab link without warning (🟡).** Detect: `target="_blank"` with no `aria-label` containing "new tab"/"new window" and no visually hidden notice. Fix: manual, add "(opens in a new tab)".

**BTN-1: Button with no accessible name (🔴).** Detect: `<button>` with no text, no `aria-label`/`aria-labelledby`, only `aria-hidden` SVGs or `alt=""` images. Fix: manual, add `aria-label`.

## Category 3: Forms

**FORM-1: Input without label (🔴).** Every `<input>` (except hidden/submit/reset/button), `<textarea>`, `<select>` needs `<label for>`, wrapping `<label>`, `aria-label`, or `aria-labelledby`. Fix: manual, add `<label>` + matching `id`.

**FORM-2: `<label for>` points to nothing (🟠 Major).** Detect: `for="X"` with no `id="X"` in the file. Fix: manual.

**FORM-3: Missing `autocomplete` on personal-data fields (🟡).** Detect: `<input type="text|email|tel|url|password">` without `autocomplete`. Fix: manual, suggest `email`, `tel`, `name`, `current-password`, `new-password`, `username`, etc.

## Category 4: ARIA & Roles

**ARIA-1: Invalid ARIA role (🟠).** Detect: static `role` not in the valid list: alert, alertdialog, application, article, banner, button, cell, checkbox, columnheader, combobox, complementary, contentinfo, definition, dialog, document, feed, figure, form, grid, gridcell, group, heading, img, link, list, listbox, listitem, log, main, marquee, math, menu, menubar, menuitem, menuitemcheckbox, menuitemradio, navigation, none, note, option, presentation, progressbar, radio, radiogroup, region, row, rowgroup, rowheader, scrollbar, search, searchbox, separator, slider, spinbutton, status, switch, tab, table, tablist, tabpanel, term, textbox, timer, toolbar, tooltip, tree, treegrid, treeitem. Fix: manual, suggest correct role (e.g. `modal` → `dialog`).

**ARIA-2: Focusable element with `aria-hidden="true"` (🔴).** Detect: `<a>`, `<button>`, `<input>`, `<textarea>`, `<select>` with `aria-hidden="true"`. Fix: remove it (auto).

**ARIA-3: Decorative SVG not hidden (🟠).** Detect: `<svg>` with no `aria-label`/`aria-labelledby`/first-child `<title>`, and no `aria-hidden="true"` or `role="img"`. Fix: clearly decorative (inside labelled button/link) → `aria-hidden="true"` (auto); otherwise manual, add `role="img"` + `aria-label`.

## Category 5: Keyboard & Focus

**KEY-1: Positive `tabindex` (🟠).** Fix: replace with `tabindex="0"` (auto); note tab order should be reviewed.

**KEY-2: Click-only `<div>`/`<span>` (🟠).** Detect: `onclick` with no `role`, `tabindex`, `onkeydown`/`onkeyup`. Fix: add `role="button"` + `tabindex="0"` (auto); flag manual for Enter/Space handler.

## Category 6: Semantic HTML

**SEM-1: Missing `lang` on `<html>` (🔴).** Fix: add `lang="en"` (auto); note to verify.

**SEM-2: Heading hierarchy skipped (🟠).** Detect: `<hN>` following `<hM>` where N > M+1. Fix: manual.

**SEM-3: Missing `<main>` (🟠).** Detect: full-page file (`<html>`/`<body>`) with no `<main>`. Fix: manual.

**SEM-4: `<iframe>` without `title` (🟠).** Fix: manual, title must describe the embed.

**SEM-5: Layout `<table>` without `role="presentation"` (🟡).** Detect: `<table>` with no `<th>` and no `role`. Fix: add `role="presentation"` (auto).

## Category 7: Color & Contrast

**COL-1: Color as sole indicator (🟡).** Detect (best effort): control/status whose `class` contains `error`, `invalid`, `danger`, `warning` with no sibling icon/text. Fix: manual, add icon/symbol/text.

**COL-2: Inline color styles (🟡).** Detect: `style` containing `color:` or `background-color:`. Fix: manual, verify 4.5:1 (normal) / 3:1 (large text, UI).

## Auto-fixable summary
| Rule | Auto-fix |
|---|---|
| IMG-1 | `alt=""` on clearly decorative images |
| IMG-2 | `alt=""` on decorative icons in labelled buttons/links |
| ARIA-2 | Remove `aria-hidden="true"` from focusable elements |
| ARIA-3 | Add `aria-hidden="true"` to clearly decorative SVGs |
| KEY-1 | Positive `tabindex` → `0` |
| KEY-2 | Add `role="button"` + `tabindex="0"` |
| SEM-1 | Add `lang="en"` |
| SEM-5 | Add `role="presentation"` to layout tables |
Everything else goes in ⚠️ Requires manual attention.

---

# HTML syntax notes

All attributes are static strings. Links are `<a href>`; click handler `onclick`; keyboard handlers `onkeydown`/`onkeyup`.

- IMG-1: flag `<img>` with no `alt` at all.
- LNK-1/BTN-1: check full nested text content — `<button><span>Label</span></button>` is fine.
- KEY-2: detect `<div onclick>`/`<span onclick>` without `role`, `tabindex`, `onkeydown`, `onkeyup`.
- SEM-1: `<html>` is normally present in `.html` files; always check `lang`.

```html
<!-- IMG-1 --> ❌ <img src="hero.jpg">   ✅ <img src="hero.jpg" alt="A developer at a standing desk">   ✅ <img src="divider.svg" alt="">
<!-- BTN-1 --> ❌ <button onclick="close()"><svg aria-hidden="true"></svg></button>   ✅ <button onclick="close()" aria-label="Close modal"><svg aria-hidden="true"></svg></button>
<!-- KEY-2 --> ❌ <div onclick="submit()">Send</div>   ✅ partial <div onclick="submit()" role="button" tabindex="0">Send</div>
<!-- FORM-1 --> ❌ <input type="email" id="email" placeholder="Email">   ✅ <label for="email">Email</label><input type="email" id="email">
```