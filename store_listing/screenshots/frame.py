"""Puts each raw capture from the real app into a 1080x1920 store frame:
teal background (#0F766E), a short caption, and a simple phone outline.

Only the background, frame and caption are added. The screen itself is the
untouched capture from the app.

Run from the project root after capture.sh:
    python3 store_listing/screenshots/frame.py
Needs Pillow (pip install pillow). Writes store_listing/screenshots/framed/.
"""
import glob
import os
import sys

from PIL import Image, ImageDraw, ImageFont

HERE = os.path.dirname(os.path.abspath(__file__))
RAW = os.path.join(HERE, "raw")
OUT = os.path.join(HERE, "framed")

W, H = 1080, 1920
TEAL = (15, 118, 110)
BEZEL = (24, 28, 27)

# At most 6 words each. Every caption describes a screen the app really has.
CAPTIONS = {
    "01_home": "Know what's safe to spend today",
    "02_explain": "See exactly how it's worked out",
    "03_quick_add": "Add spending in seconds",
    "04_bills": "Bills covered before payday",
    "05_income": "Forecast uneven income calmly",
    "06_insights": "Compare this month with last",
    "07_bad_month": "Bad month? Trim non-essentials",
    "08_your_data": "Your data stays on your phone",
}


def font(size):
    candidates = [
        os.path.join(os.environ.get("FLUTTER_ROOT", ""),
                     "bin/cache/artifacts/material_fonts/Roboto-Bold.ttf"),
        "/usr/share/fonts/truetype/roboto/unhinted/RobotoTTF/Roboto-Bold.ttf",
        "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf",
        "C:/Windows/Fonts/segoeuib.ttf",
        "/System/Library/Fonts/Supplemental/Arial Bold.ttf",
    ]
    for path in candidates:
        if path and os.path.exists(path):
            return ImageFont.truetype(path, size)
    return ImageFont.load_default(size)


def wrap(draw, text, fnt, max_w):
    lines, line = [], ""
    for word in text.split():
        trial = f"{line} {word}".strip()
        if draw.textlength(trial, font=fnt) <= max_w:
            line = trial
        else:
            lines.append(line)
            line = word
    lines.append(line)
    return lines


def frame(src, caption):
    canvas = Image.new("RGB", (W, H), TEAL)
    d = ImageDraw.Draw(canvas)

    fnt = font(76)
    y = 90
    for line in wrap(d, caption, fnt, W - 140):
        tw = d.textlength(line, font=fnt)
        d.text(((W - tw) / 2, y), line, font=fnt, fill="white")
        y += 92

    shot = Image.open(src).convert("RGB")
    top = y + 50
    max_h = H - top + 140  # the phone runs off the bottom edge
    screen_h = max_h - 2 * 22
    screen_w = round(shot.width * screen_h / shot.height)
    if screen_w > W - 220:
        screen_w = W - 220
        screen_h = round(shot.height * screen_w / shot.width)
    shot = shot.resize((screen_w, screen_h), Image.LANCZOS)

    pad, radius = 22, 70
    x0 = (W - screen_w) // 2 - pad
    d.rounded_rectangle([x0, top, x0 + screen_w + 2 * pad,
                         top + screen_h + 2 * pad], radius=radius, fill=BEZEL)
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle(
        [0, 0, screen_w - 1, screen_h - 1], radius=radius - pad, fill=255)
    canvas.paste(shot, (x0 + pad, top + pad), mask)
    return canvas


def main():
    raw = sorted(glob.glob(os.path.join(sys.argv[1] if len(sys.argv) > 1
                                        else RAW, "*.png")))
    if not raw:
        sys.exit("No captures found. Run capture.sh first.")
    os.makedirs(OUT, exist_ok=True)
    for path in raw:
        name = os.path.splitext(os.path.basename(path))[0]
        caption = CAPTIONS.get(name)
        if caption is None:
            print(f"skip {name}: no caption")
            continue
        out = os.path.join(OUT, f"{name}.png")
        frame(path, caption).save(out)
        print(f"wrote {out}")


if __name__ == "__main__":
    main()
