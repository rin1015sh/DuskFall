"""11_Playtest_Scenarios — 최소 플레이 시험 계획. 갈래·조건·예상 결과는 모두 데이터에서 뽑고, 대화 시험은 run_cases.gd로 엔진에서 먼저 돌려 본다."""
from ctx import *
import rel, again, b_flow

TYPES = [('MP', '01_main_path', '본편 전체 진행'), ('DB', '02_dialogue_branches', '주요 대화 분기'), ('QA', '03_quest_alternatives', '퀘스트별 대안 경로'), ('LD', '04_npc_life_death', '인물의 생존과 사망'), ('HP', '05_hostile_peaceful', '적대와 평화'), ('IT', '06_item_branches', '아이템에 따른 분기'),
         ('UC', '07_unmet_conditions', '조건을 채우지 못했을 때'), ('SK', '08_skipped_content', '퀘스트를 미루거나 건너뛸 때'), ('MX', '09_combined_branches', '여러 분기가 겹칠 때'), ('EN', '10_endings', '결말')]
SIMD = os.path.join(ARC, '13_Raw_Data', 'sim')
LEVEL = {}
STAND = {'isern': ['ashbrook_vale', 'ember_road'], 'torvan': ['ashbrook_vale', 'vartan_march'], 'bruna': ['ashbrook_vale', 'vartan_march'], 'tis': ['ashbrook_vale', 'vartan_march'], 'leonic': ['vartan_march'], 'orso': ['vartan_march'], 'iren': ['vartan_march', 'house_of_evening', 'camp'], 'sayra': ['camp']}
ROUTE_KO = {'talk': '말로 푼다', 'fight': '모두 싸운다', 'min': '꼭 지나야 하는 곳만, 말로', 'min_fight': '꼭 지나야 하는 곳만, 싸워서', 'side': '여섯 지역을 말로', 'side_fight': '여섯 지역을 싸워서', 'solo': '동료 없이', 'leave': '동료가 떠난다', 'king': '왕의 편에 선다', 'seat': '왕의 자리에 앉는다', 'alt': '브루나·티스·레오닉과', 'black': '오드릭을 협박한다', 'dead': '토르방과 이세른이 죽은 채로', 'x_rite': '의식을 고쳐 쓴다', 'x_walk': '탑을 떠난다', 'x_erase': '해를 쥐고 끝을 지운다'}


def sims():
    S = {}
    for f in sorted(glob.glob(SIMD + '/*.json')):
        S[os.path.basename(f)[:-5]] = json.load(open(f, encoding='utf-8'))
    return S


def atoms_split(req):
    """조건 → (켤 깃발, 데려갈 동료, 그 밖에 채울 것, 꺼져 있어야 할 것)"""
    on, mates, etc, off = [], [], [], []
    for neg, al in atoms(req):
        if neg:
            off += al
            continue
        a = next((x for x in al if x.endswith('_in_party')), None) if not any(is_flag_atom(x) and not x.endswith('_in_party') for x in al) else next(x for x in al if is_flag_atom(x) and not x.endswith('_in_party'))
        if a is None:
            etc.append(cond_ko(['|'.join(al)]))
        elif a.endswith('_in_party'):
            mates.append(a[:-9])
        else:
            on.append(a)
    u = lambda L: list(dict.fromkeys(L))
    return u(on), u(mates), u(etc), u(off)


def after(c, fs, F, n=6):
    out = []
    for f in fs:
        for u in c.uses(f):
            t = ('꺼짐: ' if u['neg'] else '') + c.ref_ko(u['ref'], F) + ' — ' + clean(u['how'])
            if t not in out and not u['ref'].startswith('quest:'):
                out.append(t)
    return out[:n] + (['그 밖의 %d곳은 깃발 문서에 있다' % (len(out) - n)] if len(out) > n else [])


def start_cmd(c, m, flags, mates, npc_cell=None, load=True):
    lv = LEVEL.get(m, 6)
    fl = (' --flags=' + ','.join(flags)) if flags else ''
    go = ' --goto=%d,%d' % tuple(npc_cell) if npc_cell else ''
    need = [x for x in mates if m not in STAND.get(x, [])]
    if need and c.saves.get(m):
        return 'godot --path . -- --load=%s%s%s --debug=1' % (c.saves[m], fl, go)
    rc = [x for x in mates if x not in need]
    return 'godot --path . -- --map=%s --level=%d --create=0%s%s%s --debug=1' % (m, lv, ' --recruit=' + ','.join(rc) if rc else '', fl, go)


def test(c, code, **k):
    c.ntest[code] += 1
    d = dict(id='%s-%03d' % (code, c.ntest[code]), type=dict((a, t) for a, b, t in TYPES)[code], purpose='', start='', command='', need=[], actions=[], choices=[], expect=[], state=[], follow=[], on_fail=[], source=[], engine='', refs=[])
    d.update(k)
    c.tests.append(d)
    return d


def pick_trigger(D, m=None, req=()):
    T = D['triggers']
    T = [t for t in T if t.get('map') not in DEV_MAPS] or T
    if m:
        T = [t for t in T if t.get('map') == m] or T
    P, N = {a for neg, al in atoms(req) if not neg and len(al) == 1 for a in al}, {a for neg, al in atoms(req) if neg for a in al}

    def bad(t):  # 말머리 조건과 어긋나는 배치(예: 원장실의 세레이와 쉼터의 세레이)
        return sum(1 for neg, al in atoms(t['requires']) for a in al if neg and a in P or not neg and len(al) == 1 and a in N)
    return min(T, key=lambda t: (bad(t), t['type'] not in ('npc', 'on_enter'), len(t['requires']))) if T else None


