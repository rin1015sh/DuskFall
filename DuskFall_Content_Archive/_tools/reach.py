"""도달 분석(정적). 깃발은 켜지기만 하고 부정 조건은 채울 수 있다고 본다(단조 근사) — 그래서 여기서 '닿지 않음'이면 정말 닿지 않는다.
   '닿음'은 부정 조건·우연까지 따지지 않은 상한이다(실행 증거는 sim·exec로 따로 적는다)."""
from core import *

ANY_TOKEN_OK = ('class', 'subclass', 'species', 'background', 'cap', 'prof', 'spell', 'level', 'regard', 'most', 'fond', 'sour', 'warm', 'cool', 'kin', 'shunned', 'knows', 'wanted', 'names', 'law')


GATE_DAYS = json.load(open(ROOT + '/data/content/gate_days.json', encoding='utf-8'))['gate_days']

class Reach:
    def __init__(self, db, g):
        self.db, self.g = db, g
        self.flags, self.maps, self.dlg, self.nodes, self.opts, self.comp, self.items = {}, {START_MAP: '새 게임 시작 맵'}, {}, {}, {}, {}, {}
        self.shops, self.spawns = {}, {}
        self.run()

    def ok(self, req):
        for neg, al in atoms(req):
            if neg:
                continue
            if not any(self.atom(a) for a in al):
                return False
        return True

    def atom(self, a):
        if ':' in a:
            h, v = a.split(':', 1)
            return v.split('*')[0] in self.items if h == 'item' else v.split('_')[0] in self.comp or v == 'two' if h in ('favor', 'love', 'here') else h in ANY_TOKEN_OK  # 호감도·연애·곁에 있음
        if a.endswith('_in_party'):
            return a[:-9] in self.comp
        return a in self.flags

    def put(self, d, k, why):
        if k not in d:
            d[k] = why
            self.dirty = True

    def run(self):
        db, g = self.db, self.g
        spells = {}
        for i, sp in db.kind['spell'].items():
            for e in walk_dicts(sp):
                if e.get('type') == 'dialogue_unlock':
                    self.flags.setdefault(e['tag'], '주문 ' + i)
        for t in ('charmed', 'disguised', 'suggested'):
            self.flags[t] = '주문 효과'
        self.dirty = True
        self.rounds = 0
        while self.dirty:
            self.dirty = False
            self.rounds += 1
            for m in list(self.maps):
                self._map(m)
            self._global()

    def _global(self):
        db = self.db
        camp = any(m.startswith('camp') for m in self.maps)
        for i, d in db.dlg.items():
            if i in self.dlg:
                self._dialogue(i)
                continue
            why = None
            oe = d.get('on_enter')
            for e in (oe if isinstance(oe, list) else [oe] if oe else []):
                if e['map'] in self.maps and self.ok(e.get('requires')) and (not e.get('npc') or e['npc'] in self.comp or '%s/%s' % (e['map'], e['npc']) in self.spawns):
                    why = '구역 진입 %s/%s' % (e['map'], e['zone'])
            if 'on_flags' in d and d['on_flags']['map'] in self.maps and self.ok(d['on_flags'].get('requires')):
                n = d['on_flags'].get('npc')
                why = '이어지는 장면 ' + d['on_flags']['map']
            if 'on_long_rest' in d and self.ok(d['on_long_rest'].get('requires')):
                why = '긴 휴식'
            if 'companion_talk' in d and d['companion_talk']['who'] in self.comp and self.ok(d['companion_talk'].get('requires')):
                why = '캠프에서 %s에게 말 걸기' % d['companion_talk']['who']
            if 'on_spot' in d and d['on_spot']['map'] in self.maps and self.ok(d['on_spot'].get('requires')):
                why = '자리 대화 ' + d['on_spot']['map']
            if i.startswith('favor_') and i[6:] in self.comp:
                why = '호감도가 갈리는 자리(favor.gd)'
            for m in self.maps:
                if any(f.get('dialogue') == i and self.ok(f.get('when')) for f in db.map[m].get('figures', [])):
                    why = '굳은 사람·행인에게 말 걸기 ' + m
            for g in GATE_DAYS:
                if g['after'] == i and 'gate_day_done' in self.flags:
                    why = '「문을 닫은 날」이 끝난 뒤'
            if i == 'camp_party':
                why = '캠프에서 동료를 들이거나 쉬게 할 때의 대답(camp_party.gd)'
            if i in ('law_confront', 'law_body'):
                why = '범죄 추궁(law.gd DIALOGUE)'
            if i in ('pick_blackmail', 'pick_recruit', 'pick_fear'):
                why = '소매치기 발각(pickpocket.gd)'
            if why:
                self.put(self.dlg, i, why)
                self._dialogue(i)
        for i, c in db.kind['cutscene'].items():
            if c['map'] in self.maps and self.ok(c.get('requires')):
                self.put(self.flags, 'cut_' + i, '컷신 ' + i)
                for f in c.get('set', []):
                    self.put(self.flags, f, '컷신 ' + i)
        for i, b in db.kind['bell'].items():
            if self.ok(b.get('when')) and (not b.get('left') or b['left'] in self.maps):
                self.put(self.flags, 'bell_%d' % b['n'], '종 ' + i)
        if any('mark_spread_%d' % k in self.flags for k in (1, 2, 3)):
            self.put(self.flags, 'brand_used', '낙인의 힘 사용')
            self.put(self.flags, 'brand_tinted', '낙인의 힘 세 번')
        for m in list(self.maps):
            for x in db.map[m].get('marches', []):  # 행렬 지키기(march.gd): 닿은 사람 수만큼 등불 깃발
                for f in x.get('set', []) + (['%s_%d' % (x['lamp_flag'], n + 1) for n in range(len(x.get('walkers', [])) or 6)] if x.get('lamp_flag') else []):
                    self.put(self.flags, f, '행렬 지키기 ' + m)
        for i in db.kind['vow']:
            if 'vow_' + i in self.flags and i in self.comp:
                self.put(self.flags, 'vow_kept_' + i, '약속 발동')
        for i, s in db.kind['shop'].items():
            if i in self.shops:
                for r in s['stock']:
                    self.put(self.items, r['item'], '상점 ' + i)
                for r in s.get('special', []):
                    if self.ok(r.get('when')):
                        self.put(self.items, r['item'], '상점 특별 ' + i)
        self.put(self.shops, 'camp_quartermaster', '엔진: 어디서나')
        for i, r in db.kind['recipe'].items():
            if all(x in self.items for x in r['needs']):
                self.put(self.items, i, '연금술')

    def _eff(self, effs, why, m=None, d=None):
        for e in effs:
            t = e['type']
            if t == 'set_flag':
                self.put(self.flags, e['flag'], why)
            elif t == 'result_flags':
                for f in e['flags']:
                    self.put(self.flags, f, why + ' → 전투 결과')
            elif t == 'give_item':
                self.put(self.items, e['item'], why)
            elif t == 'open_shop':
                self.put(self.shops, e['shop'], why)
            elif t == 'travel':
                self.put(self.maps, e['to'], why)
            elif t == 'gate_day':
                for g in GATE_DAYS:
                    if g['id'] == e['gate_day']:
                        for f in ['gate_day_done', 'gate_day_tried'] + ['gd_out_' + x['id'] for x in g['people']]:
                            self.put(self.flags, f, '문을 닫은 날(gate_day.gd)')
            elif t == 'recruit' and d:
                for w in companions_of(self.db, d):
                    self.put(self.comp, w, why)
            elif t == 'brand':
                if e['op'].startswith('lend'):
                    self.put(self.flags, 'eye_lent', why)
                    self.put(self.flags, 'eye_returned', why)

    def _dialogue(self, i):
        d = self.db.dlg[i]
        N = {n['id']: n for n in d['nodes']}
        if any(e.get('once', True) for e in (d['on_enter'] if isinstance(d.get('on_enter'), list) else [d['on_enter']] if d.get('on_enter') else [])) or 'on_flags' in d:
            self.put(self.flags, 'seen_' + i, '대화 ' + i)
        todo = [d['start']] + [s['node'] for s in d.get('starts', []) if self.ok(s['requires'])]
        if i == 'camp_party':  # 엔진이 join_<이름>·rest_<이름>을 고른다
            todo += list(N)
        seen = set()
        while todo:
            n = todo.pop()
            if n in seen or n not in N:
                continue
            seen.add(n)
            self.put(self.nodes, '%s/%s' % (i, n), self.dlg.get(i))
            why = '대화 %s/%s' % (i, n)
            for a in N[n].get('auto', []):
                self.put(self.flags, a['tag'], why + ' 자동 판정')
            self._eff(N[n].get('effects', []), why, d=i)
            if N[n].get('end'):
                continue
            for k, o in enumerate(N[n].get('options', [])):
                if not self.ok(o.get('requires')):
                    continue
                self.put(self.opts, '%s/%s/%d' % (i, n, k), why)
                self._eff(o.get('effects', []), why + ' 선택지 %d' % (k + 1), d=i)
                for t in ('goto', 'success', 'fail'):
                    if o.get(t):
                        todo.append(o[t])

    def link(self, l, why):
        if 'flag' in l and l.get('do') != 'off':
            self.put(self.flags, l['flag'], why)
        for w in l.get('wrong', []):
            self.link(w, why)

    def _map(self, m):
        db = self.db
        d = db.map[m]
        for j, t in enumerate(d.get('transitions', [])):
            if self.ok(t.get('when')):
                self.put(self.maps, t['to'], '맵 이동 칸 %s' % m)
        if m not in ('sandbox', 'test_arena'):
            self.put(self.maps, d.get('camp_map', 'camp'), '캠프(긴 휴식)')
        for s in d.get('spawns', []):
            if not self.ok(s.get('when')):
                continue
            k = '%s/%s' % (m, s['id'])
            self.put(self.spawns, k, '등장')
            if 'dialogue' in s:
                self.put(self.dlg, s['dialogue'], '%s의 %s에게 말 걸기' % (m, s['id']))
            for po in s.get('posts', []):
                if 'dialogue' in po and self.ok(po.get('when')):
                    self.put(self.dlg, po['dialogue'], '%s의 옮겨 선 %s에게 말 걸기' % (m, s['id']))
            if 'story_id' in s:
                self.put(self.flags, 'dead_' + s['story_id'], k + ' 죽음')
                self.put(self.flags, 'spared_' + s['story_id'], k + ' 살려 둠')
            for f in s.get('death_flags', []) + s.get('retreat', {}).get('set', []):
                self.put(self.flags, f, k)
            for w, n in list(spawn_loot(db, m, s).items()):
                self.put(self.items, w, k + ' 전리품·품')
        for z in d.get('zone_rewards', []):
            if self.ok(z.get('when')):
                for f in z.get('set', []):
                    self.put(self.flags, f, '구역 정리 %s/%s' % (m, z['zone']))
        for x in d.get('examines', []):
            if self.ok(x.get('requires')):
                for q in ('success', 'fail'):
                    for f in x.get(q, {}).get('unlock', []):
                        self.put(self.flags, f, '살펴보기 %s/%s' % (m, x['id']))
                    for it in x.get(q, {}).get('items', []):
                        self.put(self.items, it, '살펴보기 %s/%s' % (m, x['id']))
        for x in d.get('objects', []):
            w = '장치 %s/%s' % (m, x['id'])
            if self.ok(x.get('lever', {}).get('requires')):
                for l in x.get('lever', {}).get('links', []):
                    self.link(l, w)
            for l in x.get('on_break', []):
                self.link(l, w)
            for it in x.get('loot', {}):
                self.put(self.items, it, '물체 %s/%s' % (m, x['id']))
        for p in db.kind['placed'].values():
            if p['map'] == m:
                self.put(self.items, p['item'], '정해진 자리 %s' % p['id'])
        for x in d.get('plates', []):
            for l in x.get('links', []):
                self.link(l, '압력판')
        for x in d.get('traps', []):
            for it in x.get('yields', {}):
                self.put(self.items, it, '함정 해체 %s/%s' % (m, x['id']))
        for x in d.get('links', []):
            if 'bar' in x:
                self.put(self.flags, x['bar']['flag'], '빗장 %s' % m)
        for x in d.get('holds', []):
            if self.ok(x.get('when')):
                for f in x['set']:
                    self.put(self.flags, f, '버티기 %s' % x['zone'])
        for x in d.get('escapes', []):
            for f in x.get('set', []):
                self.put(self.flags, f, '빠져나감')
        for x in d.get('arenas', []):
            if x.get('break', {}).get('flag'):
                self.put(self.flags, x['break']['flag'], '싸움터')
        for i, e in db.kind['encounter'].items():
            if e['map'] == m:
                for s in e.get('spoils', []):
                    self.put(self.items, s['item'], '조우 전리품 ' + i)
                for w in e.get('waves', []):
                    for l in w.get('links', []):
                        self.link(l, '전투 도움 ' + i)


