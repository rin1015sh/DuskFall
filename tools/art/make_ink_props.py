"""먹선 화풍 소품(2026-12-23 전면 개편 4단계): 키트 소품 시트를 같은 칸·같은 윤곽으로 다시 칠한다 → assets/ink_kit/<시트>.webp

옛 소품은 나무가 거뭇한 보랏빛 갈색으로 뭉쳐 널·다리·틈이 안 갈렸다. 나무와 돌은 기준서(docs/art/INK_STYLE.md) 색표의
계단으로, 천·쇠·그릇은 색상을 두고 밝기만 계단으로 바꾸고, 왼쪽 위 변은 밝게·오른쪽 아래 변은 그늘지게 세운다.
윤곽(알파)·발 자리·불빛·수정·투명한 그림자는 그대로 — 배치와 막힘이 바뀌지 않는다. 1도트 = 2×2화소.

python3 tools/art/make_ink_props.py
"""
import json
import os
import numpy as np
from PIL import Image
from make_ink_flora import OUT, ROOT, SRC, pal

SHEETS = ["furniture", "interior", "inn", "light", "shrine", "structure", "special", "shop", "smithy", "city_life", "city_public",
          "city", "city_build", "bank", "trap", "wall", "trace", "terrain"]
# 화면이 키트 색을 한 번 더 데우므로(kit_tone) 나무는 재질 색표보다 채도를 낮춰 둔다
WOOD = np.array(pal("#1a130c", "#332619", "#4c3a26", "#665036", "#806747", "#99805a", "#b09972"), float) / 255.0
STONE = np.array(pal("#24241f", "#38382f", "#504f44", "#69675a", "#838071", "#9d9988", "#b7b29f"), float) / 255.0
LUM = np.array([0.299, 0.587, 0.114])
LEAF = np.array([0.88, 1.13, 0.55])  # 풀색(밝기 1로 맞춘 #526a31)
HOLE = 0.045  # 이보다 어두우면 뚫린 속(천막 안·두건 속) — 그대로


def shift(a, dy, dx, fill):
    r = np.full_like(a, fill)
    h, w = a.shape[:2]
    r[max(dy, 0):h + min(dy, 0), max(dx, 0):w + min(dx, 0)] = a[max(-dy, 0):h + min(-dy, 0), max(-dx, 0):w + min(-dx, 0)]
    return r


def soften(c, s):
    """재질을 가릴 때만 쓰는 둘레 3×3 평균 색(얼룩 하나하나가 다른 재질로 갈리지 않게)"""
    t = np.zeros_like(c)
    n = np.zeros(s.shape)
    m = c * s[..., None]
    for dy in (-1, 0, 1):
        for dx in (-1, 0, 1):
            t += shift(m, dy, dx, 0.0)
            n += shift(s.astype(float), dy, dx, 0.0)
    return t / np.maximum(n, 1)[..., None]


def classes(c, s, tags):
    """0 나무 1 돌 2 물든 색(천·쇠·그릇·책 — 색상은 원래대로) 3 그대로(불빛·뚫린 속)"""
    f = soften(c, s)
    r, g, b = f[..., 0], f[..., 1], f[..., 2]
    mx, mn = f.max(-1), f.min(-1)
    d = np.maximum(mx - mn, 1e-6)
    sat = d / np.maximum(mx, 0.01)
    hue = np.where(mx == r, ((g - b) / d) % 6, np.where(mx == g, (b - r) / d + 2, (r - g) / d + 4)) * 60
    k = np.full(mx.shape, 2)
    if "stone" in tags:
        k[(sat < 0.3) & ((hue < 75) | (sat < 0.1))] = 1
    if "cloth" not in tags or "wood" in tags:
        k[(hue > 8) & (hue < 36) & (sat >= 0.24) & (sat < 0.62) & (mx < 0.52)] = 0
    pm, pn = c.max(-1), c.min(-1)
    k[(pm > 0.72) & (pm - pn > 0.5 * pm) & (c[..., 0] >= c[..., 1])] = 3
    k[c @ LUM < HOLE] = 3
    return k


