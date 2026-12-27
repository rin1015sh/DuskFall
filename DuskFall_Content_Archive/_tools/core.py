"""DuskFall 콘텐츠 아카이브 — 공용: 데이터 읽기, 원본 줄 번호, 조건 풀이, 깃발 생산·소비 그래프, 도달 분석.
게임 파일은 읽기만 한다. 엔진이 편 맵(집 도면 포함)은 13_Raw_Data/engine/ 의 덤프를 쓴다."""
import collections, glob, json, os, re

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
ARC = os.path.join(ROOT, 'DuskFall_Content_Archive')
ENG = os.path.join(ARC, '13_Raw_Data', 'engine')
START_MAP = 'tithe_cells'  # scenes/ui/main_menu.gd START_MAP


def rd(p):
    with open(os.path.join(ROOT, p), encoding='utf-8') as f:
        return json.load(f)


# ---------- 줄 번호 ----------
_tok = re.compile(r'"(?:[^"\\]|\\.)*"|[{}\[\]:,]|[^\s{}\[\]:,"]+')


def line_index(text):
    """JSON 글 → {(경로 튜플): 줄 번호}. 사전·목록이 시작하는 줄만 적는다."""
    import bisect
    nl = [m.start() for m in re.finditer('\n', text)]
    out, stack = {}, []  # stack: [종류, 열쇠/번호, 열쇠 기다림]
    path = []
    for m in _tok.finditer(text):
        t = m.group()
        if t in '{[':
            ln = bisect.bisect(nl, m.start()) + 1
            if stack:
                path.append(stack[-1][1])
            out[tuple(path)] = ln
            stack.append([t, 0 if t == '[' else None, t == '{'])
        elif t in '}]':
            stack.pop()
            if path and stack:
                path.pop()
        elif t == ',':
            if stack[-1][0] == '[':
                stack[-1][1] += 1
            else:
                stack[-1][2] = True
        elif t == ':':
            pass
        elif stack and stack[-1][0] == '{' and stack[-1][2]:
            stack[-1][1] = json.loads(t)
            stack[-1][2] = False
    return out


class Src:
    """원본 파일 하나: 데이터 + 줄 번호"""
    cache = {}

    def __init__(self, path):
        self.path = path
        self.text = open(os.path.join(ROOT, path), encoding='utf-8').read()
        self.data = json.loads(self.text)
        self._ln = None

    @classmethod
    def get(cls, path):
        if path not in cls.cache:
            cls.cache[path] = cls(path)
        return cls.cache[path]

    def line(self, *p):
        if self._ln is None:
            self._ln = line_index(self.text)
        p = tuple(p)
        while p and p not in self._ln:
            p = p[:-1]
        return self._ln.get(p, 1)

    def ref(self, *p):
        return '%s:%d' % (self.path, self.line(*p))


def ko(o):
    return o.get('ko', '') if isinstance(o, dict) else (o or '')


def en(o):
    return o.get('en', '') if isinstance(o, dict) else ''


# ---------- 읽기 ----------
KEYMAP = {'items': 'item', 'encounters': 'encounter', 'quests': 'quest', 'shops': 'shop'}


