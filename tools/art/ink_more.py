"""먹선 화풍에만 있는 덤 나무 변형(2027-01-02, 리워크 M8): 변형이 하나뿐이던 물든·마른·어린·눈 덮인 나무에 수형을 하나둘 더한다.
한 화면에 같은 그림이 넷씩 나란히 서던 것을 plant_ground.unlike가 이웃끼리 바꿔 세운다. 키트(kit.json)와 기존 시트는 그대로 둔다.

python3 tools/art/ink_more.py [--sheet 미리보기.png] → assets/ink_kit/flora_more.webp + flora_more.json (뒤에 import)
"""
import json
import os
import sys
import numpy as np
from PIL import Image
from make_ink_flora import LEAF, TRUNK, OUT, ROOT, bare, broadleaf, fir, scots

SNOW = [tuple(int(c[i:i + 2], 16) for i in (1, 3, 5)) for c in ("#8fa3b2", "#c6d2da", "#eef2f2")]


def around(v, on, r=4):
    """둘레 (2r+1)² 도트의 평균(그림 안만)"""
    w = np.pad(on.astype(float), r)
    x = np.pad(np.where(on, v, 0.0), r)
    n = sum(np.roll(w, (i, j), (0, 1)) for i in range(-r, r + 1) for j in range(-r, r + 1))
    t = sum(np.roll(x, (i, j), (0, 1)) for i in range(-r, r + 1) for j in range(-r, r + 1))
    return (t / np.maximum(n, 1))[r:-r, r:-r]


def snowy(w, h, fx, fy, seed, half):
    """전나무 + 가지 등에 쌓인 눈: 둘레보다 밝은 잎(가지의 윗면)만 눈으로. 그늘 쪽 가지에도 얹히되 푸른 그늘색이다."""
    a = np.asarray(fir(w, h, fx, fy, seed, half=half).image()).copy()
    lum = a[..., :3].astype(float) @ np.array([.299, .587, .114])
    on = (a[..., 3] > 127) & (a[..., 1].astype(int) >= a[..., 0].astype(int))
    mean = around(lum, on)
    top = around((lum > mean).astype(float), on, 1) > 0.5  # 1도트 부스러기는 덩이로
    top |= around(top.astype(float), on, 2) > 0.62  # 덩이 속 구멍은 메운다
    snow = on & top
    for lo, c in zip((0, 46, 74), SNOW):
        a[snow & (mean >= lo), :3] = c
    return Image.fromarray(a)


# (에셋, 새 변형, 크기·발을 빌릴 기존 변형, 그리기) — 같은 에셋이라 막힘·시야는 그대로
JOBS = [
    ("tree_broadleaf", "autumn_b", "b", lambda *z: broadleaf(*z, 41, "autumn", 0.34, 6.5, kind="tall~")),
    ("tree_broadleaf", "autumn_c", "a", lambda *z: broadleaf(*z, 42, "autumn", 0.32, kind="oak_b~")),
    ("tree_broadleaf", "bare_b", "bare", lambda *z: bare(*z, 64)),
    ("tree_broadleaf", "bare_c", "bare", lambda *z: bare(*z, 91)),
    ("tree_broadleaf", "young_b", "young", lambda *z: broadleaf(*z, 43, "green", 0.36, 5.0, kind="round", size=5.0)),
    ("tree_broadleaf", "d", "c", lambda *z: broadleaf(*z, 46, "green", 0.32, 9.5, kind="wind~")),
    ("tree_pine", "c", "a", lambda *z: scots(*z, 47)),
    ("tree_pine", "d", "b", lambda *z: fir(*z, 48, half=48)),
    ("tree_pine", "snowy_b", "a", lambda *z: snowy(*z, 44, 62)),
    ("tree_pine", "snowy_c", "b", lambda *z: snowy(*z, 45, 50)),
]


def main():
    kit = json.load(open(os.path.join(ROOT, "assets/dungeon_kit/kit.json"), encoding="utf-8"))["assets"]
    out, x, pics = {}, 0, []
    for aid, v, like, fn in JOBS:
        _, _, w, h, ox, oy = kit[aid]["variants"][like]["frames"][0]
        w, h = w // 2 * 2, h // 2 * 2
        pic = fn(w // 2, h // 2, ox / 2, oy / 2)
        pic = (pic if isinstance(pic, Image.Image) else pic.image()).resize((w, h), Image.NEAREST)
        pics.append((pic, x))
        out.setdefault(aid, {})[v] = {"frames": [[x, 0, w, h, ox, oy]], "sheet": "flora_more"}
        x += w + 2
    im = Image.new("RGBA", (x, max(p.height for p, _ in pics)))
    for p, at in pics:
        im.paste(p, (at, 0))
    im.save(os.path.join(OUT, "flora_more.webp"), lossless=True, quality=100, method=4)
    json.dump({"sheets": {"flora_more": {"path": "res://assets/ink_kit/flora_more.webp"}}, "variants": out}, open(os.path.join(OUT, "flora_more.json"), "w"), ensure_ascii=False, indent=1)
    if "--sheet" in sys.argv:
        bg = Image.new("RGBA", im.size, (88, 98, 58, 255))
        bg.alpha_composite(im)
        bg.convert("RGB").save(sys.argv[sys.argv.index("--sheet") + 1])
    print("덤 나무 →", OUT)


if __name__ == "__main__":
    main()
