"""06_Event_Database — 대화 밖에서 일어나는 일과 저절로 열리는 대화"""
from ctx import *
import b_map, rel


def _nx(c, flags, me):
    out = []
    for f in flags:
        for u in c.uses(f):
            if u['ref'] != me:
                out.append(dict(flag=f, ref=u['ref'], how=u['how'], neg=u['neg']))
    return out


def build(c):
    db = c.db
    E = []

    def add(id, type, map, place, trigger, content, src, requires=None, sets=(), gives=(), once=None, sim=(), ref=None, clears=(), extra=None):
        ref = ref or id
        real = map not in DEV_MAPS
        E.append(dict(id=id, type=type, map=map, place=place, trigger=trigger, requires=list(requires or []), cond=cond_ko(requires) if requires else '', content=content, sets=sorted(set(sets)), clears=sorted(set(clears)), gives=list(gives), once=once,
                      next=_nx(c, sorted(set(sets)), ref), src=src, ref=ref, sim=sorted(sim), status=S_DONE if real else S_UNUSED, extra=extra or {}))
    for i, r in c.dialogues.items():
        for n, t in enumerate(r['triggers']):
            if t['type'] == 'npc':
                continue
            first = next(x for x in r['nodes'] if x['id'] == r['start'])
            add('dialogue:%s#%d' % (i, n), {'on_enter': '구역에 들어서면 열리는 대화', 'on_spot': '자리에 다가가 여는 대화', 'object': '물체에 말 거는 대화', 'code': '코드가 여는 대화', 'on_flags': '이어지는 장면(조건이 맞는 순간)', 'on_long_rest': '긴 휴식 때의 장면', 'companion_talk': '캠프 동료 대화', 'spot': '자리에 다가가 여는 대화'}.get(t['type'], '대화: ' + t['type']), t.get('map'), t.get('zone'),
                t['ko'], ko(first['text']), t['src'], t.get('requires'), r['flags_set'], once='seen_' + i if t['type'] in ('on_enter', 'on_flags', 'on_long_rest') else None, sim=set().union(*[set(x['sim']) for x in r['nodes']]), ref='dialogue:' + i, extra=dict(dialogue=i))
    for i, x in db.kind['cutscene'].items():
        on = x['on']
        tr = []
        if on.get('arrive'):
            tr.append('%s에 도착하면' % db.map_name(x['map']))
        if on.get('zone'):
            tr.append('구역 「%s」에 들어서면' % c.zname(x['map'], on['zone']))
        if on.get('flags'):
            tr.append('그 맵에서 조건이 처음 맞는 순간')
        if on.get('combat'):
            tr.append('전투 중에 조건이 맞으면(%s)' % json.dumps(on['combat'], ensure_ascii=False))
        tx = [ko(s.get('title')) + (' — ' + ko(s['sub']) if s.get('sub') else '') if s.get('title') else '' for s in x['steps']] + [ko(s['text']) for s in x['steps'] if s.get('text')]
        add('cutscene:' + i, '컷신', x['map'], on.get('zone'), ', '.join(tr), ' / '.join(t for t in tx if t), db.where[('cutscene', i)], x.get('requires'), ['cut_' + i] + x.get('set', []), once='cut_' + i, ref='cutscene:' + i,
            extra=dict(steps=[{k: s[k] for k in ('title', 'sub', 'text', 'sfx') if k in s} for s in x['steps']], seconds=round(sum(s.get('sec', 0) + s.get('fade_sec', 0) + s.get('light_sec', 0) * 0 for s in x['steps']), 1)))
    for m, r in c.maps.items():
        for x in r['examines']:
            s, f = x['success'], x['fail']
            add('examine:%s/%s' % (m, x['id']), '살펴보기', m, x['place'][0] if x['place'] else None, '「%s」을(를) 살펴본다(%s)' % (ko(x['name']), x['check']['ko']), '성공: %s / 실패: %s' % (ko(s.get('text')), ko(f.get('text'))), x['src'], x['requires'], s.get('unlock', []) + f.get('unlock', []), s.get('items', []) + f.get('items', []), once='맵마다 한 번')
        for o in r['objects']:
            if o['lever'] or any('부수면 →' in q for q in o['info']):
                raw = next(q for q in db.map[m]['objects'] if q['id'] == o['id'])
                fl = [l['flag'] for l in raw.get('lever', {}).get('links', []) + raw.get('on_break', []) if 'flag' in l and l.get('do') != 'off']
                add('object:%s/%s' % (m, o['id']), '장치·부수면 생기는 일', m, (o.get('place') or [None])[0], '`%s`을(를) %s' % (o['id'], '쓴다' if o['lever'] else '부순다'), '; '.join(q for q in o['info'] if '→' in q), o['src'], raw.get('lever', {}).get('requires'), fl)
        for x in r['plates']:
            add('plate:%s/%s' % (m, x['id']), '압력판', m, None, '칸 %d,%d을 밟는다' % tuple(x['cell']), '; '.join(x['ko']), x['src'], None, [l['flag'] for l in x['links'] if 'flag' in l])
        for x in r['traps']:
            add('trap:%s/%s' % (m, x['id']), '함정', m, x['place'][0] if x['place'] else None, '칸 %d,%d을 밟는다(발견 DC %d, 해체 DC %d)' % (*x['cell'], x['dc_find'], x['dc_disarm']), json.dumps(x['effects'], ensure_ascii=False), x['src'], gives=list(x['yields']))
        for j, l in enumerate(r['links']):
            if l['bar']:
                ref = next((p['ref'] for p in c.g.prod[l['bar']['flag']] if p['ref'].startswith('link:' + m)), 'link:%s/%d' % (m, j))
                add(ref, '지름길 열기', m, (l['place_a'] or [None])[0], '「%s」을(를) %s쪽 끝에서 연다' % (ko(l['name']), '이' if l['bar'].get('end', 'a') == 'a' else '저'), ko(l['bar'].get('open')), l['src'], None, [l['bar']['flag']])
        # 전투 구역
        zs = collections.OrderedDict()
        for e in r['enemies']:
            for z in db.map[m].get('zones', []):
                if e['cell'] in db.eng[m]['zone_cells'].get(z['id'], []):
                    zs.setdefault(z['id'], []).append(e)
        zr = {z['zone'] for z in r['zone_rewards']}
        en_ = {e['zone']: e for e in r['encounters']}
        for z, L in zs.items():
            k = en_.get(z, {})
            hold = next((x for x in r['holds'] if x['zone'] == z), None)
            esc = next((x for x in r['escapes'] if x['zone'] == z), None)
            ally = [x for x in r['allies'] if x['zone'] == z]
            sets, clears = [], []
            for e in L:
                sets += e['death_flags'] + (['dead_' + e['story_id'], 'spared_' + e['story_id']] if e['story_id'] else []) + (e['retreat'] or {}).get('set', [])
            sets += (hold or {}).get('set', []) + (esc or {}).get('set', [])
            cnt = collections.Counter(e['name'] for e in L)
            tx = '적: ' + ', '.join('%s ×%d' % kv for kv in cnt.items())
            if any(e['ambush'] for e in L):
                tx += ' · 매복 있음'
            if k.get('waves'):
                tx += ' · 증원 %d번' % len(k['waves'])
            if hold:
                tx += ' · %d라운드 버티면 끝남' % hold['rounds']
            if esc:
                tx += ' · 구역을 빠져나가면 끝남'
            if ally:
                tx += ' · 조건이 맞으면 아군 참전'
            fights = {rt for f, v in c.sim_fights.items() if f.startswith('%s/%s ' % (m, z)) for rt in v}
            add('combat:%s/%s' % (m, z), '전투 구역', m, z, '적이 파티를 보거나 파티가 먼저 친다', tx, find_line(db.msrc[m], z), None, sets + (['zone_cleared:' + z] if z in zr else []), sim=fights, ref='zone:%s/%s' % (m, z), clears=(esc or {}).get('clear', []),
                extra=dict(enemies=[e['spawn'] for e in L], conditions=sorted({e['cond'] for e in L if e['cond']}), encounter=k.get('id'), boss=[e['name'] for e in L if db.kind['monster'].get(e['monster'], {}).get('phases')]))
        for x in r['holds']:
            if x['zone'] not in zs:
                add('hold:%s/%s' % (m, x['zone']), '버티기 전투', m, x['zone'], '구역 전투에서 %d라운드를 버틴다' % x['rounds'], '%s / %s' % (ko(x['sign']), ko(x['text'])), find_line(db.msrc[m], x['zone']), x.get('when'), x['set'])
        for j, x in enumerate(r['changes']):
            f = x['flag'] if x['kind'].startswith('깃발') else None
            t = '; '.join('%s%s' % ({'mark': '지도 표시', 'unlock': '자물쇠 열림', 'link': '장치', 'flood': '물이 빠짐', 'break': '물체 부서짐'}.get(e['type'], e['type']), ' 「%s」' % ko(e['text']) if e.get('text') else ' ' + str(e.get('note') or e.get('object') or json.dumps(e.get('link', ''), ensure_ascii=False))) for e in x['effects'])
            add(('flag_effect:%s/%s' % (m, f)) if f else 'flood:%s/%d' % (m, j), '맵 변화', m, None, ('깃발 `%s`이(가) 켜지면' % f) if f else '조건 ' + x['flag'], t, x['src'], [f] if f else None)
        for v in r['scenery']:
            add('scenery:%s/%s' % (m, v['id']), '화면 변화(그림만)', m, None, '조건이 맞는 동안', v['desc'], next(u['at'] for a in atoms(v['req']) for f in a[1] for u in c.g.cons.get(f, []) if u['ref'] == 'scenery:%s/%s' % (m, v['id'])), v['req'], [])
        for x in r['private_zones']:
            add('private:%s/%s' % (m, x['zone']), '출입 제한 구역 침입', m, x['zone'], '허락 없이 들어가 들킨다', '경고 「%s」 뒤 유예 %s, 계속 있으면 범죄' % (ko(x['warn']), x.get('grace', '기본')), x['src'], None)
        for e in r['npcs'] + r['enemies']:
            if e['retreat']:
                rt = e['retreat']
                add('retreat:%s/%s' % (m, e['spawn']), '적이 물러남', m, e['place'][0] if e['place'] else None, '%s의 HP가 %d%% 이하가 되면' % (e['name'], round(100 * rt.get('at_hp', 0))), ko(rt.get('line')) or '말 없이 물러난다', e['src'], e['requires'], rt.get('set', []), clears=rt.get('clear', []), ref='spawn:%s/%s' % (m, e['spawn']))
            if e['story_id'] or e['death_flags']:
                add('death:%s/%s' % (m, e['spawn']), '이름 있는 인물의 죽음', m, e['place'][0] if e['place'] else None, '%s을(를) 쓰러뜨린다' % e['name'], '죽이면 dead_, 비살상이면 spared_ 깃발' if e['story_id'] else '죽으면 켜지는 깃발', e['src'], e['requires'], e['death_flags'] + (['dead_' + e['story_id'], 'spared_' + e['story_id']] if e['story_id'] else []), ref='spawn:%s/%s' % (m, e['spawn']))
    for i, b in db.kind['bell'].items():
        add('bell:' + i, '일곱 번의 종', None, None, '조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때' if b['when'] else '게임 시작', (b['note_ko'] + ' · 소식: ' + ' / '.join('%s%s' % (ko(n['text']), '(%s)' % cond_ko(n['when']) if n.get('when') else '') for n in b['news'])), db.where[('bell', i)], b['when'], ['bell_%d' % b['n']], once='한 번', sim=c.sim_flags.get('bell_%d' % b['n'], []))
    for i, b in db.kind['brand_power'].items():
        add('brand_power:' + i, '낙인의 힘을 얻음', None, None, '깃발이 켜지면', '%s — %s' % (ko(b['name']), ko(b['desc'])), db.where[('brand_power', i)], [b['flag']] if b.get('flag') else b.get('when'), [])
    for i, v in db.kind['vow'].items():
        add('vow:' + i, '전투 중 동료의 약속', None, None, '상대 %s와 싸울 때' % ', '.join(v['against']), ko(v['text']), db.where[('vow', i)], ['vow_' + i], ['vow_kept_' + i], sim=c.sim_flags.get('vow_kept_' + i, []))
    # 아이템을 얻거나 지녀야 열리는 것
    for i, d in db.dlg.items():
        for n in d['nodes']:
            for k, o in enumerate(n.get('options', [])):
                its = [a[5:] for neg, al in atoms(o.get('requires')) for a in al if a.startswith('item:')]
                tk = [e['item'] for e in o.get('effects', []) if e['type'] == 'take_item']
                for it in dict.fromkeys(its + tk):
                    rr = c.dialogues[i]
                    opt = next(q for q in rr['nodes'] if q['id'] == n['id'])['options'][k]
                    add('item_use:%s/%s/%d/%s' % (i, n['id'], k, it), '아이템을 지녀야 열리는 선택', rr['maps'][0] if rr['maps'] else None, None, '%s을(를) 지니고 %s/%s의 선택지를 고른다%s' % (db.item_name(it), i, n['id'], '(아이템을 내준다)' if it in tk else ''), ko(o['text']), opt['src'], o.get('requires'), [e['flag'] for e in o.get('effects', []) if e['type'] == 'set_flag'], ref='option:%s/%s/%d' % (i, n['id'], k), extra=dict(item=it, consumed=it in tk))
    add('code:epilogue', '결말', None, None, '깃발 `world_sun_set` 또는 `world_endless`이(가) 서고 대화·전투·이어질 장면이 모두 끝나면', '에필로그 묶음 %d개에서 조건에 맞는 장면을 차례로 보여 준다' % len(db.epilogue.data['stages']), 'scripts/rules/epilogue.gd:9', ['world_sun_set|world_endless'], [])
    c.events = E
    return E


