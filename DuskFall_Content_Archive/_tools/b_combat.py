"""08_Combat_and_Character_Database — 클래스·종족·주문·재주·행동·몬스터·상태·성장·휴식·조우"""
from ctx import *
import b_map
SCH = dict(abjuration='방호', conjuration='소환', divination='점술', enchantment='환혹', evocation='방출', illusion='환영', necromancy='사령', transmutation='변환')
COST = dict(action='행동', bonus_action='보너스 행동', reaction='반응', free='무료', none='비용 없음')
DT = dict(slashing='참격', piercing='관통', bludgeoning='타격', fire='화염', cold='냉기', lightning='번개', thunder='천둥', acid='산성', poison='독', necrotic='사령', radiant='광휘', force='역장', psychic='정신')
SIZE = dict(tiny='아주 작음', small='작음', medium='보통', large='큼', huge='거대', gargantuan='초거대')
CT = dict(humanoid='인간형', undead='언데드', beast='짐승', fey='요정', fiend='악마', celestial='천상', construct='구조체', elemental='원소', dragon='용', giant='거인', monstrosity='괴수', ooze='점액', plant='식물', aberration='기괴')
AREA = dict(sphere='원', cone='원뿔', line='선', cube='정사각', cylinder='원기둥', aura='오라', emanation='둘레', wall='벽')


def J(x):
    return json.dumps(x, ensure_ascii=False)


def noted(c):
    """content_status.md에서 '설명만'으로 표시된 기능 id"""
    out = set()
    for l in open(os.path.join(ROOT, 'docs/content_status.md'), encoding='utf-8'):
        if l.startswith('|') and '설명만' in l:
            m = re.search(r'\(([a-z0-9_]+)\)', l)
            if m:
                out.add(m.group(1))
    return out


def works(f):
    w = []
    for k, t in (('script', '스크립트'), ('caps', '능력 태그'), ('grants', '부여'), ('choice_kind', '고르기'), ('choices', '고르기'), ('toggle', '켜고 끄기'), ('kind', '행동'), ('always_prepared', '주문 자동 준비'), ('choice_grants', '고르기'), ('handled_by', '엔진 전용 처리'), ('aura', '오라'), ('spellcasting', '주문 시전'), ('spell', '주문')):
        if k in f:
            w.append(t + (' `%s`' % f[k] if k in ('script', 'handled_by') else ''))
    return list(dict.fromkeys(w))


def fstat(c, f, scripts):
    if f.get('script') and f['script'] not in scripts:
        return S_CHECK
    if works(f):
        return S_DONE
    if re.search('보류|생기면|장치 다음', f.get('notes_ko', '')):
        return S_NONE  # 원본 메모가 스스로 '나중에'라고 적은 기능
    return S_PART if f['id'] in c.noted else S_CHECK


def dmg(L):
    return ' + '.join('%s %s' % (x.get('dice', ''), DT.get(x.get('damage_type'), x.get('damage_type', ''))) for x in L or [])


def act_ko(a):
    t = a['type'] if 'type' in a else a.get('kind', '')
    b = []
    if t == 'attack':
        b.append('%s 공격 명중 %+d, 사거리 %s칸, %s' % ({'melee': '근접', 'ranged': '원거리'}.get(a['kind'], a['kind']), a['bonus'], a['range_tiles'][0] if a.get('range_tiles') else a.get('reach_tiles', 1), dmg(a.get('damage'))))
    rest = {k: v for k, v in a.items() if k not in ('id', 'name', 'type', 'kind', 'bonus', 'reach_tiles', 'range_tiles', 'damage')} if t == 'attack' else {k: v for k, v in a.items() if k not in ('id', 'name')}
    if rest:
        b.append('`%s`' % J(rest))
    return '**%s** — %s' % (ko(a['name']) if a.get('name') else a['id'], ' '.join(b))


def spell_row(c, s):
    r, a, d = s['range'], s['area'] or {}, s['duration']
    rng = {'self': '자신', 'touch': '접촉'}.get(r['type'], '%s칸' % r.get('tiles', '?') if r['type'] == 'tiles' else r['type'])
    ar = '' if not a or a.get('shape') in (None, 'none') else '%s %s' % (AREA.get(a['shape'], a['shape']), next(('%s칸' % a[k] for k in ('radius_tiles', 'length_tiles', 'size_tiles') if k in a), ''))
    du = {'instant': '즉시'}.get(d['type'], ('%s턴' % d['turns']) if 'turns' in d else J(d) if d['type'] not in ('until_long_rest',) else '긴 휴식까지')
    return rng, ar, du + (' · 집중' if s['concentration'] else '')


