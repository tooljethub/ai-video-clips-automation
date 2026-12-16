# Frame Spec — Slate 3D Video Frame

One identical frame on every tutorial video (YouTube long-form and Shorts cut
from it) so the series is recognisable at a glance.

## Geometry and colours

- **Dark charcoal slate** border around the video.
- **Raised/bevelled edge + strong drop shadow** — a 3D floating effect.
- **Very outer edge: gold.**
- **Inner edge: blue `#2563eb`.**
- **Black control bar kept** at the bottom of the frame.
- **Bottom ~15% of the frame is a dark strip** (see below).

## Fixed text (bold 3D, never scrolling)

- Top strip: `TOOLJETHUB.COM` — gold.
- Bottom strip: `Try it FREE — Comment Below` — white.

Text is fixed for the whole video. No scrolling tickers, no per-clip slogans
in the frame; clip-specific text belongs in captions above the control zone.

## Bottom control zone (critical)

- Captions and lower-thirds stay **above the bottom ~15%**.
- That bottom strip must be **dark**, not merely empty: YouTube's white
  controls (seek bar, time, volume, fullscreen) disappear against a white
  video background even on mouse-hover. A dark strip keeps them visible.
- The branded thumbnail/facade must never be a plain white first frame.

## Applying it

- Bake the frame into the rendered video (intro card + frame), using a free
  editor/encoder you choose — check its licence for commercial publishing.
- Keep the same frame proportions for long-form (16:9) and Shorts (9:16);
  scale the border, do not redesign it per clip.
- Verify on exported frames: gold outer edge, blue `#2563eb` inner edge, top
  and bottom text uncropped, bottom strip dark, captions above the zone.

## Forks

If you adapt this for another channel, change the two text strips and colours
in one place, document the change in your changelog, and keep the dark bottom
control zone — that part is a usability rule, not branding.
