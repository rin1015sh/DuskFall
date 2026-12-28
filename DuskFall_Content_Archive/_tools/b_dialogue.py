"""04_Dialogue_Database — 대화 전부: 노드·대사·선택지·조건·판정·결과·깃발·뒤에 달라지는 것"""
from ctx import *

TR = {'on_enter': '구역 진입', 'on_flags': '이어지는 장면(깃발이 켜지면 자동)', 'on_long_rest': '긴 휴식', 'companion_talk': '캠프·동행 중 동료에게 말 걸기', 'on_spot': '자리·물건에 말 걸기(살펴보기)'}


def triggers(c, i):
    d, s = c.db.dlg[i], c.db.dsrc[i]
    out = []
    for m, md_ in c.db.map.items():
        for sp in md_['spawns']:
            if sp.get('dialogue') == i:
                out.append(dict(type='npc', map=m, npc=sp['id'], person=c.by_spawn.get((m, sp['id'])), cell=sp['cell'], requires=sp.get('when', []), src=find_line(c.db.msrc[m], sp['id'])))
            for po in sp.get('posts', []):  # 이야기에 따라 옮겨 선 자리의 대화(posts)
                if po.get('dialogue') == i:
                    out.append(dict(type='npc', map=m, npc=sp['id'], person=c.by_spawn.get((m, sp['id'])), cell=po['cell'], requires=sp.get('when', []) + po.get('when', []), src=find_line(c.db.msrc[m], po['dialogue'])))
    for k in TR:
        if k in d:
            for j, e in enumerate(d[k] if isinstance(d[k], list) else [d[k]]):
                o = dict(type=k, map=e.get('map'), zone=e.get('zone'), npc=e.get('npc') or e.get('who'), examine=e.get('examine'), faction=e.get('faction'), requires=e.get('requires', []),
                         priority=e.get('priority'), once=e.get('once', True) if k == 'on_enter' else (True if k == 'on_flags' else None), src=s.ref(k, j) if isinstance(d[k], list) else s.ref(k))
                out.append({a: b for a, b in o.items() if b is not None})
    for m, md_ in c.db.map.items():
        for sp in md_.get('figures', []):
            if sp.get('dialogue') == i:
                out.append(dict(type='object', map=m, what='그 자리의 사람에게 말 걸기(칸 %d,%d)' % tuple(sp['cell'][:2]), requires=sp.get('when', []), src=find_line(c.db.msrc[m], sp['id'])))
    if i.startswith('favor_'):
        out.append(dict(type='code', what='호감도가 바닥나거나 돌아설 때', requires=[], src='scripts/rules/favor.gd'))
    if any(g['after'] == i for g in R.GATE_DAYS):
        out.append(dict(type='code', what='「문을 닫은 날」을 마친 뒤', requires=['gate_day_done'], src='data/content/gate_days.json'))
    if i == 'camp_party':
        out.append(dict(type='code', what='캠프에서 동료를 들이거나 쉬게 할 때(동료마다 join_·rest_ 노드 하나)', requires=[], src='scripts/rules/camp_party.gd'))
    if i in ('law_confront', 'law_body'):
        out.append(dict(type='code', what='범죄가 들켜 추궁받을 때', requires=[], src='scripts/rules/law.gd'))
    if i.startswith('pick_'):
        out.append(dict(type='code', what='소매치기가 들켰을 때(품 표의 temper)', requires=[], src='scripts/rules/pickpocket.gd'))
    for m, md_ in c.db.map.items():
        for ob in md_.get('objects', []):
            if ob.get('owner_dialogue') == i:
                out.append(dict(type='object', map=m, what='주인 있는 상자 `%s`를 건드림' % ob['id'], requires=[], src=find_line(c.db.msrc[m], ob['id'])))
    return out


