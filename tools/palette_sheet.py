# 해질녘 팔레트 견본 그림: assets/pixel/dusk_palette.json → docs/art/palette_dusk.png
# 사용: python3 tools/palette_sheet.py
import json, os
from PIL import Image, ImageDraw, ImageFont

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
pal = json.load(open(os.path.join(ROOT, "assets/pixel/dusk_palette.json")))
font = ImageFont.truetype(os.path.join(ROOT, "assets/fonts/NotoSansKR-Regular.otf"), 18)
small = ImageFont.truetype(os.path.join(ROOT, "assets/fonts/NotoSansKR-Regular.otf"), 13)
S, PAD, LW = 64, 16, 470
rows = list(pal["ramps"].items())
W = LW + 7 * (S + 6) + PAD
H = PAD + len(rows) * (S + 26) + PAD
img = Image.new("RGB", (W, H), (24, 20, 22))
d = ImageDraw.Draw(img)
for i, (name, r) in enumerate(rows):
    y = PAD + i * (S + 26)
    d.text((PAD, y + S // 2 - 10), f"{name} — {r['ko']}", fill=(230, 220, 190), font=font)
    for j, c in enumerate(r["colors"]):
        x = LW + j * (S + 6)
        d.rectangle([x, y, x + S, y + S], fill=c)
        d.text((x + S // 2, y + S + 3), c, fill=(170, 160, 140), font=small, anchor="mt")
img.save(os.path.join(ROOT, "docs/art/palette_dusk.png"))
print("docs/art/palette_dusk.png")