def dlg_steps(c, d, nid, k=None):
    P = c.paths[d]
    path = P['options'].get((nid, k)) if k is not None else P['nodes'].get(nid)
    if not path:
        return None
    T = {n['id']: n for n in c.dialogues[d]['nodes']}
    steps = []
    req = []
    first = path[0][0]
    for s in c.dialogues[d]['starts']:
        if s['node'] == first and first != c.dialogues[d]['start']:
            req += next(x['requires'] for x in c.db.dlg[d]['starts'] if x['node'] == first)
            break
    for x in [y for y in path if len(y) == 3] + ([(nid, k, 'success' if T[nid]['options'][k].get('success') else 'goto')] if k is not None else []):
        o = T[x[0]]['options'][x[1]]
        req += o['requires']
        steps.append(dict(node=x[0], i=x[1], roll=0 if not o['check'] else 1 if x[2] == 'fail' else 20, text=ko(o['text']), check=o['check']['ko'] if o['check'] else '', gold=o['cost_gold'] or 0, res=x[2]))
    return steps, req


def dlg_test(c, code, purpose, d, nid, k, expect, F, fight=False, extra=(), m=None):
    r = dlg_steps(c, d, nid, k)
    if r is None:
        return None
    steps, req = r
    D = c.dialogues[d]
    t = pick_trigger(D, m, req)
    if t is None:
        return None
    on, mates, etc, off = atoms_split(t['requires'] + req + list(extra))
    mp = t.get('map') or 'camp'
    cell = None
    if t['type'] == 'npc':
        cell = [int(v) for v in t['cell']]
        how = '%s에게 말을 건다.' % c.pname(t['person'])
    else:
        how = '%s.' % re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', t['ko'])
    rt = next((q.get('retreat') for q in c.db.map[mp]['spawns'] if t.get('npc') == q['id']), None) if fight and mp in c.db.map else None
    for f in expect:  # 이미 켜 두면 확인이 안 된다
        if f in on:
            on.remove(f)
    x = test(c, code, purpose=purpose, start='%s · 켜져 있어야 할 깃발: %s%s' % (c.db.map_name(mp), ', '.join('`%s`' % f for f in on) or '없음', (' · 꺼져 있어야 할 깃발: ' + ', '.join('`%s`' % f for f in off[:6])) if off else ''),
             command=start_cmd(c, mp, on, mates, cell), need=[c.pname(q) + '이(가) 파티에 있어야 한다' for q in mates] + etc + ['금화 %d' % s['gold'] for s in steps if s['gold']], actions=[how] + (['이어지는 전투에서 이긴다.'] if fight else []) + (['상대는 HP %d%%에서 물러난다(`%s`).%s' % (rt['at_hp'] * 100, ', '.join(rt.get('set', [])), ' 무릎을 꿇었을 때 더 때리면 죽는다. 죽어야 켜지는 깃발은 이렇게 확인한다.' if rt.get('mercy') else ' 죽어야 켜지는 깃발은 그 HP에 닿기 전에 한 번에 쓰러뜨려야 확인된다.')] if rt and rt.get('at_hp') else []),
             choices=['%s → %d번 「%s」%s' % (s['node'], s['i'] + 1, md(s['text']), ' (판정 %s — %s)' % (s['check'], '실패' if s['roll'] == 1 else '성공') if s['check'] else '') for s in steps],
             expect=['%s 노드에 닿는다%s' % (nid, ': 「%s」' % md(ko(next(n for n in D['nodes'] if n['id'] == nid)['text'])[:80]) if k is None else '')] + (['전투가 시작된다'] if fight else []), state=['`%s` 켜짐' % f for f in expect], follow=after(c, expect, F),
             on_fail=['%s 조건과 %s 노드의 효과를 본다' % (d, nid)], source=[t['src']] + [n['src'] for n in D['nodes'] if n['id'] == nid], refs=['dlg:' + d] + (['map:' + mp] if mp in c.db.map else []))
    x['_case'] = dict(id=x['id'], map=mp, npc=t['npc'] if t['type'] == 'npc' else (t.get('npc') or '') if t['type'] == 'on_enter' and t.get('npc') in {s['id'] for s in c.db.map[mp]['spawns']} else '', dialogue=d, flags=on, recruit=mates, steps=[dict(node=s['node'], i=s['i'], roll=s['roll']) for s in steps], expect=[] if fight else expect, etc=bool(etc))
    return x


# ---------- 갈래마다 ----------
def recommended(c, S):
    K = [f for g in again.GROUPS for f in g] + ['player_kept_endings', 'player_erased_endings', 'square_passed', 'gate_open']
    left = {f for f in K if any(f in s['flags'] for s in S.values())}
    c.key_uncovered = [f for f in dict.fromkeys(K) if f not in left]
    out = []
    while left:
        b = max(sorted(S), key=lambda r: len(left & set(S[r]['flags'])))
        g = left & set(S[b]['flags'])
        out.append((b, sorted(g)))
        left -= g
    for b in ('min', 'side'):
        if b in S and b not in [x for x, _ in out]:
            out.append((b, []))
    return out


def route_rows(c, s):
    """시뮬레이션 기록 → 맵 차례대로 (대화, 고를 말)"""
    maps = [r['map'] for r in s['rows'] if r['when'] == 'arrive']
    by, seq = collections.OrderedDict(), []
    for t in s['talks']:
        m_ = re.match(r'(\w+) \((\w+), (\w+)\): (.*)', t)
        d, m, why, path = m_.groups()
        p = path.split('→')
        if d.startswith('camp_') and len(p) <= 2:
            continue
        T = {n['id']: n for n in c.dialogues[d]['nodes']}
        ch = []
        for a, b in zip(p, p[1:]):
            o = next((o for o in T[a]['options'] if b in (o.get('goto'), o.get('success'))), None)
            f = False
            if o is None:
                o = next((o for o in T[a]['options'] if o.get('fail') == b), None)
                f = True
            if o:
                ch.append('%d번 「%s」%s' % (o['i'] + 1, md(lab30(ko(o['text']))), ' [%s %s]' % (o['check']['ko'], '실패' if f else '성공') if o['check'] else ''))
        fl = [f for f in c.dialogues[d]['flags_set'] if any(f == e.get('flag') for q in p for e in T[q]['effects'] if e['type'] == 'set_flag')]
        seq.append((m, d, ch, fl, why))
    return maps, seq


def lab30(t):
    t = clean(t)
    return t if len(t) <= 34 else t[:33] + '…'


