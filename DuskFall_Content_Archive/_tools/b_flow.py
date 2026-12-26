"""09_Story_Flowcharts — 전체 이야기, 맵별 갈림길, 결말, 동료. 모든 화살표는 원본 조건에서 뽑고 근거 줄을 story_edges.json에 남긴다."""
from ctx import *
import rel, again
from b_dialogue import lab

HEAD = ['  classDef dlg fill:#eef1f6,stroke:#66728a,color:#111;', '  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;', '  classDef quest fill:#d8efd8,stroke:#3a7a3a,color:#111;', '  classDef epi fill:#e8def5,stroke:#6a4a9a,color:#111;', '  classDef fight fill:#f3d6d2,stroke:#a03a30,color:#111;', '  classDef map fill:#dfeaf0,stroke:#33606f,color:#111;']
SPINE = ['fallen_watch', 'ashbrook_vale', 'ember_road', 'vartan_march', 'amber_fields', 'house_of_evening', 'old_observatory', 'seventh_gate', 'olune_sanctum', 'amber_garden', 'calledan', 'gnomon']
SIDE = ['drowned_bells', 'greyear_warren', 'lent_market', 'lightless_gaol', 'noonhold', 'starwreck', 'vartan_swallowed']
GNAME = ['십일조의 밤: 피난민', '회색귀 골짜기: 고블린', '잿빛 망토의 매복', '저녁의 집', '일곱째 닻', '올루네의 끝', '정원의 베스페론', '첫 꿈의 표식', '셋째 꿈의 표식', '넷째 꿈의 표식', '칼레단 광장의 편', '여벌 닻', '이세른과 마렌', '마지막 종', '세상의 끝모습']


class Chart:
    def __init__(self, c, cid, title, dirn='LR'):
        self.c, self.id, self.title, self.dirn = c, cid, title, dirn
        self.N, self.E, self.sub = {}, [], collections.OrderedDict()

    def node(self, k, text, cls, shape='box', sub=None):
        if k not in self.N:
            n = 'n%d' % len(self.N)
            a, b = {'box': ('["', '"]'), 'round': ('(["', '"])'), 'dia': ('{"', '"}'), 'flag': ('(["', '"])')}[shape]
            self.N[k] = (n, '%s%s%s%s:::%s' % (n, a, text, b, cls))
            self.sub.setdefault(sub, []).append(k)
        return k

    def edge(self, a, b, why, src, text='', style='-->'):
        if not any(e['from'] == a and e['to'] == b and e['text'] == text for e in self.E):
            self.E.append(dict(chart=self.id, **{'from': a, 'to': b}, text=text, style=style, basis=why, source=src))

    def text(self):
        L = ['flowchart ' + self.dirn] + HEAD
        for s, ks in self.sub.items():
            if s:
                L.append('  subgraph sg%d["%s"]' % (len(L), lab(s, 40)))
            L += ['  ' + self.N[k][1] for k in ks]
            if s:
                L.append('  end')
        for e in self.E:
            t = '|"%s"|' % e['text'] if e['text'] else ''
            L.append('  %s %s%s %s' % (self.N[e['from']][0], e['style'], t, self.N[e['to']][0]))
        return '\n'.join(L)


