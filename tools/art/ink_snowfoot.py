#!/usr/bin/env python3
"""얼음 바위·얼음 기둥 밑의 '눈 원반'을 도려낸다(2027-01-02 — 사용자: 옅은 외곽선·잔상이 보이면 알아서 고친다).

원반은 눈밭과 같은 색이라 화면 먹선만 빈 고리로 보였다. 몸통 밖으로 삐져나온 밝은 덩이를 투명하게 비우면
윤곽선이 몸통 바로 둘레에 붙는다. 이미 비운 그림은 건너뛴다(밑동이 몸통보다 넓지 않으면).
쓰임: python3 tools/art/ink_snowfoot.py
"""
import json
import os
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ITEMS = [("rock_ice", "snowcap"), ("rock_ice", "pillar"), ("rock_ice", "pillar_frozen")]


def cut(r: np.ndarray) -> int:
    """r = 그림 칸(화소 2×2 = 1도트). 반환 = 비운 도트 수"""
    d = r[::2, ::2]
    on = d[..., 3] > 200
    ys = np.where(on.any(1))[0]
    y0, y1 = ys[0], ys[-1]
    hh = y1 - y0 + 1
    wide = on.sum(1)
    foot = y1 - int(hh * (0.16 if hh > 60 else 0.36))
    body = np.median(wide[y0 + int(hh * 0.25):foot])
    if wide[foot:y1 + 1].max() < body * (1.3 if hh > 60 else 1.2):
        return 0
    lum = d[..., :3] @ np.array([.299, .587, .114])
    open_ = on & (lum > (140 if hh > 60 else 118))
    open_[:foot] = False
    # 밑동 줄마다 왼끝·오른끝 점에서 번져 간다(밝은 눈만 — 어두운 금·그늘에서 멈춘다)
    todo = []
    for y in range(foot, y1 + 1):
        xs = np.where(on[y])[0]
        if len(xs):
            todo += [(y, xs[0]), (y, xs[-1])]
    gone = np.zeros_like(on)
    for y, x in todo:
        gone[y, x] = True
    while todo:
        y, x = todo.pop()
        for v, u in ((y + 1, x), (y - 1, x), (y, x + 1), (y, x - 1)):
            if 0 <= v < on.shape[0] and 0 <= u < on.shape[1] and open_[v, u] and not gone[v, u]:
                gone[v, u] = True
                todo.append((v, u))
    xs = np.where(on[y0 + int(hh * 0.3):foot].any(0))[0]
    a, b = xs[0], xs[-1]
    if hh > 60:  # 기둥: 몸통 폭 안은 밝은 눈만
        gone[:, a:b + 1] &= open_[:, a:b + 1]
    gone |= (np.arange(on.shape[0])[:, None] >= foot) & on & ((np.arange(on.shape[1]) < a - 1) | (np.arange(on.shape[1]) > b + 1))
    # 남은 부스러기: 이웃 넷 가운데 둘이 안 되는 도트를 거듭 지우고, 가장 큰 덩이만 남긴다
    left = on & ~gone
    for _ in range(8):
        p = np.pad(left, 1)
        near = p[:-2, 1:-1].astype(int) + p[2:, 1:-1] + p[1:-1, :-2] + p[1:-1, 2:]
        drop = left & (near < 2)
        drop[:foot - 2] = False
        if not drop.any():
            break
        left &= ~drop
    keep = np.zeros_like(left)  # 몸통 위쪽에서 번져 닿는 것만 남긴다
    keep[:foot] = left[:foot]
    while True:
        p = np.pad(keep, 1)
        grow = left & (p[:-2, 1:-1] | p[2:, 1:-1] | p[1:-1, :-2] | p[1:-1, 2:])
        if not (grow & ~keep).any():
            break
        keep |= grow
    left = keep
    gone = on & ~left
    big = np.repeat(np.repeat(gone, 2, 0), 2, 1)[:r.shape[0], :r.shape[1]]
    shade = r[(r[..., 3] > 0) & (r[..., 3] < 200)]  # 비운 자리는 발밑 그림자로 메운다 — 투명하게 두면 어두운 맵에서 그림자가 빈 고리였다
    r[big] = shade[0] if len(shade) else 0
    return int(gone.sum())


def rim(r: np.ndarray) -> int:
    """눈 바위 밑면에 맞닿아 남은 밝은 눈 줄(먹선 안쪽의 옅은 겹선으로 보인다)을 그림자로 바꾼다. 여러 번 돌려도 같다."""
    d = r[::2, ::2]
    on = d[..., 3] > 200
    lum = d[..., :3] @ np.array([.299, .587, .114])
    ys = np.where(on.any(1))[0]
    foot = ys[0] + int((ys[-1] - ys[0] + 1) * 0.72)
    left = on.copy()
    while True:
        p = np.pad(~left, 1, constant_values=True)
        edge = left & (lum > 90) & (p[2:, 1:-1] | p[1:-1, :-2] | p[1:-1, 2:])
        edge[:foot] = False
        lit = edge & (lum > 130)
        if not lit.any():
            break
        left &= ~edge
    gone = np.repeat(np.repeat(on & ~left, 2, 0), 2, 1)[:r.shape[0], :r.shape[1]]
    shade = r[(r[..., 3] > 0) & (r[..., 3] < 200)]
    r[gone] = shade[0] if len(shade) else 0
    return int((on & ~left).sum())


def main():
    kit = json.load(open(os.path.join(ROOT, "assets/dungeon_kit/kit.json")))["assets"]
    for a, v in ITEMS:
        path = os.path.join(ROOT, "assets/ink_kit/%s.webp" % kit[a]["sheet"])
        im = np.asarray(Image.open(path).convert("RGBA")).copy()
        x, y, w, h = [int(q) for q in kit[a]["variants"][v]["frames"][0][:4]]
        x, y, w, h = x + x % 2, y + y % 2, w - x % 2, h - y % 2  # 도트는 시트의 짝수 줄에 맞아 있다 — 홀수 칸에서 시작하면 반 도트씩 잘린다
        n = cut(im[y:y + h, x:x + w])
        if v == "snowcap":
            n += rim(im[y:y + h, x:x + w])
        print(a, v, "비운 도트", n)
        if n:
            Image.fromarray(im).save(path, lossless=True, exact=True, quality=100)


main()
