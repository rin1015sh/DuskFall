"""03_NPC_Database — 인물마다: 자리·상태·관계·대사 전부(상황별)·죽음·상점·전투"""
from ctx import *
from b_dialogue import quote

_docs = None


def docs(c):
    global _docs
    if _docs is None:
        _docs = []
        for f in ['docs/story/00_overview.md', 'docs/story/01_act1.md', 'docs/story/02_act2.md', 'docs/story/03_act3.md', 'docs/story/companions.md', 'docs/story/VOICE_GUIDE.md', 'docs/content_expansion/DESIGN.md']:
            head = ''
            for n, l in enumerate(open(os.path.join(ROOT, f), encoding='utf-8'), 1):
                l = l.rstrip()
                if l.startswith('#'):
                    head = l.strip('# ')
                _docs.append((f, n, head, l))
    return _docs


GENERIC = {'재망토', '저녁의', '원장', '수사', '치유사', '부원장', '기사', '정찰대', '사람', '옛', '늙은', '피난민', '일어선', '사제', '영지', '경비', '산적', '모래시계', '조합', '한낮의', '등불', '간수', '집'}


def doc_quotes(c, p):
    names = [w for n in p['names'] for w in n.split() if len(w) >= 2 and w not in GENERIC]
    D = docs(c)
    best = None
    for w in dict.fromkeys(names):
        k = sum(1 for _, _, _, l in D if w in l)
        if k and (best is None or k < best[1]):
            best = (w, k)
    if not best:
        return None, []
    w = best[0]
    if p['id'] in COMPANIONS:
        w = ko(p['name']).split()[0]
        L = []
        on = False
        for f, n, h, l in D:
            if f.endswith('companions.md'):
                if l.startswith('## '):
                    on = w in l
                elif l.startswith('### '):
                    on = False
                if on and l.strip() and not l.startswith('## '):
                    L.append((f, n, h, l))
        return w, L[:14]
    return w, sorted([x for x in D if w in x[3] and not x[3].startswith('#')], key=lambda x: (not re.search(r'\*\*[^*]*' + re.escape(w), x[3]), len(x[3]) > 500))[:5]


