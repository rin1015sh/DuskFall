# DuskFall 콘텐츠 아카이브

게임을 켜지 않고 콘텐츠, 대화, 분기를 확인하기 위한 자료다. 아카이브를 만드는 도구는 게임 파일을 읽기만 한다. 감사에서 찾은 확실한 오류 8건은 2026-12-26에 게임에서 고쳤다(12절). 기준은 게임 커밋 `797bcde1`다.

## 먼저 볼 것

- [explorer/index.html](explorer/index.html)을 브라우저로 연다. 검색하고, 대화 선택지를 눌러 다음 노드로 넘어가고, 인물·퀘스트·맵·깃발 사이를 오갈 수 있다.
- [문제 감사](12_Issues_and_Validation/README.md)를 본다. 확실한 오류 8건 가운데 8건은 고쳤다.
- [플레이테스트 계획](11_Playtest_Scenarios/README.md)대로 시험한다.

## 폴더

| 폴더 | 내용 | 데이터 파일 |
|---|---|---|
| [01_Master_Index.md](01_Master_Index.md) | 전체 수와 상태, 맵·퀘스트 목록 | — |
| [02 맵](02_World_and_Maps/README.md) | 맵 41개의 장소, 인물, 적, 물체, 배치도 | maps.json, CSV 3개 |
| [03 인물](03_NPC_Database/README.md) | 인물 358명의 자리, 대사 전부, 죽었을 때의 변화 | npcs.json, CSV 2개 |
| [04 대화](04_Dialogue_Database/README.md) | 대화 475개의 노드와 선택지 전문 | dialogues.json, CSV 2개 |
| [05 퀘스트](05_Quest_Database/README.md) | 퀘스트 69개의 시작, 단계, 보상, 갈림길 | quests.json, CSV 2개 |
| [06 이벤트](06_Event_Database/README.md) | 트리거, 컷신, 살펴보기, 장치, 에필로그 1598개 | events.json, CSV 2개 |
| [07 아이템](07_Item_and_Equipment_Database/README.md) | 아이템 1,045개의 얻는 곳과 쓰는 곳 | items.json, shops.json, CSV |
| [08 전투와 캐릭터](08_Combat_and_Character_Database/README.md) | 클래스, 주문, 몬스터, 상태, 규칙 장치 | JSON과 CSV |
| [09 흐름도](09_Story_Flowcharts/README.md) | 본편, 맵별 갈림길, 결말, 동료 | story_edges.json |
| [10 월드 상태](10_World_State_and_Flags/README.md) | 깃발 1,770개를 켜는 행동과 바뀌는 콘텐츠 | flags.json, flags.csv |
| [11 플레이테스트](11_Playtest_Scenarios/README.md) | 시험 770개, 경로 16개, 시작용 저장 파일 | scenarios.json, scenarios.csv, saves.zip |
| [12 문제와 검증](12_Issues_and_Validation/README.md) | 오류와 누락, 기획만 있는 것, 검증 결과 | issues.json, issues.csv |
| 13_Raw_Data | 엔진 덤프와 시뮬레이션 기록 | JSON |

## 상태 표시

| 표시 | 뜻 |
|---|---|
| 구현 완료 | 데이터가 이어져 있고, 도달할 수 있고, 동작하는 코드가 있다 |
| 부분 구현 | 일부 갈래나 단계가 막혀 있다 |
| 미구현 | 이름이나 기획만 있고 동작이 없다 |
| 사용되지 않음 | 데이터는 있지만 본편에서 닿을 수 없다 |
| 확인 필요 | 정적 분석과 엔진 실행으로 결론을 낼 수 없었다 |

구현 완료는 사람이 플레이해 재미와 화면까지 확인했다는 뜻이 아니다.

## 근거의 세 단계

| 표시 | 뜻 |
|---|---|
| 정적 분석 | 데이터와 코드의 조건을 읽어 맞춰 본 것 |
| 엔진 실행 | 선택지 4,383개를 게임의 대화 코드로 하나씩 실행한 것. 조건은 강제로 채웠다 |
| 통주행 | 게임 코드로 처음부터 결말까지 간 16개 경로. 전투는 바로 이긴 것으로 넘겼다. 전체 노드 3,190개 가운데 1461개를 지나갔다 |

