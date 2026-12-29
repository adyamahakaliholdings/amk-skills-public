---
name: "HyperFrames Motion Video"
description: "Use when creating deterministic HTML/CSS/JS motion-graphics videos, kinetic typography, product demos, animated charts, or explainer reels rendered to MP4 with the local HyperFrames CLI."
---
# HyperFrames Motion Video

Render deterministic, frame-accurate MP4 motion-graphics videos from HTML, CSS, and JavaScript using the local `hyperframes` CLI (installed on PATH with Node, FFmpeg, and cached headless Chrome).

## When to use
- Kinetic typography, product demos, UI walkthrough animations, animated charts/diagrams, promo reels, and explainer videos where crisp vector/text precision beats AI video generation.
- For filmed/photorealistic scenes, use AI video generation instead.

## Workflow
1. **Scaffold a project (non-interactive):**
   ```bash
   HYPERFRAMES_NO_TELEMETRY=1 hyperframes init <project-dir> --non-interactive --skip-skills
   ```
   Work in a durable folder under `/workspace/` (avoid `dist/`, `build/`, `out/`, `coverage/`, or `target/`).
2. **Author the composition in `index.html`:**
   - Set composition dimensions and duration (e.g., `1920x1080` landscape or `1080x1920` vertical Shorts/Reels, `data-duration="<seconds>"`).
   - Use any deterministic HTML/CSS/JS animation library synced to the HyperFrames timeline:
     - **GSAP** (default template, timelines & easing)
     - **Splitting** (`shshaw/Splitting`) — character/word kinetic headlines
     - **Anime.js** (`juliangarnier/anime`) — staggers, grids, motion paths
     - **Vivus** (`maxwellito/vivus`) — stroke-by-stroke SVG line drawing
     - **Rough.js** (`rough-stuff/rough`) — hand-sketched shapes, charts, arrows
     - **Flubber** (`veltman/flubber`) — smooth SVG shape morphing
     - **Zdog** (`metafizzy/zdog`) — flat pseudo-3D spinning illustrations
     - **Matter.js** (`liabru/matter-js`) — 2D rigid-body physics
     - **mo.js** (`mojs/mojs`) — bursts, shapes, micro-delight swirls
     - **Pts.js** (`williamngan/pts`) — live geometry, meshes, morphing polygons
     - **css-doodle** (`css-doodle/css-doodle`) — generative CSS patterns
   - CDN scripts work online; vendor JS locally if offline rendering is needed.
3. **Validate before rendering:**
   ```bash
   HYPERFRAMES_NO_TELEMETRY=1 hyperframes check <project-dir>
   ```
4. **Render to MP4:**
   ```bash
   HYPERFRAMES_NO_TELEMETRY=1 hyperframes render <project-dir> -o /workspace/<out>.mp4 --fps 30
   ```
   Runs cleanly headless with software GPU (no extra Chrome flags required). For transparent overlays or other formats, pass `--format webm|mov|gif`.
5. **Verify before delivering:**
   - Confirm streams, duration, and resolution with `ffprobe`.
   - Visually verify the rendered MP4 with `videoReview` (or frame grabs) before sending it to the user.

## Troubleshooting
- Run `hyperframes doctor` to verify Node, FFmpeg, and cached headless Chrome.
- If headless Chrome is missing after an environment update, run `hyperframes browser ensure`.