def write(c, E):
    F = DIR['event']
    L = lambda k, i, t=None: c.link(k, i, F, t)
    c.wj(F + '/events.json', E)
    c.wc(F + '/events.csv', ['id', 'type', 'map', 'place', 'trigger', 'condition', 'content', 'sets', 'clears', 'gives', 'once', 'next', 'sim', 'status', 'source'], [[e['id'], e['type'], e['map'] or '', e['place'] or '', e['trigger'], e['cond'], e['content'], ' '.join(e['sets']), ' '.join(e['clears']), ' '.join(e['gives']), e['once'] or '', ' | '.join('%s>%s' % (n['flag'], n['ref']) for n in e['next']), ' '.join(e['sim']), e['status'], e['src']] for e in E])
    c.wc(F + '/event_links.csv', ['from_event', 'flag', 'to', 'how', 'negated'], [[e['id'], n['flag'], n['ref'], n['how'], n['neg']] for e in E for n in e['next']])

    def nx(e):
        g = collections.OrderedDict()
        for n in e['next']:
            g.setdefault(n['flag'], []).append(n)
        return '<br>'.join('%s → %s%s' % (L('flag', f) if ':' not in f else '`%s`' % f, '; '.join('%s%s' % (c.ref_ko(n['ref'], F), '(막힘)' if n['neg'] else '') for n in v[:4]), ' 등 %d곳' % len(v) if len(v) > 4 else '') for f, v in g.items())

    def pl(e):
        if not e['place'] or not e['map']:
            return ''
        return next((p['label'] for p in c.maps[e['map']]['places'] if p['id'] == e['place']), e['place'])
    GR = [('auto_dialogues', '저절로 열리는 대화와 장면', lambda t: '대화' in t or t.startswith('이어지는') or t.startswith('긴 휴식')), ('examines', '살펴보기', lambda t: t == '살펴보기'), ('devices', '장치·압력판·지름길·함정', lambda t: t in ('장치·부수면 생기는 일', '압력판', '지름길 열기', '함정')),
          ('combat', '전투·죽음·물러남', lambda t: t in ('전투 구역', '버티기 전투', '적이 물러남', '이름 있는 인물의 죽음', '전투 중 동료의 약속')), ('world_changes', '맵 변화·종·낙인·결말', lambda t: t in ('맵 변화', '화면 변화(그림만)', '출입 제한 구역 침입', '일곱 번의 종', '낙인의 힘을 얻음', '결말')), ('item_events', '아이템을 지녀야 열리는 일', lambda t: t.startswith('아이템'))]
    cnt = []
    for f, t, ok in GR:
        S = [e for e in E if ok(e['type'])]
        cnt.append((f, t, len(S)))
        o = ['# ' + t, '', '%d개. 원본 JSON: [events.json](events.json)' % len(S), '']
        ms = [m for _, l in b_map.ACT for m in l] + [None]
        for m in ms:
            Q = [e for e in S if e['map'] == m]
            if not Q:
                continue
            o += ['## ' + (c.db.map_name(m) if m else '맵을 가리지 않음'), '']
            if f == 'combat':
                for e in Q:
                    if e['type'] != '전투 구역':
                        continue
                    b = ['- 시작: ' + e['trigger'] + (' · 등장 조건 ' + ' / '.join(e['extra']['conditions']) if e['extra']['conditions'] else ''), '- 내용: ' + e['content']]
                    if e['extra']['boss']:
                        b.append('- 단계가 바뀌는 적: ' + ', '.join(sorted(set(e['extra']['boss']))))
                    if e['sets']:
                        b.append('- 결과 깃발: ' + ', '.join(L('flag', x) if ':' not in x else '`%s`' % x for x in e['sets']))
                    if e['clears']:
                        b.append('- 꺼지는 깃발: ' + ', '.join('`%s`' % x for x in e['clears']))
                    b.append('- 시뮬레이션에서 실제로 싸움: ' + (', '.join(e['sim']) or '없음'))
                    if e['next']:
                        b.append('- 뒤따르는 것: ' + nx(e).replace('<br>', '; '))
                    o += ['### %s — %s' % (c.db.map_name(m) if m else '', pl(e)), '', '`%s` · `%s`' % (e['id'], e['src']), ''] + b + ['']
                Q = [e for e in Q if e['type'] != '전투 구역']
                if not Q:
                    continue
            o.append(table(['종류', '트리거', '조건', '내용', '결과', '뒤따르는 것', '원본'], [[e['type'], (L('dlg', e['extra']['dialogue']) + ': ' if 'dialogue' in e['extra'] else '') + e['trigger'], e['cond'], e['content'], ', '.join(['켜짐 `%s`' % x for x in e['sets']] + ['꺼짐 `%s`' % x for x in e['clears']] + ['얻음 ' + L('item', x) for x in e['gives']]), nx(e), '`%s`' % e['src']] for e in Q]))
        c.w('%s/%s.md' % (F, f), '\n'.join(o))
    # 컷신은 장면마다
    o = ['# 컷신', '', '%d개. 한 번 보면 `cut_<id>` 깃발이 서서 다시 나오지 않는다. 화면 움직임은 줄이고 글과 순서를 실었다.' % len(c.db.kind['cutscene']), '']
    for e in E:
        if e['type'] != '컷신':
            continue
        o += ['## ' + e['id'][9:], '', '%s · %s · `%s`' % (L('map', e['map']), e['trigger'], e['src']), '']
        if e['cond']:
            o += ['조건: ' + e['cond'], '']
        for s in e['extra']['steps']:
            if s.get('title'):
                o.append('- 제목: **%s**%s' % (ko(s['title']), ' — ' + ko(s['sub']) if s.get('sub') else ''))
            if s.get('text'):
                o.append('- 글: ' + ko(s['text']))
            if s.get('sfx'):
                o.append('- 소리: `%s`' % s['sfx'])
        if e['next']:
            o += ['', '뒤따르는 것: ' + nx(e).replace('<br>', '; ')]
        o.append('')
    c.w(F + '/cutscenes.md', '\n'.join(o))
    # 에필로그
    o = ['# 에필로그', '', '결말 깃발이 서면 묶음 차례대로, 묶음마다 위에서부터 처음 맞는 한 장을 보여 준다(고르기 all이면 맞는 것 전부, 최대 수까지).', '', '실행 코드: `scripts/rules/epilogue.gd` · 원본 `%s`' % c.db.epilogue.path, '']
    for st in c.db.epilogue.data['stages']:
        o += ['## %s%s' % (st['id'], ' — ' + c.pname(st['who']) if st.get('who') in c.people else ''), '', ('묶음 조건: %s · ' % qcond_ko(st['when']) if st.get('when') else '') + ('고르기 %s 최대 %s' % (st.get('pick'), st.get('max')) if st.get('pick') else '처음 맞는 한 장'), '']
        o.append(table(['장면', '조건', '원문', '배경'], [['`%s`' % s['id'], qcond_ko(s['when']) if s.get('when') else '앞의 것이 모두 안 맞으면', ko(s['text']), ' '.join(str(s[k]) for k in ('land', 'sky') if s.get(k))] for s in st['slides']]))
        if st.get('fallen'):
            o += ['동료가 쓰러진 채 끝나면: ' + ko(st['fallen'].get('text', st['fallen']) if isinstance(st['fallen'], dict) else st['fallen']), '']
    c.w(F + '/epilogue.md', '\n'.join(o))
    T = collections.Counter(e['type'] for e in E)
    o = ['# 이벤트 데이터베이스', '', '이벤트 %d개. 사람에게 말을 걸어 여는 대화는 빼고, 맵 진입·접근·살펴보기·장치·전투·시간에 걸린 일을 모았다.' % len(E), '', '파일: [events.json](events.json) · [events.csv](events.csv) · [event_links.csv](event_links.csv)(이벤트 → 깃발 → 바뀌는 것)', '',
         table(['문서', '내용', '수'], [['[%s](%s.md)' % (t, f), '', n] for f, t, n in cnt] + [['[컷신](cutscenes.md)', '', T['컷신']], ['[에필로그](epilogue.md)', '', sum(len(s['slides']) for s in c.db.epilogue.data['stages'])]]), '## 종류별 수', '', table(['종류', '수', '뒤따르는 것이 있는 수'], [[k, v, sum(1 for e in E if e['type'] == k and e['next'])] for k, v in T.most_common()])]
    c.w(F + '/README.md', '\n'.join(o))


if __name__ == '__main__':
    import b_dialogue, b_item
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c)
    E = build(c)
    write(c, E)
    print(len(E), collections.Counter(e['type'] for e in E))
