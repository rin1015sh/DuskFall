"""07_Item_and_Equipment_Database — 아이템 전부와 얻는 곳·쓰는 곳"""
from ctx import *

RAR = {'common': '일반', 'uncommon': '고급', 'rare': '희귀', 'very_rare': '매우 희귀', 'legendary': '전설'}
CAT = dict(currency='화폐', potion='물약', tool='도구', scroll='주문 두루마리', magic='마법 물품', gear='도구·잡화', food='음식(야영 보급)', misc='이야기 물건', material='연금술 재료')
SLOT = dict(weapon='무기', armor='갑옷', shield='방패', head='머리', cloak='망토', gloves='장갑', boots='장화', amulet='목걸이', ring='반지')
FILE_KO = {'basic_weapons_armor': '기본 무기·갑옷', 'magic_weapons': '마법 무기', 'magic_armor': '마법 갑옷·방패', 'magic_accessories': '마법 장신구(머리·망토·장갑·장화·목걸이·반지)',
           'item_potion': '물약', 'item_scroll': '주문 두루마리', 'item_gear': '도구·잡화', 'item_food': '음식(야영 보급품)', 'item_material': '연금술 재료', 'item_misc': '이야기 물건', 'item_tool': '도구', 'item_currency': '화폐'}


def sources(c):
    """{아이템: [{how, ref, map, sure, cond, n}]}"""
    db = c.db
    S = collections.defaultdict(list)

    def add(i, how, ref, m=None, sure=True, req=None, n=None, at=''):
        S[i].append(dict(how=how, ref=ref, map=m, sure=sure, cond=cond_ko(req) if req else '', n=n, src=at))
    roll = json.load(open(ENG + '/loot_rolled.json', encoding='utf-8'))
    for m, d in db.map.items():
        sm = db.msrc[m]
        for x in d.get('objects', []):
            for i, n in x.get('loot', {}).items():
                add(i, '물체·상자 `%s`%s' % (x['id'], '(잠김 DC %d)' % x['lock']['dc'] if x.get('lock', {}).get('locked') else ''), 'object:%s/%s' % (m, x['id']), m, n=int(n), at=find_line(sm, x['id']))
        for x in d.get('examines', []):
            for k in ('success', 'fail'):
                for i in x.get(k, {}).get('items', []):
                    add(i, '살펴보기 「%s」 %s' % (ko(x['name']), '성공' if k == 'success' else '실패'), 'examine:%s/%s' % (m, x['id']), m, k == 'fail', x.get('requires'), 1, find_line(sm, x['id']))
        for x in d.get('traps', []):
            for i, n in x.get('yields', {}).items():
                add(i, '함정 `%s` 해체(DC %d)' % (x['id'], x['dc_disarm']), 'trap:%s/%s' % (m, x['id']), m, False, n=int(n), at=find_line(sm, x['id']))
        sp = {s['id']: s for s in d['spawns']}
        for s, r in roll.get(m, {}).get('spawns', {}).items():
            fixed = {p['item'] for p in db.kind['placed'].values() if p['map'] == m and p.get('on') == s} | {q['item'] for e in db.kind['encounter'].values() if e['map'] == m for q in e.get('spoils', []) if q['on'] == s}
            for i, n in r['inv'].items():
                add(i, ('이름 있는 전리품 — ' if i in fixed else '품·시체 — ' if r['pocket'] else '시체 — ') + c.enemy_name(m, s) + ' `%s`' % s, 'spawn:%s/%s' % (m, s), m, True, sp.get(s, {}).get('when'), int(n), find_line(sm, s))
        for s, r in roll.get(m, {}).get('waves', {}).items():
            for i, n in r['inv'].items():
                add(i, '증원 시체 — %s(조우 `%s`)' % (ko(db.kind['monster'][r['monster']]['name']), r['encounter']), 'encounter:' + r['encounter'], m, True, None, int(n), db.where[('encounter', r['encounter'])])
    for p in db.kind['placed'].values():
        if 'at' in p:
            add(p['item'], '정해진 상자 `%s`' % p['at'], 'object:%s/%s' % (p['map'], p['at']), p['map'], n=1, at=db.where[('placed', p['id'])])
    for i, d in db.dlg.items():
        s = db.dsrc[i]
        ms = c.dialogues[i]['maps'] if hasattr(c, 'dialogues') else []
        for a, n in enumerate(d['nodes']):
            for b, e in enumerate(n.get('effects', [])):
                if e['type'] == 'give_item':
                    add(e['item'], '대화 `%s` 노드 `%s`' % (i, n['id']), 'node:%s/%s' % (i, n['id']), ms[0] if ms else None, n=e.get('count', 1), at=s.ref('nodes', a, 'effects', b))
            for k, o in enumerate(n.get('options', [])):
                for b, e in enumerate(o.get('effects', [])):
                    if e['type'] == 'give_item':
                        add(e['item'], '대화 `%s` 노드 `%s` 선택지 %d%s' % (i, n['id'], k + 1, '(판정 성공)' if 'check' in o else ''), 'option:%s/%s/%d' % (i, n['id'], k), ms[0] if ms else None, 'check' not in o, o.get('requires'), e.get('count', 1), s.ref('nodes', a, 'options', k))
    for i, sh in db.kind['shop'].items():
        at = db.where[('shop', i)]
        for r in sh['stock']:
            add(r['item'], '상점 「%s」 재고' % ko(sh['name']), 'shop:' + i, None, n=r['count'], at=at)
        for r in sh.get('special', []):
            S[r['item']].append(dict(how='상점 「%s」 특별 물건' % ko(sh['name']) + ('(신뢰 %d↑)' % r['trust'] if 'trust' in r else ''), ref='shop:' + i, map=None, sure=True, cond=cond_ko(r['when']) if r.get('when') else '', n=1, src=at))
    for i, r in db.kind['recipe'].items():
        add(i, '연금술: ' + ', '.join('%s ×%d' % (db.item_name(k), n) for k, n in r['needs'].items()), 'recipe:' + i, at=db.where[('recipe', i)])
    WB = 'scripts/rules/world_builder.gd:155'
    for i, n in (('gold', 40), ('thieves_tools', 1), ('trap_disarm_kit', 1), ('honeyed_ham', 4), ('potion_of_healing', 1)):
        add(i, '새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다)', 'code:start', 'tithe_cells', n=n, at=WB)
    for i, k in db.kind['class'].items():
        q = k['starting_equipment']
        for x in [q.get('armor')] + list(q.get('melee', {}).values()) + list(q.get('ranged', {}).values()) + q.get('items', []) + q.get('pack', []) + (['shield'] if q.get('shield') else []):
            if x and db.item(x):
                add(x, '시작 장비(%s)' % ko(k['name']), 'class:' + i, n=1, at=db.where[('class', i)])
    add('goodberry', '주문 「%s」이 만듦' % ko(db.kind['spell']['goodberry']['name']), 'spell:goodberry', at='scripts/rules/effects/goodberry.gd:1')
    for i in db.kind['weapon']:
        if i.startswith('conjured_'):
            add(i, '주문이 만드는 무기', 'code:conjure_weapon', at='scripts/rules/effects/conjure_weapon.gd:1')
    # 상점 무작위 진열(shop.gd _refresh_magic): 값 있는 마법 물품, unique 아님
    pool = collections.defaultdict(set)
    for i, sh in db.kind['shop'].items():
        for r in {x for v in sh.get('magic', {}).get('rarity_by_level', {}).values() for x in v}:
            for q in db.kind['item'].values():
                if q['category'] == 'magic' and q.get('price_gp', 0) > 0 and q.get('rarity') == r and not q.get('unique') and ('slots' not in sh['magic'] or q.get('slot') in sh['magic']['slots']):
                    pool[q['id']].add(i)
        for row in sh.get('shelf', []):  # 종마다 바뀌는 선반(shop.gd open_shelves): 전리품 묶음에서 몇 개
            for x in db.kind['loot_table'][row['bag']]['bag']:
                pool[x].add(i)
    return S, pool