## 탐색기

`explorer/index.html`을 두 번 누르면 열린다. 인터넷이 필요 없다. 파일로 열면 브라우저가 JSON을 직접 읽지 못하므로 같은 내용의 `explorer/data/*.js`를 읽는다. 원본 JSON을 그대로 읽게 하려면 이 폴더에서 `python3 -m http.server 8000`을 실행하고 `http://localhost:8000/explorer/`를 연다.

### 몬스터 외형

몬스터 탭은 게임이 쓰는 모습을 앞·옆·뒤·공격 네 자세로 보여 준다. 그림은 `explorer/monsters.webp` 한 장이다. 몬스터를 더하거나 겉모습을 바꾸면 `_tools/b_monster_art.py` 머리글대로 다시 찍는다.

### 웹판(링크로 여는 탐색기 + 맵 전체 보기)

게임이나 이 저장소를 받지 않고 링크로 여는 판이 따로 있다. 맵 화면에는 작은 배치도 대신 실제 게임 화면을 이어 찍은 전체 지도가 나온다.

1. `tools/map_atlas.gd`로 맵을 찍는다. 지붕을 덮은 바깥은 `<그림 폴더>/closed`(`--roofs=closed --only=main`), 걷은 모습과 지하·위층은 `<그림 폴더>/open`(`--roofs=open`)에 넣는다.
2. `python3 -B _tools/build_web.py <그림 폴더> <내보낼 폴더>`를 실행하고, 나온 폴더를 그대로 올린다. 그림이 커서 저장소에는 넣지 않는다.

흐름도는 Mermaid로 적었다. GitHub나 VS Code 미리보기에서 그림으로 보인다.

## 게임이 바뀌면 다시 만들기

1. `python3 -B _tools/build_all.py`를 실행한다. 데이터만 바뀌었을 때는 이것으로 대부분 갱신된다.
2. 맵, 전리품, 규칙이 바뀌었으면 엔진 덤프를 먼저 다시 뽑는다. `_tools/dump_engine.gd`, `dump_loot.gd`, `dump_texts.gd`, `exec_dialogues.gd`, `run_cases.gd`의 머리글에 실행법이 있다. 결과는 `13_Raw_Data/engine`에 넣는다.
3. 통주행은 게임의 `tools/sim_story.gd`와 `_tools/sim_story_extra.gd`로 다시 돌려 `13_Raw_Data/sim`에 넣는다.
4. `python3 -B _tools/verify_archive.py`가 원본과 견준 결과를 보여 준다.

## 한계

- 화면에 보이는 모습, 소리, 조작감, 전투 난이도는 확인하지 않았다.
- 통주행은 전투를 바로 이긴 것으로 넘긴다. 실제 전투에서만 나는 문제는 잡지 못한다.
- 선택지 실행은 한 대화 안의 결과까지다. 앞선 선택이 쌓인 뒤의 모든 조합을 돌려 보지는 않았다.
- 직업, 종족, 소지품이 있어야 보이는 선택지는 조건을 떼고 결과만 실행했다.
- 코드가 이름을 조립해 부르는 데이터는 정적 분석이 놓칠 수 있다. 결론을 낼 수 없는 것은 확인 필요로 두었다.
- PDF는 만들지 않았다. 문서가 서로 이어져 있어 Markdown과 탐색기로 보는 쪽이 낫다.

## 진행 체크리스트

- [x] 1단계 전체 조사
- [x] 2단계 데이터 추출과 분류
- [x] 3단계 콘텐츠 사이의 연결
- [x] 4단계 분기 흐름도
- [x] 5단계 플레이테스트 시나리오
- [x] 6단계 HTML 탐색기와 데이터
- [x] 7단계 무결성 검사
- [x] 8단계 최종 보고

남은 일은 사람이 할 확인이다: [D 분류 항목](12_Issues_and_Validation/README.md)과 [플레이테스트](11_Playtest_Scenarios/README.md).
