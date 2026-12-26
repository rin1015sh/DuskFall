"""아카이브 만들기 공용: 증거(실행 결과)·이름표·연결·파일 쓰기"""
import csv, io, shutil
from core import *
import people as People
import paths as Paths
import reach as R

DIR = {'map': '02_World_and_Maps', 'npc': '03_NPC_Database', 'dlg': '04_Dialogue_Database', 'quest': '05_Quest_Database', 'event': '06_Event_Database',
       'item': '07_Item_and_Equipment_Database', 'combat': '08_Combat_and_Character_Database', 'flow': '09_Story_Flowcharts', 'flag': '10_World_State_and_Flags',
       'test': '11_Playtest_Scenarios', 'issue': '12_Issues_and_Validation', 'raw': '13_Raw_Data'}
DEV_MAPS = {'sandbox', 'test_arena', 'terrain_presets_demo', 'forest_ford', 'hill_path', 'sunken_ruin'}
S_DONE, S_PART, S_NONE, S_UNUSED, S_CHECK = '구현 완료', '부분 구현', '미구현', '사용되지 않음', '확인 필요'
SKILL = dict(persuasion='설득', intimidation='위협', deception='기만', insight='통찰', religion='종교', investigation='조사', animal_handling='동물 조련', medicine='의학', nature='자연',
             stealth='은신', athletics='운동', acrobatics='곡예', performance='공연', history='역사', sleight_of_hand='손재주', arcana='비전학', perception='감지', survival='생존')
ABIL = dict(str='근력', dex='민첩', con='건강', int='지능', wis='지혜', cha='매력')
MARK = dict(mercy='자비', honesty='정직', sacrifice='희생', cruelty='잔혹', deceit='기만', greed='욕심', freedom='자유', order='질서')


def clean(t):
    return re.sub(r'\[/?[a-z_]+\]', '', t or '')


def md(t):
    """표 칸에 넣는 글"""
    return str(t).replace('|', '\\|').replace('\n', '<br>')


