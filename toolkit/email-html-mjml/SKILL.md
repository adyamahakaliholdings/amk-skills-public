---
name: "email-html-mjml"
description: "Generate cross-client responsive HTML email with MJML — Outlook-safe, Gmail-clip-aware, dark mode, WCAG AA. Use for HTML email, newsletter, promo email, transactional email template. Clones framix-team/skill-email-html-mjml on first use."
---

# email-html-mjml (bootstrapped from GitHub)

Upstream: https://github.com/framix-team/skill-email-html-mjml (MIT): SKILL.md, `mjml-reference.md`, `compilation.md`, `components/{head,layout,content,interactive,advanced}.md`, and four reference templates under `assets/examples/` (basic-layout, order-confirmation, promo-sale, newsletter with dark mode).

## Step 1 — Fetch
```bash
D="$SCRATCHPAD/mjml-skill"; [ -d "$D/.git" ] || git clone -q --depth 1 https://github.com/framix-team/skill-email-html-mjml.git "$D"
S="$D/email-html-mjml"
```

## Step 2 — Read and follow `$S/SKILL.md`
Before writing MJML, read the component file(s) for what you'll use (table in the upstream SKILL.md) and `mjml-reference.md` for hierarchy, ending tags, width math, and the Gmail 102 KB clip limit. Compile per `compilation.md`:
```bash
npx mjml template.mjml -o dist/template.html --config.minify=true --config.validationLevel=strict
```
Never `npm install -g mjml`; if it isn't in `package.json`, use `npx` or `npm install -D mjml`. Add `--config.allowIncludes true` when using `mj-include`.

Upstream hard rules: `<mj-title>` and `lang` set; `alt` on every image/social element; headings via `mj-html-attributes` (role=heading, aria-level); 4.5:1 contrast; no text baked into images; dark-mode pattern with `color-scheme` metas and `#121212`/`#F1F1F1` neutrals.

## Step 3 — Deliver
Always both files: `<name>.mjml` (source) and `<name>.html` (compiled). Name by email type (`welcome`, `promo-sale`, `order-confirmation`). Send via SendUserFile; if it's going out through Gmail, create a draft only — never send without an explicit "send".

## the user's use
For example: trade-show follow-ups, supplier outreach, or seasonal promotions. Sender blocks and brand palettes are in your brand guide and `site-edit`.