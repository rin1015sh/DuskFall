# 보르스 데일 (bors)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 보르스 데일 |
| 영어 이름 | Bors Dale |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors)이(가) 켜진다. |
| 관련 퀘스트 | [일곱째 관문](../05_Quest_Database/cq_torvan.md)(퀘스트 단계 bors_dead, 퀘스트 단계 given, 퀘스트 단계 killed, 퀘스트 단계 order, 퀘스트 단계 spared) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 토르방 — 관문 폐쇄 명령의 출처 · **받아들이되 고침** · 명령은 천문원 경고를 들고 온 왕실 기사 **마로크 엘스**(지금의 재망토 기사단장)가 전함. 경고는 **반만 사실** — 그 시각 빠져나온 이 중 소수만 낙인을 지녔다. 토르방은 반쪽짜리 진실 때문에 문을 닫았다. 1막 옛 대장 보르스 데일은 "명령은 위에서 왔다"까지만 알고, 그 위가 마로크라는 건 1막 매복/2막 재망토 야영지에서 이어짐 · `docs/story/00_overview.md:294`
- 등장: 피난민들(중립 NPC 무리 — 바크만), 과부 이다(인간, friendly), 늙은 보르스 데일(인간 퇴역 경비대장, indifferent, 술에 취함), 앓는 아이 미오와 그 어머니(friendly), 레오닉(→[1-15]) `docs/story/01_act1.md:354`
- [C-토르방-1] 옛 대장 — 보르스 데일이 장례 천막 뒤에서 술에 취해 있다. `torvan_in_party`일 때 그가 토르방을 알아본다. `docs/story/01_act1.md:359`
- 계기: 보르스 데일 클릭 `docs/story/companions.md:49`
- 등장: 보르스 데일(인간 퇴역 경비대장, indifferent, 세력 없음 — 간이 썩어 저녁의 집에 들어가려 함) `docs/story/companions.md:51`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 40,120 | `bors` | 중립 | `act1_refugees_saved` 그리고 `torvan_captain_spared` | [st_bors_mill](../04_Dialogue_Database/st_bors_mill.md) | `data/maps/amber_fields.json:849` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 49,101 | `bors` | 중립 | 꺼짐(`torvan_captain_killed`) | [torvan_bors](../04_Dialogue_Database/torvan_bors.md) | `data/maps/vartan_march.json:614` |

**장면 인물로 놓인 자리**

