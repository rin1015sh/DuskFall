# 재망토 하벨 (lg_havel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 하벨 |
| 영어 이름 | Havel of the Ashcloaks |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_prisoners`, `lg_freed_fighter` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner), [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 하오체 · 옛 신분의 말. 남성·연장자만(2026-12-18 결정) · 오드릭(공석), 브렉, 페란, 하스킨, 욜, 가브, 하벨, 로엔 · `docs/story/VOICE_GUIDE.md:129`
- · 하벨·가브·욜(하오체 남성) · 하벨 = 끊어 보고하는 군인, 가브 = 외운 문답, 욜 = 확신에 찬 순례자 · `docs/story/VOICE_GUIDE.md:349`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 67,79 | `lg_face_havel` | 중립 | `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) | [lg_face_havel](../04_Dialogue_Database/lg_face_havel.md) | `data/maps/calledan.json:1487` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 > 옥사 | 20,6 | `havel` | 중립 | 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`) | [lg_havel](../04_Dialogue_Database/lg_havel.md) | `data/maps/lightless_gaol.json:26` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 53,14 | `havel_wait` | 중립 | `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:169` |

겉모습: 인형 설정 `{"accent": "#8a4a2a", "hair": "#4a4440", "outfit_parts": ["glove_left"], "skin": "#b88860", "tunic": "#5a5450"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`, `res://assets/actors/monsters/raider_archer.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_havel` — 이름의 책에 적힘 |
| [`spared_lg_havel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_havel) | 이름의 책 `lg_havel` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_havel

전체 분기: [lg_face_havel](../04_Dialogue_Database/lg_face_havel.md) · 기획 메모: 광장의 얼굴 — 풀어 준 사람만 선다.

- 언제: 왕도 칼레단의 재망토 하벨에게 말 걸기(칸 67,79) — `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_havel.md#node-greet) | 시작 | 하벨이 분수에 등을 기대고 광장의 문을 하나씩 살펴보다가, 해시계탑에서 눈을 멈춥니다. 「[sad]저기, 열렸소. 저기도 열렸소. 닫힌 게 하나 남았소. …[slow]딸을 찾았소.[/slow] 빵을 굽더군. 손이 나보다 거칠었소. 나를 보고 웃었고.[/sad]」 | — |

### 대화 lg_havel

전체 분기: [lg_havel](../04_Dialogue_Database/lg_havel.md) · 기획 메모: 풀어 주면 배수로 싸움에 함께 선다(allies).

- 언제: 빛 없는 옥의 재망토 하벨에게 말 걸기(칸 20,6) — 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_met_havel`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_havel.md#node-greet) | 시작 | 기사 한 사람이 벽에 기대앉아 있습니다. 발목에는 쇠고랑을 찼고, 어깨에 두른 망토에는 재가 묻어 있습니다. 「등불 없이 왔군. 간수는 아니고. 밖은 며칠 지났소? 스무 밤까지 세고 그만뒀소.」 | `fight`, `years` |
| [years](../04_Dialogue_Database/lg_havel.md#node-years) | `greet` 1번 | 하벨은 뭐라고 말하려다가 그냥 입을 다뭅니다. 발목의 사슬이 한 번 짤그락거립니다. 「[sad]딸이 여섯 살이었소.[/sad]」 천장에서 물이 몇 방울 떨어지고 나서야 다음 말이 들립니다. 「[sad][slow]…이제 나하고 나이가 엇비슷하겠군.[/slow][/sad]」 | `fight` |
| [fight](../04_Dialogue_Database/lg_havel.md#node-fight) | `greet` 2번; `years` 1번 | 「[stern]성문을 닫으라는 명이었소. 밖에 피난민 삼백. [b]안 닫았소.[/b] 그래서 여기요.[/stern]」 하벨이 사슬을 끌며 당신 쪽으로 발목을 뻗습니다. 「칼만 주시오. 어느 문이든 다시 서겠소.」 | — |
| [again](../04_Dialogue_Database/lg_havel.md#node-again) | 시작 | 「족쇄는 저 고리에 걸려 있소. 조용히. 사슬은 소리가 크니까.」 | — |

### 대화 lg_waiting

전체 분기: [lg_waiting](../04_Dialogue_Database/lg_waiting.md) · 기획 메모: 풀려난 이들이 배수로에서 함께 쓰는 말.

- 언제: 빛 없는 옥의 노래꾼 시에나에게 말 걸기(칸 51,11) — `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`)
- 언제: 빛 없는 옥의 빵장수 파벨에게 말 걸기(칸 54,12) — `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`)
- 언제: 빛 없는 옥의 심부름꾼 미로에게 말 걸기(칸 52,12) — `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`)
- 언제: 빛 없는 옥의 서기 도르나에게 말 걸기(칸 51,13) — `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`)
- 언제: 빛 없는 옥의 등지기 베라에게 말 걸기(칸 54,10) — `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`)
- 언제: 빛 없는 옥의 재망토 하벨에게 말 걸기(칸 53,14) — `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`)
- 언제: 빛 없는 옥의 판사 로엔 하스트에게 말 걸기(칸 52,10) — `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_waiting.md#node-greet) | 시작 | 물소리가 나는 곳 옆에 사람들이 등을 맞대고 앉아 있습니다. 등불은 없습니다. 그래도 숨소리만 듣고 옆에 누가 있는지 다 아는 모양입니다. | `plan` |
| [plan](../04_Dialogue_Database/lg_waiting.md#node-plan) | `greet` 1번 | 어둠 속에서 누군가 시험 삼아 숨을 크게 들이쉬는 소리가 납니다. 「[whisper]…네 번이면 돼요.[/whisper] 감개는 물 건너예요. 우리는 문 앞에 붙어 있을게요.」 | — |

## 이름의 책에 적히는 줄(죽으면)

> 벽에 날짜를 긋다가 그만두었다.

`data/content/name_lines.json:29`
