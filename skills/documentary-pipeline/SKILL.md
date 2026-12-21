---
name: documentary-pipeline
description: Faceless documentary video from idea to render — research, script, voiceover, licensed assets, code assembly, QA gate.
---
# Documentary Pipeline

Original ToolJet Hub method, written in our own words. Workflow observed
from The Radio TV's public guide, "Documentaries with free skill file"
(https://theradiotv.net/documentaries-with-free-skill-file/, published
2026-12-07) and the owner's shared reel; credit to that source for the
command/file-contract pattern below. No third-party skill file, prompt,
text, or code is copied or bundled — if the original skill ZIP is wanted,
download it from the source page and follow its terms. Use this skill when
a documentary/explainer channel video is made.

## Pipeline (one stage verified before the next)

1. **Ideas** — score 8–10 topics: curiosity hook, twist, Part-2 potential,
   search demand, and whether the topic is already covered. Pick one; park
   the rest. Never copy a competitor's topic, title, or thumbnail whole.
2. **Research** — `facts.md`: every claim with a source link, date, and
   confidence (verified / disputed / unknown). Timeline of dated events.
   Anything without a source does not enter the script.
3. **Script** — beat map: cold open hook (first 5 seconds) → context →
   rising tension → investigation → turning point → resolution → closing
   question. One idea per section, calm narration pace, word count matched
   to target length (~130–150 words per minute). Score 3–5 hook options,
   keep the strongest honest one.
4. **Voiceover** — generate narration with word timestamps. Free neural
   voices or offline TTS are the default; a paid voice is optional with the
   owner's own key. Check pronunciation of names/places before full render.
5. **Assets** — shot list per scene. Images/footage only from sources whose
   licence allows the use (own files, public domain, CC with attribution,
   stock with a valid licence). Keep `credits.json`: file, source, licence,
   attribution text. AI images are labelled as AI where the platform asks.
   Bundle the chosen assets + voiceover in one project folder (zip for
   handoff), named by scene so assembly is mechanical.
6. **Coding render** — assemble with code (FFmpeg/Remotion-style timeline):
   pan/zoom on stills, crossfades, word-synced captions above the bottom
   control zone, music ducked under voice, loudness normalised. Render a
   short preview first (first 30–60 seconds), owner approves style, then
   full render. Never auto-upload.
7. **Packaging + QA** — unique thumbnail (readable at 320px), title/tags/
   description with chapters and sources, English subtitles. QA gate:
   voice audible, numbers/dates match script, no cut text, no overlap,
   credits present, exactly once per platform.

## Exact command workflow (skill-file session)

For a Gemini/Claude-style task session driven by a skill file, keep the
session state machine literal — one command per gate, verify before moving:

1. **Setup** — open the assistant, use its task/execution mode (not plain
   chat) and the strongest model available, upload the skill file, then
   send exactly `run`. The assistant should return about ten researched
   documentary ideas (historical robberies, wartime deception, strange
   true events), each with a short hook.
2. **Pick by number** — reply with the idea number only (e.g. `6`). The
   assistant deep-researches that topic and lists source links; open the
   sources and fact-check before scripting. Unsourced claims never enter
   the script.
3. **Script gate** — send `next`. The assistant asks the target length in
   minutes; answer with a number (start with `1`). It returns a chaptered
   outline plus the full spoken narration text. Expect roughly 1–3 minutes
   per free render; a 5-minute render can take 25–50 minutes.
4. **Voiceover** — paste the spoken script into the TTS studio (the source
   workflow uses Google AI Studio's storyteller voice), preview 2–3 voices,
   generate, download, and rename the file to exactly `vo.mp3` — lowercase,
   no `vo.mp3.mp3`, no `Vo.mp3`. The render code looks for that exact name.
5. **Scene/asset gate** — back in the task session, send `next` again. The
   assistant splits visuals into (a) code-generated graphics it makes
   itself — date/time cards, big animated numbers, typewriter labels,
   highlighter marks — and (b) assets you supply, each with an exact
   filename and either a search keyword (real photo) or a generation
   prompt (AI reconstruction). A 1-minute video typically needs about
   4 images: 2 real + 2 AI-generated. Never pass an AI image off as a real
   archival photo, and check the licence/rights of every downloaded image
   before use (a search result is not a licence).
6. **Package** — rename every image character-for-character as instructed
   (case included), use the largest resolution available, compress the
   images into exactly `assets.zip`, confirm the archive really contains
   them, then upload `assets.zip` **and** `vo.mp3` together. Wait for the
   assistant's per-file verification before continuing.
7. **Render** — send `start`. The assistant installs its rendering engine
   and assembles the video in code (scenes, audio sync, motion graphics,
   music). Typical wait 7–15 minutes; do not refresh or restart mid-render.
   Download the result and watch it end to end twice before publishing.
8. **Long videos = parts** — for a ~10-minute documentary, generate one
   long script, split the spoken text into 4–5 segments, and run steps
   4–7 once per segment (each part gets its own `vo.mp3` + `assets.zip`),
   then stitch the rendered parts in a free editor. Plan parts from day
   one; never force one long free render.

Common failure: almost every mysterious render failure is a filename
mismatch. Check `vo.mp3`, `assets.zip`, and image names character by
character before debugging anything else.

## Free / VPN claims — verify, never assume

- "100% free" claims in reels/posts are marketing until checked. A free
  tier can mean watermark, low resolution, daily credits, or no commercial
  rights. Verify current pricing, limits, and output rights on the tool's
  own site before planning around it.
- A VPN does not make a paid tool free and must never be used to dodge
  regional pricing, limits, or terms — that risks the account. Use tools
  only through official routes available in your country.
- Free defaults that genuinely work: openly licensed images, free/offline
  TTS, FFmpeg rendering, and your own script. Paid upgrades (premium
  voice, stock, AI video) only with owner approval.
- No ranking, views, or monetisation is guaranteed by any skill or tool.
