"""Draws the PaySwing icon (a ring with a swinging wave, white on teal) and
writes the legacy Android launcher PNGs and the 512x512 Play Store icon.

Run from the project root:  python3 tool/make_icons.py
"""
import math
from PIL import Image, ImageDraw

TEAL = (15, 118, 110, 255)
WHITE = (255, 255, 255, 255)


def draw_icon(size, round_mask=False, full_bleed=True):
    s = 4  # supersampling
    n = size * s
    img = Image.new("RGBA", (n, n), (0, 0, 0, 0))
    d = ImageDraw.Draw(img)
    if round_mask:
        d.ellipse([0, 0, n - 1, n - 1], fill=TEAL)
    elif full_bleed:
        d.rectangle([0, 0, n, n], fill=TEAL)
    else:
        r = int(n * 0.22)
        d.rounded_rectangle([0, 0, n - 1, n - 1], radius=r, fill=TEAL)

    cx = cy = n / 2
    ring_r = n * 0.30
    ring_w = n * 0.055
    d.ellipse([cx - ring_r, cy - ring_r, cx + ring_r, cy + ring_r],
              outline=WHITE, width=int(ring_w))

    # The swing: one smooth wave across the ring, ends rounded.
    pts = []
    w = ring_r * 1.30
    amp = ring_r * 0.30
    for i in range(121):
        t = i / 120
        x = cx - w / 2 + w * t
        y = cy + amp * math.sin(t * 2 * math.pi + math.pi) * (0.6 + 0.4 * t)
        pts.append((x, y))
    # Stamp discs densely along the path: a clean round stroke with no
    # jagged joins (PIL's wide polylines fray on tight curves).
    lw = n * 0.07
    r = lw / 2
    for i in range(len(pts) - 1):
        (x0, y0), (x1, y1) = pts[i], pts[i + 1]
        steps = max(1, int(math.hypot(x1 - x0, y1 - y0) / 2))
        for k in range(steps + 1):
            x = x0 + (x1 - x0) * k / steps
            y = y0 + (y1 - y0) * k / steps
            d.ellipse([x - r, y - r, x + r, y + r], fill=WHITE)
    return img.resize((size, size), Image.LANCZOS)


densities = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
for name, px in densities.items():
    base = f"android/app/src/main/res/mipmap-{name}"
    draw_icon(px, full_bleed=False).save(f"{base}/ic_launcher.png")
    draw_icon(px, round_mask=True).save(f"{base}/ic_launcher_round.png")

# Play Store: 512x512, full square (Play applies its own mask).
draw_icon(512, full_bleed=True).convert("RGB").save("store_listing/graphics/icon-512.png")
print("icons written")
