"""게임도 저장소도 받지 않고 링크로 여는 웹판을 만든다: 탐색기 + 데이터 + 실제 게임 그림으로 찍은 맵 전체.
  1. 맵 찍기: tools/map_atlas.gd(머리글의 실행법) → <그림 폴더>/closed(지붕 덮은 모습)·<그림 폴더>/open(지붕 걷은 속과 지하·위층)
  2. python3 -B build_web.py <그림 폴더> <내보낼 폴더>
내보낸 폴더는 저장소에 넣지 않는다(그림이 수십 MB). index.html부터 그대로 올리면 된다."""
import glob, json, math, os, re, shutil, sys
from concurrent.futures import ThreadPoolExecutor
from PIL import Image, ImageChops
import b_explorer

ARC = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SIN, COS, DOT, TILE, OVER = 0.7806247498, 0.625, 32, 2048, 1600
Image.MAX_IMAGE_PIXELS = None

HEAD = '''<meta name="claude:search" content="DuskFall 게임의 콘텐츠 탐색기. 맵 전체와 몬스터 외형을 실제 게임 그림으로 보고, 인물·대화·퀘스트·아이템·주문·몬스터를 검색해 서로 오갈 수 있다. 게임 위키, 도감, 월드맵 뷰어.">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Hahmlet:wght@600&display=swap">'''


def J(p):
    return json.load(open(p, encoding='utf-8'))