class DB:
    def __init__(self):
        self.dlg, self.dsrc = {}, {}
        for f in sorted(glob.glob(ROOT + '/data/dialogues/*.json')):
            s = Src.get(os.path.relpath(f, ROOT))
            self.dlg[s.data['id']] = s.data
            self.dsrc[s.data['id']] = s
        self.raw_map, self.map, self.eng, self.msrc = {}, {}, {}, {}
        for f in sorted(glob.glob(ROOT + '/data/maps/*.json')):
            s = Src.get(os.path.relpath(f, ROOT))
            i = s.data['id']
            self.raw_map[i], self.msrc[i] = s.data, s
            self.eng[i] = json.load(open('%s/map_%s.json' % (ENG, i), encoding='utf-8'))
            self.map[i] = self.eng[i]['map']
        self.where = {}  # (kind, id) → "파일:줄"
        self.kind = collections.defaultdict(dict)
        C = 'data/content/'
        for f, k, ks in [('items', 'item', ['items']), ('loot_items', 'item', ['items']), ('weapons', 'weapon', ['weapons']), ('armor', 'armor', ['armor']),
                         ('spells', 'spell', ['spells']), ('shops', 'shop', ['shops']), ('feats', 'feat', ['feats']), ('species', 'species', ['species']),
                         ('species', 'lineage', ['lineages']), ('backgrounds', 'background', ['backgrounds']), ('encounters', 'encounter', ['encounters']),
                         ('loot_tables', 'loot_table', ['tables']), ('loot_tables', 'placed', ['placed']), ('pockets', 'pocket', ['pockets']),
                         ('recipes', 'recipe', ['recipes']), ('bells', 'bell', ['bells']), ('deeds', 'deed', ['deeds']), ('banters', 'banter', ['banters']),
                         ('gossips', 'gossip', ['gossips']), ('chores', 'chore', ['chores']), ('communities', 'community', ['communities']),
                         ('name_lines', 'name_line', ['name_lines']), ('vows', 'vow', ['vows']), ('plates', 'plate', ['plates']),
                         ('brand_powers', 'brand_power', ['brand_powers'])]:
            self._list(C + f + '.json', k, ks[0])
        # 주머니 뽑기(`pick`: 여럿 가운데 하나)는 물건마다 나눈 확률로 편다
        for k, f in [('loot_table', 'rolls'), ('pocket', 'items')]:
            for i, t in self.kind[k].items():
                L = [dict({x: v for x, v in r.items() if x != 'pick'}, item=j, chance=r.get('chance', 1) / len(bag)) if 'pick' in r else r
                     for r in t.get(f, []) for bag in [self.kind['loot_table'][r['pick']]['bag'] if 'pick' in r else [r.get('item')]] for j in bag]
                self.kind[k][i] = dict(t, **{f: L})
        self._list(C + 'quests.json', 'quest', None)
        for f in sorted(glob.glob(ROOT + '/data/content/regions/*.json')):
            r = os.path.relpath(f, ROOT)
            top = r.rsplit('_', 1)[1][:-5]
            self._list(r, KEYMAP[top], top)
        R = 'data/rules/'
        for f, k in [('actions', 'action'), ('weapon_actions', 'weapon_action'), ('conditions', 'condition'), ('surfaces', 'surface'), ('reactions', 'reaction'),
                     ('materials', 'material'), ('capabilities', 'capability'), ('choice_options', 'choice_option'), ('crimes', 'crime'), ('regard', 'regard'),
                     ('difficulty', 'difficulty'), ('pacing', 'pacing'), ('glossary', 'glossary')]:
            self._list(R + f + '.json', k, None)
        for f in sorted(glob.glob(ROOT + '/data/classes/*.json')):
            self._one(os.path.relpath(f, ROOT), 'class')
        for f in sorted(glob.glob(ROOT + '/data/monsters/*.json')):
            self._one(os.path.relpath(f, ROOT), 'monster')
        for f in sorted(glob.glob(ROOT + '/data/cutscenes/*.json')):
            self._one(os.path.relpath(f, ROOT), 'cutscene')
        self.epilogue = Src.get(C + 'epilogue.json')
        self.progression = Src.get(R + 'progression.json').data
        self.texts = json.load(open(ENG + '/texts.json', encoding='utf-8'))
        self.engine_ids = json.load(open(ENG + '/engine_ids.json', encoding='utf-8'))
        self.engine_items = json.load(open(ENG + '/engine_items.json', encoding='utf-8'))

    def _one(self, path, kind):
        s = Src.get(path)
        self.kind[kind][s.data['id']] = s.data
        self.where[(kind, s.data['id'])] = path + ':1'

    def _list(self, path, kind, key):
        s = Src.get(path)
        d = s.data
        pre = ()
        if isinstance(d, dict):
            if key is None:
                key = next(k for k in d if isinstance(d[k], list) and d[k] and isinstance(d[k][0], dict))
            pre, d = (key,), d[key]
        for i, o in enumerate(d):
            self.kind[kind][o['id']] = o
            self.where[(kind, o['id'])] = s.ref(*pre, i)

    def item(self, i):
        for k in ('item', 'weapon', 'armor'):
            if i in self.kind[k]:
                return self.kind[k][i]
        return self.engine_items.get(i, {})

    def item_name(self, i):
        return ko(self.item(i).get('name', i)) or i

    def map_name(self, m):
        return ko(self.raw_map[m]['name']) if m in self.raw_map else m


