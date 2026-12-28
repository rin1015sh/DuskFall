"""12_Issues_and_Validation — 오류·누락 감사. 자동 검사(매번 다시 돈다)와 손으로 확인한 항목을 함께 적는다."""
from ctx import *
import again, rel

CL = {'A': '확실한 오류', 'B': '콘텐츠 연결 누락', 'C': '분기 설계상 문제', 'D': '구현 여부 확인 필요', 'E': '의도된 설계일 가능성'}


def line(path, pat, n=1):
    k = 0
    for i, l in enumerate(open(os.path.join(ROOT, path), encoding='utf-8'), 1):
        if pat in l:
            k += 1
            if k == n:
                return '%s:%d' % (path, i)
    return path


def auto(c):
    """기계 검사: [(이름, 검사한 수, 걸린 것 목록, 방법)]"""
    db = c.db
    R = []
    N = {i: {n['id'] for n in d['nodes']} for i, d in db.dlg.items()}
    tot, bad = 0, []
    for i, d in db.dlg.items():
        for t in [d['start']] + [s['node'] for s in d.get('starts', [])]:
            tot += 1
            if t not in N[i]:
                bad.append('%s 시작 %s' % (i, t))
        for n in d['nodes']:
            for k, o in enumerate(n.get('options', [])):
                for t in ('goto', 'success', 'fail'):
                    if o.get(t):
                        tot += 1
                        if o[t] not in N[i]:
                            bad.append('%s/%s/%d → %s' % (i, n['id'], k, o[t]))
    R.append(('존재하지 않는 대화 노드 참조', tot, bad, '모든 goto·success·fail·start를 노드 목록과 대조'))
    ids = [(i, n['id']) for i, d in db.dlg.items() for n in d['nodes']]
    R.append(('겹치는 노드 id', len(ids), [str(k) for k, v in collections.Counter(ids).items() if v > 1], '대화 안에서 id가 두 번 나오는지'))
    ex = [(k, x) for k, L in c.exec.items() for x in L]
    R.append(('엔진에서 선택지 실행 실패', len(ex), ['%s/%s/%d' % k for k, x in ex if not x['ok']], '모든 선택지를 dialogue.gd로 실행(판정은 20과 1 두 번)'))
    u = ['%s/%s 선택지 %d' % (i, n['id'], o['i'] + 1) for i, r in c.dialogues.items() for n in r['nodes'] for o in n['options'] if o['status'] == S_UNUSED] + ['%s/%s(노드)' % (i, n['id']) for i, r in c.dialogues.items() for n in r['nodes'] if n['status'] == S_UNUSED]
    R.append(('도달할 수 없는 노드와 선택지', sum(r['stats']['nodes'] + r['stats']['options'] for r in c.dialogues.values()), u, '대화 안의 조건을 함께 들고 모든 길을 따라감'))
    R.append(('여는 곳이 없는 대화', len(c.dialogues), [i for i, r in c.dialogues.items() if not r['triggers'] or i not in c.r.dlg], '배치·구역·깃발·휴식·코드 트리거를 모두 모음'))
    q = ['%s 단계 %s' % (r['id'], s) for r in c.quests.values() for s in r['broken_steps']]
    R.append(('채울 수 없는 퀘스트 단계', sum(len(r['steps']) for r in c.quests.values()), q, '단계 조건의 깃발·구역을 켜는 곳이 있는지'))
    R.append(('끝낼 수 없는 퀘스트', len(c.quests), [r['id'] for r in c.quests.values() if not any(s['completes'] and s['status'] == S_DONE for s in r['steps'])], '채울 수 있는 완료 단계가 하나도 없는지'))
    mis = []
    n = 0
    for m, d in db.map.items():
        for t in d.get('transitions', []):
            n += 1
            T = db.map.get(t['to'])
            if not T or t['spawn'] != 'return' and '"%s"' % t['spawn'] not in json.dumps(T):
                mis.append('%s → %s/%s' % (m, t['to'], t['spawn']))
        ob = {o['id'] for o in d.get('objects', [])}
        sp = {s['id'] for s in d['spawns']}
        zs = {z['id'] for z in d.get('zones', [])}
        for f in d.get('flag_effects', []):
            for e in f['effects']:
                n += 1
                if e.get('object') and e['object'] not in ob or e.get('spawn') and e['spawn'] not in sp:
                    mis.append('%s flag_effects %s' % (m, f['flag']))
        for k in ('zone_rewards', 'holds', 'escapes', 'allies', 'private_zones'):
            for x in d.get(k, []):
                n += 1
                if x['zone'] not in zs:
                    mis.append('%s %s %s' % (m, k, x['zone']))
        for s in d['spawns']:
            for k, kind in (('monster', 'monster'),):
                if s.get(k):
                    n += 1
                    if s[k] not in db.kind[kind]:
                        mis.append('%s/%s 몬스터 %s' % (m, s['id'], s[k]))
            if s.get('dialogue'):
                n += 1
                if s['dialogue'] not in db.dlg:
                    mis.append('%s/%s 대화 %s' % (m, s['id'], s['dialogue']))
    for i, e in db.kind['encounter'].items():
        d = db.map[e['map']]
        sp = {s['id'] for s in d['spawns']}
        n += 1
        if e['zone'] not in {z['id'] for z in d['zones']} or any(w.get(k) and w[k] not in sp for w in e.get('waves', []) for k in ('caller', 'present')) or any(s['on'] not in sp for s in e.get('spoils', [])):
            mis.append('조우 ' + i)
    R.append(('잘못된 맵·인물·물체·구역 참조', n, mis, '이동 도착 자리, 맵 변화 대상, 구역, 조우 소환자, 배치 몬스터·대화'))
    con, n = [], 0
    for ref, req in [('%s/%s' % (m, s['id']), s.get('when')) for m, d in db.map.items() for s in d['spawns'] + d.get('figures', [])] + [('%s/%s/%d' % (i, x['id'], o['i']), o['requires']) for i, r in c.dialogues.items() for x in r['nodes'] for o in x['options']]:
        n += 1
        A = atoms(req)
        P = {a for neg, al in A if not neg and len(al) == 1 for a in al}
        Q = {a for neg, al in A if neg for a in al}
        if P & Q or any(not neg and len(al) > 1 and set(al) <= Q for neg, al in A):
            con.append(ref)
    R.append(('스스로 어긋나는 조건', n, con, '같은 조건 안에서 켜짐과 꺼짐을 함께 요구하는지'))
    no = sorted({a[5:] for f, L in c.g.cons.items() for a in [f] if f.startswith('item:') and not db.item(f[5:].split('*')[0])})
    lk = ['%s/%s 열쇠 %s' % (m, o['id'], o['lock']['key']) for m, r in c.maps.items() for o in r['objects'] if o.get('lock') and o['lock'].get('key') and not db.item(o['lock']['key'])]
    gv = ['%s/%s 아이템 %s' % (i, n_['id'], e['item']) for i, r in c.dialogues.items() for n_ in r['nodes'] for e in n_['effects'] + [x for o in n_['options'] for x in o['effects']] if e['type'] in ('give_item', 'take_item') and e['item'] != 'gold' and not db.item(e['item'])]
    R.append(('정의되지 않은 아이템 참조', len(c.items), no + lk + gv + ['배경 %s 장비 %s' % (i, q) for i, b in db.kind['background'].items() for q in b.get('equipment', []) if not db.item(q)], '조건·열쇠·대화 보상·배경 장비의 아이템 id를 아이템 데이터와 대조'))
    ns = [(i, [m + '/' + s['id'] for m, s in p['spawns'] if not s.get('story_id') and m not in DEV_MAPS]) for i, p in c.people.items() if not p['group'] and i not in COMPANIONS and len({m for m, s in p['spawns'] if m not in DEV_MAPS}) > 1 and any(not s.get('story_id') for m, s in p['spawns'] if m not in DEV_MAPS)]
    R.append(('여러 맵에 나오는데 죽음이 기록되지 않는 인물', sum(1 for p in c.people.values() if len({m for m, s in p['spawns']}) > 1), ['%s(%s)' % (i, ', '.join(L)) for i, L in ns], 'story_id가 없으면 dead_ 깃발이 켜지지 않는다'))
    rp = [x for x in again.repeats(c) if not (x['dialogue'], x['node']) == ('sw_ain', 'iren')]
    # 엔진은 선택지 보상도 상대마다 한 번만 준다(2026-12-26 dialogue.gd choose). 물건을 내주는 거래만 되풀이된다
    fx = lambda x: next(n_ for n_ in c.dialogues[x['dialogue']]['nodes'] if n_['id'] == x['node'])['options'][x['option']]['effects']
    rp = [x for x in rp if any(e['type'] == 'take_item' for e in fx(x))]
    c.repeats = rp
    R.append(('보상을 되풀이해 받는 선택지', sum(1 for r in c.dialogues.values() for n_ in r['nodes'] for o in n_['options'] if any(e['type'] in ('xp', 'give_item') for e in o['effects'])), ['%s/%s 선택지 %d(%s)' % (x['dialogue'], x['node'], x['option'] + 1, ', '.join(x['rewards'])) for x in rp], '보상을 받은 상태로 대화를 다시 열어 같은 선택지에 닿는지. 엔진이 한 번만 주는 보상은 뺀다'))
    cl = [x for x in again.clashes(c) if x['first'] not in ('world_sun_set', 'world_endless')]
    R.append(('배타여야 할 결과가 함께 켜짐', len(again.GROUPS), ['%s 뒤에 %s(%s)' % (x['first'], x['then'], x['via']) for x in cl], '큰 갈림길 %d묶음에서 한 결과를 낸 뒤 다른 결과에 닿는지' % len(again.GROUPS)))
    neg = []
    n = 0
    for f in glob.glob(ROOT + '/data/**/*.json', recursive=True):
        for m_ in re.finditer(r'"!([a-z0-9_]+\|[a-z0-9_|]+)"', open(f, encoding='utf-8').read()):
            n += 1
            neg.append((os.path.relpath(f, ROOT), m_.group(1)))
    R.append(('`!a|b` 조건(엔진은 「둘 다 꺼짐」으로 읽는다)', n, ['%s `!%s`' % x for x in neg if 'spared_fenel' in x[1] or 'lm_market_freed' in x[1]], '나온 곳을 모두 찾아 앞뒤 내용과 대조. 여기 적은 것은 뜻이 어긋난 것만이다'))
    ms = []
    n = 0
    for f in glob.glob(ROOT + '/data/**/*.json', recursive=True):
        for p in set(re.findall(r'res://[^"\s#]+', open(f, encoding='utf-8').read())):
            n += 1
            if not os.path.exists(ROOT + '/' + p[6:]):
                ms.append(p)
    R.append(('없는 리소스 경로', n, sorted(set(ms)), '데이터 JSON의 res:// 경로가 파일로 있는지'))
    rc = []
    for i, x in db.kind['recipe'].items():
        no_ = [q for q in x['needs'] if q in c.items_by and not c.items_by[q]['sources'] and not c.items_by[q].get('shop_pool')]
        if no_:
            rc.append('%s ← %s' % (db.item_name(i), ', '.join(db.item_name(q) for q in no_)))
    R.append(('재료를 얻을 곳이 없는 연금술', len(db.kind['recipe']), rc, '재료마다 전리품(실제로 굴린 결과)·상점·상자·대화 보상을 확인'))
    import b_combat
    gl = sorted({g for b in db.kind['background'].values() for g in b['inspiration_goals']})
    R.append(('이룰 곳이 없는 배경 영감 목표', len(gl), [g for g in gl if not c.g.prod.get('goal:' + g) and not b_combat.goal_in_code(g)], '살펴보기 goal, 대화 inspiration_goal, 코드의 Goals.complete를 확인'))
    al = ['%s: %s' % (r['id'], ', '.join(c.pname(n_) for n_ in need)) for r, need in one_person(c)]
    R.append(('한 사람이 죽으면 끝낼 길이 없고 실패 단계도 없는 퀘스트', len(c.quests), al, '완료 단계를 켜는 모든 곳에 같은 인물이 필요한지'))
    return R


