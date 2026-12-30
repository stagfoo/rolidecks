#!/usr/bin/env python3
"""Build Rolidecks' launcher icon from its critter (tk-555b).

assets/icon/rolidecks-critter-sitting-1024.png is the pinned critter, seed
500104, in the shelf's sitting pose, rendered in 3D by stagfoo-design's
`BG=none node tool/shelf-icons.mjs rolidecks` (at 2f4798c). Nothing is redrawn
here; it is only sized. minSdk is 26, so there is no legacy icon to make.

Writes android/.../mipmap-<density>/ic_launcher_foreground.png, the critter
inside the adaptive icon's safe circle, and ic_launcher_monochrome.png, its
silhouette with the white parts cut out, for Android 13's themed icons. The
background is @color/ic_launcher_background.

Usage:  python3 tool/make_critter_icons.py
"""
import pathlib

import numpy as np
from PIL import Image

ROOT = pathlib.Path(__file__).resolve().parent.parent
RES = ROOT / "android/app/src/main/res"
ADAPTIVE = {"mdpi": 108, "hdpi": 162, "xhdpi": 216, "xxhdpi": 324, "xxxhdpi": 432}

critter = Image.open(ROOT / "assets/icon/rolidecks-critter-sitting-1024.png").convert("RGBA")
critter = critter.crop(critter.getbbox())

# Every opaque pixel stays inside the 66dp safe circle of the 108dp canvas, so
# no launcher's mask crops it.
a = np.array(critter)
ys, xs = np.nonzero(a[..., 3] > 24)
h, w = a.shape[:2]
reach = np.hypot(xs - w / 2, ys - h / 2).max()

white = (a[..., :3].min(axis=2) > 200)
mono = np.zeros_like(a)
mono[..., 3] = np.where(white, 0, a[..., 3])
mono = Image.fromarray(mono)

for density, px in ADAPTIVE.items():
    k = px * 33 / 108 * 0.98 / reach
    size = (round(w * k), round(h * k))
    d = RES / f"mipmap-{density}"
    d.mkdir(parents=True, exist_ok=True)
    for name, im in (("foreground", critter), ("monochrome", mono)):
        canvas = Image.new("RGBA", (px, px), (0, 0, 0, 0))
        canvas.alpha_composite(im.resize(size, Image.LANCZOS), ((px - size[0]) // 2, (px - size[1]) // 2))
        canvas.save(d / f"ic_launcher_{name}.png", optimize=True)
print("icons written")
