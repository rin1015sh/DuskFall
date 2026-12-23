"""먹선 화풍 건물 덧붙이(2026-12-23 — scenes/battle/building_dress.gd가 쓰는 한 장 그림): 담쟁이 셋 · 장작더미 · 처마 레이스.

python3 tools/art/make_ink_dress.py → assets/ink_tex/dress.png (256×256도트, 자리는 building_dress.gd ATLAS와 같게)
"""
import os
import numpy as np
from PIL import Image
from make_ink_flora import LEAF, BARK, Pic, pal

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "assets", "ink_tex", "dress.png")


def ivy(w, h, seed, heads):
    """위에서 늘어지고 옆으로 번진 담쟁이: 굵은 줄기 몇 + 잎 뭉치(위 두껍게, 아래로 성기게)."""
    p = Pic(w, h, seed)
    r = p.r
    lp = LEAF["green"]
    for hx in heads:
        ln = h * r.uniform(0.62, 0.95)
        x, a = hx * w, r.normal(0, 0.25)
        for t in range(int(9 + 7 * np.sin(hx * 11 + seed) + r.uniform(0, 5)), int(ln)):  # 머리도 들쭉날쭉(곧은 윗선이 생기지 않게)
            a += r.normal(0, 0.12)
            a *= 0.93
            x = np.clip(x + a, 3, w - 4)
            if r.random() < 0.75:
                p.dot(x, t, BARK[2])
            f = t / ln
            s = (1 - f) ** 0.7 * w * 0.16 + 2.5
            for k in range(9):  # 앞 넷은 어두운 뒷잎, 나머지는 빛 받는 앞잎
                if r.random() < 1.0 - f * 0.45:
                    ox = np.clip(r.normal(0, s * 0.5), -s, s) + np.sin(t * 0.35 + hx * 9) * 1.5
                    lv = 1 if k < 4 else int(round(3.6 - ox / s * 1.1 - f * 0.8 + r.normal(0, 0.8)))
                    p.leaf(x + ox, t + abs(ox) * 0.45 + r.normal(0, 1.6) - (2 if k >= 4 else 0), lv, lp)
    return p.image()


def logs(w, h, seed):
    """장작더미 앞면: 통나무 끝(나이테)을 벌집처럼 쌓음."""
    p = Pic(w, h, seed)
    r = p.r
    cut = pal("#4a2f1e", "#7a5636", "#a27a4e", "#c09a68", "#d6b684")
    p.c[:] = (30, 19, 14)
    p.a[:] = 255
    for j in range(h // 8 + 1):
        for i in range(w // 9 + 2):
            cx = i * 9 + (j % 2) * 4.5 + r.uniform(-0.7, 0.7)
            cy = h - 4 - j * 7.6 + r.uniform(-0.6, 0.6)
            rr = r.uniform(3.6, 4.6)
            tone = r.uniform(-0.6, 0.6)
            for y in range(int(cy - 5), int(cy + 6)):
                for x in range(int(cx - 5), int(cx + 6)):
                    d = np.hypot(x - cx, y - cy)
                    if d < rr:
                        v = 0 if d > rr - 1 else 3 + tone - (1 if int(d * 1.2) % 2 else 0) - (x - cx + y - cy) * 0.12
                        p.dot(x, y, cut[int(np.clip(round(v), 0, 4))])
    ragged = [int(h - 7.6 * (h // 8) + 2 * np.sin(x * 0.7) + (3 if (x // 9) % 3 == 0 else 0)) for x in range(w)]
    for x in range(w):
        p.a[: max(0, ragged[x]), x] = 0
    return p.image()


def lace(w):
    """처마 밑 흰 무늬 띠(8도트 되풀이 × 6줄)."""
    rows = ["########", ".#.##.#.", "#.#..#.#", ".#....#.", "..#..#..", "...##..."]
    im = np.zeros((6, w, 4), np.uint8)
    for y in range(6):
        for x in range(w):
            if rows[y][x % 8] == "#":
                im[y, x] = (*[(226, 214, 184), (206, 192, 160), (184, 170, 140)][min(2, y // 2)], 255)
    return Image.fromarray(im, "RGBA")


def main():
    im = Image.new("RGBA", (256, 256))
    im.paste(ivy(96, 72, 3, (0.12, 0.3, 0.48, 0.62, 0.85)), (0, 0))
    im.paste(ivy(72, 100, 8, (0.25, 0.5, 0.7)), (96, 0))
    im.paste(ivy(80, 56, 11, (0.1, 0.25, 0.4, 0.6, 0.75, 0.9)), (168, 0))
    im.paste(logs(96, 32, 5), (0, 112))
    im.paste(lace(256), (0, 160))
    im.save(OUT)
    print("건물 덧붙이 →", os.path.normpath(OUT))


if __name__ == "__main__":
    main()
