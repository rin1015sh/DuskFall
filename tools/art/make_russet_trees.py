# 붉게 물든 활엽수(tree_russet) — 기존 키트 활엽수(tree_broadleaf a·b·c·young) 원본의 잎 화소만 붉은 갈색으로 돌려 새 시트로 낸다(2026-12-22).
# 모양·명암은 원본 그대로, 줄기는 손대지 않는다. kit.json의 시트·에셋 줄도 여기서 넣는다(다시 돌려도 같은 결과).
# 사용: python3 tools/art/make_russet_trees.py && python3 tools/pixelize_kit.py flora_red
import json, os
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
KIT = os.path.join(ROOT, "assets", "dungeon_kit")
SHEET = "flora_red"
ID = "tree_russet"


def russet(im):
    a = np.asarray(im.convert("RGBA"), dtype=float) / 255
    r, g, b, al = (a[..., i] for i in range(4))
    leaf = (g > r * 1.02) & (g > 0.05) & (g - np.minimum(r, b) > 0.03)
    rows = leaf.sum(1)
    leaf[np.nonzero(rows >= rows.max() * 0.25)[0].max() + 14:] = False  # 줄기 이끼는 그대로
    out = a.copy()
    for i, k in enumerate((1.02, 0.42, 0.26)):
        out[..., i] = np.where(leaf, np.clip(g * k + (0.01 if i else 0.0), 0, 1), a[..., i])
    return Image.fromarray((out * 255).round().astype(np.uint8), "RGBA")


def main():
    path = os.path.join(KIT, "kit.json")
    lines = open(path, encoding="utf-8").read().split("\n")
    lines = [l for l in lines if not l.startswith('"%s":' % ID) and not l.startswith('"%s":' % SHEET)]
    kit = json.loads("\n".join(lines))
    src = Image.open(os.path.join(KIT, "flora.webp")).convert("RGBA")
    base = kit["assets"]["tree_broadleaf"]
    frames, crops, x = {}, [], 0
    for v in ("a", "b", "c", "young"):
        fx, fy, w, h, ox, oy = base["variants"][v]["frames"][0]
        crops.append((x, russet(src.crop((fx, fy, fx + w, fy + h)))))
        frames[v] = {"frames": [[x, 0, w, h, ox, oy]]}
        x += w + 2
    size = [x, max(c.size[1] for _, c in crops)]
    sheet = Image.new("RGBA", size)
    for cx, c in crops:
        sheet.paste(c, (cx, 0))
    sheet.save(os.path.join(KIT, SHEET + ".webp"), lossless=True, quality=100, method=4)
    dump = lambda o: json.dumps(o, ensure_ascii=False, separators=(",", ":"))
    asset = dict(base, name_ko="붉게 물든 활엽수", sheet=SHEET, variants=frames)
    out = []
    for l in lines:
        if l.startswith('"tree_broadleaf":'):
            out.append('"%s":%s,' % (ID, dump(asset)))
        out.append(l)
        if l.startswith('"flora":{"path"'):
            out.append('"%s":%s,' % (SHEET, dump({"path": "res://assets/dungeon_kit/%s.webp" % SHEET, "size": size})))
    text = "\n".join(out)
    assert ID in json.loads(text)["assets"] and SHEET in json.loads(text)["sheets"]
    open(path, "w", encoding="utf-8").write(text)


if __name__ == "__main__":
    main()
