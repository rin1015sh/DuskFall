"""다시 열었을 때(앞에서 켠 깃발을 든 채) 무엇에 닿는가 — 보상 반복·서로 배타인 결과가 함께 켜지는지 검사"""
from ctx import *
import paths, rel


def run(db, i, start_state, frm=None):
    """그 상태로 대화를 열거나(frm=None) 노드 frm부터 이어서 → 닿는 (노드, 선택지) 집합, 노드 집합"""
    d = db.dlg[i]
    N = {n['id']: n for n in d['nodes']}
    todo = []
    if frm:
        todo.append((frm, dict(start_state)))
    else:
        for why, req in paths.entries(db, i):
            base = paths.assume(start_state, req)
            if base is None:
                continue
            for s in d.get('starts', []):
                a = paths.assume(base, s['requires'])
                if a is not None:
                    todo.append((s['node'], a))
                if a is not None and paths.holds(base, s['requires']):
                    base = None
                    break
                ats = atoms(s['requires'])
                if len(ats) == 1:
                    neg, al = ats[0]
                    b = paths.assume(base, ['|'.join(al)] if neg else ['!' + '|'.join(al)])
                    if b is None:
                        base = None
                        break
                    base = b
            if base is not None:
                todo.append((d['start'], base))
    seen, O, V = set(), set(), set()
    while todo and len(seen) < 20000:
        nid, a = todo.pop()
        n = N.get(nid)
        if n is None:
            continue
        a = dict(a)
        paths.eff(a, n.get('effects', []))
        key = (nid, frozenset(a.items()))
        if key in seen:
            continue
        seen.add(key)
        V.add(nid)
        if n.get('end') or not n.get('options') or any(e['type'] in ('end', 'hostile') for e in n.get('effects', [])):
            continue
        for k, o in enumerate(n['options']):
            b = paths.assume(a, o.get('requires'))
            if b is None:
                continue
            O.add((nid, k))
            for t in ('goto', 'success', 'fail'):
                if o.get(t):
                    c = dict(b)
                    if t != 'fail':
                        paths.eff(c, o.get('effects', []))
                    todo.append((o[t], c))
    return O, V


def state(c, i, nid, k=None):
    """그 노드(선택지)까지 가장 짧은 길을 지난 뒤의 상태"""
    P = c.paths[i]
    path = P['options'].get((nid, k)) if k is not None else P['nodes'].get(nid)
    T = {n['id']: n for n in c.db.dlg[i]['nodes']}
    a = {}
    if path:  # 말머리가 갈라 준 노드에서 시작했으면 그 조건은 이미 켜져 있다
        for s in c.db.dlg[i].get('starts', []):
            if s['node'] == path[0][0]:
                a = {x: True for neg, al in atoms(s['requires']) if not neg and len(al) == 1 for x in al}
    for x in path or []:
        paths.eff(a, T[x[0]].get('effects', []))
        if len(x) == 3 and x[2] != 'fail':
            paths.eff(a, T[x[0]]['options'][x[1]].get('effects', []))
    paths.eff(a, T[nid].get('effects', []))
    if k is not None:
        o = T[nid]['options'][k]
        paths.eff(a, o.get('effects', []))
        t = o.get('goto') or o.get('success')
        if t:
            paths.eff(a, T[t].get('effects', []))
    return a


