---
name: "youtube-watch"
description: "Use when the user shares a YouTube link or asks what happens in a video. Pulls the transcript and chapters through Chrome and screenshots frames at timestamps to \"watch\" it."
---

# YouTube Watch

WebFetch on youtube.com returns a bot-protection page with only the title and description. The reliable route is Claude in Chrome (the user's real browser, which is signed in and not blocked).

## Steps

1. **Load the browser tools in one ToolSearch call:**
   `select:mcp__claude-in-chrome__tabs_context_mcp,mcp__claude-in-chrome__navigate,mcp__claude-in-chrome__computer,mcp__claude-in-chrome__find,mcp__claude-in-chrome__get_page_text,mcp__claude-in-chrome__javascript_tool,mcp__claude-in-chrome__tabs_close_mcp`
   Read `<private-path>` first if it hasn't been read this session.

2. **Open the video.** `tabs_context_mcp {createIfEmpty:true}`, then `navigate` to the URL (strip the `&t=` so it starts from 0). Press `k` with the `computer` key action to pause. If a pre-roll ad is playing, click Skip when it appears.

3. **Open the transcript.** Use `find` for "Show transcript", `scroll_to` it, then `left_click` it by ref. If no transcript renders, click the "...more" description button first, then retry. Confirm with a 0.5-scale screenshot that the Transcript panel is open on the right.

4. **Read the transcript.** `get_page_text` returns the first 50K characters (roughly the first 40 minutes of a long video) including chapter headers. For the rest, use `javascript_tool`:
   ```js
   const p=document.querySelector('ytd-engagement-panel-section-list-renderer[target-id="PAmodern_transcript_view"]');
   window.__tx=p.innerText; const L=window.__tx.split('\n');
   // chapters: L.filter(l=>/^Chapter \d+/.test(l))
   // index of a timestamp: L.findIndex(l=>l.trim()==='2:14:49')
   const f=a=>a.filter(l=>!/seconds?$|minutes?$|minute, |minutes, /.test(l)&&!/^\d+:\d\d(:\d\d)?$/.test(l)&&l.trim()).join(' ');
   window.__c=f(L.slice(START,END)); window.__c.slice(0,1000)
   ```
   The JS tool returns about 1,000 characters per call, so compress (the filter above drops the duplicate "N seconds" lines) and page with `.slice(0,1000)`, `.slice(1000,2000)`, etc. Pull only the chapters or timestamps the question needs, not the whole video.

5. **Look at frames ("watching").** Seek with JS, then screenshot the player region:
   ```js
   const v=document.querySelector('video'); v.currentTime=SECONDS; v.pause(); await new Promise(r=>setTimeout(r,2500)); v.pause(); v.currentTime
   ```
   Then `computer` action `zoom` on the player region (about `[14,70,1024,640]` at a 1456-wide window, scale 0.6). Sample a handful of timestamps (chapter starts, moments the user pointed at, HUD/UI shots). Describe what is on screen; do not reproduce copyrighted art.

6. **Close the tab** with `tabs_close_mcp` when done.

## Caveats

- Caption and `get_transcript` API fetches from page context fail (empty body / 400); use the rendered transcript panel instead.
- Auto-generated transcripts misspell proper nouns (e.g. "grailing" for grayling); fix obvious ones.
- Report timestamps so the user can jump to them.
- Summarize in Claude's own words; keep any direct quote under 15 words.