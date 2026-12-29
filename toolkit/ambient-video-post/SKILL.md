---
name: ambient-video-post
description: How to title, describe, tag, thumbnail and upload an ambient music video, based on what the most viewed videos do. Use before posting or planning any video for an ambient music channel.
---
Owner, 2026-12-25: "Base our system around what the winners do."

## What the winners do (187 YouTube search results checked 2026-12-25; 55 had over 1M views)
- Title: one strong name first (Rainforest, Ocean, Calm Mountains), then the kind of music, then the use (sleep, meditation, focus). Parts split by "|" (31 of 55). Middle length 85 characters.
- Length: 36 of 55 are 2 hours or more; 14 are about 1 hour.
- Thumbnail: dark, moody scene with ONE widely spaced word and a tiny second line.
- Description: 1 to 3 sentences on the mood and sounds; uses (meditation, yoga, sleep, study); subscribe link; other videos; credits; 3 hashtags.
- Tags: 15 to 30 plain search phrases (some winners use none).
This is what winners share, not proof of what made them win. Recheck after our own numbers come in.

## Our template
- Title, 100 characters at most: `NAME | Deep ... Meditation Music | Scene name | <goal mark, e.g. 1 Hour> ... for Sleep & Focus`
- Files to copy from: `~/ace-job/post/w/` (v1, v2 title, desc, tags), thumbnail maker `~/ace-job/post/thumb/mk.py`.
- Once there are two videos, link the other one in each description.

## Length: a natural, interesting time, not the same one every video (owner, 2026-12-26)
Owner: "we dont want to release the same timed videos everytime"; "use like fibonacci use like cool math formulas ... it doesnt need to be super rigid rules but more like natural times"; "like the 1 hour 1 second works".
- Pick the goal mark first, then a time near it that has a nice idea behind it. These are ideas, not a fixed list; mix them up and invent more.
  - Fibonacci: 1:12:35 (digits 1 1 2 3 5), 1:23:58 (1 2 3 5 8), 1:09:41 (4,181 seconds), 1:52:45 (6,765 s), 3:02:26 (10,946 s).
  - Golden ratio: 1:37:05 (1.618 hours), 2:37:05 (2.618 hours, the ratio squared).
  - Other famous numbers: 1:41:42 (square root of 2), 2:43:06 (e hours), 3:14:15 (pi).
  - Angel numbers: 1:00:01, 1:11:11, 2:22:22, 3:33:33.
- Check the list below and do not repeat the last video's length. For example, a 1:00:00 file may appear as 1:00:01 in the channel list. Record each new video's length.
- Build picture AND sound to that exact length; the last fade ends on it. Never cut a loop or a note short to hit it.
- YouTube can show a second more or less than the file. Check the time shown while the video is still private, and fix the file before it goes public.
- The title can still say "1 Hour" or "2 Hours". Do not claim the number heals or brings luck.

## Never copy from winners
Health or energy claims (cures, detox, third eye, "removes negative energy"), "432Hz" unless measured, "No AI used". Say how it was made. AI use: Yes. Not made for kids.

## Upload
- Confirm the correct channel. Upload as private first, check, then public only with the owner's yes for that video.
- The browser tool takes 10.4 MB per file: split with `split -b 9m` and use `~/work/bin/chunk-upload.js`. Make still-picture videos at 1 frame a second (150 MB, not 670).
- `winrun` deletes untracked files in its PC folder before each run. Copy results out to `C:\home\<pi-user>\video-keep`.

## Making the picture (added 2026-12-26)
Use the tested kit in `~/ambient-kit` on the Pi: start with its README.md (steps, how to swap the photo, what we learned). It renders on the Windows PC. Run `tests/test_kit.py` after every change; all checks must say ok before a preview goes to the owner.
