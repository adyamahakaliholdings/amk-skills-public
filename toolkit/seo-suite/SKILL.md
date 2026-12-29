---
name: "seo-suite"
description: "Full SEO toolkit (AgriciDaniel/claude-seo): site audit, single-page, technical, schema, sitemap, local SEO / map pack, content E-E-A-T, images, GEO for AI Overviews. Use for /seo COMMAND URL or any deep SEO audit beyond static-seo. Clones the repo on first use."
---

# seo-suite (bootstrapped from GitHub)

Upstream: https://github.com/AgriciDaniel/claude-seo (MIT) — a plugin of 26 `seo-*` sub-skills plus shared Python scripts. The sub-skills reference `${CLAUDE_PLUGIN_ROOT}/scripts/claude-seo`; here that root is the clone directory.

For a quick meta/schema/sitemap fix on one of the user's static sites, `static-seo` is lighter. Use this for full audits, local/map-pack work, content quality, or anything needing the scripts.

## Step 1 — Fetch and set the root
```bash
D="$SCRATCHPAD/claude-seo"; [ -d "$D/.git" ] || git clone -q --depth 1 https://github.com/AgriciDaniel/claude-seo.git "$D"
export CLAUDE_PLUGIN_ROOT="$D"
pip install --break-system-packages -q -r "$D/requirements.txt" 2>/dev/null || true
```
Run bundled scripts only via `"$CLAUDE_PLUGIN_ROOT/scripts/claude-seo" run <script>.py ...`, never by direct interpreter path. Use absolute paths; write output to the working directory.

## Step 2 — Route the command
Read `$D/skills/seo/SKILL.md` (the hub) and then the matching sub-skill `$D/skills/seo-<name>/SKILL.md`, following it exactly. Command map:

| Command | Sub-skill |
|---|---|
| `audit <url>` | seo-audit (full site; runs technical/content/schema/sitemap/performance/visual/geo inline if no subagents) |
| `page <url>` | seo-page |
| `technical <url>` | seo-technical (crawlability, indexability, security, URLs, mobile, CWV, rendering, structured data, IndexNow) |
| `schema <url>` | seo-schema |
| `sitemap <url or generate>` | seo-sitemap |
| `local <url>` | seo-local (GBP, NAP, citations, reviews, local schema, location pages) |
| `maps ...` | seo-maps |
| `content <url>` / `content-brief <topic>` | seo-content / seo-content-brief |
| `images <url or optimize>` | seo-images |
| `geo <url>` | seo-geo (AI Overviews / ChatGPT / Perplexity readiness) |
| `plan`, `cluster`, `sxo`, `drift`, `competitor-pages`, `programmatic`, `hreflang`, `backlinks`, `ecommerce` | same-named sub-skill |

Extensions under `$D/extensions/` (Ahrefs, DataForSEO, SE Ranking, Firecrawl, Matomo, Bing, Unlighthouse, image-gen) need API keys — skip unless the user supplies one.

## Step 3 — the user's context
- Sites: identify the site type and audience. For example, a national shop needs broad search visibility, while a local service site depends most on local search. Exclude private apps.
- Fixes go into the source files via the `site-edit` skill, then re-run the same check. Report: scored findings first, then what was fixed, then what needs his action (GSC access, GBP login, DNS at IONOS).