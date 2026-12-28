"""몬스터 외형 그림: 게임이 쓰는 인형을 네 자세(앞·옆·뒤·공격)로 찍은 것을 한 장으로 모은다 → explorer/monsters.webp(손실 없음)·monsters.json.
  1. xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/monster_shots.tscn -- --out=<찍은 폴더>   (저장소 맨 위에서, 1분쯤)
  2. python3 -B b_monster_art.py <찍은 폴더>
monsters.json: {"size": [너비, 높이], "at": {id: [x, y, 칸 너비, 칸 높이, 앞모습 둘레 x0, y0, x1, y1]}} — 네 칸이 x부터 나란히 있다."""
import json, os, sys
from PIL import Image

OUT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'explorer')
WIDE = 1600


def main(shots):
    idx = json.load(open(shots + '/index.json'))
    at, x, y, row = {}, 0, 0, 0
    ims = {i: Image.open('%s/%s.png' % (shots, i)).convert('RGBA') for i in idx}
    for i in sorted(idx, key=lambda i: (-idx[i]['h'], i)):  # 키 큰 것부터 줄을 채운다
        w, h = idx[i]['w'], idx[i]['h']
        if x + w * 4 > WIDE:
            x, y, row = 0, y + row, 0
        at[i] = [x, y, w, h, *ims[i].crop((0, 0, w, h)).getchannel('A').getbbox()]
        x, row = x + w * 4, max(row, h)
    sheet = Image.new('RGBA', (WIDE, y + row))
    for i, a in at.items():
        sheet.paste(ims[i], (a[0], a[1]))
    sheet.save(OUT + '/monsters.webp', lossless=True, method=6)
    json.dump(dict(size=list(sheet.size), at=dict(sorted(at.items()))), open(OUT + '/monsters.json', 'w'), separators=(',', ':'))
    print('몬스터 %d마리 → %s, %.0fKB' % (len(at), sheet.size, os.path.getsize(OUT + '/monsters.webp') / 1e3))


if __name__ == '__main__':
    main(sys.argv[1])
