# AI Video Clips Automation — YouTube Shorts Automation, Video Captions & Clip Generator

**AI video clips automation** for turning one long tutorial into publish-ready
**YouTube Shorts**, captioned clips, and social video — with a repeatable
**clip generator** workflow, English **word-by-word video captions**, strong
hooks, and a publish checklist. Built for [ToolJet Hub](https://tooljethub.com)
(200+ free calculators) and shared free under MIT.

> ToolJet Hub (tooljethub.com) is **not affiliated with ToolJet**, the low-code
> platform. This repository contains original workflow documentation, skills,
> and examples only — no copyrighted code, no copyrighted clips, and no API keys.

## What this is

- **AI video clips / clip generator workflow** — select the best moments from a
  long screen-recording tutorial and plan Shorts before you render anything.
- **YouTube Shorts automation** — hook rules, timing, captions, frame, and a
  publish checklist so every Short looks like part of one series.
- **Video captions automation** — English word-by-word caption timing that stays
  readable and never covers platform controls.
- **Agent skills** — reusable `SKILL.md` playbooks for clip selection, caption
  timing, and Shorts hooks, usable by AI agents or humans.
- **Scope first: one video or full channel?** — [skills/video-or-channel-scope](skills/video-or-channel-scope/SKILL.md): detect the user's language, show two options (A one video / B full channel SEO/AEO/GEO) with a recommendation, user selects the video title, then work starts.

## Locked video rules (ToolJet Hub)

These rules are the default profile in this repo. Adapt them in your fork, but
keep one consistent profile per channel:

1. **Screen-recording tutorials go to YouTube only** (long-form + Shorts cut
   from them). Other platforms get their own native posts/reels.
2. **Slate 3D frame** on every tutorial video: dark charcoal slate border,
   raised/bevelled edge with a strong drop shadow, **gold outer edge**, **blue
   `#2563eb` inner edge**, black control bar kept. Fixed bold 3D text, never
   scrolling: top strip `TOOLJETHUB.COM` (gold), bottom strip
   `Try it FREE — Comment Below` (white). See [docs/frame-spec.md](docs/frame-spec.md).
3. **Bottom ~15% stays dark and clear.** Captions and lower-thirds sit *above*
   the bottom ~15% of the frame, and that bottom strip itself is dark, so
   YouTube's white seek bar, time, volume, and fullscreen controls stay visible
   on hover instead of vanishing against a white background.
4. **English word-by-word captions**, timed to speech. See
   [docs/caption-spec.md](docs/caption-spec.md).
5. **Hook first:** the hook lands in the **first 5 seconds** of a long video;
   in a Short, the **biggest result shows in the first 2 seconds**.
6. **Publishing cadence:** at least a **30-minute gap per platform** between
   posts; preferred blocks **16:00 and 19:00 PKT** (Asia/Karachi).
7. **No still-image Reels.** Motion or screen recording only.
8. **No talking-avatar dependency.** (HeyGen was evaluated and cancelled for
   this workflow; it is not required or bundled.)

## Workflow at a glance

```
Long tutorial (YouTube)
  -> transcript + timestamps
  -> clip selection (skills/clip-selection)
  -> hook rewrite (skills/shorts-hook)
  -> word-by-word captions (skills/caption-timing)
  -> slate 3D frame + dark bottom strip (docs/frame-spec.md)
  -> render with a free editor/encoder you choose
  -> publish checklist (docs/publish-checklist.md)
```

Full detail: [docs/workflow-long-to-shorts.md](docs/workflow-long-to-shorts.md).

## Repository layout

```
README.md                  this file
LICENSE                    MIT (ToolJet Hub)
CHANGELOG.md               release notes
CONTRIBUTING.md            how to contribute
docs/
  workflow-long-to-shorts.md
  caption-spec.md
  frame-spec.md
  publish-checklist.md     incl. exact GitHub description + topics
  compatibility-and-growth.md
  mistake-fix-testing-ledger.md
  gsc-long-tail-regex-strict-rule.md
  gsc-filters-competitor-gap-strict-rule.md
  video-34-tricks-channel-seo-aeo-geo-2026-12-20.md
  agent-subagent-division-no-stop-testing-2026-12-20.md
  nonstop-testing-loop-user-language-2026-12-20.md
skills/
  clip-selection/SKILL.md
  caption-timing/SKILL.md
  shorts-hook/SKILL.md
  video-or-channel-scope/SKILL.md
  moment-clip-pipeline/SKILL.md
  documentary-pipeline/SKILL.md
examples/
  clip-plan.example.json   sample clip plan (fictional numbers)
tests/
  verify.sh                structure + content checks (bash)
```

## Quick start

1. Record or pick one long tutorial you own the rights to.
2. Copy `examples/clip-plan.example.json` to `clip-plan.json` and fill in your
   clips: start/end, hook, on-screen result, caption lines.
3. Follow `docs/workflow-long-to-shorts.md` top to bottom.
4. Run the checks before publishing the repo or a video plan:

   ```bash
   bash tests/verify.sh
   ```

## Free tools only — licence caution

This repo names tool *categories* generically (a free video editor, a free
encoder, a free speech-to-text engine, a free caption editor) and bundles none
of them. Before using any specific tool, check its current licence, terms,
output/commercial-use rights, attribution duties, and platform rules yourself —
licences change, and "free to download" is not always "free for commercial
publishing." Never commit API keys, tokens, passwords, or session cookies to
this repo; keep secrets in your platform's secret store or a local `.env` file
that is git-ignored.

## What this repo does not do

- It does not download, repost, or clip other people's videos.
- It does not automate logins, bypass platform limits, or post on your behalf.
- It does not guarantee views, ranking, or income. Hooks and captions improve
  clarity; results remain the platform's and audience's decision.

## All guides and skills

Docs: [workflow](docs/workflow-long-to-shorts.md) ·
[caption spec](docs/caption-spec.md) · [frame spec](docs/frame-spec.md) ·
[publish checklist](docs/publish-checklist.md) ·
[compatibility and growth](docs/compatibility-and-growth.md) ·
[mistake-fix testing ledger](docs/mistake-fix-testing-ledger.md) ·
[GSC long-tail regex rule](docs/gsc-long-tail-regex-strict-rule.md) ·
[GSC filters and competitor-gap rule](docs/gsc-filters-competitor-gap-strict-rule.md) ·
[video 34 tricks + channel SEO/AEO/GEO](docs/video-34-tricks-channel-seo-aeo-geo-2026-12-20.md) ·
[agent/subagent division](docs/agent-subagent-division-no-stop-testing-2026-12-20.md) ·
[nonstop testing loop](docs/nonstop-testing-loop-user-language-2026-12-20.md)

Skills: [clip selection](skills/clip-selection/SKILL.md) ·
[caption timing](skills/caption-timing/SKILL.md) ·
[Shorts hook](skills/shorts-hook/SKILL.md) ·
[video-or-channel scope](skills/video-or-channel-scope/SKILL.md) ·
[moment clip pipeline](skills/moment-clip-pipeline/SKILL.md) ·
[documentary pipeline](skills/documentary-pipeline/SKILL.md)

## Licence

MIT — see [LICENSE](LICENSE). Copyright (c) ToolJet Hub.

## Keywords

ai video clips, youtube shorts automation, video captions, clip generator,
shorts automation, word by word captions, caption generator, video automation,
content automation, tutorial clips, hook writing, publish checklist, youtube seo,
video seo, channel seo audit, answer-first video, question chapters, key moments,
video sitemap, thumbnail ctr, title thumbnail a b test, vidiq score, competitor
title research, engaged views, reels safe zone, pinterest video pin seo, routing chain.

- Video 34 tricks + channel SEO/AEO/GEO: [docs/video-34-tricks-channel-seo-aeo-geo-2026-12-20.md](docs/video-34-tricks-channel-seo-aeo-geo-2026-12-20.md)

## For AI Agents

Read [AI-RULES.md](AI-RULES.md) and [AGENTS.md](AGENTS.md) first — small steps, testing, and final report rules for Muse and every AI.

## Works with Muse, Gemini, Claude & other AI tools

| AI tool | Suitable for | How to use |
|---|---|---|
| **Muse (Meta Muse)** | Full workflow: research, small steps, testing, final report | Point Muse to this repo / `AI-RULES.md`, then give one small task |
| **Google Gemini / Gemini CLI** | Research, drafting, code help, long-context review | Share the repo link or paste `SKILL.md` / `AI-RULES.md` |
| **Claude / Claude Code** | Agent skills, audits, writing, code changes | Copy a skill folder or reference `SKILL.md` in your prompt |
| **ChatGPT / Codex** | Planning, code, article and caption drafting | Give the repo URL + the exact file to follow |
| **Cursor / Windsurf / Muse** | Website & plugin development inside your editor | Open the cloned repo as workspace context |
| **Perplexity** | Source-backed research before you build | Ask it to summarise the repo, then verify live yourself |
| **Specialist tools** | Runway, Kling, Veo, Pika, Luma, CapCut, ElevenLabs, Descript | Use this repo for the plan/checklist, the specialist tool for production |

No lock-in: these are plain Markdown skills, prompts and checklists — any AI that can read files or a URL can follow them. API keys, if a workflow needs one, stay in your own secure storage, never in this repo.

## 60-second quick start

1. Clone or download this repo.
2. Open `AI-RULES.md` first — small steps, verify live, test, then final report.
3. Give your AI one prompt: *"Read AI-RULES.md and README.md, do only step 1, show proof, then stop and report."*
4. Check the output yourself before publishing anything.

Team method: [agent + subagent division, no-stop, testing & final report](docs/agent-subagent-division-no-stop-testing-2026-12-20.md) — Coordinator/Technical/On-page/Off-page/AEO/GEO/Console-&-hosting/Testing agents, each with its own subagents; work never stops before completion; point-by-point testing; final complete report.

Keywords people search for: AI video generator, YouTube Shorts automation, faceless video, text to video, AI captions, thumbnail CTR, viral hooks.

If this saved you time, a ⭐ star helps other builders find it — earned only, never bought or faked. Issues and pull requests welcome.

Testing loop: [nonstop work, testing loop & user-language reporting](docs/nonstop-testing-loop-user-language-2026-12-20.md) — check/fix/check until complete, final report only when complete, owner updates in the user's language (Roman Urdu).

Live example: [ToolJet Hub — 200+ free calculators](https://tooljethub.com)