def trig_ko(c, t, frm=None):
    m = t.get('map')
    M = (c.link('map', m, frm) if frm else c.db.map_name(m)) if m else ''
    k = t['type']
    if k == 'npc':
        a = '%s의 %s에게 말 걸기(칸 %d,%d)' % (M, c.link('npc', t['person'], frm) if frm and t.get('person') else c.enemy_name(m, t['npc']), *t['cell'])
    elif k == 'code' or k == 'object':
        a = (M + ' ' if M else '') + t['what']
    else:
        a = TR[k] + (': ' + M if M else '')
        if t.get('zone'):
            a += ' 구역 「%s」(`%s`)' % (c.zname(m, t['zone']), t['zone'])
        if t.get('examine'):
            a += ' 살펴보기 `%s`' % t['examine']
        if t.get('faction'):
            a += ' 세력 `%s`' % t['faction']
        if t.get('npc'):
            a += ' · 필요한 인물 `%s`' % t['npc']
        if t.get('once') is False:
            a += ' · 조건이 맞는 동안 되풀이'
        if t.get('priority') is not None:
            a += ' · 우선순위 %s' % t['priority']
    return a


def build(c):
    out = []
    for i, d in c.db.dlg.items():
        s = c.db.dsrc[i]
        att = d.get('attitude')
        P = c.paths[i]
        rec = dict(id=i, title=ko(d['speaker']), speaker=d['speaker'], attitude=att, source=s.path, note_ko=d.get('note_ko', ''), npcs=c.dlg_who.get(i, []), start=d['start'],
                   triggers=triggers(c, i), starts=[dict(node=x['node'], requires=x['requires'], cond=cond_ko(x['requires']), src=s.ref('starts', j)) for j, x in enumerate(d.get('starts', []))])
        for t in rec['triggers']:
            t['ko'] = trig_ko(c, t)
            t['cond'] = cond_ko(t.get('requires'))
        rec['maps'] = sorted({t['map'] for t in rec['triggers'] if t.get('map')})
        N = {n['id']: n for n in d['nodes']}
        prev = collections.defaultdict(list)
        for n in d['nodes']:
            for k, o in enumerate(n.get('options', [])):
                for t in ('goto', 'success', 'fail'):
                    if o.get(t):
                        prev[o[t]].append([n['id'], k, t])
        nodes = []
        for j, n in enumerate(d['nodes']):
            nk = '%s/%s' % (i, n['id'])
            nr = dict(id=n['id'], speaker=d['speaker'], text=n['text'], src=s.ref('nodes', j), end=bool(n.get('end')) or not n.get('options'), pose=n.get('pose'), prev=prev.get(n['id'], []),
                      says=[dict(requires=x['requires'], cond=cond_ko(x['requires']), text=x['text'], src=s.ref('nodes', j, 'says', q)) for q, x in enumerate(n.get('says', []))],
                      auto=[dict(skill=a['skill'], ability=a['ability'], dc=a['dc'], tag=a['tag'], line=a['line']) for a in n.get('auto', [])],
                      effects=[dict(e, ko=c.eff_ko(e, i)) for e in n.get('effects', [])], sim=sorted(c.sim_nodes.get(nk, [])), visible=n['id'] in P['nodes'])
            opts = []
            for k, o in enumerate(n.get('options', [])):
                ex = c.exec[(i, n['id'], k)]
                vis = (n['id'], k) in P['options']
                reach = '%s/%d' % (nk, k) in c.r.opts
                tg = [o[t] for t in ('goto', 'success', 'fail') if o.get(t)]
                sim = sorted(set().union(*[c.sim_edges.get((i, n['id'], t), set()) for t in tg])) if tg else []
                same = [q for q, x in enumerate(n['options']) if q != k and set(tg) & {x.get(t) for t in ('goto', 'success', 'fail')}]
                okx = bool(ex) and all(x['ok'] for x in ex)
                hard = 'check' in o and ex and not any(x.get('passed') for x in ex if 'passed' in x)
                st = S_UNUSED if not vis else S_CHECK if hard or not okx or not reach else S_DONE
                opts.append(dict(i=k, text=o['text'], requires=o.get('requires', []), cond=cond_ko(o.get('requires')) if o.get('requires') else '',
                                 check=dict(o['check'], ko=c.check_ko(o['check'], att)) if 'check' in o else None, cost_gold=o.get('cost_gold'),
                                 goto=o.get('goto'), success=o.get('success'), fail=o.get('fail'), reply=o.get('reply'), fail_reply=o.get('fail_reply'),
                                 effects=[dict(e, ko=c.eff_ko(e, i)) for e in o.get('effects', [])], src=s.ref('nodes', j, 'options', k), status=st,
                                 evidence=dict(engine_run=okx, engine_runs=[dict(roll=x['roll'], to=x['to'], passed=x.get('passed'), delta=x['delta'], outcome=x['outcome'], stripped=bool(x.get('stripped'))) for x in ex],
                                               sim_routes=sim, sim_ambiguous=bool(sim and same), static_visible=vis, static_reachable=reach)))
            nr['options'] = opts
            nr['status'] = S_UNUSED if not nr['visible'] else S_DONE
            nodes.append(nr)
        rec['nodes'] = nodes
        # 끝나는 길: 끝 노드마다 가장 짧은 길
        ends = []
        for n in nodes:
            combat = any(e['type'] == 'hostile' for e in n['effects'])
            if n['end'] or combat:
                pth = P['nodes'].get(n['id'])
                steps = []
                if pth:
                    for a, b in zip(pth, pth[1:]):
                        steps.append(dict(node=a[0], option=b[1], via=b[2], to=b[0]) if b[1] is not None and len(b) > 2 else dict(node=a[0], to=b[0]))
                    steps = _steps(P['nodes'][n['id']], n['id'])
                ends.append(dict(node=n['id'], combat=combat, path=steps, effects=[e['ko'] for e in n['effects']]))
        rec['ends'] = ends
        fl = []
        for n in nodes:
            for e in n['effects'] + [x for o in n['options'] for x in o['effects']]:
                for f in ([e['flag']] if e['type'] == 'set_flag' else e['flags'] if e['type'] == 'result_flags' else []):
                    if f not in fl:
                        fl.append(f)
            for a in n['auto']:
                if a['tag'] not in fl:
                    fl.append(a['tag'])
        rec['flags_set'] = fl
        rec['after'] = [dict(who=x['who'], requires=x.get('requires', []), cond=cond_ko(x.get('requires')), text=x['text'], src=s.ref('after', q)) for q, x in enumerate(d.get('after', []))]
        rec['effects_after'] = [dict(flag=f, uses=[dict(ref=u['ref'], how=u['how'], neg=u['neg'], at=u['at']) for u in c.uses(f)]) for f in fl]
        ns, os_ = len(nodes), sum(len(n['options']) for n in nodes)
        bad = [1 for n in nodes for o in n['options'] if o['status'] != S_DONE] + [1 for n in nodes if n['status'] != S_DONE]
        dev = rec['maps'] and all(m in DEV_MAPS for m in rec['maps'])
        rec['status'] = S_CHECK if not rec['triggers'] or i not in c.r.dlg else S_PART if bad else S_DONE
        rec['stats'] = dict(nodes=ns, options=os_, ends=sum(1 for n in nodes if n['end']), checks=sum(1 for n in nodes for o in n['options'] if o['check']), conditional=sum(1 for n in nodes for o in n['options'] if o['requires']),
                            engine_run=sum(1 for n in nodes for o in n['options'] if o['evidence']['engine_run']), sim_nodes=sum(1 for n in nodes if n['sim']))
        out.append(rec)
    c.dialogues = {r['id']: r for r in out}
    return out