class Ctx:
    def __init__(self):
        self.db = DB()
        self.g = Graph(self.db)
        self.r = R.Reach(self.db, self.g)
        self.people, self.dlg_who, self.by_spawn = People.build(self.db)
        self.paths = {i: Paths.run(self.db, i) for i in self.db.dlg}
        self.exec = collections.defaultdict(list)
        self.exec_info = {}
        for d in json.load(open(ENG + '/dialogue_exec.json', encoding='utf-8')):
            self.exec_info[d['id']] = d
            for o in d['options']:
                self.exec[(d['id'], o['node'], o['i'])].append(o)
        self.sims, self.sim_nodes, self.sim_edges, self.sim_flags, self.sim_maps, self.sim_fights = {}, collections.defaultdict(set), collections.defaultdict(set), collections.defaultdict(set), collections.defaultdict(set), collections.defaultdict(set)
        for f in sorted(glob.glob(ARC + '/13_Raw_Data/sim/*.json')):
            d = json.load(open(f, encoding='utf-8'))
            rt = d['route']
            self.sims[rt] = d
            for t in d['talks']:
                m = re.match(r'(\S+) \(([^,]+), ([^)]*)\): (.*)', t)
                if not m:
                    continue
                ns = m.group(4).split('→')
                for n in ns:
                    self.sim_nodes['%s/%s' % (m.group(1), n)].add(rt)
                for a, b in zip(ns, ns[1:]):
                    self.sim_edges[(m.group(1), a, b)].add(rt)
            for f2 in d['flags']:
                self.sim_flags[f2].add(rt)
            for x in d['rows']:
                self.sim_maps[x['map']].add(rt)
            for x in d['fights']:
                self.sim_fights[x].add(rt)
        self.places = {}
        self.files = {}

    # ---- 이름표 ----
    def pname(self, p):
        return ko(self.people[p]['name']) if p in self.people else p

    def zname(self, m, z):
        if not hasattr(self, '_zn'):
            self._zn = {}
            for q, d in self.db.map.items():
                for x in d.get('discoveries', []):
                    self._zn[(q, x['zone'])] = ko(x['name'])
        return self._zn.get((m, z), z)

    def link(self, kind, i, frm, text=None):
        """frm = 쓰는 문서의 폴더 깊이가 1인 폴더(02_… 등)"""
        db = self.db
        if kind == 'map':
            t, p = text or db.map_name(i), '%s/%s.md' % (DIR['map'], i)
        elif kind == 'npc':
            t, p = text or self.pname(i), self.npc_file(i)
        elif kind == 'dlg':
            t, p = text or i, '%s/%s.md' % (DIR['dlg'], i)
        elif kind == 'node':
            d, n = i.split('/', 1)
            t, p = text or i, '%s/%s.md#%s' % (DIR['dlg'], d, anchor('node ' + n))
        elif kind == 'quest':
            t, p = text or (ko(db.kind['quest'][i]['name']) if i in db.kind['quest'] else i), '%s/%s.md' % (DIR['quest'], i)
        elif kind == 'flag':
            t, p = text or '`%s`' % i, '%s/flags_%s.md#%s' % (DIR['flag'], flag_file(i), anchor(i))
        elif kind == 'item':
            t, p = text or db.item_name(i), '%s/%s.md#%s' % (DIR['item'], self.item_file(i), anchor(i))
        else:
            return text or i
        return '[%s](%s)' % (t.replace('[', '(').replace(']', ')'), ('../' if frm else '') + p)

    def npc_file(self, i):
        p = self.people[i]
        main = [m for m, _ in p['spawns']]
        if p['kind'] == 'npc' and (p['dialogues'] or i in COMPANIONS or any('story_id' in s for _, s in p['spawns']) or not p['spawns']):
            return '%s/%s.md' % (DIR['npc'], i.replace('.', '__'))
        if p['kind'] == 'voice':
            return '%s/_voices.md#%s' % (DIR['npc'], anchor(i))
        return '%s/_groups.md#%s' % (DIR['npc'], anchor(i))

    def item_file(self, i):
        return item_group(self.db, i)

    # ---- 참조 풀이 ----
    def ref_ko(self, ref, frm=None):
        k, _, v = ref.partition(':')
        db = self.db
        L = (lambda a, b, t=None: self.link(a, b, frm, t)) if frm else (lambda a, b, t=None: t or {'map': db.map_name}.get(a, lambda x: x)(b))
        if k == 'dialogue':
            return '대화 ' + L('dlg', v)
        if k == 'node':
            return '대화 ' + L('node', v)
        if k == 'option':
            d, n, i = v.split('/')
            return '대화 %s 선택지 %d' % (L('node', d + '/' + n), int(i) + 1)
        if k == 'spawn':
            m, s = v.split('/', 1)
            p = self.by_spawn.get((m, s))
            return '%s의 %s(`%s`)' % (L('map', m), L('npc', p, self.pname(p)) if p else self.enemy_name(m, s), s)
        if k == 'cutscene':
            return '컷신 `%s`(%s)' % (v, L('map', db.kind['cutscene'][v]['map']))
        if k == 'quest':
            return '퀘스트 ' + L('quest', v, ko(db.kind['quest'][v]['name']))
        if k == 'epilogue':
            return '에필로그 `%s`' % v
        if k in ('examine', 'object', 'figure', 'plate', 'link', 'transition', 'flag_effect', 'flood', 'private', 'hold', 'escape', 'ally', 'arena', 'zone'):
            m, x = v.split('/', 1)
            nm = {'examine': '살펴보기', 'object': '물체·장치', 'figure': '장면 인물', 'plate': '압력판', 'link': '지름길', 'transition': '맵 이동', 'flag_effect': '맵 변화', 'flood': '물', 'private': '출입 제한 구역',
                  'hold': '버티기 전투', 'escape': '빠져나가기', 'ally': '아군 참전', 'arena': '싸움터', 'zone': '구역'}[k]
            if k == 'examine':
                x = '%s `%s`' % (ko(next((e['name'] for e in db.map[m]['examines'] if e['id'] == x), x)), x)
            elif k == 'transition':
                x = '→ ' + db.map_name(x)
            elif k == 'zone':
                x = self.zname(m, x)
            else:
                x = '`%s`' % x
            return '%s %s %s' % (L('map', m), nm, x)
        if k == 'map':
            return '맵 ' + L('map', v)
        if k == 'scenery':
            m, x = v.split('/', 1)
            return '%s 화면 `%s`' % (L('map', m), x)
        nm = {'bell': '종', 'deed': '사건 장부', 'brand_power': '낙인의 힘', 'banter': '동료끼리의 말', 'gossip': '마을 사람 말', 'chore': '마을 사람 일감', 'vow': '약속', 'name_line': '이름의 책', 'shop': '상점',
              'encounter': '조우', 'spell': '주문', 'code': '코드'}.get(k, k)
        return '%s `%s`' % (nm, v)

    def enemy_name(self, m, s):
        for x in self.db.map[m]['spawns']:
            if x['id'] == s:
                return ko(People.spawn_name(self.db, x))
        return s

    def uses(self, f):
        """깃발이 바꾸는 것(엔진 자동 조건은 뺀다)"""
        out, seen = [], set()
        for c in self.g.cons.get(f, []):
            if c.get('engine'):
                continue
            k = (c['ref'], c['how'], c['neg'])
            if k not in seen:
                seen.add(k)
                out.append(c)
        return out

    # ---- 효과 풀이 ----
    def eff_ko(self, e, dlg=None, frm=None):
        t = e['type']
        L = (lambda a, b, x=None: self.link(a, b, frm, x)) if frm else (lambda a, b, x=None: x or (self.db.item_name(b) if a == 'item' else b))
        who = '대화 상대' if not dlg else (self.pname(self.dlg_who[dlg][0]) if self.dlg_who.get(dlg) else '대화 상대')
        if t == 'set_flag':
            return '깃발 켬: ' + (L('flag', e['flag']) if frm else '`%s`' % e['flag'])
        if t == 'result_flags':
            return '전투 결과 깃발(%s이 %s): %s' % (e.get('who', who), '죽으면' if e.get('on', 'death') == 'death' else '쓰러지거나 물러나면', ', '.join(L('flag', f) if frm else '`%s`' % f for f in e['flags']))
        if t == 'give_item':
            return '아이템 얻음: %s ×%d' % (L('item', e['item']) if self.db.item(e['item']) else '`%s`(정의되지 않은 아이템)' % e['item'], e.get('count', 1))
        if t == 'take_item':
            return '아이템 잃음: %s ×%d' % (L('item', e['item']), e.get('count', 1))
        if t == 'gold':
            return '금화 %+d' % e['add']
        if t == 'xp':
            return '경험치 +%d(맵별 배율 적용)' % e['add']
        if t == 'pacify':
            return '평화: %s이(가) 중립이 됨' % (who if not e.get('faction') else '세력 `%s` 전체' % e['faction'])
        if t == 'hostile':
            return '**전투 시작/적대**: %s' % ('%s와 그 세력' % who if not e.get('faction') else '세력 `%s`' % e['faction'])
        if t == 'open_shop':
            return '상점 열기: %s' % ko(self.db.kind['shop'][e['shop']]['name'])
        if t == 'recruit':
            w = R.companions_of(self.db, dlg) if dlg else []
            return '동료 영입: ' + (', '.join(self.pname(x) for x in w) or who)
        if t == 'leave_party':
            return '파티 이탈: %s%s' % (self.pname(e['who']) if 'who' in e else who, '(그 자리에 남음)' if e.get('stay') else '')
        if t == 'travel':
            return '맵 이동: %s' % (L('map', e['to']) if frm else self.db.map_name(e['to']))
        if t == 'regard':
            return '동료 관계(본 일의 표식): ' + ', '.join('%s(`%s`)' % (MARK.get(x, x), x) for x in e['marks'])
        if t == 'standing':
            return '공동체 평판 %+d: %s%s' % (e['add'], ko(self.db.kind['community'].get(e['community'], {}).get('name', e['community'])), ' — ' + ko(e['why']) if e.get('why') else '')
        if t == 'law':
            return '추궁 처리: `%s`' % e['do']
        if t == 'brand':
            return '낙인 거래: `%s`' % e['op']
        if t == 'camp_revive':
            return '쓰러진 동료를 되살림(캠프지기)'
        if t == 'pocket':
            return '소매치기 뒤처리: `%s`' % e['do']
        if t == 'names_rite':
            return '이름의 책 의식'
        if t == 'weaken':
            return '%s의 HP를 %d%%로 깎고 시작' % (who, round(100 * e['hp']))
        if t == 'inspiration_goal':
            return '배경 목표 달성(영감): `%s`' % e['goal']
        if t == 'trust':
            return '상점 신뢰 %+d: %s' % (e['add'], ko(self.db.kind['shop'][e['shop']]['name']))
        if t == 'open_respec':
            return '다시 배우기 창 열기'
        if t == 'end':
            return '대화 끝'
        return json.dumps(e, ensure_ascii=False)

    def check_ko(self, c, att):
        s = '%s(%s)' % (SKILL.get(c.get('skill'), c.get('skill', '')), ABIL.get(c['ability'], c['ability']))
        if c.get('dc_law'):
            return s + ' DC = 12 + 죄의 크기×2 − 평판×2'
        if 'dc' in c:
            return '%s DC %d' % (s, c['dc'])
        return '%s DC %d(기본 15, 태도 %s 보정)' % (s, 15 + {'friendly': -5, 'hostile': 5}.get(att, 0), att)

    # ---- 쓰기 ----
    def w(self, path, text):
        p = os.path.join(ARC, path)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        with open(p, 'w', encoding='utf-8') as f:
            f.write(text if text.endswith('\n') else text + '\n')

    def wj(self, path, data):
        """한 항목 한 줄 JSON(차이 보기 쉽고 작다)"""
        if isinstance(data, list):
            t = '[\n' + ',\n'.join(json.dumps(x, ensure_ascii=False, separators=(',', ':')) for x in data) + '\n]\n'
        else:
            t = '{\n' + ',\n'.join(json.dumps(k, ensure_ascii=False) + ':' + json.dumps(v, ensure_ascii=False, separators=(',', ':')) for k, v in data.items()) + '\n}\n'
        self.w(path, t)

    def wc(self, path, head, rows):
        b = io.StringIO()
        c = csv.writer(b)
        c.writerow(head)
        c.writerows([[x if not isinstance(x, (list, dict)) else json.dumps(x, ensure_ascii=False) for x in r] for r in rows])
        self.w(path, '﻿' + b.getvalue().replace('\r\n', '\n'))


