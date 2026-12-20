#!/usr/bin/env python3
"""메인 메뉴 그림 굽기(2026-12-20 — 사용자 일러스트 도트 변환).

원본: tools/art/src/title_key_art.png(사용자가 만든 2:3 일러스트, 1024×1536 — 위 칼레단·해시계탑, 폭포로 이어져 아래 닻의 방)
결과(assets/title):
  key_art.png    640×960 도트 그림(띠마다 따로 뽑은 팔레트를 합쳐 Oklab 가장 가까운 색 + 약한 4×4 Bayer 디더 → 밝기 차 작은 잡점만 지움)
  anim_mask.png  같은 크기 움직임 마스크(R 폭포 물줄기 · G 흔들림 세기(잎·풀·덩굴·깃발) · B 물 반짝임) — scenes/ui/title_art.gd 셰이더
  bird.png       새 4프레임 7×5
  logo.png       로고 250×92(DuskFall + 황 혼 낙 하)
  layout.json    화면 크기·내려가는 거리·해·등불·횃불·닻·안개 자리(640 좌표)

  python3 tools/art/make_title_pixel.py [--src <png>] [--out <폴더>] [--sheet <미리보기 png>]
뒤에 godot --headless --path . --import (안 하면 옛 그림이 보인다).
"""
import argparse
import json
import os

import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
W = 640  # 도트 화면 가로(title_art.gd VW)
VH = 360  # 한 화면 세로

# ── Oklab ─────────────────────────────────────────
M1 = np.array([[0.4122214708, 0.5363325363, 0.0514459929], [0.2119034982, 0.6806995451, 0.1073969566], [0.0883024619, 0.2817188376, 0.6299787005]])
M2 = np.array([[0.2104542553, 0.7936177850, -0.0040720468], [1.9779984951, -2.4285922050, 0.4505937099], [0.0259040371, 0.7827717662, -0.8086757660]])


def oklab(rgb):
    c = rgb / 255.0
    lin = np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)
    return np.cbrt(lin @ M1.T) @ M2.T


def from_oklab(lab):
    lin = ((lab @ np.linalg.inv(M2).T) ** 3) @ np.linalg.inv(M1).T
    lin = np.clip(lin, 0, 1)
    return np.where(lin <= 0.0031308, lin * 12.92, 1.055 * lin ** (1 / 2.4) - 0.055) * 255


WV = np.array([1.4, 1.0, 1.0])  # 밝기 축을 더 나눔(명암 계단이 먼저)


def nearest(lab, pal):
    out = np.empty(len(lab), int)
    for s in range(0, len(lab), 60000):
        d = (((lab[s:s + 60000, None, :] - pal[None]) * WV) ** 2).sum(-1)
        out[s:s + 60000] = d.argmin(1)
    return out


def kmeans(samples, k, seed):
    rng = np.random.default_rng(seed)
    c = samples[rng.choice(len(samples), k, replace=False)].copy()
    for _ in range(24):
        lb = nearest(samples, c)
        for i in range(k):
            s = samples[lb == i]
            if len(s):
                c[i] = s.mean(0)
    return c


# ── 그림 ─────────────────────────────────────────
# 띠(원본 비율 0~1)마다 색 수 — 하늘·도시 / 들·폭포 / 동굴은 색이 달라 한 팔레트면 하늘 파랑이 잿빛이 된다
BANDS = [(0.0, 0.24, 28), (0.2, 0.42, 28), (0.38, 0.64, 28), (0.6, 1.0, 32)]
DITHER = 0.026
BAYER = np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]]) / 16.0 - 0.47