def ink(cells, tags):
    """한 변형의 프레임들(도트 배열 RGBA 0..1)을 함께 칠한다 — 명암 폭은 프레임이 같이 써야 움직일 때 번쩍이지 않는다."""
    solid = [a[..., 3] > 0.9 for a in cells]
    ks = [classes(a[..., :3], s, tags) for a, s in zip(cells, solid)]
    lum = [a[..., :3] @ LUM for a in cells]
    span = {}
    for i in range(3):
        v = np.concatenate([l[s & (k == i)] for l, s, k in zip(lum, solid, ks)])
        if v.size > 5:
            span[i] = tuple(np.percentile(v, [5, 95]))
    out = []
    for a, k, l, s in zip(cells, ks, lum, solid):
        o = a.copy()
        up, lf = ~shift(s, 1, 0, False), ~shift(s, 0, 1, False)
        dn, rt = ~shift(s, -1, 0, False), ~shift(s, 0, -1, False)
        edge = np.where(up | lf, 0.8, 0.0) - np.where(dn | rt, 0.8, 0.0)
        # 안쪽 요철: 위·왼쪽보다 밝아지는 도트는 빛 변, 어두워지는 도트는 그늘 변
        rel = np.clip((l - shift(l, 1, 0, 0.0)) * 5.0, -0.6, 0.8) * (~up) + np.clip((l - shift(l, 0, 1, 0.0)) * 3.0, -0.4, 0.5) * (~lf)
        for i, (lo, hi) in span.items():
            m = s & (k == i)
            if not m.any():
                continue
            if i < 2:  # 나무·돌: 색표 계단. 반은 원래 밝기, 반은 그 소품 안에서의 밝기 — 어두운 가구는 조금 어두운 채로
                ramp = (WOOD, STONE)[i]
                rl = ramp @ LUM
                gain = (1.35, 1.0)[i]
                want = 0.5 * l * gain + 0.5 * (rl[0] + np.clip((l - lo) / max(hi - lo, 0.1), 0, 1) * (rl[(5, 6)[i]] - rl[0]))
                lv = np.interp(want, rl, np.arange(7.0)) + edge * 0.8 + rel * 0.6
                lv = np.clip(np.round(lv), 0, 6).astype(int)
                o[m, :3] = ramp[lv][m]
            else:  # 색상은 두고 밝기만 계단으로
                q = (hi - lo) / 5.0 if hi - lo > 0.1 else 0.02
                want = np.round((l - lo) / q + edge * 0.6 + rel * 0.4) * q + lo
                want = np.clip(want, max(0.03, lo - q), hi + q)
                col = a[..., :3] / np.maximum(l, 0.02)[..., None]
                leaf = (a[..., 1] > a[..., 0] * 1.15) & (a[..., 1] > a[..., 2] * 1.25)  # 형광 풀색은 화풍의 풀(누런 초록) 쪽으로
                col = np.where(leaf[..., None], col * 0.45 + LEAF * 0.55, col)
                o[m, :3] = np.clip(col * want[..., None], 0, 1)[m]
        out.append(o)
    return out


def main():
    kit = json.load(open(os.path.join(ROOT, "assets/dungeon_kit/kit.json")))["assets"]
    jobs = {s: {} for s in SHEETS}
    for aid, e in kit.items():
        for v in e["variants"].values():
            sh = v.get("sheet", e.get("sheet"))
            if sh in jobs and e.get("cat") not in ("icon",):
                jobs[sh].setdefault(tuple(tuple(int(n) for n in f[:4]) for f in v["frames"]), set(e.get("tags", [])))
    for sh, items in jobs.items():
        im = Image.open(os.path.join(SRC, sh + ".webp")).convert("RGBA")
        px = np.asarray(im).astype(float) / 255.0
        res = px.copy()
        done = set()
        for frames, tags in items.items():
            if frames[0] in done:
                continue
            boxes = []
            for x, y, w, h in frames:
                done.add((x, y, w, h))
                boxes.append((y - y % 2, min(y + h + (y + h) % 2, px.shape[0]), x - x % 2, min(x + w + (x + w) % 2, px.shape[1])))
            cells = [px[y0:y1:2, x0:x1:2] for y0, y1, x0, x1 in boxes]
            for (y0, y1, x0, x1), o in zip(boxes, ink(cells, tags)):
                big = np.repeat(np.repeat(o, 2, 0), 2, 1)[:y1 - y0, :x1 - x0]
                keep = px[y0:y1, x0:x1, 3] <= 0.9  # 그림자·투명은 원본
                big = np.where(keep[..., None], px[y0:y1, x0:x1], big)
                big[..., 3] = px[y0:y1, x0:x1, 3]
                res[y0:y1, x0:x1] = big
        Image.fromarray((res * 255 + 0.5).astype(np.uint8), "RGBA").save(os.path.join(OUT, sh + ".webp"), lossless=True, quality=80, method=4, exact=False)
    print("먹선 소품 시트 %d장" % len(jobs))


if __name__ == "__main__":
    main()
