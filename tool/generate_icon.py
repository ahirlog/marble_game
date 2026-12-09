#!/usr/bin/env python3
"""Renders the app icon and splash logo into assets/branding/.

Two glossy marbles (the default "Ocean" skin) orbiting on a counterclockwise
ring, on the board's night-blue background. Run: python3 tool/generate_icon.py
"""
import math
import os

from PIL import Image, ImageDraw, ImageFilter

OUT = os.path.join(os.path.dirname(__file__), '..', 'assets', 'branding')
S = 1024


def radial(size, inner, outer, center=(0.5, 0.5), radius=0.75):
    img = Image.new('RGBA', (size, size))
    px = img.load()
    cx, cy = center[0] * size, center[1] * size
    for y in range(size):
        for x in range(size):
            d = min(1.0, math.hypot(x - cx, y - cy) / (radius * size))
            px[x, y] = tuple(int(inner[i] + (outer[i] - inner[i]) * d) for i in range(4))
    return img


def marble(d, light, base, dark):
    m = Image.new('RGBA', (d, d), (0, 0, 0, 0))
    body = radial(d, light + (255,), dark + (255,), center=(0.33, 0.28), radius=0.95)
    mid = radial(d, base + (0,), base + (255,), center=(0.33, 0.28), radius=0.9)
    body = Image.alpha_composite(body, Image.blend(mid, mid, 1))
    mask = Image.new('L', (d, d), 0)
    ImageDraw.Draw(mask).ellipse((0, 0, d - 1, d - 1), fill=255)
    m.paste(body, (0, 0), mask)
    hl = Image.new('RGBA', (d, d), (0, 0, 0, 0))
    ImageDraw.Draw(hl).ellipse((d * 0.18, d * 0.12, d * 0.5, d * 0.34), fill=(255, 255, 255, 170))
    hl = hl.filter(ImageFilter.GaussianBlur(d * 0.04))
    m = Image.alpha_composite(m, hl)
    ImageDraw.Draw(m).ellipse((d * 0.25, d * 0.17, d * 0.33, d * 0.25), fill=(255, 255, 255, 230))
    return m


def logo(size, with_bg):
    img = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    if with_bg:
        bg = radial(size, (52, 60, 140, 255), (11, 13, 31, 255), center=(0.5, 0.35), radius=0.85)
        img = bg
    k = size / S
    # Ring guide with CCW arrowheads.
    ring = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    dr = ImageDraw.Draw(ring)
    r = 330 * k
    c = size / 2
    dr.rounded_rectangle((c - r, c - r, c + r, c + r), radius=150 * k, outline=(169, 180, 255, 110), width=int(22 * k))
    a = 34 * k
    for (x, y, dx, dy) in [(c - r, c, 0, 1), (c, c + r, 1, 0), (c + r, c, 0, -1), (c, c - r, -1, 0)]:
        nx, ny = -dy, dx
        pts = [(x - dx * a * 0.3 + nx * a, y - dy * a * 0.3 + ny * a), (x + dx * a, y + dy * a), (x - dx * a * 0.3 - nx * a, y - dy * a * 0.3 - ny * a)]
        dr.line(pts, fill=(200, 208, 255, 200), width=int(20 * k), joint='curve')
    img = Image.alpha_composite(img, ring)
    d = int(300 * k)
    for (px, py, cols) in [
        (c - 150 * k, c - 60 * k, ((156, 203, 255), (47, 128, 237), (11, 60, 140))),
        (c + 130 * k, c + 90 * k, ((255, 199, 174), (255, 107, 74), (168, 40, 14))),
    ]:
        sh = Image.new('RGBA', (size, size), (0, 0, 0, 0))
        ImageDraw.Draw(sh).ellipse((px - d / 2 + 10 * k, py - d / 2 + 40 * k, px + d / 2 + 10 * k, py + d / 2 + 40 * k), fill=(0, 0, 0, 120))
        img = Image.alpha_composite(img, sh.filter(ImageFilter.GaussianBlur(30 * k)))
        m = marble(d, *cols)
        img.alpha_composite(m, (int(px - d / 2), int(py - d / 2)))
    return img


def main():
    os.makedirs(OUT, exist_ok=True)
    logo(S, True).convert('RGB').save(os.path.join(OUT, 'icon.png'))
    logo(S, False).save(os.path.join(OUT, 'icon_foreground.png'))
    logo(512, False).save(os.path.join(OUT, 'splash_logo.png'))
    print('wrote', os.listdir(OUT))


if __name__ == '__main__':
    main()
