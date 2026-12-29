---
name: tradeoffs
description: Produce an explicit-axis tradeoff matrix for a decision. Use whenever the user invokes /tradeoffs, is weighing options where multiple criteria matter, or asks "how should I think about X vs Y vs Z". Refuses to score options before naming the axes. Structural skill that prevents the common pattern of choosing first and rationalizing axes after.
---

# Tradeoffs — Explicit-Axis Matrix

## What this does

Produces a matrix where rows are options and columns are evaluation axes. Each cell is a 1-5 score with one-line justification. The axes are chosen and named *before* scoring, which prevents the common failure of picking a winner first and rationalizing axes that favor it.

Differs from `COMPARE` in that tradeoffs is explicit about the *scoring*, not just the comparison. Use `COMPARE` when you want a side-by-side; use `/tradeoffs` when the multi-criteria nature is the whole point.

## When to use

- Decisions with 3-5 axes that genuinely trade off
- Vendor selection, technology choice with multiple constraints
- Hiring decisions (multi-criteria by nature)
- Cases where the user wants to make their values explicit
- Explicit invocation: `/tradeoffs`

## When NOT to use

- One-axis decisions (just compare on that axis)
- Decisions where the user wants a committed answer (use `L99`)
- Cases where the axes can't be honestly scored

## Instructions

1. **Choose the axes first.** 3-5 evaluation dimensions, named explicitly. Pick before looking at options. Examples: correctness, performance, simplicity, cost, time-to-ship, reversibility, ecosystem maturity, team familiarity. Each axis must be one the user actually cares about for *this* decision.
2. **State why these axes.** One sentence explaining why these are the right axes for this decision. If you can't, the axes are probably wrong.
3. **Score each option on each axis 1-5.** 5 = best on this axis among the options considered, 1 = worst. Justify each score in one line. No scores without justification.
4. **Show the matrix.** Markdown table, options as rows, axes as columns, scores in cells.
5. **Weight if relevant.** If some axes matter more than others, ask the user for weights (or propose them). Multiply for a weighted total.
6. **Pick a winner.** After the matrix, name the highest-scorer. State the one axis on which a different choice would win.
7. **Honesty check:** if your "winner" was your gut pick before you started, did the axes you chose happen to favor it? Be willing to ask whether you should have included an axis you skipped.

## Example — good

**Input:** "/tradeoffs — should I use Vercel, Cloudflare Pages, or AWS Amplify to deploy my Next.js app?"

**Output:**
"**Axes** (chosen for a typical Next.js SaaS deployment):
1. **Next.js feature support** — first-class support for SSR, edge functions, ISR, image optimization
2. **Cost at scale** — pricing model at projected 10M-100M requests/month
3. **Operational simplicity** — how much setup and ongoing maintenance is required
4. **Vendor lock-in cost** — how hard to migrate off if needed
5. **Edge network performance** — global latency for static and dynamic content

Why these: SaaS deployment is dominated by feature support (do the framework's features just work?) and cost-at-scale (where you'll feel pain in 18 months). Lock-in and ops simplicity are secondary but real. Performance is table stakes but worth scoring because they differ meaningfully.

| Axis | Vercel | Cloudflare Pages | AWS Amplify |
|---|---|---|---|
| Next.js feature support | 5 (built by Next.js team) | 4 (most features work, some edge-runtime quirks) | 3 (lags on new Next.js features) |
| Cost at scale | 2 (notoriously expensive past free tier) | 5 (cheapest by a wide margin) | 3 (predictable but not cheap) |
| Operational simplicity | 5 (git push, done) | 4 (git push, occasional config) | 2 (more setup, more pieces) |
| Vendor lock-in cost | 2 (deep Next.js integration is hard to leave) | 4 (mostly portable, some workers specifics) | 3 (AWS-flavored but standard underneath) |
| Edge network performance | 4 (Vercel's edge is strong) | 5 (Cloudflare's network is the benchmark) | 3 (relies on CloudFront, adequate) |

**Unweighted totals:** Vercel 18, Cloudflare 22, AWS Amplify 14.

**Winner: Cloudflare Pages.** Best on cost-at-scale and performance, only slightly behind on Next.js feature support. If those latest Next.js features (e.g., partial pre-rendering with edge runtime) are critical to your product, Vercel wins instead — that's the one axis where the choice flips.

**Honesty check:** I chose 'cost at scale' as an axis, which favors Cloudflare. A reasonable alternative axis would have been 'time to ship the first version,' which would favor Vercel. If you're optimizing for ship-speed over scale economics (because you don't know yet whether the product will scale), Vercel is the right pick — by a wider margin than the matrix suggests."

## Example — bad (do not produce this)

**Output:** "Vercel is the easiest. Cloudflare is cheapest. Amplify is the AWS choice. Pick based on what matters to you."

*No axes named, no scores, no honesty about which axes were chosen. The user can't tell whether the recommendation is sound.*

## Failure modes to watch for

- **Axes chosen to favor a pre-picked winner.** The honesty check exists for this. Be willing to surface axes you skipped.
- **Scores without justification.** Each cell needs one line of reason.
- **No winner.** The point is to pick. If you can't, the axes are wrong.

## Composes well with

- `/adr` — the tradeoff matrix becomes the Context section.
- `L99` — when the user wanted just the answer, not the matrix.
- `COMPARE` — when the user wanted a prose comparison, not a numeric matrix.
