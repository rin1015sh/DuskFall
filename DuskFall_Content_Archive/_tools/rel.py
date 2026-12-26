"""깃발 하나가 켜지는 곳·바꾸는 곳을 사람이 읽을 정보로 (퀘스트·이벤트·깃발·흐름도 공용)"""
from ctx import *


def dlg_needs(c, d, nid, k=None):
    """그 노드(선택지)까지 가는 가장 짧은 길과 거기에 필요한 조건"""
    P = c.paths[d]
    path = P['options'].get((nid, k)) if k is not None else P['nodes'].get(nid)
    steps = [(x[0], x[1], x[2]) for x in (path or []) if len(x) == 3]
    T = {n['id']: n for n in c.dialogues[d]['nodes']}
    req = []
    chk = []
    for a, b, v in steps + ([(nid, k, 'goto')] if k is not None else []):
        o = T[a]['options'][b]
        req += o['requires']
        if o['check']:
            chk.append((o['check']['ko'], '실패' if v == 'fail' else '성공'))
        if o['cost_gold']:
            chk.append(('금화 %s' % o['cost_gold'], '지불'))
    return steps, req, chk


def prod(c, p, frm=None):
    """깃발을 켜는 곳 하나 → 정보"""
    kind, _, v = p['ref'].partition(':')
    r = dict(ref=p['ref'], how=p['how'], at=p['at'], op=p['op'], kind=kind, requires=list(p.get('req') or []), maps=[], npcs=[], text='', checks=[], path=[], fight=bool(p.get('after_combat') or p.get('death')))
    if kind in ('option', 'node', 'dialogue'):
        a = v.split('/')
        d = a[0]
        D = c.dialogues[d]
        r['maps'], r['npcs'] = D['maps'], D['npcs']
        r['dialogue'] = d
        if len(a) > 1:
            k = int(a[2]) if len(a) == 3 else None
            steps, req, chk = dlg_needs(c, d, a[1], k)
            r['path'] = ['%s:%d:%s' % (x, y + 1, z) for x, y, z in steps]
            if k is None and steps:  # 이 노드로 오는 마지막 선택지
                last = steps[-1]
                T = {n['id']: n for n in D['nodes']}
                r['text'] = ko(T[last[0]]['options'][last[1]]['text'])
            if k is not None:
                T = {n['id']: n for n in D['nodes']}
                r['text'] = ko(T[a[1]]['options'][k]['text'])
            r['requires'] += [x for x in req if x not in r['requires']]
            r['checks'] = chk
        tr = [t.get('requires') or [] for t in D['triggers']]
        r['open'] = [x for x in (tr[0] if len(tr) == 1 else [q for q in (tr[0] if tr else []) if all(q in t for t in tr)])]
    else:
        m = v.split('/')[0]
        if m in c.db.map:
            r['maps'] = [m]
        elif kind == 'cutscene':
            r['maps'] = [c.db.kind['cutscene'][v]['map']]
        elif kind == 'encounter':
            r['maps'] = [c.db.kind['encounter'][v]['map']]
        if kind == 'spawn':
            q = c.by_spawn.get(tuple(v.split('/', 1)))
            r['npcs'] = [q] if q else []
        r['open'] = []
    return r


def prods(c, f):
    seen, out = set(), []
    for p in c.g.prod.get(f, []):
        if p['op'] == 'set' and (p['ref'], p['how']) not in seen:
            m = p['ref'].partition(':')[2].split('/')[0]
            if m in DEV_MAPS:
                continue
            seen.add((p['ref'], p['how']))
            out.append(prod(c, p))
    return out


def prod_md(c, r, F, short=False):
    s = c.ref_ko(r['ref'], F)
    if r['text']:
        s += ' 「%s」' % clean(r['text'])
    ex = []
    if r['requires']:
        ex.append('조건 ' + cond_ko(r['requires']))
    ex += ['%s %s' % x for x in r['checks']]
    if r['kind'] not in ('option', 'node'):
        ex.append(r['how'])
    elif ' → ' in r['how']:
        ex.append(r['how'].split(' → ', 1)[1])
    return s + (' (%s)' % '; '.join(ex) if ex else '')


def pos_flags(req):
    return [a for neg, al in atoms(req) if not neg for a in al]


def neg_flags(req):
    return [a for neg, al in atoms(req) if neg for a in al]


def use_md(c, u, F):
    return '%s — %s%s' % (c.ref_ko(u['ref'], F), u['how'], '(꺼져 있어야 함)' if u['neg'] else '')


def sim_of(c, f):
    return sorted(c.sim_flags.get(f, []))