def spell_eff(s):
    e = s['effects'] or {}
    b = []
    ck = e.get('check') if isinstance(e, dict) else None
    if ck:
        b.append('명중 굴림' if ck['type'] == 'attack' else '%s 내성' % ABIL.get(ck.get('ability'), ck.get('ability', '')) if ck['type'] == 'save' else ck['type'])
    for k, v in e.items() if isinstance(e, dict) else []:
        if k == 'check' or not isinstance(v, list):
            continue
        t = []
        for x in v:
            if x.get('type') == 'damage':
                t.append('피해 %s %s%s' % (x.get('dice', ''), DT.get(x.get('damage_type'), x.get('damage_type', '')), ' ×%s' % x['scale'] if 'scale' in x else ''))
            else:
                t.append(x.get('type', '') + ' ' + ', '.join('%s=%s' % (q, w) for q, w in x.items() if q != 'type' and not isinstance(w, (dict, list))))
        if t:
            b.append({'fail': '실패', 'success': '성공', 'hit': '명중', 'miss': '빗나감', 'always': '항상'}.get(k, k) + ': ' + '; '.join(t))
    if s.get('script'):
        b.append('스크립트 `scripts/rules/effects/%s.gd`' % s['script'])
    return ' / '.join(b)


def build(c):
    c.noted = noted(c)
    sc = {f[:-3] for f in os.listdir(ROOT + '/scripts/rules/effects') if f.endswith('.gd')}
    c.fx_scripts = sc
    db = c.db
    pl = collections.defaultdict(list)
    for m, r in c.maps.items():
        for e in r['npcs'] + r['enemies']:
            if e['monster']:
                pl[e['monster']].append((m, e['spawn'], e['team']))
        for e in r['encounters']:
            for w in e.get('waves', []):
                for f in w.get('foes', []):
                    pl[f['monster']].append((m, '증원 ' + e['id'], 'enemy'))
    minions = collections.defaultdict(set)
    for i, x in db.kind['monster'].items():
        for p in x.get('phases', []):
            for q in walk_dicts(p.get('minions', [])):
                if q.get('monster') or q.get('id') in db.kind['monster']:
                    minions[q.get('monster') or q['id']].add(i)
    src = {}
    for f in glob.glob(ROOT + '/scripts/rules/**/*.gd', recursive=True) + glob.glob(ROOT + '/data/content/spells.json') + glob.glob(ROOT + '/data/classes/*.json'):
        src[f] = open(f, encoding='utf-8').read()
    lt = {i: x for i, x in db.kind['loot_table'].items()}
    M = []
    for i, x in db.kind['monster'].items():
        P = [p for p in pl[i] if p[0] not in DEV_MAPS]
        by = [os.path.relpath(f, ROOT) for f, t in src.items() if '"%s"' % i in t]
        pre = next((os.path.relpath(f, ROOT) for f, t in src.items() if '_' in i and re.search(r'"%s_" \+' % re.escape(i.split('_')[0]), t) and i.startswith('companion_')), None)
        if pre:
            by.append(pre)
        st = S_DONE if P or minions[i] or by else S_UNUSED
        M.append(dict(id=i, name=x['name'], level=x['level'], cr=x['cr'], xp=x['xp'], category=x['xp_category'], hp=x['hp'], ac=x['ac'], speed=x['speed_tiles'], size=x['size'], creature_type=x['creature_type'], data=x, placed=[dict(map=m, spawn=s, team=t) for m, s, t in pl[i]], summoned_by=sorted(minions[i]), made_by=by, status=st, src=db.where[('monster', i)]))
    c.monsters = {m['id']: m for m in M}
    S = []
    for i, s in db.kind['spell'].items():
        inc = s['game_status']
        ok = s.get('script') is None or s['script'] in sc
        S.append(dict(id=i, name=s['name'], level=s['level'], school=s['school'], classes=s['classes'], granted_by=s['granted_by'], cast=s['cast'], range=s['range'], area=s['area'], duration=s['duration'], concentration=s['concentration'], effects=s['effects'], upcast=s.get('upcast'), script=s.get('script'), notes_ko=s.get('notes_ko', ''), game_status=inc,
                      status=S_DONE if ok and inc == 'included' else S_UNUSED if inc != 'included' else S_CHECK, src=db.where[('spell', i)]))
    c.spells = S
    return dict(monsters=M, spells=S)


def feat_rows(c, L, extra=''):
    return [[f.get('level', ''), '%s (`%s`)' % (ko(f['name']), f['id']), extra, ko(f.get('desc')) or f.get('notes_ko', ''), ', '.join(works(f)) or '—', fstat(c, f, c.fx_scripts)] for f in L]


