---
name: "artifact-brand-kit"
description: "Use before designing any new Artifact, logo or sign for the user, to reuse an existing visual family on purpose or pick a clearly distinct look, and to register it."
---

# Artifact Brand Kit

The user has many artifacts with similar names (for example, a dashboard, a planner, an operations app, and a logo). Each needs a deliberate identity: either an intentional member of an existing family (same business, same audience) or a clearly different look. This skill holds the registry and the rules.

## 1. Decide: reuse or distinct

Reuse a family when the new artifact is part of the same product or business surface (a second page of Trade Dashboard, an Example Construction Business sign that must match the Example Construction Business logo, an Example Business client doc). Copy that family's token block and fonts exactly; vary layout only.

Pick a distinct look when it is a separate app or venture, even if the name overlaps. A distinct look must differ on at least three of these five axes from every registry entry:

1. Ground hue family (warm paper, cool grey, white, dark-first, tinted)
2. Accent hue (more than ~40 degrees apart on the hue wheel)
3. Display typeface category (serif, condensed sans, geometric, slab, mono, script)
4. Shape language (corner radius range, borders vs fills, shadows vs flat)
5. Signature device (the one memorable detail)

Write the comparison into design.md as one sentence: "Differs from X by ground, accent, type and corners."

Never use the AI-default looks unless the user asks: cream + serif + terracotta, near-black + acid green or vermilion pop, broadsheet hairline columns, purple-to-blue gradient, Inter/Space Grotesk as the face, emoji section markers, rounded-lg plus accent rail on every card.

## 2. Registry

Keep entries short. Add one after every publish. Mark unknown fields `TBD` and fill them the next time the artifact is read.

### Trade Dashboard (trade-briefing hub)
- Use: Example Business trade desk; tariff/trade briefings and notes. Tabs: Today, Briefings, Notes. (Learning was removed Oct 2026; the import course will be its own separate artifact with a new look.)
- Direction: warm paper ledger with a navy masthead and brass accent; serif headlines.
- Fonts: Fraunces 500/600 (display), IBM Plex Sans 400-600 (body), IBM Plex Mono 400/500 (data).
- Light: paper `#F5F4EF`, surface `#FFFFFF`, sunk `#EDEBE4`, ink `#16202B`, ink-2 `#4B5663`, ink-3 `#77818C`, line `#DCD8CD`, brass `#9C7C3E`, brass-ink `#7A5E28`, brass-soft `#F1E8D6`, head (masthead) `#16202B` / head-ink `#F5F1E8`.
- Dark: paper `#0F151C`, surface `#161F29`, ink `#ECE7DC`, line `#2A3541`, brass `#C9A35E`, brass-ink `#D9B774`, head `#0A0F14`.
- Semantic: good `#2E7A4C`, warn `#A65E17`, bad `#A83838` (dark: `#6CC08E`, `#E0A060`, `#E07B7B`).
- Shape: soft radius cards (~10-12px), 1px lines, square "A" monogram tile.
- Signature: brass "Next briefing" pill.
- Family members: any Example Business trade, sourcing or supplier-reporting page.

### Example Business (productivity command center) - "Flight Director's Console"
- Use: daily planning across all ventures; Big 3, tasks, ventures, weekly review, Ask Example Business.
- Direction: 1960s mission control. Cool grey-green console panels, hard corners, condensed caps placards, mono readouts, one signal color: International Orange. No serif, nothing warm but orange.
- Fonts: Barlow Condensed 500-700 (placards, uppercase, tracking .06em), Public Sans 400-700 (body), JetBrains Mono 400-600 (times, counts).
- Light: bg `#E6EAE9`, surface `#FAFBFA`, sunk `#DADFDE`, ink-1 `#14191C`, ink-2 `#48525A`, ink-3 `#5E686F`, line `#C5CCCB`, line-strong `#9AA4A6`, accent `#C4410C`, accent-text `#B33A0A`, accent-soft `#FBE3D6`.
- Dark: bg `#0F1416`, surface `#171D20`, sunk `#0B0F11`, ink-1 `#E4E9E8`, line `#2A3236`, accent `#FF6A2B` with dark accent-ink `#1A0A02`.
- Area channels (light/dark): Example Business `#2A5DA8`/`#7FA8E6`, Example Flooring Business `#7A4FA6`/`#B596DB`, Example Construction Business `#8C6A12`/`#D4AE4E`, Import `#0F7C82`/`#4FC1C4`, Vending `#C0336B`/`#EE7FA6`, Scrap `#5F7A1E`/`#A4C060`, Personal `#66727F`/`#A3AEBA`. Tints via `color-mix(in oklab, var(--area-x) 14%, var(--surface))`.
- Shape: radius 0-4px (8px max on panels), hairlines and inset bezels, no soft shadows; chips are squared, not pills.
- Signature: T-minus readout to the next event (`T-00:42:15 · Marriott bid call`), Today view only.
- Source: Project doc `claude/brand-guide.md`.

### Operations app
- Use: Example Business operations app (projects, POs, products, permissions), hosted on its own VPS; changes go through the `operations-app-update` skill, not this workflow.
- Status: TBD. Record its ground, accent, fonts, shape and signature; any Artifact companion (report, dashboard) for the operations app should reuse that family.

### Genesis (game)
- Status: TBD. Games may be single-theme by choice; record that explicitly.