def build(c):
    db = c.db
    out = []
    # 남의 대화 속 말: `이름: 「…」`
    cross = collections.defaultdict(list)
    short = {}
    for i, p in c.people.items():
        for n in p['names']:
            for w in [n] + [q for q in n.split() if q not in GENERIC and len(q) >= 2]:
                short.setdefault(w, set()).add(i)
    for i, r in c.dialogues.items():
        for n in r['nodes']:
            for src, t, cd in [('노드', ko(n['text']), '')] + [('조건부 대사', ko(x['text']), x['cond']) for x in n['says']]:
                for m in re.finditer(r'(?:^|[\s」])([가-힣]{2,6}): ?(「[^」]*」)', t):
                    for q in short.get(m.group(1), ()):
                        if q not in r['npcs'] and len(short[m.group(1)]) == 1:
                            cross[q].append(dict(where='node:%s/%s' % (i, n['id']), text=m.group(2), cond=cd, src=n['src']))
    after = collections.defaultdict(list)
    for i, r in c.dialogues.items():
        for a in r['after']:
            after[a['who']].append(dict(dialogue=i, cond=a['cond'], text=a['text'], src=a['src']))
    for i, p in c.people.items():
        rec = dict(id=i, name=p['name'], names=p['names'], ingame=p['ingame'], kind={'npc': '인물', 'voice': '사물·짐승·공용 화자'}[p['kind']], group=p['group'], merged_by=p['merged_by'], companion=i in COMPANIONS, spawns=[], figures=[], dialogues=[], source=[])
        mons, facs = [], []
        for m, s in p['spawns']:
            r = next(e for e in c.maps[m]['npcs'] + c.maps[m]['enemies'] if e['spawn'] == s['id'])
            rec['spawns'].append(dict(r, map=m, hostile=r['team'] == 'enemy', look=s.get('look'), companion=s.get('companion')))
            rec['source'].append(r['src'])
            if s.get('monster') and s['monster'] not in mons:
                mons.append(s['monster'])
            if s.get('faction') and s['faction'] not in facs:
                facs.append(s['faction'])
        for m, f in p['figures']:
            rec['figures'].append(dict(map=m, id=f['id'], cell=[int(q) for q in f['cell']], cond=cond_ko(f.get('when')) if f.get('when') else '', src=find_line(db.msrc[m], f['id'])))
        rec['monsters'], rec['factions'] = mons, facs
        rec['communities'] = [k for k, x in db.kind['community'].items() if set(facs) & set(x['factions'])]
        rec['maps'] = sorted({x['map'] for x in rec['spawns'] + rec['figures']} | {m for d in p['dialogues'] for m in c.dialogues[d]['maps']})
        rec['dialogues'] = p['dialogues']
        lines = []
        for d in p['dialogues']:
            q = c.dialogues[d]
            cs = [('기본', q['start'])] + [(s['cond'], s['node']) for s in q['starts']]
            lines.append(dict(dialogue=d, note=q['note_ko'], triggers=[dict(ko=t['ko'], cond=t['cond']) for t in q['triggers']], starts=[dict(cond=a, node=b) for a, b in cs],
                              nodes=[dict(id=n['id'], text=n['text'], says=[dict(cond=x['cond'], text=x['text']) for x in n['says']], auto=[dict(tag=a['tag'], text=a['line']) for a in n['auto']],
                                          next=sorted({t for o in n['options'] for t in (o['goto'], o['success'], o['fail']) if t}), end=n['end']) for n in q['nodes']]))
        rec['lines'] = lines
        rec['cross_lines'] = cross.get(i, [])
        rec['after_lines'] = after.get(i, [])
        rec['banters'] = [dict(id=k, with_=[c.pname(w) for w in x['who'] if w != i], cond=cond_ko(x.get('when')) if x.get('when') else '', maps=x.get('maps', []), lines=[dict(who=x['who'][l['by']], text=l['text']) for l in x['lines']], src=db.where[('banter', k)]) for k, x in db.kind['banter'].items() if i in x['who']]
        ids = {(x['map'], x['spawn']) for x in rec['spawns']}
        rec['gossips'] = [dict(id=k, cond=cond_ko(x.get('when')) if x.get('when') else '', map=x['map'], lines=[dict(who=x['who'][l['by']], text=l['text']) for l in x['lines']], src=db.where[('gossip', k)]) for k, x in db.kind['gossip'].items() if any((x['map'], w) in ids for w in x['who'])]
        rec['combat_lines'] = []
        for m in mons:
            md_ = db.kind['monster'][m]
            for ph in md_.get('phases', []):
                rec['combat_lines'].append(dict(when='HP %d%% — 「%s」' % (round(100 * ph['at_hp']), ko(ph['name'])), text=ph.get('say'), src=db.where[('monster', m)]))
        for m, s in p['spawns']:
            if s.get('retreat', {}).get('line'):
                rec['combat_lines'].append(dict(when='HP %d%% 이하에서 물러날 때(%s)' % (round(100 * s['retreat'].get('at_hp', 0)), db.map_name(m)), text=s['retreat']['line'], src=find_line(db.msrc[m], s['id'])))
        if i in db.kind['vow']:
            v = db.kind['vow'][i]
            rec['combat_lines'].append(dict(when='마지막 전투의 약속 발동(상대 %s)' % ', '.join(v['against']), text=v['text'], src=db.where[('vow', i)]))
        rec['warn_lines'] = [dict(map=m, zone=z['zone'], text=z['warn']) for m, d in db.map.items() for z in d.get('private_zones', []) if z['faction'] in facs]
        nl = db.kind['name_line'].get(i) or next((db.kind['name_line'][s['story_id']] for _, s in p['spawns'] if s.get('story_id') in db.kind['name_line']), None)
        rec['name_line'] = nl and dict(text=nl['text'], src=db.where[('name_line', nl['id'])])
        rec['epilogue'] = [dict(id=sl['id'], cond=qcond_ko(sl['when']) if 'when' in sl else '항상(앞의 것이 모두 안 맞을 때)', text=sl['text']) for st in db.epilogue.data['stages'] if st.get('who') == i for sl in st['slides']]
        rec['shops'] = [k for k, x in db.kind['shop'].items() if any(s['id'] in x.get('keepers', []) for _, s in p['spawns']) or any(e['type'] == 'open_shop' and e['shop'] == k for d in p['dialogues'] for n in c.dialogues[d]['nodes'] for e in n['effects'] + [q for o in n['options'] for q in o['effects']])]
        sid = {s['story_id'] for _, s in p['spawns'] if s.get('story_id')} | ({i} if i in COMPANIONS else set())
        rec['story_ids'] = sorted(sid)
        rec['death_flags'] = sorted({f for _, s in p['spawns'] for f in s.get('death_flags', [])} | {'dead_' + s for s in sid if c.g.prod.get('dead_' + s)})
        rec['death_uses'] = [dict(flag=f, uses=[dict(ref=u['ref'], how=u['how'], neg=u['neg']) for u in c.uses(f)]) for f in rec['death_flags'] + ['spared_' + s for s in sid]]
        rec['regard'] = db.kind['regard'].get(i, {}).get('likes')
        # 말 상대의 관계 변화
        rel = []
        flags = []
        for d in p['dialogues']:
            for n in c.dialogues[d]['nodes']:
                for e in n['effects'] + [q for o in n['options'] for q in o['effects']]:
                    if e['type'] in ('recruit', 'leave_party', 'hostile', 'pacify', 'standing', 'regard', 'trust'):
                        rel.append(dict(node='%s/%s' % (d, n['id']), ko=e['ko'], type=e['type']))
                    if e['type'] == 'set_flag':
                        flags.append(e['flag'])
        rec['relation_changes'] = rel
        allf = {f for d in p['dialogues'] for f in c.dialogues[d]['flags_set']} | set(rec['death_flags'])
        qs = collections.defaultdict(set)
        for f in allf:
            for u in c.g.cons.get(f, []):
                if u['ref'].startswith('quest:') and not u['neg']:
                    qs[u['ref'][6:]].add(u['how'])
        rec['quests'] = {k: sorted(v) for k, v in sorted(qs.items())}
        rec['cutscenes'] = [k for k, x in db.kind['cutscene'].items() if any('"%s"' % s['id'] in json.dumps(x, ensure_ascii=False) for m, s in p['spawns'] if m == x['map'])]
        rec['chores'] = [k for k, x in db.kind['chore'].items() if (x['map'], x['who']) in ids]
        w, dq = doc_quotes(c, p) if p['kind'] == 'npc' and not p['group'] else (None, [])
        rec['docs'] = [dict(file=f, line=n, head=h, text=l) for f, n, h, l in dq]
        rec['talkable'] = bool(p['dialogues'])
        real = [x for x in rec['spawns'] if x['map'] not in DEV_MAPS]
        reach = any('%s/%s' % (x['map'], x['spawn']) in c.r.spawns for x in real) or (not rec['spawns'] and any(d in c.r.dlg for d in p['dialogues'])) or bool(rec['figures'])
        part = any(c.dialogues[d]['status'] != S_DONE for d in p['dialogues'])
        rec['status'] = S_UNUSED if rec['spawns'] and not real else S_CHECK if not reach else S_PART if part else S_DONE
        rec['file'] = c.npc_file(i)
        rec['sim'] = sorted({rt for d in p['dialogues'] for n in c.dialogues[d]['nodes'] for rt in n['sim']})
        out.append(rec)
    c.npcs = {r['id']: r for r in out}
    return out