def main_path(c, S, F):
    c.runs = recommended(c, S)
    for b, g in c.runs:
        s = S[b]
        maps, seq = route_rows(c, s)
        L = ['%s(레벨 %d)' % (c.db.map_name(m), r['level']) for m, r in [(r['map'], r) for r in s['rows'] if r['when'] == 'arrive']]
        test(c, 'MP', purpose='%s (경로 %s)' % (ROUTE_KO[b], b), start='새 게임. 초소 지하 감방, 1레벨, 혼자', command='godot --path . -- --map=tithe_cells --create=0 --debug=1', need=['동료: ' + ('받지 않는다' if b == 'solo' else '아래 표에서 합류하는 동료')], actions=['맵 차례: ' + ' → '.join(L), '이기는 전투 %d번: %s' % (len(s['fights']), '; '.join(fight_ko(c, x) for x in s['fights']))],
             choices=['[%s](routes/%s.md)에 대화마다 고를 말을 차례대로 적었다' % (b, b)], expect=['끝까지 막힘 없이 간다', '에필로그 장면: ' + s['end'].replace('에필로그: ', '')], state=(['이 경로에서 처음 확인하는 큰 결과: ' + ', '.join('`%s`' % f for f in g)] if g else []) + ['켜진 깃발 %d개. 전체는 `13_Raw_Data/sim/%s.json`' % (len(s['flags']), b)],
             follow=['결말 시험 EN'], on_fail=['경로 문서에서 처음 어긋난 대화를 찾고 그 대화 문서의 조건을 본다'], source=['13_Raw_Data/sim/%s.json' % b], engine='엔진 통주행에서 막힘과 이상 %d건' % len(s['bugs']))


def fight_ko(c, x):
    m = re.match(r'(\w+)/(\w+) 레벨 (\d+): (.*)', x)
    if not m:
        return x
    a, z, l, e = m.groups()
    e = ', '.join('%s %s' % (ko(c.db.kind['monster'].get(q.split(' x')[0], {}).get('name', q)) or q.split(' x')[0], q.split(' x')[-1]) for q in e.split(', '))
    return '%s·%s(%s)' % (c.db.map_name(a), clean(c.zname(a, z)), e)


def branches(c, F):
    for g, nm in zip(again.GROUPS, b_flow.GNAME):
        for f in g:
            done = set()
            for p in rel.prods(c, f):
                if p['kind'] in ('node', 'option') and p['ref'] not in done:
                    done.add(p['ref'])
                    v = p['ref'].partition(':')[2].split('/')
                    dlg_test(c, 'DB', '%s: %s' % (nm, f), v[0], v[1], int(v[2]) if len(v) == 3 else None, [f], F, p['fight'])


def quests(c, F):
    for q in c.quests.values():
        ends = [s for s in q['steps'] if s['completes'] or s['fails']]
        rows, st, src = [], [], [q['source']]
        maps = []
        for s in ends:
            how = []
            for x in s['flags']:
                if x['neg']:
                    how.append('`%s`이(가) 꺼져 있을 때' % x['flag'])
                    continue
                for p in x['producers'][:3]:
                    how.append(plain_prod(c, p))
                    maps += p['maps'][:1]
                if len(x['producers']) > 3:
                    how.append('그 밖의 %d가지' % (len(x['producers']) - 3))
                if not x['producers']:
                    how.append('켜는 곳이 없음(문제 감사 참고): `%s`' % x['flag'])
            rows.append('%s `%s` 「%s」: %s' % ('완료' if s['completes'] else '실패', s['id'], md(ko(s['text'])[:60]), ' / '.join(how)))
            st += ['`%s`' % x['flag'] for x in s['flags'] if not x['neg']]
        m = collections.Counter(maps).most_common(1)[0][0] if maps else 'tithe_cells'
        starts = [plain_prod(c, p) for x in q['start'] for p in x['producers'][:2]][:4]
        test(c, 'QA', purpose='%s: 끝나는 길 %d가지' % (ko(q['name']), len(ends)), start='퀘스트가 시작된 상태. 시작하는 곳: ' + ' / '.join(starts), command=start_cmd(c, m, [], []), need=['첫 갈림길 앞에서 F5로 저장하고, 결말마다 F8로 되돌린다'], actions=rows, choices=['정확한 말은 %s의 단계 표와 흐름도에 있다' % c.link('quest', q['id'], F)],
             expect=['일지에 그 단계의 글이 나오고 퀘스트가 끝난 것으로 옮겨간다', '보상: ' + ('; '.join(q['rewards_ko']) if q.get('rewards_ko') else '퀘스트 문서의 보상 표')], state=['다음 가운데 고른 길의 것만 켜진다: ' + ', '.join(dict.fromkeys(st))], follow=['이어지는 퀘스트: ' + ', '.join(c.link('quest', x, F) for x in list(q['related_quests'])[:6])] if q['related_quests'] else ['없음'],
             on_fail=['단계 조건은 %s에서 본다' % q['source']], source=src, refs=['quest:' + q['id'], 'map:' + m], engine='시뮬레이션에서 끝난 경로: ' + (', '.join(q['sim_done']) if q.get('sim_done') else '없음'))


def plain_prod(c, p):
    w = c.pname(p['npcs'][0]) + ' ' if p['npcs'] else ''
    if p['kind'] in ('node', 'option'):
        v = p['ref'].partition(':')[2]
        return '%s대화 `%s`%s%s' % (w, v, ' 「%s」' % md(lab30(p['text'])) if p['text'] else '', ' 전투 뒤' if p['fight'] else '')
    return re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', c.ref_ko(p['ref'])) + '(%s)' % clean(p['how'])