### Example Construction Business Monogram Logo
- Status: TBD. Record mark colors and letterform. Any Example Construction Business sign, site or doc reuses this family.

### Open slots (no identity yet)
Example Flooring Business, Import resale, ID-verified vending, Scrap trade, and the future import/trade course. When the first artifact for one ships, its look becomes that family. Ideas grounded in each subject:
- Example Flooring Business: cured-resin gloss, flake/chip texture, safety-yellow on concrete grey.
- Import: container stencils, HS-code tables, customs-form grids.
- Vending: backlit selection panel, keypad digits, ID-check green/red.
- Scrap: bale tags, assay sheets, metal-grade swatches (copper, brass, aluminum).
- Course: must not reuse Trade Dashboard's navy/brass ledger look.

## 3. Token block template

Copy, rename, fill every value. Every token defined on bare `:root` first.

```css
/* Layout concept: [one line] */
:root{
  --font-display:"[Display]",[fallbacks],serif|sans-serif;
  --font-body:"[Body]",system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;
  --font-mono:"[Mono]",ui-monospace,Menlo,Consolas,monospace;
  --s1:4px;--s2:8px;--s3:12px;--s4:16px;--s5:24px;--s6:32px;--s7:48px;
  --r-1:[]px;--r-2:[]px;--r-3:[]px;
  --bg:#;--surface:#;--sunk:#;
  --ink-1:#;--ink-2:#;--ink-3:#;
  --line:#;--line-strong:#;
  --accent:#;--accent-ink:#;--accent-text:#;--accent-soft:#;
  --good:#;--good-soft:#;--warn:#;--warn-soft:#;--bad:#;--bad-soft:#;
  --focus:var(--accent-text);
  color-scheme:light;
}
@media (prefers-color-scheme: dark){
  :root:not([data-theme="light"]){
    --bg:#;--surface:#;--sunk:#;--ink-1:#;--ink-2:#;--ink-3:#;--line:#;--line-strong:#;
    --accent:#;--accent-ink:#;--accent-text:#;--accent-soft:#;
    --good:#;--good-soft:#;--warn:#;--warn-soft:#;--bad:#;--bad-soft:#;
    color-scheme:dark;
  }
}
:root[data-theme="dark"]{ /* identical to the block above */ color-scheme:dark; }
body{background:var(--bg);color:var(--ink-1);font:400 15px/1.5 var(--font-body);}
:focus-visible{outline:2px solid var(--focus);outline-offset:2px}
@media (prefers-reduced-motion: reduce){*{transition-duration:0ms!important;animation-duration:0ms!important}}
```

Dark-first design: mirror the shape (dark on bare `:root` with `color-scheme:dark`; light under `@media (prefers-color-scheme: light){:root:not([data-theme="dark"])}` and `:root[data-theme="light"]`).

Fonts: one Google Fonts css2 URL with only the weights used, `&display=swap`.

## 4. Both-theme checklist

- [ ] Every token defined on bare `:root`; dark blocks only redefine.
- [ ] Both dark blocks present and identical; both set `color-scheme:dark`.
- [ ] `body` background and color from tokens.
- [ ] No literal colors in component rules (SVG fills use `currentColor` or `var(--x)`).
- [ ] ink-1 >= 7:1, ink-2 >= 4.5:1, ink-3 >= 4.5:1 if used for small text, on bg and surface, both themes.
- [ ] Accent works as text (`--accent-text`) and as fill with `--accent-ink` >= 4.5:1, both themes.
- [ ] Dark is designed, not inverted: never pure `#000` ground; accent lightened, soft fills darkened.
- [ ] Neutrals carry a slight hue bias toward the accent or ground; no pure mid-grey.
- [ ] Semantic colors separate from accent; state never shown by color alone (text, icon or code too).
- [ ] Focus ring visible on every surface, including tinted ones.
- [ ] Logos and signs: mark readable on both light and dark grounds, or deliberately single-theme with explicit background.

Quick contrast check (node, no deps):

```js
const L=h=>{const c=h.match(/\w\w/g).map(x=>parseInt(x,16)/255).map(v=>v<=.03928?v/12.92:((v+.055)/1.055)**2.4);return .2126*c[0]+.7152*c[1]+.0722*c[2]};
const cr=(a,b)=>{const[x,y]=[L(a),L(b)].sort((p,q)=>q-p);return((x+.05)/(y+.05)).toFixed(2)};
console.log(cr("16202B","F5F4EF"));
```

## 5. Logos and signs

- Build marks as inline SVG with `fill="currentColor"` or token vars; no hand-written long path data for decorative texture (use canvas).
- Show the mark at 3 sizes (favicon 32px, header 64px, hero 240px) on light and dark grounds.
- Signs: state physical size and units (e.g. 24 x 36 in), viewing distance, and minimum letter height. Use real business contact details only when asked.
- Offer export through the `downloads` capability (svg/png), never `<a download>`.

## 6. Registering a new identity

After publish, append under Registry:

```
### [Artifact title]
- Use: [job, business area]
- Direction: [named concept, one line]
- Fonts: [display / body / mono with weights]
- Light: [bg, surface, ink-1, line, accent (+accent-text)]
- Dark: [bg, surface, ink-1, accent]
- Shape: [radius range, borders/shadows]
- Signature: [one detail]
- Family members: [what else should reuse it]
```