def uses(c):
    db = c.db
    U = collections.defaultdict(list)

    def add(i, how, ref, at=''):
        U[i].append(dict(how=how, ref=ref, src=at))
    for i, d in db.dlg.items():
        s = db.dsrc[i]
        for a, n in enumerate(d['nodes']):
            for e in n.get('effects', []):
                if e['type'] == 'take_item':
                    add(e['item'], '대화에서 건넴(노드 `%s/%s`)' % (i, n['id']), 'node:%s/%s' % (i, n['id']), s.ref('nodes', a))
            for k, o in enumerate(n.get('options', [])):
                for neg, al in atoms(o.get('requires')):
                    for x in al:
                        if x.startswith('item:'):
                            add(x[5:], '선택지 조건(지니고 있어야 보임)', 'option:%s/%s/%d' % (i, n['id'], k), s.ref('nodes', a, 'options', k))
                for e in o.get('effects', []):
                    if e['type'] == 'take_item':
                        add(e['item'], '선택하면 건넴', 'option:%s/%s/%d' % (i, n['id'], k), s.ref('nodes', a, 'options', k))
    for m, d in db.map.items():
        for x in d.get('objects', []):
            if x.get('lock', {}).get('key'):
                add(x['lock']['key'], '자물쇠 `%s`의 열쇠' % x['id'], 'object:%s/%s' % (m, x['id']), find_line(db.msrc[m], x['id']))
        for x in d.get('examines', []):
            for neg, al in atoms(x.get('requires')):
                for q in al:
                    if q.startswith('item:'):
                        add(q[5:], '살펴보기 조건', 'examine:%s/%s' % (m, x['id']), find_line(db.msrc[m], x['id']))
    for i, r in db.kind['recipe'].items():
        for x in r['needs']:
            add(x, '연금술 재료 → ' + db.item_name(i), 'recipe:' + i, db.where[('recipe', i)])
    for i, p in db.kind['pocket'].items():
        if p.get('note'):
            add(p['note']['item'], '품에서 훔치면 쪽지 글이 나옴', 'pocket:' + i, db.where[('pocket', i)])
    return U


