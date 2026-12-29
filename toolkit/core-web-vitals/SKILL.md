---
name: "core-web-vitals"
description: "Optimize Core Web Vitals (LCP, INP, CLS) using field and lab evidence: measurement workflow, diagnosis by metric, fixes, and verification. Use for improve Core Web Vitals, fix LCP, reduce CLS, optimize INP, layout shifts, page speed."
---

# Core Web Vitals optimization

(From addyosmani/web-quality-skills, MIT; LCP/INP/CLS/measurement/RUM references folded in. Framework-specific snippets trimmed to what applies to static HTML + vanilla JS.)

## Measure before optimizing

When a runnable URL is available:
1. Check page-level CrUX p75 (origin fallback clearly labeled).
2. Record a browser performance trace under stated conditions (Chrome DevTools MCP `performance_start_trace`, or Playwright/Chromium + Lighthouse CLI in the workspace).
3. Analyze only the insights tied to the failing metric, then inspect the implicated code/resources.
4. Re-run equivalent lab measurements after the fix. Never claim an immediate field improvement; CrUX/RUM need new visits.

If only source is available: identify likely causes, but don't claim a metric is failing without runtime evidence.

| Metric | Measures | Good | Needs work | Poor |
|---|---|---|---|---|
| LCP | Loading | ≤ 2.5s | 2.5–4s | > 4s |
| INP | Interactivity | ≤ 200ms | 200–500ms | > 500ms |
| CLS | Visual stability | ≤ 0.1 | 0.1–0.25 | > 0.25 |

Assessed at the **75th percentile**.

---

## LCP

LCP element is usually a hero image/video poster, large text block, background image, or `<svg>`. Timeline: TTFB → resource load → render.

**1. Slow TTFB (> 800ms):** CDN, caching (`Cache-Control: s-maxage=60, stale-while-revalidate=300`), fewer redirects, faster backend.

**2. Render-blocking resources:**
```html
<style>/* critical above-fold CSS, < 14KB */</style>
<link rel="preload" href="/styles.css" as="style" onload="this.onload=null;this.rel='stylesheet'">
<script defer src="/app.js"></script>   <!-- or type="module" -->
```

**3. Late-discovered or heavy LCP image:**
```html
<picture>
  <source srcset="/hero.avif" type="image/avif">
  <source srcset="/hero.webp" type="image/webp">
  <img src="/hero.jpg" width="1200" height="600" fetchpriority="high" alt="Hero">
</picture>
<!-- preload ONLY when the trace shows late discovery (e.g. CSS background image) -->
<link rel="preload" as="image" href="/hero.webp" imagesrcset="/hero-400.webp 400w, /hero-800.webp 800w" imagesizes="100vw" fetchpriority="high">
```
Prefer a discoverable `<img>` with `fetchpriority="high"`; never lazy-load it. Speculative/duplicate preloads compete for bandwidth.

**4. Web fonts blocking text:** `@font-face { ... font-display: swap; }`, self-hosted woff2.

**5. Client-rendered LCP:** content absent from initial HTML → render it server-side/statically.

**6. Speculation Rules (Chromium-only progressive enhancement)** for predictable same-origin next pages:
```html
<script type="speculationrules">{"prerender":[{"where":{"href_matches":"/*"},"eagerness":"moderate"}]}</script>
```
`conservative` = pointer down; `moderate` = 200ms hover; `eager`/`immediate` = aggressive. Each prerender ≈ a full page load; exclude logout/checkout; gate analytics on `document.prerendering` / `prerenderingchange`. Start conservative and measure.

**LCP checklist:** TTFB < 800ms · LCP resource in initial HTML and prioritized · image WebP/AVIF and right-sized · critical CSS inlined < 14KB · no render-blocking JS in `<head>` · `font-display: swap` · LCP element not JS-rendered.

**Diagnose in one session (not field data):**
```javascript
new PerformanceObserver((l) => { const e = l.getEntries().at(-1); console.log('LCP', {element: e.element, time: e.startTime, size: e.size, url: e.url, renderTime: e.renderTime, loadTime: e.loadTime}); }).observe({type: 'largest-contentful-paint', buffered: true});
```

