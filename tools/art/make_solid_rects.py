"""키트 소품의 불투명한 부분 상자(발 기준, 1칸 = 64도트) → assets/dungeon_kit/solid_rects.json
그림에 함께 든 투명 그림자를 뺀 진짜 몸통 크기 — 소품끼리 겹친 정도를 재는 scenes/battle/prop_order.gd가 쓴다. 키트 그림이 바뀌면 다시 돌린다.

python3 tools/art/make_solid_rects.py
"""
import json
import os
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
KIT = os.path.join(ROOT, "assets", "dungeon_kit")


def main():
    kit = json.load(open(os.path.join(KIT, "kit.json")))["assets"]
    sheets, out = {}, {}
    for aid, e in kit.items():
        if e.get("layer", "stand") == "decal":
            continue
        for v, d in e["variants"].items():
            s = d.get("sheet", e.get("sheet"))
            p = os.path.join(ROOT, "assets", "pixel_kit", "%s.webp" % s)
            if not s or not d.get("frames") or not os.path.exists(p):
                continue
            if s not in sheets:
                sheets[s] = np.asarray(Image.open(p).convert("RGBA"))[..., 3] > 230
            x, y, w, h, ox, oy = d["frames"][0][:6]
            ys, xs = np.where(sheets[s][int(y):int(y + h), int(x):int(x + w)])
            if len(ys):
                out["%s.%s" % (aid, v)] = [int(xs.min() - ox), int(ys.min() - oy), int(xs.max() + 1 - ox), int(ys.max() + 1 - oy)]
    with open(os.path.join(KIT, "solid_rects.json"), "w") as f:
        f.write("{\n" + ",\n".join('"%s": %s' % (k, json.dumps(out[k])) for k in sorted(out)) + "\n}\n")
    print("소품 몸통 상자 %d개" % len(out))


if __name__ == "__main__":
    main()