# ---------- 조건 ----------
TOKEN_KO = {'class': '직업', 'subclass': '하위 직업', 'species': '종족', 'background': '배경', 'cap': '능력 태그', 'prof': '숙련', 'spell': '주문 보유', 'level': '레벨 이상',
            'item': '소지품', 'regard': '동료가 세 번 이상 본 표식', 'most': '동료가 가장 많이 본 표식', 'fond': '동료 호감 +3 이상', 'sour': '동료 반감 −3 이하', 'warm': '마음이 기욺(호감 +2 이상)', 'cool': '마음이 상함(호감 0 미만)', 'kin': '공동체 이웃 이상',
            'shunned': '공동체 꺼림 이하', 'knows': '상대가 기억하는 일', 'wanted': '수배', 'names': '이름의 책', 'law': '추궁 상태'}


def atoms(req):
    """requires 목록 → [(부정?, [원자...])]. `a|!b`(a가 있거나 b가 없거나)는 처음부터 채워져 있어 닿을 수 있는지 볼 때는 뺀다(raw_atoms에는 있다)"""
    return [(t.startswith('!'), t.lstrip('!').split('|')) for t in (req or []) if '|!' not in t]


def raw_atoms(req):
    """[(항목 전체 부정?, [(원자, 그 이름만 부정?)...])] — 맨 앞 `!`는 항목 전체, 둘째부터의 `!`는 그 이름만"""
    return [(t.startswith('!'), [(a.lstrip('!'), a.startswith('!')) for a in (t[1:] if t.startswith('!') else t).split('|')]) for t in (req or [])]


def is_flag_atom(a):
    return ':' not in a and not a.endswith('_in_party')


def cond_ko(req, names=None):
    if not req:
        return '조건 없음(항상)'
    out = []
    for neg, al in raw_atoms(req):
        ps = []
        for a, off in al:
            if ':' in a:
                h, v = a.split(':', 1)
                ps.append('[%s: %s]' % (TOKEN_KO.get(h, h), v))
            elif a.endswith('_in_party'):
                ps.append('[동행: %s]' % a[:-9])
            else:
                ps.append('`%s`' % a)
            if off:
                ps[-1] = '꺼짐(%s)' % ps[-1]
        s = ' 또는 '.join(ps)
        out.append(('모두 꺼짐(%s)' if neg and len(ps) > 1 else '꺼짐(%s)' if neg else ('(%s)' if len(ps) > 1 else '%s')) % s)
    return ' 그리고 '.join(out)


def qcond_flags(c, neg=False):
    """퀘스트 조건 나무 → [(종류, 이름, 부정)]"""
    out = []
    for k in ('all', 'any'):
        for x in c.get(k, []):
            out += qcond_flags(x, neg)
    if 'not' in c:
        out += qcond_flags(c['not'], not neg)
    for k in ('flag', 'tag', 'zone_cleared', 'goal', 'map'):
        if k in c:
            out.append((k, c[k], neg))
    return out


def qcond_ko(c):
    if 'all' in c:
        return '(' + ' 그리고 '.join(qcond_ko(x) for x in c['all']) + ')'
    if 'any' in c:
        return '(' + ' 또는 '.join(qcond_ko(x) for x in c['any']) + ')'
    if 'not' in c:
        return '아님 ' + qcond_ko(c['not'])
    if 'flag' in c:
        return '깃발 `%s`' % c['flag']
    if 'tag' in c:
        return '대화 태그 `%s`' % c['tag']
    if 'zone_cleared' in c:
        return '구역 정리 `%s`' % c['zone_cleared']
    if 'goal' in c:
        return '배경 목표 `%s`' % c['goal']
    if 'map' in c:
        return '맵 방문 `%s`' % c['map']
    return json.dumps(c, ensure_ascii=False)