def body(c, r, F, full=True):
    db = c.db
    L = lambda k, i, t=None: c.link(k, i, F, t)
    o = []
    team = sorted({'적' if s['hostile'] else '파티 합류 가능' if s['companion'] else '중립' for s in r['spawns']}) or ['—']
    mon = ', '.join('[%s](../%s/monsters.md#%s)' % (ko(db.kind['monster'][m]['name']), DIR['combat'], anchor(m)) for m in r['monsters'])
    comp = next((s['companion'] for s in r['spawns'] if s['companion']), None)
    rows = [['게임 화면 이름', ', '.join(r['ingame']) or '(스폰 없음 — 대화에만 나옴)'], ['영어 이름', en(r['name'])], ['상태', '**%s**' % r['status']], ['한 사람으로 묶은 근거', r['merged_by'] or '대화 화자'],
            ['소속(세력)', ', '.join('`%s`' % f for f in r['factions']) + (' — 공동체 ' + ', '.join(ko(db.kind['community'][k]['name']) for k in r['communities']) if r['communities'] else '') or '—'],
            ['맵', ', '.join(L('map', m) for m in r['maps'])], ['처음 태도', ', '.join(team)], ['전투 능력', (mon + ' 수치') if mon else ('동료 클래스 %s%s' % (ko(db.kind['class'][comp['class']]['name']), ', 배경·종족 ' + json.dumps(comp.get('build', {}), ensure_ascii=False) if comp.get('build') else '') if comp else '—')],
            ['대화', '가능' if r['talkable'] else '불가(말 걸기 대화가 없음)'], ['거래', ', '.join('[%s](../%s/shops.md)' % (ko(db.kind['shop'][s]['name']), DIR['item']) for s in r['shops']) or '없음'],
            ['죽을 수 있는가', '생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). ' + ('죽으면 ' + ', '.join(L('flag', f) for f in r['death_flags']) + '이(가) 켜진다.' if r['death_flags'] else '죽음을 기억하는 깃발은 없다.') if r['spawns'] else '배치된 생물이 아니라 죽지 않는다.'],
            ['관련 퀘스트', '; '.join('%s(%s)' % (L('quest', q), ', '.join(v)) for q, v in r['quests'].items()) or '없음'], ['실행 확인', '줄거리 시뮬레이션 ' + ', '.join(r['sim']) if r['sim'] else ('엔진 단위 실행' if r['talkable'] else '맵 짓기 확인')]]
    if r['regard']:
        rows.append(['좋아하고 싫어하는 것', ', '.join('%s %+d' % (MARK.get(k, k), v) for k, v in r['regard'].items()) + ' (`data/rules/regard.json`)'])
    o.append(table(['항목', '내용'], rows))
    if r['docs']:
        o += ['**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)', '']
        o += ['- %s `%s:%d`' % (x['text'].strip().lstrip('-* ').strip() if not x['text'].strip().startswith('|') else x['text'].strip().replace('|', '·'), x['file'], x['line']) for x in [dict(y, text=re.sub(r'\[([^\]]+)\]\([^)]*\)', r'\1', y['text'])) for y in r['docs']]] + ['']
    if r['spawns']:
        o += ['**놓인 자리와 등장 조건**', '', table(['맵', '장소', '칸', '배치 id', '태도', '등장 조건', '대화', '원본'], [[L('map', s['map']), ' > '.join(s['place'][:2]), '%d,%d' % tuple(s['cell']), '`%s`' % s['spawn'], '적' if s['hostile'] else '동료' if s['companion'] else '중립', s['cond'] or '항상', L('dlg', s['dialogue']) if s['dialogue'] else '', '`%s`' % s['src']] for s in r['spawns']])]
    po = [(s['map'], s['spawn'], q) for s in r['spawns'] for x in c.db.map[s['map']]['spawns'] if x['id'] == s['spawn'] for q in x.get('posts', [])]
    if po:
        o += ['**이야기에 따라 옮겨 서는 자리**(파티가 보지 않을 때 옮긴다)', '', table(['맵', '칸', '배치 id', '옮기는 조건', '대화'], [[L('map', m), '%d,%d' % tuple(q['cell']), '`%s`' % s, cond_ko(q.get('when')) or '항상', L('dlg', q['dialogue']) if q.get('dialogue') else ''] for m, s, q in po])]
    if r['figures']:
        o += ['**장면 인물로 놓인 자리(대화 불가, 그림만)**', '', table(['맵', '칸', '조건', '원본'], [[L('map', s['map']), '%d,%d' % tuple(s['cell']), s['cond'] or '항상', '`%s`' % s['src']] for s in r['figures']])]
    lk = next((s['look'] for s in r['spawns'] if s['look']), None)
    if r['spawns']:
        img = [db.kind['monster'][m]['art'].get('image', '') for m in r['monsters']]
        o += ['겉모습: ' + ('인형 설정 `%s`' % json.dumps(lk, ensure_ascii=False) if lk else '몬스터·클래스 기본 인형') + (' · 그림 ' + ', '.join('`%s`' % x for x in img if x) if any(img) else ''), '']
    dd = [x for x in r['death_uses'] if x['uses']]
    if dd:
        o += ['**죽거나 살려 두면 달라지는 것**', '', table(['깃발', '바뀌는 콘텐츠'], [[L('flag', x['flag']), '<br>'.join('%s — %s%s' % (c.ref_ko(u['ref'], F), u['how'], '(꺼져 있어야 함)' if u['neg'] else '') for u in x['uses'])] for x in dd])]
    if r['relation_changes']:
        o += ['**관계·상태 변화**', '', table(['일어나는 곳', '변화'], [[L('node', x['node']), x['ko']] for x in r['relation_changes']])]
    return o


