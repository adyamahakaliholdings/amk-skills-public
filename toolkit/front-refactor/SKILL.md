---
name: "front-refactor"
description: "Refactor a JS, TS, React (JSX/TSX), CSS, or Sass file: dead-code removal, better naming, simplified logic, modern syntax, without changing behavior. Preview by default. Usage: /front-refactor [apply]"
---

(From Effeilo/claude-code-frontend-skills, MIT. Bundled: shared rules + JS/CSS rule sets. Vue/Svelte/Astro omitted.)

Refactor the file that is currently open or explicitly mentioned.

- Default: **Preview mode** — output a structured plan of all proposed changes. Do not modify the file.
- `$ARGUMENTS` contains `apply`: **Apply mode** — rewrite the file with all changes.

Detect language by extension (`.js .ts .mjs .jsx .tsx` → JS rules; `.css .sass .scss` → CSS rules; otherwise unsupported). Read the whole file; collect all opportunities first. Never apply a change that could alter observable behavior.

## Preview output
```
## Refactoring Preview: filename.ext

### DEAD: Dead Code Removal
**[line N] Short description**
Before: `snippet`
After:  `snippet`
Reason: one sentence on why this is safe.
---
### NAMING: Naming Improvements
### SIMPLIFY: Logic Simplification
### MODERN: Syntax Modernisation
---
### Summary
| Category | Changes |
|---|---|
| DEAD | N |
| NAMING | N |
| SIMPLIFY | N |
| MODERN | N |
| **Total** | **N** |

> Run `/front-refactor apply` to apply all changes.
```
Order DEAD → NAMING → SIMPLIFY → MODERN; omit empty sections; say explicitly if nothing found.

## Apply output
Full rewritten file first, then:
```
## Refactoring Applied: filename.ext
### Changes made
(same table)
### Notes
- manual follow-ups that couldn't be automated (e.g. renames spanning files)
```
Skip and list in Notes any change not safely applicable in isolation.

---

# Core principle: behavior preservation
Output, return values, side effects identical. No error handling removed or weakened. No branch silently dropped. No public API (exports, props, emitted events) renamed without noting the breaking change — flag cross-file renames in Notes instead of applying.

# Shared rules

**DEAD-1** unused import → remove line. **DEAD-2** unused variable/const/destructured binding → remove (or `_`). **DEAD-3** unused, unexported function/class → remove. **DEAD-4** commented-out code (2+ lines) → remove. **DEAD-5** unreachable code after `return/throw/break/continue` → remove.

**NAMING-1** cryptic/single-letter names (except loop `i j k n`; `tmp val fn cb obj res`) → descriptive, renamed consistently in-file. **NAMING-2** boolean without `is/has/should/can/was` → prefix (`open` → `isOpen`). **NAMING-3** magic number/logic string (other than 0, 1, -1) → UPPER_SNAKE_CASE `const` at top of file/scope.

**SIMPLIFY-1** `if` wrapping whole body with else-return/throw → invert and return early. **SIMPLIFY-2** nested precondition `if`s → sequential guard clauses. **SIMPLIFY-3** `flag === true` / `== false` → `flag` / `!flag`. **SIMPLIFY-4** if/else assigning one of two values → ternary or `??`/`||`.

**MODERN-1** `var` → `const` (never reassigned) / `let`. **MODERN-2** `.then().catch()` → `async/await` + try/catch, only when it converts cleanly (not for `Promise.all` parallelism or non-async contexts). **MODERN-3** `Object.assign({}, o)` → spread. **MODERN-4** `function` callbacks not using `this`/`arguments` → arrows.

**Never:** rename exports (Notes only); change signatures/param order; merge/split files; change async execution model (fire-and-forget vs await); rewrite algorithms; touch test files.

---

# JS / TS / JSX / TSX rules

**JS-DEAD-1** partially used named import → drop only the unused bindings. **JS-DEAD-2** import immediately re-exported → Notes only (barrel pattern may be intentional).
**JS-NAMING-1** handler param `e`/`evt` → `clickEvent`/`submitEvent` only when used in body and type is ambiguous (`e` is widely accepted). **JS-NAMING-2** un-awaited promise stored in a plain name → suffix `Promise` (`const userPromise = fetchUser(id)`).
**JS-SIMPLIFY-1** `arr && arr.length > 0 && arr[0].x` → `arr?.[0]?.x`. **JS-SIMPLIFY-2** `value || default` where value may be `0`/`false`/`""` → `??`. **JS-SIMPLIFY-3** `.filter().map()` → `.reduce()`/`.flatMap()` only if clearly more readable. **JS-SIMPLIFY-4** `{ return c ? a : b; }` arrow → concise body.
**JS-MODERN-1** `arguments` → `...args`. **JS-MODERN-2** `+` concatenation with variables → template literal. **JS-MODERN-3** `for...in` over an array → `for...of`/`.forEach`.
**REACT-NAMING-1** `useState` setter not `set<Name>` → rename (`[open, toggle]` → `[isOpen, setIsOpen]`). **REACT-SIMPLIFY-1** inline object/array JSX prop → flag as `useMemo` candidate, preview only. **REACT-MODERN-1** class component without hook-incompatible lifecycles → Notes only (major rewrite). **REACT-MODERN-2** `React.createElement` → JSX.

---

# CSS / Sass rules

**CSS-DEAD-1** same selector declared twice → merge, keep last-declared on conflicts. **CSS-DEAD-2** property declared twice in one block → drop the first. **CSS-DEAD-3** `0px/0em/0rem/0%` → `0`. **CSS-DEAD-4** `-webkit-/-moz-/-ms-` on long-supported props (`border-radius box-shadow transition transform animation flex` gradients) → remove prefixed lines.
**CSS-NAMING-1** color used more than once or in a component rule → `:root { --color-x }` + `var()`. **CSS-NAMING-2** repeated spacing/size/radius value → custom property.
**CSS-SIMPLIFY-1** selector > 3 segments or `#id` for styling → single class/BEM modifier, only when still unambiguous and not relying on cascade overrides. **CSS-SIMPLIFY-2** 3+ longhands forming a valid shorthand (`margin-*`, `padding-*`, `border-*`, `background-*`, `font-*`, `transition-*`) → shorthand. **CSS-SIMPLIFY-3** `!important` on a component class removable by reordering/specificity → remove; else Notes.
**CSS-MODERN-1** CSS `@import` → Notes only (needs HTML `<link>`/bundler). **CSS-MODERN-2** transition on `width/height/top/left/margin/padding` → flag `transform` candidate, preview only.
**SASS-DEAD-1** unused `$variable` → remove. **SASS-DEAD-2** `@import` → `@use 'module' as name`, namespace references, flag cross-file impact. **SASS-SIMPLIFY-1** nesting > 3 → flatten to BEM at top level. **SASS-SIMPLIFY-2** `@extend .class` → mixin/include or `%placeholder`.