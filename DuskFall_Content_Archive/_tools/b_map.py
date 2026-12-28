"""02_World_and_Maps — 맵·장소·배치·상호작용·숨은 것·상태 변화 + 배치도 그림"""
from ctx import *
import b_item

ROLE_KO = {  # 원본 note_ko 첫 문장과 이어진 자리에서 읽은 역할(기획 메모가 근거)
}
ACT = [('1막', ['tithe_cells', 'ashbrook_vale', 'ember_road', 'vartan_march']), ('2막', ['amber_fields', 'house_of_evening', 'old_observatory', 'high_pass', 'seventh_gate', 'olune_sanctum', 'amber_garden']), ('3막', ['calledan', 'gnomon']),
       ('곁가지 지역', ['drowned_bells', 'noonhold', 'lent_market', 'greyear_warren', 'starwreck', 'lightless_gaol', 'charcoal_wood', 'frozen_ford', 'giant_stair', 'name_library', 'sunless_trial', 'memory_arena', 'vartan_swallowed']), ('공용', ['camp', 'camp_amber', 'camp_march', 'camp_snow', 'camp_crag', 'camp_ash', 'camp_marsh', 'camp_city', 'camp_cave']), ('개발·시범(본편과 이어지지 않음)', ['sandbox', 'test_arena', 'terrain_presets_demo', 'forest_ford', 'hill_path', 'sunken_ruin'])]
KIND_KO = {'cave': '굴 입구', 'stairs': '계단', 'ladder': '사다리', 'rope': '밧줄', 'door': '문', 'hole': '구멍', 'upper': '위층', 'cellar': '지하'}


def cell(x):
    return [int(q) for q in x['cell'][:2]]


def places(c, m):
    """장소 = 구역(zones) + 층(floors) + 집 1층(houses) + 나머지(바깥)"""
    db = c.db
    d, raw = db.map[m], db.raw_map[m]
    zc = db.eng[m]['zone_cells']
    P = []
    seen = set()
    for z in d.get('zones', []):
        if z['id'] in seen:
            continue
        seen.add(z['id'])
        cs = zc.get(z['id'], [])
        if not cs:
            continue
        nm = c.zname(m, z['id'])
        P.append(dict(id=z['id'], kind='zone', name=nm if nm != z['id'] else None, cells={tuple(x) for x in cs}, src=find_line(db.msrc[m], z['id'])))
    for f in d.get('floors', []):
        x, y, w, h = f['rect']
        P.append(dict(id=f['id'], kind='floor', name=ko(f['name']), dark=f.get('dark', False), fkind=f.get('kind'), cells={(a, b) for a in range(int(x), int(x + w)) for b in range(int(y), int(y + h))}, src=find_line(db.msrc[m], f['id'])))
    for h in raw.get('houses', []):
        st = h.get('storeys', [{}])[0]
        if h.get('at') and st.get('rows'):
            ax, ay = h['at'][:2]
            P.append(dict(id=h['id'], kind='house', name=(h.get('note_ko') or h['id']).split(' — ')[0].split('(')[0].split('.')[0].strip()[:40], note=h.get('note_ko', ''),
                          cells={(int(ax + i), int(ay + j)) for j, r in enumerate(st['rows']) for i, q in enumerate(r) if q != ' '}, src=find_line(db.msrc[m], h['id'])))
    P = [p for p in P if p['cells']]
    wp = [(ko(w['name']), cell(w)) for w in d.get('waypoints', [])]
    for p in P:
        p['waypoints'] = [n for n, q in wp if tuple(q) in p['cells']]
        if not p['name']:
            p['name'] = p['waypoints'][0] if p['waypoints'] else None
            p['name_from'] = '이동 지점' if p['name'] else None
        else:
            p['name_from'] = {'zone': '발견 이름', 'floor': '층 이름', 'house': '집 도면 메모'}[p['kind']]
        p['label'] = p['name'] or '(이름 없는 구역 `%s`)' % p['id']
    return P


def place_of(P, q):
    q = tuple(int(a) for a in q)
    L = sorted([p for p in P if q in p['cells']], key=lambda p: (len(p['cells']), p['kind'] != 'zone'))
    return L


def links_ko(c, m, l):
    out = []
    if 'flag' in l:
        out.append('깃발 `%s` %s' % (l['flag'], '끔' if l.get('do') == 'off' else '켬') + ('(%s %s개를 모두 하면)' % (l.get('count'), l.get('need')) if 'count' in l else '') + ('(순서 %s/%s)' % (l['step'], l['of']) if 'sequence' in l else ''))
    m_ = {'door': '문', 'surface': '표면', 'lock': '자물쇠', 'light': '빛', 'roll': '굴러가는 바위', 'object': '물체', 'pacify': '세력 진정', 'burst': '터짐', 'drop': '떨어뜨림', 'collapse': '바닥 무너짐', 'heal': '회복', 'text': '글', 'condition': '상태', 'damage': '피해'}
    for k, v in l.items():
        if k in ('flag', 'do', 'count', 'need', 'sequence', 'step', 'of', 'if', 'radius', 'cell', 'wrong'):
            continue
        if k == 'text':
            out.append('글: 「%s」' % ko(v))
        else:
            out.append('%s %s' % (m_.get(k, k), v if not isinstance(v, (list, dict)) else json.dumps(v, ensure_ascii=False)))
    if l.get('if'):
        out.append('조건 `%s`' % l['if'])
    for w in l.get('wrong', []):
        out.append('순서가 틀리면 → ' + ', '.join(links_ko(c, m, w)))
    return out


def obj_kind(x):
    if x.get('lever'):
        return '장치'
    if x.get('door'):
        return '문' + ('(잠김)' if x.get('lock', {}).get('locked') else '')
    if x.get('loot') is not None or x.get('art_open', '').startswith('chest'):
        return '상자·담긴 물건' + ('(잠김)' if x.get('lock', {}).get('locked') else '')
    if x.get('roll'):
        return '굴릴 수 있는 바위'
    if x.get('burst') or x.get('contents'):
        return '터지는 물체' if x.get('burst') and not x.get('art_up') else '떨어뜨릴 수 있는 물체' if x.get('art_up') else '쏟아지는 통'
    if x.get('on_break'):
        return '부수면 일이 생기는 물체'
    if x.get('light'):
        return '빛'
    return '부술 수 있는 물체'


