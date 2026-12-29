---
name: "frontend-slides"
description: "Create animation-rich single-file HTML presentations from scratch or by converting a .pptx, with style presets and PDF export. Use when a web-native deck is wanted instead of Claude Slides. Clones LydiaDSP/frontend-slides on first use."
---

# frontend-slides (bootstrapped from GitHub)

Upstream: https://github.com/LydiaDSP/frontend-slides (MIT): SKILL.md, `STYLE_PRESETS.md`, `viewport-base.css` (mandatory responsive base), `html-template.md`, `animation-patterns.md`, `scripts/extract-pptx.py`, `scripts/export-pdf.sh`, `scripts/deploy.sh`.

Default for "make me a deck" is still the Slides artifact type. Use this when the user asks for an HTML/web presentation, wants it in a site's design language (for example, ink, brass, and paper colors), or wants a deck that embeds in a page.

## Step 1 — Fetch
```bash
D="$SCRATCHPAD/frontend-slides"; [ -d "$D/.git" ] || git clone -q --depth 1 https://github.com/LydiaDSP/frontend-slides.git "$D"
```

## Step 2 — Read and follow `$D/SKILL.md`
Phases: (1) gather content or extract from .pptx with `python3 -I $D/scripts/extract-pptx.py <file>`; (2) pick a style via `STYLE_PRESETS.md` — show 2–3 visual options rather than asking abstract questions; (3) generate using `html-template.md` + `viewport-base.css` (always include it) + `animation-patterns.md`. Zero dependencies: one HTML file, inline CSS/JS, keyboard and touch navigation, works offline.

Export: `bash $D/scripts/export-pdf.sh deck.html out.pdf` (uses the pre-installed Playwright/Chromium — do not run `playwright install`).

## Step 3 — Deliver
QA with Playwright at 1920×1080 and 390×844, check every slide renders and no horizontal overflow. Publish as an artifact so he can present from a link; attach the PDF if he'll email it. Reuse the site's design tokens for matching decks; see `site-edit` and `design-kits`.