# Caption Spec — English Word-by-Word Video Captions

## Language and style

- **English only** captions, word-by-word highlight synced to speech.
- Bold, high-contrast text with a dark outline or scrim; readable on a phone
  at arm's length without pausing.
- One idea per caption card; prefer 3–6 words per line, maximum two lines.
- Numbers, units, and names must match the spoken words and the on-screen
  result exactly. Never invent a figure in a caption.

## Timing

- Each word highlights as it is spoken (see
  [../skills/caption-timing/SKILL.md](../skills/caption-timing/SKILL.md)).
- No caption card shorter than ~0.8s or longer than ~3s; split long sentences
  at natural pauses.
- Captions start with the hook — in a Short the biggest result is on screen in
  the **first 2 seconds**, captioned from the first word.

## Position — the bottom control zone

- Captions and lower-thirds sit **above the bottom ~15% of the frame**.
- The bottom ~15% strip itself is **dark** (dark scrim/band baked into the
  video), because YouTube's seek bar, time, volume, and fullscreen controls
  are white/light and vanish against a white background even on hover.
- Nothing of ours may cover that zone: no captions, no logos, no "more
  videos" style cards baked into the bottom-right.
- Note: YouTube auto-hides its own control bar when the mouse is still — that
  is YouTube's behaviour. Our rule is that our graphics never cover or wash
  out the controls when they do show.

## Checks before render

- [ ] Every spoken number appears correctly in captions.
- [ ] No caption enters the bottom ~15% zone (check start/middle/end frames).
- [ ] Bottom strip is dark in the exported file.
- [ ] Captions readable at 360px wide preview.
- [ ] No copyrighted lyrics/text; transcript is from your own recording.