def obj_ko(c, m, x):
    b = []
    lk = x.get('lock')
    if lk:
        b.append(('잠김' if lk.get('locked') else '열림') + ' DC %d' % lk.get('dc', 0) + (', 열쇠 `%s`%s' % (lk['key'], '' if c.db.item(lk['key']) else ' ⚠ 없는 아이템') if lk.get('key') else ''))
    if x.get('loot'):
        b.append('안에 든 것: ' + ', '.join('%s ×%d' % (c.link('item', i, DIR['map']), n) for i, n in x['loot'].items()))
    pl = [p for p in c.db.kind['placed'].values() if p['map'] == m and p.get('at') == x['id']]
    if pl:
        b.append('정해진 전리품: ' + ', '.join(c.link('item', p['item'], DIR['map']) for p in pl))
    if x.get('lever'):
        lv = x['lever']
        if lv.get('requires'):
            b.append('쓸 수 있는 조건: ' + cond_ko(lv['requires']))
        if lv.get('check'):
            b.append('판정 ' + '·'.join('%s DC %d' % (SKILL.get(q.get('skill'), ABIL.get(q.get('ability'), '능력')), q['dc']) for q in (lv['check'] if isinstance(lv['check'], list) else [lv['check']])))
        for l in lv.get('links', []):
            b.append('작동 → ' + ' · '.join(links_ko(c, m, l)))
    for l in x.get('on_break', []):
        b.append('부수면 → ' + ' · '.join(links_ko(c, m, l)))
    if x.get('roll'):
        r = x['roll']
        b.append('굴리면 %s %s(내성 %s DC %d, 최대 %d칸)' % (r['damage'], r['damage_type'], ABIL.get(r['save'], r['save']), r['dc'], r['max']))
    if x.get('burst'):
        r = x['burst']
        b.append('부서지면 반경 %d칸 %s %s(DC %d)%s' % (r['radius'], r['damage'], r['damage_type'], r['dc'], ' — ' + r['note'] if r.get('note') else ''))
    if x.get('contents'):
        b.append('쏟아지는 표면: %s 반경 %d칸' % (ko(c.db.kind['surface'].get(x['contents']['surface'], {}).get('name', x['contents']['surface'])), x['contents']['radius']))
    if x.get('owner'):
        b.append('주인: `%s`(훔치면 범죄)' % x['owner'])
    b.append('내구 %d · AC %d' % (x['hp'], x['ac']))
    return b


def interactive(x):
    return any(k in x for k in ('lever', 'loot', 'lock', 'door', 'roll', 'burst', 'contents', 'on_break', 'owner_dialogue', 'owner')) or x.get('_placed')


