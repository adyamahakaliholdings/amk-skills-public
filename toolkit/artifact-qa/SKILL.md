---
name: "artifact-qa"
description: "Use right before publishing or republishing an HTML Artifact page, to run the static checks, render checks and post-publish data check in one bounded pass."
---

# Artifact QA

One bounded pass: run the script, look at four screenshots, read the capability code, fix FAILs once, re-run once, publish, verify data once. No loops. The user is waiting for a link.

## 1. Run the script

```bash
# First write the script from the Appendix below to <scratchpad>/artifact_qa.py (once per session)
python3 -I <scratchpad>/artifact_qa.py path/to/index.html --out <scratchpad>/qa-<slug>
```

Needs Python Playwright with Chromium and `node` on PATH (in Cowork cloud sessions Chromium is preinstalled; do not run `playwright install`). `--no-render` runs static checks only.

What it does:
- Wraps the page in the platform skeleton and stubs `window.claude.use()` to resolve `null`, so the render shows the no-capability path (what previews and signed-out viewers see).
- Simulates the CSP: any request outside the allowlist is aborted and reported.
- Renders 1280x800 and 400x860 in light and dark (`prefers-color-scheme`), saves `1280-light.png`, `1280-dark.png`, `400-light.png`, `400-dark.png`.
- Exits 1 on any FAIL.

Read the four screenshots with the Read tool. Look for: unreadable text in one theme, clipped or overlapping elements, empty first frame, controls that look disabled, fonts that fell back.

Allowlisted CDNs and Google Fonts may be unreachable from the QA machine; the script reports that as WARN, not FAIL. Judge layout from fallback fonts accordingly.

## 2. Checklist (script covers items marked S; the rest is a code read)

### Page contract
- [S] `<title>` in the first 8 KB; 2-4 word name; no " - ", ":" or "|" explainer; not generic ("Dashboard").
- [S] No own doctype/html/head/body (WARN; platform adds them).
- [S] Size under 16 MB.
- [ ] `<title>` and `<style>` are the first things in the file.
- [ ] Title unchanged from the last publish (on a redeploy), unless the user renamed it.

### External resources
- [S] Scripts only from `cdnjs.cloudflare.com`, `cdn.jsdelivr.net/npm/`, `unpkg.com`, `cdn.tailwindcss.com`, `code.jquery.com`.
- [S] Exact versions; no `@latest`, bare names or major-only tags.
- [S] Stylesheets only from `fonts.googleapis.com`; no remote images, fetch, import or esm.sh.
- [ ] Library `<script>` tags come before the inline script that uses them; UMD builds.
- [ ] Every font family has a real fallback stack.

### Blocked APIs
- [S] No `alert(`, `confirm(`, `prompt(`, `window.print(`, `<a download`, `<iframe`, `<object`, `<embed`, service workers.
- [S] No `window.claude.db` style member access.
- [ ] Deletes use an inline confirm or an Undo toast.
- [ ] Forms `preventDefault()` on submit; no external `action`.
- [ ] `mailto:`/`tel:` shown as selectable text with a copy button; copy handler catches rejection.
- [ ] Hash deep links are bare tokens only (`#tasks`).

### Script syntax
- [S] Every inline `<script>` passes `node --check` (module scripts as `.mjs`; JSON and template blocks skipped).

### Theme
- [S] Dark media query with `:root:not([data-theme="light"])` guard and a `:root[data-theme="dark"]` block.
- [S] `body` has an explicit background (and it is not transparent when rendered).
- [S] Literal colors outside token blocks (WARN; check each one).
- [ ] Every token first defined on bare `:root`; dark blocks set `color-scheme: dark`.

### Layout
- [S] `scrollWidth <= clientWidth` at 1280 and 400 in both themes; offenders listed.
- [ ] 16px side gutter at 400px; fixed bars include `env(safe-area-inset-*)`; one-screen apps use `height:100%`, not `100vh`.
- [ ] Wide tables/code in their own `overflow-x:auto` container.
- [ ] First frame is complete: realistic data or a designed empty state, nothing at `opacity:0` waiting for an observer.
- [ ] Focus-visible outline on every control; 44px touch targets on phone; reduced motion honored.