| Issue | Evidence | Fix |
|---|---|---|
| Resource discovered late | large load delay in `LCPBreakdown`/`LCPDiscovery` | put in initial HTML, add priority, preload only if still needed |
| Large image transfer | load duration/bytes dominate | resize/compress, modern format |
| Render-blocking CSS | `RenderBlocking` insight, long render delay | remove unused, split non-critical, inline only proven critical |
| Slow TTFB | `DocumentLatency` or TTFB subpart dominates | cache, cut redirects, optimize server |
| Client-rendered LCP | element absent from initial HTML | SSR/static |

Don't attach generic millisecond savings; measure the subpart before and after.

---

## INP

Three phases — diagnose which dominates before touching the handler:

| Phase | Evidence | Fixes |
|---|---|---|
| Input delay | long tasks already on the main thread before the callback | reduce startup work, split long tasks, delay third parties |
| Processing | event callbacks and sync work | remove work, simplify handlers, Web Worker for CPU-heavy |
| Presentation delay | style/layout/paint before next frame | reduce DOM scope, rendering cost, layout invalidation |

**Yield long work:**
```javascript
async function processLargeArray(items) {
  const chunk = 100;
  for (let i = 0; i < items.length; i += chunk) {
    items.slice(i, i + chunk).forEach(expensiveOperation);
    if ('scheduler' in window && 'yield' in scheduler) await scheduler.yield();
    else await new Promise(r => setTimeout(r, 0));
  }
}
```
Pick chunk boundaries from trace evidence.

**Paint feedback first:**
```javascript
button.addEventListener('click', async () => {
  button.classList.add('loading');
  if ('scheduler' in window && 'yield' in scheduler) await scheduler.yield();
  const result = calculateComplexThing(); updateUI(result);
  ('requestIdleCallback' in window ? requestIdleCallback : (f) => setTimeout(f, 0))(() => trackEvent('click'));
});
```

Common causes: third-party scripts (attribute long tasks to script URLs; delay nonessential widgets), framework re-renders (profile first; memoize only measured repeated work), large DOM updates (avoid forced synchronous layout from interleaved reads/writes), CPU-heavy work (worker, measure serialization).

**Single-session observer:**
```javascript
new PerformanceObserver((l) => { for (const e of l.getEntries()) if (e.duration > 200) console.warn('Slow interaction', {type: e.name, duration: e.duration, processingStart: e.processingStart, processingEnd: e.processingEnd, target: e.target}); }).observe({type: 'event', buffered: true, durationThreshold: 40});
```
Production attribution: `web-vitals/attribution` `onINP()`.

Verify: reproduce on a representative device/CPU profile · identify dominant phase · confirm which task owns the delay · visible feedback before deferred work · re-run same interaction · wait for new field visits before claiming improvement.

---

## CLS

Score = impact fraction × distance fraction, summed over shift clusters. The element that moved may be the victim of content inserted above it — use shifted-node + initiator evidence.

**Reserve media space:**
```html
<img src="photo.jpg" alt="Photo" width="800" height="600">
<div class="video-frame"><iframe src="..." title="Demo"></iframe></div>
```
```css
.video-frame { aspect-ratio: 16 / 9; } .video-frame iframe { width: 100%; height: 100%; }
```
Reserve a realistic minimum for ads/embeds; a placeholder that later collapses also shifts.

**Dynamic content:** never `main.prepend(notification)` above visible content. Use an overlay, insert outside the active viewport, or a pre-sized slot: `slot.replaceChildren(notification)`.

**Fonts:** when the trace attributes shifts to font swap, tune a metric-matched fallback:
```css
@font-face { font-family: "Brand Fallback"; src: local("Arial"); size-adjust: 102%; ascent-override: 92%; descent-override: 24%; line-gap-override: 0%; }
```
Derive values from the real font metrics; don't copy these.

**Animate without layout:** `transform`/`opacity`, e.g. toast `transform: translateY(-150%)` → `translateY(0)` with `position: fixed`.

