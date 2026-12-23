---
name: moment-clip-pipeline
description: Find the strongest moments in a long video and turn them into vertical Shorts with face-aware reframing and word-level captions. Use when clipping highlights from long-form video.
---

# Moment Clip Pipeline (original ToolJet skill)

Inspiration note: the *idea* of AI moment detection, face-aware reframing,
word-level captions and an MCP job API was studied from the public
OpenShorts project (mutonby/openshorts, MIT core; its `cloud/` folder is
under a separate commercial license and is never copied or used here).
No OpenShorts code, text, or assets are included in this repository.
This skill is an original ToolJet Hub workflow written from our own
production experience.

## When to use
Turning one long tutorial into exactly one Short per tool per platform,
without duplicates, with verified numbers matching the long video.

## Pipeline
1. **Moment scoring** — score candidate segments on: result shown on
   screen, a concrete number, a mistake/fix, a question answered.
   Reject segments that need outside context to make sense.
2. **Hook first 2 seconds** — biggest verified result first; never a
   number that differs from the tool's worked example.
3. **Face/subject-safe reframe** — keep the guide inset and captions
   inside the 9:16 safe zone; captions above platform buttons,
   bottom strip dark so platform controls stay visible.
4. **Word-level captions** — English only, large bold, checked for
   literal `\n`, cropped headlines, and silent audio (voice + music
   both present, mean level above -22 dB).
5. **Job ledger (MCP-style)** — every clip is a job with states
   `queued -> rendered -> qa-pass -> scheduled -> live -> embedded`,
   one row per tool/platform; a duplicate state blocks scheduling.
6. **Related link** — Short links to its long video; description
   carries the exact registry tool URL.

## QA gate (all must pass)
- Voice audible + background music present; no silent exports.
- Headline fully inside frame, no literal `\n`.
- Numbers identical across long, Short, title, thumbnail, tool page.
- Exactly one Short per tool per platform; ledger checked first.
- English-only public text; no earning/viral guarantees.

## Website use
Each finished Short supports its tool page embed and social post;
the ledger prevents duplicate uploads that waste platform limits.
