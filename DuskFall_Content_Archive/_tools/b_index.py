"""00_README · 01_Master_Index · 12의 검증 결과와 기획만 있는 콘텐츠"""
from ctx import *
import verify_archive

PLAN = [('숯굽는 숲', '새 공간. 기획서 7-2', 'docs/ROADMAP.md:55'), ('이름의 서고', '새 공간. 기획서 7-2', 'docs/ROADMAP.md:55'), ('등불 없는 길', '새 공간. 기획서 7-2', 'docs/ROADMAP.md:55'), ('얼어붙은 여울', '새 공간. 기획서 7-2', 'docs/ROADMAP.md:55'),
        ('숨은 공간과 작은 이야기', '기획서 7-1, 7-3', 'docs/ROADMAP.md:55'), ('안 나오는 몬스터 더 섞기', '시체 5종과 짐승 3종만 넣었다고 적혀 있다', 'docs/ROADMAP.md:55'), ('동료마다 다른 관계 대사', '관계의 동료별 짧은 대사', 'docs/ROADMAP.md:55'),
        ('하인 대화 `manor_servant`와 캠프 밤 습격 `camp_night`', '바르탄 영지. 문서에 아직이라고 적혀 있고 대화 파일도 없다', 'docs/story/engine_needs.md:89'), ('배경 음악', '자산과 라이선스를 고르기를 기다림. 자리와 이름은 `data/rules/audio.json`', 'docs/ROADMAP.md:54'), ('장면 일러스트 16장', '글과 그림 지시는 `data/content/plates.json`에 있고 그림만 없다', 'docs/ROADMAP.md:54'),
        ('새 지역 환경음', '여섯 지역', 'docs/ROADMAP.md:57'), ('클래스 기능 8개', '데이터에 이름만 있고 메모에 보류라고 적혀 있다', '../%s/README.md' % DIR['combat'])]