def place(c, p):
    """깃발을 켜는 곳 → (노드 열쇠, 글, 종류)"""
    v = p['ref'].partition(':')[2]
    if p['kind'] in ('node', 'option', 'dialogue'):
        d = v.split('/')[0]
        who = c.pname(p['npcs'][0]) if p['npcs'] else '자동 장면'
        return 'dialogue:' + d, '%s<br/>%s' % (lab(who, 16), d), 'dlg', 'dia'
    t = lab(re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', c.ref_ko(p['ref'])), 34)
    return p['ref'], t + '<br/>' + lab(p['how'], 22), 'fight' if p['fight'] or 'spawn' == p['kind'] else 'dlg', 'box'


def etext(p):
    t = lab(p['text'], 20) if p['text'] else ''
    if p['checks']:
        t += (' ' if t else '') + '판정 ' + lab('%s' % p['checks'][-1][0], 14) + (' ' + p['checks'][-1][1] if p['checks'][-1][1] != '성공' else '')
    if p['fight'] and p['kind'] in ('node', 'option'):
        t += ' 전투 뒤'
    return t


def readers(c, f, quests):
    """이 깃발을 읽는 퀘스트 끝 단계·에필로그"""
    for u in c.uses(f):
        k, _, v = u['ref'].partition(':')
        yield k, v, u


def prods_edge(c, ch, f, sub=None, only_map=None):
    ok = False
    for p in rel.prods(c, f):
        if only_map and only_map not in p['maps']:
            continue
        ok = True
        k, t, cls, sh = place(c, p)
        ch.node(k, t, cls, sh, sub)
        ch.node('flag:' + f, f, 'flag', 'flag', sub)
        ch.edge(k, 'flag:' + f, p['how'], p['at'], etext(p))
    return ok


def overview(c):
    ch = Chart(c, 'overview', '본편 한눈에 보기', 'TD')
    db = c.db
    use = [m for m in SPINE]
    for m in use:
        ch.node('map:' + m, lab(db.map_name(m), 24) + '<br/>' + m, 'map', 'round')
    for a in use:
        for t in db.map[a].get('transitions', []):
            if t['to'] in use and use.index(t['to']) > use.index(a):
                q = t.get('requires') or []
                ch.edge('map:' + a, 'map:' + t['to'], '맵 이동', find_line(db.msrc[a], t['to']), lab(' · '.join(q), 40))
        for p in [(d, n, e) for d, r in c.dialogues.items() if a in r['maps'] for n in r['nodes'] for e in n['effects'] if e['type'] == 'travel']:
            to = p[2].get('map') or p[2].get('to')
            if to in use:
                ch.edge('map:' + a, 'map:' + to, '대화 %s/%s의 travel' % (p[0], p[1]['id']), p[1].get('src', ''), '대화 ' + p[0])
    for g, nm in zip(again.GROUPS, GNAME):
        by = collections.OrderedDict()
        for f in g:
            for p in rel.prods(c, f):
                if p['kind'] in ('node', 'option'):
                    by.setdefault(p['ref'].partition(':')[2].split('/')[0], []).append((f, p))
        if not by or nm == '세상의 끝모습':
            continue
        d0 = max(by, key=lambda d: len({f for f, _ in by[d]}))
        k = 'dialogue:' + d0
        ch.node(k, lab(nm, 24) + '<br/>' + d0, 'dlg', 'dia')
        ms = [m for m in c.dialogues[d0]['maps'] if m in use]
        for m in ms[:1]:
            ch.edge('map:' + m, k, '대화가 열리는 맵', c.dialogues[d0].get('source', ''), '')
        if not ms:
            tr = c.dialogues[d0]['triggers'][0]
            ch.node('open:' + tr['type'], '긴 휴식 때 자동' if tr['type'] == 'on_long_rest' else lab(tr['type']), 'map', 'round')
            ch.edge('open:' + tr['type'], k, '대화 트리거', tr['src'], lab(' · '.join(tr['requires']), 60))
        done = set()
        for f, p in by[d0]:
            if f not in done:
                done.add(f)
                ch.node('flag:' + f, f, 'flag', 'flag')
                ch.edge(k, 'flag:' + f, p['how'], p['at'], etext(p))
    fl = {k[5:] for k in ch.N if k.startswith('flag:')}
    for f in fl:  # 앞 결과가 뒤 갈림길을 바꾼다
        for k, v, u in readers(c, f, ()):
            d = 'dialogue:' + v.split('/')[0]
            if k in ('dialogue', 'option') and d in ch.N and not any(e['from'] == d and e['to'] == 'flag:' + f for e in ch.E):
                ch.edge('flag:' + f, d, u['how'], u['at'], '막음' if u['neg'] else '조건', '-.->')
    return ch


def by_map(c, m):
    """이 맵에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것"""
    ch = Chart(c, 'map_' + m, c.db.map_name(m))
    F = []
    for f in c.g.cons:
        if f.startswith('zone_cleared:') or ':' not in f:
            if any(p['maps'][:1] == [m] or p['maps'] == [m] for p in rel.prods(c, f)) and any(k in ('quest', 'epilogue') for k, v, u in readers(c, f, ())):
                F.append(f)
    for f in F:
        prods_edge(c, ch, f, only_map=m)
        for k, v, u in readers(c, f, ()):
            if u['neg']:
                continue
            if k == 'quest':
                q, _, s = v.partition('/')
                S = next((x for x in c.quests[q]['steps'] if x['id'] == s), None)
                if S and not (S['completes'] or S['fails']):
                    continue
                key = 'quest:%s' % v
                ch.node(key, '%s%s' % (lab(ko(c.quests[q]['name']), 24), '<br/>완료 ' + s if S and S['completes'] else '<br/>실패 ' + s if S else '<br/>시작'), 'quest', 'round')
                ch.edge('flag:' + f, key, u['how'], u['at'])
            elif k == 'epilogue' and m == 'gnomon':  # 결말 그림에 따로 있다
                continue
            elif k == 'epilogue':
                ch.node(u['ref'], '에필로그<br/>' + v, 'epi', 'round')
                ch.edge('flag:' + f, u['ref'], u['how'], u['at'])
            elif k in ('dialogue', 'option') and 'dialogue:' + v.split('/')[0] in ch.N:
                d = 'dialogue:' + v.split('/')[0]
                if not any(e['from'] == d and e['to'] == 'flag:' + f for e in ch.E):
                    ch.edge('flag:' + f, d, u['how'], u['at'], '조건', '-.->')
    inc = collections.Counter()
    for d in [k[9:] for k in list(ch.N) if k.startswith('dialogue:')]:  # 앞 맵에서 온 조건
        for f, L in c.g.cons.items():
            if 'flag:' + f in ch.N or ':' in f or f.startswith(('seen_', 'cut_')):
                continue
            for u in L:
                k, _, v = u['ref'].partition(':')
                if k in ('dialogue', 'option') and v.split('/')[0] == d and not u['neg'] and not u.get('engine'):
                    ps = rel.prods(c, f)
                    o = {q for p in ps for q in p['maps']} - {m}
                    if ps and o and not any(m in p['maps'] for p in ps) and inc[d] < 6:
                        inc[d] += 1
                        ch.node('in:' + f, '%s<br/>%s에서' % (f, lab(c.db.map_name(sorted(o)[0]), 18)), 'flag', 'flag')
                        ch.edge('in:' + f, 'dialogue:' + d, u['how'], u['at'], '조건', '-.->')
                        break
    return ch


def endings(c):
    ch = Chart(c, 'endings', '마지막 종과 결말')
    G = ['act3_walked_away', 'act3_sun_set_free', 'act3_player_caught_sun', 'player_kept_endings', 'player_erased_endings', 'act3_vesperon_caught_sun', 'act3_rite_rewritten', 'act3_gnomon_shattered', 'world_sun_set', 'world_endless']
    for f in G:
        for p in rel.prods(c, f):
            k = 'end:' + p['ref']
            v = p['ref'].partition(':')[2]
            ch.node(k, '%s<br/>%s' % (v, lab(p['text'], 26)), 'dlg')
            ch.node('flag:' + f, f, 'flag', 'flag')
            ch.edge(k, 'flag:' + f, p['how'], p['at'])
    for f in G:
        for k, v, u in readers(c, f, ()):
            if k == 'epilogue' and not u['neg'] and v.startswith(('world/', 'last/', 'regions/')):
                ch.node(u['ref'], '에필로그<br/>' + v, 'epi', 'round')
                ch.edge('flag:' + f, u['ref'], u['how'], u['at'])
    for e in list(ch.E):  # 이 결말 노드로 가는 조건
        if e['from'].startswith('end:node:'):
            for p in rel.prods(c, e['to'][5:]):
                if p['ref'] == e['from'][4:]:
                    for q in p['requires']:
                        for neg, al in atoms([q]):
                            if not neg:
                                for a in al:
                                    if is_flag_atom(a) and rel.prods(c, a):
                                        ch.node('in:' + a, a, 'flag', 'flag')
                                        ch.edge('in:' + a, e['from'], '이 노드까지 가는 선택지·말머리 조건', p['at'], '조건' if len(al) == 1 else '하나면 됨', '-.->')
    return ch


def companion(c, who):
    ch = Chart(c, 'companion_' + who, c.pname(who))
    q = c.quests.get('cq_' + who)
    for x in q['start'] + [y for s in q['steps'] for y in s['flags']]:
        if not x.get('neg'):
            prods_edge(c, ch, x['flag'])
    for d in [i for i, r in c.dialogues.items() if who in r['npcs'] and i.startswith('recruit_')]:
        ch.node('dialogue:' + d, '합류<br/>' + d, 'dlg', 'dia')
    for f in [k[5:] for k in list(ch.N) if k.startswith('flag:')]:
        for k, v, u in readers(c, f, ()):
            if u['neg']:
                continue
            if k == 'quest' and v.startswith('cq_' + who + '/'):
                S = next(x for x in q['steps'] if x['id'] == v.split('/')[1])
                key = 'quest:' + v
                ch.node(key, ('완료' if S['completes'] else '실패' if S['fails'] else '단계') + '<br/>' + lab(ko(S['text']), 30), 'quest' if S['completes'] else 'map', 'round')
                ch.edge('flag:' + f, key, u['how'], u['at'])
            elif k == 'epilogue':
                ch.node(u['ref'], '에필로그<br/>' + v, 'epi', 'round')
                ch.edge('flag:' + f, u['ref'], u['how'], u['at'])
            elif k in ('dialogue', 'option') and 'dialogue:' + v.split('/')[0] in ch.N:
                d = 'dialogue:' + v.split('/')[0]
                if not any(e['from'] == d and e['to'] == 'flag:' + f for e in ch.E):
                    ch.edge('flag:' + f, d, u['how'], u['at'], '조건', '-.->')
    return ch


def build(c):
    if not isinstance(c.quests, dict):
        c.quests = {q['id']: q for q in c.quests}
    c.charts = [overview(c)] + [by_map(c, m) for m in SPINE + SIDE] + [endings(c)] + [companion(c, w) for w in COMPANIONS]
    c.charts = [x for x in c.charts if x.E]
    return c.charts


def verify(c):
    """화살표마다 근거를 원본에서 다시 찾는다"""
    bad = []
    n = 0
    for ch in c.charts:
        for e in ch.E:
            n += 1
            p, _, l = str(e['source']).rpartition(':')
            f = [x[5:] if x.startswith('flag:') else x[3:] for x in (e['from'], e['to']) if x.startswith(('flag:', 'in:'))]
            if not f:
                continue
            fp = os.path.join(ROOT, p or e['source'])
            if not os.path.exists(fp):
                bad.append((ch.id, e['from'], e['to'], '파일 없음 ' + str(e['source'])))
                continue
            t = open(fp, encoding='utf-8').read()
            for x in f:
                w = x.split(':')[-1]
                w = re.sub(r'^(dead|spared)_', '', w)
                if w not in t and not re.search(r'mark_spread|mark_refused', x):
                    bad.append((ch.id, e['from'], e['to'], '%s가 %s에 없음' % (x, p)))
    return n, bad


def write(c, chs):
    F = DIR['flow']
    T = {'overview': '본편 전체', 'endings': '결말'}
    L = []
    for ch in chs:
        o = ['# 흐름도: ' + ch.title, '']
        if ch.id == 'overview':
            o += ['위에서 아래로 본편 맵이 이어지고, 맵마다 큰 갈림길 하나씩이 매달려 있다. 점선은 앞에서 고른 결과가 뒤 갈림길의 조건이 되는 곳이다. 맵 화살표의 글은 이동 조건이다.', '']
        elif ch.id.startswith('map_'):
            o += ['%s에서 켜지는 깃발 가운데 퀘스트나 에필로그가 읽는 것만 그렸다. 마름모는 대화, 노란 칸은 깃발, 초록은 퀘스트 완료·실패, 보라는 에필로그 장면, 점선은 조건이다. 화살표 글은 고르는 말이다.' % c.link('map', ch.id[4:], F), '']
        elif ch.id == 'endings':
            o += ['마지막 종 앞의 선택과 해시계탑을 떠나는 선택이 어느 결말로 가는지 그렸다. 점선은 그 말을 고르기 위한 조건이다.', '']
        else:
            w = ch.id.split('_', 1)[1]
            o += ['%s의 합류, 개인 퀘스트, 에필로그 장면이다. 퀘스트 문서: %s' % (c.link('npc', w, F), c.link('quest', 'cq_' + w, F)), '']
        o += ['화살표 글은 그 결과로 가는 가장 짧은 길에서 마지막으로 고르는 말과 그 길의 마지막 판정이다. 다른 길은 대화 문서에 있다. 화살표 %d개의 근거 줄은 [story_edges.json](story_edges.json)에 있다.' % len(ch.E), '', '```mermaid', ch.text(), '```', '']
        ds = [k[9:] for k in ch.N if k.startswith('dialogue:')]
        if ds:
            o += ['## 이 그림의 대화', '', ', '.join(c.link('dlg', d, F) for d in ds), '']
        c.w('%s/%s.md' % (F, ch.id), '\n'.join(o))
        L.append(['[%s](%s.md)' % (ch.title, ch.id), len(ch.N), len(ch.E)])
    grp = lambda p: [r for r, ch in zip(L, chs) if ch.id.startswith(p)]
    side = {'map_' + m for m in SIDE}
    ppl = []
    for i, p in sorted(c.people.items(), key=lambda x: c.pname(x[0])):
        ds = [d for d, r in c.dialogues.items() if i in r['npcs']]
        if ds and not p['spawns'] == []:
            ppl.append([c.link('npc', i, F), ', '.join('[%s](../%s/%s.md#분기-흐름도)' % (d, DIR['dlg'], d) for d in ds)])
    rest = [d for d, r in c.dialogues.items() if not any(c.people[n]['spawns'] for n in r['npcs'] if n in c.people)]
    c.w(F + '/README.md', '\n'.join(['# 흐름도 색인', '', '그림은 모두 데이터에서 자동으로 그렸다. 대화와 퀘스트 흐름도는 각 문서 안에 들어 있고 여기서 이어 준다.', '',
        '## 전체 이야기', '', table(['그림', '칸', '화살표'], grp('overview') + grp('endings')), '## 본편 맵별 갈림길', '', table(['맵', '칸', '화살표'], [r for r, ch in zip(L, chs) if ch.id.startswith('map_') and ch.id not in side]),
        '## 곁가지 지역', '', table(['맵', '칸', '화살표'], [r for r, ch in zip(L, chs) if ch.id in side]), '## 동료', '', table(['동료', '칸', '화살표'], grp('companion_')),
        '## 월드 상태', '', '[주요 깃발에서 뒤로 이어지는 그림](../%s/key_flag_chains.md)' % DIR['flag'], '', '## 퀘스트별 분기', '', table(['퀘스트', '단계', '완료 결말'], [[c.link('quest', q['id'], F), len(q['steps']), len(q['done_steps'])] for q in c.quests.values()]),
        '## 인물별 대화 흐름도', '', table(['인물', '대화'], ppl), '## 말하는 사람이 정해지지 않은 대화', '', ', '.join('[%s](../%s/%s.md#분기-흐름도)' % (d, DIR['dlg'], d) for d in rest), '']))
    c.wj(F + '/story_edges.json', [e for ch in chs for e in ch.E])


if __name__ == '__main__':
    import b_dialogue, b_item, b_map, b_npc, b_quest, b_event, b_flag
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c); b_npc.build(c); b_quest.build(c); b_event.build(c); b_flag.build(c)
    ch = build(c)
    write(c, ch)
    for x in ch:
        print(x.id, len(x.N), len(x.E))
    print(verify(c))
