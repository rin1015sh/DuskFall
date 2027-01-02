"""새까만 구멍에 속을 그린다(2027-01-02, 시각 리워크 P3): 천막 안·내려가는 뚜껑문·맨홀·우물·벽 구멍의 완전한 검정 면 → 어두운 두세 단.
같은 칸·같은 윤곽·같은 발 자리 — 구멍 안쪽 색만 바뀐다. 다시 돌려도 같다(검정이 안 남아 손댈 것이 없다).

python3 tools/art/ink_hollows.py      build_ink.py의 끝에서 둘째 걸음
"""
import json
import os
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
KIT = os.path.join(ROOT, "assets/dungeon_kit/kit.json")
OUT = os.path.join(ROOT, "assets/ink_kit")
# 에셋 → 속 모양: tent 천막 안(오른쪽 천·바닥 깔개·침구), down 땅에 난 구멍(북쪽 안벽이 보임), out 벽에 난 구멍(문턱이 밝음)
WHAT = {"tent": "tent", "ladder": "down", "manhole": "down", "well": "down", "wall_hole": "out", "wall_breach": "out", "cracked_wall": "out", "security_door": "out"}
TONE = {"tent": ["#1b1511", "#271e17", "#352920"], "down": ["#15120f", "#211b16", "#322920"], "out": ["#15130f", "#1f1b17", "#2b2620"]}
MIN = 24  # 이보다 작은 검은 점(틈·먹선)은 그대로(도트 수)


def rgb(h):
    return np.array([int(h[i:i + 2], 16) for i in (1, 3, 5)], np.uint8)


def regions(m):
    """한 덩어리로 이어진 검은 자리들. 먹선처럼 가는 줄은 가운데가 없어 빠진다"""
    core = m.copy()
    for dy, dx in ((0, 1), (1, 0), (0, -1), (-1, 0)):
        core &= np.pad(m, 1)[1 + dy:m.shape[0] + 1 + dy, 1 + dx:m.shape[1] + 1 + dx]
    seen = np.zeros(m.shape, bool)
    for y, x in zip(*np.where(core)):
        if seen[y, x]:
            continue
        todo, got = [(y, x)], []
        seen[y, x] = True
        while todo:
            a, b = todo.pop()
            got.append((a, b))
            for c, d in ((a + 1, b), (a - 1, b), (a, b + 1), (a, b - 1)):
                if 0 <= c < m.shape[0] and 0 <= d < m.shape[1] and core[c, d] and not seen[c, d]:
                    seen[c, d] = True
                    todo.append((c, d))
        if len(got) >= MIN:
            yield got


def fill(a, kind):
    """a: 도트 배열 RGBA(고쳐 씀)"""
    tone = [rgb(h) for h in TONE[kind]]
    hit = 0
    for got in regions((a[..., 3] > 230) & (a[..., :3].max(-1) < 16)):
        pts = set(got)
        y0, y1 = min(p[0] for p in got), max(p[0] for p in got)
        x0, x1 = min(p[1] for p in got), max(p[1] for p in got)
        h = y1 - y0 + 1
        for y, x in got:
            k = 0
            right = sum((y, x + i) in pts for i in range(1, 6))  # 오른쪽 가장자리까지
            up = sum((y - i, x) in pts for i in range(1, h + 1))
            if kind == "tent":
                k = 2 if right < 3 else 1 if right < 5 or y > y1 - 4 else 0
            elif kind == "down":
                k = 2 if up < max(2, h * 0.22) else 1 if up < h * 0.5 else 0
            else:
                k = 2 if y > y1 - 2 else 1 if y > y1 - 2 - h * 0.2 or right < 2 else 0
            a[y, x, :3] = tone[k]
        if kind == "tent" and x1 - x0 > 14:  # 말아 둔 침구: 어둠 속에 한 덩이
            cx = (x0 + x1) // 2 - 1
            for dy in range(4):
                for dx in range(-5, 6):
                    p = (y1 - 2 - dy, cx + dx)
                    if p in pts and not (abs(dx) == 5 and dy in (0, 3)):
                        a[p][:3] = rgb(["#2b2c20", "#3a3b2a", "#4a4a35", "#3f3f2d"][dy] if dx < 4 else "#5a4a33")
        hit += len(got)
    return hit


def main():
    kit = json.load(open(KIT))["assets"]
    sheets, n = {}, 0
    for aid, kind in WHAT.items():
        for v in kit[aid]["variants"].values() if aid in kit else []:
            sh = v.get("sheet", kit[aid].get("sheet"))
            p = os.path.join(OUT, sh + ".webp")
            if not os.path.exists(p):
                continue
            px = sheets.setdefault(p, np.asarray(Image.open(p).convert("RGBA")).copy())
            for f in v["frames"]:
                x, y, w, h = (int(q) for q in f[:4])
                x, y = x - x % 2, y - y % 2
                c = px[y:y + h, x:x + w]
                a = c[::2, ::2].copy()
                hit = fill(a, kind)
                if hit:
                    n += 1
                    big = np.repeat(np.repeat(a, 2, 0), 2, 1)[:c.shape[0], :c.shape[1]]
                    on = (c[..., 3] > 230) & (big[..., 3] > 230)
                    c[on] = big[on]
    for p, px in sheets.items():
        Image.fromarray(px, "RGBA").save(p, lossless=True, quality=80, method=4, exact=False)
    print("먹선 구멍 속 %d칸" % n)


if __name__ == "__main__":
    main()