**Single-session observer:**
```javascript
new PerformanceObserver((l) => { for (const e of l.getEntries()) if (!e.hadRecentInput) { console.log('Layout shift', e.value); e.sources?.forEach(s => console.log(s.node, s.previousRect, s.currentRect)); } }).observe({type: 'layout-shift', buffered: true});
```

Verify: media reserves intrinsic space · ads/embeds/async components have stable containers · banners/validation don't displace content · font fallbacks measured · animations avoid layout · exercise the relevant page state and viewport, not only initial load.

---

## Measurement workflow

| Evidence | Represents | Use for |
|---|---|---|
| CrUX field data | real Chrome users, rolling 28 days | whether users have a problem |
| First-party RUM | the site's own sessions | segment/diagnose production |
| DevTools trace | one session under stated conditions | find causes |
| Lighthouse lab run | controlled synthetic navigation | reproduce, prevent regressions |
| Static inspection | inferred from source | hypotheses only |

A `PerformanceObserver` injected into one page is a single-session lab observation, not field data.

**Route:** navigate to the exact route/state → record a reload trace (mobile conditions by default; set viewport/network/CPU explicitly and record them) → analyze only relevant insights (`LCPBreakdown`, `LCPDiscovery`, `DocumentLatency`, `RenderBlocking`, `ThirdParties`) → re-run the same lab measurement after the fix. Don't run a navigation audit on an unsaved form or destructive flow. Start with one trace, not broad DOM/network/console dumps; save big reports to files and summarize only actionable failures.

**Fallbacks:** Lighthouse CLI (keep JSON) → PageSpeed Insights UI for public URLs → CrUX Vis for history → CrUX API (needs a GCP key; never a prerequisite) → static inspection with every finding labeled a hypothesis plus the measurement that would verify it.

**Reading CrUX:** prefer page-level; label origin scope as context. Compare p75 with thresholds; keep phone and desktop separate; missing CrUX = unavailable, never passing (localhost, staging, new, low-traffic pages have none); CrUX is delayed — don't use it to verify a deploy from minutes ago.

**Repeatable lab runs:** record final URL/state, tool versions, form factor, CPU/network throttling, cache state, auth/consent/experiment state. For a headline decision run ≥ 3 equivalent navigations and report median + range. Metric values are the evidence; a Lighthouse score is a changing summary.

| Field | Lab | Read as |
|---|---|---|
| Poor | Poor | reproducible; trace and fix the dominant bottleneck |
| Poor | Good | local run missed real conditions; segment RUM, test representative devices/routes/cache/interactions |
| Good | Poor | synthetic cold/throttled case is fragile; don't claim users are failing |
| Unavailable | any | diagnose with lab; recommend RUM if production impact matters |

**Report format:** evidence table (Signal · scope & conditions · baseline · after · source), then: measured failures → trace-backed causes → source hypotheses → fixes made/recommended → verification status and remaining uncertainty.

---

## First-party RUM (only when asked to add/review production telemetry)

Telemetry changes affect production and privacy: reuse the existing pipeline; propose before adding a new endpoint, vendor, cookie, or consent behavior. Prefer the `web-vitals` library over hand-rolled observers.

```javascript
import {onCLS, onINP, onLCP} from 'web-vitals';
function sendToRum({name, value, rating, id, navigationType}) {
  const body = JSON.stringify({name, value, rating, id, navigationType, path: location.pathname, release: window.APP_RELEASE});
  if (!navigator.sendBeacon?.('/rum', body)) fetch('/rum', {method: 'POST', body, keepalive: true});
}
onCLS(sendToRum); onINP(sendToRum); onLCP(sendToRum);
```
No query strings, user text, DOM fragments, or personal data. Record a release/experiment id; group by route template; keep form factor, navigation type, coarse connection; sample deliberately and record the rate; avoid `reportAllChanges` in production. Report p75 per metric, bucket percentages, sample count and window, key segments. Never use an average as pass/fail; all three p75s must be good.

Sources: web.dev LCP/INP/CLS, Optimize INP, Optimize CLS, `scheduler.yield()`, Chrome UX Report API, PageSpeed Insights API, web-vitals library.