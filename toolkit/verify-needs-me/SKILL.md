---
name: verify-needs-me
description: Check the four "Needs me" ask-filtering rules in ~/agent/messages_needs.py (3-day expiry with dated deadlines, closing asks whose to-dos are done, plain-chat repeat dedup, hiding asks that repeat an open to-do) with a bounded exhaustive checker. Use before or after changing messages_needs.py, messages_core.needs_him, or the "Needs me" list in messages_api.py.
---

# Verify the "Needs me" rules

## What is covered

File: `~/agent/messages_needs.py` (plus `messages_core.needs_him`, which decides what counts as an ask).

| Rule | Functions checked | Plain-words property | Harm if broken |
|---|---|---|---|
| (a) expiry | `expired`, `dated_deadline`, `_date_at`, `current`, `question_settled` | An ask older than 3 days drops off unless it names a real dated deadline (due/deadline/by/before/until/expires + a date, incl. today, tomorrow, a weekday) that is still ahead or at most 3 days past. Bare "due"/"deadline" never keeps it. | Old asks pile up in "Needs me", or a real upcoming deadline vanishes. |
| (b) to-do numbers | `ITEM`, `item_nums`, `open_ids` | An ask naming to-dos (`item N`, `items A, B and C`, `items A (note), B (note)`, `items A / B`, `For you: #N`, `NEEDS N`) closes once none of them is open. Other numbers (`needs 16.00`, `task #190`, lowercase `needs 44`) are not to-dos. | An ask about a still-open to-do disappears, or a finished one lingers. |
| (c) plain-chat dedup | `_asked_again`, `_ask_words`, `_words_of`, `open_ids` | Two plain chat asks (no `kind`) whose "needs you:" words overlap by at least 3 words and at least 60% of their combined words: only the newer stays. Below that line both stay. Checked for pairs and for three asks in a row. | The same question shows twice. |
| (d) open-todo suppression | `todo_pings`, `repeats_of_todo`, `_open_todos` | A chat ask that names only open to-dos, or whose words contain every word (4+ letters) of an open to-do's title, is hidden from the chat asks, because the to-do already has its own row. "🆕 For you" pings for open to-dos are hidden too. | The same to-do shows twice under "Needs me". |

The displayed list is `messages_api._needs`: `messages_needs.current(...) - messages_needs.todo_pings(...)`.

## Sync record

- `~/agent` HEAD when written: `d058feb313b985a01e1a4f185c16c3e86113f3dd`
- `messages_needs.py` had uncommitted edits at that point (the Dec 23 "needs me" fix), sha256 `f1c96a8bb3d95d462278f964af43c3a8f54451ee1448c0ab99312e46b3224725`
- Check drift: `sha256sum ~/agent/messages_needs.py`. If it differs, the code changed since this check was confirmed; rerun and re-read the covered functions.

## Run it

```
cd ~/agent && timeout 20 venv/bin/python verify_needs_formal.py
```

Optional argument: a path to another copy, e.g. `timeout 20 venv/bin/python verify_needs_formal.py /tmp/copy.py`.
Always keep the `timeout 20`: the Pi is shared and a runaway run must not sit on a core.
A full run takes well under a second. Standard library only, Python 3.13.5, no hypothesis/z3/crosshair installed.
It is bounded exhaustive enumeration: every input in the finite spaces below, on the real functions, with a fixed clock (2026-12-23 12:00 local). It stubs closed.json, the mesh db, the second brain and NEEDS_OWNER.md, and writes nothing live.
Exit 0 = all four hold in their bounds. Exit 1 = at least one counterexample, printed in plain words.

Bounds:
- (a) 2709 inputs: ask ages 0 to 30 days; deadline offsets -40 to +40 days from the ask day; date forms YYYY-MM-DD, M-D, M/D, "Mon D", today, tomorrow, weekday; lead words due/deadline/by/before/until/expires; bare words and invalid dates.
- (b) 348 inputs: 7 to-do phrasings over numbers {44, 47, 56, 60, 83}, 8 non-to-do phrasings, 6 open-to-do sets.
- (c) 4285 inputs: pairs with each side 1..7 words and every shared-word count, plus three-ask sequences over a small grid of sets of up to 4 words.
- (d) 13 inputs: fixed asks against open to-dos {60, 83} with titles from a stub NEEDS_OWNER.md, plain and job kinds.

## Known findings on the code as synced (do not weaken the checks to hide them)

- (a) "due tomorrow" (and "due tonight") on an ask older than 3 days expires even when that day is recent: `DEADLINE`'s `\bdue\b(?! to)` also rejects "due to..." words like "tomorrow"/"tonight".
- (a) "by 12-30", "before 12-30", "until 12-30" (dash dates) are not read as dated deadlines, while "by 12/30" and "due 12-30" are: `_DAY` lists `\d{1,2}/\d{1,2}` but not the dash form.
- (b) "items 44, 47 and 60" (no Oxford comma, no "(note)" after the numbers) reads only {44}: in `ITEM` the comma-list part refuses a number followed by " and", and the "and" part only attaches straight after the first number. If 44 is done but 60 is open, the ask is closed.

Fixing these is a product change for the user to approve. Report them; do not edit `messages_needs.py` from this skill.

## Real bug or checker problem?

1. Reproduce the printed counterexample by calling the named function directly in `cd ~/agent && venv/bin/python`.
2. If the function's result disagrees with the plain-words property above, it is a real bug. Report the counterexample.
3. If the property as written allows the result (for example a phrasing the rule never promised to read), the checker or its generator is wrong. Fix `verify_needs_formal.py`, not the property text, and say what changed.
4. A crash on import usually means the copy under check cannot import `messages_core`/`app_api`; run from `~/agent`.

## Showing the checker can fail

`messages_needs.py.bak-20261223-193109` (the file before the Dec 23 fix) must fail all four rules.
For (c) and (d), which hold now, scratch copies that break them: disable the plain-chat branch in `_asked_again`, or make `repeats_of_todo` return an empty set. Do this only on copies in /tmp.

## Updating the sync record

After a change to `messages_needs.py`, rerun the checker, read the diff of the covered functions, and confirm each rule above still describes the code. Only then update the HEAD and sha256 in this file. If a finding was fixed on purpose, remove it from "Known findings" and note the date.