def write(c, D):
    F = DIR['combat']
    db = c.db
    K = db.kind
    L = lambda k, i, t=None: c.link(k, i, F, t)
    # 클래스
    cl = []
    fcount = collections.Counter()
    for i, x in K['class'].items():
        o = ['# %s (%s)' % (ko(x['name']), i), '', '> ' + ko(x['summary']), '', table(['항목', '내용'], [['생명 주사위', 'd%d' % x['hit_die']], ['주 능력', ', '.join(ABIL[a] for a in x['primary'])], ['내성 숙련', ', '.join(ABIL[a] for a in x['saves'])], ['기술', '%d개 고르기: %s' % (x['skills']['choose'], ', '.join(SKILL.get(a, a) for a in x['skills']['from']) if isinstance(x['skills']['from'], list) else x['skills']['from'])],
                                                                                      ['무기 숙련', ', '.join(x['weapon_training'])], ['갑옷 숙련', ', '.join(x['armor_training']) or '없음'], ['능력치·재주 레벨', ', '.join(map(str, x['asi_levels']))], ['주문 시전', '`%s`' % J(x['spellcasting']) if x.get('spellcasting') else '없음'], ['시작 장비', '`%s`' % J(x['starting_equipment'])], ['원본', '`%s`' % db.where[('class', i)]]])]
        o += ['## 자원', '', table(['자원', '최대(레벨: 수)', '회복', '하위 클래스'], [['%s (`%s`)' % (ko(r['name']), r['id']), J(r['max']), {'short': '짧은 휴식', 'long': '긴 휴식'}.get(r['recharge'], r['recharge']) if isinstance(r['recharge'], str) else J(r['recharge']), r.get('subclass', '')] for r in x['resources']]) if x['resources'] else '없다.\n']
        fr = feat_rows(c, x['features'])
        o += ['## 기능', '', table(['레벨', '기능', '', '설명(원본 메모)', '동작 장치', '상태'], fr)]
        for s in x['subclasses']:
            q = feat_rows(c, s['features'])
            fr += q
            o += ['## 하위 클래스: %s (%s)' % (ko(s['name']), s['id']), '', '%d레벨부터 · %s' % (s['level'], ko(s.get('desc')) or s.get('notes_ko', '')), '', table(['레벨', '기능', '', '설명(원본 메모)', '동작 장치', '상태'], q)]
        for r in fr:
            fcount[r[-1]] += 1
        o += ['## 배우는 주문', '', ', '.join('%s(%d)' % (ko(s['name']), s['level']) for s in K['spell'].values() if i in s['classes']) or '없음', '']
        c.w('%s/classes/%s.md' % (F, i), '\n'.join(re.sub(r'\]\(\.\./', '](../../', q) for q in o))
        cl.append([i, ko(x['name']), en(x['name']), x['hit_die'], len(x['features']), len(x['subclasses']), ' '.join(s['id'] for s in x['subclasses']), db.where[('class', i)]])
    c.fcount = fcount
    c.wc(F + '/classes.csv', ['id', 'name_ko', 'name_en', 'hit_die', 'features', 'subclass_count', 'subclasses', 'source'], cl)
    c.wj(F + '/classes.json', list(K['class'].values()))
    # 종족·배경·재주
    o = ['# 종족·혈통·배경', '', '## 종족', '']
    for i, x in K['species'].items():
        o += ['### %s (%s)' % (ko(x['name']), i), '', '%s 크기 %s · 이동 %s칸 · 어둠시야 %s칸 · `%s`' % (ko(x['summary']) + ' ·' if x.get('summary') else '', SIZE.get(x['size'], x['size']), x['speed_tiles'], x['darkvision_tiles'], db.where[('species', i)]), '', table(['특성', '설명', '장치'], [['%s (`%s`)' % (ko(f['name']), f['id']), ko(f.get('desc')) or f.get('notes_ko', ''), ', '.join(works(f))] for f in x['features']])]
        for l in K['lineage'].values():
            if l['parent'] == i:
                o += ['- 혈통 **%s** (`%s`): %s' % (ko(l['name']), l['id'], '; '.join('%s — %s' % (ko(f['name']), ko(f.get('desc')) or f.get('notes_ko', '')) for f in l['features']) or l.get('notes_ko', ''))]
        o.append('')
    o += ['## 배경', '', table(['배경', '기술', '장비', '금화', '영감 목표(이루면 영감 +1)', '원본'], [['%s (`%s`)' % (ko(x['name']), i), ', '.join(SKILL.get(s, s) for s in x['skills']), ', '.join(L('item', q) if db.item(q) else '`%s`(정의되지 않은 아이템)' % q for q in x['equipment']), x['gold'], ', '.join('`%s`%s' % (g, '' if c.g.prod.get('goal:' + g) or goal_in_code(g) else ' ⚠ 이루는 곳 못 찾음') for g in x['inspiration_goals']), '`%s`' % db.where[('background', i)]] for i, x in K['background'].items()])]
    c.w(F + '/species_backgrounds.md', '\n'.join(o))
    o = ['# 재주와 선택지', '', '## 재주', '', table(['재주', '갈래', '설명', '조건', '장치', '원본'], [['%s (`%s`)' % (ko(x['name']), i), x['category'], ko(x['desc']), J(x['requires']) if x.get('requires') else '', ', '.join(works(x)) or ('능력치 증가' if x.get('ability_increase') else '—'), '`%s`' % db.where[('feat', i)]] for i, x in K['feat'].items()]), '## 클래스 선택지', '', table(['묶음', '선택지', '설명'], [[x['group'], '%s (`%s`)' % (ko(x['name']), x['option']), ko(x['desc'])] for x in K['choice_option'].values()])]
    c.w(F + '/feats_options.md', '\n'.join(o))
    # 주문
    for lv in range(0, 10):
        S = [s for s in D['spells'] if s['level'] == lv]
        if not S:
            continue
        o = ['# %s' % ('소마법' if lv == 0 else '%d레벨 주문' % lv), '', '%d개. 「사용되지 않음」은 데이터에는 있지만 `game_status`가 included가 아니라 게임에서 고르거나 쓸 수 없는 주문이다(`scripts/rules/spellcasting.gd:452`).' % len(S), '']
        o.append(table(['주문', '학파', '배우는 곳', '시전', '사거리', '범위', '지속', '효과', '높은 슬롯', '게임 메모', '상태'], [['%s (`%s`)<br>%s' % (ko(s['name']), s['id'], en(s['name'])), SCH.get(s['school'], s['school']), ', '.join([ko(K['class'][q]['name']) for q in s['classes'] if q in K['class']] + ['`%s`' % (q if isinstance(q, str) else J(q)) for q in s['granted_by']]), COST.get(s['cast']['cost'], s['cast']['cost']) + (' · 의식' if s['cast'].get('ritual') else '') + (' · 탐험 전용' if s['cast'].get('explore_only') else ''), *spell_row(c, s), spell_eff(s), '`%s`' % J(s['upcast']) if s['upcast'] else '', s['notes_ko'], s['status']] for s in S]))
        c.w('%s/spells_%d.md' % (F, lv), '\n'.join(o))
    c.wj(F + '/spells.json', D['spells'])
    c.wc(F + '/spells.csv', ['id', 'name_ko', 'name_en', 'level', 'school', 'classes', 'granted_by', 'cast', 'range', 'area', 'duration', 'effect', 'script', 'game_status', 'status', 'source'], [[s['id'], ko(s['name']), en(s['name']), s['level'], s['school'], ' '.join(s['classes']), J(s['granted_by']), s['cast']['cost'], *spell_row(c, s), spell_eff(s), s['script'] or '', s['game_status'], s['status'], s['src']] for s in D['spells']])
    # 몬스터
    o = ['# 몬스터와 적', '', '%d종. 배치 수는 엔진이 지은 맵 기준이다. 수치는 보통 난이도 값이고, 난이도가 적 HP와 명중을 바꾼다([규칙과 성장](systems.md)).' % len(D['monsters']), '', table(['몬스터', '레벨', '분류', 'HP', 'AC', '배치', '상태'], [['[%s](#%s)' % (ko(m['name']), anchor(m['id'])), m['level'], m['category'], m['hp'], m['ac'], sum(p['map'] not in DEV_MAPS for p in m['placed']), m['status']] for m in D['monsters']])]
    dv = lambda x: ', '.join(DT.get(q, q) if isinstance(q, str) else J(q) for q in x)
    for m in D['monsters']:
        x = m['data']
        o += ['## ' + m['id'], '', '**%s** (%s) · %s %s · 레벨 %s · 도전 지수 %s · 경험치 분류 %s · `%s` · %s' % (ko(m['name']), en(m['name']), SIZE.get(m['size'], m['size']), CT.get(m['creature_type'], m['creature_type']), m['level'], m['cr'], m['category'], m['src'], m['status']), '',
              '- HP %s · AC %s · 이동 %s칸 · 무게 %skg · 시야 %s칸%s' % (m['hp'], m['ac'], m['speed'], x['weight_kg'], x['sight_cone_tiles'], ' · ' + J(x['senses']) if x.get('senses') else ''), '- 능력치 ' + ' '.join('%s %d' % (ABIL[a], v) for a, v in x['abilities'].items()) + ' · 내성 ' + ' '.join('%s %+d' % (ABIL[a], v) for a, v in x['saves'].items())]
        for k, t in (('skills', '기술'), ('resistances', '저항'), ('vulnerabilities', '취약'), ('immunities', '면역'), ('condition_immunities', '상태 면역')):
            if x.get(k):
                o.append('- %s: %s' % (t, ', '.join('%s %+d' % (SKILL.get(a, a), v) for a, v in x[k].items()) if isinstance(x[k], dict) else ', '.join(ko(K['condition'][q]['name']) if q in K['condition'] else str(q) for q in x[k]) if k == 'condition_immunities' else dv(x[k])))
        o += ['- 행동: ' + act_ko(a) for a in x['actions']]
        if x.get('multiattack'):
            o.append('- 연속 공격 `%s`' % J(x['multiattack']))
        o += ['- 보너스 행동: ' + act_ko(a) for a in x.get('bonus_actions', [])]
        o += ['- 특성: %s — %s' % (ko(t['name']) if t.get('name') else t.get('id', ''), ko(t.get('desc')) or t.get('notes_ko', '') or '`%s`' % J({k: v for k, v in t.items() if k not in ('id', 'name', 'source')})) for t in x.get('traits', []) if isinstance(t, dict)]
        if x.get('spellcasting'):
            o.append('- 주문: `%s`' % J(x['spellcasting']))
        if x.get('legendary'):
            o.append('- 전설 행동: `%s`' % J(x['legendary']))
        for p in x.get('phases', []):
            o.append('- **단계 「%s」**: HP %d%% — %s%s' % (ko(p['name']), round(100 * p['at_hp']), '「%s」 ' % ko(p['say']) if p.get('say') else '', '`%s`' % J({k: v for k, v in p.items() if k not in ('at_hp', 'name', 'say')})))
        for p in x.get('omens', []):
            o.append('- **예고 공격 「%s」**: %s — %s DC %s, %s, 반경 %s, %s라운드마다%s' % (ko(p['name']), ko(p['text']), ABIL.get(p['save'], p['save']), p['dc'], J(p['damage']) if not isinstance(p['damage'], str) else p['damage'], p['radius'], p['every'], ' · 단계 %s부터' % p['phase'] if 'phase' in p else ''))
        if x.get('ai'):
            o.append('- 행동 방식: `%s`' % J(x['ai']))
        if x.get('notes_ko'):
            o.append('- 원본 메모: ' + x['notes_ko'])
        g = collections.Counter((p['map'], p['team']) for p in m['placed'])
        o.append('- 나오는 곳: ' + (', '.join('%s ×%d%s' % (L('map', a), n, '' if t == 'enemy' else '(중립)') for (a, t), n in g.items()) if g else '배치 없음') + (' · 보스 단계가 부름: ' + ', '.join('`%s`' % q for q in m['summoned_by']) if m['summoned_by'] else '') + (' · 주문·기능·코드가 만듦: ' + ', '.join('`%s`' % q for q in m['made_by'][:4]) if m['made_by'] else ''))
        o.append('')
    c.w(F + '/monsters.md', '\n'.join(o))
    c.wj(F + '/monsters.json', D['monsters'])
    c.wc(F + '/monsters.csv', ['id', 'name_ko', 'name_en', 'level', 'cr', 'category', 'hp', 'ac', 'speed', 'type', 'size', 'placed', 'maps', 'phases', 'omens', 'status', 'source'], [[m['id'], ko(m['name']), en(m['name']), m['level'], m['cr'], m['category'], m['hp'], m['ac'], m['speed'], m['creature_type'], m['size'], len(m['placed']), ' '.join(sorted({p['map'] for p in m['placed']})), len(m['data'].get('phases', [])), len(m['data'].get('omens', [])), m['status'], m['src']] for m in D['monsters']])
    # 행동·상태·표면
    o = ['# 전투 행동', '', '## 공통 행동', '', table(['행동', '비용', '설명', '조건', '탐험 중'], [['%s (`%s`)' % (ko(x['name']), i), COST.get(x['cost'], x['cost']), ko(x['desc']), J(x['requires']) if x.get('requires') else '', '가능' if x['explore'] else '불가'] for i, x in K['action'].items()]), '## 무기 행동', '',
         table(['행동', '비용', '무기', '설명', '수치'], [['%s (`%s`)' % (ko(x['name']), i), COST.get(x['cost'], x['cost']), ', '.join(x['weapons']) if isinstance(x['weapons'], list) else x['weapons'], ko(x['desc']), '`%s`' % J({k: v for k, v in x.items() if k not in ('id', 'name', 'desc', 'cost', 'weapons', 'icon', 'glyph', 'source')})] for i, x in K['weapon_action'].items()])]
    c.w(F + '/actions.md', '\n'.join(o))
    cu = collections.defaultdict(set)
    raw = {k: {i: json.dumps(x, ensure_ascii=False) for i, x in K[k].items()} for k in ('spell', 'monster', 'item', 'weapon_action', 'surface', 'class', 'feat', 'condition')}
    for k, T in raw.items():
        for i, t in T.items():
            for q in set(re.findall(r'"([a-z0-9_]+)"', t)) & set(K['condition']):
                if not (k == 'condition' and q == i):
                    cu[q].add(k + ':' + i)
    code = '\n'.join(open(f, encoding='utf-8').read() for f in glob.glob(ROOT + '/scripts/**/*.gd', recursive=True) + glob.glob(ROOT + '/scenes/**/*.gd', recursive=True)) + open(ROOT + '/data/rules/choice_options.json', encoding='utf-8').read()
    c.unused_conditions = [i for i in K['condition'] if not cu[i] and '"%s"' % i not in code and not any('"%s_"' % '_'.join(i.split('_')[:n]) in code for n in range(1, i.count('_') + 1))]
    kk = dict(spell='주문', monster='몬스터', item='아이템', weapon_action='무기 행동', surface='표면', **{'class': '클래스', 'feat': '재주', 'condition': '상태'})
    o = ['# 상태', '', '%d개. 쓰는 곳은 데이터에서 id를 찾은 수다.' % len(K['condition']), '', table(['상태', '갈래', '설명(원본 메모)', '쓰는 곳', '원본'], [['%s (`%s`)' % (ko(x['name']), i), x['category'], x.get('notes_ko', ''), ', '.join('%s %d' % (kk[a], n) for a, n in collections.Counter(u.split(':')[0] for u in cu[i]).items()) or ('⚠ 쓰는 곳 없음' if i in c.unused_conditions else '코드'), '`%s`' % db.where[('condition', i)]] for i, x in K['condition'].items()])]
    c.w(F + '/conditions.md', '\n'.join(o))
    o = ['# 표면·재질·원소 반응', '', '## 표면', '', table(['표면', '층', '지속', '특징'], [['%s (`%s`)' % (ko(x['name']), i), x['layer'], '%s턴' % x['duration_turns'] if x['duration_turns'] else '계속', x.get('notes_ko', '') or '`%s`' % J({k: v for k, v in x.items() if k not in ('id', 'name', 'layer', 'duration_turns', 'source')})] for i, x in K['surface'].items()]), '## 반응(원인 × 대상)', '',
         table(['id', '원인', '대상', '결과'], [['`%s`' % i, J(x['cause']), J(x['target']), J(x['result'])] for i, x in K['reaction'].items()]), '## 재질', '', table(['재질', '타는가', '깨지는가', '물체 AC'], [['%s (`%s`)' % (ko(x['name']), i), '예' if x['flammable'] else '아니오', '예' if x['fragile'] else '아니오', x.get('object_ac', '')] for i, x in K['material'].items()])]
    c.w(F + '/surfaces.md', '\n'.join(o))
    systems(c, F)
    # 조우
    o = ['# 조우', '', '맵마다 전투 구역의 적과 덧붙은 장치다. 난이도 배율은 `data/rules/difficulty.json`.', '']
    for r in c.maps.values():
        Z = [e for e in c.events if e['type'] == '전투 구역' and e['map'] == r['id']]
        if Z and not r['dev']:
            o += ['## ' + ko(r['name']), '', table(['구역', '적', '정한 조우', '시뮬레이션'], [[next((p['label'] for p in r['places'] if p['id'] == e['place']), e['place']), e['content'], '`%s`' % e['extra']['encounter'] if e['extra'].get('encounter') else '', ', '.join(e['sim'])] for e in Z])]
    c.w(F + '/encounters.md', '\n'.join(o))
    ST = collections.Counter(m['status'] for m in D['monsters'])
    o = ['# 전투·캐릭터 데이터베이스', '', table(['문서', '수', '내용'], [['[클래스](#클래스)', len(K['class']), '기능 %d개(%s)' % (sum(fcount.values()), ', '.join('%s %d' % kv for kv in fcount.items()))], ['[종족·배경](species_backgrounds.md)', '%d·%d' % (len(K['species']), len(K['background'])), '혈통 %d개' % len(K['lineage'])], ['[재주와 선택지](feats_options.md)', len(K['feat']), '클래스 선택지 %d개' % len(K['choice_option'])],
          ['주문 ' + ' '.join('[%s](spells_%d.md)' % ('소마법' if i == 0 else '%d' % i, i) for i in sorted({s['level'] for s in D['spells']})), len(K['spell']), ', '.join('%s %d' % kv for kv in collections.Counter(s['status'] for s in D['spells']).items())], ['[몬스터](monsters.md)', len(D['monsters']), ', '.join('%s %d' % kv for kv in ST.items())], ['[행동](actions.md)', len(K['action']) + len(K['weapon_action']), '공통 %d, 무기 %d' % (len(K['action']), len(K['weapon_action']))],
          ['[상태](conditions.md)', len(K['condition']), '쓰는 곳 없음 %d' % len(c.unused_conditions)], ['[표면](surfaces.md)', len(K['surface']), '원소 반응 %d' % len(K['reaction'])], ['[조우](encounters.md)', len(K['encounter']), '증원·정예·전리품'], ['[규칙과 성장](systems.md)', '', '경험치·휴식·난이도·범죄·평판·낙인·종']]), '## 클래스', '', table(['클래스', '생명 주사위', '하위 클래스'], [['[%s](classes/%s.md)' % (ko(x['name']), i), 'd%d' % x['hit_die'], ', '.join(ko(s['name']) for s in x['subclasses'])] for i, x in K['class'].items()]),
         '파일: [monsters.json](monsters.json) · [monsters.csv](monsters.csv) · [spells.json](spells.json) · [spells.csv](spells.csv) · [classes.json](classes.json) · [classes.csv](classes.csv)', '', '## 시스템이 이어지는 방식', '', '```mermaid', SYS, '```', '']
    c.w(F + '/README.md', '\n'.join(o))


