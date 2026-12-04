# Prompts for store graphics

Use these with an image generator for **backgrounds, device frames and
captions only**. Never ask AI to draw app screens: the screens in store
images must be real captures from `screenshots/capture.sh`, and must not show
features PaySwing does not have.

Brand:
- Seed color: teal `#0F766E`. Light tint `#F4FBF9`. Dark `#0E1513`.
- Font: Roboto (Bold for headlines).
- Symbol: a white ring with a single smooth wave inside it ("the swing").
- Mood: calm, reassuring, uncluttered. No coins, no piles of cash, no
  arrows pointing up.

## 1. App icon, 512 x 512

A ready-made icon is in `graphics/icon-512.png`, drawn by
`tool/make_icons.py` to match the launcher icon. Use it as is. If you want
an AI variant, use this prompt and then also update the launcher icon so the
two match.

```text
A flat, minimal app icon, 512x512 pixels, square with no rounded corners
(the store applies its own mask). Solid teal background, hex #0F766E. In the
centre, one simple white symbol: a thick circle outline, and inside it a
single smooth sine wave with rounded ends, gently swinging from lower left
to upper right. The symbol fills about 60% of the canvas. No text, no
letters, no numbers, no gradients, no shadows, no 3D, no extra elements.
High contrast, crisp edges, vector style.
```

## 2. Feature graphic, 1024 x 500

```text
A clean promotional banner, exactly 1024x500 pixels, for a budgeting app
called "PaySwing". Background: solid teal #0F766E with a very soft, subtle
lighter teal wave shape sweeping across the lower third. Left half: the app
name "PaySwing" in large white bold sans-serif (Roboto Bold), and under it
one line in white regular weight: "Know what is safe to spend today". Keep
all text inside the central safe area, at least 80 px from every edge. Right
half: a modern, plain black smartphone mockup, upright and slightly angled,
with an EMPTY, PLAIN LIGHT GRAY SCREEN (#EEEEEE) facing the viewer, so a
real app screenshot can be placed on it later. Flat, calm, minimal. No
other text, no logos, no coins, no charts, no people.
```

Then place `screenshots/raw/01_home.png` on the phone's screen yourself
(for example in Figma, Canva or GIMP), so the screen is the real app.

## 3. Phone screenshots, 8 frames at 1080 x 1920

The easiest path is `screenshots/frame.py`, which builds all 8 frames
without AI. Use this prompt only if you want a fancier frame. It makes an
empty template; then paste each real capture onto the screen and use the
caption for that frame.

```text
A Play Store screenshot template, exactly 1080x1920 pixels, portrait.
Background: solid teal #0F766E with a soft, slightly lighter teal wave curve
behind the phone. Top 20%: empty space reserved for a caption (leave it
blank, no text). Below it: a modern, minimal black smartphone frame, front
view, centred, about 80% of the width, with thin bezels and rounded corners.
The bottom of the phone may run off the bottom edge. The phone's screen must
be EMPTY and solid plain light gray #EEEEEE so a real screenshot can be
placed on it. No text, no icons, no logos, no app UI, no hands, no shadows
beyond a very soft one under the phone.
```

Caption style: white Roboto Bold, about 76 px, centred in the top area, one
or two lines.

| Frame | Real capture to place | Caption (max 6 words) |
|---|---|---|
| 1 | `raw/01_home.png` | Know what's safe to spend today |
| 2 | `raw/02_explain.png` | See exactly how it's worked out |
| 3 | `raw/03_quick_add.png` | Add spending in seconds |
| 4 | `raw/04_bills.png` | Bills covered before payday |
| 5 | `raw/05_income.png` | Forecast uneven income calmly |
| 6 | `raw/06_insights.png` | Compare this month with last |
| 7 | `raw/07_bad_month.png` | Bad month? Trim non-essentials |
| 8 | `raw/08_your_data.png` | Your data stays on your phone |

Before uploading, check each frame:
- The screen is an unedited capture of the real app.
- The caption is 6 words or fewer and matches what the screen shows.
- Nothing in the frame suggests a feature the app does not have (no bank
  sync, no cloud sync, no accounts, no investing).
