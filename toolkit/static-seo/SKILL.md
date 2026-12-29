---
name: "static-seo"
description: "Audit and fix SEO on a hand-coded static site (for example, a local service website): meta/OG tags, JSON-LD, sitemap.xml, robots.txt, canonical URLs. Use for any search-visibility question."
---

# SEO Skill — Static Site Optimization

(From aevans-eng/seo-skill, MIT. Adapted: business sites use LocalBusiness/Organization schema rather than Person.)

Lightweight SEO audit and fix tool for static HTML sites. No build tools required. Reads the HTML, reports what's missing, and adds it.

## Setup

Before first use, establish: domain, page list, social profiles, target queries (e.g. "hotel FF&E manufacturer North Carolina", "epoxy garage floor <city>"). For the user's sites, pull these from the site's README or saved notes before asking.

## What to do when invoked

Read all HTML files in the site source directory. Check each item below. Report a pass/fail table, then offer to fix what's missing.

## 1. Per-page `<head>` essentials

```html
<title>[Page Title] — [Business Name]</title>
<meta name="description" content="[unique, 150-160 chars, includes target keywords]">
<link rel="canonical" href="https://yourdomain.com/[path]/">

<!-- Open Graph -->
<meta property="og:title" content="[same as title or shorter]">
<meta property="og:description" content="[same as meta description]">
<meta property="og:image" content="https://yourdomain.com/[path-to-image]">
<meta property="og:image:width" content="1200">
<meta property="og:image:height" content="630">
<meta property="og:url" content="https://yourdomain.com/[path]/">
<meta property="og:type" content="website">
<meta property="og:site_name" content="[Business Name]">

<!-- Twitter Card -->
<meta name="twitter:card" content="summary_large_image">
<meta name="twitter:title" content="[same as og:title]">
<meta name="twitter:description" content="[same as og:description]">
<meta name="twitter:image" content="https://yourdomain.com/[path-to-image]">
```

Guidelines: title 50–60 chars, name + differentiator. Meta description 150–160 chars, unique per page. OG image 1200×630, a real file. Canonical must match the deployed URL exactly (trailing-slash consistency).

## 2. Structured data (JSON-LD)

Homepage of a business site: `LocalBusiness` (or a subtype) + `WebSite`.

```html
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "LocalBusiness",
  "name": "[Business Name]",
  "url": "https://yourdomain.com",
  "telephone": "[+1-xxx-xxx-xxxx]",
  "email": "[email]",
  "address": {"@type": "PostalAddress", "streetAddress": "", "addressLocality": "", "addressRegion": "NC", "postalCode": "", "addressCountry": "US"},
  "areaServed": "[state / nationwide]",
  "sameAs": ["[Facebook URL]", "[LinkedIn URL]"]
}
</script>
<script type="application/ld+json">
{"@context": "https://schema.org", "@type": "WebSite", "name": "[Business Name]", "url": "https://yourdomain.com"}
</script>
```

Service/project pages: `Service` or `CreativeWork` with `provider`/`author` pointing at the business. Rules: JSON-LD only (no Microdata/RDFa). No FAQPage rich results (restricted to government/healthcare — keep existing FAQPage markup only for structure, don't expect rich results). No HowTo (deprecated). No placeholder text in schema fields.

## 3. robots.txt

```
User-agent: *
Allow: /

Sitemap: https://yourdomain.com/sitemap.xml
```

## 4. sitemap.xml

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url><loc>https://yourdomain.com/</loc><lastmod>[YYYY-MM-DD]</lastmod><priority>1.0</priority></url>
  <!-- repeat for each page -->
</urlset>
```

Use real last-edit dates. Update when pages change.

## 5. Image SEO
- Every `<img>` has descriptive `alt` (not "image1").
- WebP where possible, under 200 KB; filenames lowercase, no spaces.
- `loading="lazy"` on below-fold images; never on the hero.
- OG image is a real file.

## 6. Content & keyword signals
- One H1 per page with business/service name + keyword; heading hierarchy h1 > h2 > h3, no skips.
- Business name and city appear naturally in body text on every page.
- Internal links between pages; social profiles linked from about/home.

## 7. Technical checks
- All internal links and resources `https://`.
- Trailing-slash consistency across links, canonicals, sitemap.
- No broken `href`/`src`.
- Viewport meta on every page.
- Defer non-critical scripts.

## 8. Post-deploy verification
1. Open `/robots.txt` and `/sitemap.xml` directly.
2. Share a link in Slack/Discord and check the preview card.
3. Submit the sitemap in Google Search Console.
4. `site:yourdomain.com` after a few days.
5. Track target queries over time.

## 9. Google Search Console setup
Add property → verify via DNS TXT (at the domain's DNS provider) or HTML file → submit sitemap → watch the Coverage report.

## Quick audit output

| Check | Status | Notes |
|-------|--------|-------|
| Meta descriptions | | |
| OG tags | | |
| JSON-LD schema | | |
| robots.txt | | |
| sitemap.xml | | |
| Image alt text | | |
| H1 tags | | |
| Internal links | | |
| Canonical URLs | | |

Then offer to fix what's missing.