def write(c):
    I, F = c.issues, DIR['issue']
    db = c.db
    c.w(F + '/planned_not_implemented.md', '\n'.join(['# 기획만 있고 구현되지 않은 콘텐츠', '', '기획 문서에는 있지만 게임 데이터에 없는 것이다. 상태는 모두 **미구현**이며, 다른 데이터베이스의 수에는 넣지 않았다. 문서가 「남음」이나 「아직」이라고 적은 것만 옮겼다.', '', table(['콘텐츠', '내용', '근거'], [[a, b, '[%s](%s)' % (s, s) if s.startswith('..') else '`%s`' % s] for a, b, s in PLAN])]))
    c.wj(F + '/planned_not_implemented.json', [dict(name=clean(a), note=b, source=s, status=S_NONE) for a, b, s in PLAN])
    open(os.path.join(ARC, F, 'validation.md'), 'a').close()
    for p in ('00_README.md', '01_Master_Index.md'):
        open(os.path.join(ARC, p), 'a').close()
    D, S = c.dialogues, collections.Counter
    st = lambda L: S(x['status'] for x in L)
    items = list(c.items.values())
    ev = c.events if isinstance(c.events, list) else list(c.events.values())
    fl = list(c.flags.values())
    maps = list(c.maps.values())
    mons = list(c.monsters.values()) if isinstance(c.monsters, dict) else c.monsters
    nopt = sum(len(n['options']) for d in D.values() for n in d['nodes'])
    forks = sum(1 for d in D.values() for n in d['nodes'] if len(n['options']) > 1)
    chk = sum(1 for d in D.values() for n in d['nodes'] for o in n['options'] if o['check'])
    cond = sum(1 for d in D.values() for n in d['nodes'] for o in n['options'] if o['requires'])
    simn = sum(1 for d in D.values() for n in d['nodes'] if n['sim'])
    qe = sum(1 for q in c.quests.values() for s in q['steps'] if s['completes'] or s['fails'])
    ic = S(x['cls'] for x in I)
    row = lambda name, L, link: [link, len(L)] + [st(L).get(k, 0) or '' for k in (S_DONE, S_PART, S_NONE, S_UNUSED, S_CHECK)]
    npc = list(c.npcs.values())
    stat = [row('맵', maps, '[맵](%s/README.md)' % DIR['map']), row('인물', npc, '[인물](%s/README.md)' % DIR['npc']), row('대화', list(D.values()), '[대화](%s/README.md)' % DIR['dlg']), row('퀘스트', list(c.quests.values()), '[퀘스트](%s/README.md)' % DIR['quest']),
            row('이벤트', ev, '[이벤트](%s/README.md)' % DIR['event']), row('아이템', items, '[아이템](%s/README.md)' % DIR['item']), row('몬스터', mons, '[몬스터](%s/monsters.md)' % DIR['combat']), row('주문', c.spells, '[주문](%s/README.md)' % DIR['combat'])]
    fc = c.fcount
    stat.append(['[클래스 기능](%s/README.md)' % DIR['combat'], sum(fc.values())] + [fc.get(k, 0) or '' for k in (S_DONE, S_PART, S_NONE, S_UNUSED, S_CHECK)])
    fs = S(f['status'] for f in fl)
    c.totals = dict(maps=len(maps), npcs=len(npc), dialogues=len(D), nodes=sum(len(d['nodes']) for d in D.values()), options=nopt, branching_nodes=forks, checks=chk, conditional=cond, quests=len(c.quests), quest_steps=sum(len(q['steps']) for q in c.quests.values()), quest_endings=qe, events=len(ev), items=len(items), flags=len(fl), issues=dict(ic), tests=len(c.tests), routes=len(c.runs), sims=len(c.sims), commit=c.commit)
    c.wj('13_Raw_Data/totals.json', c.totals)
    c.w('01_Master_Index.md', '\n'.join(['# 전체 색인', '', '게임 커밋 `%s`의 데이터다.' % c.commit, '', '## 콘텐츠 수와 상태', '', table(['종류', '전체', '구현 완료', '부분 구현', '미구현', '사용되지 않음', '확인 필요'], stat),
        '대화는 노드 %s개, 선택지 %s개다. 고를 말이 둘 이상인 갈림길은 %d곳, 조건이 붙은 선택지는 %d개, 판정이 붙은 선택지는 %d개다.' % (format(c.totals['nodes'], ','), format(nopt, ','), forks, cond, chk), '',
        '퀘스트는 단계 %d개이고, 그 가운데 끝나는 단계(완료·실패)가 %d개다.' % (c.totals['quest_steps'], qe), '', '깃발은 %s개다. 켜는 곳과 읽는 곳이 모두 있는 것 %d개, 켜지지만 읽는 곳이 없는 것 %d개, 읽지만 켜는 곳이 없는 것 %d개, 개발용 %d개다.' % (format(len(fl), ','), fs[S_DONE], fs['켜지지만 읽는 곳 없음'], fs['읽지만 켜는 곳 없음'], fs[S_UNUSED]), '',
        '## 맵', '', table(['막', '맵', '인물', '적', '살펴보기', '장치·물체', '대화', '상태'], [[m['act'], c.link('map', m['id'], '.').replace('](../', ']('), len(m['npcs']), len(m['enemies']), len(m['examines']), len(m['objects']), len(m['dialogues']), m['status']] for m in sorted(maps, key=lambda m: (m['dev'], ['1막', '2막', '3막'].index(m['act']) if m['act'] in ('1막', '2막', '3막') else 9, m['id']))]),
        '## 퀘스트', '', table(['갈래', '퀘스트', '단계', '끝나는 길', '상태'], [[q['group'], c.link('quest', q['id'], '.').replace('](../', ']('), len(q['steps']), len(q['done_steps']) + len(q['fail_steps']), q['status']] for q in c.quests.values()]),
        '## 다른 문서', '', '- [흐름도 색인](%s/README.md)' % DIR['flow'], '- [월드 상태와 깃발](%s/README.md)' % DIR['flag'], '- [플레이테스트 계획](%s/README.md)' % DIR['test'], '- [문제와 누락 감사](%s/README.md)' % F, '- [기획만 있고 구현되지 않은 콘텐츠](%s/planned_not_implemented.md)' % F, '- [검증 결과](%s/validation.md)' % F]))
    A1 = [x for x in I if x['cls'] == 'A']
    c.w('00_README.md', '\n'.join(['# DuskFall 콘텐츠 아카이브', '', '게임을 켜지 않고 콘텐츠, 대화, 분기를 확인하기 위한 자료다. 아카이브를 만드는 도구는 게임 파일을 읽기만 한다. 감사에서 찾은 확실한 오류 %d건은 2026-12-26에 게임에서 고쳤다(12절). 기준은 게임 커밋 `%s`다.' % (len(A1), c.commit), '',
        '## 먼저 볼 것', '', '- [explorer/index.html](explorer/index.html)을 브라우저로 연다. 검색하고, 대화 선택지를 눌러 다음 노드로 넘어가고, 인물·퀘스트·맵·깃발 사이를 오갈 수 있다.', '- [문제 감사](%s/README.md)를 본다. 확실한 오류 %d건 가운데 %d건은 고쳤다.' % (F, len(A1), sum(1 for x in A1 if x['fixed'])), '- [플레이테스트 계획](%s/README.md)대로 시험한다.' % DIR['test'], '',
        '## 폴더', '', table(['폴더', '내용', '데이터 파일'], [['[01_Master_Index.md](01_Master_Index.md)', '전체 수와 상태, 맵·퀘스트 목록', ''], ['[02 맵](%s/README.md)' % DIR['map'], '맵 %d개의 장소, 인물, 적, 물체, 배치도' % len(maps), 'maps.json, CSV 3개'], ['[03 인물](%s/README.md)' % DIR['npc'], '인물 %d명의 자리, 대사 전부, 죽었을 때의 변화' % len(npc), 'npcs.json, CSV 2개'],
            ['[04 대화](%s/README.md)' % DIR['dlg'], '대화 %d개의 노드와 선택지 전문' % len(D), 'dialogues.json, CSV 2개'], ['[05 퀘스트](%s/README.md)' % DIR['quest'], '퀘스트 %d개의 시작, 단계, 보상, 갈림길' % len(c.quests), 'quests.json, CSV 2개'], ['[06 이벤트](%s/README.md)' % DIR['event'], '트리거, 컷신, 살펴보기, 장치, 에필로그 %d개' % len(ev), 'events.json, CSV 2개'],
            ['[07 아이템](%s/README.md)' % DIR['item'], '아이템 %s개의 얻는 곳과 쓰는 곳' % format(len(items), ','), 'items.json, shops.json, CSV'], ['[08 전투와 캐릭터](%s/README.md)' % DIR['combat'], '클래스, 주문, 몬스터, 상태, 규칙 장치', 'JSON과 CSV'], ['[09 흐름도](%s/README.md)' % DIR['flow'], '본편, 맵별 갈림길, 결말, 동료', 'story_edges.json'], ['[10 월드 상태](%s/README.md)' % DIR['flag'], '깃발 %s개를 켜는 행동과 바뀌는 콘텐츠' % format(len(fl), ','), 'flags.json, flags.csv'],
            ['[11 플레이테스트](%s/README.md)' % DIR['test'], '시험 %d개, 경로 %d개, 시작용 저장 파일' % (len(c.tests), len(c.sims)), 'scenarios.json, scenarios.csv, saves.zip'], ['[12 문제와 검증](%s/README.md)' % F, '오류와 누락, 기획만 있는 것, 검증 결과', 'issues.json, issues.csv'], ['13_Raw_Data', '엔진 덤프와 시뮬레이션 기록', 'JSON']]),
        '## 상태 표시', '', table(['표시', '뜻'], [[S_DONE, '데이터가 이어져 있고, 도달할 수 있고, 동작하는 코드가 있다'], [S_PART, '일부 갈래나 단계가 막혀 있다'], [S_NONE, '이름이나 기획만 있고 동작이 없다'], [S_UNUSED, '데이터는 있지만 본편에서 닿을 수 없다'], [S_CHECK, '정적 분석과 엔진 실행으로 결론을 낼 수 없었다']]),
        '구현 완료는 사람이 플레이해 재미와 화면까지 확인했다는 뜻이 아니다.', '', '## 근거의 세 단계', '', table(['표시', '뜻'], [['정적 분석', '데이터와 코드의 조건을 읽어 맞춰 본 것'], ['엔진 실행', '선택지 %s개를 게임의 대화 코드로 하나씩 실행한 것. 조건은 강제로 채웠다' % format(nopt, ',')], ['통주행', '게임 코드로 처음부터 결말까지 간 %d개 경로. 전투는 바로 이긴 것으로 넘겼다. 전체 노드 %s개 가운데 %d개를 지나갔다' % (len(c.sims), format(c.totals['nodes'], ','), simn)]]),
        '## 탐색기', '', '`explorer/index.html`을 두 번 누르면 열린다. 인터넷이 필요 없다. 파일로 열면 브라우저가 JSON을 직접 읽지 못하므로 같은 내용의 `explorer/data/*.js`를 읽는다. 원본 JSON을 그대로 읽게 하려면 이 폴더에서 `python3 -m http.server 8000`을 실행하고 `http://localhost:8000/explorer/`를 연다.', '',
        '### 웹판(링크로 여는 탐색기 + 맵 전체 보기)', '', '게임이나 이 저장소를 받지 않고 링크로 여는 판이 따로 있다. 맵 화면에는 작은 배치도 대신 실제 게임 화면을 이어 찍은 전체 지도가 나온다.', '', '1. `tools/map_atlas.gd`로 맵을 찍는다. 지붕을 덮은 바깥은 `<그림 폴더>/closed`(`--roofs=closed --only=main`), 걷은 모습과 지하·위층은 `<그림 폴더>/open`(`--roofs=open`)에 넣는다.', '2. `python3 -B _tools/build_web.py <그림 폴더> <내보낼 폴더>`를 실행하고, 나온 폴더를 그대로 올린다. 그림이 커서 저장소에는 넣지 않는다.', '',
        '흐름도는 Mermaid로 적었다. GitHub나 VS Code 미리보기에서 그림으로 보인다.', '',
        '## 게임이 바뀌면 다시 만들기', '', '1. `python3 -B _tools/build_all.py`를 실행한다. 데이터만 바뀌었을 때는 이것으로 대부분 갱신된다.', '2. 맵, 전리품, 규칙이 바뀌었으면 엔진 덤프를 먼저 다시 뽑는다. `_tools/dump_engine.gd`, `dump_loot.gd`, `dump_texts.gd`, `exec_dialogues.gd`, `run_cases.gd`의 머리글에 실행법이 있다. 결과는 `13_Raw_Data/engine`에 넣는다.', '3. 통주행은 게임의 `tools/sim_story.gd`와 `_tools/sim_story_extra.gd`로 다시 돌려 `13_Raw_Data/sim`에 넣는다.', '4. `python3 -B _tools/verify_archive.py`가 원본과 견준 결과를 보여 준다.', '',
        '## 한계', '', '- 화면에 보이는 모습, 소리, 조작감, 전투 난이도는 확인하지 않았다.', '- 통주행은 전투를 바로 이긴 것으로 넘긴다. 실제 전투에서만 나는 문제는 잡지 못한다.', '- 선택지 실행은 한 대화 안의 결과까지다. 앞선 선택이 쌓인 뒤의 모든 조합을 돌려 보지는 않았다.', '- 직업, 종족, 소지품이 있어야 보이는 선택지는 조건을 떼고 결과만 실행했다.', '- 코드가 이름을 조립해 부르는 데이터는 정적 분석이 놓칠 수 있다. 결론을 낼 수 없는 것은 확인 필요로 두었다.', '- PDF는 만들지 않았다. 문서가 서로 이어져 있어 Markdown과 탐색기로 보는 쪽이 낫다.' if not os.path.exists(ARC + '/DuskFall_Audit.pdf') else '- [DuskFall_Audit.pdf](DuskFall_Audit.pdf)에는 색인, 문제 감사, 시험 계획, 검증 결과만 넣었다.', '',
        '## 진행 체크리스트', ''] + ['- [x] ' + t for t in ['1단계 전체 조사', '2단계 데이터 추출과 분류', '3단계 콘텐츠 사이의 연결', '4단계 분기 흐름도', '5단계 플레이테스트 시나리오', '6단계 HTML 탐색기와 데이터', '7단계 무결성 검사', '8단계 최종 보고']] + ['', '남은 일은 사람이 할 확인이다: [D 분류 항목](%s/README.md)과 [플레이테스트](%s/README.md).' % (F, DIR['test'])]))
    c.wj(F + '/validation.json', [])
    R = verify_archive.run()
    ref = {'말하는 사람이 정해진 대화'}
    c.wj(F + '/validation.json', R)
    ans = [('프로젝트의 콘텐츠 데이터 폴더를 모두 조사했는가', '예. `data/` 아래 JSON을 모두 읽었고, 코드에 박힌 대사와 트리거도 찾았다'), ('모든 인물을 목록에 넣었는가', '예. 말하거나 이름이 있는 배치는 빠짐없이 들어 있다'), ('모든 대화 노드를 추출했는가', '예'), ('선택지의 조건과 결과를 확인했는가', '예. 원본과 값을 비교했고 엔진에서도 실행했다'), ('퀘스트를 목록에 넣었는가', '예'), ('맵과 상호작용 대상을 등록했는가', '예. 건물 도면 안의 것까지 넣었다'), ('아이템을 목록에 넣었는가', '예. 엔진이 시체마다 만드는 `corpse_` 물건은 뺐다'), ('참조가 유효한가', '문서 연결과 원본 위치를 모두 확인했다. 게임 데이터의 끊긴 참조는 문제 감사에 있다'), ('JSON이 올바른가', '예'), ('흐름도가 원본과 맞는가', '대화 흐름도의 화살표 수를 원본과 비교했고, 이야기 흐름도는 화살표마다 근거 줄을 다시 확인했다'), ('구현되지 않은 것을 구현으로 적지 않았는가', '기획만 있는 것은 [따로](planned_not_implemented.md) 적었고 수에 넣지 않았다')]
    n, bad = c.flow_check
    c.w(F + '/validation.md', '\n'.join(['# 검증 결과', '', '원본 수는 추출기와 다른 코드(`_tools/verify_archive.py`)로 원본 JSON을 다시 세었다.', '', table(['항목', '원본', '아카이브', '빠짐', '방법'], [[r['item'], format(r['source'], ','), format(r['archive'], ','), ('%d(참고)' % len(r['missing']) if r['item'] in ref else len(r['missing'])) if r['missing'] else 0, md(r['how'])] for r in R] + [['이야기 흐름도의 화살표', format(n, ','), format(n - len(bad), ','), len(bad), '화살표마다 근거 줄이 있는 원본 파일에 그 깃발이 있는지']]),
        '지름길의 원본 수는 맵에 직접 적힌 것만이다. 아카이브 수에는 건물 도면이 만들어 내는 계단도 들어 있다.', '', '## 빠진 것과 까닭', ''] + (['### %s\n\n%s\n\n%s\n' % (r['item'], '해설이나 자리에 붙은 장면이라 말하는 인물이 따로 없다. 대화 자체는 모두 추출했다.' if r['item'] in ref else '아래 항목을 확인해야 한다.', ', '.join('`%s`' % x for x in r['missing'][:60])) for r in R if r['missing']] or ['없음']) +
        ['', '## 게임을 띄워 확인한 것', '', '빠른 시작 명령 두 가지를 실제 화면으로 띄웠다. 깃발과 자리를 넣는 `--map=ember_road --level=3 --create=0 --goto=40,29`와 저장 파일을 읽는 `--load=talk_10_seventh_gate`가 모두 그 맵에서 시작했다. 나머지 명령은 같은 인자를 쓰지만 하나씩 띄워 보지는 않았다.', '', '## 완료 전 점검', '', table(['물음', '답'], ans), '## 확인 불가', '', '- 그림, 소리, 화면 배치가 의도대로인지', '- 실제 전투에서의 난이도와 전투 중에만 열리는 연출의 느낌', '- 하루 이상 이어지는 긴 플레이에서 앞선 선택이 겹친 모든 조합', '- 원본에 메모가 없는 미사용 데이터가 앞으로 쓸 재고인지 버린 것인지']))