### Console
- [S] No console errors or page errors in any of the four renders (CDN/font network failures excluded as WARN).

### Capabilities (code read)
- [S] Lists every `claude.use("...")` name found. Declared `capabilities` at publish must match exactly; `db` also declares `user` when it uses `user.id()`.
- [ ] Each `use()` result has a `null` branch that hides or replaces the feature; the page renders before it resolves.
- [ ] `db`: `onSnapshot` registered once per query, outside render; writes only on change; empty-store state designed; no seed rows hardcoded in source.
- [ ] `db` private data under `data/users/${await user.id()}`; null id disables the feature.
- [ ] `sample`: called from a click; "Thinking..." until `onText`; Stop for long calls; `catch (e)` branches on `e.code` (`not_granted` hides, `rate_limited` backs off); no retry loops; prior data kept on failure.
- [ ] `mcp`: manifest server names and tool lists match the calls; `watchTool` for displayed data; per-section states for `needs_reauth`, `server_not_connected`, `tool_error`, others; argument names from the real schema; payload parsed defensively.
- [ ] `artifact`: publishes only after a viewer action; `conflict` not retried; `not_writer` switches to read-only UI.
- [ ] `downloads`/`assets`: affordance hidden on `null`; `declined` not retried.
- [ ] localStorage reads and writes wrapped in try/catch; used only for UI conveniences.
- [ ] Names and other viewers' text set with `textContent`, never `innerHTML`; markdown from `sample` sanitized (DOMPurify) before insertion.

## 3. Fix once

Write `qa.md`: FAIL and WARN lines with line numbers, then the fixes applied. Fix every FAIL and any WARN that is a real defect in one edit pass. Re-run the script once. If something still fails, say so in the report rather than looping.

## 4. Publish

- `capabilities`: exact set the page uses (omit on a redeploy if unchanged; `{}` clears; a non-empty object replaces the stored set).
- `icon` on first publish only; one generic word.
- `description`: one sentence.

## 5. Post-publish functional pass (pages with capabilities)

Load `ArtifactData` with ToolSearch (`select:ArtifactData`) if needed.

1. Seed, if the spec has seeds: one `batch` write.
2. One `list` per collection the page writes. Confirm shape matches the spec's fields and doc-id conventions.
3. If `rules` restrict reads, repeat the list with a lower `as_level` and confirm the hidden docs do not appear.
4. `sample`, `mcp`, `user` cannot be exercised from here; say so.

Report to the user in one line, for example: "Checked: tasks and days collections read back with 12 seeded rows; Plan my day and Calendar need a signed-in viewer to test."

## 6. Common misses

- Literal `#fff` in a badge or SVG fill: invisible in one theme.
- Grid with `minmax(320px,1fr)` columns: overflow at 400px.
- Delete wired to `confirm()`: silently never deletes.
- `onSnapshot` inside `render()`: listener storm.
- Title "Example Business - Daily Planner": rename to the name alone, move the rest to `description`.

## Appendix: artifact_qa.py

Write this file verbatim to the scratchpad before step 1.

