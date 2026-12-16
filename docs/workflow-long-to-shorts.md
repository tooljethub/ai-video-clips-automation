# Workflow — Long Tutorial to YouTube Shorts (AI Video Clips Automation)

Turn one long screen-recording tutorial into a set of captioned Shorts without
re-recording. Screen-recording tutorials are published on **YouTube only**;
Shorts are cut from the same recording.

## 0. Before you start

- You own (or are licensed to use) the recording, screen content, voice, and
  any music/images in it. No copyrighted clips.
- Pick free tools by category — editor, encoder, speech-to-text, caption
  editor — and check each tool's current licence and commercial-use terms
  yourself. This repo bundles no tools and no API keys.
- One consistent profile: slate 3D frame ([frame-spec.md](frame-spec.md)),
  English word-by-word captions ([caption-spec.md](caption-spec.md)).

## 1. Publish the long video first

- Hook in the **first 5 seconds**: state the result/problem before any intro.
- Burn in the slate 3D frame; keep the **bottom ~15% dark and clear** so
  YouTube's white controls stay visible.
- Note the exact timestamps of every result, worked example, and "aha" moment
  while you edit — these become Shorts candidates.

## 2. Transcript with timestamps

- Generate an English transcript with word or phrase timestamps using a free
  speech-to-text tool you choose.
- Fix names, numbers, and units by hand. A wrong number in a caption is worse
  than no caption.
- Save the transcript next to the project; never commit private recordings or
  credentials.

## 3. Clip selection

Use [../skills/clip-selection/SKILL.md](../skills/clip-selection/SKILL.md).
For each candidate record in your clip plan (see
[../examples/clip-plan.example.json](../examples/clip-plan.example.json)):

- `start` / `end` in the long video, target length for a Short;
- the single idea the clip teaches (one idea per clip);
- the biggest result, shown in the **first 2 seconds**;
- hook line, caption lines, and the call to action.

Reject clips that need the previous minute to make sense, repeat another clip,
or rely on a still image. **No still-image Reels** — motion/screen only.

## 4. Hook rewrite

Use [../skills/shorts-hook/SKILL.md](../skills/shorts-hook/SKILL.md). Open on
the result, then explain. Example shape (fictional): "This one number tells
you if the ad is profitable — here is how to get it in 20 seconds."

## 5. Captions

Use [../skills/caption-timing/SKILL.md](../skills/caption-timing/SKILL.md)
and [caption-spec.md](caption-spec.md): English, word-by-word highlight,
short lines, positioned **above the bottom ~15%** control zone.

## 6. Frame and render

- Apply the slate 3D frame: dark charcoal, gold outer edge, blue `#2563eb`
  inner edge, top `TOOLJETHUB.COM` (gold), bottom `Try it FREE — Comment Below`
  (white), fixed bold text, never scrolling.
- Confirm the bottom strip is **dark** in the rendered file, not just clear.
- Export a test frame at the start, middle, and end; check captions never sit
  over the control zone and text is never cropped.

## 7. Publish

Follow [publish-checklist.md](publish-checklist.md):

- **30-minute minimum gap per platform** between posts.
- Preferred blocks: **16:00 and 19:00 PKT** (Asia/Karachi).
- Link the Short to the long tutorial; title states the result, not the tool
  name alone.
- No talking-avatar step is required (HeyGen cancelled for this workflow).

## 8. Review

After publishing, record per clip: hook used, length, retention drop point if
available, and one fix for next time. Feed that back into clip selection —
do not promise or expect guaranteed views or income.
