"""10_World_State_and_Flags — 깃발마다 켜는 곳 → 바뀌는 콘텐츠"""
from ctx import *
import rel
import b_dialogue


def cat(c, f, ps):
    if f.startswith('zone_cleared:'):
        return '구역 정리'
    if f.startswith('goal:'):
        return '배경 목표'
    if f.startswith('map:'):
        return '맵 방문'
    if re.match(r'(dead|spared)_', f):
        return '인물의 생사'
    if f.startswith('seen_'):
        return '한 번 열린 대화'
    if f.startswith('cut_'):
        return '본 컷신'
    if re.match(r'bell_\d', f):
        return '종'
    if any(p.get('tag') for p in c.g.prod.get(f, [])):
        return '대화 태그(살펴보기·자동 판정·주문)'
    return '이야기 깃발'


def build(c):
    out = []
    names = sorted({f for f in set(c.g.prod) | set(c.g.cons) if ':' not in f and not f.endswith('_in_party')} | {f for f in set(c.g.prod) | set(c.g.cons) if f.split(':')[0] in ('zone_cleared', 'goal')})
    for f in names:
        allp = [p for p in c.g.prod.get(f, [])]
        ps = rel.prods(c, f)
        clr = [dict(ref=p['ref'], how=p['how'], at=p['at']) for p in allp if p['op'] == 'clear']
        us = c.uses(f)
        eng = f.startswith(('seen_', 'cut_'))
        dev_only = bool(allp) and not ps
        st = S_UNUSED if dev_only else S_DONE if ps and (us or eng) else '켜지지만 읽는 곳 없음' if ps else '읽지만 켜는 곳 없음'
        out.append(dict(id=f, category=cat(c, f, ps), producers=[dict(p, md='') for p in ps], clears=clr, uses=[dict(ref=u['ref'], how=u['how'], neg=u['neg'], at=u['at']) for u in us], sim=rel.sim_of(c, f), status=st, engine_once=eng))
    c.flags = {r['id']: r for r in out}
    return out


def chain(c, f, depth=2):
    """깃발 → 바꾸는 것 → 그것이 다시 켜는 깃발"""
    G = ['flowchart LR', '  classDef flag fill:#fdf0d0,stroke:#a07a20,color:#111;', '  classDef src fill:#eef1f6,stroke:#66728a,color:#111;', '  classDef neg fill:#f3d6d2,stroke:#a03a30,color:#111;']
    lab = b_dialogue.lab
    n = [0]
    ids = {}

    def node(k, t, cls):
        if k not in ids:
            n[0] += 1
            ids[k] = 'x%d' % n[0]
            G.append('  %s["%s"]%s' % (ids[k], t, ':::' + cls if cls else ''))
        return ids[k]
    plain = lambda ref: lab(re.sub(r'\[([^\]]*)\]\([^)]*\)', r'\1', c.ref_ko(ref)), 40)
    a = node('f:' + f, lab(f, 40), 'flag')
    for p in c.flags[f]['producers'][:5]:
        G.append('  %s --> %s' % (node(p['ref'], plain(p['ref']), 'src'), a))
    seen = {f}
    lv = [f]
    for d in range(depth):
        nx = []
        for q in lv:
            us = c.flags[q]['uses'] if q in c.flags else []
            done = set()
            for u in us[:12 if d == 0 else 5]:
                if u['ref'] in done:
                    continue
                done.add(u['ref'])
                b = node(u['ref'], plain(u['ref']), 'neg' if u['neg'] else '')
                G.append('  %s %s %s' % (ids['f:' + q], '-. "막음" .->' if u['neg'] else '-->', b))
                if d + 1 < depth and not u['neg']:
                    gen = [x for x in c.flag_by_ref.get(u['ref'], []) if x not in seen and c.flags.get(x, {}).get('uses')]
                    for x in gen[:3]:
                        seen.add(x)
                        nx.append(x)
                        G.append('  %s ==> %s' % (b, node('f:' + x, lab(x, 40), 'flag')))
            if len(us) > (12 if d == 0 else 5):
                G.append('  %s --> %s' % (ids['f:' + q], node('more:' + q, '그 밖의 %d곳' % (len(us) - (12 if d == 0 else 5)), '')))
        lv = nx
    return '\n'.join(G)


