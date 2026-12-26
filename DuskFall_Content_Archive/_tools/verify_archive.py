"""아카이브 검증: 원본을 추출기와 따로 다시 세어 아카이브와 견주고, 연결·JSON·그림을 확인한다. 돌리면 결과를 12절에 적는다."""
import json, os, re, glob, csv, collections, urllib.parse
HERE = os.path.dirname(os.path.abspath(__file__))
ARC = os.path.dirname(HERE)
ROOT = os.path.dirname(ARC)
J = lambda p: json.load(open(p, encoding='utf-8'))
A = lambda p: J(os.path.join(ARC, p))
norm = lambda t: re.sub(r'\s+', '', t)


def walk(o, f):
    if isinstance(o, dict):
        f(o)
        for v in o.values():
            walk(v, f)
    elif isinstance(o, list):
        for v in o:
            walk(v, f)


def lists(o, key):
    """맵 JSON 어디에 있든(도면 안까지) key 목록의 항목"""
    out = []

    def f(d):
        if isinstance(d.get(key), list):
            out.extend(x for x in d[key] if isinstance(x, dict) and ('id' in x))
    walk(o, f)
    return out


def run():
    R = []  # (항목, 원본 수, 아카이브 수, 빠진 것, 방법)

    def add(name, raw, got, miss, how):
        R.append(dict(item=name, source=raw, archive=got, missing=list(miss), how=how))
    # 대화
    dl = {}
    for p in glob.glob(ROOT + '/data/dialogues/*.json'):
        d = J(p)
        dl[d['id']] = d
    D = {d['id']: d for d in A('04_Dialogue_Database/dialogues.json')}
    add('대화', len(dl), len(D), sorted(set(dl) - set(D)), 'data/dialogues/*.json 파일')
    n0 = [(i, n['id']) for i, d in dl.items() for n in d['nodes']]
    n1 = {(i, n['id']) for i, d in D.items() for n in d['nodes']}
    add('대화 노드', len(n0), len(n1), ['%s/%s' % x for x in n0 if x not in n1], 'nodes[]')
    o0 = sum(len(n.get('options', [])) for d in dl.values() for n in d['nodes'])
    o1 = sum(len(n['options']) for d in D.values() for n in d['nodes'])
    add('선택지', o0, o1, [], 'options[]')
    bad, tot, badc = [], 0, []
    for i, d in dl.items():
        md = norm(open('%s/04_Dialogue_Database/%s.md' % (ARC, i), encoding='utf-8').read().replace('\\|', '|').replace('\n>', '\n').replace('<br>', ''))
        a = {n['id']: n for n in D[i]['nodes']}
        for n in d['nodes']:
            T = [n['text']['ko']] + [x['text']['ko'] for x in n.get('says', [])] + [x['line']['ko'] for x in n.get('auto', [])]
            for o in n.get('options', []):
                T += [o['text']['ko']] + [o[k]['ko'] for k in ('reply', 'fail_reply') if k in o]
            for t in T:
                tot += 1
                if norm(t) not in md:
                    bad.append('%s/%s 「%s」' % (i, n['id'], t[:30]))
            for x, y in zip(n.get('options', []), a[n['id']]['options']):
                if x['text'] != y['text'] or x.get('requires', []) != y['requires'] or any(x.get(k) != y.get(k) for k in ('goto', 'success', 'fail', 'cost_gold')) or (x.get('check') or {}).get('dc') != (y.get('check') or {}).get('dc') or len(x.get('effects', [])) != len(y['effects']):
                    badc.append('%s/%s/%d' % (i, n['id'], y['i']))
            if n['text'] != a[n['id']]['text'] or len(n.get('effects', [])) != len(a[n['id']]['effects']):
                badc.append('%s/%s' % (i, n['id']))
    add('대사와 선택지 글(원문 그대로)', tot, tot - len(bad), bad, '한국어 글이 문서에 한 글자도 빠짐없이 있는지')
    add('선택지의 조건·판정·이동·효과', o0 + len(n0), o0 + len(n0) - len(badc), badc, '원본 값과 dialogues.json 값을 하나씩 비교')
    # 그림
    bad = []
    for i, d in dl.items():
        g = re.search(r'```mermaid\n(.*?)\n```', open('%s/04_Dialogue_Database/%s.md' % (ARC, i), encoding='utf-8').read(), re.S).group(1)
        want = 1 + len(d.get('starts', [])) + sum(1 for n in d['nodes'] for o in n.get('options', []) for k in ('goto', 'success', 'fail') if o.get(k))
        got = len(re.findall(r'(?:-->|-\.->)', g))
        if want != got:
            bad.append('%s 원본 %d, 그림 %d' % (i, want, got))
    add('대화 흐름도의 화살표', len(dl), len(dl) - len(bad), bad, '원본의 이동 수와 그림의 화살표 수')
    # 맵
    mp = {}
    for p in glob.glob(ROOT + '/data/maps/*.json'):
        d = J(p)
        mp[d['id']] = d
    M = {m['id']: m for m in A('02_World_and_Maps/maps.json')}
    add('맵', len(mp), len(M), sorted(set(mp) - set(M)), 'data/maps/*.json 파일')
    for key, name, got in (('spawns', '배치된 인물과 적', lambda m: {x['spawn'] for x in m['npcs'] + m['enemies']} | {x['id'] for x in m['party_starts']}), ('figures', '인물상', lambda m: {x['id'] for x in m['figures']}), ('examines', '살펴보기', lambda m: {x['id'] for x in m['examines']}),
                           ('objects', '장치와 물체', lambda m: {x['id'] for x in m['objects']}), ('traps', '함정', lambda m: {x['id'] for x in m['traps']}), ('links', '지름길', None), ('secrets', '숨긴 곳', lambda m: {x['id'] for x in m['secrets']})):
        a, b, ms = 0, 0, []
        for i, d in mp.items():
            raw = lists(d, key)
            if key == 'links':  # 장치의 links와 이름이 같아 맵 최상위 것만 센다
                raw = [x for x in d.get('links', []) if isinstance(x, dict)]
                a, b = a + len(raw), b + len(M[i]['links'])
                if len(raw) > len(M[i]['links']):
                    ms.append('%s 원본 %d, 아카이브 %d' % (i, len(raw), len(M[i]['links'])))
                continue
            g = got(M[i])
            if key == 'spawns':  # 도착 자리(칸만 있는 배치)는 사람이 아니다
                ent = {x['id'] for x in raw if set(x) <= {'id', 'cell', 'facing', 'note_ko'}}
                raw = [x for x in raw if x['id'] not in ent or x['id'] in g]
            ids = {x['id'] for x in raw}
            a, b = a + len(ids), b + len(g)
            ms += ['%s/%s' % (i, x) for x in sorted(ids - g)]
        add(name, a, b, ms, '맵 JSON(도면 안까지) `%s`, 맵마다 id로 셈' % key)
    # 인물
    N = A('03_NPC_Database/npcs.json')
    sp = {(s['map'], s['spawn']) for p in N for s in p['spawns']}
    raw = [(i, s['id']) for i, d in mp.items() for s in lists(d, 'spawns') if any(k in s for k in ('dialogue', 'companion', 'story_id'))]
    add('말하거나 이야기에 이름이 있는 배치', len(raw), len([x for x in raw if x in sp]), ['%s/%s' % x for x in raw if x not in sp and not x[0].startswith('test_')], 'dialogue·companion·story_id가 있는 배치')
    who = {x for p in N for x in p['dialogues']}
    add('말하는 사람이 정해진 대화', len(dl), len(who), sorted(set(dl) - who), '대화마다 인물이 있는지. 해설이나 자리에 붙은 장면은 사람이 없다')
    # 퀘스트
    qf = [J(p) for p in [ROOT + '/data/content/quests.json'] + glob.glob(ROOT + '/data/content/regions/*.json')]
    q0 = {}
    for d in qf:
        for q in d.get('quests', []):
            q0[q['id']] = q
    Q = {q['id']: q for q in A('05_Quest_Database/quests.json')}
    add('퀘스트', len(q0), len(Q), sorted(set(q0) - set(Q)), 'quests.json과 지역 파일')
    add('퀘스트 단계', sum(len(q['steps']) for q in q0.values()), sum(len(q['steps']) for q in Q.values()), [], 'steps[]')
    # 아이템·주문·몬스터·클래스
    I = {i['id'] for i in A('07_Item_and_Equipment_Database/items.json')}
    ids = set()
    for p in glob.glob(ROOT + '/data/content/*.json') + glob.glob(ROOT + '/data/content/regions/*.json'):
        d = J(p)
        if isinstance(d, dict):
            for k in ('items', 'weapons', 'armor'):
                if isinstance(d.get(k), list):
                    ids |= {x['id'] for x in d[k] if isinstance(x, dict) and 'id' in x}
    add('아이템(글로 적힌 것)', len(ids), len(ids & I), sorted(ids - I), 'items·weapons·armor 목록(지역 파일 포함)')
    s0 = {x['id'] for x in J(ROOT + '/data/content/spells.json')['spells']}
    s1 = {x['id'] for x in A('08_Combat_and_Character_Database/spells.json')}
    add('주문', len(s0), len(s1), sorted(s0 - s1), 'spells.json')
    m0 = {J(p)['id'] for p in glob.glob(ROOT + '/data/monsters/*.json')}
    m1 = {x['id'] for x in A('08_Combat_and_Character_Database/monsters.json')}
    add('몬스터', len(m0), len(m1), sorted(m0 - m1), 'data/monsters/*.json')
    c0 = {J(p)['id'] for p in glob.glob(ROOT + '/data/classes/*.json')}
    c1 = {x['id'] for x in A('08_Combat_and_Character_Database/classes.json')}
    add('클래스', len(c0), len(c1), sorted(c0 - c1), 'data/classes/*.json')
    # 깃발: 데이터에서 set_flag로 켜는 것 모두
    f0 = set()
    for p in glob.glob(ROOT + '/data/**/*.json', recursive=True):
        if '/schema/' in p:
            continue
        walk(J(p), lambda d: f0.add(d['flag']) if d.get('type') == 'set_flag' and isinstance(d.get('flag'), str) else None)
    F = {f['id'] for f in A('10_World_State_and_Flags/flags.json')}
    add('대화와 효과가 켜는 깃발', len(f0), len(f0 & F), sorted(f0 - F), '데이터 전체의 set_flag')
    # 파일
    js = [p for p in glob.glob(ARC + '/**/*.json', recursive=True)]
    bad = []
    for p in js:
        try:
            J(p)
        except Exception as e:
            bad.append('%s %s' % (os.path.relpath(p, ARC), e))
    add('JSON 문법', len(js), len(js) - len(bad), bad, '파이썬 json으로 읽기')
    anc = {}

    def anchors(p):
        if p not in anc:
            s = set()
            cnt = collections.Counter()
            code = False
            for l in open(p, encoding='utf-8'):
                if l.startswith('```'):
                    code = not code
                m = None if code else re.match(r'#+ (.*)', l)
                if m:
                    t = re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', m.group(1)).strip().lower()
                    t = re.sub(r'[^\w\- ]', '', t).replace(' ', '-')
                    s.add(t if not cnt[t] else '%s-%d' % (t, cnt[t]))
                    cnt[t] += 1
                s |= set(re.findall(r'<a (?:id|name)="([^"]+)"', l))
            anc[p] = s
        return anc[p]
    n, bad = 0, []
    for p in glob.glob(ARC + '/**/*.md', recursive=True):
        t = re.sub(r'```.*?```', '', open(p, encoding='utf-8').read(), flags=re.S)
        for u in set(re.findall(r'\]\(([^)\s]+)\)', t)):
            if re.match(r'https?:', u) or not re.search(r'[./#]', u):
                continue
            n += 1
            f, _, h = u.partition('#')
            q = os.path.normpath(os.path.join(os.path.dirname(p), urllib.parse.unquote(f))) if f else p
            if not os.path.exists(q):
                bad.append('%s → %s' % (os.path.relpath(p, ARC), u))
            elif h and q.endswith('.md') and urllib.parse.unquote(h) not in anchors(q):
                bad.append('%s → %s(머리글 없음)' % (os.path.relpath(p, ARC), u))
    add('문서 사이 연결', n, n - len(bad), bad, '모든 상대 연결의 파일과 머리글')
    n, bad = 0, []
    for p in glob.glob(ARC + '/**/*.json', recursive=True):
        if '13_Raw_Data' in p:
            continue
        for s, l in set(re.findall(r'"((?:data|scripts|scenes|docs|tools)/[\w/.\-]+\.\w+):(\d+)"', open(p, encoding='utf-8').read())):
            n += 1
            q = os.path.join(ROOT, s)
            if not os.path.exists(q):
                bad.append(s)
            else:
                if q not in anc:
                    anc[q] = sum(1 for _ in open(q, encoding='utf-8'))
                if int(l) > anc[q]:
                    bad.append('%s:%s' % (s, l))
    add('원본 위치(파일:줄)', n, n - len(bad), bad, '적어 둔 위치의 파일과 줄이 있는지')
    return R


if __name__ == '__main__':
    for r in run():
        print('%-22s 원본 %6d 아카이브 %6d 빠짐 %d %s' % (r['item'], r['source'], r['archive'], len(r['missing']), r['missing'][:6]))