def talk(c, r, F, full=True):
    L = lambda k, i, t=None: c.link(k, i, F, t)
    o = []
    if r['lines']:
        o += ['## 상황별 대사 전문', '']
        for d in r['lines']:
            o += ['### 대화 %s' % d['dialogue'], '', '전체 분기: %s%s' % (L('dlg', d['dialogue']), ' · 기획 메모: ' + d['note'] if d['note'] else ''), '']
            o += ['- 언제: %s — %s' % (t['ko'], t['cond']) for t in d['triggers']]
            o += ['- 말머리: %s → `%s`' % ('다른 조건이 맞지 않으면(보통 첫 대화)' if s['cond'] == '기본' else s['cond'] + '이면', s['node']) for s in d['starts']] + ['']
            rows = []
            T = {n['id']: n for n in c.dialogues[d['dialogue']]['nodes']}
            for n in d['nodes']:
                q = T[n['id']]
                t = ko(n['text'])
                for x in n['says']:
                    t += '<br>— %s일 때: %s' % (x['cond'], ko(x['text']))
                for x in n['auto']:
                    t += '<br>— 자동 판정 `%s`: %s' % (x['tag'], ko(x['text']))
                came = '; '.join('`%s` %d번%s' % (a, k + 1, {'success': ' 성공', 'fail': ' 실패', 'goto': ''}[v]) for a, k, v in q['prev'][:6]) or '시작'
                rows.append([L('node', d['dialogue'] + '/' + n['id'], n['id']), came, t, ', '.join('`%s`' % x for x in n['next']) or ('끝' if n['end'] else '')])
            o.append(table(['노드', '오는 길(노드와 선택지)', '대사·지문 원문', '다음'], rows))
    if r['cross_lines']:
        o += ['## 다른 사람의 대화에서 하는 말', '', table(['어디', '조건', '원문'], [[c.ref_ko(x['where'], F), x['cond'], x['text']] for x in r['cross_lines']])]
    if r['after_lines']:
        o += ['## 대화가 끝난 뒤의 한마디', '', table(['대화', '조건', '원문'], [[L('dlg', x['dialogue']), x['cond'], ko(x['text'])] for x in r['after_lines']])]
    if r['banters'] or r['gossips']:
        o += ['## 길에서 나누는 말', '', table(['id', '조건', '원문'], [['`%s`' % x['id'], (x['cond'] or '항상') + (' · 맵 ' + ', '.join(c.db.map_name(m) for m in x['maps']) if x.get('maps') else ''), '<br>'.join('%s: %s' % (c.pname(l['who']), ko(l['text'])) for l in x['lines'])] for x in r['banters']] + [['`%s`' % x['id'], (x['cond'] or '항상') + ' · ' + c.db.map_name(x['map']), '<br>'.join('%s: %s' % (c.enemy_name(x['map'], l['who']), ko(l['text'])) for l in x['lines'])] for x in r['gossips']])]
    if r['combat_lines']:
        o += ['## 전투 중의 말', '', table(['언제', '원문', '원본'], [[x['when'], ko(x['text']) or '(말 없음)', '`%s`' % x['src']] for x in r['combat_lines']])]
    if r['warn_lines'] and not r['companion']:
        o += ['## 출입 제한 구역의 경고(같은 세력 공용)', '', table(['맵', '구역', '원문'], [[L('map', x['map']), c.zname(x['map'], x['zone']), ko(x['text'])] for x in r['warn_lines']])]
    if r['name_line']:
        o += ['## 이름의 책에 적히는 줄(죽으면)', '', quote(ko(r['name_line']['text'])), '', '`%s`' % r['name_line']['src'], '']
    if r['epilogue']:
        o += ['## 결말 뒤 이야기', '', table(['장면', '조건(먼저 맞는 것)', '원문'], [['`%s`' % x['id'], x['cond'], ko(x['text'])] for x in r['epilogue']])]
    return o