# ---------- 깃발 그래프 ----------
COMPANIONS = ['isern', 'torvan', 'bruna', 'tis', 'leonic', 'orso', 'sayra', 'iren']


class Graph:
    """prod[이름] = [{op, how, ref, at, req}] / cons[이름] = [{how, ref, at, neg}]"""

    def __init__(self, db):
        self.db = db
        self.prod = collections.defaultdict(list)
        self.cons = collections.defaultdict(list)
        self.build()

    def P(self, f, how, ref, at, req=None, op='set', **kw):
        self.prod[f].append(dict(op=op, how=how, ref=ref, at=at, req=req or [], **kw))

    def C(self, req, how, ref, at, **kw):
        for neg, al in raw_atoms(req):
            for a, off in al:
                self.cons[a].append(dict(how=how, ref=ref, at=at, neg=neg != off, **kw))

    def CQ(self, c, how, ref, at, **kw):
        for k, v, neg in qcond_flags(c):
            name = v if k in ('flag', 'tag') else '%s:%s' % (k, v)
            self.cons[name].append(dict(how=how, ref=ref, at=at, neg=neg, **kw))

    def link(self, l, how, ref, at, req, mp):
        if 'flag' in l and 'count' not in l and 'sequence' not in l:
            self.P(l['flag'], how, ref, at, req, op='clear' if l.get('do') == 'off' else 'set')
        if 'count' in l and 'flag' in l:
            self.P(l['flag'], how + '(%s %d개 모두)' % (l['count'], l['need']), ref, at, req)
        if 'sequence' in l:
            if 'flag' in l:
                self.P(l['flag'], how + '(순서 %s/%s번째)' % (l['step'], l['of']), ref, at, req)
            for w in l.get('wrong', []):
                self.link(w, how + ' — 순서 틀림', ref, at, req, mp)
        if 'if' in l:
            self.C([l['if']], how + ' 무리 진정 조건', ref, at)

    def build(self):
        db = self.db
        for i, d in db.dlg.items():
            s = db.dsrc[i]
            r = 'dialogue:' + i
            oe = d.get('on_enter', [])
            once = False
            for j, e in enumerate(oe if isinstance(oe, list) else [oe]):
                at = s.ref('on_enter', j) if isinstance(oe, list) else s.ref('on_enter')
                self.C(e.get('requires'), '구역 진입 대화 조건', r, at)
                once = once or e.get('once', True)
            if once or 'on_flags' in d:
                self.P('seen_' + i, '대화가 한 번 열림', r, s.ref())
                self.C(['!seen_' + i], '한 번만 열리는 대화', r, s.ref(), engine=True)
            for k in ('on_flags', 'on_long_rest', 'companion_talk', 'on_spot'):
                if k in d:
                    self.C(d[k].get('requires'), {'on_flags': '이어지는 장면 조건', 'on_long_rest': '긴 휴식 장면 조건', 'companion_talk': '캠프 대화 조건', 'on_spot': '자리 대화 조건'}[k], r, s.ref(k))
            for j, e in enumerate(d.get('starts', [])):
                self.C(e['requires'], '시작 노드 갈림(%s)' % e['node'], r, s.ref('starts', j))
            for j, e in enumerate(d.get('after', [])):
                self.C(e.get('requires'), '대화 뒤 한마디 조건(%s)' % e['who'], r, s.ref('after', j))
            for j, n in enumerate(d['nodes']):
                nr = 'node:%s/%s' % (i, n['id'])
                for k, e in enumerate(n.get('says', [])):
                    self.C(e['requires'], '조건부 대사', nr, s.ref('nodes', j, 'says', k))
                for k, a in enumerate(n.get('auto', [])):
                    self.P(a['tag'], '자동 판정 성공(%s DC %d)' % (a['skill'], a['dc']), nr, s.ref('nodes', j, 'auto', k), tag=True)
                self._eff(n.get('effects', []), '노드 도착', nr, lambda k, j=j: s.ref('nodes', j, 'effects', k))
                for k, o in enumerate(n.get('options', [])):
                    orf = 'option:%s/%s/%d' % (i, n['id'], k)
                    self.C(o.get('requires'), '선택지 조건', orf, s.ref('nodes', j, 'options', k))
                    self._eff(o.get('effects', []), '선택지' + (' 판정 성공' if 'check' in o else ''), orf, lambda q, j=j, k=k: s.ref('nodes', j, 'options', k, 'effects', q))
        for m, d in db.map.items():
            self._map(m, d)
        for i, c in db.kind['cutscene'].items():
            r, at = 'cutscene:' + i, db.where[('cutscene', i)]
            self.C(c.get('requires'), '컷신 조건', r, at)
            self.P('cut_' + i, '컷신 재생', r, at)
            for f in c.get('set', []):
                self.P(f, '컷신이 끝남', r, at, c.get('requires'))
        for i, q in db.kind['quest'].items():
            r, at = 'quest:' + i, db.where[('quest', i)]
            for c in q.get('start', []):
                self.CQ(c, '퀘스트 시작', r, at)
            for st in q['steps']:
                self.CQ(st['when'], '퀘스트 단계 ' + st['id'] + (' (완료)' if st.get('completes') else ' (실패)' if st.get('fails') else ''), r, at, step=st['id'])
        for a, st in enumerate(db.epilogue.data['stages']):
            at = db.epilogue.ref('stages', a)
            if 'when' in st:
                self.CQ(st['when'], '에필로그 묶음 ' + st['id'], 'epilogue:' + st['id'], at)
            for b, sl in enumerate(st['slides']):
                if 'when' in sl:
                    self.CQ(sl['when'], '에필로그 장면', 'epilogue:%s/%s' % (st['id'], sl['id']), db.epilogue.ref('stages', a, 'slides', b))
        for f in ('world_sun_set', 'world_endless'):
            self.C([f], '에필로그 시작(엔진)', 'code:epilogue', 'scripts/rules/epilogue.gd:9')
        for i, b in db.kind['bell'].items():
            r, at = 'bell:' + i, db.where[('bell', i)]
            self.C(b.get('when'), '종이 울리는 조건', r, at)
            self.P('bell_%d' % b['n'], '종 %d번째' % b['n'], r, at, b.get('when'))
            for nw in b.get('news', []):
                self.C(nw.get('when'), '종소식 조건', r, at)
        for k, key, how in [('deed', None, '사건 장부'), ('brand_power', None, '낙인의 힘 획득')]:
            for i, o in db.kind[k].items():
                self.C([o['flag']] if 'flag' in o else (o.get('when') or o.get('requires')), how, k + ':' + i, db.where[(k, i)])
        for k, how in [('banter', '동료끼리의 말'), ('gossip', '마을 사람 말'), ('chore', '마을 사람 일감')]:
            for i, o in db.kind[k].items():
                self.C(o.get('when'), how, k + ':' + i, db.where[(k, i)])
        for i, v in db.kind['vow'].items():
            self.C(['vow_' + i], '약속이 전투에서 돌아옴', 'vow:' + i, db.where[('vow', i)])
            self.P('vow_kept_' + i, '약속 발동', 'vow:' + i, db.where[('vow', i)], ['vow_' + i])
        for i, v in db.kind['name_line'].items():
            self.C(['dead_' + i, '!spared_' + i], '이름의 책에 적힘', 'name_line:' + i, db.where[('name_line', i)])
        for i, sh in db.kind['shop'].items():
            for sp in sh.get('special', []):
                self.C(sp.get('when'), '상점 특별 물건(%s)' % sp['item'], 'shop:' + i, db.where[('shop', i)])
        for i, e in db.kind['encounter'].items():
            for w in e.get('waves', []):
                self.C(w.get('when'), '증원·도움 조건', 'encounter:' + i, db.where[('encounter', i)])
                for l in w.get('links', []):
                    self.link(l, '전투 도움 ' + i, 'encounter:' + i, db.where[('encounter', i)], w.get('when'), e['map'])
        # 코드가 직접 다루는 깃발
        G = 'scripts/rules/'
        self.P('brand_used', '낙인의 힘을 처음 씀', 'code:brand', G + 'brand.gd:36')
        self.P('brand_tinted', '낙인의 힘을 세 번 씀', 'code:brand', G + 'brand.gd:38')
        for f in ('brand_used', 'brand_tinted'):
            self.P(f, '대화 효과 brand/cleanse', 'code:brand', G + 'brand.gd:96', op='clear')
        self.P('eye_lent', '대화 효과 brand/lend_player·lend_ally', 'code:brand', G + 'brand.gd:110')
        self.P('eye_returned', '대화 효과 brand/return 또는 점등인이 죽음', 'code:brand', G + 'brand.gd:118')
        self.P('eye_lent', '눈을 돌려받음', 'code:brand', G + 'brand.gd:119', op='clear')
        self.C(['dead_lamplighter'], '맡긴 눈을 돌려받는 조건', 'code:brand', G + 'brand.gd:33')
        for f in ('brand_tinted', 'brand_used'):
            self.C([f], '캐릭터 창 낙인 글', 'code:sheet', 'scenes/ui/sheet_left.gd:116')
        for f, a in [('charmed', 'charm.gd:24'), ('disguised', 'disguise.gd:19'), ('suggested', 'suggestion.gd:28')]:
            self.P(f, '주문 효과', 'code:' + f, G + 'effects/' + a, tag=True)
        for i, sp in db.kind['spell'].items():
            for e in walk_dicts(sp):
                if e.get('type') == 'dialogue_unlock':
                    self.P(e.get('tag', '?'), '주문 `%s`(%s)' % (i, ko(sp['name'])), 'spell:' + i, db.where[('spell', i)], tag=True)

    def _eff(self, effs, how, ref, at):
        for k, e in enumerate(effs):
            t = e['type']
            if t == 'set_flag':
                self.P(e['flag'], how, ref, at(k))
            elif t == 'result_flags':
                for f in e['flags']:
                    self.P(f, how + ' → 그 인물(%s)이 %s' % (e.get('who', '대화 상대'), {'death': '죽으면', 'defeat': '쓰러지거나 물러나면'}[e.get('on', 'death')]), ref, at(k), after_combat=True)

    def _map(self, m, d):
        db = self.db
        R = db.raw_map[m]
        S = db.msrc[m]
        zones_of = lambda c: zones_at(db, m, c)

        def at(kind, idv):  # 원본에서 그 id가 있는 줄
            return find_line(S, idv)
        for z, sp in enumerate(d.get('spawns', [])):
            r, a = 'spawn:%s/%s' % (m, sp['id']), at('spawns', sp['id'])
            self.C(sp.get('when'), '인물·적 등장 조건', r, a)
            for po in sp.get('posts', []):
                self.C(po.get('when'), '이야기에 따라 옮겨 서는 조건(posts)', r, a)
            if 'story_id' in sp:
                self.P('dead_' + sp['story_id'], '`%s` 죽음' % sp['id'], r, a, sp.get('when'), death=True)
                self.P('spared_' + sp['story_id'], '`%s` 비살상으로 쓰러뜨림' % sp['id'], r, a, sp.get('when'), death=True)
                self.C(['!dead_' + sp['story_id']], '죽으면 다시 나오지 않음(엔진)', r, a, engine=True)
            for f in sp.get('death_flags', []):
                self.P(f, '`%s` 죽음(death_flags)' % sp['id'], r, a, sp.get('when'), death=True)
            for f in sp.get('retreat', {}).get('set', []):
                self.P(f, '`%s` 물러남(HP %d%%)' % (sp['id'], round(100 * sp['retreat'].get('at_hp', 0))), r, a, sp.get('when'), death=True)
            for f in sp.get('retreat', {}).get('clear', []):
                self.P(f, '`%s` 물러남' % sp['id'], r, a, sp.get('when'), op='clear')
        for x in d.get('figures', []):
            self.C(x.get('when'), '굳은 사람·장면 인물 등장 조건', 'figure:%s/%s' % (m, x['id']), at('figures', x['id']))
        for x in d.get('examines', []):
            r, a = 'examine:%s/%s' % (m, x['id']), at('examines', x['id'])
            self.C(x.get('requires'), '살펴보기 조건', r, a)
            for k in ('success', 'fail'):
                for f in x.get(k, {}).get('unlock', []):
                    self.P(f, '살펴보기 %s' % ('성공' if k == 'success' else '실패'), r, a, x.get('requires'), tag=True)
                if x.get(k, {}).get('goal'):
                    self.prod['goal:' + x[k]['goal']].append(dict(op='set', how='살펴보기', ref=r, at=a, req=[]))
        for x in d.get('objects', []):
            r, a = 'object:%s/%s' % (m, x['id']), at('objects', x['id'])
            lv = x.get('lever', {})
            self.C(lv.get('requires'), '장치 사용 조건', r, a)
            for l in lv.get('links', []):
                self.link(l, '장치 작동', r, a, lv.get('requires'), m)
            for l in x.get('on_break', []):
                self.link(l, '물체 부숨', r, a, [], m)
        for x in d.get('plates', []):
            for l in x.get('links', []):
                self.link(l, '압력판', 'plate:%s/%s' % (m, x['id']), at('plates', x['id']), [], m)
        for j, x in enumerate(d.get('transitions', [])):
            self.C(x.get('when'), '맵 이동 칸 조건', 'transition:%s/%s' % (m, x['to']), S.ref('transitions', j))
        for j, x in enumerate(d.get('links', [])):
            if 'bar' in x:
                r = 'link:%s/%s-%s' % (m, ','.join(map(str, x['a'])), ','.join(map(str, x['b'])))
                a = find_line(S, x['bar']['flag'])
                self.P(x['bar']['flag'], '빗장·밧줄을 풂(%s쪽 끝에서)' % x['bar'].get('end', 'a'), r, a)
                self.C([x['bar']['flag']], '지름길 열림', r, a)
        for j, x in enumerate(d.get('flag_effects', [])):
            self.C([x['flag']], '맵 변화: ' + ', '.join(sorted({e['type'] for e in x['effects']})), 'flag_effect:%s/%s' % (m, x['flag']), S.ref('flag_effects', j))
            for e in x['effects']:
                if 'link' in e:
                    self.link(e['link'], '맵 변화 연결', 'flag_effect:%s/%s' % (m, x['flag']), S.ref('flag_effects', j), [x['flag']], m)
        for j, x in enumerate(d.get('floods', [])):
            self.C(x.get('dry'), '물이 빠지는 조건', 'flood:%s/%s' % (m, x['id']), S.ref('floods', j))
        for j, x in enumerate(d.get('private_zones', [])):
            self.C(x.get('allow'), '출입 허락 조건', 'private:%s/%s' % (m, x['zone']), S.ref('private_zones', j))
        for j, x in enumerate(d.get('holds', [])):
            self.C(x.get('when'), '버티기 전투 조건', 'hold:%s/%s' % (m, x['zone']), S.ref('holds', j))
            for f in x['set']:
                self.P(f, '%d라운드 버팀 또는 전멸' % x['rounds'], 'hold:%s/%s' % (m, x['zone']), S.ref('holds', j), x.get('when'))
        for j, x in enumerate(d.get('escapes', [])):
            for f in x.get('set', []):
                self.P(f, '전투 구역을 빠져나감', 'escape:%s/%s' % (m, x['zone']), S.ref('escapes', j))
            for f in x.get('clear', []):
                self.P(f, '전투 구역을 빠져나감', 'escape:%s/%s' % (m, x['zone']), S.ref('escapes', j), op='clear')
        # 그림만 바뀌는 것(빛·움직이는 배경·주검 장면) — 규칙은 아니지만 행동의 결과가 화면에 보이는 자리
        for v in scenery(R):
            if v['req']:
                self.C(v['req'], v['how'], 'scenery:%s/%s' % (m, v['id']), find_line(S, v['key']) if v['key'] else S.ref('art', 'moods', v['n']) if v['kind'] == 'mood' else S.ref('art', 'stories', v['n']))
        for j, x in enumerate(d.get('allies', [])):
            self.C(x.get('when'), '아군 참전 조건', 'ally:%s/%s' % (m, x['zone']), S.ref('allies', j))
        for x in d.get('arenas', []):
            b = x.get('break', {})
            if b.get('flag'):
                self.P(b['flag'], '싸움터가 무너지기 시작', 'arena:%s/%s' % (m, x['id']), find_line(S, x['id']))
        for z in sorted(set([z['zone'] for z in d.get('zone_rewards', [])])):
            self.prod['zone_cleared:' + z].append(dict(op='set', how='구역의 적을 모두 처리(쓰러뜨리거나 평화 해결)', ref='zone:%s/%s' % (m, z), at=find_line(S, z), req=[]))
        for j, z in enumerate(d.get('zone_rewards', [])):
            zr, at = 'zone:%s/%s' % (m, z['zone']), S.ref('zone_rewards', j)
            self.C(z.get('when'), '구역 정리로 세는 조건', zr, at)
            for f in z.get('set', []):
                self.P(f, '구역의 적을 모두 처리', zr, at, z.get('when'))
        self.prod['map:' + m].append(dict(op='set', how='맵 방문', ref='map:' + m, at=S.path + ':1', req=[]))