def one_person(c):
    out = []
    for r in c.quests.values():
        need = None
        for s in r['steps']:
            if s['completes'] or s['fails']:
                for x in s['flags']:
                    for p in x['producers']:
                        st = set(p['npcs']) if p['kind'] in ('node', 'option') and not x['flag'].startswith('dead_') else set()
                        if p['kind'] in ('node', 'option') and {t['type'] for t in c.dialogues[p['dialogue']]['triggers']} & {'on_enter', 'on_flags', 'on_long_rest', 'on_spot'}:
                            st = set()
                        need = st if need is None else need & st
        need = {n for n in need or () if c.people[n]['kind'] == 'npc' and c.people[n]['spawns'] and n not in COMPANIONS}
        if need:
            out.append((r, need))
    return out


def hand(c):
    """확인한 문제 항목"""
    db = c.db
    I = []

    def add(cl, title, what, where, evidence, effect, verify, refs=(), fixed=''):
        I.append(dict(id='', fixed=fixed, cls=cl, class_ko=CL[cl], title=title, what=what, where=where, evidence=evidence, effect=effect, how=verify, refs=list(refs)))
    Q = 'data/content/quests.json'
    add('A', '사당의 무덤: 브루나와 싸워 이겨도 퀘스트가 끝나지 않음', '단계 `laid`는 `zone_cleared: shrine`을 기다린다. 잿개울 골짜기의 `zone_rewards`에 `shrine`이 없어 이 기록이 켜지지 않는다.', [db.where[('quest', 'shrine_graves')], line('data/content/quests.json', '"id": "laid"')],
        '구역 정리 기록은 `zone_rewards`에 적힌 구역만 남긴다(`scripts/rules/exploration.gd:560`~584). 노래를 함께 부른 길(`bruna_song_sung`)만 완료된다.', '싸우는 길을 고르면 일지에 끝없이 진행 중으로 남는다.', '정적 분석. 엔진 코드로 조건 확인', ['quest:shrine_graves', 'map:ashbrook_vale'], fixed='단계 `laid`가 무덤을 다시 눕힌 기록 `bruna_graves_laid`에서 끝난다. 예전에 함께 막고 브루나가 합류한 저장 파일도 닫힌다.')
    add('A', '하루를 닫는 노래: 대사제 브루나와 싸운 결말이 기록되지 않음', '단계 `end_hp_fought`는 `zone_cleared: gn_floor4`를 기다리는데 해시계탑의 `zone_rewards`에 그 구역이 없다.', [db.where[('quest', 'cq_bruna')], line(Q, 'end_hp_fought')], '위와 같은 까닭이다. 브루나 퀘스트의 다른 완료 단계는 정상이다.', '4층에서 대사제 브루나를 쓰러뜨린 길에서 퀘스트가 끝나지 않는다.', '정적 분석', ['quest:cq_bruna', 'map:gnomon'], fixed='단계 `end_hp_fought`가 대사제 브루나의 죽음 깃발 `dead_bruna_foe`를 본다.')
    add('A', '하루장터 사람들이 해방 뒤에 사라짐', '하루장터 사람 네 무리의 등장 조건 `!lm_uprising|lm_market_freed`를 엔진은 「봉기도 해방도 없을 때」로 읽는다. 해방 뒤를 위해 써 둔 대사 `freed`가 `lm_folk_0`~`lm_folk_3`에 있는 것으로 보아, 뜻은 「봉기 전이거나 해방 뒤」로 보인다.', [line('data/maps/lent_market.json', 'lm_market_freed|!lm_uprising', k) for k in (1, 2, 3, 4)],
        '`!`는 `|` 전체에 걸린다(`scripts/rules/dialogue.gd` requires_met). 그래서 `lm_market_freed`가 켜지면 네 무리가 모두 사라진다.', '장터를 해방해도 고마워하는 사람들의 대사 네 벌을 볼 수 없다.', '정적 분석(도달할 수 없는 노드 4개). 엔진의 조건 함수로 확인', ['dialogue:lm_folk_0', 'dialogue:lm_folk_1', 'dialogue:lm_folk_2', 'dialogue:lm_folk_3', 'map:lent_market'], fixed='조건 문법에 `a|!b`(a가 있거나 b가 없거나)를 더하고 네 사람의 조건을 `lm_market_freed|!lm_uprising`으로 바꿨다.')
    add('A', '페넬: 살려 준 뒤의 대사를 볼 수 없음', '페넬의 등장 조건 `!dead_fenel|spared_fenel`이 같은 까닭으로 「죽지도 살려 주지도 않았을 때」가 된다. 비살상으로 쓰러뜨려 `spared_fenel`이 켜지면 페넬이 나오지 않는다.', [line('data/maps/calledan.json', 'spared_fenel|!dead_fenel'), line('data/maps/lightless_gaol.json', 'spared_fenel|!dead_fenel'), line('data/dialogues/fenel_note.json', 'spared_fenel|!dead_fenel')],
        '그래서 `fenel_last/greet` 1번 선택지와 `spared` 노드는 조건이 채워질 수 없다.', '페넬을 살려 준 플레이어는 칼레단의 마지막 만남과 옥의 만남, 쪽지를 모두 놓친다.', '정적 분석(도달할 수 없는 노드·선택지)', ['dialogue:fenel_last', 'dialogue:fenel_note', 'npc:fenel'], fixed='조건을 `spared_fenel|!dead_fenel`로 바꾸고, 살려 준 기록이 남도록 호박 평원의 페넬에 `story_id`를 달았다.')
    add('A', '약탈자 상자의 열쇠가 없음', '무너진 초소의 절벽 위 상자 `raider_chest`는 열쇠 `raider_key`를 요구하지만 그런 아이템은 정의되지 않았고 누구도 지니지 않는다. 벽의 글은 「절벽 위 큰 놈은 열쇠를 목에 건다」고 알려 준다.', ['scripts/rules/save_migrate.gd'], '아이템 데이터 전체와 오우거 두 마리의 실제 소지품(`13_Raw_Data/engine/loot_rolled.json`)에 열쇠가 없다.', '단서를 따라가도 열쇠를 못 얻는다. DC 20 자물쇠 따기나 부수기로만 열 수 있다.', '정적 분석 + 엔진에서 만든 소지품 확인', [], fixed='처음에는 열쇠 아이템을 만들어 고쳤다. 뒤에 맵 `fallen_watch`(무너진 초소)를 게임에서 통째로 빼면서 상자와 열쇠도 함께 없어졌다.')
    add('A', '가마 부부가 주는 냄비가 정의되지 않은 아이템', '`kiln_couple`의 노드 `eaten`이 `stew_pot`을 준다. 이 id는 아이템 데이터에 없다.', [line('data/dialogues/kiln_couple.json', '"item": "gruel"')], '엔진에서 그 선택지를 실행하면 소지품에 `stew_pot` 1개가 생기지만 이름·그림·무게·값을 읽을 곳이 없다(`13_Raw_Data/engine/dialogue_exec.json`).', '소지품 창에 이름 없는 물건이 생기거나 보이지 않을 수 있다. 화면에서 어떻게 보이는지는 확인 불가.', '엔진 실행', ['dialogue:kiln_couple'], fixed='남겨 둔 죽 한 그릇이라는 대사에 맞춰 이미 있는 아이템 `gruel`(묽은 죽)을 준다.')
    add('A', '하루장터 핌에게 말을 걸 때마다 경험치를 받음', '노드 보상은 한 번만 주지만(`scripts/rules/dialogue.gd` `_first_time`) 선택지에 붙은 보상에는 그 막음이 없다. `lm_pim/cart` 1번 선택지의 경험치 20은 다시 말을 걸면 또 받는다.', [line('data/dialogues/lm_pim.json', '"id": "cart"'), 'scripts/rules/dialogue.gd:214'], '엔진에서 세 번 되풀이해 경험치가 13000 → 13012 → 13024 → 13036으로 늘었다(`_tools/probe_repeat.gd`, 맵 배율 0.6).', '끝없이 경험치를 받을 수 있다. 다른 선택지 보상은 모두 첫 번 뒤에 말머리가 갈려 되풀이되지 않는다.', '엔진 실행', ['dialogue:lm_pim'], fixed='선택지에 붙은 보상도 상대마다 한 번만 준다(`scripts/rules/dialogue.gd` `choose`). 물건을 내주고 받는 거래는 그대로다.')
    add('A', '남쪽 길의 고블린: 싸우거나 통행세를 내면 퀘스트가 끝나지 않음', '단계 `clear`는 `zone_cleared: south_road`를 기다리는데, 시작을 감옥으로 옮기며 새로 만든 남쪽 길 구역이 잿개울 골짜기의 `zone_rewards`에 없었다.', [db.where[('quest', 'road_goblins')], line('data/maps/ashbrook_vale.json', '"zone": "south_road", "step"')],
        'A-01과 같은 까닭이다. 식량을 나누는 길(`goblins_fed_watch`)만 끝났다.', '일지에 끝없이 진행 중으로 남았다.', '아카이브를 다시 만들며 자동 검사 「채울 수 없는 퀘스트 단계」가 찾았다', ['quest:road_goblins', 'map:ashbrook_vale'], fixed='`zone_rewards`에 `south_road`를 넣었다. 쓰러뜨림·물러남·통행세 세 길을 시험으로 지킨다.')
    add('B', '사당의 죽은 이들이 실제로는 일어나지 않음', '브루나는 무덤에서 죽은 이들이 일어난다며 칼을 들라고 하지만, 잿개울 골짜기의 사당 둘레에는 적이 한 명도 놓여 있지 않다. 말을 다시 걸면 「다 눕혔어요」를 바로 고를 수 있다.', [line('data/dialogues/recruit_bruna.json', 'bruna_fight_together'), 'docs/story/01_act1.md:240'], '기획 문서에는 조우 `ab_shrine`(좀비 4, 해골 2, 권장 2레벨)과 구역 `shrine`이 있지만 맵 데이터에는 둘 다 없다.', '싸움 없이 브루나가 합류하고 퀘스트가 끝난다.', '정적 분석. A-01을 고치며 확인했다', ['dialogue:recruit_bruna', 'map:ashbrook_vale', 'quest:shrine_graves'], fixed='브루나와 함께 막기로 하면 사당에 좀비 4와 해골 2가 일어난다. 다 눕혀야 다음 이야기로 간다.')
    add('B', '배경 영감 목표 대부분이 이루어질 곳이 없음', '배경마다 목표가 셋씩 있다. 그 가운데 달성을 기록하는 곳이 있는 것은 자물쇠 따기·들키지 않고 훔치기·글 풀기·위협하기 등 몇 가지뿐이다.', ['data/content/backgrounds.json', 'scripts/rules/goals.gd:20', 'scripts/rules/interact.gd:300'], '맵 살펴보기의 `goal`, 대화 효과 `inspiration_goal`, 코드의 `Goals.complete`를 모두 찾았다. 목록은 자동 검사 표에 있다.', '여러 배경은 영감을 얻을 방법이 없거나 거의 없다.', '정적 분석', [], fixed='목표마다 이루는 길을 `goal_info`의 `when`에 적고 `goals.gd`가 판정·대화·싸움·상점·연금술·부탁에서 살핀다. 캐릭터 만들기와 캐릭터 창에 목표가 보인다.')
    add('B', '배경의 시작 장비와 금화가 쓰이지 않음', '배경 12개에 `equipment`와 `gold`가 적혀 있지만 이 값을 읽는 코드가 없다. 복사의 `holy_symbol`, 복사와 현자의 `robe`는 아이템으로 정의되어 있지도 않다.', [line('data/content/backgrounds.json', '"holy_symbol"'), line('data/content/backgrounds.json', '"robe"', 2), 'scripts/rules/character_builder.gd:231'], '캐릭터 만들기는 배경에서 기술만 가져온다(`scripts/rules/character_builder.gd`, `scripts/rules/goals.gd`, `scenes/ui/character_creation.gd`를 모두 확인). 시작 장비는 클래스 데이터에서 온다.', '배경을 골라도 장비와 금화는 달라지지 않는다.', '정적 분석(코드 전체 검색)', [], fixed='새 게임의 소지품에 배경 장비와 금화가 들어간다. 정의되지 않은 `holy_symbol`·`robe`는 성수·물약·두루마리로 바꿨다.')
    add('B', '연금술 9가지는 재료를 구할 수 없음', '불·물·흙의 정수는 정령의 전리품으로만 정해져 있는데, 정령은 어느 맵에도 적으로 놓이지 않았다.', [line('data/content/loot_tables.json', 'ember_core'), line('data/content/loot_tables.json', 'water_core'), line('data/content/loot_tables.json', 'earth_core')], '엔진으로 만든 모든 적·증원의 소지품과 상점·상자·대화 보상에 세 재료가 없다.', '상급·최상급 치유 물약, 화염·냉기 저항, 나무껍질, 영웅심, 연금술사의 불, 성수, 연막탄을 만들 수 없다(다른 데서 완제품을 얻을 수는 있다).', '정적 분석 + 엔진에서 굴린 전리품', [], fixed='불·물·흙의 정령을 호박 평원·얼어붙은 여울·별배 잔해에 놓고, 상점 세 곳의 선반에도 정수가 나온다.')
    add('B', '장면 일러스트 16장이 없음', '`data/content/plates.json`에 그림 자리 16곳의 글과 그림 지시가 있지만 그림 파일이 없다.', ['data/content/plates.json', 'scenes/battle/scene_dialog.gd:131', 'docs/ROADMAP.md'], '`assets`에 해당 그림이 없고 ROADMAP도 남은 일로 적는다. 그림이 없으면 화면에 띄우지 않는다.', '글과 함께 그 장면이 통째로 나오지 않는다.', '파일 확인', [])
    add('B', '주문으로 켜지는 대화 표시를 읽는 대화가 없음', '매혹·변장·암시·언어 이해 주문은 대화 표시 `charmed`, `disguised`, `suggested`, `ancient_text`를 켠다. 꼬리표 이름까지 있지만 이 표시를 조건으로 쓰는 선택지는 없다. 주문 데이터의 `truth`, `omen`, `any_creature`도 같다.', ['scripts/rules/talk_tokens.gd:19', 'scripts/rules/effects/charm.gd:24', 'scripts/rules/effects/disguise.gd:19', 'scripts/rules/effects/suggestion.gd:28'], '대화·맵 조건 전체에서 이 이름을 찾았다. 짐승의 말(`animals`), 죽은 자의 말(`corpse`), 생각 읽기(`thoughts`)는 쓰인다.', '이 주문들을 대화에서 쓰는 보람이 없다.', '정적 분석', ['flag:charmed', 'flag:disguised', 'flag:suggested', 'flag:ancient_text'], fixed='대화 스물네 곳에 주문이 여는 선택지 28개를 넣었다. 매혹·암시는 그 주문에 걸린 사람에게만 통하고 긴 휴식이면 풀린다.')
    add('B', '스스로 「나중에」라고 적은 클래스 기능 8개', '성직자의 생각 읽기, 드루이드의 곰팡이 감염, 로그의 손재주·위장 신분, 워락의 저주받은 망령, 위저드의 언데드 노예·실험적 연금술·셰이프 체인저는 동작 장치가 없고 메모에 보류라고 적혀 있다.', ['data/classes/cleric.json', 'data/classes/druid.json', 'data/classes/rogue.json', 'data/classes/warlock.json', 'data/classes/wizard.json'], '기능 데이터에 script·caps·grants 등 동작 항목이 하나도 없다.', '레벨이 올라도 이름만 생기고 하는 일이 없다.', '정적 분석', [], fixed='여덟 모두 동작을 넣었다 — 생각 읽기, 위장 신분, 곰팡이 감염, 저주받은 망령, 언데드 노예, 실험적 연금술, 마법사의 손 손재주, 셰이프 체인저. 장치는 `scripts/rules/summon_life.gd`, 시험은 `tests/test_subclass_summons.gd`.')
    add('B', '일지의 「따라가기」가 찾지 못하는 자리', '`scripts/rules/quest_track.gd`는 대화의 `on_enter`가 한 덩이일 때와 `on_spot`만 자리로 친다. `on_enter`가 목록인 대화, `on_flags`·`on_long_rest`·캠프 대화, 컷신, 버티기 전투, 물러남이 켜는 깃발은 목적지가 되지 않는다.', ['scripts/rules/quest_track.gd:120'], '해당 대화: `isern_letter`, `torvan_rine`(목록형 on_enter) 등.', '그 단계를 따라가면 지도에 표시가 뜨지 않는다.', '정적 분석', ['dialogue:isern_letter', 'dialogue:torvan_rine'], fixed='목록형 `on_enter`, `on_flags`, 긴 휴식과 캠프 대화, 컷신, 버티기 전투, 물러남, 구역 정리, 소문까지 자리로 친다. 밤에 캠프에서 이어지는 단계는 「캠프에서」라고 알려 준다. 자리를 못 찾는 단계가 생기면 시험(`tests/test_quest_track.gd`)이 막는다.')
    add('B', '켜지지만 아무도 읽지 않는 깃발', '이야기 결과를 적는 깃발 가운데 뒤 콘텐츠가 읽지 않는 것이 있다. 예: `farm_cellar_known`, `den_wolves_spared`, `gw_grushak_home`, `mio_mother_keeps_bell`, `orel_sent_away`, `sw_madi_offer`, `lm_heist_gift`, `renna_told`.', ['../%s/README.md' % DIR['flag']], '전체 목록은 월드 상태 문서에 있다. 기록용 깃발(본 컷신, 구역 정리, 지켜진 약속)도 섞여 있다.', '플레이어가 고른 일이 뒤에서 언급되지 않는다. 오류는 아니다.', '정적 분석', ['flag:den_wolves_spared', 'flag:gw_grushak_home'], fixed='예로 든 여덟에 뒷말을 붙였다. 마디와 밭의 회색귀는 다시 만났을 때, 늑대 굴·오렐·트릭의 병은 동료끼리의 대화에서, 그루샥·미오·레나는 에필로그에서 이어진다.')
    add('B', '페넬을 호박 평원에서 죽여도 기록되지 않음', '호박 평원의 수금 수사 페넬에는 `story_id`가 없다. 칼레단과 빛 없는 옥의 페넬에는 있다.', [find_line(db.msrc['amber_fields'], 'fenel')], '`dead_`/`spared_` 깃발은 `story_id`가 있는 인물만 켠다(`scripts/rules/battle_results.gd:30`).', '호박 평원에서 페넬을 죽여도 다른 조건이 맞으면 빛 없는 옥과 칼레단에 살아서 나온다.', '정적 분석', ['npc:fenel', 'map:amber_fields'], fixed='호박 평원의 페넬에 `story_id: fenel`을 달았다.')
    add('C', '토르방과 리네: 앞 말머리에 가려진 선택지', '`torvan_rine/greet` 1번 선택지는 `seventh_anchor_cut`이 켜져 있어야 보이는데, 그 깃발이 켜져 있으면 말머리가 `greet_cut`으로 갈린다.', [db.dsrc['torvan_rine'].ref()], '같은 뜻의 길이 `greet_cut`에 따로 있어 내용은 잃지 않는다.', '플레이에는 영향이 없다. 남은 데이터다.', '정적 분석', ['dialogue:torvan_rine'], fixed='가려진 선택지를 지웠다(같은 뜻의 길이 `greet_cut`에 있다).')
    add('C', '마지막 갈래 가운데 「혼자 간다」의 첫 판정이 사실상 실패뿐', '`calledan_factions/alone` 1번 선택지는 엔진에서 주사위 20을 내도 실패했다.', [next(o['src'] for n in c.dialogues['calledan_factions']['nodes'] if n['id'] == 'alone' for o in n['options'][:1])], '시험 파티(레벨 6 기본 네 명)로 20과 1을 모두 굴린 결과다. 3막 권장 레벨의 숙련·장비라면 넘을 수도 있다.', '다른 갈래가 있어 진행은 막히지 않는다. 의도한 난도인지 확인이 필요하다.', '엔진 실행(레벨 6 파티)', ['dialogue:calledan_factions'], fixed='게임 문제가 아니었다. 시험 도구가 주사위를 하나만 정해, 갑옷 때문에 불리하게 두 번 굴리는 인물에게는 둘째 주사위가 그대로 나왔다. 도구를 고쳤다.')
    for r, need in one_person(c):
        add('C', '%s: %s이(가) 먼저 죽으면 끝낼 길이 없음' % (ko(r['name']), ', '.join(c.pname(n) for n in need)), '이 퀘스트를 끝내는 단계가 모두 한 사람과의 대화에 걸려 있고, 그 사람이 죽었을 때의 실패 단계가 없다.', [r['source']], '완료 단계: ' + ', '.join(r['done_steps']), '그 사람을 먼저 죽이면 일지에 진행 중으로 남는다. 다른 퀘스트에는 `dead_` 단계로 닫는 예가 있다(`sq_who_closed`, `sq_borrowed_day`, `sq_pilgrims`, `sq_navigator`).', '정적 분석', ['quest:' + r['id']] + ['npc:' + n for n in need])
    add('D', '닻을 남긴 뒤에도 다시 끊을 수 있음', '일곱째 닻을 두기로(`seventh_anchor_kept`) 한 뒤 다시 말을 걸면 끊을(`seventh_anchor_cut`) 수 있다. 두 깃발이 함께 켜진다.', [db.dsrc['seventh_anchor'].ref()], '배타 결과 자동 검사에서 나온 유일한 묶음이다. 반대 방향(끊은 뒤 두기)은 막혀 있다.', '마음을 바꾸게 한 설계로 보이지만, `kept`를 읽는 뒤 콘텐츠가 끊은 뒤에도 남는다.', '정적 분석', ['dialogue:seventh_anchor', 'flag:seventh_anchor_kept', 'flag:seventh_anchor_cut'], fixed='다시 끊을 수 있는 것은 의도로 두고, 두었다가 끊으면 일지·소문·에필로그가 「끊었다」 하나만 말하게 했다.')
    add('D', '이세른의 영어 성이 두 가지', '맵 배치에는 Mollas, 대화에는 Molas로 적힌 곳이 있다.', [line('data/maps/ember_road.json', 'Isern Molas'), line('data/dialogues/recruit_isern.json', 'Isern Molas')], '한국어 이름은 모두 몰라스다.', '영어 화면에서 이름표가 달라 보인다.', '글 비교', ['npc:isern'], fixed='모두 Molas로 맞췄다.')
    add('D', '배치되지 않은 몬스터 %d종' % sum(m['status'] == S_UNUSED for m in c.monsters.values()), '용·거인·악마 등은 데이터와 전투 시험에는 있지만 본편 맵·증원·소환 어디에도 없다.', ['data/monsters'], '목록: ' + ', '.join(ko(m['name']) for m in c.monsters.values() if m['status'] == S_UNUSED), '앞으로 쓸 재고인지 버린 것인지 데이터로는 알 수 없다.', '정적 분석', [], fixed='키메라·광신도·놀·뿔 악마·코볼트·트롤·젊은 용 셋과 정령 셋을 열한 맵의 새 싸움 터 열둘에 놓았다. 2026-12-28에는 100마리를 더하고 싸움터 예순 곳을 새로 놓았다. 남은 구덩이 악마(20레벨 적)와 허수아비는 재고다.')
    ui = [i for i in c.items.values() if i['status'] == S_UNUSED] if isinstance(c.items, dict) else [i for i in c.items if i['status'] == S_UNUSED]
    add('D', '얻는 곳이 없는 아이템 %d개' % len(ui), '아이템 데이터에는 있지만 상점·전리품·상자·대화·제작·주문 어디서도 나오지 않는다.', ['data/content/items.json'], '갈래별: ' + ', '.join('%s %d' % kv for kv in collections.Counter(i['category_ko'] for i in ui).most_common()), '음식과 두루마리가 대부분이다. 디버그 창으로는 넣을 수 있다. 재고로 둔 것인지 확인이 필요하다.', '정적 분석 + 엔진에서 굴린 전리품', [], fixed='상점마다 종이 울릴 때 바뀌는 선반을 두어 음식·두루마리·병기·화살·정수가 돌아가며 나온다.')
    add('D', '아무 맵에서도 갈 수 없는 맵 6개', '`sandbox`, `test_arena`, `terrain_presets_demo`는 이름으로 보아 개발용이다. `forest_ford`, `hill_path`, `sunken_ruin`은 전투 구역과 적까지 있지만 이어진 길이 없다.', ['data/maps/forest_ford.json', 'data/maps/hill_path.json', 'data/maps/sunken_ruin.json'], '모든 맵 이동과 대화의 travel 효과를 확인했다.', '본편에서는 볼 수 없다.', '정적 분석', ['map:forest_ford', 'map:hill_path', 'map:sunken_ruin'])
    add('D', '게임에서 빠진 주문 %d개' % sum(s['game_status'] != 'included' for s in c.spells), '주문 데이터에 `excluded_v1`, `excluded_not_bg3`, `candidate_exclusion`으로 표시되어 배우거나 쓸 수 없다.', ['data/content/spells.json', 'scripts/rules/spellcasting.gd:452'], '일부러 뺀 표시다. 이 주문의 두루마리가 아이템으로 남아 있을 수 있다.', '플레이에는 나오지 않는다.', '정적 분석', [])
    add('D', '쓰이지 않는 대화 효과 `leave_camp`', '대화 스키마에는 있지만 처리하는 코드도, 쓰는 대화도 없다.', ['data/schema/dialogue.schema.json'], '코드와 대화 전체 검색.', '영향 없음.', '정적 분석', [], fixed='스키마에서 지웠다.')
    add('E', '보통 난이도와 다른 조우 구성', '증원과 정예는 난이도에 따라 달라진다. 이야기 난이도에서는 증원이 없다.', ['data/rules/difficulty.json', 'scripts/rules/encounters.gd'], '난이도 데이터의 `waves`, `roles` 값.', '낮은 난이도에서 증원이 안 보여도 오류가 아니다.', '정적 분석', [])
    add('E', '판정에 실패하면 그 선택지가 사라짐', '실패한 판정 선택지는 다시 고를 수 없다. 고를 것이 하나도 남지 않을 때만 되살아난다.', ['scripts/rules/dialogue.gd'], '엔진 코드.', '선택지가 줄어든 것은 설계다.', '엔진 코드', [])
    add('E', '전리품이 새로 시작해도 같음', '적의 소지품은 맵과 배치 이름으로 정한 씨앗으로 굴린다.', ['scripts/rules/loot.gd'], '`13_Raw_Data/engine/loot_rolled.json`이 모든 플레이에서 같은 결과다.', '몇 번을 새로 해도 같은 적은 같은 물건을 지닌다.', '엔진 실행', [])
    add('E', '방금 물은 말은 그 자리에서 숨음(감방의 티스·오딜, 세 머리)', '`tc_tis`·`tc_odile`·`tc_revolt`·`gs_chimera`의 답 노드마다 같은 물음 목록이 붙어 있고, 물은 말은 깃발로 숨긴다. 그래서 답을 들은 바로 그 노드에서는 그 물음이 절대 보이지 않는다.', [db.dsrc['tc_tis'].ref()], '자동 검사 「도달할 수 없는 노드와 선택지」의 `tc_tis` 7개가 모두 이것이다.', '플레이에는 영향이 없다. 물음 목록을 되풀이해 적은 결과다.', '정적 분석', ['dialogue:tc_tis'])
    add('E', '에필로그 두 장면의 id가 같음', '「탑을 떠났다」 결말에서 세상 장면과 마지막 장면의 id가 둘 다 `walked`다. 글은 서로 다르다.', ['data/content/epilogue.json:8', 'data/content/epilogue.json:147'], '통주행 x_walk에서 두 장면이 모두 나왔다.', '게임에서는 문제가 없다. 기록에서 같은 장면이 두 번 나온 것처럼 보일 뿐이다.', '통주행', [])
    add('E', '이야기 도중 닫히는 콘텐츠', '종(`bell_5` 등)과 3막 시작이 호박 평원의 인물과 바르탄 영지를 바꾼다. 바르탄은 종 5 뒤 「먹힌 뒤」 맵으로만 갈 수 있다.', ['data/content/bells.json'], '맵 문서의 등장 조건 표.', '늦게 돌아오면 사람이 없다. 설계된 시간 흐름이다.', '정적 분석 + 시뮬레이션', ['flag:bell_5'])
    n = collections.Counter()
    for x in I:
        n[x['cls']] += 1
        x['id'] = '%s-%02d' % (x['cls'], n[x['cls']])
    return sorted(I, key=lambda x: x['id'])