| 맵 | 칸 | 조건 | 원본 |
|---|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 43,13 | `torvan_captain_given` | `data/maps/seventh_gate.json:968` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors) | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 bors_dead<br>이름의 책 `bors` — 이름의 책에 적힘 |
| [`spared_bors`](../10_World_State_and_Flags/flags_stuv.md#spared_bors) | 이름의 책 `bors` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 st_bors_mill

전체 분기: [st_bors_mill](../04_Dialogue_Database/st_bors_mill.md)

- 언제: 호박 평원의 보르스 데일에게 말 걸기(칸 40,120) — `act1_refugees_saved` 그리고 `torvan_captain_spared`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_bors_mill.md#node-greet) | 시작 | 「[grin]뭘 봐. 물이야, 물. 냄새 맡아 봐. 염병, 나도 못 믿겠어.[/grin]」 보르스가 술병을 흔듭니다. 정말로 물입니다. | `q0`, `q1` |
| [q0](../04_Dialogue_Database/st_bors_mill.md#node-q0) | `greet` 1번; `q1` 1번 | 「하르크 그놈이 안 죽이고 갔잖아. 그럼 살아야지, 어떡해. 간이 썩어도 물은 들어가더라.」 | `q1` |
| [q1](../04_Dialogue_Database/st_bors_mill.md#node-q1) | `greet` 2번; `q0` 1번 | 「거기 가면 안 아프다며. [tired]…안 아프면 그날을 까먹을 것 같아서.[/tired] 됐고, 저리 가. 물맛 떨어져.」 | `q0` |

### 대화 torvan_bors

전체 분기: [torvan_bors](../04_Dialogue_Database/torvan_bors.md) · 기획 메모: [C-토르방-1] 바르탄 캠프 장례 천막 뒤의 옛 대장 보르스 데일. 토르방 동행 필요. 명령의 출처(마로크 엘스)와 대장의 운명.

- 언제: 바르탄 영지의 보르스 데일에게 말 걸기(칸 49,101) — 꺼짐(`torvan_captain_killed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`torvan_captain_spared` 또는 `torvan_captain_given`)이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/torvan_bors.md#node-greet) | 시작 | 늙은 남자 하나가 술병을 끌어안고 천막 기둥에 기대 있습니다. 「[shout]염병, 뭐야.[/shout] 술 없으면 꺼져.」 그러다 무엇을 알아봤는지 눈을 가늘게 뜹니다. 「[wary]잠깐. 그 턱. 하르크? 일곱째 관문의 꼬마 하르크?[/wary]」 | `leave`, `torvan` |
| [torvan](../04_Dialogue_Database/torvan_bors.md#node-torvan) | `greet` 1번 | 토르방: 「[surprise]…대장.[/surprise]」 그 한마디에 보르스가 켁켁거리며 웃습니다. 「[grin]개새끼, 살아 있었네. 나도 안 뒈졌다. 둘 다 더럽게 재수도 없지.[/grin]」 보르스가 끌어안고 있던 술병을 내밉니다. 「[grin]마셔. 15년 만이다.[/grin]」 | `choice`, `house`, `order` |
| [order](../04_Dialogue_Database/torvan_bors.md#node-order) | `torvan` 1번 | 「[angry]내가 내렸지. 이 주둥이로. 근데 거기 처넣어 준 건 위야. 재 망토 두른 왕실 기사 놈들이 천문원 봉인 찍힌 명령서를 들고 왔어. '지금 나오는 자는 왕의 씨앗을 품는다. 문을 닫아라.' 밑에 [b]마로크 엘스[/b]라고 써 있더라.[/angry]」 보르스가 그 이름을 말하고는 바닥에 침을 뱉습니다. 「[grin]그 새끼 지금 재망토 우두머리라며. 평생 남의 집 문만 닫고 다녀.[/grin]」 | `ashcloak`, `choice` |
| [ashcloak](../04_Dialogue_Database/torvan_bors.md#node-ashcloak) | `order` 1번 | 「[grin]아직도 그 지랄이야? 손등 까 보고 활 쏘고?[/grin]」 웃던 보르스의 눈이 토르방의 손등에서 멎습니다. 거기 있는 [gold]반원[/gold]을 본 겁니다. 얼굴에서 웃음이 싹 가십니다. 「[surprise]…너도냐, 하르크. 너도 그 씨앗이야? 염병. 그럼 그날 문은 뭐 하러 닫았어. [fade]뭐 하러.[/fade][/surprise]」 | `choice` |
| [house](../04_Dialogue_Database/torvan_bors.md#node-house) | `torvan` 2번 | 「[tired]어, 간다. 간이 썩었대. 저 수사 놈 말이, 거기 가면 안 아프대. 시간이 안 가서.[/tired]」 보르스가 술을 한 모금 넘기고 얼굴을 찡그립니다. 「[tired]멈춘 채로 사는 게 사는 거냐고? 밤새 피 토해 보고 말해.[/tired]」 | `choice` |
| [choice](../04_Dialogue_Database/torvan_bors.md#node-choice) | `torvan` 3번; `order` 2번; `ashcloak` 1번; `house` 1번 | 「[angry]뭘 꼬나봐. 뽑게? 애비란 새끼가 제 딸 면전에 문을 처닫아 놓고, 이제 와서 나한테?[/angry]」 토르방의 손은 벌써 칼자루에 가 있습니다. 그런데 목소리는 오히려 더 낮아집니다. 토르방: 「[shake]…시발.[/shake] 그 애 얘기는 하지 마라.」 보르스가 먼저 눈을 돌립니다. 토르방은 칼을 뽑지도 놓지도 않은 채 당신을 봅니다. 당신의 말을 기다리는 것 같습니다. | `given`, `killed`, `spared`, `spared_cold` |
| [killed](../04_Dialogue_Database/torvan_bors.md#node-killed) | `choice` 1번 | 칼이 다 뽑히기도 전에 보르스가 술병을 내려놓습니다. 넘어지지 않게, 아주 조심스럽게 놓습니다. 「[sad]염병, 손은 왜 떠냐, 꼬마. 그날은 [b]한 번에[/b] 닫더니.[/sad]」 [red]그다음은 금방 끝났습니다.[/red] 토르방은 칼을 닦고, 다 닦은 칼을 또 닦습니다. 천막 밖에서는 누가 밥 먹으라고 소리치고 있습니다. | 끝 |
| [spared](../04_Dialogue_Database/torvan_bors.md#node-spared) | `choice` 2번 성공 | 토르방이 칼자루에서 손을 뗍니다. 얼마나 세게 쥐었는지 손바닥에 자국이 하얗게 남았습니다. 토르방: 「…술 끊어, 대장. 끊고 오래 살아. [b]봐주는 거 아니다.[/b]」 | 끝 |
| [spared_cold](../04_Dialogue_Database/torvan_bors.md#node-spared_cold) | `choice` 2번 실패 | 토르방: 「[stern]도구는 입이 없다. 이 사람은 [b]입으로[/b] 시켰다.[/stern]」 토르방은 그렇게 말하고 돌아섭니다. 그래도 칼은 뽑지 않았습니다. 그 등에 대고 보르스가 말합니다. 「[sad][slow]미안하다, 하르크.[/slow][/sad]」 토르방은 걸음을 멈추지 않습니다. | 끝 |
| [given](../04_Dialogue_Database/torvan_bors.md#node-given) | `choice` 3번 | 토르방: 「…가서 아프지 마쇼, 대장. 거기 가면 누굴 보게 될지 모르니까.」 보르스가 그 말에 웃다가, 뭔가 떠올랐는지 웃음을 멈춥니다. 「[surprise]…관문 마을도 [fade]저 안에 있지.[/fade][/surprise]」 토르방은 대답하지 않습니다. 보르스의 병에 남아 있던 술이 바닥으로 쏟아집니다. | 끝 |
| [leave](../04_Dialogue_Database/torvan_bors.md#node-leave) | `greet` 2번 | 「[angry]그럼 꺼져. 술도 없이 와서 지랄이야.[/angry]」 | 끝 |
| [settled](../04_Dialogue_Database/torvan_bors.md#node-settled) | 시작 | 보르스가 병마개를 도로 막습니다. 「할 말은 다 했다. 하르크 저 새끼 밥이나 챙겨 먹여. 안 챙기면 굶는 놈이야.」 | 끝 |

## 이름의 책에 적히는 줄(죽으면)

> 헌납 줄의 앞쪽에 서 있던 사람.

`data/content/name_lines.json:8`