def pixelize(src):
    im = Image.open(src).convert("RGB")
    im = im.filter(ImageFilter.UnsharpMask(radius=2, percent=60, threshold=2))
    h = int(round(im.size[1] * W / im.size[0]))
    small = np.asarray(im.resize((W, h), Image.LANCZOS)).astype(np.float64)
    lab = oklab(small.reshape(-1, 3)).reshape(h, W, 3)
    rng = np.random.default_rng(7)
    pals = []
    for i, (a, b, k) in enumerate(BANDS):
        band = lab[int(a * h):int(b * h)].reshape(-1, 3)
        smp = band[rng.choice(len(band), min(len(band), 40000), replace=False)]
        pals.append(kmeans(smp, k, 11 + i))
    pal = np.concatenate(pals)
    bt = np.tile(BAYER, (h // 4 + 1, W // 4 + 1))[:h, :W]
    q = lab.copy()
    q[..., 0] += bt * DITHER
    idx = nearest(q.reshape(-1, 3), pal).reshape(h, W)
    # 잡점 지우기: 같은 색 이웃이 0~1개인 점 중 이웃 다수 색과 밝기 차가 작은 것만 → 가장 흔한 이웃 색(세 번).
    # 바위·잎의 잔모래 같은 잡점은 덩어리로 묶이고, 밝기 차가 큰 가는 선(해시계 바늘·고리·사슬·깃대)은 남는다
    pl = pal[:, 0]
    for limit, dmax in ((0, 0.10), (1, 0.06), (1, 0.06)):
        p = np.pad(idx, 1, mode="edge")
        nb = np.stack([p[1 + dy:1 + dy + h, 1 + dx:1 + dx + W] for dy in (-1, 0, 1) for dx in (-1, 0, 1) if dy or dx])
        cand = (nb == idx[None]).sum(0) <= limit
        sub = nb[:, cand]
        counts = np.zeros((len(pal), sub.shape[1]), int)
        for r in sub:
            counts[r, np.arange(sub.shape[1])] += 1
        mode = counts.argmax(0)
        ok = np.abs(pl[idx[cand]] - pl[mode]) < dmax
        ys, xs = np.nonzero(cand)
        idx[ys[ok], xs[ok]] = mode[ok]
    rgb = from_oklab(pal)[idx].round().clip(0, 255).astype(np.uint8)
    return rgb, lab, len(pal)


# ── 움직임 마스크(원본 좌표로 적고 640으로 줄임) ─────────────
S = W / 1024.0


def poly(h, pts):
    m = Image.new("L", (W, h), 0)
    ImageDraw.Draw(m).polygon([(x * S, y * S) for x, y in pts], fill=255)
    return np.asarray(m) > 0


def close(m, r=1):
    """구멍 메우기(넓혔다 좁힘) — 깃발 속 문장 같은 작은 구멍."""
    def grow(a, inv=False):
        b = a.copy() if not inv else ~a
        o = b.copy()
        for dy in range(-r, r + 1):
            for dx in range(-r, r + 1):
                o |= np.roll(np.roll(b, dy, 0), dx, 1)
        return o if not inv else ~o
    return grow(grow(m), True)


WATERFALL = [(440, 585), (470, 575), (560, 588), (578, 640), (605, 760), (640, 880), (652, 965), (600, 985), (470, 965), (445, 860), (438, 700)]
RIVER = [(285, 572), (330, 566), (425, 586), (475, 606), (475, 645), (430, 634), (340, 604), (285, 592)]
TREE = [(0, 0), (385, 0), (385, 140), (330, 245), (200, 262), (120, 300), (70, 330), (0, 345)]
BUSH_L = [(0, 340), (72, 335), (78, 560), (0, 575)]
# 들풀 띠(성문·성벽 아래 끝과 절벽 바위는 빼고 — 바위가 1도트씩 흔들리면 일렁임으로 보인다)
MEADOW = [(0, 540), (170, 560), (380, 576), (520, 598), (640, 604), (760, 598), (880, 606), (880, 642), (1000, 642), (1024, 636),
          (1024, 700), (900, 700), (800, 662), (700, 650), (600, 650), (475, 648), (420, 660), (300, 664), (200, 700), (0, 720)]
BANNERS = [(358, 1008, 422, 1248), (526, 1068, 582, 1308), (943, 948, 1012, 1218), (876, 985, 936, 1252)]
SEA = [(160, 332), (640, 322), (640, 372), (500, 380), (330, 395), (160, 380)]  # 트인 바다·해 길(항구 지붕은 빼고)
POOL = [(240, 1420), (1024, 1408), (1024, 1505), (240, 1505)]  # 무릎 꿇은 석상 받침 아래부터


def local_std(v, r=2):
    """(2r+1)² 창의 표준 편차 — 매끈한 하늘(작음)과 잎 덩이(큼)를 가른다."""
    k = 2 * r + 1
    def box(a):
        p = np.pad(a, r + 1, mode="edge")
        c = p.cumsum(0).cumsum(1)
        return (c[k:, k:] - c[:-k, k:] - c[k:, :-k] + c[:-k, :-k])[:a.shape[0], :a.shape[1]] / (k * k)
    m = box(v)
    return np.sqrt(np.maximum(box(v * v) - m * m, 0))


def masks(lab):
    """lab = 디더 전 640 그림(Oklab). 금빛 저녁이라 잎·풀·바위 색상이 같아(색상 45~75°) 색으로 못 가른다 → 자리(다각형) + 결(표준 편차)."""
    h = lab.shape[0]
    L, a, b = lab[..., 0], lab[..., 1], lab[..., 2]
    chroma = np.hypot(a, b)
    leafy = close((local_std(L) > 0.035) | (L < 0.42), 1)  # 하늘(매끈·밝음)이 아닌 곳
    yy, xx = np.mgrid[0:h, 0:W].astype(np.float64)
    r = np.zeros((h, W))
    g = np.zeros((h, W))
    bl = np.zeros((h, W))
    # R 폭포: 흰 물(밝고 옅은 색)만
    water = (poly(h, WATERFALL) | poly(h, RIVER)) & (L > 0.66) & (chroma < 0.09)
    r[water] = 1.0
    # G 흔들림: 나무(줄기에서 멀수록 세게)·들풀·덩굴·깃발(위 0 → 아래 1)
    tree = (poly(h, TREE) | poly(h, BUSH_L)) & leafy
    far = np.clip(np.hypot(xx - 20 * S, yy - 430 * S) / (330 * S), 0, 1)
    g[tree] = np.maximum(g[tree], 0.25 + far[tree] * 0.75)
    meadow = poly(h, MEADOW) & ~poly(h, WATERFALL) & ~poly(h, RIVER)
    g[meadow] = np.maximum(g[meadow], 0.7)
    for x0, y0, x1, y1 in BANNERS:
        box = poly(h, [(x0, y0), (x1, y0), (x1, y1), (x0, y1)])
        cloth = close(box & ((a > 0.045) | (L > 0.55)), 1) & box
        t = np.clip((yy - y0 * S) / ((y1 - y0) * S), 0, 1)
        g[cloth] = np.maximum(g[cloth], 0.15 + t[cloth] * 0.85)
    # B 물 반짝임: 바다·웅덩이(밝기는 셰이더가 고름)
    bl[poly(h, SEA) | poly(h, POOL)] = 1.0
    return np.stack([r, g, bl], -1)


def _shift(m, dx, dy):
    o = np.zeros_like(m)
    h, w = m.shape
    o[max(dy, 0):h + min(dy, 0), max(dx, 0):w + min(dx, 0)] = m[max(-dy, 0):h + min(-dy, 0), max(-dx, 0):w + min(-dx, 0)]
    return o


def _hx(c):
    return np.array([int(c[i:i + 2], 16) for i in (1, 3, 5)], np.float64)


def logo():
    """로고 250×92: 'DuskFall' 금빛 계단 글자 + 뒤 반해 테·빛살 + 지평선 + '황 혼 낙 하'(송명체 — OFL)."""
    from PIL import ImageFont
    fp = os.path.join(ROOT, "assets", "fonts", "SongMyung-Regular.ttf")
    lw, lh = 250, 92
    def text_mask(txt, size, y, thr):
        im = Image.new("L", (lw, lh), 0)
        ImageDraw.Draw(im).text((lw / 2, y), txt, font=ImageFont.truetype(fp, size), fill=255, anchor="mm")
        return np.array(im) > thr
    m = text_mask("DuskFall", 46, 46, 110)
    sm = text_mask("황 혼 낙 하", 14, 80, 120)
    rgb = np.zeros((lh, lw, 3))
    al = np.zeros((lh, lw), bool)
    def put(mask, col):
        rgb[mask] = col
        al[mask] = True
    yy, xx = np.mgrid[0:lh, 0:lw].astype(np.float64)
    cx, cy = lw / 2, 50
    rr = np.hypot(xx - cx, yy - cy)
    halo = (np.abs(rr - 30) < 1.2) & (yy < cy)
    rays = (rr > 33) & (rr < 42) & (yy < cy - 2) & ((np.degrees(np.arctan2(cy - yy, xx - cx)) % 15) < 3)
    put(halo | rays, _hx("#a5793a"))
    line = np.zeros_like(m)
    line[cy:cy + 1, 20:lw - 20] = True
    put(line, _hx("#7e5a2c"))
    out = (_shift(m, 1, 0) | _shift(m, -1, 0) | _shift(m, 0, 1) | _shift(m, 0, -1) | _shift(m, 1, 1)) & ~m
    put(out | (_shift(out, 0, 1) & ~m), _hx("#1a1210"))
    ramp = [_hx(c) for c in ("#6e4a22", "#94672c", "#b98a3a", "#d9ac4f", "#efcd74", "#fbe7a6")]
    t = 1 - np.clip((yy - 28) / 34.0, 0, 1)
    bay = np.tile(BAYER + 0.47, (lh // 4 + 1, lw // 4 + 1))[:lh, :lw]
    k = np.clip(np.floor(t * (len(ramp) - 1) + (bay - 0.5) * 0.5 + 0.5), 0, len(ramp) - 1).astype(int)
    put(m, np.array(ramp)[k][m])
    put(m & ~_shift(m, 0, 1), _hx("#fff3c8"))
    put(sm, _hx("#c9b28a"))
    put((_shift(sm, 1, 0) | _shift(sm, 0, 1)) & ~sm, _hx("#1a1210"))
    return Image.fromarray(np.dstack([rgb, al * 255.0]).astype(np.uint8), "RGBA")


def bird_sheet():
    img = Image.new("RGBA", (28, 5), (0, 0, 0, 0))
    shapes = [[(0, 0), (1, 1), (2, 2), (3, 2), (4, 2), (5, 1), (6, 0)], [(0, 2), (1, 1), (2, 2), (3, 2), (4, 2), (5, 1), (6, 2)],
              [(0, 4), (1, 3), (2, 2), (3, 2), (4, 2), (5, 3), (6, 4)], [(0, 2), (1, 2), (2, 2), (3, 2), (4, 2), (5, 2), (6, 2)]]
    for k, sh in enumerate(shapes):
        for x, y in sh:
            img.putpixel((k * 7 + x, y), (74, 58, 66, 255))
    return img


def sc(p):
    return [round(p[0] * S), round(p[1] * S)]


LAYOUT = {
    "sun": sc((512, 318)),  # 지평선 반 해 가운데
    "lantern": sc((893, 366)),  # 석상 등불
    "torches": [sc((481, 1187)), sc((965, 1181)), sc((318, 1228))],
    "anchor": sc((737, 1108)),  # 닻 고리 속 반 해
    "anchor_r": round(118 * S),
    "fall_foot": sc((560, 960)),  # 폭포가 동굴로 떨어지는 곳(물보라)
    "fog": [round(1270 * S), round(1440 * S)],  # 왼쪽 안개 띠 위·아래
    "leaves": [sc((40, 20)), sc((370, 260))],  # 떨어지는 잎 나는 상자
    "birds_y": round(150 * S),
}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--src", default=os.path.join(ROOT, "tools/art/src/title_key_art.png"))
    ap.add_argument("--out", default=os.path.join(ROOT, "assets/title"))
    ap.add_argument("--sheet", default="")
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    rgb, lab, ncol = pixelize(a.src)
    h = rgb.shape[0]
    Image.fromarray(rgb).save(os.path.join(a.out, "key_art.png"))
    m = masks(lab)
    Image.fromarray((m * 255).round().astype(np.uint8)).save(os.path.join(a.out, "anim_mask.png"))
    bird_sheet().save(os.path.join(a.out, "bird.png"))
    logo().save(os.path.join(a.out, "logo.png"))
    lay = dict(LAYOUT, size=[W, h], screen=[W, VH], drop=h - VH)
    with open(os.path.join(a.out, "layout.json"), "w") as f:
        json.dump(lay, f, indent=1)
    if a.sheet:
        prev = Image.fromarray(rgb).convert("RGB")
        over = Image.fromarray((np.clip(m * 255, 0, 255)).astype(np.uint8))
        Image.blend(prev, over, 0.55).save(a.sheet)
    print(f"key_art {W}×{h} · 색 {ncol} · 내려가기 {h - VH}")


if __name__ == "__main__":
    main()
