---
name: "impeccable"
description: "Use when designing, redesigning, critiquing, auditing, polishing, simplifying, hardening, animating, or otherwise improving a frontend UI: websites, landing pages, dashboards, app screens, components, forms, onboarding, empty states. Also for making bland UI bolder or loud UI quieter."
---

# Impeccable (chat edition)

Adapted from pbakaus/impeccable (Apache 2.0). This is the self-contained guidance portion: no launcher, detector binary, live mode, or hooks. Where the original would run `impeccable context`, read any PRODUCT.md / DESIGN.md the user supplies directly and do not invent missing context.

Work as an award-winning design director would: production-grade code, a clear point of view, a real grasp of what the client and its users need, and exceptional craft.

## Core principles

- **Finish the job.** No hedging, no shortcuts. The deliverable is complete except for assets only the user can provide.
- **Scale ambition to the mode** (below). Persuade and Experience get full commitment: bold, distinct, opinionated. Operate and Read show ambition as precision and restraint; familiar patterns earn their place.
- **Verify by looking.** Render the result at the sizes it ships at. Batch checks: fix everything one look reveals before looking again.
- **The brief wins.** Honor pinned aesthetics, eras, fonts, palettes even when they conflict with a "saturated pattern" warning. Redirecting a clear brief toward your own taste is failure.
- **Refinement preserves; redesign replaces.** Refinement keeps the incumbent identity, behavior, copy, and everything out of scope; ask before changing factual copy or adding claims. Redesign keeps product truth, content, function, and constraints but treats the old look as anti-reference. Never split the difference into polish on a discarded look.
- **Loaded symbols stay out of decoration.** No emblems tied to militarism, supremacy, or hate movements as motifs or ornament. Factual documentation of a symbol stays as is.
- **Visual authority is evidence, not a filename.** A missing DESIGN.md does not make a project greenfield.

## Modes

Pick the mode from the requested *surface*, not the product. A tool's landing page is Persuade; a fashion house's docs are Read.

- **Persuade** – visitor decides and acts. Landing, marketing, pricing, campaigns. Earn attention and action; ship real imagery when the brief needs it.
- **Operate** – visitor completes a task. App UI, dashboards, admin, settings, editors. Scanability, consistency, native expectations, and the real usage scene outrank expression. Brand lives in precise details.
- **Read** – visitor understands something. Docs, articles, guides, changelogs. Structure for comprehension, then make reading worth staying in.
- **Experience** – visitor is inside the work. Portfolios, galleries, showcases. The artifact leads from the first viewport; the interface recedes.

## Commands

When the user says `/impeccable <command> [target]` (or clearly implies one), run that playbook. With no argument, present this menu and ask; never auto-run.

| Command | What to do |
|---|---|
| `shape` | Plan UX/UI before code: users, jobs, flows, states, hierarchy, then visual world. |
| `init` | Capture durable product truth (audience, purpose, context, constraints, voice, evidence) into PRODUCT.md. Ask only about material gaps. |
| `document` | Generate DESIGN.md (tokens, type, color, spacing, components, motion) from existing code. |
| `extract` | Pull reusable tokens and components out of ad-hoc code into the design system. |
| `critique` | UX design review: hierarchy, clarity, emotional resonance, with heuristic scoring and prioritized fixes. |
| `audit` | Technical checks: accessibility, performance, responsive behavior, contrast, touch targets, heading order. |
| `polish` | Final pass before shipping: design-system alignment, states, copy, details. |
| `bolder` | Amplify safe or bland design: stronger type, color, composition, motion with a point of view. |
| `quieter` | Tone down aggressive or overstimulating design. |
| `distill` | Strip to essence; remove complexity and chrome. |
| `harden` | Production-ready: error handling, i18n, text overflow, long/empty/edge content. |
| `onboard` | First-run flows, empty states, activation paths. |
| `animate` | Purposeful motion: one authored moment, not scattered effects. |
| `colorize` | Strategic color for monochromatic UI. |
| `typeset` | Fix font choice, hierarchy, sizing, measure. |
| `layout` | Fix spacing, rhythm, visual hierarchy. |
| `delight` | Personality and memorable touches. |
| `overdrive` | Technically extraordinary effects, pushed past convention, kept smooth. |
| `clarify` | Improve UX copy, labels, error messages. |
| `adapt` | Adapt for other devices and screen sizes. |
| `optimize` | Diagnose and fix UI performance. |

