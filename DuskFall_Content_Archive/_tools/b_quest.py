"""05_Quest_Database — 시작부터 끝까지: 시작·단계·풀이 길·실패·보상·뒤따르는 것"""
from ctx import *
import rel

GROUP = {'mq': '메인 퀘스트', 'cq': '동료 퀘스트', 'sq': '지역·곁가지 퀘스트'}


def rewards(c, r):
    """그 깃발을 켜는 노드·선택지에 함께 있는 보상"""
    out = []
    if r['kind'] in ('node', 'option'):
        a = r['ref'].partition(':')[2].split('/')
        T = {n['id']: n for n in c.dialogues[a[0]]['nodes']}
        n = T[a[1]]
        E = list(n['effects'])
        if len(a) == 3:
            o = n['options'][int(a[2])]
            E = list(o['effects'])
            for t in (o['success'], o['goto']):
                if t:
                    E += T[t]['effects']
        out = [e['ko'] for e in E if e['type'] in ('xp', 'gold', 'give_item', 'trust', 'standing', 'regard', 'recruit', 'open_shop', 'inspiration_goal')]
    elif r['kind'] == 'examine':
        m, x = r['ref'].partition(':')[2].split('/', 1)
        e = next(q for q in c.maps[m]['examines'] if q['id'] == x)
        out = ['아이템 얻음: ' + c.db.item_name(i) for i in e['success'].get('items', [])]
    elif r['kind'] == 'zone':
        out = ['구역 정리 경험치']
    return out


def build(c):
    db = c.db
    out = []
    for i, q in db.kind['quest'].items():
        S = []
        own = set()
        for st in q['steps']:
            fl = []
            for k, v, neg in qcond_flags(st['when']):
                f = v if k in ('flag', 'tag') else '%s:%s' % (k, v)
                own.add(f)
                pr = rel.prods(c, f)
                if not neg and k in ('flag', 'tag', 'map'):
                    pass
                fl.append(dict(flag=f, neg=neg, producers=pr, rewards=sorted({x for p in pr for x in rewards(c, p)}), sim=rel.sim_of(c, f)))
            dead = [x['flag'] for x in fl if not x['neg'] and not x['producers'] and x['flag'] not in c.r.flags]
            single = 'any' not in st['when']
            S.append(dict(id=st['id'], text=st['text'], completes=bool(st.get('completes')), fails=bool(st.get('fails')), when=st['when'], cond=qcond_ko(st['when']), flags=fl, status=S_CHECK if False else ('연결 누락' if dead and single else S_DONE)))
        SF = []
        for w in q.get('start', []):
            for k, v, neg in qcond_flags(w):
                f = v if k in ('flag', 'tag') else '%s:%s' % (k, v)
                SF.append(dict(flag=f, neg=neg, cond=qcond_ko(w), producers=rel.prods(c, f), sim=rel.sim_of(c, f)))
        allp = [p for x in SF + [y for s in S for y in s['flags']] for p in x['producers']]
        maps, npcs = [], []
        for p in allp:
            maps += [m for m in p['maps'] if m not in maps]
            npcs += [n for n in p['npcs'] if n not in npcs]
        npcs = [n for n in npcs if c.people[n]['kind'] == 'npc']
        givers = []
        for x in SF:
            for p in x['producers']:
                givers += [n for n in p['npcs'] if n not in givers]
        sf = [x['flag'] for x in SF]
        after = []
        for s in S:
            if s['completes'] or s['fails'] or True:
                for x in s['flags']:
                    us = [u for u in c.uses(x['flag']) if u['ref'] != 'quest:' + i]
                    after.append(dict(step=s['id'], flag=x['flag'], uses=[dict(ref=u['ref'], how=u['how'], neg=u['neg']) for u in us]))
        rq = collections.OrderedDict()
        for a in after:
            for u in a['uses']:
                if u['ref'].startswith('quest:'):
                    rq.setdefault(u['ref'][6:], []).append((a['flag'], u['how']))
        # 이 퀘스트의 어느 단계를 막는 깃발(부정 조건)
        block = collections.defaultdict(set)
        for x in SF + [y for s in S for y in s['flags']]:
            ps = x['producers']
            if ps:
                com = None
                for p in ps:
                    n = set(rel.neg_flags(p['requires'] + p.get('open', [])))
                    com = n if com is None else com & n
                for f in com or ():
                    if f != x['flag']:
                        block[f].add(x['flag'])
        bells = sorted(f for f in block if f.startswith('bell_'))
        done = [s for s in S if s['completes']]
        bad = [s['id'] for s in S if s['status'] != S_DONE]
        okd = [s for s in done if s['status'] == S_DONE]
        simd = sorted(set().union(*[set(x['sim']) for s in done for x in s['flags']] or [set()]))
        out.append(dict(id=i, name=q['name'], desc=q['desc'], group=GROUP.get(i.split('_')[0], '1막 퀘스트'), source=db.where[('quest', i)], start=SF, steps=S, maps=maps, npcs=npcs, givers=givers, related_quests={k: sorted(set(v)) for k, v in rq.items()}, after=after,
                        blocked_by={f: sorted(v) for f, v in sorted(block.items())}, bells=bells, done_steps=[s['id'] for s in done], fail_steps=[s['id'] for s in S if s['fails']], broken_steps=bad, sim_done=simd,
                        status=S_DONE if not bad else S_PART if okd else S_CHECK))
    c.quests = {r['id']: r for r in out}
    return out


