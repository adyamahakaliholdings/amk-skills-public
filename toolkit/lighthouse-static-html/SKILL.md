---
name: "lighthouse-static-html"
description: "Lighthouse/Core Web Vitals optimization for static HTML/CSS/JS sites: deterministic fixes for LCP, CLS, script execution, render-blocking resources, fonts, caching, with SEO and accessibility safeguards."
---

# Lighthouse Static HTML Skill

(From LEO0331/lighthouse-skill-pack, MIT. Merged with the pack's `lighthouse-core` so one skill covers the whole pass.)

## When to use
Static or mostly static sites where pages are delivered as HTML with optional vanilla JS and no framework hydration pipeline. If `package.json` shows React/Next/Vue/Svelte, stop and say a framework-specific pass is needed.

## Inputs
- Lighthouse report JSON, PageSpeed Insights output, or run Lighthouse yourself via Playwright/Chromium in the workspace.
- Target URL or local files.

## Guardrails
- Do not break semantic elements (`header`, `main`, `nav`, `article`, `footer`).
- Do not remove analytics, security, consent, or compliance scripts automatically.
- Do not introduce build tooling unless requested.
- Keep edits minimal and high-impact; prefer changes that move several metrics.

## Deterministic optimization sequence

### 1. LCP
- Identify the hero/LCP element on top landing pages.
- Image LCP: compress and right-size; `<link rel="preload" as="image" href="..." fetchpriority="high">`; never lazy-load it; WebP/AVIF with fallback.
- Text/block LCP: cut CSS/JS required before first paint; remove late font swaps on headings.
- Re-run and record the LCP delta.

### 2. CLS
- Explicit `width`/`height` on all content images, icons, logos, thumbnails.
- `aspect-ratio` on responsive image containers.
- Reserve fixed/min height for async UI (announcement bars, consent bars).
- Avoid shifts from late font changes.

### 3. JS execution / TBT / INP
- `defer` non-critical scripts in `<head>`; move optional scripts to end of body.
- Remove unused scripts and dead polyfills; delay third-party scripts until idle/interaction.
- Split or remove legacy utility scripts not needed on first load.

### 4. Render-blocking resources
- Inline ≤10 KB truly critical above-the-fold CSS.
- Defer non-critical stylesheets (`media` trick or late append).
- Remove duplicate CSS/JS includes. Preload only proven-critical assets.

### 5. Fonts
- Self-host `woff2`; preload at most one text font and one heading font.
- `font-display: swap` unless visual stability needs stricter.
- Remove unused weights/styles. (Note: Google Fonts links don't load in the build environment — design around local fallbacks for server-rendered output.)

### 6. Caching / delivery
- Long cache headers for versioned static files; fingerprint (`app.<hash>.css`) where the host supports it.
- Enable Brotli/Gzip and CDN on the host.

### 7. SEO / accessibility follow-up
- Verify title/meta/canonical per page.
- Confirm heading structure and landmarks intact; images keep meaningful `alt`.
- Confirm lazy-loading/deferral didn't hide content from assistive tech or break keyboard nav.

## Anti-patterns
- Eager-loading every image. Inlining full CSS bundles. AVIF with no fallback. Deferring scripts required before DOM-ready interactions. Preload spam. Deleting tracking/consent without approval.

## Expected output format

```md
## Static HTML Lighthouse Pass

### Baseline
- URL: <target>
- Scores: Performance <x>, Accessibility <x>, Best Practices <x>, SEO <x>
- Core metrics: LCP <x>, CLS <x>, TBT <x>, INP <x>

### Applied Fixes (Ordered)
1. LCP: ...
2. CLS: ...
3. JS/TBT/INP: ...
4. Render-blocking: ...
5. Fonts: ...
6. Caching/Delivery: ...
7. SEO/Accessibility: ...

### Results
- New scores: ...
- Metric deltas: LCP ..., CLS ..., TBT ..., INP ...

### Risk Check
- Semantics preserved: yes/no
- Analytics/security/consent scripts preserved: yes/no
- Dependencies added: none/list

### Next 3 Improvements
1. ...
2. ...
3. ...
```