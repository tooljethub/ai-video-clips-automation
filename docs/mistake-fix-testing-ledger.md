# Mistake → Fix → Testing Ledger (strict, owner order 2026-12-19)

Owner rule: **every mistake the owner catches and gets fixed must be added
to the rules AND to testing the same day.** A fix is not done until (1) the
fixed file/item is verified, (2) the mistake + fix + test are written here,
in AI-RULES.md and in the working skill, and (3) the pre-publish test gate
below would have caught it. Never claim "fixed" for a live/scheduled copy
until the live/scheduled copy itself is replaced and verified — a fixed
local file is only "ready", not "fixed live".

## Ledger

| # | Mistake (caught by owner) | Fix locked | Test that must catch it before publish |
|---|---|---|---|
| 1 | Videos #1–5 uploaded/scheduled with NO voice (silent, mean −51.7 dB); captions #1–5 missing because no speech track | Piper voice rebuilt #1–5 longs (82–85s) + Shorts, captions.srt/script.md regenerated, low background music added; final files `*-hybrid-music.mp4` / `*-bigcaption-v2safe-music.mp4` | VOICE GATE: ffmpeg volumedetect mean_volume > −22 dB on the FINAL file (after music mix) for every long + Short; listen/sample check; captions.srt exists and matches speech. Silent/quiet = BLOCK, never schedule/upload |
| 2 | Bottom text ("Comment Below", captions) hidden under Facebook Follow/profile overlay | Captions/CTA moved above 78% height; bottom 22% dark empty overlay-safe zone; side margins for icon rail | SAFE-ZONE TEST: frame-grab at caption + CTA moments; no important text below 78% height (Shorts/Reels) or in right icon rail; preview as viewer on FB/IG |
| 3 | Calculator guide too small / not screen-recording-like | Browser bar (tooljethub.com) + animated cursor over inputs→result; guide zoomed full-width | GUIDE TEST: guide segment frame-grab readable at phone size; cursor path visible; inputs and result legible |
| 4 | No background music; owner ordered very normal low music in longs + Shorts/Reels | Own generated pad loop, volume 0.10 under voice, fade in/out, limiter; final file is the `*-music.mp4` version | MUSIC TEST: music present but voice clear; mean_volume still > −22 dB after mix; no copyrighted music; licence/own-generated noted |
| 5 | Long-video captions sat over YouTube control zone; white controls invisible on white bottom strip | Captions above bottom ~15%; bottom strip of video itself DARK so white YouTube controls stay visible on hover | CONTROL-ZONE TEST: bottom 15% dark + clear of captions/graphics; hover controls readable in preview |
| 6 | All 200 thumbnails one style/colour (Sample C) — indistinguishable, templated signal | Every thumbnail unique: palette, layout, style, object position shuffled; neighbours never same; old uniform files deleted | UNIQUENESS TEST: contact-sheet audit; no two share colour/design/layout; adjacent items differ; count unique = total |
| 7 | Thumbnail text repeated full title/tool name, too long | Short 2–4 word curiosity hook related to tool, never full title; verified number once | HOOK TEST: hook ≤4 words, readable at 320px, creates curiosity, number matches verified example |
| 8 | Neon/eye-hurting colours, low contrast, dull old-looking thumbnails | Calm-premium palette, saturation ≤0.70, text contrast ≥3.5:1, accent ≥3.2:1 | CONTRAST TEST: measure text/number contrast; 320px readability; as-viewer click-or-skip audit |
| 9 | Material/natural text styles (wood/fire/water/hair) unreadable, not eye-catching | Material subtle only; clean typography: solid fills, thin outline, highlighted outline colours (yellow/red/white/black) + 3D shade, one soft shadow | TYPOGRAPHY TEST: solid readable fill at 320px; outline highlighted, not garbled; no gradient/material fill over text |
| 10 | Calculator object on every thumbnail, always same side; non-calculator tools misrepresented | Tool-specific object (document, arrows, heart, house, phone, magnifier, shield, chart…), position shuffled (left/right/top/bottom/corner) | OBJECT TEST: object matches tool type; position differs from neighbours; calculator only for calculator tools |
| 11 | One title formula ×200; generic titles; keywords missing | Every title style different; trending keywords naturally in title/tags/description; ranking competitors' title phrases broken up and woven in naturally, never copied whole | TITLE TEST: neighbour titles differ in structure; primary keyword + verified number present; ≤70 chars; tags/description first line carry keywords |
| 12 | Number mismatch: video said +129%, title/thumbnail +179% (#7 Google Ads) | Re-rendered to match verified website default (+179%); old copies deleted only after new live/embedded | NUMBER TEST: video speech = screen = thumbnail = title = tool worked example, checked per item before upload; any mismatch = BLOCK |
| 13 | Count-only completion claimed while packaging not actually applied per video | Per-item verification: thumbnail/title/tags/description/captions/playlist/card/end-screen/pinned/Related checked on the live item, done/remaining counts reported | PER-ITEM TEST: live read-back per video (not totals); report verified vs owed separately; never 100% from summary |
| 14 | Video structure missing: how-to-use, best calculation, AI-recommendation benefit, mid comment/like/share, animated subscribe, i-button + end-screen mention/pointing | Structure locked for every video (see AI-RULES §8/§15); existing gaps reported honestly, re-render in batches only if justified | STRUCTURE TEST: script/scene checklist per video before render; missing element = not ready |
| 15 | Duplicate "Video guide coming soon" box beside filled embed on 39 tool pages | Shared filter strips coming-soon box only when filled embed present; verified 39/39 live | EMBED TEST: exactly one video box per page; filled embed present, coming-soon absent; unfilled pages still show coming-soon |
| 16 | Replacing scheduled/live copies risked duplicates/gaps (Meta upload limit, 0% stalls) | Exactly once per tool per platform; delete old only AFTER new upload succeeds + Planner/live verified; on limit, keep old, wait reset, auto-resume | REPLACEMENT TEST: Planner/live shows exactly 1 per tool before and after; no gap, no duplicate; limit = pause + resume, never force |

## Pre-publish test gate (run on the FINAL file, every item)

1. Voice gate mean_volume > −22 dB (after music); sample-listen.
2. Background music present, low, own/licensed; voice clear over it.
3. Safe zones: Shorts/Reels text above 78%, bottom 22% dark/clear;
   longs captions above bottom 15%, bottom strip dark.
4. Guide readable, browser bar + cursor, inputs→result legible.
5. Numbers match everywhere (speech/screen/thumbnail/title/tool).
6. Thumbnail unique, hook ≤4 words, contrast + 320px readable,
   tool-specific object, shuffled position.
7. Title style differs from neighbours; keywords in title/tags/
   description naturally; competitor phrases broken, never copied.
8. Structure complete (how-to, best calculation, AI benefit, mid
   comment/like/share, animated subscribe, i-button, end screen).
9. Captions present, synced, English; .srt uploaded where supported.
10. Metadata: exact tool URL, chapters, hashtags, playlist, card,
    end screen, pinned comment, Short Related → exact long.
11. Exactly once per tool per platform; replacement deletes old only
    after new verified live/scheduled.
12. Final report: done / live-verified / remaining — local-ready is
    never reported as live-fixed.

## Status note — silent videos #1–5 (2026-12-19)

Fixed LOCAL files ready and voice-verified (mean −14.8 to −16.1 dB).
NOT yet fixed live/scheduled: YouTube longs #1–5 silent copies still
live until rebuilt uploads replace them (embed swap + captions +
Related re-link, delete old after); Facebook/Instagram scheduled
#1–140 replacement blocked by Meta upload limit (0% stall, old copies
kept, no duplicates) — resume after reset, Dec 20 #1–7 first;
Pinterest #1–11 same replacement owed. Report honestly until each
live/scheduled copy is verified replaced.
