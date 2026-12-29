---
name: "front-review"
description: "Review a JS, TS, React (JSX/TSX), CSS, Sass, or HTML file for code quality, bugs, performance, security, and maintainability, with a severity-ranked report. Usage: /front-review [strict]"
---

(From Effeilo/claude-code-frontend-skills, MIT. Bundled: shared rules + JS/CSS/HTML rule sets. Vue/Svelte/Astro omitted.)

Review the file that is currently open or explicitly mentioned by the user.

- Default: **Standard mode** — balanced review flagging clear issues and actionable suggestions.
- `$ARGUMENTS` contains `strict`: **Strict mode** — tightened thresholds on quality, complexity, and performance.

Detect the language from the extension (`.js .ts .mjs .jsx .tsx` → JS rules; `.css .sass .scss` → CSS rules; `.html` → HTML rules; otherwise say the type isn't supported). Read the entire file before reporting; collect all issues first. Do not modify the file.

## Output format

```
## Code Review : filename.ext
> **Strict mode** (only when active)

### 🔴 Critical
**[line N] Short issue title**
Code: `relevant snippet`
Problem: what is wrong and why it matters.
Fix: concrete suggestion.
---
### 🟠 Important
### 🟡 Minor
### 💡 Suggestion
---
### Summary
| Severity | Count |
|---|---|
| 🔴 Critical | N |
| 🟠 Important | N |
| 🟡 Minor | N |
| 💡 Suggestion | N |
| **Total** | **N** |
```
Omit empty sections. Focus on impactful issues; don't flag every stylistic preference. Every issue has a line ref, snippet, problem, fix.

---

# Shared rules (all file types)

Severity: 🔴 Critical = correctness/security/reliability at risk; 🟠 Important = maintainability/perf/readability; 🟡 Minor = low-risk follow-up; 💡 Suggestion = better pattern exists.

**RDY-1 Cryptic/single-letter name (🟡):** single letters (except loop `i j k n`) or opaque abbreviations (`tmp val fn cb obj`). Fix: descriptive names.
**RDY-2 Misleading name (🟠):** boolean not prefixed `is/has/should/can/was`; function name narrower than its behavior (`getUser()` that also writes localStorage). Fix: rename.
**RDY-3 Magic number/string (🟡 / 🟠 strict):** hardcoded literal (other than 0, 1, -1, 100) or logic string with non-obvious meaning. Fix: named constant/token.
**CPLX-1 Function too long (🟠 / 🔴 strict):** body > 30 lines (20 strict), excluding blanks/comments. Fix: extract.
**CPLX-2 Too many parameters (🟠):** > 4 (3 strict). Fix: options object.
**CPLX-3 Deep nesting (🟠):** > 3 levels (2 strict). Fix: early returns/guards/extract.
**DUP-1 Repeated block (🟠):** near-identical logic 3+ times in the file. Fix: extract.
**DEAD-1 Unused declaration (🟡):** remove, or comment why kept.
**DEAD-2 Commented-out code (🟡):** 3+ lines. Remove; version control has it.
**SUG-1 Modernize (💡):** `var`→`const/let`; `.then` chains→`async/await`; function callbacks→arrows; `Object.assign({},o)`→spread.
**SUG-2 Reimplemented built-in (💡):** e.g. hand-rolled `includes`, deep copy instead of `structuredClone`, manual delegation instead of `closest()`.

Strict overrides: RDY-3 → 🟠; CPLX-1 20 lines/🔴; CPLX-2 > 3; CPLX-3 > 2.

---

# JS / TS / JSX / TSX rules

**TS-1 Untyped `any` (🟠 / 🔴 strict):** without justifying comment. Fix: specific type, `unknown` + narrowing, or generic.
**TS-2 Unsafe assertion (🟠):** `as T` / `<T>x` with no runtime check. Fix: type guard first.
**TS-3 Missing return type on export (🟡 / 🟠 strict).**
**ASYNC-1 Async without error handling (🔴):** no try/catch or `.catch()`. Also check `res.ok` after fetch.
**ASYNC-2 Floating promise (🔴):** promise not awaited/chained/stored. Fix: `await`, `.then/.catch`, or explicit `void`.
**ASYNC-3 Missing cleanup (🔴):** `useEffect` subscription/timer/listener with no cleanup return; async work that may finish after teardown.
**CORR-1 Loose equality (🟠):** `==`/`!=` except `== null`.
**CORR-2 Mutating prop/external state (🔴):** assigning to params/props, in-place `.push/.splice/.sort` where immutability expected. Fix: copy or immutable update.
**CORR-3 Unchecked array index (🟠):** `arr[i]` with no length/existence guard. Fix: guard or `?.`.
**PERF-1 Recreated on every render (🟠 / 🔴 strict) [React]:** inline fn/object/array passed as prop or dependency. Fix: `useMemo`/`useCallback`.
**PERF-2 Large sync loop on main thread (🟠):** unbounded loops with no chunking/pagination/worker.
**PERF-3 Unnecessary deep clone (🟡):** `JSON.parse(JSON.stringify())`; spreading a huge object for one key. Fix: `structuredClone`, targeted updates.
**SEC-1 HTML injection (🔴):** `innerHTML`/`outerHTML`/`dangerouslySetInnerHTML` with non-literal value. Fix: `textContent`/`createElement` or DOMPurify.
**SEC-2 `eval` / `new Function` / string `setTimeout` (🔴).**
**REACT-1 Conditional hook (🔴).** **REACT-2 Wrong `useEffect` deps (🔴).** **REACT-3 Missing/index key (🟠).** **REACT-4 Component doing too much (🟠):** data + UI + logic > 80 lines; split container/presentational or extract hooks.

Strict: TS-1 → 🔴; TS-3 → 🟠; PERF-1 → 🔴.

---

# CSS / Sass rules

**CSS-1 Overly specific selector (🟠):** specificity > (0,3,0) or any `#id` for styling. Fix: flat class / BEM modifier.
**CSS-2 `!important` (🟠 / 🔴 strict):** outside utility classes/resets. Fix: fix the cascade; comment utility uses.
**CSS-3 Redundant/duplicate rule (🟡).**
**CSS-4 Magic value (🟡 / 🟠 strict):** hardcoded number (other than 0, 1, 100%, 50%) or arbitrary color outside a token file. Fix: `var(--token)`.
**CSS-5 Unit on zero (🟡):** `0px` → `0`.
**CSS-6 Vendor prefix without unprefixed fallback (🟠).**
**CSS-7 Universal selector in compound rule (🟠):** `.container *`, `section > *`.
**CSS-8 Animating layout properties (🟠):** `width/height/top/left/margin/padding` in transition/animation. Fix: `transform`/`opacity`.
**CSS-9 `@import` in CSS (🟠):** render-blocking. Fix: `<link>` or bundler; Sass uses `@use`/`@forward`.
**CSS-10 `outline: none` without replacement focus style (🔴).** Fix: `:focus-visible { outline: 2px solid var(--color-focus); outline-offset: 2px; }`.
**CSS-11 Hardcoded color outside `:root`/`@layer base` (🟡 / 🟠 strict).**
**CSS-12 Property incompatible with context (🟡):** block props on inline elements; `z-index` on non-positioned.
**SASS-1 Nesting > 3 levels (🟠 / 2 levels 🔴 strict).** **SASS-2 `@extend` on non-placeholder or cross-module (🟠):** use mixins. **SASS-3 Sass `@import` (🟠):** deprecated; use `@use`/`@forward`. **SASS-4 Hardcoded value where a `$var`/token exists (🟡).**

Strict: CSS-2 → 🔴; CSS-4 → 🟠; CSS-11 → 🟠; SASS-1 2 levels/🔴.

---

# HTML rules

**HTML-1 Missing boilerplate (🟠):** any of `<!DOCTYPE html>`, `<html lang>`, `<meta charset>`, viewport meta, `<title>`.
**HTML-2 Inline `style` (🟡 / 🟠 strict).**
**HTML-3 Deprecated element/attribute (🟠):** `<center> <font> <marquee> <blink> <frameset> <frame>`, `bgcolor border align valign`.
**HTML-4 Div/span instead of semantic element (🟠):** nav → `<nav>`; page regions → `<header>/<main>/<footer>/<section>/<article>/<aside>`; emphasis → `<strong>/<em>`.
**HTML-5 Heading hierarchy broken (🟠):** skipped levels; multiple `<h1>` outside sectioning roots; headings used for sizing.
**HTML-6 Interactive nesting (🔴):** `<a>` in `<a>`, `<button>` in `<button>`, block elements inside `<a>`/`<button>`.
**HTML-7 Render-blocking script (🟠):** `<script src>` in `<head>` without `async`/`defer`.
**HTML-8 Image without `width`/`height` (🟡):** prevents CLS.
**HTML-9 Missing preload/preconnect for critical font/hero/CSS (💡).**
**HTML-10 `target="_blank"` without `rel="noopener noreferrer"` (🟠).**
**HTML-11 POST form with no CSRF hint (🟡).**

Strict: HTML-2 → 🟠.