_cmap = {}


def companions_of(db, dlg):
    """영입 대화 → 동료 이름(그 대화를 단 스폰 id)"""
    if not _cmap:
        for m, d in db.map.items():
            for s in d.get('spawns', []):
                if 'companion' in s and 'dialogue' in s:
                    _cmap.setdefault(s['dialogue'], set()).add(s['id'].split('_')[0] if s['id'].split('_')[0] in COMPANIONS else s['id'])
                    for po in s.get('posts', []):
                        if 'dialogue' in po:
                            _cmap.setdefault(po['dialogue'], set()).add(s['id'])
        for i, d in db.dlg.items():
            oe = d.get('on_enter')
            for e in (oe if isinstance(oe, list) else [oe] if oe else []) + ([d['on_flags']] if 'on_flags' in d else []):
                if e.get('npc') in COMPANIONS:
                    _cmap.setdefault(i, set()).add(e['npc'])
    return _cmap.get(dlg, set())


def spawn_loot(db, m, s):
    """그 스폰에게서 얻을 수 있는 것: {아이템: [경로...]} (죽이거나 소매치기). 확률이 있는 것도 넣는다."""
    out = collections.defaultdict(list)
    mon = s.get('monster')
    if not mon:
        return out
    md = db.kind['monster'].get(mon, {})
    typ = md.get('creature_type')
    neutral = s.get('team') == 'neutral'
    # 품(소매치기) — 인물 > 세력 > 몬스터
    best, rank = None, 0
    for p in db.kind['pocket'].values():
        r = 3 if s['id'] in p.get('who', []) else 2 if s.get('faction') and s['faction'] in p.get('factions', []) else 1 if mon in p.get('monsters', []) else 0
        if r > rank:
            best, rank = p, r
    if neutral and typ == 'humanoid' and best:
        for r in best['items']:
            out[r['item']].append('품 `%s`(확률 %d%%)' % (best['id'], round(100 * r.get('chance', 1))))
    else:
        for i, t in db.kind['loot_table'].items():
            if mon in t.get('monsters', []) or typ in t.get('types', []) or (m in t.get('regions', []) and typ != 'beast'):
                for r in t['rolls']:
                    out[r['item']].append('시체 표 `%s`(확률 %d%%)' % (i, round(100 * r['chance'])))
    for a in md.get('art', {}).get('doll', {}), md:
        pass
    return out