def repeats(c):
    """선택지에 붙은 보상(노드 보상과 달리 한 번 막음이 없다)을 다시 받을 수 있는 곳"""
    out = []
    for i, r in c.dialogues.items():
        N = {n['id']: n for n in c.db.dlg[i]['nodes']}
        npc = any(t['type'] not in ('on_enter', 'on_flags', 'on_long_rest') for t in r['triggers'])
        for n in r['nodes']:
            for o in n['options']:
                rw = [e for e in o['effects'] if e['type'] in ('give_item', 'xp') or e['type'] == 'gold' and e['add'] > 0]
                if not rw or (n['id'], o['i']) not in c.paths[i]['options']:
                    continue
                took = [e['item'] for e in o['effects'] if e['type'] == 'take_item'] or o['cost_gold']
                st = state(c, i, n['id'], o['i'])
                t = o['goto'] or o['success']
                inner = False
                if t and not (N[t].get('end') or any(e['type'] in ('end', 'hostile') for e in N[t].get('effects', []))):
                    inner = (n['id'], o['i']) in run(c.db, i, st, t)[0]
                hostile = any(e['type'] in ('hostile', 'recruit', 'travel') for e in (N[t].get('effects', []) if t else []) + o['effects'])
                again = npc and not hostile and (n['id'], o['i']) in run(c.db, i, st)[0]
                if (inner or again) and not took:
                    out.append(dict(dialogue=i, node=n['id'], option=o['i'], rewards=[e['ko'] for e in rw], inner=inner, reopen=again, src=o['src'], text=o['text'], flags=sorted(k for k, v in st.items() if v)))
    return out


GROUPS = [['act1_refugees_saved', 'act1_refugees_given', 'act1_odric_blackmailed'], ['goblins_resettled', 'goblins_sold', 'goblins_scattered', 'goblins_slain'], ['ashcloak_truce', 'ashcloak_fled', 'ashcloak_slain'], ['house_kept_freed', 'house_protected', 'house_seized'], ['seventh_anchor_cut', 'seventh_anchor_kept'],
          ['bruna_goddess_released', 'bruna_mantle_taken', 'bruna_voice_embraced', 'olune_released', 'olune_given_to_king'], ['vesperon_heard_out', 'vesperon_defied', 'vesperon_bargained'], ['mark_spread_1', 'mark_refused_1'], ['mark_spread_2', 'mark_refused_2'], ['mark_spread_3', 'mark_refused_3'], ['act3_with_ashcloak', 'act3_with_house', 'act3_alone'],
          ['anchors_given', 'anchors_left'], ['isern_reversed_calc', 'isern_took_heir', 'isern_fled_with_maren'], ['act3_sun_set_free', 'act3_vesperon_caught_sun', 'act3_player_caught_sun', 'act3_rite_rewritten', 'act3_gnomon_shattered'], ['world_sun_set', 'world_endless']]


def clashes(c):
    """배타여야 할 결과가 다시 말 걸어 함께 켜질 수 있는가"""
    out = []
    for g in GROUPS:
        for a in g:
            for pa in rel.prods(c, a):
                if pa['kind'] not in ('node', 'option'):
                    continue
                v = pa['ref'].partition(':')[2].split('/')
                st = state(c, v[0], v[1], int(v[2]) if len(v) == 3 else None)
                st[a] = True
                T = {n['id']: n for n in c.db.dlg[v[0]]['nodes']}
                hostile = any(e['type'] in ('hostile', 'travel') for e in T[v[1]].get('effects', []))
                for b in g:
                    if a == b or st.get(b):
                        if a < b and st.get(b):
                            out.append(dict(first=a, then=b, by=pa['ref'], via='같은 자리에서 함께 켜짐'))
                        continue
                    for pb in rel.prods(c, b):
                        if pb['kind'] not in ('node', 'option'):
                            continue
                        w = pb['ref'].partition(':')[2].split('/')
                        typ = {t['type'] for t in c.dialogues[w[0]]['triggers']}
                        if typ <= {'on_enter', 'on_flags', 'on_long_rest'} and w[0] == v[0]:
                            continue
                        if w[0] == v[0] and hostile:
                            continue
                        O, V = run(c.db, w[0], st)
                        if (w[1] in V) if len(w) == 2 else ((w[1], int(w[2])) in O):
                            out.append(dict(first=a, then=b, by=pa['ref'], via=pb['ref'], at=pb['at'], first_at=pa['at']))
    return out


if __name__ == '__main__':
    import b_dialogue
    c = Ctx()
    b_dialogue.build(c)
    for x in repeats(c):
        print('R', x['dialogue'], x['node'], x['option'], x['rewards'], 'inner' if x['inner'] else '', 'reopen' if x['reopen'] else '', x['flags'])
    for x in clashes(c):
        print('X', x['first'], '→', x['then'], x['by'], x['via'])