def desc(c, i):
    """게임 카드 글(엔진이 만든 줄) + 데이터 flavor"""
    t = c.db.texts['item'].get(i, {})
    f = c.db.item(i).get('flavor')
    un = lambda x: re.sub(r'⟦[^|⟧]*\|([^⟧]*)⟧', r'\1', x)
    return [un(x) for x in t.get('ko', [])], [un(x) for x in t.get('en', [])], f


def icon(db, it, i):
    # 화면은 도트 아틀라스를 먼저 쓴다(scenes/ui/ui_style.gd pixel_icon): assets/icons/items.png의 칸 번호 = items.json index
    if not hasattr(db, '_atlas'):
        db._atlas = rd('assets/icons/items.json')
    a = db._atlas
    k = i if i in a['index'] else it.get('base')
    if k in a['index']:
        n = a['index'][k]
        return 'assets/icons/items.png#%d(x=%d,y=%d,%dpx)' % (n, n % a['cols'] * a['cell'], n // a['cols'] * a['cell'], a['cell']), True
    f = 'assets/items/%s.webp' % it.get('icon', i)
    return f, os.path.exists(os.path.join(ROOT, f))


def build(c):
    db = c.db
    S, pool = sources(c)
    U = uses(c)
    c.item_src, c.item_use, c.item_pool = S, U, pool
    out = []
    for k in ('item', 'weapon', 'armor'):
        for i, it in db.kind[k].items():
            dk, de, fl = desc(c, i)
            ic, okk = icon(db, it, i)
            src = S.get(i, [])
            real = [s for s in src if s['map'] not in DEV_MAPS]
            use = U.get(i, [])
            cat = it.get('category')
            inh = []
            if k != 'item' or it.get('slot'):
                inh.append('장비하면 효과')
            if it.get('effects') or it.get('use') or it.get('throw'):
                inh.append('마시기·던지기·쓰기')
            if it.get('spell') and cat == 'scroll':
                inh.append('주문 시전: ' + ko(db.kind['spell'].get(it['spell'], {}).get('name', it['spell'])))
            if it.get('camp_supplies'):
                inh.append('야영 보급 %d' % it['camp_supplies'])
            if cat == 'currency':
                inh.append('거래')
            sell = it.get('price_gp', 0) > 0
            if real or i in pool:
                st = S_DONE if (use or inh or cat in ('tool',)) else (S_DONE if sell else S_CHECK)
            else:
                st = S_UNUSED
            out.append(dict(id=i, kind=k, name=it['name'], category=cat, category_ko=CAT.get(cat, cat), slot=it.get('slot'), base=it.get('base'), rarity=it.get('rarity'), rarity_ko=RAR.get(it.get('rarity'), '—'), unique=bool(it.get('unique')),
                            price_gp=it.get('price_gp', 0), weight_kg=it.get('weight_kg'), desc_ko=dk, desc_en=de, flavor=fl, icon=ic, icon_exists=okk, inherent_use=inh, sources=real, dev_sources=[s for s in src if s['map'] in DEV_MAPS],
                            shop_pool=sorted(pool.get(i, [])), uses=use, status=st, license=it.get('source'), src=db.where[(k, i)], file=item_group(db, i),
                            stats={a: b for a, b in it.items() if a not in ('id', 'name', 'source', 'icon', 'icon_path', 'flavor', 'notes_ko', 'rarity', 'price_gp', 'weight_kg', 'category', 'slot', 'base', 'unique')}, notes_ko=it.get('notes_ko', '')))
    c.items = {x['id']: x for x in out}
    return out


def src_ko(c, s, F, short=False):
    m = s.get('map')
    k, _, v = s['ref'].partition(':')
    if k in ('node', 'option'):
        t = c.ref_ko(s['ref'], F)
    else:
        t = ('%s: ' % c.link('map', m, F) if m else '') + s['how']
    return t + (' ×%d' % s['n'] if s.get('n') and s['n'] > 1 else '') + (' — 조건: ' + s['cond'] if s.get('cond') and not short else '')


def collapse(c, L, F, cap=None):
    """같은 맵의 같은 종류 시체는 한 줄로"""
    g, out = collections.OrderedDict(), []
    for s in L:
        if '시체' in s['how'][:6]:
            who = re.sub(r' `[^`]*`$', '', s['how'])
            g.setdefault((s['map'], who), []).append(s)
        else:
            g[id(s)] = [s]
    for k, v in g.items():
        out.append(src_ko(c, v[0], F) if len(v) == 1 else '%s: %s %d명(총 ×%d)' % (c.link('map', k[0], F), k[1], len(v), sum(s['n'] or 1 for s in v)))
    return out


def write(c, recs):
    F = DIR['item']
    c.wj(F + '/items.json', recs)
    c.wc(F + '/items.csv', ['id', 'name_ko', 'name_en', 'kind', 'category', 'slot', 'base', 'rarity', 'unique', 'price_gp', 'weight_kg', 'desc_ko', 'flavor_ko', 'icon', 'icon_exists', 'sources', 'shop_random', 'uses', 'inherent_use', 'status', 'license', 'source'],
         [[r['id'], ko(r['name']), en(r['name']), r['kind'], r['category_ko'], SLOT.get(r['slot'], r['slot'] or ''), r['base'] or '', r['rarity_ko'], r['unique'], r['price_gp'], r['weight_kg'], ' / '.join(r['desc_ko']), ko(r['flavor']), r['icon'], r['icon_exists'],
           ' ; '.join((c.db.map_name(s['map']) + ': ' if s['map'] else '') + s['how'] for s in r['sources']), ' '.join(r['shop_pool']), ' ; '.join(u['how'] + ' ' + u['ref'] for u in r['uses']), ' / '.join(r['inherent_use']), r['status'], r['license'], r['src']] for r in recs])
    c.wc(F + '/item_sources.csv', ['item', 'name_ko', 'map', 'how', 'count', 'guaranteed', 'condition', 'ref', 'source'], [[r['id'], ko(r['name']), s['map'] or '', s['how'], s['n'] or 1, s['sure'], s['cond'], s['ref'], s['src']] for r in recs for s in r['sources']])
    by = collections.defaultdict(list)
    for r in recs:
        by[r['file']].append(r)
    for f, L in by.items():
        o = ['# %s' % FILE_KO[f], '', '%d개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).' % len(L), '']
        for r in L:
            o += ['### %s' % r['id'], '', '**%s** / %s — %s%s%s · %s' % (ko(r['name']), en(r['name']), r['rarity_ko'] if r['kind'] == 'item' else r['category_ko'], ' ' + SLOT.get(r['slot'], r['slot']) if r['slot'] else '', '(%s)' % c.db.item_name(r['base']) if r['base'] else '', r['status']), '']
            b = []
            if r['desc_ko']:
                b.append('설명: ' + ' / '.join(r['desc_ko']))
            if r['flavor']:
                b.append('분위기 글: ' + ko(r['flavor']))
            if r['notes_ko']:
                b.append('데이터 메모: ' + r['notes_ko'])
            st = {k: v for k, v in r['stats'].items() if k in ('damage', 'damage_type', 'properties', 'versatile_damage', 'range_tiles', 'ac_base', 'dex_cap', 'str_required', 'stealth_disadvantage', 'bonus', 'save_dc', 'attack_bonus', 'drink_cost', 'feed_cost', 'exclusive', 'duration', 'camp_supplies') and v not in (None, False, [])}
            b.append('값 %s gp · 무게 %s kg%s%s' % (r['price_gp'], r['weight_kg'], ' · 상점 무작위 진열에서 빠짐(unique)' if r['unique'] else '', ' · 수치 ' + ', '.join('%s=%s' % (k, json.dumps(v, ensure_ascii=False).strip('"')) for k, v in st.items()) if st else ''))
            col = collapse(c, r['sources'], F)
            b.append('얻는 곳: ' + ('; '.join(col) if col else ('정해진 곳 없음') + ('' if r['shop_pool'] else ' ⚠')) + (' · 상점 무작위 진열 후보(%s)' % ', '.join(ko(c.db.kind['shop'][q]['name']) for q in r['shop_pool']) if r['shop_pool'] else ''))
            if r['dev_sources']:
                b.append('개발용 맵에만 있는 자리: ' + ', '.join(sorted({s['map'] for s in r['dev_sources']})))
            if r['uses'] or r['inherent_use']:
                b.append('쓰는 곳: ' + '; '.join(r['inherent_use'] + ['%s — %s' % (u['how'], c.ref_ko(u['ref'], F)) for u in r['uses']]))
            else:
                b.append('쓰는 곳: ' + ('팔기만 할 수 있음' if r['price_gp'] else '⚠ 데이터에서 쓰임을 찾지 못함'))
            b.append('아이콘 `%s`%s · 원본 `%s`' % (r['icon'], '' if r['icon_exists'] else ' ⚠ 파일 없음', r['src']))
            o += ['- ' + x for x in b] + ['']
        c.w('%s/%s.md' % (F, f), '\n'.join(o))
    o = ['# 아이템과 장비 데이터베이스', '', '총 %d종(아이템 %d, 기본 무기 %d, 기본 갑옷 %d). 엔진이 몬스터마다 만들어 내는 시체 물건(`corpse_*`) %d종은 콘텐츠가 아니라 자동 생성물이라 목록에서 뺐다.' % (len(recs), sum(r['kind'] == 'item' for r in recs), sum(r['kind'] == 'weapon' for r in recs), sum(r['kind'] == 'armor' for r in recs), sum(1 for i in c.db.engine_items if i.startswith('corpse_'))), '',
         '파일: [items.json](items.json) · [items.csv](items.csv) · [item_sources.csv](item_sources.csv) · [shops.md](shops.md) · [alchemy.md](alchemy.md) · [loot_rules.md](loot_rules.md)', '',
         '상태 뜻: **구현 완료** = 본편에서 얻는 길이 있고 쓰거나 팔 수 있다. **사용되지 않음** = 데이터는 있으나 본편에서 얻는 길이 없다. **확인 필요** = 얻지만 쓰임도 값도 없다(이야기 소품일 수 있다).', '',
         table(['묶음', '개수', '정해진 곳에서 얻음', '상점 무작위로만', '얻는 길 없음'], [['[%s](%s.md)' % (FILE_KO[f], f), len(L), sum(bool(r['sources']) for r in L), sum(not r['sources'] and bool(r['shop_pool']) for r in L), sum(not r['sources'] and not r['shop_pool'] for r in L)] for f, L in by.items()]),
         '## 이야기·퀘스트와 이어진 아이템', '', table(['아이템', '얻는 곳', '쓰는 곳'], [[c.link('item', r['id'], F), '; '.join(collapse(c, r['sources'], F)[:6]), '; '.join('%s — %s' % (u['how'], c.ref_ko(u['ref'], F)) for u in r['uses'])] for r in recs if any(not u['ref'].startswith('recipe') for u in r['uses'])]),
         '## 이름 있는 전리품(unique)', '', table(['아이템', '종류', '등급', '얻는 곳'], [[c.link('item', r['id'], F), SLOT.get(r['slot'], r['category_ko']), r['rarity_ko'], '; '.join(collapse(c, r['sources'], F)) or '⚠ 없음'] for r in sorted(recs, key=lambda r: list(RAR).index(r['rarity']) if r['rarity'] in RAR else 0, reverse=True) if r['unique']]),
         '## 본편에서 얻는 길이 없는 아이템', '', table(['아이템', '종류', '등급', '값'], [[c.link('item', r['id'], F), r['category_ko'] + (' ' + SLOT.get(r['slot'], r['slot']) if r['slot'] else ''), r['rarity_ko'], r['price_gp']] for r in recs if r['status'] == S_UNUSED])]
    c.w(F + '/README.md', '\n'.join(o))
    # 상점
    o = ['# 상점', '', '가격 배율 P = max(1, 2.5 − 설득 보너스×0.1 − 난이도 보정 − 태도×0.005), 사는 값 = 값×P(올림), 파는 값 = 값÷P(내림). 평판 단계마다 5% 할인. 근거 `scripts/rules/shop.gd:1`.', '']
    opened = collections.defaultdict(list)
    for r in c.dialogues.values():
        for n in r['nodes']:
            for e in n['effects']:
                if e['type'] == 'open_shop':
                    opened[e['shop']].append('node:%s/%s' % (r['id'], n['id']))
            for q in n['options']:
                for e in q['effects']:
                    if e['type'] == 'open_shop':
                        opened[e['shop']].append('option:%s/%s/%d' % (r['id'], n['id'], q['i']))
    shops = []
    for i, s in c.db.kind['shop'].items():
        shops.append(dict(s, opened_by=opened[i], src=c.db.where[('shop', i)]))
        o += ['## %s' % ko(s['name']), '', '`%s` · 금화 %s · %s · 원본 `%s`' % (i, s.get('gold'), ko(s.get('trait')), c.db.where[('shop', i)]), '', '여는 곳: ' + ('; '.join(c.ref_ko(x, F) for x in opened[i]) or '엔진(캠프 보급관 — 어디서나)') + ' · 주인: ' + (', '.join(s.get('keepers', [])) or '—') + (' · 공동체 ' + ko(c.db.kind['community'][s['community']]['name']) if s.get('community') else '') + (' · 장물 취급(반값)' if s.get('fence') else ''), '',
              table(['물건', '수량', '기본값'], [[c.link('item', r['item'], F), r['count'], c.db.item(r['item']).get('price_gp', 0)] for r in s['stock']])]
        if s.get('special'):
            o += ['특별 물건:', '', table(['물건', '조건'], [[c.link('item', r['item'], F), ' · '.join(x for x in ('신뢰 %d 이상' % r['trust'] if 'trust' in r else '', cond_ko(r['when']) if r.get('when') else '') if x) or '처음부터'] for r in s['special']])]
        if s.get('magic'):
            o += ['무작위 마법 진열: %d개, 레벨별 등급 %s%s — 종이 울리면 바뀐다.' % (s['magic'].get('count', 6), json.dumps(s['magic']['rarity_by_level'], ensure_ascii=False), ', 칸 ' + ', '.join(s['magic']['slots']) if 'slots' in s['magic'] else ''), '']
    c.w(F + '/shops.md', '\n'.join(o))
    c.wj(F + '/shops.json', shops)
    c.shop_opened = opened
    o = ['# 연금술', '', '조합법 %d개. 원본 `data/content/recipes.json`.' % len(c.db.kind['recipe']), '', table(['만드는 것', '재료', '원본'], [[c.link('item', i, F), ', '.join('%s ×%d' % (c.link('item', k, F), n) for k, n in r['needs'].items()), '`%s`' % c.db.where[('recipe', i)]] for i, r in c.db.kind['recipe'].items()])]
    c.w(F + '/alchemy.md', '\n'.join(o))
    o = ['# 전리품 표와 품(소매치기)', '', '표는 몬스터 종류·정체·고장이 맞으면 모두 굴린다. 굴림 시드가 맵과 인물 이름이라 결과는 매번 같다(`scripts/rules/loot.gd:28`).', '', '## 전리품 표', '']
    for i, t in c.db.kind['loot_table'].items():
        o += ['### %s' % i, '', '몬스터 %s · 정체 %s · 맵 %s · `%s`' % (', '.join(t.get('monsters', [])) or '—', ', '.join(t.get('types', [])) or '—', ', '.join(t.get('regions', [])) or '—', c.db.where[('loot_table', i)]), '', table(['아이템', '확률', '수량'], [[c.link('item', r['item'], F), '%d%%' % round(100 * r['chance']), '%s~%s' % (r.get('min', 1), r.get('max', r.get('min', 1)))] for r in t['rolls']])]
    o += ['## 품(소매치기)', '']
    for i, t in c.db.kind['pocket'].items():
        o += ['### %s' % i, '', '사람 %s · 세력 %s · 몬스터 %s · 들켰을 때 `%s` · `%s`' % (', '.join(t.get('who', [])) or '—', ', '.join(t.get('factions', [])) or '—', ', '.join(t.get('monsters', [])) or '—', t.get('temper'), c.db.where[('pocket', i)]), '', table(['아이템', '확률', '수량'], [[c.link('item', r['item'], F), '%d%%' % round(100 * r.get('chance', 1)), '%s~%s' % (r.get('min', 1), r.get('max', r.get('min', 1)))] for r in t['items']])]
        if t.get('note'):
            o += ['쪽지(%s): %s' % (c.db.item_name(t['note']['item']), ko(t['note']['text'])), '']
    c.w(F + '/loot_rules.md', '\n'.join(o))


if __name__ == '__main__':
    import b_dialogue
    c = Ctx()
    b_dialogue.build(c)
    R0 = build(c)
    write(c, R0)
    print(collections.Counter((r['category'], r['status']) for r in R0))
    print('아이콘 없음', [r['id'] for r in R0 if not r['icon_exists']][:20], sum(not r['icon_exists'] for r in R0))
    print('없는 아이템 참조', {i for i in list(c.item_src) + list(c.item_use) if not c.db.item(i)})
    print('확인', [r['id'] for r in R0 if r['status'] == S_CHECK])
    print('unique 얻는곳 없음', [r['id'] for r in R0 if r['unique'] and not r['sources']])
    print('무출처', [r['id'] for r in R0 if r['status'] == S_UNUSED and r['category'] != 'scroll'][:80])
