# 물에 묻힌 종장이 하겐 (hagen_rote)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 물에 묻힌 종장이 하겐 |
| 영어 이름 | Hagen Rote, the Drowned Bellfounder |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `db_pit` |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 처음 태도 | 적 |
| 전투 능력 | [물에 묻힌 종장이 하겐](../08_Combat_and_Character_Database/monsters.md#hagen_rote) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done), [`dead_hagen_rote`](../10_World_State_and_Flags/flags_def.md#dead_hagen_rote)이(가) 켜진다. |
| 관련 퀘스트 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md)(퀘스트 단계 fought, 퀘스트 단계 rests) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 역사**: 올루네의 저녁 종을 부어 온 종장이 마을. 15년 전 모든 저녁 종이 한꺼번에 울린 날 구덩이의 큰 종이 멈추지 않았고, 소리가 닿은 이들이 하나씩 굳기 시작했다. 촌장 오다의 말로 종장이 하겐이 수문을 닫아 마을째 물에 묻었다. 쉰둘이 못 나왔다. 오다는 15년 동안 "도둑이 수문을 망가뜨렸다"고 말해 왔다. `docs/content_expansion/DESIGN.md:28`
- · 2 · 수문을 닫은 손 `sq_who_closed` · 종골 · 조사·추리 · 수문 장부 · 하겐의 편지 · 레나가 본 등불 · 밝힘 / 덮음 / 스스로 말하게 함 · 촌장이 떠나거나 남음 · 종장이의 앞치마 · `docs/content_expansion/DESIGN.md:67`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 종 구덩이 > 종 구덩이 | 148,16 | `hagen_rote` | 적 | 꺼짐(`db_hagen_done`) | [db_hagen](../04_Dialogue_Database/db_hagen.md) | `data/maps/drowned_bells.json:129` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) | 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [db_hagen](../04_Dialogue_Database/db_hagen.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(quiet)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_a`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_b`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`pit_crier`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 fought<br>마을 사람 말 `gossip_drowned_bells_10` — 마을 사람 말(꺼져 있어야 함)<br>마을 사람 말 `gossip_drowned_bells_11` — 마을 사람 말 |
| [`dead_hagen_rote`](../10_World_State_and_Flags/flags_def.md#dead_hagen_rote) | 이름의 책 `hagen_rote` — 이름의 책에 적힘 |
| [`spared_hagen_rote`](../10_World_State_and_Flags/flags_stuv.md#spared_hagen_rote) | 이름의 책 `hagen_rote` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [db_hagen/peace](../04_Dialogue_Database/db_hagen.md#node-peace) | 평화: 세력 `db_pit` 전체이(가) 중립이 됨 |
| [db_hagen/rage](../04_Dialogue_Database/db_hagen.md#node-rage) | **전투 시작/적대**: 세력 `db_pit` |

## 상황별 대사 전문

### 대화 db_hagen

전체 분기: [db_hagen](../04_Dialogue_Database/db_hagen.md) · 기획 메모: 보스. 증거나 말로 재우거나 싸운다. 바닥의 종이 그의 십오 년이다.

- 언제: 종골의 물에 묻힌 종장이 하겐에게 말 걸기(칸 148,16) — 꺼짐(`db_hagen_done`)
- 언제: 구역 진입: 종골 구역 「종 구덩이」(`bell_pit`) · 필요한 인물 `hagen_rote` — 꺼짐(`db_hagen_done`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/db_hagen.md#node-greet) | 시작 | 구덩이 바닥에 커다란 [gold]종[/gold]이 기울어져 있고, 물에 불은 노인이 두 손으로 추를 붙들고 당깁니다. 노인이 추를 놓칠 때마다 종이 웁니다. 뒤꿈치로 버틴 자리는 돌인데도 움푹 파였으니, 아주 오랫동안 이러고 있었던 게 분명합니다. 「[tired]…오다? 수문, 아직인가? 조금만. [slow]조금만 더 붙들어.[/slow][/tired]」 | `peace`, `pull`, `rage`, `tl_last_note` |
| [pull](../04_Dialogue_Database/db_hagen.md#node-pull) | `greet` 5번 | 쇠는 얼음처럼 차갑습니다. 그래도 둘이 당기니 추가 한 뼘쯤 움직입니다. 노인이 고개를 돌려 당신의 얼굴을 보는데, 아무래도 기다리던 얼굴이 아닌 것 같습니다. 「[surprise]…그럼, 오다는? 물은? [fade]저 물은 누가—[/fade][/surprise]」 노인은 천장을 올려다봅니다. 전에는 물이 차 있던 자리입니다. | `peace`, `rage`, `tl_hold` |
| [peace](../04_Dialogue_Database/db_hagen.md#node-peace) | `greet` 1번; `greet` 2번 성공; `greet` 3번 성공; `greet` 4번 성공; `pull` 1번 성공; `tl_last_note` 1번 | 노인의 굽은 손가락이 하나씩 펴지더니, 마침내 손이 추에서 떨어집니다. 「…[slow]그럼 다 올라갔나.[/slow]」 노인은 대답을 기다리지 않습니다. 구덩이 안에 서 있던 이들이 차례로 바닥에 앉고, 하겐이 맨 마지막으로 앉습니다. 종에 등을 기댄 모습이, 꼭 하루 일을 마친 사람 같습니다. | — |
| [rage](../04_Dialogue_Database/db_hagen.md#node-rage) | `greet` 2번 실패; `greet` 3번 실패; `greet` 4번 실패; `greet` 6번; `greet` 7번 실패; `pull` 1번 실패 | 「아니야. 수문은 아직 열려 있어. [shake]애들이 계단에 있다고![/shake] [shout]염병할, 아직 시간이 있어![/shout]」 추가 벽을 치자, 물 한 방울 없는 구덩이에 물소리가 차오릅니다. 망자들이 하나둘 고개를 듭니다. | 끝 |
| [tl_last_note](../04_Dialogue_Database/db_hagen.md#node-tl_last_note) | `greet` 7번 성공 | 노인의 손이 당신의 음을 따라 천천히 내려옵니다. 평생 종을 만든 사람이니, 그것이 종이 멎을 때 나는 소리라는 걸 귀가 먼저 알아들었을 겁니다. 추는 저 혼자 한 번 흔들리지만, [slow]이번에는 벽에 닿지 않습니다.[/slow] | `peace` |
| [tl_hold](../04_Dialogue_Database/db_hagen.md#node-tl_hold) | `pull` 3번 성공 | 쇠가 당신의 가슴을 밀어붙입니다. 버티면 또 밀고, 그래도 버티자 마침내 더는 밀지 않습니다. 종소리가 빠져나간 구덩이는 조용합니다. 노인이 당신의 어깨를 툭툭 두드려 줍니다. 일 잘하는 일꾼에게 하던 버릇인 모양입니다. | `peace` |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「하겐 — 우물이 끓는다」 | 이 종은 아직 덜 식었어. | `data/monsters/hagen_rote.json:1` |

## 이름의 책에 적히는 줄(죽으면)

> 자기가 부은 종 밑에서 십오 년을 버텼다.

`data/content/name_lines.json:17`