def life(c, F):
    for i, p in sorted(c.people.items()):
        if p['group'] or i in COMPANIONS:
            continue
        for st in ('dead_', 'spared_'):
            f = st + i
            us = [u for u in c.uses(f) if not u['ref'].startswith('name_line:')]
            own = {'spawn:%s/%s' % (m, s['id']) for m, s in p['spawns']}
            other = [u for u in us if u['ref'] not in own]
            ps = rel.prods(c, f)
            if not ps or not us:
                continue
            m = next((x['maps'][0] for x in ps if x['maps']), None)
            sp = next(((a, s) for a, s in p['spawns'] if a == m), p['spawns'][0] if p['spawns'] else None)
            if not sp:
                continue
            m, s = sp
            on, mates, etc, off = atoms_split(s.get('when', []))
            later = [c.ref_ko(r, F) for r in sorted(own) if r != 'spawn:%s/%s' % (m, s['id'])]
            exp = ['%s: %s' % (c.ref_ko(u['ref'], F), '달라지거나 나오지 않는다' if u['neg'] else '나온다') for u in other]
            test(c, 'LD', purpose='%s을(를) %s' % (c.pname(i), '죽인다' if st == 'dead_' else '비살상으로 쓰러뜨린다'), start='%s%s' % (c.db.map_name(m), ' · 켤 깃발: ' + ', '.join('`%s`' % x for x in on) if on else ''), command=start_cmd(c, m, on, mates, [int(v) for v in s['cell']]), need=['대조를 위해 공격 전에 F5로 저장'],
                 actions=['%s을(를) 공격해 쓰러뜨린다%s.' % (c.pname(i), '' if st == 'dead_' else '(마지막 일격은 비살상)'), '전투가 끝난 뒤 관련된 맵과 인물을 확인한다.'], choices=['없음'], expect=exp or ['다른 콘텐츠의 변화는 없다'], state=['`%s` 켜짐' % f],
                 follow=['다음 자리에 다시 나오지 않는다: ' + ', '.join(later)] if later and st == 'dead_' else [], on_fail=['`scripts/rules/battle_results.gd`의 dead_/spared_ 기록과 배치의 `story_id`를 본다'], source=[find_line(c.db.msrc[m], s['id'])], refs=['npc:' + i, 'flag:' + f, 'map:' + m])


def hostile(c, F):
    for d, D in c.dialogues.items():
        if not D['triggers'] or all(t.get('map') in DEV_MAPS for t in D['triggers']):
            continue
        H, P = [], []
        for n in D['nodes']:
            for o in [None] + n['options']:
                E = n['effects'] if o is None else o['effects']
                if any(e['type'] == 'hostile' for e in E):
                    H.append((n['id'], None if o is None else o['i']))
                elif any(e['type'] == 'pacify' for e in E):
                    P.append((n['id'], None if o is None else o['i']))
        if not H:
            continue
        if not P:
            hn = {a for a, b in H if b is None}
            P = [(n['id'], None) for n in D['nodes'] if n['end'] and n['id'] not in hn][:2]
        who = c.pname(D['npcs'][0]) if D['npcs'] else d
        for tag, L in (('싸우게 되는 길', H), ('싸우지 않는 길', P)):
            for nid, k in L:
                T = next(n for n in D['nodes'] if n['id'] == nid)
                E = T['effects'] if k is None else T['options'][k]['effects']
                fs = [e['flag'] for e in E if e['type'] == 'set_flag']
                rf = [f for e in E if e['type'] == 'result_flags' for f in e['flags']]
                x = dlg_test(c, 'HP', '%s(%s): %s' % (who, d, tag), d, nid, k, fs, F, tag == '싸우게 되는 길')
                if x and tag == '싸우게 되는 길':
                    x['state'] = ['`%s` 켜짐(대화 때)' % f for f in fs] + ['`%s` 켜짐(이긴 뒤)' % f for f in rf] or ['새 깃발 없음']
                    x['follow'] = after(c, fs + rf, F)
                    x['_case']['expect'] = fs
                elif x and not x['state']:
                    x['state'] = ['새 깃발 없음. 상대가 적으로 바뀌지 않는다']


