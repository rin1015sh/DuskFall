#!/usr/bin/env python3
"""도트 화면 수치 재기(docs/art/rework/VISUAL_QA_CHECKLIST.md): 밝기·채도·잡음·외톨이 도트.

쓰기: python3 tools/visual_measure.py <그림…> [--dot=2] [--box=x0,y0,x1,y1]
  --dot  화면 1도트가 몇 화소인가(tools/visual_shots.gd 캡처는 2)
  --box  인물 상자(화소) — 몸 가운데와 둘레의 밝기 차·색차 ΔE(Oklab)도 낸다. 상자 하나, 그림 하나씩.
외톨이% = 위아래왼오른쪽 네 이웃 모두와 밝기가 0.05 넘게 다른 도트의 비율.
"""
import sys

import numpy as np
from PIL import Image

M1 = np.array([[.4122214708, .5363325363, .0514459929], [.2119034982, .6806995451, .1073969566], [.0883024619, .2817188376, .6299787005]])
M2 = np.array([[.2104542553, .793617785, -.0040720468], [1.9779984951, -2.428592205, .4505937099], [.0259040371, .7827717662, -.808675766]])


def oklab(a):
    c = a[..., :3] / 255.0
    lin = np.where(c <= .04045, c / 12.92, ((c + .055) / 1.055) ** 2.4)
    return np.cbrt(lin @ M1.T) @ M2.T


def box(x, r):
    p = np.pad(np.pad(x, r, mode="edge").cumsum(0).cumsum(1), ((1, 0), (1, 0)))
    k = 2 * r + 1
    return (p[k:, k:] - p[:-k, k:] - p[k:, :-k] + p[:-k, :-k]) / k / k


def main():
    opt = dict(a[2:].split("=") for a in sys.argv[1:] if a.startswith("--"))
    dot = int(opt.get("dot", 2))
    print("그림 | 밝기 가운데 5% 95% | 채도 | 잡음 잔·중·큰 | 외톨이%")
    for p in [a for a in sys.argv[1:] if not a.startswith("--")]:
        full = oklab(np.array(Image.open(p).convert("RGB")))
        lab = full[::dot, ::dot]
        lum = lab[..., 0]
        b1, b2, b3 = box(lum, 1), box(lum, 4), box(lum, 16)
        near = np.minimum.reduce([np.abs(lum - np.roll(lum, s, ax)) for s in (1, -1) for ax in (0, 1)])
        print("%s | %.2f %.2f %.2f | %.3f | %.3f %.3f %.3f | %.1f" % (p.split("/")[-1], np.median(lum), *np.percentile(lum, [5, 95]),
            np.hypot(lab[..., 1], lab[..., 2]).mean(), np.std(lum - b1), np.std(b1 - b2), np.std(b2 - b3), (near > .05).mean() * 100))
        if "box" in opt:
            x0, y0, x1, y1 = map(int, opt["box"].split(","))
            w, h = x1 - x0, y1 - y0
            body = full[y0 + h // 5:y1 - h // 6, x0 + w * 3 // 10:x1 - w * 3 // 10].reshape(-1, 3).mean(0)
            ring = np.zeros(full.shape[:2], bool)
            ring[max(0, y0 - h // 6):y1 + h // 6, max(0, x0 - w // 2):x1 + w // 2] = True
            ring[y0:y1, x0:x1] = False
            around = full[ring].mean(0)
            print("  몸 %.2f 둘레 %.2f 밝기 차 %+.2f 색차 %.3f" % (body[0], around[0], body[0] - around[0], np.linalg.norm(body - around)))


if __name__ == "__main__":
    main()