SYS = '''flowchart LR
  make["캐릭터 생성<br/>종족·배경·클래스·능력치"] --> sheet["능력치·숙련·기능·자원"]
  xp["적 처치·대화·살펴보기 경험치"] --> lvl["레벨 1~12"] --> sheet
  gear["장비·마법 물품"] --> sheet
  sheet --> act["행동·보너스 행동·반응"]
  act --> res["판정 Resolver<br/>d20 + 수정치 대 AC·DC"]
  res --> hp["피해·회복·상태"]
  act --> surf["표면·원소 반응"] --> hp
  high["높이·엄폐·빛"] --> res
  hp --> end1["전투 끝<br/>경험치·전리품·깃발"] --> xp
  end1 --> loot["전리품·상점·연금술"] --> gear
  rest["짧은·긴 휴식"] --> sheet
  camp["캠프 보급품"] --> rest
  rest --> talk["캠프 대화·꿈"]
  diff["난이도"] --> res
  diff --> camp'''


def goal_in_code(g):
    if not hasattr(goal_in_code, 't'):
        goal_in_code.t = '\n'.join(open(f, encoding='utf-8').read() for f in glob.glob(ROOT + '/scripts/**/*.gd', recursive=True) + glob.glob(ROOT + '/scenes/**/*.gd', recursive=True) + glob.glob(ROOT + '/data/dialogues/*.json'))
    import json
    if not hasattr(goal_in_code, 'by'):
        goal_in_code.by = {k for b in json.load(open(ROOT + '/data/content/backgrounds.json', encoding='utf-8'))['backgrounds'] for k, v in b.get('goal_info', {}).items() if v['when']}
    return g in goal_in_code.by or '"%s"' % g in goal_in_code.t


