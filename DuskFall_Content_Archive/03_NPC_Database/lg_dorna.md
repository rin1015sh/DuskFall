# 서기 도르나 (lg_dorna)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 서기 도르나 |
| 영어 이름 | Dorna the Clerk |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_prisoners` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate); [왕을 재판한 사람](../05_Quest_Database/sq_judge.md)(퀘스트 단계 half, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 87,80 | `lg_face_dorna` | 중립 | `lg_home` 그리고 `lg_free_dorna` | [lg_face_dorna](../04_Dialogue_Database/lg_face_dorna.md) | `data/maps/calledan.json:1490` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | (이름 없는 구역 `question_room`) > 심문실과 간수장의 방 | 154,6 | `dorna` | 중립 | 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`) | [lg_dorna](../04_Dialogue_Database/lg_dorna.md) | `data/maps/lightless_gaol.json:117` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 51,13 | `dorna_wait` | 중립 | `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:130` |

겉모습: 인형 설정 `{"accent": "#9a8a6a", "hair": "#3a2a1e", "hair_style": "hair_bun", "outfit_parts": ["shawl"], "skin": "#a87850", "tunic": "#3e4a5a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_dorna` — 이름의 책에 적힘 |
| [`spared_lg_dorna`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_dorna) | 이름의 책 `lg_dorna` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_dorna

전체 분기: [lg_face_dorna](../04_Dialogue_Database/lg_face_dorna.md) · 기획 메모: 광장의 얼굴 — 풀어 준 사람만 선다.

- 언제: 왕도 칼레단의 서기 도르나에게 말 걸기(칸 87,80) — `lg_home` 그리고 `lg_free_dorna`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_dorna.md#node-greet) | 시작 | 도르나가 분수 턱에 종이를 펴 놓고 무언가를 쓰고 있습니다. 묶여 있던 손목에는 천을 감았습니다. 「아홉 번째 사본이에요. 이번엔 숨기지 않고 쓰려고요. 구경하셔도 됩니다.」 | — |

### 대화 lg_dorna

전체 분기: [lg_dorna](../04_Dialogue_Database/lg_dorna.md) · 기획 메모: 판결문을 베낀 서기. 여덟째 자물쇠의 밀랍 본을 준다.

- 언제: 빛 없는 옥의 서기 도르나에게 말 걸기(칸 154,6) — 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_met_dorna`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_dorna.md#node-greet) | 시작 | 의자에 묶인 서기가 당신의 발소리를 듣고 입을 엽니다. 눈은 뜨지도 않습니다. 「열두 번째 묻는 거라면 열두 번째 대답하지요. 베꼈습니다. [b]여덟 부.[/b] 잘 썼어요.」 | `free`, `verdict` |
| [free](../04_Dialogue_Database/lg_dorna.md#node-free) | `greet` 1번 | 그제야 도르나가 눈을 뜹니다. 당신 얼굴을 보고, 그다음에는 손을 봅니다. 등불을 들었는지 살피는 모양입니다. 「[surprise]…아. 그럼 이건 기록에 안 남겠네요.[/surprise]」 | `mold`, `verdict` |
| [verdict](../04_Dialogue_Database/lg_dorna.md#node-verdict) | `greet` 2번; `free` 1번 | 「로엔 하스트 판사가 의식 전날 썼지요. 왕을 피고로 놓고. 원본은 간수장이 태우다 말았어요. 반쪽이 저 화로에 있을 겁니다. 나머지 반은 판사님 머릿속에 있고. 판사님은 물 감옥보다 더 아래 계십니다.」 | `mold` |
| [mold](../04_Dialogue_Database/lg_dorna.md#node-mold) | `free` 2번; `verdict` 1번 | 「하나 더.」 도르나가 혀 밑에서 작은 밀랍 조각을 꺼냅니다. 여태 그걸 입에 물고 말한 모양입니다. 「[proud]증거 보관실 아홉 자물쇠 가운데 [b]여덟째[/b]. 본을 떠 두었어요. 서기는 뭐든 베끼니까요.[/proud]」 | — |
| [again](../04_Dialogue_Database/lg_dorna.md#node-again) | 시작 | 「[tired]손목이 저려요. 그 말은 심문 기록에 꼭 적으라고 했는데 안 적더군요.[/tired]」 | — |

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

> 남의 죄를 또박또박 적었다.

`data/content/name_lines.json:28`