def tiles(png, out, name):
    im = Image.open(png).convert('RGB')
    w, h = im.size
    if max(w, h) <= OVER:  # 작은 층은 한 장으로 충분하다
        im.save('%s/%s.webp' % (out, name), quality=78, method=4)
        return
    for y in range(0, h, TILE):
        for x in range(0, w, TILE):
            im.crop((x, y, min(x + TILE, w), min(y + TILE, h))).save('%s/%s_%d_%d.webp' % (out, name, x // TILE, y // TILE), quality=74, method=4)
    k = OVER / max(w, h)
    im.resize((max(1, round(w * k)), max(1, round(h * k))), Image.LANCZOS).save('%s/%s.webp' % (out, name), quality=78, method=4)


def same(a, b):
    a, b = Image.open(a).convert('RGB'), Image.open(b).convert('RGB')
    if a.size != b.size:
        return False
    d = ImageChops.difference(a.resize((a.width // 8, a.height // 8), Image.BOX), b.resize((b.width // 8, b.height // 8), Image.BOX)).convert('L')
    return sum(i * n for i, n in enumerate(d.histogram())) / (d.width * d.height) < 0.6


def covered(a, b):
    """지붕이 땅의 절반 넘게 덮는가 — 감방처럼 통째로 실내인 맵"""
    a, b = (Image.open(x).convert('RGB') for x in (a, b))
    d = ImageChops.difference(a.resize((a.width // 8, a.height // 8), Image.BOX), b.resize((b.width // 8, b.height // 8), Image.BOX)).convert('L')
    return sum(d.histogram()[8:]) / (d.width * d.height) > 0.4


def pins(m, eng, areas):
    H = eng['height']
    out = []

    def add(layer, c, name, t='', i='', cond='', note=''):
        if not c:
            return
        x, y = c[0], c[1]
        for n, a in enumerate(areas):
            r = a['rect']
            if r[0] <= x < r[0] + r[2] and r[1] <= y < r[1] + r[3]:
                h = ord(H[int(y)][int(x)]) - 58
                out.append(dict(l=layer, a=n, x=round((x + .5) * DOT - a['origin'][0]), y=round(((y + .5) * SIN - h * COS) * DOT - a['origin'][1]), n=name, t=t, i=i, c=cond or '', d=note))
                return
    ko = lambda o: re.sub(r'\[/?[a-z_]+(=[^\]]*)?\]', '', (o.get('ko') or '') if isinstance(o, dict) else str(o or ''))
    for p in m['places']:
        cs = eng['zone_cells'].get(p['id'])
        if cs:
            cx, cy = sum(c[0] for c in cs) / len(cs), sum(c[1] for c in cs) / len(cs)
            add('place', min(cs, key=lambda c: abs(c[0] - cx) + abs(c[1] - cy)), p['name'])
    for s in m['npcs']:
        add('npc', s['cell'], s['name'], 'npc' if s['person'] else 'dlg' if s['dialogue'] else '', s['person'] or s['dialogue'] or '', s['cond'])
    for s in m['enemies']:
        add('foe', s['cell'], s['name'], 'mon', s['monster'] or '', s['cond'])
    for s in m['examines']:
        add('look', s['cell'], ko(s['name']), '', '', s['cond'], ko((s.get('success') or {}).get('text')))
    for o in m['objects']:
        if o['interactive']:
            add('box' if o['loot'] else 'dev', o['cell'], o['kind'], '', '', o['cond'] if 'cond' in o else '', ' · '.join(o['info']))
    for t in m['traps']:
        add('trap', t.get('cell') or (t.get('cells') or [None])[0], '함정', '', '', '', '찾기 DC %s · 해체 DC %s' % (t.get('dc_find'), t.get('dc_disarm')))
    for e in m['exits']:
        add('exit', (e.get('cells') or [None])[0], ko(e['name']), 'map', e['to'], e['cond'])
    for l in m['links']:
        add('link', l['a'], ko(l['name']), '', '', '', ko(l['name']))
        add('link', l['b'], ko(l.get('name_b') or l['name']), '', '', '', ko(l.get('name_b') or l['name']))
    return out


def atlas(shots, out):
    maps = {m['id']: m for m in J(ARC + '/02_World_and_Maps/maps.json')}
    os.makedirs(out + '/atlas', exist_ok=True)
    A, jobs, pin, no = {}, [], {}, 0
    for i in maps:
        L = []
        main = '%s/closed/%s__main' % (shots, i)
        if not os.path.exists(main + '.json'):
            continue
        op = '%s/open/%s__main' % (shots, i)
        fs = [(main, 'main', J(main + '.json'))] + [(f[:-5], J(f)['area'], J(f)) for f in glob.glob('%s/open/%s__*.json' % (shots, i)) if not f.endswith('__main.json')]
        order = {f['id']: n for n, f in enumerate(J('%s/13_Raw_Data/engine/map_%s.json' % (ARC, i))['map'].get('floors', []))}
        fs[1:] = sorted(fs[1:], key=lambda f: order.get(f[1], 99))
        for base, aid, d in fs:
            n, no = 'a%d' % no, no + 1  # 올리기 쉽게 짧은 번호
            a = dict(id=aid, name='바깥' if aid == 'main' else d['name'].get('ko', aid), key=n, w=d['size'][0], h=d['size'][1], origin=d['origin'], rect=d['rect'])
            if aid == 'main' and os.path.exists(op + '.png') and covered(base + '.png', op + '.png'):
                base = op  # 걷은 모습만 보인다
            jobs.append((base + '.png', out + '/atlas', n))
            if aid == 'main' and os.path.exists(op + '.png') and not same(base + '.png', op + '.png'):
                a['open'] = 'o' + n[1:]
                jobs.append((op + '.png', out + '/atlas', a['open']))
            L.append(a)
        if len(L) == 1:
            L[0]['name'] = '전체'
        P = pins(maps[i], J('%s/13_Raw_Data/engine/map_%s.json' % (ARC, i)), L)
        for a in L:
            a.pop('origin'), a.pop('rect')
        pin[i] = P
        A[i] = dict(name=maps[i]['name']['ko'], act=maps[i]['act'], level=maps[i]['area_level'], size=maps[i]['world_rect'][2:] if maps[i].get('world_rect') else maps[i]['size'], areas=L)
    json.dump(pin, open(out + '/data/pins.json', 'w', encoding='utf-8'), ensure_ascii=False, separators=(',', ':'))
    with ThreadPoolExecutor(3) as ex:
        list(ex.map(lambda a: tiles(*a), jobs))
    return A


def main(shots, out):
    shutil.rmtree(out, ignore_errors=True)
    os.makedirs(out + '/data')
    for f in ('app.js', 'atlas.js', 'monsters.js', 'graph.js', 'style.css', 'index.html'):
        shutil.copy(ARC + '/explorer/' + f, out)
    shutil.copytree(ARC + '/explorer/monsters', out + '/monsters', ignore=shutil.ignore_patterns('index.json'))
    h = open(out + '/index.html', encoding='utf-8').read()
    open(out + '/index.html', 'w', encoding='utf-8').write(h.replace('</title>', '</title>\n' + HEAD, 1))
    man = open(ARC + '/explorer/data/manifest.js', encoding='utf-8').read()
    M = json.loads(man[man.index('{'):man.rindex('}') + 1])
    for k, f in b_explorer.FILES.items():
        json.dump(J(ARC + '/' + f), open('%s/data/%s.json' % (out, k), 'w', encoding='utf-8'), ensure_ascii=False, separators=(',', ':'))
    M['web'] = True
    M['bytes'] = {k: os.path.getsize('%s/data/%s.json' % (out, k)) for k in M['files']}
    M['atlas'] = atlas(shots, out)
    open(out + '/data/manifest.js', 'w', encoding='utf-8').write('const MANIFEST=%s;\n' % json.dumps(M, ensure_ascii=False, separators=(',', ':')))
    n = [os.path.getsize(p) for p in glob.glob(out + '/**/*', recursive=True) if os.path.isfile(p)]
    print('맵 %d개 · 파일 %d개 · %.1fMB' % (len(M['atlas']), len(n), sum(n) / 1e6))


if __name__ == '__main__':
    main(*sys.argv[1:3])
