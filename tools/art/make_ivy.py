"""벽 담쟁이(2026-12-22 다시 — 전: 작은 네모 판을 겹쳐 쌓아 초록 네모로 보였다): 64×64도트 = 가로 2칸, 줄기마다 길이가 다른 늘어진 잎.
왼쪽·오른쪽 반이 서로 다른 모양(각 32도트). 화면 1도트 = 그림 1도트.  python3 tools/art/make_ivy.py → assets/ruin_tex/ivy.png"""
import os
import numpy as np
from PIL import Image

PAL = [(24, 42, 34), (38, 66, 42), (56, 88, 48), (82, 114, 58), (112, 138, 72)]
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "assets", "ruin_tex", "ivy.png")
rng = np.random.default_rng(41)
im = np.zeros((64, 64, 4), np.uint8)


def dot(x, y, v, lo, hi):
    if lo <= x < hi and 0 <= y < 64:
        im[y, x] = (*PAL[max(0, min(4, v))], 255)


for half in (0, 32):
    lo, hi = half, half + 32
    for s in range(7):
        x = half + 5 + s * 3.6 + rng.uniform(-1, 1)
        ln = int(rng.integers(16, 62) * (1.0 - 0.5 * abs(s - 3) / 3))
        ph = rng.uniform(0, 6)
        y = 0
        while y < ln:
            cx = int(round(x + 1.6 * np.sin(y * 0.16 + ph)))
            w = 3 if y < ln * 0.55 else 2 if y < ln * 0.85 else 1
            side = -1 if (y // 3) % 2 else 1
            tone = int(rng.choice([1, 2, 2, 3]))
            dot(cx, y, 0, lo, hi); dot(cx, y + 1, 0, lo, hi)
            for k in range(w):  # 잎 한 장: 위 밝고 아래 어두운 물방울
                for j in range(3):
                    if j == 2 and k == w - 1:
                        continue
                    dot(cx + side * (k + 1), y + j, tone + (1 if j == 0 else 0) - (2 if j == 2 else 0), lo, hi)
            y += int(rng.integers(2, 4))
Image.fromarray(im, "RGBA").save(OUT)
