#!/usr/bin/env python3
"""장면 일러스트 만들기(2026-12-25, 기획서 8-6): 채색 원화 한 장 → 게임용 도트 일러스트 720×480(색 64 이하).

  python3 tools/art/make_illust.py <원화> --id=<plates.json의 id> [--colors=56] [--fixed=#hex,#hex…] [--shot=<같은 맵 캡처 png>]
      [--focus=x,y(원화 비율 0~1, 자를 때 가운데)] [--front(앞 그림 — 초록 #00ff00 배경이나 투명 배경을 비운다, <id>_front.png)] [--out=<폴더, 기본 assets/illust>] [--sheet=<견줘 보기 png>]
결과: <out>/<id>.png(색인 PNG) · <id>.json(원본 해시·매개변수·팔레트 — 원본은 저장소에 넣지 않는다). 같은 입력이면 늘 같은 결과.
차례: 3:2 자르기 → 면 고르기(가장자리를 지키는 중간값) → 한 도트 = 그 칸에서 가장 넓은 면의 색 → 윤곽 1도트 → Oklab 팔레트(고정색 먼저) → 작은 조각 합치기 → 점검.
얼굴·손은 사람이 마지막에 손본다(도구가 정하지 않는다). 뒤에 godot --headless --path . --import, 보기 --plate=<id>.
"""
import argparse
import hashlib
import json
import os

import numpy as np
from PIL import Image, ImageFilter

from make_title_pixel import from_oklab, kmeans, nearest, oklab

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
W, H = 720, 480
SUB = 4  # 한 도트를 4×4 칸으로 보고 가장 넓은 면을 고른다


def crop(im, focus):
    w, h = im.size
    cw, ch = (w, round(w * H / W)) if w * H <= h * W else (round(h * W / H), h)
    x = min(max(round(w * focus[0] - cw / 2), 0), w - cw)
    y = min(max(round(h * focus[1] - ch / 2), 0), h - ch)
    return im.crop((x, y, x + cw, y + ch))


def fake_pixels(im):
    """가짜 도트 의심: 이웃한 두 점의 색이 똑같은 비율(진짜 채색 원화는 낮다)"""
    a = np.asarray(im).astype(int)
    return float((np.abs(np.diff(a, axis=1)).sum(-1) == 0).mean())


def empty(im):
    """앞 그림에서 비울 자리: 투명하거나 초록(#00ff00) 바탕인 도트 — 테두리에 번진 초록까지"""
    v = np.asarray(im.resize((W * SUB, H * SUB), Image.LANCZOS)).astype(int)
    green = (v[..., 1] > 110) & (v[..., 1] > v[..., 0] * 1.35) & (v[..., 1] > v[..., 2] * 1.35)
    b = ((v[..., 3] < 128) | green).reshape(H, SUB, W, SUB).mean((1, 3))
    return b > 0.35


def widest(lab):
    """SUB×SUB 칸마다 '가장 넓은 면'의 색: 평균에서 먼 것을 버리고 남은 다수의 평균(두 번)"""
    b = lab.reshape(H, SUB, W, SUB, 3).transpose(0, 2, 1, 3, 4).reshape(H, W, SUB * SUB, 3)
    d = ((b[:, :, :, None] - b[:, :, None]) ** 2).sum(-1)
    near = d < 0.0016
    lead = near.sum(-1).argmax(-1)
    m = np.take_along_axis(near, lead[:, :, None, None], 2)[:, :, 0, :, None]
    return (b * m).sum(2) / m.sum(2)


def edges(lab):
    """윤곽: 둘레보다 뚜렷이 어두운 가는 골만 1도트로(어두운 쪽을 두 단계 낮춘다)"""
    L = lab[..., 0]
    p = np.pad(L, 2, mode="edge")
    g = lambda dy, dx: p[2 + dy:2 + dy + H, 2 + dx:2 + dx + W]
    line = np.zeros((H, W), bool)
    for dy, dx in ((0, 1), (1, 0), (1, 1), (1, -1)):
        line |= (g(2 * dy, 2 * dx) - L > 0.07) & (g(-2 * dy, -2 * dx) - L > 0.07) & (L <= g(dy, dx)) & (L <= g(-dy, -dx))
    out = lab.copy()
    out[line, 0] = np.maximum(out[line, 0] - 0.05, 0.12)
    return out


def merge_small(idx, pal, least=4, keep=0.13):
    """least도트보다 작은 조각을 이웃 다수 색으로. 밝기 차가 keep보다 크면(눈·별·반짝임) 남긴다"""
    lab_of = -np.ones(idx.shape, int)
    n = 0
    for y in range(H):
        for x in range(W):
            if lab_of[y, x] >= 0:
                continue
            c = idx[y, x]; todo = [(y, x)]; lab_of[y, x] = n; cells = []
            while todo:
                v, u = todo.pop(); cells.append((v, u))
                for dy, dx in ((0, 1), (1, 0), (0, -1), (-1, 0)):
                    b, a = v + dy, u + dx
                    if 0 <= b < H and 0 <= a < W and lab_of[b, a] < 0 and idx[b, a] == c:
                        lab_of[b, a] = n; todo.append((b, a))
            n += 1
            if len(cells) < least:
                around = {}
                for v, u in cells:
                    for dy, dx in ((0, 1), (1, 0), (0, -1), (-1, 0)):
                        b, a = v + dy, u + dx
                        if 0 <= b < H and 0 <= a < W and idx[b, a] != c:
                            around[idx[b, a]] = around.get(idx[b, a], 0) + 1
                if around:
                    m = max(sorted(around), key=around.get)
                    if abs(pal[m][0] - pal[c][0]) < keep:
                        for v, u in cells:
                            idx[v, u] = m
    return idx