KEY = [('1막 갈림길', ['act1_refugees_saved', 'act1_refugees_given', 'act1_odric_blackmailed', 'goblins_resettled', 'goblins_sold', 'goblins_scattered', 'goblins_slain', 'ashcloak_truce', 'ashcloak_fled', 'ashcloak_slain']),
       ('2막 갈림길', ['act2_started', 'house_kept_freed', 'house_protected', 'house_seized', 'seventh_anchor_cut', 'seventh_anchor_kept', 'olune_released', 'olune_given_to_king', 'bruna_goddess_released', 'bruna_mantle_taken', 'bruna_voice_embraced', 'vesperon_heard_out', 'vesperon_defied', 'vesperon_bargained', 'mark_spread_1', 'mark_refused_1', 'mark_spread_2', 'mark_refused_2', 'mark_spread_3', 'mark_refused_3']),
       ('3막 갈림길', ['act3_started', 'gate_open', 'act3_with_ashcloak', 'act3_with_house', 'act3_alone', 'anchors_given', 'anchors_left', 'isern_reversed_calc', 'isern_took_heir', 'act3_vesperon_yielded', 'act3_vesperon_fell', 'act3_walked_away']),
       ('결말', ['act3_sun_set_free', 'act3_vesperon_caught_sun', 'act3_player_caught_sun', 'player_kept_endings', 'player_erased_endings', 'act3_rite_rewritten', 'act3_gnomon_shattered', 'world_sun_set', 'world_endless'])]


