"""대화 하나 안의 길 분석: 그 대화를 여는 조건과 안에서 켜지는 깃발을 함께 들고 모든 선택지를 따라간다(기호 실행).
   여기서 '보일 수 없음'으로 나온 선택지는 그 대화의 어떤 길로도 조건이 맞지 않는다."""
from core import *

LIMIT = 60000


def entries(db, i):
    """그 대화가 열릴 때 확실한 조건들의 목록(열리는 길마다 하나)"""
    d = db.dlg[i]
    out = []
    oe = d.get('on_enter')
    for e in (oe if isinstance(oe, list) else [oe] if oe else []):
        out.append(('zone', e.get('requires', [])))
    for k in ('on_flags', 'on_long_rest', 'on_spot'):
        if k in d:
            out.append((k, d[k].get('requires', [])))
    if 'companion_talk' in d:
        out.append(('companion_talk', d['companion_talk'].get('requires', [])))
    for m, md in db.map.items():
        for s in md.get('spawns', []):
            if s.get('dialogue') == i:
                out.append(('spawn:%s/%s' % (m, s['id']), s.get('when', [])))
    return out or [('code', [])]


def assume(a, req):
    """조건을 받아들인 새 가정(모순이면 None)"""
    a = dict(a)
    for neg, al in atoms(req):
        if neg:
            for x in al:
                if a.get(x) is True:
                    return None
                a[x] = False
        else:
            if any(a.get(x) is True for x in al):
                continue
            left = [x for x in al if a.get(x) is not False]
            if not left:
                return None
            if len(left) == 1:
                a[left[0]] = True
    return a


def run(db, i):
    d = db.dlg[i]
    N = {n['id']: n for n in d['nodes']}
    rel = set()
    for n in d['nodes']:
        for o in n.get('options', []):
            for neg, al in atoms(o.get('requires')):
                rel |= set(al)
    for s in d.get('starts', []):
        for neg, al in atoms(s['requires']):
            rel |= set(al)
    seen_opt, seen_node, dead = {}, {}, {}
    todo, vis, cut = [], set(), False
    for why, req in entries(db, i):
        base = assume({}, req)
        if base is None:
            continue
        cur = [base]
        for s in d.get('starts', []):
            a = assume(base, s['requires'])
            if a is not None:
                todo.append((s['node'], a, ((s['node'], None),)))
            ats = atoms(s['requires'])
            if len(ats) == 1:  # 이 갈림이 안 맞았다는 가정(조건이 하나일 때만 확실)
                neg, al = ats[0]
                b = assume(base, ['|'.join(al)] if neg else ['!' + '|'.join(al)])
                if b is None:
                    base = None
                    break
                base = b
        if base is not None:
            todo.append((d['start'], base, ((d['start'], None),)))
            if i == 'camp_party':  # 엔진이 join_<이름>·rest_<이름>으로 바로 들어간다
                todo += [(n['id'], base, ((n['id'], None),)) for n in d['nodes']]
    while todo:
        nid, a, path = todo.pop(0)
        n = N.get(nid)
        if n is None:
            continue
        a = dict(a)
        eff(a, n.get('effects', []))
        key = (nid, frozenset((k, v) for k, v in a.items() if k in rel))
        if key in vis:
            continue
        vis.add(key)
        if len(vis) > LIMIT:
            cut = True
            break
        seen_node.setdefault(nid, path)
        if n.get('end') or not n.get('options') or any(e['type'] in ('end', 'hostile') for e in n.get('effects', [])):
            continue
        sure = False
        for k, o in enumerate(n['options']):
            b = assume(a, o.get('requires'))
            if b is None:
                continue
            seen_opt.setdefault((nid, k), path)
            if not o.get('cost_gold') and holds(a, o.get('requires')):
                sure = True
            for t in ('goto', 'success', 'fail'):
                if o.get(t) and t != 'goto' or t == 'goto' and o.get('goto'):
                    c = dict(b)
                    if t != 'fail':
                        eff(c, o.get('effects', []))
                    todo.append((o[t], c, path + ((nid, k, t),)))
        if not sure:
            dead.setdefault(nid, path)
    return dict(options=seen_opt, nodes=seen_node, maybe_dead=dead, states=len(vis), cut=cut)


def holds(a, req):
    for neg, al in atoms(req):
        if neg and not all(a.get(x) is False for x in al):
            return False
        if not neg and not any(a.get(x) is True for x in al):
            return False
    return True


def eff(a, effs):
    for e in effs:
        if e['type'] == 'set_flag':
            a[e['flag']] = True
        elif e['type'] == 'leave_party' and e.get('who'):
            a[e['who'] + '_in_party'] = False
        elif e['type'] == 'take_item':
            a.pop('item:' + e['item'], None)