```python
#!/usr/bin/env python3
"""Pre-publish QA for a single-file claude.ai Artifact page.

Usage:
  python3 -I artifact_qa.py PAGE.html [--out DIR] [--no-render]

Static checks: title, CDN allowlist, blocked APIs, theme token shape,
capability usage, inline script syntax (node --check).
Render checks (Playwright/Chromium): 1280 and 400 px, light and dark,
horizontal overflow, console errors, page errors, screenshots.
The page is wrapped in the same minimal skeleton the platform adds, and
window.claude.use() is stubbed to resolve null so the no-capability path
is what renders (that is what previews and signed-out viewers see).
Exit code 1 if any FAIL.
"""
import argparse, json, os, re, subprocess, sys, tempfile

ALLOWED_SCRIPT = ("https://cdnjs.cloudflare.com/", "https://cdn.jsdelivr.net/npm/",
                  "https://unpkg.com/", "https://cdn.tailwindcss.com", "https://code.jquery.com/")
ALLOWED_STYLE = ("https://fonts.googleapis.com", "https://fonts.gstatic.com")

SKELETON_HEAD = ('<!doctype html><html><head><meta charset="utf-8">'
                 '<meta name="viewport" content="width=device-width,initial-scale=1,viewport-fit=cover">'
                 '<style>:root{color-scheme:light;padding-top:env(safe-area-inset-top);'
                 'padding-bottom:env(safe-area-inset-bottom)}body{margin:0;font:14px system-ui;'
                 'background:#fafafa}img{max-width:100%}[hidden]{display:none!important}</style>'
                 '<script>window.claude={use:function(){return new Promise(function(r){setTimeout(function(){r(null)},50)})}};'
                 'window.alert=function(){console.error("alert() is blocked in artifacts")};'
                 'window.confirm=function(){console.error("confirm() is blocked in artifacts");return false};'
                 'window.prompt=function(){console.error("prompt() is blocked in artifacts");return null};</script>'
                 '</head><body>')

results = []
def report(level, msg):
    results.append((level, msg))

def static_checks(src):
    m = re.search(r"<title>(.*?)</title>", src[:8192], re.S | re.I)
    if not m:
        report("FAIL", "No <title> in first 8 KB")
    else:
        t = m.group(1).strip()
        words = len(t.split())
        if re.search(r"\s[-–—|:]\s|:\s", t):
            report("FAIL", f"Title has an explainer after a separator: {t!r}")
        elif words > 5:
            report("WARN", f"Title is {words} words; aim for 2-4: {t!r}")
        elif t.lower() in {"dashboard", "tracker", "app", "tool", "my app", "untitled"}:
            report("FAIL", f"Generic title: {t!r}")
        else:
            report("PASS", f"Title: {t!r}")
    if re.search(r"<!doctype|<html[\s>]|<head[\s>]|<body[\s>]", src, re.I):
        report("WARN", "Page has its own doctype/html/head/body; the platform adds the skeleton")

    for tag, url in re.findall(r"<(script|link|img|iframe|source|video|audio)[^>]*?(?:src|href)=[\"']([^\"']+)", src, re.I):
        if not url.startswith(("http:", "https:", "//")):
            continue
        tag = tag.lower()
        if tag == "script":
            ok = url.startswith(ALLOWED_SCRIPT)
            if ok and re.search(r"@latest|@\d+(/|$)|@\^|@~", url):
                report("FAIL", f"Unpinned library version: {url}")
            elif ok and "cdn.jsdelivr.net/npm/" in url and "@" not in url.split("/npm/")[1]:
                report("FAIL", f"jsDelivr URL without a version: {url}")
        elif tag == "link":
            ok = url.startswith(ALLOWED_STYLE)
        else:
            ok = False
        report("PASS" if ok else "FAIL", f"{'Allowed' if ok else 'BLOCKED by CSP'} {tag}: {url}")
    for url in re.findall(r"(?:fetch|import)\(\s*[\"'](https?://[^\"']+)", src):
        report("FAIL", f"Remote fetch/import is blocked by CSP: {url}")
    if re.search(r"https://esm\.sh", src):
        report("FAIL", "esm.sh is not on the allowlist")

    for pat, why in [(r"\b(?:window\.)?(alert|confirm|prompt)\s*\(", "dialog is blocked; build it into the page"),
                     (r"window\.print\s*\(", "print() does nothing"),
                     (r"<a[^>]+\sdownload\b", "<a download> is inert; use the downloads capability"),
                     (r"<iframe|<object|<embed", "embeds are blocked"),
                     (r"serviceWorker\.register", "service workers do not work"),
                     (r"window\.claude\.(db|sample|mcp|user|room|artifact|self|assets)\b", "read capabilities via await claude.use(name), never window.claude.x")]:
        for m in re.finditer(pat, src):
            line = src.count("\n", 0, m.start()) + 1
            report("FAIL", f"line {line}: {m.group(0).strip()} - {why}")
    if re.search(r"localStorage|sessionStorage|indexedDB", src):
        uses = len(re.findall(r"localStorage\.|sessionStorage\.", src))
        tries = len(re.findall(r"\btry\s*\{", src))
        report("WARN" if tries == 0 else "INFO", f"Browser storage used ({uses} calls, {tries} try blocks): wrap every access in try/catch")

    has_media = re.search(r"prefers-color-scheme:\s*dark", src)
    has_guard = re.search(r':root:not\(\[data-theme=["\']?light', src)
    has_attr = re.search(r':root\[data-theme=["\']?dark', src)
    if has_media and has_guard and has_attr:
        report("PASS", "Dark theme: media query with light guard + [data-theme=dark] block")
    elif re.search(r"color-scheme:\s*dark", src) and not has_media:
        report("INFO", "Looks single-theme dark by choice; confirm every color is explicit")
    else:
        report("FAIL", f"Theme blocks incomplete (media={bool(has_media)}, guard={bool(has_guard)}, data-theme dark={bool(has_attr)})")
    if not re.search(r"body\s*\{[^}]*background", src) and not re.search(r"html\s*,\s*body\s*\{[^}]*background", src):
        report("FAIL", "body has no explicit background")
    styles = "\n".join(re.findall(r"<style[^>]*>(.*?)</style>", src, re.S | re.I))
    stripped = re.sub(r":root[^{]*\{[^}]*\}", "", styles)
    stripped = re.sub(r"@media[^{]*prefers-color-scheme[^{]*\{(?:[^{}]*\{[^}]*\})*\s*\}", "", stripped)
    lits = re.findall(r"(?<![\w-])(#[0-9a-fA-F]{3,8}\b|rgba?\([^)]*\)|hsla?\([^)]*\))", stripped)
    lits = [l for l in lits if not re.match(r"rgba?\(0,\s*0,\s*0,\s*0\)", l)]
    if lits:
        report("WARN", f"{len(lits)} literal colors outside token blocks, e.g. {sorted(set(lits))[:6]}")

    caps = sorted(set(re.findall(r"claude\.use\(\s*[\"'](\w+)[\"']", src)))
    if caps:
        report("INFO", f"Capabilities used: {caps}. Declare exactly these at publish (plus user with db).")
        if not re.search(r"if\s*\(\s*!\s*\w+\s*\)|===?\s*null|\?\.", src):
            report("WARN", "No visible null branch after claude.use(); design for absence")
        if "db" in caps and re.search(r"render\w*\s*\([^)]*\)\s*\{[^}]*onSnapshot", src, re.S):
            report("WARN", "onSnapshot appears inside a render function; subscribe once")
        if "sample" in caps and not re.search(r"\.code", src):
            report("WARN", "sample used but errors are not branched on e.code")
    return caps

def syntax_check(src, workdir):
    blocks = re.findall(r"<script(?![^>]*\bsrc=)([^>]*)>(.*?)</script>", src, re.S | re.I)
    n = 0
    for attrs, body in blocks:
        if re.search(r"type=[\"'](application/json|text/template|text/babel|importmap)", attrs):
            continue
        n += 1
        ext = ".mjs" if "module" in attrs else ".js"
        p = os.path.join(workdir, f"inline_{n}{ext}")
        with open(p, "w") as f:
            f.write(body)
        r = subprocess.run(["node", "--check", p], capture_output=True, text=True)
        if r.returncode:
            report("FAIL", f"Inline script #{n} syntax error:\n{r.stderr.strip()[:800]}")
        else:
            report("PASS", f"Inline script #{n} parses ({len(body.splitlines())} lines)")
    if n == 0:
        report("INFO", "No inline scripts")

def render_checks(src, out):
    try:
        from playwright.sync_api import sync_playwright
    except ImportError:
        report("WARN", "Playwright not installed; skipped render checks")
        return
    html = SKELETON_HEAD + src + "</body></html>"
    page_path = os.path.join(out, "_wrapped.html")
    with open(page_path, "w") as f:
        f.write(html)
    with sync_playwright() as p:
        browser = p.chromium.launch()
        for width, height in [(1280, 800), (400, 860)]:
            for scheme in ["light", "dark"]:
                ctx = browser.new_context(viewport={"width": width, "height": height}, color_scheme=scheme)
                page = ctx.new_page()
                errs = []
                page.on("console", lambda m: errs.append(m.text) if m.type == "error" else None)
                page.on("pageerror", lambda e: errs.append("pageerror: " + str(e)))
                page.on("requestfailed", lambda r: errs.append("requestfailed: " + r.url))
                def gate(route):
                    u = route.request.url
                    if u.startswith("file:") or u.startswith("data:") or u.startswith(ALLOWED_SCRIPT + ALLOWED_STYLE):
                        route.continue_()
                    else:
                        errs.append("blocked by CSP (simulated): " + u)
                        route.abort()
                page.route("**/*", gate)
                page.goto("file://" + page_path, wait_until="domcontentloaded", timeout=20000)
                try:
                    page.wait_for_load_state("load", timeout=8000)
                except Exception:
                    report("WARN", f"[{width}-{scheme}] load event slow (>8 s); external fonts/CDN unreachable offline?")
                page.wait_for_timeout(700)
                info = page.evaluate("""() => {
                  const d = document.documentElement, b = document.body;
                  const wide = [...document.querySelectorAll('body *')].filter(e => {
                    const r = e.getBoundingClientRect(); return r.right > innerWidth + 1 && r.width > 0;
                  }).filter(e => !e.closest('[style*=overflow], pre, table, svg')).slice(0, 5)
                    .map(e => e.tagName.toLowerCase() + (e.id ? '#' + e.id : '') + (e.className && typeof e.className === 'string' ? '.' + e.className.split(' ')[0] : ''));
                  const bg = getComputedStyle(b).backgroundColor;
                  return {sw: d.scrollWidth, cw: d.clientWidth, bg, wide, title: document.title};
                }""")
                tag = f"{width}-{scheme}"
                shot = os.path.join(out, f"{tag}.png")
                page.screenshot(path=shot, full_page=False)
                if info["sw"] > info["cw"] + 1:
                    report("FAIL", f"[{tag}] horizontal overflow: scrollWidth {info['sw']} > {info['cw']}; widest offenders {info['wide']}")
                else:
                    report("PASS", f"[{tag}] no horizontal overflow")
                if info["bg"] in ("rgba(0, 0, 0, 0)", "transparent"):
                    report("FAIL", f"[{tag}] body background is transparent")
                netfail = [e for e in errs if "ERR_TUNNEL" in e or "ERR_INTERNET" in e or "ERR_NAME" in e
                           or (e.startswith("requestfailed: ") and e[15:].startswith(ALLOWED_SCRIPT + ALLOWED_STYLE))]
                real = [e for e in errs if e not in netfail]
                if netfail:
                    report("WARN", f"[{tag}] allowlisted CDN/font unreachable from this QA machine ({len(netfail)}); recheck on the live page if the layout depends on it")
                if real:
                    report("FAIL", f"[{tag}] console errors: {real[:5]}")
                report("INFO", f"[{tag}] screenshot {shot} (body bg {info['bg']})")
                ctx.close()
        browser.close()

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("page")
    ap.add_argument("--out", default=None)
    ap.add_argument("--no-render", action="store_true")
    a = ap.parse_args()
    src = open(a.page, encoding="utf-8").read()
    out = os.path.abspath(a.out or tempfile.mkdtemp(prefix="artifact-qa-"))
    os.makedirs(out, exist_ok=True)
    size = len(src.encode())
    report("PASS" if size < 16 * 1024 * 1024 else "FAIL", f"Size {size/1024:.0f} KB (limit 16 MB)")
    static_checks(src)
    syntax_check(src, out)
    if not a.no_render:
        render_checks(src, out)
    order = {"FAIL": 0, "WARN": 1, "INFO": 2, "PASS": 3}
    for lvl, msg in sorted(results, key=lambda r: order[r[0]]):
        print(f"{lvl:5} {msg}")
    fails = sum(1 for l, _ in results if l == "FAIL")
    print(f"\n{fails} FAIL, {sum(1 for l,_ in results if l=='WARN')} WARN. Artifacts in {out}")
    sys.exit(1 if fails else 0)

if __name__ == "__main__":
    main()
```