def write(c, recs):
    F = DIR['flag']
    c.flag_by_ref = collections.defaultdict(list)
    for r in recs:
        for p in r['producers']:
            c.flag_by_ref[p['ref']].append(r['id'])
            if p['ref'].startswith('option:') or p['ref'].startswith('node:'):
                c.flag_by_ref['dialogue:' + p['ref'].split(':')[1].split('/')[0]].append(r['id'])
    L = lambda k, i, t=None: c.link(k, i, F, t)
    c.wj(F + '/flags.json', [dict(r, producers=[{k: v for k, v in p.items() if k != 'md'} for p in r['producers']]) for r in recs])
    c.wc(F + '/flags.csv', ['flag', 'category', 'status', 'producers', 'clears', 'uses', 'blocks', 'sim'], [[r['id'], r['category'], r['status'], ' | '.join(p['ref'] for p in r['producers']), ' | '.join(p['ref'] for p in r['clears']), ' | '.join(u['ref'] for u in r['uses'] if not u['neg']), ' | '.join(u['ref'] for u in r['uses'] if u['neg']), ' '.join(r['sim'])] for r in recs])
    by = collections.defaultdict(list)
    for r in recs:
        if ':' in r['id']:
            by['x'].append(r)
        else:
            by[flag_file(r['id'])].append(r)
    for g, S in by.items():
        o = ['# 깃발 — %s' % (g.upper() if g != 'x' else '구역 정리·배경 목표'), '', '%d개' % len(S), '']
        for r in S:
            o += ['## ' + r['id'], '', '%s · **%s**%s' % (r['category'], r['status'], ' · 시뮬레이션에서 켜짐: ' + ', '.join(r['sim']) if r['sim'] else ' · 시뮬레이션에서 켜지지 않음'), '']
            o += ['- 켬: ' + rel.prod_md(c, p, F) + ' · `%s`' % p['at'] for p in r['producers']] or ['- 켜는 곳 없음']
            o += ['- 끔: %s (%s) · `%s`' % (c.ref_ko(p['ref'], F), p['how'], p['at']) for p in r['clears']]
            o += ['- 바꿈: ' + rel.use_md(c, u, F) for u in r['uses']] or ['- 바꾸는 것 없음' + ('(한 번만 열리게 하는 엔진 표시)' if r['engine_once'] else '')]
            o.append('')
        c.w('%s/flags_%s.md' % (F, g), '\n'.join(o))
    o = ['# 큰 갈림길의 세계 변화 추적', '', '이야기를 크게 가르는 깃발이 무엇에서 켜지고, 무엇을 바꾸고, 그것이 또 무엇을 켜는지 두 단계까지 그렸다. 빨강과 「막음」은 그 깃발이 켜지면 닫히는 콘텐츠다. 전체 목록은 깃발 문서에 있다.', '']
    miss = []
    for t, fs in KEY:
        o += ['## ' + t, '']
        for f in fs:
            if f not in c.flags:
                miss.append(f)
                continue
            r = c.flags[f]
            o += ['### ' + f, '', '%s · 켜는 곳 %d · 바꾸는 곳 %d · 막는 곳 %d' % (L('flag', f, '깃발 문서'), len(r['producers']), sum(not u['neg'] for u in r['uses']), sum(u['neg'] for u in r['uses'])), '', '```mermaid', chain(c, f), '```', '']
    c.w(F + '/key_flag_chains.md', '\n'.join(o))
    c.key_missing = miss
    # 큰 영향 순
    top = sorted(recs, key=lambda r: -len(r['uses']))[:60]
    ST = collections.Counter(r['status'] for r in recs)
    CT = collections.Counter(r['category'] for r in recs)
    o = ['# 월드 상태와 깃발', '', '깃발과 대화 태그 %d개. 게임에는 변수 이름이 아니라 켜짐·꺼짐 깃발이 세계 상태를 정한다. 깃발은 `world.flags`, 살펴보기·자동 판정이 켜는 것은 `world.dialogue_tags`에 있고, 대화 조건은 둘을 가리지 않고 읽는다.' % len(recs), '',
         '파일: [flags.json](flags.json) · [flags.csv](flags.csv) · [큰 갈림길의 변화 추적](key_flag_chains.md)', '', '깃발 문서: ' + ' · '.join('[%s](flags_%s.md)' % (g.upper() if g != 'x' else '구역 정리·배경 목표', g) for g in sorted(by)), '', table(['상태', '수'], ST.most_common()), table(['종류', '수'], CT.most_common()),
         '## 깃발이 아닌 상태', '', '- 파티 구성: `<이름>_in_party` 조건으로 읽는다.', '- 소지품: `item:<id>` 조건.', '- 공동체 평판(−3~3)·동료가 본 표식·인물의 기억·수배: `scripts/rules/deeds.gd`, 대화 조건 `kin:` `shunned:` `regard:` `knows:` `wanted:`.', '- 시간: 일곱 번의 종(`bell_1`~`bell_7`). 휴식은 시간을 흘리지 않는다.', '- 맵마다의 상태(죽은 적, 연 상자, 함정): `world.map_states`에 저장된다(`scripts/rules/travel.gd:18`).', '- 상점의 재고·금화·태도: `shop_stock`, `shop_gold`, `shop_attitude`.', '',
         '## 가장 많은 것을 바꾸는 깃발', '', table(['깃발', '종류', '켜는 곳', '바꾸는 곳', '막는 곳', '시뮬레이션'], [[L('flag', r['id']) if ':' not in r['id'] else '`%s`' % r['id'], r['category'], len(r['producers']), sum(not u['neg'] for u in r['uses']), sum(u['neg'] for u in r['uses']), len(r['sim'])] for r in top]),
         '## 켜지지만 읽는 곳이 없는 깃발', '', '실제 오류는 아니다. 뒤 콘텐츠가 이어지지 않았거나 기록용일 수 있다.', '', ', '.join(L('flag', r['id']) if ':' not in r['id'] else '`%s`' % r['id'] for r in recs if r['status'] == '켜지지만 읽는 곳 없음'), '', '## 읽지만 켜는 곳이 없는 깃발', '', ', '.join('`%s`' % r['id'] for r in recs if r['status'] == '읽지만 켜는 곳 없음') or '없음', '']
    c.w(F + '/README.md', '\n'.join(o))


if __name__ == '__main__':
    import b_item, b_map, b_event
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c); b_event.build(c)
    R0 = build(c)
    write(c, R0)
    print(len(R0), collections.Counter(r['status'] for r in R0), c.key_missing)
    print([r['id'] for r in R0 if r['status'] == '읽지만 켜는 곳 없음'])
    print([r['id'] for r in R0 if r['status'] == '켜지지만 읽는 곳 없음'])
