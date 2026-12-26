# 등지기 베라 (lg_vera)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 등지기 베라 |
| 영어 이름 | Vera the Lamp-Keeper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_prisoners` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 베라 · 여성인데 하오체라 2026-12-18 결정에 어긋난다. 하게체나 해체로 · `docs/story/VOICE_GUIDE.md:350`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 84,81 | `lg_face_vera` | 중립 | `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`) | [lg_face_vera](../04_Dialogue_Database/lg_face_vera.md) | `data/maps/calledan.json:1491` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 물 감옥 > 물 감옥 | 202,13 | `vera` | 중립 | 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`) | [lg_vera](../04_Dialogue_Database/lg_vera.md) | `data/maps/lightless_gaol.json:143` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 54,10 | `vera_wait` | 중립 | `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:156` |

겉모습: 인형 설정 `{"accent": "#6a7a8a", "hair": "#c8c0b0", "hair_style": "hair_braid", "outfit_parts": ["glove_left"], "skin": "#8a6040", "tunic": "#3a3a44"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_vera` — 이름의 책에 적힘 |
| [`spared_lg_vera`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_vera) | 이름의 책 `lg_vera` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_vera

전체 분기: [lg_face_vera](../04_Dialogue_Database/lg_face_vera.md) · 기획 메모: 광장의 얼굴 — 풀어 준 사람만 선다.

- 언제: 왕도 칼레단의 등지기 베라에게 말 걸기(칸 84,81) — `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_vera.md#node-greet) | 시작 | 베라가 광장의 꺼진 등들을 올려다보고 있습니다. 손안에서는 부싯돌이 달그락거립니다. 「[smile]켤까 말까 하던 참이야. 마흔 해 만에 내가 정해도 되는 등이거든. 조금 더 어두운 채로 두지, 뭐. 예쁘잖아.[/smile]」 | — |

### 대화 lg_vera

전체 분기: [lg_vera](../04_Dialogue_Database/lg_vera.md) · 기획 메모: 등을 끈 간수. 파티가 배수로에서 달아나면(lg_fled) 수문 줄을 잡고 남는다 — 미리 말해 준다.

- 언제: 빛 없는 옥의 등지기 베라에게 말 걸기(칸 202,13) — 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_met_vera`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_vera.md#node-greet) | 시작 | 물이 빠진 바닥에 늙은 등지기가 서 있습니다. 흠뻑 젖은 옷이 벽에 낀 이끼처럼 몸에 들러붙어 있습니다. 「물을 뺐구먼. 저것들도 같이 일어났을 텐데. 불 있나? 저것들은 [b]불을 싫어해.[/b] 위에 있는 놈들은 불만 좋아하고.」 | `go`, `why` |
| [why](../04_Dialogue_Database/lg_vera.md#node-why) | `greet` 1번 | 「등 하나를 껐지. 우물 옆 등. 어린것이 밖으로 두드리러 가는데 훤하잖아. 그래서 껐어. 간수가 등을 끄면 물에 넣는 게 여기 법이야.」 | `was` |
| [was](../04_Dialogue_Database/lg_vera.md#node-was) | `why` 1번 | 베라가 물에 불은 제 손을 가만히 들여다봅니다. 「[smile]마흔 해. 문 잠그는 일을 마흔 해 했는데, 연 건 하나도 없네. [slow]이제 하나 열어 보세.[/slow][/smile]」 | `go` |
| [go](../04_Dialogue_Database/lg_vera.md#node-go) | `greet` 2번; `was` 1번 | 「일이 틀어지면 달리게. 수문 줄은 내가 잡고 있을 테니. 늙으면 달리기보다 버티기를 잘해.」 | — |
| [again](../04_Dialogue_Database/lg_vera.md#node-again) | 시작 | 「[wary]불 낮추지 말게. 여기서만은.[/wary]」 | — |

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

> 물속에서도 심지를 말렸다.

`data/content/name_lines.json:35`
