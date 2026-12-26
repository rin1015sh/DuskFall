# 심부름꾼 미로 (lg_miro)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 심부름꾼 미로 |
| 영어 이름 | Miro the Runner |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_prisoners` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate, 퀘스트 단계 six) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 돌아오는 사람(⑥)**: 뱃사공 아이 **핌** — 2막 하루장터의 심부름꾼, 3막 해시계탑에서 종골의 종을 울려 준다. `docs/content_expansion/DESIGN.md:31`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 62,78 | `lg_face_miro` | 중립 | `lg_home` 그리고 `lg_free_miro` | [lg_face_miro](../04_Dialogue_Database/lg_face_miro.md) | `data/maps/calledan.json:1489` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 > 옥사 | 41,7 | `miro` | 중립 | 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`) | [lg_miro](../04_Dialogue_Database/lg_miro.md) | `data/maps/lightless_gaol.json:91` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 52,12 | `miro_wait` | 중립 | `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:104` |

겉모습: 인형 설정 `{"accent": "#a84038", "hair": "#2e241c", "hair_style": "hair_messy", "outfit_parts": ["scarf"], "skin": "#c8a080", "tunic": "#4a5a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_miro` — 이름의 책에 적힘 |
| [`spared_lg_miro`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_miro) | 이름의 책 `lg_miro` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_miro

전체 분기: [lg_face_miro](../04_Dialogue_Database/lg_face_miro.md) · 기획 메모: 광장의 얼굴 — 풀어 준 사람만 선다.

- 언제: 왕도 칼레단의 심부름꾼 미로에게 말 걸기(칸 62,78) — `lg_home` 그리고 `lg_free_miro`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_miro.md#node-greet) | 시작 | 똑똑똑. 미로가 기둥을 두드리는 소리입니다. 그러고는 굳어 버린 사람들을 한 명씩 찾아다니며 어깨를 살살 두드립니다. 「[smile]혹시 안에서 듣고 있을까 봐요. 들리는 건 중요하거든요.[/smile]」 | — |

### 대화 lg_miro

전체 분기: [lg_miro](../04_Dialogue_Database/lg_miro.md) · 기획 메모: 우물을 두드린 사람. 길 셋(쪽문·토사 물길·감개)을 알려 준다.

- 언제: 빛 없는 옥의 심부름꾼 미로에게 말 걸기(칸 41,7) — 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_met_miro`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_miro.md#node-greet) | 시작 | 열여섯쯤 되어 보이는 심부름꾼이 창살에 이마를 바짝 대고 있습니다. 당신이 오는 소리를 듣고 기다린 모양입니다. 「[grin]똑똑똑, 들었죠? 내가 쳤어요. 사슬이 우물까지는 닿거든요. 거기서 딱 멈춰요. 더럽게 딱.[/grin]」 | `heard`, `why` |
| [heard](../04_Dialogue_Database/lg_miro.md#node-heard) | `greet` 1번 | 미로가 창살에서 이마를 떼자 쇠에 눌린 자국이 두 줄 남아 있습니다. 「[surprise]…진짜요? [tremble]진짜 들렸어요?[/tremble] 나 이제 그냥 버릇으로 치던 건데. 자다가도 쳤는데.[/surprise]」 | `way` |
| [why](../04_Dialogue_Database/lg_miro.md#node-why) | `greet` 2번 | 「편지요. 도르나 누나, 아니 서기님이 판결문을 베껴서 줬어요. 여덟 통. 일곱은 돌렸어요. 마지막 집에서 빵장수 아저씨를 만났고요.」 | `way` |
| [way](../04_Dialogue_Database/lg_miro.md#node-way) | `heard` 1번; `why` 1번; `why` 2번 | 「마당 동쪽 쪽문이요. 열쇠는 초소 열쇠판에 있고요. 아니면 물 감옥 뒤 토사 물길. 수문은 물 건너 감개로 올리는데, 엄청 시끄러워요. 돌리는 사람은 뒤에 남고. 그래서 아무도 못 나갔어요.」 | — |
| [again](../04_Dialogue_Database/lg_miro.md#node-again) | 시작 | 「여섯이에요. 셋은 이 층, 도르나 님은 위, 베라 할머… 베라 님은 아래. 파벨 아저씨까지.」 | — |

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

> 다음 심부름을 기다리고 있었다.

`data/content/name_lines.json:30`