def systems(c, F):
    K = c.db.kind
    L = lambda k, i, t=None: c.link(k, i, F, t)
    P = rd('data/rules/progression.json')
    o = ['# 규칙과 성장', '', '## 레벨과 경험치', '', '레벨 상한 %d. 원본 `data/rules/progression.json`' % P['level_cap'], '', table(['레벨', '필요 경험치', '숙련 보너스'], [[x['level'], x['xp'], '+%d' % x['proficiency_bonus']] for x in P['levels']]),
         '### 적 처치 경험치', '', P['creature_xp']['note_ko'], '', table(['보상 레벨'] + P['creature_xp']['categories'], [[i + 1] + r for i, r in enumerate(P['creature_xp']['rows'])]), '### 맵별 권장 레벨과 경험치 배율', '', table(['맵', '레벨', '바닥 레벨', '경험치 배율'], [[L('map', i) if i in c.db.map else i, x.get('level'), x.get('floor'), x.get('xp_rate')] for i, x in K['pacing'].items()]),
         '## 휴식과 자원', '', '- 짧은 휴식은 긴 휴식 사이에 2번(`scripts/rules/rest.gd:15`).', '- 긴 휴식은 캠프 보급품을 쓴다. 보통 난이도 기본값은 40(`scripts/rules/rest.gd:16`), 난이도마다 다르다.', '- 캠프에서 되살리기 200금화, 다시 배우기 100금화(`scripts/rules/rest.gd:5`).', '- 영감은 파티 공용이고 최대 4점이다. 가득 차면 목표 달성 때 경험치 50을 받는다(`scripts/rules/goals.gd:5`).', '',
         '## 난이도', '', table(['난이도'] + [k for k in list(K['difficulty'].values())[-1] if k not in ('id', 'source', 'name', 'desc')], [['`%s`' % i] + [str(x.get(k, '')) for k in list(K['difficulty'].values())[-1] if k not in ('id', 'source', 'name', 'desc')] for i, x in K['difficulty'].items()]),
         '## 범죄', '', table(['범죄', '무게', '벌금'], [['%s (`%s`)' % (ko(x['name']), i), x.get('weight'), x.get('fine')] for i, x in K['crime'].items()]), '## 공동체와 평판', '', '평판은 −3~3이다. 이웃 공동체로 소문이 번진다(`scripts/rules/deeds.gd`, `scripts/rules/bells.gd:4`).', '', table(['공동체', '세력', '이웃', '법', '설명'], [['%s (`%s`)' % (ko(x['name']), i), ', '.join('`%s`' % f for f in x['factions']), ', '.join(ko(K['community'][n]['name']) if n in K['community'] else n for n in x.get('neighbors', [])), x.get('law', ''), ko(x.get('blurb'))] for i, x in K['community'].items()]),
         '## 사건 장부', '', '깃발이 켜지면 한 번 헤아려 동료의 표식과 공동체 평판을 바꾼다.', '', table(['깃발', '글', '표식', '평판'], [[L('flag', x['flag']) if 'flag' in x else cond_ko(x.get('when') or x.get('requires')), ko(x['text']), ', '.join(MARK.get(m, m) for m in x.get('marks', [])), ', '.join('%s %+d' % (ko(K['community'][k]['name']) if k in K['community'] else k, v) for k, v in x.get('standing', {}).items())] for x in K['deed'].values()]),
         '### 동료마다 보는 표식', '', table(['동료', '좋게 봄', '언짢게 봄'], [[L('npc', i), ', '.join(MARK.get(k, k) for k, v in x['likes'].items() if v > 0), ', '.join(MARK.get(k, k) for k, v in x['likes'].items() if v < 0)] for i, x in K['regard'].items()]),
         '## 낙인의 힘', '', table(['힘', '얻는 깃발', '설명', '메모'], [['%s (`%s`)' % (ko(x['name']), i), L('flag', x['flag']) if x.get('flag') else cond_ko(x.get('when') or x.get('requires')), ko(x['desc']), x.get('notes_ko', '')] for i, x in K['brand_power'].items()]),
         '## 일곱 번의 종', '', table(['종', '울리는 조건', '메모', '소식'], [[x['n'], cond_ko(x['when']) if x['when'] else '게임 시작', x['note_ko'], '<br>'.join('%s%s' % (ko(n['text']), ' (%s)' % cond_ko(n['when']) if n.get('when') else '') for n in x['news'])] for x in K['bell'].values()]),
         '## 동료의 약속(마지막 전투)', '', table(['동료', '상대', '말', '효과', '원본'], [[L('npc', i), ', '.join(x['against']), ko(x['text']), '`%s`' % J({k: v for k, v in x.items() if k not in ('id', 'against', 'text', 'source')}), '`%s`' % c.db.where[('vow', i)]] for i, x in K['vow'].items()])]
    c.w(F + '/systems.md', '\n'.join(o))


if __name__ == '__main__':
    import b_dialogue, b_item, b_event
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c); b_event.build(c)
    D = build(c)
    write(c, D)
    print(c.fcount, collections.Counter(m['status'] for m in D['monsters']), [m['id'] for m in D['monsters'] if m['status'] != S_DONE], collections.Counter((s['game_status'], s['status']) for s in D['spells']))
    print(c.unused_conditions, c.noted)
    print([g for b in c.db.kind['background'].values() for g in b['inspiration_goals'] if not c.g.prod.get('goal:' + g) and not goal_in_code(g)])
