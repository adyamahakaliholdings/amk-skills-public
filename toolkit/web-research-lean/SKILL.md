---
name: web-research-lean
description: "Cheap, accurate web research for the team. Use before any web search or page fetch: check local notes first, set a stop rule, fetch with a pointed extraction prompt, record sources so nobody searches twice."
---

# Lean web research

Goal: the fewest searches and tokens that still give a verified answer.

## Before searching
1. Check local first: grep -ril "<keyword>" lanes ideas briefs; read the lane's `sources.md` if it exists. If a dated finding is there and still fresh (prices: under 30 days; rules: under 6 months), use it and say so.
2. Write the question as a short list of exact facts needed (figure, unit, date, place). This is the stop rule: when every item is answered or marked "not found", stop.
3. Budget: about 3 searches per fact and 6 page fetches per job unless the task says more. At the budget, report what is missing instead of widening the search.

## Searching
- Run independent searches in the same turn, in parallel.
- Make each query specific: exact phrases, the year, the unit, and the official body or site name. Use a domain filter when the tool offers one. Do not repeat a query with synonyms; change the angle instead (official source, then trade press, then a forum).
- Prefer primary sources (agency, regulator, company filing, price index) over blogs that copy them. A copied claim is one source, not two.
- Read result titles and snippets first; fetch only the one or two pages likely to hold the fact.

## Fetching (cheapest first)
1. Known page, specific fact: `bin/pagetext URL --grep 'word|word' -C 1`. It strips menus and scripts, prints only matching lines, and caches 24 h. A page of 12 KB came down to 3 lines. Add `--max N` to cap output. Public web only (it refuses local and private addresses).
2. Page you need to understand, not just grep: `bin/pagetext URL --max 4000`, then a second call with another `--grep` if something is missing. Do not print a whole long page.
3. WebFetch with a pointed prompt: "Return only: <the facts>, with exact figure, unit, date, and the sentence it comes from. If absent, say absent." Use it for PDFs, odd formats and pages pagetext cannot read. In a main session with subagents, hand the fetch to the `web-fetch` agent with the same pointed question so the raw page never enters the conversation.
4. The sandboxed browser, only when the page needs rendering or the above are blocked. It saves files: read them with `bin/pagetext --file saved.html --grep ...`, never whole.
- Do not open the same URL twice in a job (pagetext and WebFetch cache); do not fetch large PDFs unless the answer is only there, then ask for specific pages or sections.
- On a CAPTCHA, block or login wall: stop that site, note "not checked", move on. No retry loops.

## Recording
- Append one line per useful source to `lanes/<lane>/sources.md`: date | URL | the fact | verified or estimate. This is the cache that saves the next run.
- Report compactly: claim, figure, unit, source URL, date, verified or estimate. No restating the task, no long quotes.

## Escalating
- Ask Grok or Gemini only to check a claim that decides money, and send one batched post with the claims, not the raw research.