def items(c, F):
    for i in c.items.values():
        us = [u for u in i['uses'] if u['ref'].split(':')[0] in ('option', 'node', 'object', 'examine')]
        if not us or i['status'] == S_UNUSED and not i['uses']:
            continue
        for ref in dict.fromkeys(u['ref'] for u in us):
            k, _, v = ref.partition(':')
            src = [s['how'] + ' ' + re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', c.ref_ko(s['ref'])) if s.get('ref') else s.get('how', '') for s in i['sources'][:3]]
            if k in ('option', 'node'):
                a = v.split('/')
                x = dlg_test(c, 'IT', '%s을(를) 지니고 있을 때' % ko(i['name']), a[0], a[1], int(a[2]) if len(a) == 3 else None, [], F)
                if x:
                    x['command'] += ' --give=' + i['id']
                    x['need'] = [ko(i['name'])] + [q for q in x['need'] if ko(i['name']) not in q]
                    x['expect'].append('같은 자리에서 물건 없이 말을 걸면 이 선택지가 없거나 물건이 줄지 않는다')
                    x['state'] = ['소지품에서 %s 하나가 줄어드는지 본다' % ko(i['name'])]
                    x['follow'] = ['얻는 곳: ' + '; '.join(src)]
                    x['_case'] = None
            else:
                m, o = v.split('/')
                ob = next((x for x in c.maps[m]['objects'] if x['id'] == o), None)
                test(c, 'IT', purpose='%s(으)로 %s 열기' % (ko(i['name']), o), start=c.db.map_name(m), command=start_cmd(c, m, [], [], [int(q) for q in ob['cell']] if ob else None) + ' --give=' + i['id'], need=[ko(i['name'])], actions=['`%s`을(를) 누른다. 물건을 지닌 때와 아닌 때를 모두 본다.' % o], choices=['없음'],
                     expect=['지니면 판정 없이 열린다', '없으면 자물쇠 판정이나 부수기를 해야 한다'], state=['칸이 열린다'], follow=['얻는 곳: ' + '; '.join(src)], on_fail=['맵 데이터의 `lock.key`를 본다'], source=[ob['src'] if ob else ''], refs=['item:' + i['id'], 'map:' + m])


def unmet(c, F):
    for m, d in c.db.map.items():
        if m in DEV_MAPS:
            continue
        for t in d.get('transitions', []):
            if t.get('requires'):
                test(c, 'UC', purpose='%s에서 %s(으)로 가는 길이 잠겨 있을 때' % (c.db.map_name(m), c.db.map_name(t['to'])), start='%s. 다음 조건을 채우지 않은 상태: %s' % (c.db.map_name(m), cond_ko(t['requires'])), command=start_cmd(c, m, [], []), need=[], actions=['그 맵 이동 자리로 간다.', '조건을 켠 뒤 다시 간다: `--flags=%s`' % ','.join(atoms_split(t['requires'])[0])], choices=['없음'],
                     expect=['조건이 없으면 이동하지 않는다' + (': 「%s」' % ko(t['locked_text']) if t.get('locked_text') else ''), '조건을 채우면 이동한다'], state=['바뀌는 깃발 없음'], follow=[c.link('map', t['to'], F)], on_fail=['맵 데이터의 `transitions[].requires`를 본다'], source=[find_line(c.db.msrc[m], t['to'])], refs=['map:' + m, 'map:' + t['to']])
        rows, src = [], []
        for i, D in c.dialogues.items():
            if D['maps'][:1] != [m]:
                continue
            for n in D['nodes']:
                for o in n['options']:
                    if o['requires'] and any(not neg for neg, al in atoms(o['requires'])):
                        rows.append('%s/%s %d번 「%s」: %s' % (c.link('dlg', i, F), n['id'], o['i'] + 1, md(lab30(ko(o['text']))), o['cond']))
        if rows:
            test(c, 'UC', purpose='%s: 조건이 없으면 보이지 않아야 할 말 %d개' % (c.db.map_name(m), len(rows)), start='%s. 깃발을 켜지 않은 상태' % c.db.map_name(m), command=start_cmd(c, m, [], []), need=['기본 파티(파이터, 로그)'], actions=['아래 대화를 열어 그 말이 보이지 않는지 본다. 이야기 순서를 거스르지 않고 확인하려면 새 게임에서 그 맵에 처음 닿았을 때 본다.'], choices=rows,
                 expect=['조건을 채우지 않으면 목록에 나오지 않는다. 회색으로도 보이지 않는다', '조건을 채우면 나온다'], state=['바뀌는 깃발 없음'], follow=[], on_fail=['선택지의 `requires`를 본다'], source=['data/dialogues'], refs=['map:' + m], engine='모든 선택지를 조건 없음과 조건 채움으로 한 번씩 실행했다(`13_Raw_Data/engine/dialogue_exec.json`의 visible_empty, visible_met)')
        lk = [o for o in c.maps[m]['objects'] if o.get('lock')]
        if lk:
            test(c, 'UC', purpose='%s: 잠긴 물건 %d개' % (c.db.map_name(m), len(lk)), start=c.db.map_name(m), command=start_cmd(c, m, [], []), need=['열쇠 없이'], actions=['`%s` 칸 %d,%d: DC %s%s' % (o['id'], *[int(v) for v in o['cell']], o['lock'].get('dc', '없음'), ', 열쇠 ' + (c.db.item_name(o['lock']['key']) if c.db.item(o['lock']['key']) else o['lock']['key'] + '(정의되지 않은 아이템)') if o['lock'].get('key') else '') for o in lk], choices=['없음'],
                 expect=['열쇠가 없으면 자물쇠 따기 판정을 한다', '실패하면 열리지 않는다'], state=['열린 물건만 상태가 바뀐다'], follow=[], on_fail=['맵 데이터의 `lock`을 본다'], source=[lk[0]['src']], refs=['map:' + m])


def skipped(c, F):
    B = [('act2_started', '2막으로 넘어가면'), ('act3_started', '3막으로 넘어가면')] + [('bell_%d' % k, '종이 %d번 울리면' % k) for k in range(1, 8)]
    for f, t in B:
        L = [u for u in c.uses(f) if u['neg']]
        P = [u for u in c.uses(f) if not u['neg']]
        if not L and not P:
            continue
        ps = rel.prods(c, f)
        m = 'amber_fields' if f != 'act3_started' else 'calledan'
        test(c, 'SK', purpose='%s 닫히는 것과 새로 열리는 것' % t, start='앞의 곁가지 퀘스트를 하나도 하지 않은 상태', command=start_cmd(c, m, [f], []), need=['비교를 위해 넘어가기 전에 저장'], actions=['넘어가게 하는 일: ' + ' / '.join(plain_prod(c, p) for p in ps[:3]), '넘어간 뒤 아래 자리를 확인한다.'], choices=['없음'],
             expect=['사라지거나 닫힌다: ' + c.ref_ko(u['ref'], F) for u in L[:25]] + (['그 밖의 %d곳' % (len(L) - 25)] if len(L) > 25 else []) + ['열린다: ' + c.ref_ko(u['ref'], F) for u in P[:12]] + (['그 밖의 %d곳' % (len(P) - 12)] if len(P) > 12 else []), state=['`%s` 켜짐' % f], follow=[c.link('flag', f, F)], on_fail=['각 자리의 `when`을 본다'], source=[p['at'] for p in ps[:3]], refs=['flag:' + f])
    main = ['tithe_cells', 'ashbrook_vale', 'ember_road', 'vartan_march', 'amber_fields', 'calledan', 'gnomon']
    skip = [m for m in b_flow.SPINE + b_flow.SIDE if m not in main]
    S = c.sims.get('min')
    for m in skip:
        q = [x for x in c.quests.values() if any(p['maps'][:1] == [m] for s in x['steps'] for y in s['flags'] for p in y['producers'])]
        fl = [f for f in c.g.prod if any(p['maps'] == [m] for p in rel.prods(c, f)) and any(u['ref'].split(':')[0] in ('option', 'dialogue', 'spawn', 'epilogue') and not u['ref'].split(':')[1].startswith(m) for u in c.uses(f))]
        test(c, 'SK', purpose='%s을(를) 아예 들르지 않는다' % c.db.map_name(m), start='이 맵에 가지 않고 본편을 끝까지 간다', command='godot --path . -- --map=calledan --level=%d --create=0 --flags=act2_started,act3_started,knows_wick --debug=1' % LEVEL.get('calledan', 8), need=[], actions=['칼레단부터 결말까지 간다. 최소 경로 [min](routes/min.md)이 같은 조건이다.'], choices=['없음'],
             expect=['본편이 막히지 않는다', '끝나지 않은 채 남는 퀘스트: ' + (', '.join(c.link('quest', x['id'], F) for x in q) or '없음')], state=['다른 맵이 읽는 깃발 가운데 꺼진 채 남는 것: ' + (', '.join('`%s`' % f for f in fl[:14]) + (' 외 %d개' % (len(fl) - 14) if len(fl) > 14 else '') if fl else '없음')], follow=['에필로그에 이 지역 장면이 나오지 않는다'], on_fail=['칼레단과 해시계탑의 조건을 본다'], source=['data/maps/%s.json' % m], refs=['map:' + m], engine='최소 경로 시뮬레이션에서 확인' if S and m not in {r['map'] for r in S['rows']} else '')


def mixed(c, F):
    def orig(f):
        return {p['ref'].partition(':')[2].split('/')[0] for p in rel.prods(c, f)}
    big = {f for g in again.GROUPS for f in g} | {f for f in c.g.prod if re.match(r'(dead|spared)_', f) and rel.prods(c, f)} | {f for f in c.g.prod if any(u['ref'].startswith(('epilogue:', 'quest:')) for u in c.uses(f))}
    C = []
    for i, D in c.dialogues.items():
        if all(t.get('map') in DEV_MAPS for t in D['triggers']):
            continue
        for n in D['nodes']:
            for o in n['options']:
                C.append(('option:%s/%s/%d' % (i, n['id'], o['i']), o['requires'], o['src'], '말 「%s」이(가) 나온다' % md(lab30(ko(o['text'])))))
        for s in c.db.dlg[i].get('starts', []):
            C.append(('dialogue:' + i, s['requires'], D['source'], '대화가 `%s` 노드에서 시작한다' % s['node']))
        for t in D['triggers']:
            if t['type'] != 'npc':
                C.append(('dialogue:' + i, t['requires'], t['src'], '대화 `%s`이(가) 저절로 열린다' % i))
    for m, d in c.db.map.items():
        if m not in DEV_MAPS:
            for s in d['spawns']:
                C.append(('spawn:%s/%s' % (m, s['id']), s.get('when', []), find_line(c.db.msrc[m], s['id']), '%s이(가) 나온다' % clean(c.enemy_name(m, s['id']))))
    seen = set()
    for ref, req, src, what in C:
        A = [(neg, a) for neg, al in atoms(req) for a in al if a in big]
        fs = list(dict.fromkeys(a for _, a in A))
        dd = ref.partition(':')[2].split('/')[0]
        os_ = [orig(f) - {dd} for f in fs]
        if len(fs) < 2 or len({tuple(sorted(o)) for o in os_ if o}) < 2:
            continue
        key = (tuple(sorted(req)), dd)
        if key in seen:
            continue
        seen.add(key)
        on, mates, etc, off = atoms_split(req)
        m = dd if ref.startswith('spawn:') else next((x for x in c.dialogues[dd]['maps']), 'camp')
        base = []
        if ref.startswith(('option:', 'dialogue:')):
            t = pick_trigger(c.dialogues[dd])
            base = atoms_split(t['requires'])[0] if t else []
        x = test(c, 'MX', purpose='%s: %s' % (clean(re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', c.ref_ko(ref))), ' + '.join(('꺼짐 ' if neg else '') + a for neg, a in A)), start='%s. 켤 깃발: %s%s' % (c.db.map_name(m) if m in c.db.map else '캠프', ', '.join('`%s`' % f for f in on) or '없음', ' · 끌 깃발: ' + ', '.join('`%s`' % f for f in off) if off else ''),
                 command=start_cmd(c, m, list(dict.fromkeys(base + on)), mates), need=[c.pname(q) + ' 동행' for q in mates] + etc, actions=['모든 조건을 맞춘 때와 하나씩 뒤집은 때를 견준다.'] + ['`%s`을(를) 켜는 곳: %s' % (f, ' / '.join(plain_prod(c, p) for p in rel.prods(c, f)[:2])) for f in fs], choices=[c.ref_ko(ref, F)],
                 expect=['조건이 다 맞으면 ' + what, '하나라도 어긋나면 그렇지 않다'], state=['조건: ' + cond_ko(req)], follow=[], on_fail=['`requires`/`when`을 본다'], source=[src], refs=[ref.replace('option:', 'dlg:').replace('dialogue:', 'dlg:').split('/')[0]] if not ref.startswith('spawn') else ['map:' + m])


def endings(c, F):
    for a, st in enumerate(c.db.epilogue.data['stages']):
        if st['id'] in ('world', 'last'):
            for b, sl in enumerate(st['slides']):
                req = qcond_flags(sl['when']) if sl.get('when') else []
                req = [x if isinstance(x, str) else x[0] for x in req]
                ways = []
                for f in req:
                    for p in rel.prods(c, f)[:3]:
                        ways.append('`%s`: %s' % (f, plain_prod(c, p)))
                test(c, 'EN', purpose='에필로그 %s/%s' % (st['id'], sl['id']), start='조건: ' + (qcond_ko(sl['when']) if sl.get('when') else '앞의 것이 모두 맞지 않을 때'), command='godot --path . -- --map=gnomon --level=%d --create=0 --flags=%s --epilogue=1' % (LEVEL.get('gnomon', 9), ','.join(dict.fromkeys(req + ([] if {'world_sun_set', 'world_endless'} & set(req) else ['world_sun_set'])))), need=['마지막 종 앞의 저장 하나로 여러 결말을 본다'], actions=['위 명령으로 글만 먼저 본다.', '실제로 도달하려면: ' + ' / '.join(ways[:8]) if ways else '다른 조건이 없을 때 나오는 장면이다.'], choices=['[결말 흐름도](../%s/endings.md)의 화살표를 따른다' % DIR['flow']],
                     expect=['첫 문장: 「%s」' % md(ko(sl['text'])[:90])], state=['`%s` 켜짐' % f for f in req], follow=[], on_fail=['묶음 안에서 위에 있는 장면이 먼저 맞으면 그것이 나온다'], source=[c.db.epilogue.ref('stages', a, 'slides', b)], engine='나온 시뮬레이션: ' + (', '.join(r for r, s in c.sims.items() if sl['id'] in [x.strip() for x in s['end'].replace('에필로그:', '').split(',')]) or '없음'))
        else:
            rows = ['`%s`: %s' % (sl['id'], qcond_ko(sl['when']) if sl.get('when') else '앞의 것이 모두 맞지 않을 때') for sl in st['slides']]
            test(c, 'EN', purpose='에필로그 묶음 %s(장면 %d개)' % (st['id'], len(rows)), start='결말 직전. 묶음 조건: ' + (qcond_ko(st['when']) if st.get('when') else '없음'), command='godot --path . -- --map=gnomon --level=%d --create=0 --flags=world_sun_set --epilogue=1' % LEVEL.get('gnomon', 9), need=[], actions=['장면마다 `--flags=`에 그 조건의 깃발을 더해 연다.'], choices=['없음'], expect=rows, state=['조건 표와 같은 장면이 나온다' + ('. 맞는 것을 모두, 많아야 %d장' % st['max'] if st.get('max') else '. 위에서부터 처음 맞는 한 장')], follow=[],
                 on_fail=['`scripts/rules/epilogue.gd`의 고르는 차례를 본다'], source=[c.db.epilogue.ref('stages', a)], engine='시뮬레이션 %d개에서 나온 장면: %s' % (len(c.sims), ', '.join(sorted({x.strip() for s in c.sims.values() for x in s['end'].replace('에필로그:', '').split(',')} & {sl['id'] for sl in st['slides']})) or '없음'))


def build(c):
    c.tests, c.ntest = [], collections.Counter()
    c.sims = sims()
    for r in c.sims['talk']['rows']:
        if r['when'] == 'arrive':
            LEVEL.setdefault(r['map'], r['level'])
    for r in c.sims['side']['rows']:
        if r['when'] == 'arrive':
            LEVEL.setdefault(r['map'], r['level'])
    c.saves = {}
    import zipfile
    z = os.path.join(ARC, DIR['test'], 'saves.zip')
    for f in zipfile.ZipFile(z).namelist() if os.path.exists(z) else []:
        b = f[:-5]
        r, n, m = b.split('_', 2)
        if r == 'talk' or m not in c.saves:
            if not (r == 'talk' and c.saves.get(m, '').startswith('talk')):
                c.saves[m] = b
    F = DIR['test']
    main_path(c, c.sims, F)
    branches(c, F); quests(c, F); life(c, F); hostile(c, F); items(c, F); unmet(c, F); skipped(c, F); mixed(c, F); endings(c, F)
    res = os.path.join(ENG, 'test_cases_run.json')
    if os.path.exists(res):
        R = {x['id']: x for x in json.load(open(res, encoding='utf-8'))}
        for t in c.tests:
            k = t.get('_case')
            x = R.get(t['id'])
            if k and x and x.get('key') == case_key(k):
                t['engine'] = '직업·종족·소지품 조건이 있어 시험 파티로는 끝까지 확인하지 못했다' if not x['ok'] and k['etc'] else ('엔진에서 확인: %s%s' % ('→'.join(x['path']), ' (전투는 시작까지)' if x.get('fight') else '')) if x['ok'] else '엔진에서 어긋남: ' + x['why']
                t['engine_ok'] = None if not x['ok'] and k['etc'] else x['ok']
    return c.tests


def case_key(k):
    return json.dumps({a: b for a, b in k.items() if a not in ('id', 'key')}, ensure_ascii=False, sort_keys=True)


def cases(c):
    out = []
    for t in c.tests:
        if t.get('_case'):
            out.append(dict(t['_case'], key=case_key(t['_case'])))
    return out


def write(c, T):
    F = DIR['test']
    li = lambda L: '<br>'.join(L) if L else '없음'
    nm = {'map': '맵', 'npc': '인물', 'quest': '퀘스트', 'dlg': '대화', 'item': '아이템', 'flag': '깃발'}
    for code, fn, t in TYPES:
        L = [x for x in T if x['id'].startswith(code)]
        o = ['# %s' % t, '', '시험 %d개.' % len(L), '']
        for x in L:
            o += ['## %s %s' % (x['id'], x['purpose']), '', '| 항목 | 내용 |', '| --- | --- |'] + ['| %s | %s |' % (a, b) for a, b in [('테스트 ID', x['id']), ('목적', x['purpose']), ('시작 조건', x['start']), ('빠른 시작', '`%s`' % x['command'] if x['command'] else '없음'), ('필요한 캐릭터·아이템', li(x['need'])), ('행동', li(x['actions'])), ('대화 선택지', li(x['choices'])),
                ('예상 결과', li(x['expect'])), ('확인할 월드 상태', li(x['state'])), ('후속 콘텐츠', li(x['follow'])), ('실패 시 확인할 사항', li(x['on_fail'])), ('원본', li(['`%s`' % s for s in dict.fromkeys(x['source']) if s])), ('미리 돌려 본 결과', x['engine'] or '엔진 자동 확인 없음')] + ([('관련 문서', ', '.join(c.link(*r.split(':', 1), F) for r in x['refs']))] if x['refs'] else [])] + ['']
        c.w('%s/%s.md' % (F, fn), '\n'.join(o))
    for b, s in c.sims.items():
        maps, seq = route_rows(c, s)
        o = ['# 경로 %s: %s' % (b, ROUTE_KO.get(b, b)), '', '엔진 통주행 기록(`13_Raw_Data/sim/%s.json`)을 그대로 옮겼다. 전투는 적을 바로 쓰러뜨리는 방식으로 넘겼으므로 난이도 시험은 아니다. 캠프에서 인사만 하고 끝난 대화는 뺐다.' % b, '', table(['맵', '도착 레벨', '파티'], [[c.link('map', r['map'], F + '/routes'), r['level'], ', '.join(r['party'])] for r in s['rows'] if r['when'] == 'arrive']), '## 전투', ''] + ['%d. %s' % (i + 1, fight_ko(c, x)) for i, x in enumerate(s['fights'])] + ['', '## 대화와 고를 말', '']
        cur = None
        for m, d, ch, fl, why in seq:
            if m != cur:
                cur = m
                o += ['', '### ' + c.db.map_name(m) if m in c.db.map else '### ' + m, '']
            o.append('- %s: %s%s' % (c.link('dlg', d, F + '/routes'), ' → '.join(ch) or '듣기만 한다', ' ⇒ ' + ', '.join('`%s`' % f for f in fl) if fl else ''))
        o += ['', '## 결말', '', s['end'], '']
        c.w('%s/routes/%s.md' % (F, b), '\n'.join(o).replace('](../', '](../../'))
    n = collections.Counter(x['id'][:2] for x in T)
    ok = sum(1 for x in T if x.get('engine_ok'))
    bad = [x for x in T if x.get('engine_ok') is False]
    cs = sum(1 for x in T if x.get('_case'))
    run = [[b, ROUTE_KO[b], '[경로](routes/%s.md)' % b, len(c.sims[b]['fights']), len(c.sims[b]['talks']), ', '.join('`%s`' % f for f in g) or '최소 길 확인'] for b, g in c.runs]
    by = collections.defaultdict(list)
    for x in T:
        for r in x['refs']:
            if r.startswith('map:'):
                by[r[4:]].append(x['id'])
    order = [m for m in b_flow.SPINE + ['drowned_bells', 'noonhold', 'lent_market', 'greyear_warren', 'starwreck', 'lightless_gaol', 'vartan_swallowed', 'camp']]
    c.w(F + '/README.md', '\n'.join(['# 플레이테스트 계획', '', '시험 %d개를 열 갈래로 나누었다. 본편을 처음부터 끝까지 하는 것은 %d번이면 되고, 나머지는 `빠른 시작` 명령으로 그 자리에서 바로 본다.' % (len(T), len(c.runs)), '',
        table(['갈래', '시험 수'], [['[%s](%s.md)' % (t, fn), n[code]] for code, fn, t in TYPES]),
        '## 빠른 시작 쓰는 법', '', '- 프로젝트 폴더에서 `빠른 시작` 줄을 그대로 실행한다. 맵, 레벨, 깃발이 채워진 채 시작한다. 실행 인자는 `scenes/battle/battle_scene.gd`가 읽는다.', '- `--load=`가 든 명령은 먼저 [saves.zip](saves.zip)을 풀어 안의 파일을 게임 저장 폴더에 넣어야 한다. 말로 푸는 통주행이 각 맵에 처음 닿았을 때의 상태다.', '  - Windows: `%APPDATA%\\Godot\\app_userdata\\DuskFall\\saves`', '  - macOS: `~/Library/Application Support/Godot/app_userdata/DuskFall/saves`', '  - Linux: `~/.local/share/godot/app_userdata/DuskFall/saves`', '- 게임 안에서는 F5로 저장하고 F8로 불러온다. 전투 중에는 저장할 수 없다.', '- F1은 디버그 패널이다. 전투 끝내기, 회복, 아이템 꺼내기, 레벨 올리기를 할 수 있다.', '- 깃발을 억지로 켠 상태는 실제 진행과 다를 수 있다. 이상이 보이면 경로 문서대로 가서 한 번 더 확인한다.', '',
        '## 권하는 차례', '', '1. 12절의 [확실한 오류](../%s/README.md)부터 해당 맵에서 확인한다. 고친 항목은 고친 대로 되는지 본다.' % DIR['issue'], '2. 아래 맵별 표를 따라 한 맵 안의 시험을 몰아서 한다. 갈림길 앞에서 F5를 누르고 결과마다 F8로 되돌리면 한 번의 방문으로 끝난다.', '3. 통주행은 아래 표의 차례대로 한다. 앞 줄일수록 새로 확인되는 큰 결과가 많다.', '4. 서로 배타인 결과는 다른 통주행에 나눠 두었다.', '',
        '### 통주행', '', table(['경로', '성격', '고를 말', '전투', '대화', '이 경로에서 처음 확인하는 큰 결과'], run), '큰 갈림길의 결과 가운데 어떤 통주행에서도 나오지 않은 것: ' + (', '.join('`%s`' % f for f in c.key_uncovered) or '없음') + '. 이것들은 02 문서의 빠른 시작으로 본다.' if c.key_uncovered else '큰 갈림길의 결과는 모두 통주행 가운데 하나 이상에서 나온다.', '',
        '### 맵별로 몰아서 하기', '', table(['맵', '시험'], [[c.link('map', m, F), ', '.join(by[m])] for m in order if by.get(m)]),
        '## 미리 돌려 본 결과', '', '대화 시험 %d개를 엔진에서 먼저 돌렸다. %d개는 적힌 길대로 열리고 깃발이 켜졌다. 전투가 걸린 시험은 전투가 시작되는 데까지만 보았다.' % (cs, ok), ''] + (['어긋난 시험:', '', table(['시험', '목적', '까닭'], [[x['id'], x['purpose'], x['engine']] for x in bad])] if bad else [])))
    c.wj(F + '/scenarios.json', [{k: v for k, v in x.items() if k != '_case'} for x in T])
    c.wc(F + '/scenarios.csv', ['테스트 ID', '갈래', '목적', '시작 조건', '빠른 시작', '필요한 캐릭터·아이템', '행동', '대화 선택지', '예상 결과', '확인할 월드 상태', '후속 콘텐츠', '실패 시 확인할 사항', '원본', '미리 돌려 본 결과'], [[x['id'], x['type'], x['purpose'], x['start'], x['command']] + [' | '.join(re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', q) for q in x[k]) for k in ('need', 'actions', 'choices', 'expect', 'state', 'follow', 'on_fail', 'source')] + [x['engine']] for x in T])


if __name__ == '__main__':
    import b_dialogue, b_item, b_map, b_npc, b_quest, b_event, b_flag, sys
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c); b_npc.build(c); b_quest.build(c); b_event.build(c); b_flag.build(c)
    if not isinstance(c.quests, dict):
        c.quests = {q['id']: q for q in c.quests}
    T = build(c)
    if len(sys.argv) > 1:
        json.dump(cases(c), open(sys.argv[1], 'w'), ensure_ascii=False)
    write(c, T)
    print(collections.Counter(x['id'][:2] for x in T), len(cases(c)), c.runs)