def build(c):
    db = c.db
    out = []
    inbound = collections.defaultdict(list)
    for m, d in db.map.items():
        seen = {}
        for j, t in enumerate(d.get('transitions', [])):
            k = (t['to'], t['spawn'], tuple(t.get('when', [])))
            seen.setdefault(k, []).append((j, t))
        for (to, sp, w), L in seen.items():
            if sp == 'return':
                continue
            inbound[to].append(dict(frm=m, name=L[0][1]['name'], spawn=sp, requires=list(w)))
    for i, r in c.dialogues.items():
        for n in r['nodes']:
            for e in n['effects']:
                if e['type'] == 'travel':
                    inbound[e['to']].append(dict(frm=r['maps'][0] if r['maps'] else None, name={'ko': '대화 %s/%s' % (i, n['id']), 'en': ''}, spawn=e.get('spawn'), requires=[], node='%s/%s' % (i, n['id'])))
    evs = collections.defaultdict(list)
    for m, d in db.map.items():
        P = places(c, m)
        c.places[m] = P
        S = db.msrc[m]
        rec = dict(id=m, name=db.raw_map[m]['name'], note_ko=db.raw_map[m].get('note_ko', ''), source=S.path, size=[db.eng[m]['w'], db.eng[m]['h']], world_rect=d.get('world_rect'), light=d.get('light'), area_level=d.get('area_level'),
                   pacing=db.kind['pacing'].get(m), dev=m in DEV_MAPS, sim_routes=sorted(c.sim_maps.get(m, [])))
        rec['act'] = next(a for a, L in ACT if m in L)
        rec['reach'] = c.r.maps.get(m)
        seen = {}
        for j, t in enumerate(d.get('transitions', [])):
            seen.setdefault((t['to'], t['spawn'], tuple(t.get('when', []))), []).append((j, t))
        rec['exits_note'] = '도착 자리가 `return`인 길은 떠나온 맵의 떠나온 자리로 돌아간다(여기 적힌 맵은 적힌 곳이 없을 때의 기본값 — scripts/rules/travel.gd:41).' if m.startswith('camp') else ''
        rec['exits'] = [dict(to=k[0], spawn=k[1], requires=list(k[2]), cond=cond_ko(k[2]), name=L[0][1]['name'], cells=[cell(t) for _, t in L], src=S.ref('transitions', L[0][0])) for k, L in seen.items()]
        for i, r in c.dialogues.items():
            if m in r['maps']:
                for n in r['nodes']:
                    for e in n['effects']:
                        if e['type'] == 'travel':
                            rec['exits'].append(dict(to=e['to'], spawn=e.get('spawn'), requires=[], cond='대화 `%s/%s`에 도착' % (i, n['id']), name={'ko': '대화로 넘어감', 'en': 'By dialogue'}, cells=[], src=n['src'], node='%s/%s' % (i, n['id'])))
        rec['entries'] = [dict(x, cond=cond_ko(x['requires'])) for x in inbound.get(m, [])]
        pl = {p['id']: dict(id=p['id'], kind=p['kind'], name=p['name'], label=p['label'], name_from=p['name_from'], waypoints=p['waypoints'], dark=p.get('dark'), note=p.get('note', ''), size=len(p['cells']), src=p['src'], npcs=[], enemies=[], examines=[], objects=[], traps=[], secrets=[], events=[], links=[]) for p in P}
        out_ = dict(id='_outside', kind='outside', name='구역 밖', label='그 밖의 자리', name_from='', waypoints=[], dark=None, note='', size=0, src='', npcs=[], enemies=[], examines=[], objects=[], traps=[], secrets=[], events=[], links=[])

        def put(kind, q, i):
            L = place_of(P, q)
            for p in L[:1] + [x for x in L[1:] if x['kind'] != 'zone' or len(L) < 4][:2]:
                if i not in pl[p['id']][kind]:
                    pl[p['id']][kind].append(i)
            if not L:
                out_[kind].append(i)
            return [p['label'] for p in L[:3]]
        rec['npcs'], rec['enemies'] = [], []
        for s in d['spawns']:
            q = cell(s)
            if 'monster' not in s and 'companion' not in s and 'dialogue' not in s:
                continue
            k = c.by_spawn.get((m, s['id']))
            hostile = s.get('team', 'enemy') == 'enemy' and 'companion' not in s
            e = dict(spawn=s['id'], person=k, name=c.enemy_name(m, s['id']), monster=s.get('monster'), team=s.get('team', 'enemy' if 'monster' in s else 'party'), faction=s.get('faction'), cell=q, requires=s.get('when', []), cond=cond_ko(s.get('when')) if s.get('when') else '',
                     dialogue=s.get('dialogue'), story_id=s.get('story_id'), ambush=s.get('ambush', False), patrol=bool(s.get('patrol')), retreat=s.get('retreat'), death_flags=s.get('death_flags', []), src=find_line(S, s['id']), looks=bool(s.get('look')))
            e['place'] = put('enemies' if hostile and not k else 'npcs', q, s['id'])
            (rec['enemies'] if hostile else rec['npcs']).append(e)
        rec['party_starts'] = [dict(id=s['id'], cell=cell(s)) for s in d['spawns'] if 'monster' not in s and 'companion' not in s and 'dialogue' not in s and 'team' not in s]
        rec['figures'] = []
        exc = collections.defaultdict(list)
        for x in d.get('examines', []):
            exc[tuple(cell(x))].append(x)
        for f in d.get('figures', []):
            q = cell(f)
            ex = [x for a in range(-1, 2) for b in range(-1, 2) for x in exc.get((q[0] + a, q[1] + b), [])]
            rec['figures'].append(dict(id=f['id'], cell=q, requires=f.get('when', []), cond=cond_ko(f.get('when')) if f.get('when') else '', frozen=f.get('amber', True), examine=[x['id'] for x in ex][:2], label=ko(ex[0]['name']) if ex else None, place=[p['label'] for p in place_of(P, q)[:2]], src=find_line(S, f['id'])))
        rec['examines'] = []
        for x in d.get('examines', []):
            rec['examines'].append(dict(id=x['id'], name=x['name'], cell=cell(x), check=dict(ability=x.get('ability'), skill=x.get('skill'), dc=int(x['dc']), ko=('%s DC %d' % (SKILL.get(x.get('skill'), x.get('skill') or '판정'), x['dc'])) if x.get('skill') else '판정 없음'), requires=x.get('requires', []), cond=cond_ko(x['requires']) if x.get('requires') else '',
                                        success=x['success'], fail=x['fail'], place=put('examines', cell(x), x['id']), src=find_line(S, x['id'])))
        placed = {p['at'] for p in db.kind['placed'].values() if p['map'] == m and 'at' in p}
        rec['objects'] = []
        for x in d.get('objects', []):
            x['_placed'] = x['id'] in placed
            o = dict(id=x['id'], kind=obj_kind(x), cell=cell(x), interactive=bool(interactive(x)), info=[re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', q) for q in obj_ko(c, m, x)], info_md=obj_ko(c, m, x), art=x.get('art'), lock=x.get('lock'), loot=x.get('loot', {}), lever=x.get('lever'), src=find_line(S, x['id']))
            if o['interactive']:
                o['place'] = put('objects', cell(x), x['id'])
            rec['objects'].append(o)
        rec['traps'] = [dict(id=x['id'], cell=cell(x), dc_find=int(x['dc_find']), dc_disarm=int(x['dc_disarm']), save=x.get('save'), effects=x['effects'], yields=x.get('yields', {}), place=put('traps', cell(x), x['id']), src=find_line(S, x['id'])) for x in d.get('traps', [])]
        rec['secrets'] = [dict(id=x['id'], cell=cell(x), dc_find=int(x['dc_find']), door=x.get('door', False), place=put('secrets', cell(x), x['id']), src=find_line(S, x['id'])) for x in d.get('secrets', [])]
        rec['plates'] = [dict(id=x['id'], cell=cell(x), dc_find=x.get('dc_find'), hold=x.get('hold'), links=x.get('links', []), ko=[' · '.join(links_ko(c, m, l)) for l in x.get('links', [])], src=find_line(S, x['id'])) for x in d.get('plates', [])]
        rec['links'] = []
        for j, x in enumerate(d.get('links', [])):
            a, b = [int(q) for q in x['a']], [int(q) for q in x['b']]
            nm = '%s ↔ %s' % (ko(x['name']), ko(x.get('name_b', {}))) if x.get('name_b') else ko(x['name'])
            rec['links'].append(dict(a=a, b=b, kind=x['kind'], name=x['name'], name_b=x.get('name_b'), bar=x.get('bar'), place_a=[p['label'] for p in place_of(P, a)[:1]], place_b=[p['label'] for p in place_of(P, b)[:1]], src=find_line(S, x['bar']['flag']) if 'bar' in x else S.path))
            put('links', a, j)
            put('links', b, j)
        rec['zone_rewards'] = d.get('zone_rewards', [])
        rec['encounters'] = [dict(e, src=db.where[('encounter', i)]) for i, e in db.kind['encounter'].items() if e['map'] == m]
        rec['changes'] = []
        for j, x in enumerate(d.get('flag_effects', [])):
            rec['changes'].append(dict(kind='깃발이 켜지면', flag=x['flag'], effects=x['effects'], src=S.ref('flag_effects', j)))
        for j, x in enumerate(d.get('floods', [])):
            rec['changes'].append(dict(kind='물이 빠짐', flag=cond_ko(x['dry']), effects=[dict(type='flood', note=x.get('note_ko', x['id']))], src=S.ref('floods', j)))
        rec['scenery'] = [dict(v, cond=cond_ko(v['req'])) for v in scenery(db.raw_map[m])]
        rec['collapses'] = d.get('collapses', [])
        rec['private_zones'] = [dict(x, cond=cond_ko(x.get('allow')), src=S.ref('private_zones', j)) for j, x in enumerate(d.get('private_zones', []))]
        for k in ('holds', 'escapes', 'allies', 'arenas'):
            rec[k] = d.get(k, [])
        rec['discoveries'] = d.get('discoveries', [])
        rec['waypoints'] = [dict(id=w['id'], name=w['name'], cell=cell(w)) for w in d.get('waypoints', [])]
        rec['dialogues'] = [i for i, r in c.dialogues.items() if m in r['maps']]
        for i in rec['dialogues']:
            for t in c.dialogues[i]['triggers']:
                if t.get('map') == m and t.get('zone') in pl:
                    pl[t['zone']]['events'].append('dialogue:' + i)
        rec['cutscenes'] = [i for i, x in db.kind['cutscene'].items() if x['map'] == m]
        for i in rec['cutscenes']:
            z = db.kind['cutscene'][i]['on'].get('zone')
            if z in pl:
                pl[z]['events'].append('cutscene:' + i)
        for e in rec['encounters']:
            if e.get('zone') in pl:
                pl[e['zone']]['events'].append('encounter:' + e['id'])
        rec['gossips'] = [i for i, x in db.kind['gossip'].items() if x['map'] == m]
        rec['chores'] = [i for i, x in db.kind['chore'].items() if x['map'] == m]
        rec['banters'] = [i for i, x in db.kind['banter'].items() if m in x.get('maps', [])]
        rec['quests'] = quests_of(c, m, rec)
        rec['places'] = list(pl.values()) + ([out_] if any(out_[k] for k in ('npcs', 'enemies', 'examines', 'objects', 'traps', 'secrets')) else [])
        its = collections.defaultdict(list)
        for i, L in c.item_src.items():
            for s in L:
                if s['map'] == m:
                    its[i].append(s)
        rec['items'] = {i: L for i, L in its.items() if db.item(i)}
        rec['status'] = S_UNUSED if m not in c.r.maps else S_DONE
        out.append(rec)
    c.maps = {r['id']: r for r in out}
    return out


def quests_of(c, m, rec):
    own = set()
    for i in rec['dialogues']:
        own |= set(c.dialogues[i]['flags_set'])
    own |= {f for x in rec['examines'] for k in ('success', 'fail') for f in x[k].get('unlock', [])}
    own |= {f for f, L in c.g.prod.items() for p in L if p['ref'].split(':')[1].split('/')[0] == m and not p['ref'].startswith(('dialogue', 'node', 'option'))}
    own |= {'map:' + m} | {'zone_cleared:' + z['zone'] for z in rec['zone_rewards']}
    out = {}
    for f in own:
        for u in c.g.cons.get(f, []):
            if u['ref'].startswith('quest:') and not u['neg']:
                out.setdefault(u['ref'][6:], set()).add(u['how'])
    return {k: sorted(v) for k, v in sorted(out.items())}


# ---------- 그림 ----------
def draw(c, rec, path):
    from PIL import Image, ImageDraw, ImageFont
    m = rec['id']
    E = c.db.eng[m]
    W, H = E['w'], E['h']
    k = 8 if W > 200 else 10 if W > 120 else 14 if W > 60 else 28
    im = Image.new('RGB', (W * k, H * k), (24, 24, 28))
    dr = ImageDraw.Draw(im)
    SURF = {'water': (70, 110, 150), 'deep_water': (38, 66, 110), 'ice': (150, 190, 210), 'fire': (190, 90, 40), 'grass': None}
    sf = {}
    for s, cs in (E['surface'] or {}).items():
        for q in cs:
            sf[tuple(q)] = s
    un = 0
    for y in range(H):
        for x in range(W):
            b = E['block'][y][x]
            h = ord(E['height'][y][x]) - 58
            r = E['reach'][y][x] if isinstance(E['reach'][y], (str, list)) else '1'
            if b in '#':
                col = (52, 48, 52)
            elif b == 'x':
                col = (30, 30, 34)
            else:
                g = min(232, 128 + h * 7)
                col = (g, int(g * .94), int(g * .78))
                if str(r) == '0':
                    col = (int(g * .55), int(g * .52), int(g * .5))
            s = sf.get((x, y))
            if s and SURF.get(s):
                col = SURF[s]
            dr.rectangle([x * k, y * k, x * k + k - 1, y * k + k - 1], fill=col)
            if b == 'o':
                dr.rectangle([x * k + 2, y * k + 2, x * k + k - 3, y * k + k - 3], outline=(80, 60, 40))
    F = os.path.join(ROOT, 'assets/fonts/NotoSansKR-Regular.otf')
    fs = ImageFont.truetype(F, 15)
    fb = ImageFont.truetype(F, 17)
    PAL = [(214, 90, 70), (80, 150, 210), (90, 170, 90), (200, 150, 50), (160, 100, 190), (60, 170, 170), (220, 120, 160)]
    lab = []
    for n, p in enumerate(c.places[m]):
        col = PAL[n % len(PAL)]
        cs = p['cells']
        for (x, y) in cs:
            for dx, dy, L in ((-1, 0, [0, 0, 0, k]), (1, 0, [k, 0, k, k]), (0, -1, [0, 0, k, 0]), (0, 1, [0, k, k, k])):
                if (x + dx, y + dy) not in cs:
                    dr.line([x * k + L[0], y * k + L[1], x * k + L[2], y * k + L[3]], fill=col, width=2)
        xs, ys = [q[0] for q in cs], [q[1] for q in cs]
        lab.append((min(xs) * k + 3, min(ys) * k + 1, p['name'] or p['id'], col))

    def mark(q, col, t, sq=False):
        x, y = q[0] * k + k / 2, q[1] * k + k / 2
        r = max(5, k * .55)
        (dr.rectangle if sq else dr.ellipse)([x - r, y - r, x + r, y + r], fill=col, outline=(255, 255, 255))
    for e in rec['figures']:
        mark(e['cell'], (214, 170, 80), '')
    for o in rec['objects']:
        if o['interactive']:
            mark(o['cell'], (150, 110, 60), '', True)
    for e in rec['examines']:
        mark(e['cell'], (90, 140, 220), '', True)
    for e in rec['traps']:
        mark(e['cell'], (240, 200, 40), '', True)
    for e in rec['secrets']:
        mark(e['cell'], (200, 80, 220), '', True)
    for e in rec['enemies']:
        mark(e['cell'], (200, 50, 50), '')
    for e in rec['npcs']:
        mark(e['cell'], (60, 170, 80), '')
    for x in rec['exits']:
        for q in x['cells']:
            mark(q, (240, 240, 240), '', True)
    used = []
    for x, y, t, col in lab:
        bb = dr.textbbox((x, y), t, font=fb)
        while any(not (bb[2] < u[0] or bb[0] > u[2] or bb[3] < u[1] or bb[1] > u[3]) for u in used) and y < H * k - 20:
            y += 20
            bb = dr.textbbox((x, y), t, font=fb)
        used.append(bb)
        dr.rectangle([bb[0] - 2, bb[1] - 1, bb[2] + 2, bb[3] + 2], fill=(20, 20, 24))
        dr.text((x, y), t, font=fb, fill=tuple(min(255, a + 60) for a in col))
    done = set()
    for x in rec['exits']:
        if x['cells']:
            q = x['cells'][0]
            t = '→ ' + c.db.map_name(x['to'])
            px, py = min(q[0] * k, W * k - len(t) * 15 - 6), min(max(0, q[1] * k - 24), H * k - 24)
            bb = dr.textbbox((px, py), t, font=fs)
            if t in done:
                continue
            done.add(t)
            dr.rectangle([bb[0] - 2, bb[1] - 1, bb[2] + 2, bb[3] + 2], fill=(240, 240, 240))
            dr.text((px, py), t, font=fs, fill=(20, 20, 20))
    # 범례
    leg = [('NPC·동료', (60, 170, 80)), ('적', (200, 50, 50)), ('굳은 사람·장면 인물', (214, 170, 80)), ('살펴보기', (90, 140, 220)), ('물체·장치·상자', (150, 110, 60)), ('함정', (240, 200, 40)), ('숨은 문', (200, 80, 220)), ('나가는 곳', (240, 240, 240))]
    LW = max(W * k, 900)
    big = Image.new('RGB', (LW, H * k + 34), (20, 20, 24))
    big.paste(im, (0, 0))
    d2 = ImageDraw.Draw(big)
    x = 8
    for t, col in leg:
        d2.ellipse([x, H * k + 11, x + 12, H * k + 23], fill=col, outline=(255, 255, 255))
        d2.text((x + 17, H * k + 6), t, font=fs, fill=(230, 230, 230))
        x += 30 + int(d2.textlength(t, font=fs))
    os.makedirs(os.path.dirname(path), exist_ok=True)
    big = big.quantize(96)
    big.save(path, optimize=True)
    return dict(cell_px=k, w=W * k, h=H * k)


def enemy_groups(rec):
    g = collections.OrderedDict()
    for e in rec['enemies']:
        g.setdefault((tuple(e['place'][:1]), e['name'], e['monster'], e['cond'], e['person']), []).append(e)
    return g


def page(c, r):
    F = DIR['map']
    db = c.db
    m = r['id']
    L = lambda k, i, t=None: c.link(k, i, F, t)
    npl = lambda p: ', '.join(p) if p else '구역 밖'
    o = ['# %s (%s)' % (ko(r['name']), m), '']
    o.append(table(['항목', '내용'], [['영어 이름', en(r['name'])], ['상태', '**%s**' % r['status'] + (' — 본편 어디에서도 들어오는 길이 없는 개발·시범 맵' if r['status'] == S_UNUSED else '')], ['위치', r['act']], ['크기', '%d×%d칸(층·굴 자리 포함%s)' % (r['size'][0], r['size'][1], ', 바깥 %d×%d' % (r['world_rect'][2], r['world_rect'][3]) if r['world_rect'] else '')],
                                         ['권장 레벨', '%s%s' % (int(r['area_level']) if r['area_level'] else '—', '(진행표 레벨 %s, 경험치 배율 %s)' % (r['pacing']['level'], r['pacing']['xp_rate']) if r['pacing'] else '')], ['빛', r['light']],
                                         ['실행 확인', ('줄거리 시뮬레이션 %s이(가) 지나감' % ', '.join(r['sim_routes'])) if r['sim_routes'] else '줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인)'], ['원본', '`%s`' % r['source']], ['기획 메모(원본 note_ko)', r['note_ko']]]))
    o += ['## 배치도', '', '![%s 배치도](images/%s.png)' % (ko(r['name']), m), '', '밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.', '', '## 이어진 맵', '']
    o.append(table(['나가는 곳', '도착', '도착 자리', '조건', '원본'], [[ko(x['name']) + (' %s' % x['cells'][0] if x['cells'] else ''), L('map', x['to']), '`%s`' % x['spawn'], x['cond'], '`%s`' % x['src']] for x in r['exits']]) + ('\n' + r['exits_note'] + '\n' if r['exits_note'] else '') if r['exits'] else '나가는 곳이 없다.\n')
    o.append(table(['들어오는 곳', '이름', '조건'], [[L('map', x['frm']) if x['frm'] else '—', ko(x['name']), x['cond']] for x in r['entries']]) if r['entries'] else ('들어오는 맵 이동이 없다. ' + ('새 게임이 여기서 시작한다.\n' if m == START_MAP else '긴 휴식(캠프로) 때 들어온다.\n' if m.startswith('camp') else '\n')))
    o += ['## 안의 장소', '']
    ex = {x['id']: x for x in r['examines']}
    ob = {x['id']: x for x in r['objects']}
    al = {x['spawn']: x for x in r['npcs'] + r['enemies']}
    for p in r['places']:
        o += ['### %s' % p['label'].replace('`', ''), '', '`%s` · %s%s%s%s' % (p['id'], {'zone': '구역', 'floor': '층·지하·굴', 'house': '건물 1층', 'outside': '나머지'}[p['kind']], ' · 어두움' if p['dark'] else '', ' · 이동 지점 ' + ', '.join(p['waypoints']) if p['waypoints'] else '', ' · `%s`' % p['src'] if p['src'] else ''), '']
        if p['note']:
            o += ['도면 메모: ' + p['note'], '']
        b = []
        if p['npcs']:
            g = collections.OrderedDict()
            for s in p['npcs']:
                e = al[s]
                g.setdefault(e['person'] or e['name'], []).append(e)
            b.append('사람: ' + '; '.join((L('npc', k) if k in c.people else k) + ('%s' % (' %d명' % len({x['spawn'] for x in v}) if len(v) > 1 else '')) + (' (%s)' % v[0]['cond'] if len({x['cond'] for x in v}) == 1 and v[0]['cond'] else ' (조건에 따라)' if any(x['cond'] for x in v) else '') for k, v in g.items()))
        if p['enemies']:
            g = collections.Counter((al[s]['name'], al[s]['cond']) for s in p['enemies'])
            b.append('적: ' + '; '.join('%s ×%d%s' % (k[0], n, ' (%s)' % k[1] if k[1] else '') for k, n in g.items()))
        if p['examines']:
            b.append('살펴볼 것: ' + ', '.join('%s(%s)' % (ko(ex[i]['name']), ex[i]['check']['ko']) for i in p['examines']))
        if p['objects']:
            g = collections.defaultdict(list)
            for i in p['objects']:
                g[ob[i]['kind']].append(i)
            b.append('물체·장치: ' + '; '.join('%s %d개(%s)' % (k, len(v), ', '.join('`%s`' % i for i in v[:8]) + (' 등' if len(v) > 8 else '')) for k, v in g.items()))
        if p['traps']:
            b.append('함정: ' + ', '.join('`%s`' % i for i in p['traps']))
        if p['secrets']:
            b.append('숨은 문: ' + ', '.join('`%s`' % i for i in p['secrets']))
        if p['links']:
            b.append('드나드는 길: ' + '; '.join('%s%s' % (ko(r['links'][j]['name']), ' 🔒' if r['links'][j]['bar'] else '') for j in p['links']))
        if p['events']:
            b.append('사건: ' + '; '.join(c.ref_ko(x, F) for x in p['events']))
        o += ['- ' + x for x in b] or ['- 배치된 콘텐츠 없음']
        o.append('')
    o += ['## 등장 인물', '', table(['인물', '자리', '칸', '세력', '등장 조건', '대화', '원본'], [[L('npc', e['person']) if e['person'] else e['name'], npl(e['place'][:1]), '%d,%d' % tuple(e['cell']), e['faction'], e['cond'] or '항상', L('dlg', e['dialogue']) if e['dialogue'] else '', '`%s`' % e['src'].split(':')[-1]] for e in r['npcs']]) if r['npcs'] else '없다.\n']
    if r['figures']:
        o += ['### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)', '', table(['id', '곁의 살펴보기', '자리', '칸', '등장 조건'], [['`%s`' % f['id'], f['label'], npl(f['place'][:1]), '%d,%d' % tuple(f['cell']), f['cond'] or '항상'] for f in r['figures']])]
    o += ['## 적', '']
    if r['enemies']:
        o.append(table(['자리', '적', '수', '등장 조건', '특징', '원본'], [[npl(k[0]), (L('npc', k[4]) if k[4] else k[1]) + ' (`%s`)' % k[2], len(v), k[3] or '항상', '; '.join(filter(None, ['매복' if any(e['ambush'] for e in v) else '', '순찰' if any(e['patrol'] for e in v) else '', 'HP %d%%에 물러남' % round(100 * v[0]['retreat'].get('at_hp', 0)) if v[0]['retreat'] else ''])), '`%s`' % v[0]['src'].split(':')[-1]] for k, v in enemy_groups(r).items()]))
    else:
        o.append('없다.\n')
    if r['encounters']:
        o += ['### 조우 덧붙임(증원·정예·전리품)', '']
        for e in r['encounters']:
            b = []
            if e.get('elite'):
                b.append('어려운 난이도 정예 배율 %s' % json.dumps(e['elite']))
            for w in e.get('waves', []):
                cd = [x for x in ('난이도 %s 이상' % w['min'] if w.get('min') else '', '`%s`가 살아 있으면' % w['caller'] if w.get('caller') else '', '`%s`가 있으면' % w['present'] if w.get('present') else '', cond_ko(w['when']) if w.get('when') else '', '파티가 %d명 이상' % w['party'] if w.get('party') else '') if x]
                b.append('%d라운드 증원%s: %s — 예고 「%s」 → 「%s」' % (w['round'], '(' + ', '.join(cd) + ')' if cd else '', ', '.join('%s ×%d' % (ko(db.kind['monster'][k]['name']), n) for k, n in collections.Counter(f['monster'] for f in w.get('foes', [])).items()) or ' · '.join(q for l in w.get('links', []) for q in links_ko(c, m, l)), ko(w.get('sign')), ko(w.get('text'))))
            for s in e.get('spoils', []):
                b.append('전리품: %s — `%s`가 지님' % (L('item', s['item']), s['on']))
            o += ['**%s** 구역 「%s」 `%s`' % (e['id'], c.zname(m, e['zone']), e['src']), ''] + ['- ' + x for x in b] + ['']
    zr = [z['zone'] for z in r['zone_rewards']]
    if zr:
        o += ['전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: ' + ', '.join('%s(`%s`)' % (next((p['label'] for p in r['places'] if p['id'] == z), z), z) for z in zr), '']
    o += ['## 살펴보기', '']
    if r['examines']:
        for x in r['examines']:
            o += ['**%s** `%s` — %s · 칸 %d,%d · %s%s · `%s`' % (ko(x['name']), x['id'], x['check']['ko'], x['cell'][0], x['cell'][1], npl(x['place'][:1]), ' · 조건 ' + x['cond'] if x['cond'] else '', x['src']), '']
            for k, t in (('success', '성공'), ('fail', '실패')):
                y = x[k]
                ex2 = []
                if y.get('unlock'):
                    ex2.append('켜지는 태그 ' + ', '.join(L('flag', f) for f in y['unlock']))
                if y.get('items'):
                    ex2.append('얻는 것 ' + ', '.join(L('item', i) for i in y['items']))
                if y.get('goal'):
                    ex2.append('배경 목표 `%s`' % y['goal'])
                for q in y:
                    if q not in ('text', 'unlock', 'items', 'goal'):
                        ex2.append('%s %s' % (q, json.dumps(y[q], ensure_ascii=False)))
                o += ['- %s: %s%s' % (t, ko(y.get('text')).replace('\n', ' ') or '(글 없음)', ' — ' + ' · '.join(ex2) if ex2 else '')]
            o.append('')
    else:
        o.append('없다.\n')
    io = [x for x in r['objects'] if x['interactive']]
    o += ['## 물체·장치·상자', '', table(['id', '종류', '자리', '칸', '내용', '원본'], [['`%s`' % x['id'], x['kind'], npl(x['place'][:1]), '%d,%d' % tuple(x['cell']), '<br>'.join(x['info_md']), '`%s`' % x['src'].split(':')[-1]] for x in io]) if io else '없다.\n']
    if len(io) < len(r['objects']):
        o += ['그 밖에 부술 수 있기만 한 물체 %d개(목록은 maps.json).' % (len(r['objects']) - len(io)), '']
    if r['links']:
        o += ['## 층·굴·지름길', '', table(['길', '되돌아오는 이름', '종류', '이쪽', '저쪽', '열리는 조건'], [[ko(x['name']), ko(x['name_b']), KIND_KO.get(x['kind'], x['kind']), '%s %d,%d' % (npl(x['place_a']), *x['a']), '%s %d,%d' % (npl(x['place_b']), *x['b']), ('%s쪽 끝에서만 열 수 있음 → %s<br>막힌 쪽 글: 「%s」<br>열릴 때: 「%s」' % ('이' if x['bar'].get('end', 'a') == 'a' else '저', L('flag', x['bar']['flag']), ko(x['bar'].get('text')), ko(x['bar'].get('open')))) if x['bar'] else '항상'] for x in r['links']])]
    o += ['## 숨은 것과 함정', '']
    b = ['숨은 %s `%s` 칸 %d,%d — 감지·조사 DC %d(%s)' % ('문' if x['door'] else '통로', x['id'], *x['cell'], x['dc_find'], npl(x['place'][:1])) for x in r['secrets']]
    b += ['압력판 `%s` 칸 %d,%d%s — %s%s' % (x['id'], *x['cell'], ' 발견 DC %d' % x['dc_find'] if x['dc_find'] else '', '; '.join(x['ko']), '(누르고 있는 동안)' if x['hold'] else '') for x in r['plates']]
    b += ['함정 `%s` 칸 %d,%d — 발견 DC %d, 해체 DC %d, 내성 %s, %s%s' % (x['id'], *x['cell'], x['dc_find'], x['dc_disarm'], '%s DC %d' % (ABIL.get(x['save']['ability']), x['save']['dc']) if x['save'] else '없음', ', '.join('%s %s' % (e.get('dice', ''), e.get('damage_type', e.get('id', e['type']))) for e in x['effects']), ' · 해체하면 ' + ', '.join('%s ×%d' % (L('item', i), n) for i, n in x['yields'].items()) if x['yields'] else '') for x in r['traps']]
    b += ['한쪽에서만 열리는 지름길: %s' % ko(x['name']) for x in r['links'] if x['bar']]
    b += ['판정으로만 드러나는 단서: %s(%s) → %s' % (ko(x['name']), x['check']['ko'], ', '.join('`%s`' % f for f in x['success']['unlock'])) for x in r['examines'] if x['success'].get('unlock')]
    o += (['- ' + x for x in b] or ['없다.']) + ['']
    if r['private_zones']:
        o += ['### 출입 제한 구역', '', table(['구역', '세력', '허락 조건', '경고'], [[c.zname(m, x['zone']), x['faction'], x['cond'], ko(x['warn'])] for x in r['private_zones']])]
    o += ['## 상태 변화', '']
    b = []
    for x in r['changes']:
        for e in x['effects']:
            t = e['type']
            s = ko(e.get('text')) if e.get('text') else ''
            rest = {k: v for k, v in e.items() if k not in ('type', 'text')}
            b.append([x['kind'] + ' ' + (L('flag', x['flag']) if x['kind'].startswith('깃발') else x['flag']), {'mark': '지도 표시', 'unlock': '자물쇠 열림', 'link': '장치', 'flood': '물', 'remove': '물체 사라짐', 'open': '문 열림'}.get(t, t), (s + ' ' if s else '') + (json.dumps(rest, ensure_ascii=False) if rest else ''), '`%s`' % x['src']])
    if b:
        o.append(table(['언제', '무엇', '내용', '원본'], b))
    if r['scenery']:
        o += ['화면이 바뀌는 것(규칙에는 영향 없음):', '', table(['조건', '바뀌는 것'], [[x['cond'], x['desc']] for x in r['scenery']])]
    fl = collections.defaultdict(list)
    for e in r['npcs'] + r['enemies']:
        for neg, a in raw_atoms(e['requires']):
            for f, off in a:
                fl[f].append(('사라짐: ' if neg != off else '나타남: ') + e['name'])
    for f in r['figures']:
        for neg, a in raw_atoms(f['requires']):
            for q, off in a:
                fl[q].append(('사라짐: ' if neg != off else '나타남: ') + '장면 인물 %s' % (f['label'] or f['id']))
    if fl:
        o += ['깃발에 따라 나타나거나 사라지는 인물:', '', table(['깃발', '바뀌는 인물'], [[L('flag', f) if is_flag_atom(f) else '`%s`' % f, '; '.join('%s%s' % (k, ' ×%d' % n if n > 1 else '') for k, n in collections.Counter(v).items())] for f, v in sorted(fl.items())])]
    for x in r['holds']:
        o += ['- 버티기 전투(구역 「%s」): %d라운드. %s 예고 「%s」 → 끝 「%s」 → 켜지는 깃발 %s' % (c.zname(m, x['zone']), x['rounds'], '조건 ' + cond_ko(x['when']) + '.' if x.get('when') else '', ko(x['sign']), ko(x['text']), ', '.join(L('flag', f) for f in x['set']))]
    for x in r['escapes']:
        o += ['- 빠져나갈 수 있는 전투(구역 「%s」, 세력 `%s`): 켜짐 %s 꺼짐 %s' % (c.zname(m, x['zone']), x['faction'], ', '.join(x.get('set', [])) or '없음', ', '.join(x.get('clear', [])) or '없음')]
    for x in r['allies']:
        o += ['- 함께 싸우는 아군: 세력 `%s`, 구역 「%s」, 조건 %s' % (x['faction'], c.zname(m, x['zone']), cond_ko(x.get('when', [])))]
    for x in r['arenas']:
        o += ['- 싸움터 장치 `%s`: %s' % (x['id'], json.dumps({k: v for k, v in x.items() if k not in ('id',)}, ensure_ascii=False))]
    if r['collapses']:
        o += ['- 무너지는 바닥 %d곳: %s' % (len(r['collapses']), ', '.join('`%s`' % x.get('id', '') for x in r['collapses']))]
    o += ['', '처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.', '']
    o += ['## 여기서 일어나는 일', '']
    ev_ = [['대화', L('dlg', i), '; '.join('%s%s' % (t['ko'].replace(ko(r['name']), '').strip(), ' — ' + t['cond'] if t.get('requires') else '') for t in c.dialogues[i]['triggers'] if t.get('map') == m)] for i in r['dialogues']]
    for i in r['cutscenes']:
        x = db.kind['cutscene'][i]
        ev_.append(['컷신', '[%s](../%s/cutscenes.md#%s)' % (i, DIR['event'], anchor(i)), '%s%s' % (json.dumps(x['on'], ensure_ascii=False), ' — ' + cond_ko(x['requires']) if x.get('requires') else '')])
    o.append(table(['종류', '이름', '언제'], ev_) if ev_ else '없다.\n')
    o += ['## 관련 퀘스트', '', table(['퀘스트', '여기서 진행되는 단계'], [[L('quest', q), ', '.join(v)] for q, v in r['quests'].items()]) if r['quests'] else '없다.\n']
    o += ['## 찾을 수 있는 아이템', '', table(['아이템', '어디서'], [[L('item', i), '<br>'.join(re.sub(r'^\[[^\]]*\]\([^)]*\): ', '', z) for z in b_item.collapse(c, S, F))] for i, S in sorted(r['items'].items(), key=lambda t: c.db.item_name(t[0]))]) if r['items'] else '없다.\n']
    amb = [['마을 사람 말', i, cond_ko(db.kind['gossip'][i].get('when')), '<br>'.join('%s: %s' % (c.enemy_name(m, db.kind['gossip'][i]['who'][x['by']]), ko(x['text'])) for x in db.kind['gossip'][i]['lines'])] for i in r['gossips']]
    amb += [['동료끼리의 말', i, cond_ko(db.kind['banter'][i].get('when')), '<br>'.join('%s: %s' % (c.pname(db.kind['banter'][i]['who'][x['by']]), ko(x['text'])) for x in db.kind['banter'][i]['lines'])] for i in r['banters']]
    if amb:
        o += ['## 지나가며 들리는 말', '', table(['종류', 'id', '조건', '원문'], amb)]
    return '\n'.join(o)


def write(c, recs):
    F = DIR['map']
    for r in recs:
        r['image'] = dict(file='images/%s.png' % r['id'], **draw(c, r, os.path.join(ARC, F, 'images', r['id'] + '.png')))
        c.w('%s/%s.md' % (F, r['id']), page(c, r))
    slim = []
    for r in recs:
        q = dict(r)
        q['objects'] = [{k: v for k, v in x.items() if k != 'info_md'} for x in r['objects']]
        slim.append(q)
    c.wj(F + '/maps.json', slim)
    c.wc(F + '/maps.csv', ['id', 'name_ko', 'name_en', 'act', 'status', 'width', 'height', 'area_level', 'places', 'npc_spawns', 'enemy_spawns', 'figures', 'examines', 'interactive_objects', 'traps', 'secrets', 'links', 'exits', 'dialogues', 'cutscenes', 'items', 'sim_routes', 'source'],
         [[r['id'], ko(r['name']), en(r['name']), r['act'], r['status'], *r['size'], r['area_level'], len(r['places']), len(r['npcs']), len(r['enemies']), len(r['figures']), len(r['examines']), sum(x['interactive'] for x in r['objects']), len(r['traps']), len(r['secrets']), len(r['links']), len(r['exits']), len(r['dialogues']), len(r['cutscenes']), len(r['items']), ' '.join(r['sim_routes']), r['source']] for r in recs])
    rows = []
    for r in recs:
        for k, L in (('npc', r['npcs']), ('enemy', r['enemies'])):
            rows += [[r['id'], k, e['spawn'], e['name'], e['monster'] or '', *e['cell'], ' > '.join(e['place']), e['cond'], e['dialogue'] or '', e['src']] for e in L]
        rows += [[r['id'], 'figure', f['id'], f['label'] or '', '', *f['cell'], ' > '.join(f['place']), f['cond'], '', f['src']] for f in r['figures']]
        rows += [[r['id'], 'examine', x['id'], ko(x['name']), '', *x['cell'], ' > '.join(x['place']), x['cond'], x['check']['ko'], x['src']] for x in r['examines']]
        rows += [[r['id'], 'object:' + x['kind'], x['id'], x['art'] or '', '', *x['cell'], ' > '.join(x.get('place', [])), '', ' / '.join(x['info']), x['src']] for x in r['objects']]
        rows += [[r['id'], 'trap', x['id'], '', '', *x['cell'], ' > '.join(x['place']), '', 'find %d disarm %d' % (x['dc_find'], x['dc_disarm']), x['src']] for x in r['traps']]
        rows += [[r['id'], 'secret', x['id'], '', '', *x['cell'], ' > '.join(x['place']), '', 'find %d' % x['dc_find'], x['src']] for x in r['secrets']]
    c.wc(F + '/map_contents.csv', ['map', 'type', 'id', 'name', 'monster', 'x', 'y', 'place', 'condition', 'detail', 'source'], rows)
    c.wc(F + '/places.csv', ['map', 'place', 'kind', 'name', 'name_from', 'cells', 'npcs', 'enemies', 'examines', 'objects', 'traps', 'secrets', 'events', 'source'], [[r['id'], p['id'], p['kind'], p['name'] or '', p['name_from'] or '', p['size'], ' '.join(p['npcs']), ' '.join(p['enemies']), ' '.join(p['examines']), ' '.join(p['objects']), ' '.join(p['traps']), ' '.join(p['secrets']), ' '.join(p['events']), p['src']] for r in recs for p in r['places']])
    by = {r['id']: r for r in recs}
    o = ['# 월드와 맵', '', '맵 %d개(본편 %d, 이어지지 않는 개발·시범 맵 %d), 안의 장소 %d곳.' % (len(recs), sum(r['status'] == S_DONE for r in recs), sum(r['status'] != S_DONE for r in recs), sum(len(r['places']) for r in recs)), '',
         '파일: [maps.json](maps.json) · [maps.csv](maps.csv) · [places.csv](places.csv) · [map_contents.csv](map_contents.csv)', '', '수는 엔진이 집 도면을 펴서 실제로 지은 맵에서 셌다. 맵 JSON에 바로 적힌 수보다 많다.', '', '## 맵 연결도', '', '점선은 조건이 있는 길이다. 양쪽이 서로 이어지면 겹화살표로 그렸다.', '', '```mermaid', world_graph(c, recs), '```', '']
    for a, L in ACT:
        o += ['## ' + a, '', table(['맵', '레벨', '장소', '인물', '적', '살펴보기', '장치·상자', '함정', '대화', '컷신', '상태'], [[c.link('map', i, F), by[i]['area_level'], len(by[i]['places']), len(by[i]['npcs']), len(by[i]['enemies']), len(by[i]['examines']), sum(x['interactive'] for x in by[i]['objects']), len(by[i]['traps']), len(by[i]['dialogues']), len(by[i]['cutscenes']), by[i]['status']] for i in L])]
    c.w(F + '/README.md', '\n'.join(o))


def world_graph(c, recs):
    G = ['flowchart LR']
    E = collections.OrderedDict()
    for r in recs:
        if r['dev']:
            continue
        for x in r['exits']:
            E.setdefault((r['id'], x['to']), []).append(x)
    for a, L in ACT:
        L = [i for i in L if i not in DEV_MAPS]
        if L:
            G.append('  subgraph %s' % ('g' + str(abs(hash(a)) % 7) if 0 else 'g%d' % [q for q, _ in ACT].index(a)) + '["%s"]' % a)
            G += ['    %s["%s"]' % (i, c.db.map_name(i)) for i in L]
            G.append('  end')
    done = set()
    for (a, b), L in E.items():
        if (a, b) in done or b in DEV_MAPS or a.startswith('camp'):
            continue
        cond = [x for x in L if x['requires'] or x.get('node')]
        t = '; '.join(sorted({x['cond'] if x['requires'] else '대화 ' + x['node'] for x in cond})) if len(cond) == len(L) else ''
        t = re.sub(r'[`"\[\]()]', '', t)
        two = (b, a) in E and not t and not any(x['requires'] or x.get('node') for x in E[(b, a)])
        if two:
            done.add((b, a))
        G.append('  %s %s %s' % (a, ('-. "%s" .->' % t[:60]) if t else '<-->' if two else '-->', b))
    G.append('  camp <-. "긴 휴식: 캠프로 갔다가 떠난 맵으로 돌아옴" .-> anywhere(["떠나온 맵"])')
    return '\n'.join(G)


if __name__ == '__main__':
    import b_dialogue
    c = Ctx()
    b_dialogue.build(c)
    b_item.build(c)
    R0 = build(c)
    write(c, R0)
    print(len(R0), sum(len(r['places']) for r in R0), {r['id']: list(r['quests']) for r in R0 if not r['dev']})
