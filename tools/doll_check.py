#!/usr/bin/env python3
"""인형 동작 도트 점검(2026-12-04): doll_sheet 시트(--scale=1 --frames=N --dirs=0,2,3,1)에서 칸마다
떠 있는 외톨이 점(orphan), 1도트 구멍(hole — 팔·몸 사이 틈이 깜박이며 '씹혀' 보임), 창 가장자리 잘림(edge)을 찾는다.
대각선으로만 붙은 점(diag)은 칼끝 등 도트 그림에 흔해 --diag일 때만 보인다.

  xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/doll_sheet.tscn -- --out=/tmp/s.png --scale=1 --frames=8 --dirs=0,2,3,1 --anim=idle,walk --weapon=longsword
  python3 tools/doll_check.py /tmp/s.png idle,walk [--frames=8] [--diag]
  8방향(2026-12-13): 시트를 --dirs=0,5,2,7,3,6,1,4로 찍고 --dirs8
문제가 없으면 아무것도 찍지 않고 0으로 끝난다(있으면 1).
"""
import sys
import numpy as np
from PIL import Image

args = [a for a in sys.argv[1:] if not a.startswith("--")]
opts = dict(a[2:].split("=", 1) if "=" in a else (a[2:], "1") for a in sys.argv[1:] if a.startswith("--"))
path, anims = args[0], args[1].split(",")
nf = int(opts.get("frames", 8))
dirs = ["front", "front_right", "right", "back_right", "back", "back_left", "left", "front_left"] if "dirs8" in opts else ["front", "right", "back", "left"]
nd = len(dirs)
im = np.array(Image.open(path).convert("RGB")).astype(int)
H, W, _ = im.shape
cw, ch = W // (nd * nf), H // len(anims)
bg = im[0, 0]
bad = 0
for ai, an in enumerate(anims):
    for d in range(nd):
        for f in range(nf):
            c = im[ai * ch:(ai + 1) * ch, (d * nf + f) * cw:(d * nf + f + 1) * cw]
            m = np.abs(c - bg).sum(axis=2) > 6
            p = np.pad(m, 1)
            n4 = p[:-2, 1:-1].astype(int) + p[2:, 1:-1] + p[1:-1, :-2] + p[1:-1, 2:]
            n8 = n4 + p[:-2, :-2] + p[:-2, 2:] + p[2:, :-2] + p[2:, 2:]
            found = [("orphan", m & (n8 == 0)), ("hole", (~m) & (n4 == 4))]
            if "diag" in opts:
                found.append(("diag", m & (n4 == 0) & (n8 > 0)))
            out = []
            for nm, a in found:
                ys, xs = np.nonzero(a)
                if len(ys):
                    out.append("%s:%s" % (nm, list(zip(xs.tolist(), ys.tolist()))[:6]))
            edge = [s for s, v in [("L", m[:, 0].any()), ("R", m[:, -1].any()), ("T", m[0, :].any()), ("B", m[-1, :].any())] if v]
            if edge:
                out.append("edge:" + "".join(edge))
            if out:
                bad += 1
                print(an, dirs[d], f, " ".join(out))
sys.exit(1 if bad else 0)