def walk_dicts(o):
    if isinstance(o, dict):
        yield o
        for v in o.values():
            yield from walk_dicts(v)
    elif isinstance(o, list):
        for v in o:
            yield from walk_dicts(v)


_fl = {}


def scenery(R):
    """원본 맵의 조건 달린 그림: [{id, kind, how, req, key, n, desc}]"""
    out = []
    for n, x in enumerate(R.get('art', {}).get('moods', [])):
        if x.get('when'):
            w = '구역 `%s`' % x['zone'] if x.get('zone') else '칸 %s' % x['rect'] if x.get('rect') else '맵 전체'
            out.append(dict(id='mood%d' % n, kind='mood', how='빛과 색이 바뀜', req=x['when'], key='', n=n, desc='%s의 빛·색이 바뀜%s' % (w, ', 소리 `%s`' % x['sfx'] if x.get('sfx') else '')))
    for n, x in enumerate(R.get('art', {}).get('stories', [])):
        if x.get('when'):
            out.append(dict(id='story%d' % n, kind='story', how='바닥 이야기 장면이 나타남', req=x['when'], key='', n=n, desc='이야기 장면 `%s` 칸 %s%s' % (x['scene'], x['at'], ' — ' + x['note_ko'] if x.get('note_ko') else '')))
    L = [(x, '') for x in R.get('movers', [])]
    for h in R.get('houses', []):
        for st in h.get('storeys', []) + ([h['cellar']] if isinstance(h.get('cellar'), dict) else []):
            L += [(x, h['id']) for x in st.get('movers', [])]
    for n, (x, h) in enumerate(L):
        nm = x.get('id') or x.get('fn') or x['kind']
        for k, how in (('when', '움직이는 배경이 나타남'), ('turn_when', '움직이는 배경이 돌아감')):
            q = x.get(k)
            if q:
                out.append(dict(id='mover%d_%s' % (n, nm), kind='mover', how=how, req=q['when'] if isinstance(q, dict) else q, key=x.get('id') or R['id'], n=n, desc='배경 `%s`(%s)%s%s' % (nm, x['kind'], ' 건물 `%s`' % h if h else '', ' — %s' % how[7:])))
    return out


def find_line(S, idv):
    """그 파일에서 `"id": "<값>"`(없으면 값)이 처음 나오는 줄"""
    if S.path not in _fl:
        t = {}
        for n, l in enumerate(S.text.split('\n'), 1):
            for x in re.findall(r'"(?:id|flag|zone)":\s*"([^"]+)"', l):
                t.setdefault(x, n)
        _fl[S.path] = t
    n = _fl[S.path].get(idv)
    if n is None:
        i = S.text.find('"%s"' % idv)
        n = S.text.count('\n', 0, i) + 1 if i >= 0 else 1
    return '%s:%d' % (S.path, n)


_zc = {}


def zones_at(db, m, c):
    if m not in _zc:
        t = collections.defaultdict(list)
        for z, cells in db.eng[m]['zone_cells'].items():
            for x, y in cells:
                t[(x, y)].append(z)
        _zc[m] = t
    return _zc[m].get((c[0], c[1]), [])