def write(c, recs):
    F = DIR['npc']
    c.wj(F + '/npcs.json', recs)
    c.wc(F + '/npcs.csv', ['id', 'name_ko', 'name_en', 'other_names', 'kind', 'companion', 'group', 'factions', 'maps', 'spawns', 'hostile_first', 'dialogues', 'nodes', 'quests', 'shops', 'death_flags', 'talkable', 'status', 'file', 'source'],
         [[r['id'], ko(r['name']), en(r['name']), ' / '.join(r['names']), r['kind'], r['companion'], r['group'], ' '.join(r['factions']), ' '.join(r['maps']), len(r['spawns']), any(s['hostile'] for s in r['spawns']), ' '.join(r['dialogues']), sum(len(d['nodes']) for d in r['lines']), ' '.join(r['quests']), ' '.join(r['shops']), ' '.join(r['death_flags']), r['talkable'], r['status'], r['file'], ' '.join(r['source'][:4])] for r in recs])
    rows = []
    for r in recs:
        for d in r['lines']:
            for n in d['nodes']:
                rows.append([r['id'], ko(r['name']), '대화', d['dialogue'], n['id'], '', ko(n['text']), en(n['text'])])
                rows += [[r['id'], ko(r['name']), '조건부 대사', d['dialogue'], n['id'], x['cond'], ko(x['text']), en(x['text'])] for x in n['says']]
        rows += [[r['id'], ko(r['name']), '대화 뒤 한마디', x['dialogue'], '', x['cond'], ko(x['text']), en(x['text'])] for x in r['after_lines']]
        rows += [[r['id'], ko(r['name']), '전투', '', '', x['when'], ko(x['text']), en(x['text'])] for x in r['combat_lines'] if x['text']]
        rows += [[r['id'], ko(r['name']), '길에서', x['id'], '', x['cond'], ko(l['text']), en(l['text'])] for x in r['banters'] for l in x['lines'] if l['who'] == r['id']]
        rows += [[r['id'], ko(r['name']), '결말', x['id'], '', x['cond'], ko(x['text']), en(x['text'])] for x in r['epilogue']]
    c.wc(F + '/npc_lines.csv', ['npc', 'name', 'type', 'source_id', 'node', 'condition', 'text_ko', 'text_en'], rows)
    groups, voices = [], []
    for r in recs:
        if r['file'].startswith(F + '/_groups'):
            groups.append(r)
        elif r['file'].startswith(F + '/_voices'):
            voices.append(r)
        else:
            c.w(r['file'], '\n'.join(['# %s (%s)' % (ko(r['name']), r['id']), ''] + body(c, r, F) + talk(c, r, F)))
    for f, t, L in (('_groups', '무리와 이름 없는 인물', groups), ('_voices', '사물·짐승·공용 화자', voices)):
        o = ['# ' + t, '', '대화 상대가 되는 개별 인물이 아닌 사람들이다. 같은 맵에서 이름·대화·세력이 같은 이들을 한 묶음으로 적었다.' if f == '_groups' else '사람이 아니라 물건·짐승·시신이 화자이거나, 어느 세력이든 같은 대화를 쓰는 경우다.', '']
        for r in L:
            o += ['## %s' % r['id'], '', '**%s**%s' % (ko(r['name']), ' — %d명' % len(r['spawns']) if len(r['spawns']) > 1 else ''), ''] + body(c, r, F) + [x.replace('## ', '#### ', 1) if x.startswith('## ') else x.replace('### ', '##### ', 1) if x.startswith('### ') else x for x in talk(c, r, F)]
        c.w('%s/%s.md' % (F, f), '\n'.join(o))
    main = [r for r in recs if r not in groups and r not in voices]
    row = lambda r: [c.link('npc', r['id'], F), ', '.join('`%s`' % x for x in r['factions']), ', '.join(c.link('map', m, F) for m in r['maps'] if m not in DEV_MAPS), len(r['dialogues']), sum(len(d['nodes']) for d in r['lines']), ', '.join(c.link('quest', q, F) for q in list(r['quests'])[:6]) + (' 등 %d' % len(r['quests']) if len(r['quests']) > 6 else ''), '적' if any(s['hostile'] for s in r['spawns']) else '중립' if r['spawns'] else '—', '있음' if r['shops'] else '', r['status']]
    H = ['인물', '세력', '맵', '대화', '대사 노드', '관련 퀘스트', '적으로 나오나', '상점', '상태']
    o = ['# 인물 데이터베이스', '', '인물 %d명(동료 8명 포함), 무리·이름 없는 인물 묶음 %d개(%d명), 사물·짐승·공용 화자 %d개.' % (len(main), len(groups), sum(len(r['spawns']) for r in groups), len(voices)), '',
         '파일: [npcs.json](npcs.json) · [npcs.csv](npcs.csv) · [npc_lines.csv](npc_lines.csv) · [무리](_groups.md) · [사물·짐승·공용 화자](_voices.md)', '',
         '성격과 설정은 데이터에 따로 적힌 곳이 없다. 그래서 대사 원문과 기획 문서 인용만 싣고, 해석은 쓰지 않았다.', '', '## 동료', '', table(H, [row(r) for r in main if r['companion']]), '## 인물', '', table(H, [row(r) for r in main if not r['companion']]),
         '## 묶음', '', table(['묶음', '맵', '수', '대화', '상태'], [[c.link('npc', r['id'], F, ko(r['name'])), ', '.join(c.db.map_name(m) for m in r['maps']), len(r['spawns']), ', '.join(c.link('dlg', d, F) for d in r['dialogues']), r['status']] for r in groups]),
         '## 사물·짐승·공용 화자', '', table(['화자', '대화', '맵'], [[c.link('npc', r['id'], F, ko(r['name'])), ', '.join(c.link('dlg', d, F) for d in r['dialogues']), ', '.join(c.db.map_name(m) for m in r['maps'])] for r in voices])]
    c.w(F + '/README.md', '\n'.join(o))


if __name__ == '__main__':
    import b_dialogue, b_item, b_map
    c = Ctx()
    b_dialogue.build(c); b_item.build(c); b_map.build(c)
    R0 = build(c)
    write(c, R0)
    print(len(R0), collections.Counter(r['status'] for r in R0), sum(len(r['cross_lines']) for r in R0))
    print([r['id'] for r in R0 if r['status'] != S_DONE])
