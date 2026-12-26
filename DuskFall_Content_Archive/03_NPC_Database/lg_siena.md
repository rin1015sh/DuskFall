# 노래꾼 시에나 (lg_siena)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 노래꾼 시에나 |
| 영어 이름 | Siena the Singer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_prisoners` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 헤스타·다리야·유스·시에나·유니(해요체 젊은이) · 헤스타 = 화가 나 있음, 다리야 = 갚을 목록, 유스 = 느려서 단어가 빠짐, 시에나 = 노래 박자, 유니 = 배운 말 흉내 · `docs/story/VOICE_GUIDE.md:351`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 72,81 | `lg_face_siena` | 중립 | `lg_home` 그리고 `lg_free_siena` | [lg_face_siena](../04_Dialogue_Database/lg_face_siena.md) | `data/maps/calledan.json:1488` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 > 옥사 | 26,6 | `siena` | 중립 | 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`) | [lg_siena](../04_Dialogue_Database/lg_siena.md) | `data/maps/lightless_gaol.json:39` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 51,11 | `siena_wait` | 중립 | `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:52` |

겉모습: 인형 설정 `{"accent": "#c8a03a", "hair": "#a07040", "hair_style": "hair_long", "outfit_parts": ["scarf"], "skin": "#e0b898", "tunic": "#5a4a6a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_siena` — 이름의 책에 적힘 |
| [`spared_lg_siena`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_siena) | 이름의 책 `lg_siena` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_siena

전체 분기: [lg_face_siena](../04_Dialogue_Database/lg_face_siena.md) · 기획 메모: 광장의 얼굴 — 풀어 준 사람만 선다.

- 언제: 왕도 칼레단의 노래꾼 시에나에게 말 걸기(칸 72,81) — `lg_home` 그리고 `lg_free_siena`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_siena.md#node-greet) | 시작 | 시에나가 분수 가에 앉아 노래하고 있습니다. 노랫소리가 굳은 사람들 사이를 지나 광장 끝까지 퍼집니다. 이윽고 금지됐던 끝 소절, '[wave]아침에 보자[/wave]'까지 다 부릅니다. 「[smile]다 불렀어요. 그런데 아무도 안 잡아가네요.[/smile]」 | — |

### 대화 lg_siena

전체 분기: [lg_siena](../04_Dialogue_Database/lg_siena.md) · 기획 메모: 큰 빗장(폭동)을 돌리면 복도에서 밀려 죽는다 — 미리 말해 준다.

- 언제: 빛 없는 옥의 노래꾼 시에나에게 말 걸기(칸 26,6) — 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_met_siena`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_siena.md#node-greet) | 시작 | 어둠 속에서 [wave]노랫소리[/wave]가 들립니다. 입을 다문 채 흥얼거리는 소리입니다. 당신을 본 노래꾼은 노래부터 뚝 끊고, 그러고 나서야 놀랍니다. 「[surprise][whisper]…이 노래, 들렸어요?[/whisper] 큰일이네. 안 들리게 부르는 연습만 했는데.[/surprise]」 | `song`, `walk` |
| [song](../04_Dialogue_Database/lg_siena.md#node-song) | `greet` 1번 | 「자장가예요. 끝에 '아침에 보자'가 나와서 금지됐어요. 왕이 아침이라는 말을 싫어해서. 아이들이 물으니까요. 아침이 뭐냐고.」 | `walk` |
| [walk](../04_Dialogue_Database/lg_siena.md#node-walk) | `greet` 2번; `song` 1번 | 시에나가 발목을 들어 보이는데, 쇠가 닿은 자리가 하얗게 떠 있습니다. 「[sad]걷는 건 돼요. 달리는 건 모르겠어요. 복도에서 [b]큰 소리[/b]가 나면 나는 못 버텨요. 그건 알아 둬요. 다들 밀고 나갈 거고, 난 밀리는 쪽이에요.[/sad]」 | — |
| [again](../04_Dialogue_Database/lg_siena.md#node-again) | 시작 | 「[whisper]조용히요. 난 조용한 건 잘해요.[/whisper]」 | — |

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

> 여섯 방에 다 들리게 불렀다.

`data/content/name_lines.json:33`
