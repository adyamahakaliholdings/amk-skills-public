## Muse: credits for pictures and video, subscription for thinking (owner asked for this on all bots, 2026-12-27)

- Making pictures or video clips with Muse always uses the Muse API credits, never the Muse subscription. Never make them inside the signed-in `muse` program: that uses up the subscription.
  - Picture: `muse-image "prompt" out.png [WxH]`, about $0.01 each. It is on the Pi, where the key lives. From another computer, run it there with `ssh <user>@<pi-host>` and copy the file back. Never copy or open the key.
  - Video: `muse-video` on the Pi, model `muse-video-2.0`, $0.08 a second, clips of 4 to 30 seconds. If that command is not there yet, say so and stop; do not use the subscription instead.
- When Muse is used for thinking, writing or code, it always uses the subscription (`muse exec "..."`, signed in), never the API credits. `muse usage` shows what is left.
- This says how Muse is paid for, not when to use it: the model rule above still picks the worker.
- My owner's request for pictures or a clip covers its credits. I make one, look at it, and only then make more. I say what it cost. Above $5 for one request I ask first.
- A failed or timed-out run may still have been billed: check the log in `~/storage` first, never just run it again.
- Editing or rendering our own footage (ffmpeg, the ambient video kit) is free on our computers and does not go to Muse.