def build(c):
    c.items_by = {i['id']: i for i in (c.items.values() if isinstance(c.items, dict) else c.items)}
    c.auto = auto(c)
    c.issues = hand(c)
    return c.issues


def write(c, I):
    F = DIR['issue']

    def rl(r):
        k, _, v = r.partition(':')
        return c.link({'dialogue': 'dlg'}.get(k, k), v, F)

    def sl(p):
        return '[%s](%s)' % (p.split('/')[-2], p) if p.startswith('../') else '`%s`' % p
    n = collections.Counter(x['cls'] for x in I)
    o = ['# 문제와 누락 감사', '', '자동 검사 %d가지와 손으로 확인한 항목 %d개다. 이 가운데 %d개는 고쳤고, 제목에 「고침」이라고 적었다.' % (len(c.auto), len(I), sum(1 for x in I if x['fixed'])), '', table(['분류', '뜻', '수'], [[k, v, n[k]] for k, v in CL.items()]), '파일: [issues.json](issues.json) · [issues.csv](issues.csv) · [검증 결과](validation.md)', '', '## 자동 검사', '', table(['검사', '본 수', '걸린 수', '걸린 것', '방법'], [[a, b, len(x), '<br>'.join(x[:30]) + ('<br>그 밖의 %d개' % (len(x) - 30) if len(x) > 30 else '') if x else '없음', w] for a, b, x, w in c.auto])]
    for k, v in CL.items():
        o += ['## %s. %s' % (k, v), '']
        for x in I:
            if x['cls'] != k:
                continue
            o += ['### %s %s%s' % (x['id'], '(고침) ' if x['fixed'] else '', x['title']), ''] + (['**고침:** ' + x['fixed'], '', '고치기 전의 기록:', ''] if x['fixed'] else []) + [x['what'], '', '- 위치: ' + ', '.join(sl(p) for p in x['where']), '- 근거: ' + x['evidence'], '- 영향: ' + x['effect'], '- 확인 방법: ' + x['how']] + (['- 관련: ' + ', '.join(rl(r) for r in x['refs'])] if x['refs'] else []) + ['']
    c.w(F + '/README.md', '\n'.join(o))
    c.wj(F + '/issues.json', dict(issues=I, auto=[dict(check=a, checked=b, found=x, method=w) for a, b, x, w in c.auto]))
    c.wc(F + '/issues.csv', ['id', 'class', 'title', 'what', 'where', 'evidence', 'effect', 'how', 'refs', 'fixed'], [[x['id'], x['class_ko'], x['title'], x['what'], ' | '.join(x['where']), x['evidence'], x['effect'], x['how'], ' '.join(x['refs']), x['fixed']] for x in I])


if __name__ == '__main__':
    import b_dialogue, b_item, b_map, b_npc, b_quest, b_event, b_combat, b_flag
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c); b_npc.build(c); b_quest.build(c); b_event.build(c); b_combat.build(c); b_flag.build(c)
    I = build(c)
    write(c, I)
    for a, b, x, w in c.auto:
        print(a, b, len(x), x[:6])
    print([(x['id'], x['title']) for x in I])