def anchor(s):
    """GitHub 머리글 앵커"""
    s = s.strip().lower()
    s = re.sub(r'[^\w\- ]', '', s)
    return s.replace(' ', '-')


def flag_file(f):
    c = f.split(':')[0][0].lower() if ':' not in f else 'x'
    for a in ('abc', 'def', 'ghij', 'klmn', 'opqr', 'stuv', 'wxyz'):
        if c in a:
            return a
    return 'etc'


ITEM_FILES = {'weapon': 'weapons', 'armor': 'armor', 'magic': None, 'currency': 'misc', 'potion': 'consumables', 'elixir': 'consumables', 'scroll': 'scrolls', 'food': 'food', 'tool': 'tools'}


def item_group(db, i):
    if i in db.kind['weapon'] or i in db.kind['armor']:
        return 'basic_weapons_armor'
    it = db.item(i)
    c = it.get('category', 'misc')
    if c == 'magic':
        s = it.get('slot', 'none')
        return {'weapon': 'magic_weapons', 'armor': 'magic_armor', 'shield': 'magic_armor'}.get(s, 'magic_accessories')
    return 'item_' + c


def table(head, rows):
    return '| ' + ' | '.join(head) + ' |\n|' + '---|' * len(head) + '\n' + ''.join('| ' + ' | '.join(md(c) if c not in (None, '') else '—' for c in r) + ' |\n' for r in rows)