def _steps(path, last):
    out = []
    for q, x in enumerate(path):
        if len(x) == 3:
            out.append(dict(node=x[0], option=x[1], via=x[2]))
    return out


def lab(t, n=22):
    t = clean(t).replace('"', '＂').replace('\n', ' ')
    t = re.sub(r'[<>{}\[\]|#;`\\]', ' ', t)
    return t if len(t) <= n else t[:n] + '…'


def mermaid(c, r, pre=''):
    ids = {n['id']: '%sn%d' % (pre, q) for q, n in enumerate(r['nodes'])}
    L = ['flowchart TD']
    L.append('  %sS(["시작"]) --> %s' % (pre, ids[r['start']]))
    for q, s in enumerate(r['starts']):
        L.append('  %sS -->|"%s"| %s' % (pre, lab(s['cond'], 40), ids[s['node']]))
    for n in r['nodes']:
        fx = []
        for e in n['effects']:
            if e['type'] == 'set_flag':
                fx.append('⚑' + e['flag'])
            elif e['type'] == 'result_flags':
                fx += ['⚑' + f + '(전투 뒤)' for f in e['flags']]
            elif e['type'] == 'hostile':
                fx.append('⚔ 전투')
            elif e['type'] in ('pacify', 'recruit', 'leave_party', 'travel', 'give_item', 'take_item', 'gold', 'open_shop'):
                fx.append({'pacify': '☮ 평화', 'recruit': '＋동료', 'leave_party': '－동료', 'travel': '→맵 이동', 'give_item': '＋' + e.get('item', ''), 'take_item': '－' + e.get('item', ''), 'gold': '금화%+d' % e.get('add', 0), 'open_shop': '상점'}[e['type']])
        t = '%s<br/>%s' % (n['id'], lab(ko(n['text']))) + (''.join('<br/>' + x for x in fx))
        a, b = ('(["', '"])') if n['end'] else ('["', '"]')
        L.append('  %s%s%s%s' % (ids[n['id']], a, t, b))
        cl = 'fight' if any(e['type'] == 'hostile' for e in n['effects']) else 'fin' if n['end'] else ''
        if cl:
            L.append('  class %s %s' % (ids[n['id']], cl))
        if not n['visible']:
            L.append('  class %s dead' % ids[n['id']])
    for n in r['nodes']:
        for o in n['options']:
            c0 = '🔒' if o['requires'] else ''
            dead = o['status'] == S_UNUSED
            for t, m in (('goto', ''), ('success', '성공: '), ('fail', '실패: ')):
                if o.get(t):
                    ck = ' [%s]' % o['check']['ko'].replace('(', ' ').replace(')', '') if o['check'] and t == 'success' else ''
                    L.append('  %s %s|"%s%d. %s%s%s"| %s' % (ids[n['id']], '-.->' if dead or t == 'fail' else '-->', c0, o['i'] + 1, m, lab(ko(o['text']), 18), lab(ck, 40) if ck else '', ids[o[t]]))
    L += ['  classDef fight fill:#7a2f2f,color:#fff', '  classDef fin fill:#2f4f3f,color:#fff', '  classDef dead fill:#555,color:#ddd,stroke-dasharray:4']
    return '\n'.join(L)


