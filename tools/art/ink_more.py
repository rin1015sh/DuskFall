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

SNOW = [tuple(int(c[i:i + 2], 16) for i in (1, 3, 5)) for c in ("#aebfca", "#dde5e8", "#f0f3f3")]


def snowy(w, h, fx, fy, seed, half):
    """전나무 + 가지 등에 쌓인 눈: 잎의 밝은 단(빛 받는 윗면)만 눈으로 바꾼다 — 그늘진 배는 푸른 잎 그대로."""
    p = fir(w, h, fx, fy, seed, half=half)
    im = p.image()
    a = np.asarray(im).copy()
    lum = a[..., :3].astype(float) @ np.array([.299, .587, .114])
    on = (a[..., 3] > 127) & (a[..., 1].astype(int) >= a[..., 0].astype(int))
    for lo, c in zip((82, 92, 116), SNOW):
        a[on & (lum >= lo), :3] = c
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
