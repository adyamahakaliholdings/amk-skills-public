---
name: "scroll-craft"
description: "Build premium scroll-driven landing pages: layered/cinematic heroes, scrollytelling, Apple-style product pages, 3D scroll worlds. Use for scrollcraft, premium hero, scroll animation site, scrollytelling. Clones nateherkai/scroll-craft on first use."
---

# scroll-craft (bootstrapped from GitHub)

Upstream: https://github.com/nateherkai/scroll-craft (MIT). The real skill lives in that repo — a 25 KB SKILL.md, a JS/CSS engine (`scrollcraft.js` / `scrollcraft.css`), references (worlds, feel, hero-depth, taste, uniqueness, verify, assets, devices), and scripts (doctor, serve, shoot, workspace, worldflight-assert, kie asset generation). Nothing here replaces it; this card fetches it.

## Step 1 — Fetch (every session, it's cheap)
```bash
D="$SCRATCHPAD/scroll-craft"; [ -d "$D/.git" ] || git clone -q --depth 1 https://github.com/nateherkai/scroll-craft.git "$D"
S="$D/plugins/nateherk-design/skills/scroll-craft"
```
Use the session scratchpad directory (never the project folder). If GitHub is unreachable, say so and stop — do not improvise a scroll engine.

## Step 2 — Read and follow the upstream skill
Read `$S/SKILL.md` in full and follow it exactly: the visitor-journey interview, page grammar, feeling curve with one engineered peak, signature move, dimensional hero with independent planes, separate mobile composition, reduced-motion states, and the verification pass (`scripts/shoot.mjs` screenshots at desktop/mobile/reduced-motion). Load the references it names from `$S/references/` as it directs.

Key upstream rules to keep in mind:
- Copy `engine/scrollcraft.js` and `engine/scrollcraft.css` into the build folder; **never edit the engine per project** — theme with tokens and `data-sc-*` attributes.
- Run `node $S/scripts/doctor.mjs` when the environment is unclear.
- Beats are the spine; a section that serves no beat is cut.
- Use supplied photos/footage; kie.ai generation only if the user has a key and asks.

## Step 3 — the user's constraints
- Deliver as a self-contained site folder (index.html + engine files + assets), then publish as an artifact if they want to view it, or hand back the folder for their own hosting.
- Example Business/Example Flooring Business/Example Construction Business pages use their existing design tokens (see the `site-edit` and `design-kits` skills) rather than a new palette.
- QA with Playwright at 1280 and 400 px, light/dark, check `scrollWidth` overflow and console errors, before delivering.