def quote(t):
    return '\n'.join('> ' + x if x else '>' for x in t.split('\n'))


def ev(o):
    e = o['evidence']
    a = []
    if e['sim_routes']:
        a.append('줄거리 시뮬레이션(%s)%s' % (', '.join(e['sim_routes']), '*' if e['sim_ambiguous'] else ''))
    if e['engine_run']:
        a.append('엔진 실행')
    return ' · '.join(a) or '정적 분석만'


def page(c, r):
    F = DIR['dlg']
    i = r['id']
    o = ['# %s — %s' % (i, r['title']), '']
    o.append(table(['항목', '내용'], [
        ['화자', '%s / %s' % (ko(r['speaker']), en(r['speaker']))], ['인물', ', '.join(c.link('npc', p, F) for p in r['npcs']) or '— (장소·장면 대화)'], ['상태', '**%s**' % r['status']],
        ['맵', ', '.join(c.link('map', m, F) for m in r['maps']) or '맵과 무관'], ['태도', r['attitude']],
        ['규모', '노드 %(nodes)d · 선택지 %(options)d(조건 %(conditional)d, 판정 %(checks)d) · 끝 %(ends)d' % r['stats']],
        ['실행 확인', '엔진에서 선택지 %(engine_run)d/%(options)d 실행, 줄거리 시뮬레이션이 노드 %(sim_nodes)d/%(nodes)d 방문' % r['stats']], ['원본', '`%s`' % r['source']],
        ['기획 메모(원본 note_ko)', r['note_ko']]]))
    o += ['## 여는 조건', '']
    if r['triggers']:
        o.append(table(['방법', '조건', '원본'], [[trig_ko(c, t, F), cond_ko(t.get('requires')), '`%s`' % t['src']] for t in r['triggers']]))
    else:
        o.append('여는 곳을 찾지 못했다. **확인 필요**\n')
    o += ['## 시작 노드', '']
    rows = [[k + 1, s['cond'], '[%s](#%s)' % (s['node'], anchor('node ' + s['node'])), '`%s`' % s['src']] for k, s in enumerate(r['starts'])]
    rows.append(['기본', '위 조건이 모두 맞지 않을 때', '[%s](#%s)' % (r['start'], anchor('node ' + r['start'])), '`%s`' % r['source']])
    o.append(table(['순서', '조건(먼저 맞는 것)', '시작 노드', '원본'], rows))
    o += ['## 분기 흐름도', '', '```mermaid', mermaid(c, r), '```', '', '## 노드 전문', '']
    for n in r['nodes']:
        o.append('### node %s' % n['id'])
        o.append('')
        o.append('`%s` · 화자 %s%s%s' % (n['src'], ko(r['speaker']), ' · **대화 끝**' if n['end'] else '', '' if n['visible'] else ' · ⚠ **어떤 길로도 도달할 수 없음(%s)**' % n['status']))
        o.append('')
        o.append(quote(ko(n['text'])))
        o.append('')
        for x in n['says']:
            o += ['조건부 대사 — %s일 때 위 글 대신:' % x['cond'], '', quote(ko(x['text'])), '']
        for a in n['auto']:
            o += ['자동 판정(숨은 굴림) %s DC %d 성공 → 태그 %s, 덧붙는 글:' % (SKILL.get(a['skill'], a['skill']), a['dc'], c.link('flag', a['tag'], F)), '', quote(ko(a['line'])), '']
        if n['effects']:
            o += ['도착 효과: ' + ' / '.join(c.eff_ko(e, i, F) for e in n['effects']), '']
        if n['options'] and not n['end']:
            rows = []
            for x in n['options']:
                res = []
                if x['goto']:
                    res.append('→ [%s](#%s)' % (x['goto'], anchor('node ' + x['goto'])))
                if x['success']:
                    res.append('성공 → [%s](#%s)' % (x['success'], anchor('node ' + x['success'])))
                    res.append('실패 → [%s](#%s)' % (x['fail'], anchor('node ' + x['fail'])))
                if x['effects']:
                    res.append(('성공하면 ' if x['check'] else '') + ' / '.join(c.eff_ko(e, i, F) for e in x['effects']))
                if x['reply']:
                    res.append('대답(도착 글 대신): ' + ko(x['reply']))
                if x['fail_reply']:
                    res.append('실패 대답: ' + ko(x['fail_reply']))
                cd = [x['cond']] if x['cond'] else []
                if x['check']:
                    cd.append('🎲 ' + x['check']['ko'])
                if x['cost_gold']:
                    cd.append('금화 %s 필요' % x['cost_gold'])
                rows.append([x['i'] + 1, ko(x['text']), '<br>'.join(cd), '<br>'.join(res), x['status'] + ' — ' + ev(x), '`%s`' % x['src'].split(':')[-1]])
            o.append(table(['#', '선택지(원문)', '조건·판정', '결과와 다음', '상태', '줄'], rows))
    o += ['## 끝나는 길', '']
    T = {n['id']: n for n in r['nodes']}
    rows = []
    for e in r['ends']:
        st = ' → '.join('%s「%s」%s' % (p['node'], lab(ko(T[p['node']]['options'][p['option']]['text']), 26), {'success': '(성공)', 'fail': '(실패)'}.get(p['via'], '')) for p in e['path']) if e['path'] else ('바로' if T[e['node']]['visible'] else '도달 불가')
        rows.append(['[%s](#%s)%s' % (e['node'], anchor('node ' + e['node']), ' ⚔' if e['combat'] else ''), st, '<br>'.join(c.eff_ko(x, i, F) for x in T[e['node']]['effects']) or '변화 없음'])
    o.append(table(['끝 노드', '가장 짧은 길', '이때 일어나는 일'], rows))
    if r['after']:
        o += ['## 대화 뒤 동료의 한마디', '', table(['누가', '조건', '말', '원본'], [[c.pname(a['who']), a['cond'], ko(a['text']), '`%s`' % a['src']] for a in r['after']])]
    o += ['## 이 대화가 바꾸는 월드', '']
    if r['effects_after']:
        rows = []
        for x in r['effects_after']:
            us = ['%s — %s%s' % (c.ref_ko(u['ref'], F), u['how'], '(꺼져 있어야 함)' if u['neg'] else '') for u in x['uses'] if not u['ref'].startswith(('node:%s/' % i, 'option:%s/' % i)) and u['ref'] != 'dialogue:' + i]
            inn = sum(1 for u in x['uses']) - len(us)
            rows.append([c.link('flag', x['flag'], F), '<br>'.join(us) or ('이 대화 안에서만 쓰임' if inn else '⚠ 쓰는 곳 없음')])
        o.append(table(['켜지는 깃발·태그', '그 뒤 영향받는 콘텐츠'], rows))
    else:
        o.append('남는 깃발이 없다.\n')
    return '\n'.join(o)


