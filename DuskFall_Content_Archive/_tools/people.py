"""인물(NPC) 등록부: 스폰·장면 인물(figures)·대화 화자·이름의 책을 사람 단위로 묶는다.
같은 사람으로 묶는 근거(차례대로): story_id → 동료 이름 → 고유 id가 같은 이름 → 같은 맵·이름·대화·세력(무리)."""
from core import *


# 자동 규칙으로 묶이지 않는 같은 사람(근거를 함께 적는다)
ALIAS = {'bruna_foe': ('bruna', '대화 bruna_high_priest note_ko: bruna_voice_embraced 뒤의 브루나'),
         'camp.rine': ('rine', '같은 이름 리네(대화 rine_camp·torvan_rine)')}
# 스폰 없이 대화에만 나오는 목소리·사물 → 사람(근거: 대화 note_ko)
SPEAKER = {'dream_garden_1': 'vesperon', 'dream_garden_3': 'vesperon', 'dream_garden_4': 'vesperon', 'spare_anchor': 'vesperon', 'garden_vesperon': 'vesperon',
           'lamplighter_bells': 'lamplighter', 'lamplighter_bill': 'lamplighter', 'leonic_mother_letter': 'leonic', 'orso_mother': 'orso',
           'fenel_note': 'fenel', 'orel_letters': 'orel', 'lm_arrive': 'dariya'}
SPECIAL = {'olune_last': ('olune', {'ko': '올루네', 'en': 'Olune'}), 'torvan_rine': ('torvan', None)}
OBJECTY = {'beast_den_alpha', 'beast_farm_wolves', 'beast_grove_spiders', 'dead_caravan', 'dead_courier_talk', 'dead_gaol_eight', 'dead_trapper', 'dead_wet_walker', 'law_confront', 'pick_blackmail', 'pick_fear', 'pick_recruit'}


def spawn_name(db, s):
    if s.get('name'):
        return s['name']
    if s.get('companion', {}).get('name'):
        return s['companion']['name']
    return db.kind['monster'].get(s.get('monster'), {}).get('name', {'ko': s['id'], 'en': s['id']})


