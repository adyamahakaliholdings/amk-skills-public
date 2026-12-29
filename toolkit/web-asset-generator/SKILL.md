---
name: "web-asset-generator"
description: "Generate favicons, PWA app icons, and Open Graph / social share images from a logo, text, or emoji, with the HTML meta tags to match. Use for favicon, app icon, og:image, social preview image. Clones alonw0/web-asset-generator on first use."
---

# web-asset-generator (bootstrapped from GitHub)

Upstream: https://github.com/alonw0/web-asset-generator (MIT). The skill is Python scripts + a 26 KB SKILL.md; this card fetches and runs them.

## Step 1 — Fetch
```bash
D="$SCRATCHPAD/web-asset-generator"; [ -d "$D/.git" ] || git clone -q --depth 1 https://github.com/alonw0/web-asset-generator.git "$D"
S="$D/skills/web-asset-generator"
python3 -I "$S/scripts/check_dependencies.py"   # installs/validates Pillow etc.; pip needs --break-system-packages here
```

## Step 2 — Read and follow `$S/SKILL.md`
It covers: favicon/app-icon sets (`scripts/generate_favicons.py <source> <out_dir> [all|favicon|pwa|apple]`, `--emoji "☕"`, `--suggest "coffee shop"`), OG/social images (`scripts/generate_og_images.py`, 1200×630 plus platform variants), validation, and the exact `<link>`/`<meta>` tags to paste into `<head>` (including `og:image:width/height`, `twitter:card`, and `manifest.json`). Run scripts with `python3 -I` and absolute paths; write output to the working directory, never into the clone.

## Step 3 — the user's defaults
- Source logos live in the site repo or Dropbox — search before asking. Use the site's existing design tokens or theme colors.
- Always produce the OG image, and replace any placeholder image.
- Deliver the asset folder zipped via SendUserFile plus the head snippet in the reply; if editing a site, drop the files in and update `<head>` directly (see `site-edit`).