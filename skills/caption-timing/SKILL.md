---
name: caption-timing
description: Time English word-by-word video captions for YouTube Shorts and tutorials, keeping captions above the dark bottom control zone. Use when captioning clips or checking caption placement.
---

# Caption Timing

## When to use

Captioning a Short or long tutorial, or auditing captions before render.

## Inputs

- English transcript with word/phrase timestamps.
- Clip plan (hook, biggest result, caption lines).
- Frame spec: captions above the bottom ~15%; bottom strip dark.

## Steps

1. Split the transcript into caption cards of 3–6 words, max two lines,
   breaking at natural pauses. Card duration ~0.8–3.0 seconds.
2. Assign each word its spoken timestamp; highlight words one by one in sync
   with speech (word-by-word captions). Never highlight ahead of the voice.
3. Start captions at the first spoken word — in a Short, the biggest result
   is visible and captioned within the first 2 seconds.
4. Verify every number, unit, and name against the audio and the screen.
   Fix the transcript, never invent a figure.
5. Position the caption block above the bottom ~15% of the frame; confirm the
   bottom strip in the export is dark so YouTube's white controls stay
   visible on hover.
6. Preview at phone width (≈360px): if a card cannot be read in its duration,
   split it; if text touches the control zone, move the block up.

## Outputs

- Timed caption cards (start, end, words with highlight times).
- A placement check: start/middle/end frames with a clear, dark bottom zone.

## Checklist

- [ ] English, word-by-word, synced; numbers exact.
- [ ] No caption in the bottom ~15%; bottom strip dark in the export.
- [ ] Readable at 360px wide; no card under 0.8s or over 3s without a split.
