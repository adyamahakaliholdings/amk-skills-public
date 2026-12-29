---
name: money-invariants
description: Write and run invariant checks for money logic (a game's cash and passes, an app's pricing). Use before and after any change to code that handles prices, cash, passes, rewards, discounts or fees.
---
# Money invariants (our own, local only, no install, no outward action)

Why: money bugs are silent. A check that never failed proves nothing.

## Steps
1. Find the money code (grep price, cash, pass, reward, fee, discount). Name each unit, e.g. `my-game/DailyRewardStreak`, `pricing-app/pricing`.
2. Write the invariants in `lanes/invariants/<unit>.md`, one per line: ID, plain rule that must ALWAYS hold, the file and function it guards. Examples: cash never negative; a pass is granted once per purchase; reward multiplier never above its cap; price shown equals price charged; a discount never makes a price below cost; every figure is integer cents or Robux, never float.
3. Turn each rule into a test beside the code (assert style, no network, no real accounts, no real customer data).
4. Plant a bug: for every check, change the code on a scratch copy so the rule breaks (off-by-one, drop the cap, double grant). The check MUST fail. A check that still passes is wrong: fix it. Record `planted: yes, failed as expected, date` per check.
5. Stale marker: record the sha256 of each guarded function's source in `lanes/invariants/<unit>.hashes`. When the hash differs, the check is STALE: rerun step 4 for it, then update the hash. Report stale checks as not proven.
6. Run all checks before a release or deploy. Any FAIL or STALE blocks it. Unproven means unsafe for money.

## Rules
- Local files only. Never touch live stores, payments or Stripe; test data only.
- Every figure marked `estimate` or `verified (source, date)`.
- Risky code still needs the 3-line plan and `~/agent/gate.py`.

## Known failures
- 2026-12-15 HW7 first draft said wait <= 1 day always; on clock skew the code rightly waits longer. Write range rules for the normal case only, test skew separately.
- A planted bug can "fail" by crashing the loader; check the FAIL text names the rule, not an error.

## Tested
2026-12-15 Builder, local only. Runner: `python3 -I lanes/invariants/tools/invariants.py check|plant|hash`.
- my-game-streak: 8 checks (HW1-8) + module's 8 asserts pass; 8/8 planted bugs failed as expected. Luau run as Lua 5.1 via tools/luau2lua.py (no luau binary, nothing installed).
- pricing-app-pricing: prices live only in ~/kp-work/site and live HTML + one Stripe link; 7 checks (KP1-7) pass; 7/7 planted bugs failed as expected.
- Stale marker: changed `claim` hash made 5 guarding checks STALE; restored, OK.
- Not proven: Stripe link charge vs $990/$490 shown; cross-server double claim (DataStore code not written).
