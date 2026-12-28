"""스킬 아이콘 굽기: python3 -B tools/art/skill_icons/bake.py  → assets/icons/skills.png·skills.json (Chromium으로 SVG를 그린다, 30초쯤)
  recipes.txt 한 줄 = 스킬 하나. motifs.py = 문양집. draw.py = 색과 겹치기.
  표에 없는 스킬은 데이터의 glyph(문양 이름) + 색으로 뜬다(문양 원판도 같은 그림판에 흰색으로 굽는다 — 열쇠 m:<문양>)."""
import json, os, re, subprocess, sys, tempfile
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from concurrent.futures import ThreadPoolExecutor
from draw import page, FAM
from motifs import M
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(HERE + '/../../..')
CELL, COLS = 80, 25
PRE = {'spell': 'spell:', 'action': '', 'wa': 'wa_', 'feature': 'feature:', 'feat': 'feat:', 'option': 'option:'}


def recipes():
    out, sec = {}, ''
    for ln in open(HERE + '/recipes.txt', encoding='utf-8'):
        ln = ln.split('#')[0].strip()
        if ln.startswith('['):
            sec = PRE[ln[1:-1]]
        elif ln:
            k, f, r = ln.split(' ', 2)
            assert sec + k not in out, '겹친 줄 ' + k
            out[sec + k] = (r, f)
    return out


def shot(html, png, w, h):
    with tempfile.NamedTemporaryFile('w', suffix='.html', delete=False, encoding='utf-8') as t:
        t.write(html)
    subprocess.run(['node', HERE + '/render.js', t.name, png, str(w), str(h)], check=True)
    os.unlink(t.name)


def main():
    rec = recipes()
    seen = {}
    for k, v in rec.items():
        seen.setdefault((k.split(':')[0][:4], v), []).append(k)
    dup = [v for v in seen.values() if len(v) > 1]
    if dup:
        print('같은 그림:', dup)
    items = list(rec.items()) + [('m:' + m, (m, 'white')) for m in M]
    n = len(rec)
    rows = (len(items) + COLS - 1) // COLS
    size = (COLS * CELL, rows * CELL)
    a, b = tempfile.mktemp('.png'), tempfile.mktemp('.png')
    with ThreadPoolExecutor(2) as ex:
        list(ex.map(lambda q: shot(page([v for _, v in items], COLS, CELL, q[1]), q[0], *size), ((a, True), (b, False))))
    A, B = Image.open(a).convert('RGBA'), Image.open(b).convert('RGBA')
    for i in range(n, len(items)):  # 문양 원판은 바탕 없이
        box = (i % COLS * CELL, i // COLS * CELL, i % COLS * CELL + CELL, i // COLS * CELL + CELL)
        A.paste(B.crop(box), box)
    A.save(ROOT + '/assets/icons/skills.png', optimize=True)
    json.dump({'cell': CELL, 'cols': COLS, 'at': {k: i for i, (k, _) in enumerate(items)},
               'color': {k: FAM[v[1]][1] for k, v in rec.items()}}, open(ROOT + '/assets/icons/skills.json', 'w'), separators=(',', ':'))
    print('아이콘 %d · 문양 %d → %s %.1fMB' % (n, len(M), size, os.path.getsize(ROOT + '/assets/icons/skills.png') / 1e6))


if __name__ == '__main__':
    main()