def build(db):
    P = {}
    used = collections.Counter()
    story_name = {}  # (이름) → story_id
    for m, d in db.map.items():
        for s in d.get('spawns', []):
            if 'story_id' in s and not s['story_id'].startswith('rr_'):
                story_name.setdefault(ko(spawn_name(db, s)), set()).add(s['story_id'])
    dlg_who = collections.defaultdict(set)

    def get(k, name, kind):
        if k not in P:
            P[k] = dict(id=k, name=name, kind=kind, names=[], spawns=[], figures=[], dialogues=[], merged_by='')
        if ko(name) not in P[k]['names']:
            P[k]['names'].append(ko(name))
        return P[k]
    for m, d in db.map.items():
        for s in d.get('spawns', []):
            nm = spawn_name(db, s)
            base = s['id'].split('_')[0]
            hostile = s.get('team', 'enemy') != 'neutral'
            own = 'name' in s or 'dialogue' in s
            if 'companion' in s or s['id'] in COMPANIONS:
                k, by = (s['id'] if s['id'] in COMPANIONS else base if base in COMPANIONS else s['id']), '동료 이름'
            elif 'story_id' in s:
                k, by = s['story_id'], 'story_id'
            elif 'name' in s and len(story_name.get(ko(nm), ())) == 1:
                k, by = next(iter(story_name[ko(nm)])), '같은 이름의 story_id 인물'
            elif own or not hostile:
                mm = 'camp' if d.get('camp') else m  # 지역별 캠프 아홉 곳의 사람은 같은 사람
                grp = (mm, ko(nm), s.get('dialogue', ''), s.get('faction', ''))
                k, by = None, '맵·이름·대화·세력이 같음'
                for q in P.values():
                    if q.get('grp') == grp:
                        k = q['id']
                if k is None:
                    k = '%s.%s' % (mm, s['id'])
                    get(k, nm, 'npc')['grp'] = grp
            else:
                continue
            if k in ALIAS:
                k, by = ALIAS[k]
            p = get(k, nm, 'npc')
            p['merged_by'] = p['merged_by'] or by
            p['spawns'].append((m, s))
            if s.get('dialogue') and s['dialogue'] not in p['dialogues']:
                p['dialogues'].append(s['dialogue'])
            for po in s.get('posts', []):
                if po.get('dialogue') and po['dialogue'] not in p['dialogues']:
                    p['dialogues'].append(po['dialogue'])
    for m, d in db.map.items():
        for f in d.get('figures', []):
            b = re.sub(r'_(\d+|[a-z])$', '', f['id'])
            for c in (f['id'], b):
                if c in P or c in ('vesperon', 'rine'):
                    get(c, {'ko': {'vesperon': '베스페론', 'rine': '리네'}.get(c, c), 'en': c}, 'npc')['figures'].append((m, f))
                    break
    # 대화 쪽에서 가리키는 사람
    byspawn = {}
    for p in P.values():
        for m, s in p['spawns']:
            byspawn[(m, s['id'])] = p['id']
    byname = collections.defaultdict(list)
    for p in P.values():
        for n in p['names']:
            byname[n].append(p['id'])
    dn = {}
    for i, d in db.dlg.items():
        who = []
        for p in P.values():
            if i in p['dialogues']:
                who.append(p['id'])
        oe = d.get('on_enter')
        for e in (oe if isinstance(oe, list) else [oe] if oe else []) + [d[k] for k in ('on_flags', 'companion_talk') if k in d]:
            n = e.get('npc') or e.get('who')
            if n:
                q = byspawn.get((e.get('map'), n)) or (n if n in P else None)
                if q and q not in who:
                    who.append(q)
        sp = ko(d['speaker'])
        if i in SPEAKER and SPEAKER[i] not in who:
            who.append(SPEAKER[i])
        if i in SPECIAL and SPECIAL[i][1]:
            get(SPECIAL[i][0], SPECIAL[i][1], 'npc')
            who.append(SPECIAL[i][0])
        if i in OBJECTY:
            get('voice.' + i, d['speaker'], 'voice')
            who.append('voice.' + i)
        if not who:
            c = byname.get(sp, [])
            if len(c) == 1 or (c and all(x == c[0] for x in c)):
                who.append(c[0])
            elif d.get('speaker_figure'):
                k = re.sub(r'_(\d+|[a-z])$', '', d['speaker_figure'])
                if k in P:
                    who.append(k)
        for w in who:
            if i not in P[w]['dialogues']:
                P[w]['dialogues'].append(i)
        dn[i] = who
    for i, w in dn.items():  # 굳은 인물(figure)이 화자인 대화
        f = db.dlg[i].get('speaker_figure')
        if f in P and f not in w:
            w.append(f)
        for k in w:
            if i not in P[k]['dialogues']:
                P[k]['dialogues'].append(i)
    for a in ALIAS:  # 다른 사람에게 합쳐져 빈 자리
        if a in P and not (P[a]['spawns'] or P[a]['figures'] or P[a]['dialogues']):
            del P[a]
    for p in P.values():
        p.pop('grp', None)
        solo = [db.dlg[i]['speaker'] for i in p['dialogues'] if dn[i] == [p['id']]]
        sn = [spawn_name(db, s) for _, s in p['spawns'] if s.get('name') or s.get('companion')]
        if sn:
            p['name'] = sorted(sn, key=lambda n: -len(ko(n)) if p['id'] in COMPANIONS else 0)[0]
        elif solo and p['kind'] == 'npc':
            p['name'] = solo[0]
        p['ingame'] = sorted({ko(spawn_name(db, s)) for _, s in p['spawns']})
        for n in [ko(x) for x in solo if ko(x) not in ('편지 묶음', '쪽지', '하루장터') and '와 ' not in ko(x) and '과 ' not in ko(x)]:
            if n not in p['names']:
                p['names'].append(n)
        p['names'] = [n for n in p['names'] if n != p['id'] and not re.fullmatch(r'[a-z_]+', n)]
        p['group'] = len({(m, s['id']) for m, s in p['spawns']}) > 1 and p['merged_by'].startswith('맵')
    return P, dn, byspawn


if __name__ == '__main__':
    db = DB()
    P, dn, bs = build(db)
    print(len(P))
    print('화자만', [(i, ko(db.dlg[i]['speaker'])) for i, w in dn.items() if not w])
    for p in P.values():
        print(p['id'], '|', ko(p['name']), '|', '/'.join(p['names']), '|', len(p['spawns']), len(p['figures']), ','.join(sorted({m for m, _ in p['spawns']})), '|', ','.join(p['dialogues'])[:80])