def lonely(idx):
    p = np.pad(idx, 1, mode="edge")
    same = sum((p[1 + dy:1 + dy + H, 1 + dx:1 + dx + W] == idx) for dy in (-1, 0, 1) for dx in (-1, 0, 1) if dy or dx)
    return float((same == 0).mean())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("src"); ap.add_argument("--id", required=True); ap.add_argument("--colors", type=int, default=56)
    ap.add_argument("--fixed", default=""); ap.add_argument("--shot"); ap.add_argument("--focus", default="0.5,0.5")
    ap.add_argument("--out", default=os.path.join(ROOT, "assets", "illust")); ap.add_argument("--sheet"); ap.add_argument("--front", action="store_true")
    a = ap.parse_args()
    ids = {p["id"] for p in json.load(open(os.path.join(ROOT, "data/content/plates.json"), encoding="utf-8"))["plates"]}
    if a.id not in ids:
        raise SystemExit("plates.json에 없는 id: %s" % a.id)
    raw = open(a.src, "rb").read()
    im = crop(Image.open(a.src).convert("RGBA"), [float(v) for v in a.focus.split(",")])
    gone = empty(im) if a.front else None
    im = im.convert("RGB")
    if im.size[0] < W * 1.5:
        print("주의: 원화가 작다(%d×%d) — 가로 1080 이상을 권한다" % im.size)
    if fake_pixels(im) > 0.45:
        print("주의: 이미 도트 흉내인 원화 같다 — 채색 원화로 다시 받는 편이 낫다")
    big = im.resize((W * SUB, H * SUB), Image.LANCZOS).filter(ImageFilter.MedianFilter(5))
    lab = edges(widest(oklab(np.asarray(big).astype(np.float64).reshape(-1, 3)).reshape(H * SUB, W * SUB, 3)))
    fixed = [[int(c[i:i + 2], 16) for i in (1, 3, 5)] for c in a.fixed.split(",") if c]
    flat = lab.reshape(-1, 3)
    pool = flat if gone is None else flat[~gone.reshape(-1)]
    rng = np.random.default_rng(7)
    k = min(a.colors, 64) - len(fixed) - (16 if a.shot else 0)
    pal = [oklab(np.array(fixed, float))] if fixed else []
    if a.shot:  # 그 맵 화면의 대표색 열여섯 — 게임 화면과 같은 물감을 쓰게
        s = oklab(np.asarray(Image.open(a.shot).convert("RGB")).astype(float).reshape(-1, 3))
        pal.append(kmeans(s[rng.choice(len(s), 20000)], 16, 3))
    pal = np.concatenate(pal + [kmeans(pool[rng.choice(len(pool), min(60000, len(pool)), replace=False)], k, 11)])
    pal[:, 0] = pal[:, 0].clip(0.12, 0.975)  # 순수한 검정·흰색은 없다
    idx = merge_small(merge_small(nearest(flat, pal).reshape(H, W), pal), pal)
    used, idx = np.unique(idx, return_inverse=True)
    rgb = from_oklab(pal[used]).round().clip(0, 255).astype(np.uint8); idx = idx.reshape(H, W).astype(np.uint8)
    os.makedirs(a.out, exist_ok=True)
    png = Image.fromarray(idx, "P"); png.putpalette(rgb.tobytes()); name = a.id + ("_front" if a.front else ""); dst = os.path.join(a.out, name + ".png")
    if gone is None:
        png.save(dst, optimize=True)
    else:
        rgba = np.dstack([rgb[idx], np.where(gone, 0, 255).astype(np.uint8)]); rgba[gone] = 0
        Image.fromarray(rgba, "RGBA").save(dst, optimize=True)
    off = np.sqrt(((pal[used][idx] - lab) ** 2).sum(-1))
    err = float(off.mean() if gone is None else off[~gone].mean())
    rep = {"id": a.id, "src_sha256": hashlib.sha256(raw).hexdigest(), "tool": 1, "colors": len(rgb), "fixed": a.fixed, "focus": a.focus, "map_shot": bool(a.shot),
           "lonely": round(lonely(idx), 5), "mean_error": round(err, 4), "palette": ["#%02x%02x%02x" % tuple(c) for c in rgb]}
    json.dump(rep, open(os.path.join(a.out, name + ".json"), "w"), ensure_ascii=False, indent=1)
    bad = [m for ok, m in ((len(rgb) <= 64, "색이 64를 넘는다"), (rep["lonely"] <= 0.02, "외톨이 점이 2%를 넘는다(지금 타이틀 그림 8%)"), (err <= 0.03, "원화와 색이 멀다(색 수를 늘리거나 고정색을 줄인다)")) if not ok]
    print("%s — %d색, 외톨이 %.2f%%, 색 오차 %.3f, %dKB%s" % (dst, len(rgb), rep["lonely"] * 100, err, os.path.getsize(dst) // 1024, "  [기준 미달] " + ", ".join(bad) if bad else "  [통과]"))
    if a.sheet:
        sh = Image.new("RGB", (W * 2 + 20, H * (2 if a.shot else 1)))
        sh.paste(im.resize((W, H), Image.LANCZOS), (0, 0)); sh.paste(png.convert("RGB"), (W + 20, 0))
        if a.shot:
            sh.paste(Image.open(a.shot).convert("RGB").resize((W, 405)), (0, H))
        sh.save(a.sheet)


if __name__ == "__main__":
    main()
