# Publish Checklist — Video + GitHub Repository

## A. Per-video checklist

- [ ] Screen-recording tutorial → **YouTube only** (long-form; Shorts cut from it).
- [ ] Hook in first **5s** (long) / biggest result in first **2s** (Short).
- [ ] Slate 3D frame baked in: charcoal, gold outer, blue `#2563eb` inner,
      top `TOOLJETHUB.COM` (gold), bottom `Try it FREE — Comment Below` (white).
- [ ] Bottom ~15% **dark and clear**; captions above it; YouTube white
      controls visible on hover.
- [ ] English word-by-word captions; numbers match speech and screen.
- [ ] No still-image Reel; no copyrighted clips/music; rights confirmed.
- [ ] Title states the result; description links the long tutorial / tool page.
- [ ] Cadence: **≥30-minute gap per platform**; blocks **16:00 + 19:00 PKT**.
- [ ] No API keys, tokens, or private data in the video, description, or repo.

## B. GitHub repository — exact description and topics

Use these verbatim when creating the GitHub repository (do not publish until
the owner approves):

**Repository name:** `ai-video-clips-automation`

**Description (exact):**

```
AI video clips automation: turn long tutorials into YouTube Shorts with word-by-word captions, a clip generator workflow, hooks and a publish checklist — free tools, no API keys required.
```

**Topics (exact, 10):**

```
ai-video-clips
youtube-shorts-automation
video-captions
clip-generator
shorts-automation
video-automation
caption-generator
content-automation
youtube-automation
ai-video-generator
```

## C. Pre-publish repository checks

- [ ] `bash tests/verify.sh` passes.
- [ ] Secret scan run; report file + line only, never values; zero hits.
- [ ] README states ToolJet Hub is not affiliated with ToolJet (low-code).
- [ ] LICENSE is MIT (ToolJet Hub); no copyrighted code or clips included.
- [ ] Free tools named generically with a licence caution; none bundled.
- [ ] Owner has approved creating the remote — this checklist alone is not
      approval to publish.