def write(c, recs):
    F = DIR['dlg']
    c.wj(F + '/dialogues.json', recs)
    c.wc(F + '/dialogue_nodes.csv', ['dialogue', 'node', 'speaker', 'text_ko', 'text_en', 'end', 'effects', 'status', 'sim_routes', 'source'],
         [[r['id'], n['id'], r['title'], ko(n['text']), en(n['text']), n['end'], ' / '.join(e['ko'] for e in n['effects']), n['status'], ' '.join(n['sim']), n['src']] for r in recs for n in r['nodes']])
    c.wc(F + '/dialogue_options.csv', ['dialogue', 'node', 'option', 'text_ko', 'text_en', 'condition', 'check', 'cost_gold', 'goto', 'success', 'fail', 'effects', 'target_effects', 'reply_ko', 'fail_reply_ko', 'status', 'evidence', 'source'],
         [[r['id'], n['id'], o['i'] + 1, ko(o['text']), en(o['text']), o['cond'], o['check']['ko'] if o['check'] else '', o['cost_gold'] or '', o['goto'] or '', o['success'] or '', o['fail'] or '',
           ' / '.join(e['ko'] for e in o['effects']), ' || '.join('%s: %s' % (t, ' / '.join(e['ko'] for e in T[t]['effects'])) for t in (o['goto'], o['success'], o['fail']) if t and T[t]['effects']),
           ko(o['reply']), ko(o['fail_reply']), o['status'], ev(o), o['src']] for r in recs for T in [{n['id']: n for n in r['nodes']}] for n in r['nodes'] for o in n['options']])
    for r in recs:
        c.w('%s/%s.md' % (F, r['id']), page(c, r))
    by = collections.defaultdict(list)
    for r in recs:
        by[r['maps'][0] if r['maps'] else '(맵과 무관 — 휴식·캠프·코드)'].append(r)
    tot = collections.Counter()
    for r in recs:
        tot.update(r['stats'])
    o = ['# 대화 데이터베이스', '', '대화 %d개, 노드 %d개, 선택지 %d개(조건 %d, 판정 %d), 끝 노드 %d개. 대사는 원본 그대로이며 `[shout]` 같은 표시도 원본의 연출 표시다. 영어 원문은 `dialogues.json`·CSV·탐색기에 있다.' % (len(recs), tot['nodes'], tot['options'], tot['conditional'], tot['checks'], tot['ends']), '',
         '파일: [dialogues.json](dialogues.json) · [dialogue_nodes.csv](dialogue_nodes.csv) · [dialogue_options.csv](dialogue_options.csv)', '',
         '**읽는 법**', '', '- 선택지의 효과는 판정에 **성공했을 때만** 일어난다. 실패한 판정은 다시 시도할 수 없다(그 선택지가 사라진다. 남은 선택지가 하나도 없으면 다시 보인다).',
         '- 「대답」이 있는 선택지는 도착한 노드의 글 대신 그 대답이 보인다. 효과와 다음 선택지는 도착한 노드를 따른다.',
         '- 경험치·아이템·금화 보상은 인물과 노드마다 한 번만 준다.', '- 캠프에서 쉬는 동료와 말하면 엔진이 「파티 교대」 선택지를 덧붙인다(데이터에는 없다).',
         '- 상태 칸의 「엔진 실행」은 조건을 맞춰 준 상태에서 실제 엔진으로 그 선택지를 골라 본 결과이고, 「줄거리 시뮬레이션」은 처음부터 이어서 진행한 자동 플레이다. `*`는 같은 노드로 가는 다른 선택지일 수도 있다는 뜻이다.', '']
    for k in sorted(by, key=lambda m: (m.startswith('('), m)):
        o += ['## %s' % (c.db.map_name(k)), '', table(['대화', '화자', '인물', '노드', '선택지', '판정', '끝', '상태'], [[c.link('dlg', r['id'], F), r['title'], ', '.join(c.link('npc', p, F) for p in r['npcs']), r['stats']['nodes'], r['stats']['options'], r['stats']['checks'], r['stats']['ends'], r['status']] for r in by[k]])]
    c.w(F + '/README.md', '\n'.join(o))


if __name__ == '__main__':
    c = Ctx()
    R0 = build(c)
    write(c, R0)
    print(collections.Counter(r['status'] for r in R0), collections.Counter(o['status'] for r in R0 for n in r['nodes'] for o in n['options']))
