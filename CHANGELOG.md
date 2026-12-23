# Changelog

All notable changes to this project are documented here.
Format follows Keep a Changelog; versions follow Semantic Versioning.

## [Unreleased]

### Fixed
- README layout and `tests/verify.sh` listed nine skill folders and three
  docs that do not exist in this repository (verify.sh failed on a clean
  clone); both now match the real files, the two broken doc links are
  removed, every doc and skill is linked from a new "All guides and
  skills" index, `moment-clip-pipeline` gained its missing skill front
  matter, and verify.sh now also checks that every local README link
  points at a real file.

### Added
- `skills/documentary-pipeline` — own-words faceless documentary method:
  scored ideas, sourced research, beat-map script, voiceover, licensed
  assets with credits, code assembly/render, preview approval gate, and a
  free/VPN claims verification rule (no copied third-party skill).
- `skills/documentary-pipeline` — exact skill-file session workflow added
  from The Radio TV's public guide (attributed, own words, no copied text
  or skill ZIP): `run` → pick idea by number → `next` (length + script) →
  voiceover renamed `vo.mp3` → `next` (scene/asset list) → images renamed
  exactly + `assets.zip` → upload both → `start` (engine + render), plus
  the 4–5 parts method for long videos and filename-mismatch debugging.

## [0.1.0] - 2026-12-16

### Added
- Initial public-ready repository: keyword-rich README for AI video clips,
  YouTube Shorts automation, video captions, and clip generator workflows.
- Locked ToolJet Hub video rules: YouTube-only screen-recording tutorials,
  slate 3D frame, dark bottom ~15% control zone, English word-by-word
  captions, hook-first timing, 30-minute platform gap, 16:00 + 19:00 PKT
  publish blocks, no still-image Reels.
- Docs: long-to-Shorts workflow, caption spec, frame spec, publish checklist
  with the exact GitHub description and 10 topics.
- Skills: `clip-selection`, `caption-timing`, `shorts-hook` (`SKILL.md` each).
- Example clip plan JSON with fictional numbers.
- `tests/verify.sh` structure and content checks.
- MIT licence (ToolJet Hub). No copyrighted code/clips, no API keys.

## 2026-12-16
Issue templates (bug/feature/config) and SVG social-preview/demo assets added.
