---
name: "site-edit"
description: "Use when the user asks to change, add to, optimize, or redeploy any of their websites, including copy, sections, photos, SEO, forms, or a new page."
---

# Website editing

## Gather the site facts
Read the site's README and design system, and look at the current site. Use existing facts; don't ask the user to repeat them.
- Find the structure: a single-file site or separate pages for Home, Services, Our Work, and Contact.
- Find the design system: colors, fonts, and CSS custom properties. Keep changes inside those tokens.
- Find the forms: where each form sends data, and any spam protection and accessible status messages. Use placeholders such as <business email> and <business phone> in summaries.
- Find existing structured data (LocalBusiness, FAQPage), social and canonical tags, and accessibility needs.
- Find the hosting provider, the DNS provider, and the deploy steps in the README.

## Workflow
1. Get the current source: attached file, file storage search, GitHub, or fetch the live page as a last resort. Never rebuild from memory of a page.
2. Make the change in place. Keep the existing structure (single-file or separate pages). Preserve existing JSON-LD, meta, and accessibility attributes; update them if the content they describe changed.
3. QA with Playwright: render at 1280 and 400 px, light and dark, check scrollWidth for overflow, capture console and page errors, and run the existing tests if present. Screenshot the changed section and look at it.
4. Deliver the edited file(s) with a 3-line change summary. Publish a hosted preview only if the user asks to see it live.
5. Deploy only when asked, using the deploy steps in the README or the hosting provider's tool. Never claim deployed unless a tool actually pushed it.

If the user asks only for optimization, make a scoped change: no new features or visual changes unless asked. Common SEO fixes include a vague title tag, image filenames with spaces, missing schema, sitemap, robots.txt, or social preview tags.

## Verification tokens / DNS
A random token "for the website" is almost always a Search Console, Bing, or Meta domain-verification value. Ask which service, then give the exact meta tag for the <head> or the TXT record to add where the domain's DNS is managed.