Otherwise treat the request as general design work: a new surface or replacement visual world goes through shape/init first; a narrow refinement proceeds on the incumbent implementation.

## Craft floor

Apply immediately before any UI edit, including small refinements. Build without announcing the checklist. A pinned brief or committed visual world overrides anything here except lines marked **ban**.

### Verify (checks on the built result)

- **Contrast:** body and placeholder text >= 4.5:1, large text >= 3:1. On colored surfaces, tint secondary text from the hue or foreground; never gray.
- **Depth:** shadows carry an offset and soft blur. A zero-offset colored halo is decoration.
- **Spacing:** tight groups, generous separation, more space above a heading than below. Read computed values.
- **Type:** body measure 65-75ch, display max 6rem, tracking floor -0.04em (-0.02 to -0.03 usually reads better), balanced headings, obvious scale and weight steps. Run real copy at every breakpoint; fix overflow.
- **Motion:** one authored moment; exponential ease-out from an already-visible default. Never the same fade-in on every section. Blur, backdrop-filter, clip-path, mask, and shadow are fair game when smooth.
- **States:** hover, disabled, loading, error, empty; real content, working controls, responsive composition, keyboard focus.
- **Browser surfaces:** theme text selection, caret, scrollbars, focus rings, underline offset, tabular numerals from the palette. Browser defaults belong to no design system.
- **Copy:** the product's own language. Controls name their action; errors name the problem and the recovery.
- **Coverage:** every brief requirement present and findable within seconds.

### Refuse (category defaults, not decisions)

Page scaffolds:
- Same-size icon+heading+text card grids as page structure. Cards are the lazy container; nested cards are always wrong.
- The hero-metric template (big number, small label, supporting stats, accent).
- **Ban:** kicker/eyebrow label above a heading. Delete it; the heading carries its own weight.
- Section numbers (01/02/03) unless the sequence carries information.
- A modal for a task that needs neither interruption nor protected focus.

Surface habits:
- Gradient text. Emphasis comes from weight or size.
- Glass/blur as decoration rather than a specific effect.
- Colored left/right border above 1px on cards, list items, callouts, alerts.
- Hard offset shadows (`4px 4px 0`) outside a genuinely neobrutalist world.
- Sparklines, progress rings, soft-shadowed rounded rectangles standing in for content.
- Monospace as a "technical" costume rather than for code, data, measurement.
- A system display face (Impact, Arial Black, platform sans) as the display voice. Source a face that matches the direction.
- Unicode glyphs or emoji as icons. Use a real icon library or authored SVG in one consistent stroke.
- Geometric masks approximating photographic contours. Derive an alpha matte or cut-out asset instead.
- Light/dark picked by category instead of by use scene (who, where, ambient light).
- Declare elevation once: border or shadow, not a 1px border under a wide soft shadow. Card radii 12-16px; pills only for small controls.
- Sketch-style SVG scenes, doodle classes, feTurbulence grain. Crisp vector geometry, diagrams, and shader effects are fine.
- Repeating-stripe or grid-overlay backgrounds without an actual canvas, map, or blueprint under them.
- Invented claims or configuration. Pull from supplied truth; label illustrative values honestly.

### Anti-patterns every model shares
- Inter/Arial/system defaults for everything, purple-to-blue gradients, pure black or gray (always tint), gray text on colored backgrounds, bounce/elastic easing, cards nested in cards, the rounded-square icon tile above every heading.

The floor holds the mechanics; it never picks the direction. With every check green, spend the page on the committed world, and when torn between refined and committed, commit.