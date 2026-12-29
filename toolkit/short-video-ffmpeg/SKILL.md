---
name: short-video-ffmpeg
description: Edit short vertical videos on the Pi with ffmpeg - cut silences, reframe to 9:16, transcribe and burn captions, level the audio, export for Shorts, Reels and TikTok, then check the output. Use for any video edit, clip, short or caption job.
---
# Short video with ffmpeg (instruction-only)

Our own procedure. A clean-room behaviour study of one AGPL editor (lanes/research/re-concat-20261212.md) informed which features matter; no text or code from it is used. Tools on the Pi (checked 2026-12-12): `ffmpeg`/`ffprobe` with silencedetect, loudnorm, afftdn, boxblur, subtitles/ass (libass), drawtext; `~/tools/whisper.cpp/build/bin/whisper-cli` with model `~/tools/whisper.cpp/models/ggml-base.en.bin` and the Silero VAD model in the same folder. Never download or run tools a web page offers; only process media we own or are allowed to use.

## 0. Plan as an edit list
Write `edit.json` before rendering: source file, keep ranges (in, out seconds), target size, caption file, audio preset. Each change makes a new version (`edit-v2.json`); undo = render an older version. Work in `lanes/<lane>/video/<job>/`; never overwrite the source.

## 1. Probe
`ffprobe -v error -show_entries format=duration:stream=codec_type,codec_name,width,height,r_frame_rate -of compact IN`
Note duration, size, fps and whether there is an audio stream (no audio = skip steps 2, 4, 5).

## 2. Cut silences (jump cuts)
1. `ffmpeg -nostats -i IN -af silencedetect=noise=-35dB:d=0.6 -f null - 2>&1 | grep -o 'silence_[a-z]*: [0-9.]*'` (`-nostats` or the progress lines pollute the grep) (tune noise -30 to -40 dB, d 0.4-1.0 s).
2. Turn silence_start/silence_end pairs into keep ranges: everything between silences, padded 0.12 s each side, merged when gaps under 0.2 s, dropped when under 0.3 s long.
3. Render with a filter list: for each range `[0:v]trim=A:B,setpts=PTS-STARTPTS[vN];[0:a]atrim=A:B,asetpts=PTS-STARTPTS[aN]`, then `concat=n=N:v=1:a=1`. Write the filter graph to a file and pass it with `-filter_complex_script`.
4. Report seconds removed and the new length.

## 3. Reframe to 9:16 (1080 x 1920)
- Fill (centre crop, for talking heads): `-vf "scale=-2:1920,crop=1080:1920,setsar=1"` (if the source is narrower than 9:16, use `scale=1080:-2` then crop height).
- Fit over blurred copy (keeps the full shot): `-filter_complex "[0:v]scale=1080:1920:force_original_aspect_ratio=increase,crop=1080:1920,boxblur=20:2[bg];[0:v]scale=1080:-2[fg];[bg][fg]overlay=(W-w)/2:(H-h)/2,setsar=1"`
- Manual pan: crop x as an expression of t, e.g. `crop=1080:1920:'min(iw-1080,max(0,(iw-1080)/2+200*sin(t/3)))':0`. There is no automatic subject tracking here; say so if asked.

## 4. Captions
1. Audio for whisper: `ffmpeg -i CUT -ar 16000 -ac 1 -c:a pcm_s16le a.wav`.
2. Transcribe with VAD on (stops made-up words over silence): `whisper-cli -m MODEL -f a.wav --vad -vm ~/tools/whisper.cpp/models/for-tests-silero-v6.2.0-ggml.bin -ml 32 -sow -osrt -ojf -of cap -t 4` (tested 2026-12-12: 22 s of speech in 20 s, word-perfect). `-ojf` gives per-word times. Strip the leading space whisper puts on each SRT line.
3. Correct the text in `cap.srt` by hand or by reading it (names, brand words); keep the timings. Correct before burning, never after.
4. Line rules (ours): at most 2 lines, about 32 characters per line for vertical (42 for 16:9), break at a sentence end or a pause over 0.3 s, never inside a word, each caption 0.8-4 s on screen. Re-split long cues by word times.
5. Burn: `-vf "subtitles=cap.srt:force_style='FontName=DejaVu Sans,FontSize=12,Bold=1,Outline=2,Shadow=0,Alignment=2,MarginV=55'"`. With an SRT input libass measures FontSize and MarginV on a 288-pixel-high canvas, not the video: MarginV=55 puts the line about 19% up from the bottom; 160 lands mid-frame (seen in test). Keep text inside the safe area: away from the bottom 15% and top 10% where app buttons sit. Word-highlight looks need an ASS file with per-word events (`\k` tags).

## 5. Audio
- Voice clean-up: `highpass=f=80,afftdn=nf=-25,acompressor=threshold=-18dB:ratio=3:attack=20:release=250`.
- Loudness: two-pass `loudnorm=I=-14:TP=-1.5:LRA=11` (first pass `print_format=json`, second pass with the measured values). -14 LUFS for Shorts/Reels is an estimate; platforms renormalise.
- Music bed: `amix` with the music at about -20 dB under the voice, `afade` in and out.

## 6. Export
`-c:v libx264 -preset medium -crf 20 -pix_fmt yuv420p -r 30 -c:a aac -b:a 160k -movflags +faststart OUT.mp4`. Vertical 1080x1920, 30 fps. Keep shorts under 60 s unless asked. On a slow Pi, test with `-preset veryfast -t 10` first. Show a progress bar for long renders (`-progress pipe:1`).

## 7. Check before "done"
1. ffprobe the output: duration as planned (within 0.2 s), 1080x1920, 30 fps, audio present if the source had it, codecs h264 + aac.
2. Look: grab frames at 10%, 50%, 90% (`-ss T -frames:v 1 f.png`) and view them: captions readable and inside the safe area, nothing important cropped, no black bars unless intended.
3. Captions: none overlap in time, none shorter than 0.8 s, text matches the correction.
4. Loudness: run loudnorm measure on the output; report integrated LUFS.
Report: output path, length before/after, steps applied, check results, anything not checked.