def lab(t, n=26):
    import b_dialogue
    return b_dialogue.lab(t, n)


def pn(c, p):
    k = p['kind']
    if k in ('option', 'node'):
        a = p['ref'].partition(':')[2].split('/')
        t = '대화 %s/%s' % (a[0], a[1]) + (' %d번' % (int(a[2]) + 1) if len(a) == 3 else '')
        w = c.pname(p['npcs'][0]) if p['npcs'] else ''
        x = '%s<br/>%s' % (lab(w, 14), t) if w else t
        if p['text']:
            x += '<br/>' + lab(p['text'], 24)
        if p['checks']:
            x += '<br/>판정 ' + ', '.join(lab('%s %s' % q, 20) for q in p['checks'][-1:])
        return x
    return lab(re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', c.ref_ko(p['ref'])), 34) + ('<br/>' + lab(p['how'], 24) if k != 'examine' else '')


def mermaid(c, r):
    G = ['flowchart TD', '  classDef done fill:#d8efd8,stroke:#3a7a3a,color:#111;', '  classDef fail fill:#f3d6d2,stroke:#a03a30,color:#111;', '  classDef src fill:#eef1f6,stroke:#66728a,color:#111;', '  classDef bad fill:#fff2b8,stroke:#b08a00,stroke-dasharray:4 3,color:#111;', '  classDef next fill:#e8def5,stroke:#6a4a9a,color:#111;']
    G.append('  Q(["퀘스트 시작<br/>%s"])' % lab(ko(r['name'])))
    ids = {}
    n = 0

    def src(p):
        nonlocal n
        k = p['ref'] + p['how']
        if k not in ids:
            n += 1
            ids[k] = 'p%d' % n
            G.append('  %s["%s"]:::src' % (ids[k], pn(c, p)))
        return ids[k]
    fl_step = {}
    for x in r['start']:
        fl_step.setdefault(x['flag'], 'Q')
    for s in r['steps']:
        sid = 's_' + re.sub(r'\W', '_', s['id'])
        for x in s['flags']:
            if x['flag'] not in fl_step or fl_step[x['flag']] == 'Q':
                fl_step.setdefault(x['flag'], sid)
    E = set()
    for x in r['start']:
        for p in x['producers'][:4]:
            E.add('  %s --> Q' % src(p))
        if not x['producers']:
            G.append('  bs_%s["%s"]:::bad' % (re.sub(r'\W', '_', x['flag']), lab('켜는 곳 없음 ' + x['flag'], 40)))
            E.add('  bs_%s --> Q' % re.sub(r'\W', '_', x['flag']))
        if len(x['producers']) > 4:
            G.append('  ms_%s["그 밖의 시작 %d곳"]:::src' % (re.sub(r'\W', '_', x['flag']), len(x['producers']) - 4))
            E.add('  ms_%s --> Q' % re.sub(r'\W', '_', x['flag']))
    for s in r['steps']:
        sid = 's_' + re.sub(r'\W', '_', s['id'])
        c_ = 'done' if s['completes'] else 'fail' if s['fails'] else ''
        t = lab(ko(s['text']), 34)
        G.append('  %s%s%s' % (sid, '(["완료<br/>%s"])' % t if s['completes'] else '(["실패<br/>%s"])' % t if s['fails'] else '["%s"]' % t, ':::' + c_ if c_ else ''))
        for x in s['flags']:
            ps = x['producers']
            if x['neg']:
                nid = 'n_%s' % re.sub(r'\W', '_', x['flag'])
                G.append('  %s{{"%s 꺼져 있음"}}' % (nid, x['flag']))
                E.add('  %s --> %s' % (nid, sid))
                continue
            if not ps:
                b = 'b_' + re.sub(r'\W', '_', x['flag'])
                G.append('  %s["%s"]:::bad' % (b, lab(('켜는 곳 없음 ' if x['flag'] not in c.r.flags else '엔진이 켬 ') + x['flag'], 40)))
                E.add('  %s --> %s' % (b, sid))
            for p in ps[:4]:
                a = src(p)
                E.add('  %s --> %s' % (a, sid))
                pre = [f for f in rel.pos_flags(p['requires'] + p.get('open', [])) if f in fl_step and f != x['flag']]
                for f in dict.fromkeys(pre):
                    if fl_step[f] != sid:
                        E.add('  %s -. "%s" .-> %s' % (fl_step[f], lab(f, 28), a))
                if not pre:
                    E.add('  Q -.-> %s' % a)
            if len(ps) > 4:
                b = 'm_' + re.sub(r'\W', '_', x['flag'])
                G.append('  %s["그 밖의 %d곳"]:::src' % (b, len(ps) - 4))
                E.add('  %s --> %s' % (b, sid))
    k = 0
    for q, L in list(r['related_quests'].items())[:6]:
        k += 1
        G.append('  z%d["이어지는 퀘스트<br/>%s"]:::next' % (k, lab(ko(c.db.kind['quest'][q]['name']))))
        for f in {f for f, _ in L if f in fl_step}:
            E.add('  %s ==> z%d' % (fl_step[f], k))
    st = {e.split()[0] for e in E if e.endswith('--> Q')}
    E = {e for e in E if not (e.startswith('  Q -.->') and e.split()[-1] in st)}
    return '\n'.join(list(dict.fromkeys(G)) + sorted(E))


def page(c, r):
    F = DIR['quest']
    L = lambda k, i, t=None: c.link(k, i, F, t)
    o = ['# %s (%s)' % (ko(r['name']), r['id']), '', '> ' + ko(r['desc']).replace('\n', ' '), '']
    o.append(table(['항목', '내용'], [['영어 이름', en(r['name'])], ['영어 설명', en(r['desc'])], ['갈래', r['group']], ['상태', '**%s**%s' % (r['status'], ' — 채울 수 없는 단계: ' + ', '.join(r['broken_steps']) if r['broken_steps'] else '')],
                                         ['시작하게 하는 인물', ', '.join(L('npc', n) for n in r['givers']) or '인물이 아닌 사건·살펴보기로 시작'], ['관련 인물', ', '.join(L('npc', n) for n in r['npcs']) or '—'], ['맵', ', '.join(L('map', m) for m in r['maps']) or '—'],
                                         ['끝나는 단계', ', '.join('`%s`' % s for s in r['done_steps']) or '⚠ 완료 단계가 없다'], ['실패 단계', ', '.join('`%s`' % s for s in r['fail_steps']) or '없음(일지가 실패로 바뀌지 않는다)'],
                                         ['포기·무시', '포기 단추는 없다. 하지 않으면 일지에 진행 중으로 남고 게임은 계속된다(`scripts/rules/quests.gd:122`).'],
                                         ['시간·사건에 따른 변화', ('종 ' + ', '.join('%s번째' % b[5:] for b in r['bells']) + '이(가) 울리면 닫히는 길이 있다') if r['bells'] else '직접 걸린 종 조건 없음'],
                                         ['완료 확인', '줄거리 시뮬레이션 ' + ', '.join(r['sim_done']) + '에서 완료 깃발이 켜짐' if r['sim_done'] else '시뮬레이션 길에서는 완료되지 않음(정적 분석만)'], ['원본', '`%s`' % r['source']]]))
    o += ['일지는 저장된 진행 번호가 아니라 깃발에서 그때그때 만들어진다. 그래서 단계에는 순서가 없고, 조건이 맞는 단계가 모두 적힌다. 완료 표시가 있는 단계가 하나라도 맞으면 끝난 일이 된다.', '', '## 흐름도', '', '초록은 완료, 빨강은 실패, 노랑은 켜는 곳이 없는 조건이다. 점선은 앞 단계의 깃발이 있어야 열리는 길이다.', '', '```mermaid', mermaid(c, r), '```', '', '## 시작 조건', '']
    for x in r['start']:
        o += ['**%s**%s' % (x['cond'].replace('깃발 ', ''), ' (맞지 않아야 함)' if x['neg'] else ''), '']
        o += ['- ' + rel.prod_md(c, p, F) + ' · `%s`' % p['at'] for p in x['producers']] or ['- ⚠ 켜는 곳을 찾지 못함']
        o.append('')
    o += ['## 단계와 풀이 길', '']
    for s in r['steps']:
        o += ['### %s%s' % (s['id'], ' — 완료' if s['completes'] else ' — 실패' if s['fails'] else ''), '', '일지 글: ' + ko(s['text']), '', '영어: ' + en(s['text']), '', '조건: ' + s['cond'] + (' · ⚠ **%s**' % s['status'] if s['status'] != S_DONE else ''), '']
        for x in s['flags']:
            if x['neg']:
                o.append('- `%s`이(가) 꺼져 있어야 한다' % x['flag'])
                continue
            if not x['producers']:
                o.append('- `%s`: %s' % (x['flag'], '켜는 곳이 없다' if x['flag'] not in c.r.flags else c.r.flags[x['flag']]))
            for p in x['producers']:
                o.append('- %s → %s · `%s`' % (rel.prod_md(c, p, F), L('flag', x['flag']) if ':' not in x['flag'] else '`%s`' % x['flag'], p['at']))
            if x['rewards']:
                o.append('- 같은 자리에서 받는 것(어느 길이냐에 따라 다름): ' + '; '.join(x['rewards']))
            if x['sim']:
                o.append('- 시뮬레이션에서 켜짐: ' + ', '.join(x['sim']))
        o.append('')
    if r['blocked_by']:
        o += ['## 닫히는 조건', '', '아래 깃발이 먼저 켜지면 이 길을 켜는 모든 곳이 닫힌다.', '', table(['먼저 켜지면', '더는 켤 수 없는 것'], [[L('flag', f) if ':' not in f and not f.endswith('_in_party') else '`%s`' % f, ', '.join('`%s`' % x for x in v)] for f, v in r['blocked_by'].items()])]
    o += ['## 결과가 바꾸는 것', '']
    any_ = False
    for a in r['after']:
        us = [u for u in a['uses']]
        if us:
            any_ = True
            o += ['**`%s`** (단계 %s)' % (a['flag'], a['step']), ''] + ['- ' + rel.use_md(c, u, F) for u in us[:40]] + (['- 그 밖에 %d곳 — %s' % (len(us) - 40, L('flag', a['flag']) if ':' not in a['flag'] else '')] if len(us) > 40 else []) + ['']
    if not any_:
        o += ['이 퀘스트의 깃발을 읽는 다른 콘텐츠가 없다.', '']
    if r['related_quests']:
        o += ['## 다른 퀘스트와의 관계', '', table(['퀘스트', '함께 쓰는 깃발'], [[L('quest', k), '<br>'.join('`%s` — %s' % x for x in v)] for k, v in r['related_quests'].items()])]
    return '\n'.join(o)


def write(c, recs):
    F = DIR['quest']
    for r in recs:
        c.w('%s/%s.md' % (F, r['id']), page(c, r))
    c.wj(F + '/quests.json', recs)
    c.wc(F + '/quests.csv', ['id', 'name_ko', 'name_en', 'group', 'status', 'givers', 'npcs', 'maps', 'start', 'steps', 'complete_steps', 'fail_steps', 'broken_steps', 'solutions', 'sim_done', 'source'],
         [[r['id'], ko(r['name']), en(r['name']), r['group'], r['status'], ' '.join(r['givers']), ' '.join(r['npcs']), ' '.join(r['maps']), ' | '.join(x['flag'] for x in r['start']), len(r['steps']), ' '.join(r['done_steps']), ' '.join(r['fail_steps']), ' '.join(r['broken_steps']), sum(len(x['producers']) for s in r['steps'] if s['completes'] for x in s['flags']), ' '.join(r['sim_done']), r['source']] for r in recs])
    c.wc(F + '/quest_steps.csv', ['quest', 'step', 'completes', 'fails', 'condition', 'text_ko', 'text_en', 'status', 'producers', 'sim'], [[r['id'], s['id'], s['completes'], s['fails'], s['cond'], ko(s['text']), en(s['text']), s['status'], ' | '.join(p['ref'] for x in s['flags'] for p in x['producers']), ' '.join(sorted({y for x in s['flags'] for y in x['sim']}))] for r in recs for s in r['steps']])
    o = ['# 퀘스트 데이터베이스', '', '퀘스트 %d개, 단계 %d개(완료 단계 %d개).' % (len(recs), sum(len(r['steps']) for r in recs), sum(len(r['done_steps']) for r in recs)), '', '파일: [quests.json](quests.json) · [quests.csv](quests.csv) · [quest_steps.csv](quest_steps.csv)', '']
    for g in ('메인 퀘스트', '1막 퀘스트', '지역·곁가지 퀘스트', '동료 퀘스트'):
        o += ['## ' + g, '', table(['퀘스트', '시작하게 하는 인물', '맵', '단계', '완료 길', '시뮬레이션 완료', '상태'], [[c.link('quest', r['id'], F), ', '.join(c.link('npc', n, F) for n in r['givers'][:4]), ', '.join(c.db.map_name(m) for m in r['maps'][:5]) + (' 등' if len(r['maps']) > 5 else ''), len(r['steps']), len(r['done_steps']), ', '.join(r['sim_done']) or '—', r['status'] + (' (%s)' % ', '.join(r['broken_steps']) if r['broken_steps'] else '')] for r in recs if r['group'] == g])]
    c.w(F + '/README.md', '\n'.join(o))


if __name__ == '__main__':
    import b_dialogue, b_item, b_map
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c)
    R0 = build(c)
    write(c, R0)
    print(len(R0), collections.Counter(r['status'] for r in R0), [(r['id'], r['broken_steps']) for r in R0 if r['broken_steps']])
    print([r['id'] for r in R0 if not r['done_steps']], [r['id'] for r in R0 if not r['sim_done']])
