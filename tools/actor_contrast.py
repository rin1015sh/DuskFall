#!/usr/bin/env python3
"""인물 색차 표(2027-01-02, C1): tools/actor_contrast.gd가 찍은 '사람 있는/없는' 두 장의 차이로 몸 자리를 정확히 가려,
몸 평균색과 바로 둘레(3~10도트) 바닥색의 Oklab 거리, 몸 안에서 가장 잘 뜨는 1/4의 거리(밝은 한 면)를 낸다.
판정은 밝은 면으로 한다 — 몸 평균은 밝고 어두운 무늬가 섞인 호랑이·유령처럼 또렷이 보이는 것도 바닥과 같다고 나온다.
쓰기: python3 tools/actor_contrast.py <기록 글> <앞머리> [--min=0.10] [--all]
"""
import sys

import numpy as np
from PIL import Image

from visual_measure import oklab

log, pre = [a for a in sys.argv[1:] if not a.startswith("--")][:2]
opt = dict((a[2:] + "=1").split("=")[:2] for a in sys.argv[1:] if a.startswith("--"))
low = float(opt.get("min", .10))
pages, out = {}, []
for ln in open(log):
    if ln.startswith("AT "):
        _, pg, name, x, y = ln.split()
        pages.setdefault(int(pg), []).append((name, float(x), float(y)))
for pg, figs in pages.items():
    on, off = [oklab(np.array(Image.open("%s_%d_%s.png" % (pre, pg, k)).convert("RGB"))) for k in ("on", "off")]
    diff = np.sqrt(((on - off) ** 2).sum(-1)) > .012
    for name, x, y in figs:
        x0, x1, y0, y1 = max(int(x) - 24, 0), int(x) + 24, max(int(y) - 56, 0), int(y) + 10  # 배율 0.5 = 1칸 16도트
        d = diff[y0:y1, x0:x1]
        if d.sum() < 20:
            continue
        body = on[y0:y1, x0:x1][d]
        ring = off[max(int(y) - 20, 0):int(y) + 10, x0:x1].mean((0, 1))  # 발치 둘레 바닥(같은 재질 칸에만 세우므로 벽이 안 섞인다)
        de = np.sqrt(((body - ring) ** 2).sum(-1))
        out.append((float(np.sqrt(((body.mean(0) - ring) ** 2).sum())), float(np.sort(de)[-len(de) // 4:].mean()), name, float(body.mean(0)[0]), float(ring[0])))
if len(out) < sum(len(f) for f in pages.values()) * .9 or not out:
    print("실패: %s %d명 가운데 %d명만 재었다" % (pre, sum(len(f) for f in pages.values()), len(out)))
    sys.exit(1)
out.sort(key=lambda o: o[1])
bad = [o for o in out if o[1] < low]
print("%s: %d명 · 밝은 면 가운데값 %.3f · %.2f 미만 %d명" % (pre.split("/")[-1], len(out), np.median([o[1] for o in out]), low, len(bad)))
for o in out if "all" in opt else bad:
    print("  밝은 면 %.3f 평균 %.3f  %s  몸 %.2f 바닥 %.2f" % (o[1], o[0], o[2], o[3], o[4]))
sys.exit(1 if bad else 0)
