---
name: clip-selection
description: Select publish-ready Shorts clips from a long tutorial transcript and timestamps for AI video clips automation. Use when planning YouTube Shorts from a long screen-recording tutorial.
---

# Clip Selection

## When to use

You have a long tutorial (YouTube) with a transcript and timestamps, and need
a short list of clips worth rendering as Shorts.

## Inputs

- Transcript with timestamps (English), from your own recording.
- List of on-screen results / worked examples with their timestamps.
- Target: one idea per clip; Short length that fits the idea without padding.

## Steps

1. Mark every moment where a result appears on screen, a mistake is fixed, or
   a decision rule is stated. These are candidates.
2. Score each candidate 0–2 on: (a) result visible in first 2 seconds,
   (b) understandable without the previous minute, (c) one clear idea,
   (d) numbers verifiable from the screen. Keep clips scoring ≥6/8.
3. Cut start/end at natural pauses; include the sentence that states the
   result, exclude setup that only repeats the title.
4. Reject: still-image-only segments, duplicates of a stronger clip, clips
   depending on copyrighted material, clips whose numbers cannot be verified.
5. Write each kept clip into the clip plan JSON (see
   `../../examples/clip-plan.example.json`): id, source start/end, hook,
   biggest result, caption lines, call to action.
6. Order clips strongest-first; schedule with a ≥30-minute gap per platform,
   in the 16:00 / 19:00 PKT blocks where possible.

## Outputs

- A clip plan JSON with only verified, self-contained clips.
- A reject list with one-line reasons (so weak clips are not re-picked).

## Checklist

- [ ] Every clip: result in first 2s, one idea, verified numbers.
- [ ] No still-image Reels, no copyrighted clips, no secrets in the plan.
