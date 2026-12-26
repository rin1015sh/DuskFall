"""양피지 편지 배경 굽기: python3 tools/art/letter_paper.py → assets/ui/letter/paper.webp(700×860, 위아래 말린 자리 76·64는 늘리지 않는다 — scenes/ui/letter_view.gd)."""
import os
import numpy as np
from PIL import Image
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../assets/ui/letter/paper.webp")
W, H = 700, 860
rng = np.random.default_rng(4)


def noise(w, h, c, seed):
    a = np.random.default_rng(seed).random((h // c + 3, w // c + 3)) * 255
    return np.asarray(Image.fromarray(a.astype("uint8")).resize((w + 2 * c, h + 2 * c), Image.BICUBIC), float)[:h, :w] / 255 - .5


def edge(seed):
    """찢긴 옆선"""
    r = np.random.default_rng(seed); t = np.zeros(H)
    for c, a in ((70, 16), (22, 8), (7, 4)):
        k = np.arange(0, H + c, c); t += np.interp(np.arange(H), k, r.random(len(k))) * a
    return t


n = noise(W, H, 120, 1) * .5 + noise(W, H, 40, 2) * .3 + noise(W, H, 9, 3) * .12 + (rng.random((H, W)) - .5) * .05
y, x = np.mgrid[0:H, 0:W].astype(float)
e = np.minimum(x - (38 + edge(1))[:, None], (W - 38 - edge(5))[:, None] - x)
c = np.array([222, 200, 158.])[None, None] * (1 + n[..., None] * .26)
c = c * (1 - (np.clip(1 - e / 46, 0, 1) ** 1.7)[..., None] * np.array([.38, .50, .62]))  # 그을린 가장자리
c *= 1 - (np.clip(np.abs(y - H / 2) / (H / 2), 0, 1) ** 5 * .28)[..., None]
a = (e > 0) * 255.
a[(y < 10) | (y > H - 12)] = 0


def roll(y0, h):
    """말린 위아래"""
    k = (y - y0) / h; lx = 14 + noise(W, H, 30, 8) * 8; m = (k >= 0) & (k <= 1) & (x > lx) & (x < W - lx)
    sh = .62 + .5 * np.sin(np.clip(k, 0, 1) * np.pi) ** .8 - .22 * np.clip(k, 0, 1)
    cc = np.array([214, 186, 138.]) * (1 + n[..., None] * .3) * sh[..., None]
    cc = cc * (1 - np.clip(1 - np.minimum(x - lx, W - lx - x) / 26, 0, 1)[..., None] * .45)
    c[m] = cc[m]; a[m] = 255
    s = (k > 1) & (k < 1.7) & (a > 0); c[s] *= (1 - (1.7 - k[s]) / .7 * .4)[:, None]
    s = (k < 0) & (k > -.5) & (a > 0); c[s] *= (1 - (k[s] + .5) / .5 * .35)[:, None]


roll(6, 46); roll(H - 54, 46)
os.makedirs(os.path.dirname(OUT), exist_ok=True)
Image.fromarray(np.dstack([np.clip(c, 0, 255), a]).astype("uint8"), "RGBA").save(OUT, quality=86)
