# 빵장수 파벨 (lg_pavel)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 빵장수 파벨 |
| 영어 이름 | Pavel the Baker |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `lg_faces`, `lg_prisoners` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel)이(가) 켜진다. |
| 관련 퀘스트 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md)(퀘스트 단계 gate) |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 어미는 이미 잘 나뉘어 있고 그루샥·라스코·마디·트릭·살로메·파벨·노나는 지금도 또렷하다. 겹치는 사람만 갈라 놓는다. `docs/story/VOICE_GUIDE.md:345`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 90,78 | `lg_face_pavel` | 중립 | `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned` | [lg_face_pavel](../04_Dialogue_Database/lg_face_pavel.md) | `data/maps/calledan.json:1492` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 첫째 옥 > 옥사 | 36,6 | `pavel` | 중립 | 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`) | [lg_pavel](../04_Dialogue_Database/lg_pavel.md) | `data/maps/lightless_gaol.json:65` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 큰 배수로 | 54,12 | `pavel_wait` | 중립 | `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `data/maps/lightless_gaol.json:78` |

겉모습: 인형 설정 `{"accent": "#c8b890", "hair": "#8a8074", "outfit_parts": ["shawl"], "skin": "#d0a888", "tunic": "#8a7a5a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`) — 인물·적 등장 조건(꺼져 있어야 함)<br>이름의 책 `lg_pavel` — 이름의 책에 적힘 |
| [`spared_lg_pavel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_pavel) | 이름의 책 `lg_pavel` — 이름의 책에 적힘(꺼져 있어야 함) |

## 상황별 대사 전문

### 대화 lg_face_pavel

전체 분기: [lg_face_pavel](../04_Dialogue_Database/lg_face_pavel.md) · 기획 메모: 광장의 얼굴 — 풀어 준 사람만 선다.

- 언제: 왕도 칼레단의 빵장수 파벨에게 말 걸기(칸 90,78) — `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_face_pavel.md#node-greet) | 시작 | 파벨이 광장 끝에 혼자 떨어져 서 있습니다. 손에 밀가루가 묻은 걸 보니 다시 빵을 굽는 모양입니다. 「[sad]다섯 사람한테 말했어요. 미로는 물통을 걷어찼고, 시에나는 아무 말 안 했고, 하벨은 빵을 달라더군요. [slow]그게 제일 힘들었어요.[/slow][/sad]」 | — |

### 대화 lg_pavel

전체 분기: [lg_pavel](../04_Dialogue_Database/lg_pavel.md) · 기획 메모: 밀고한 사람. 모르고 풀면 배수로에서 간수 둘이 앞을 막는다. 알고 설득하면 광장에 선다. 단서: 명부의 잉크, 물그릇.

- 언제: 빛 없는 옥의 빵장수 파벨에게 말 걸기(칸 36,6) — 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `lg_met_pavel`이면 → `again`
- 말머리: `lg_pavel_left`이면 → `left`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/lg_pavel.md#node-greet) | 시작 | 얼굴이 둥근 죄수가 벌떡 일어나 당신 쪽으로 달려옵니다. 「살려 주러 왔어요? [tremble]나, 나부터요.[/tremble] 나부터 풀어 줘요. 말은 나가서 하고.」 그런데 다른 죄수들보다 혈색이 좋고, 물그릇에도 물이 가득합니다. | `bowl`, `go`, `why` |
| [why](../04_Dialogue_Database/lg_pavel.md#node-why) | `greet` 1번; `greet` 2번 실패 | 「[smile]별거 아니에요. 가게 앞에서 저녁이 길다고 했지요. 빵이 안 식는다고. 농담이었어요.[/smile]」 파벨은 웃으면서 슬쩍 물그릇 앞으로 옮겨 섭니다. 그러면서도 눈은 당신 등 뒤의 복도를 보고 있습니다. | `bowl`, `go` |
| [bowl](../04_Dialogue_Database/lg_pavel.md#node-bowl) | `greet` 2번 성공; `greet` 3번; `why` 1번 성공; `again` 1번 성공; `again` 2번 | 웃던 얼굴이 그대로 굳어 버립니다. 「[fear]…이름을 다섯 대면 보내 준다고 했어요. 그래서 댔어요. [fade]하벨, 시에나, 미로, 도르나, 베라.[/fade][/fear]」 목소리는 이름을 댈수록 점점 작아집니다. 「[sad]그런데 나는 아직 여기잖아요. 누가 나가면 신호를 하래요. [b]물통을 두 번[/b] 치라고.[/sad]」 | `leave`, `shame`, `turned` |
| [turned](../04_Dialogue_Database/lg_pavel.md#node-turned) | `bowl` 1번 성공; `bowl` 2번; `shame` 1번; `left` 1번 | 파벨은 물통을 뒤집어 놓고 한 번 만져 보더니, 발로 저만치 밀어 버립니다. 「[sad]…말할게요. 미로한테 먼저. [slow]그 애가 제일 작았으니까.[/slow][/sad]」 | — |
| [shame](../04_Dialogue_Database/lg_pavel.md#node-shame) | `bowl` 1번 실패 | 파벨은 물통을 와락 끌어안습니다. 이가 딱딱 부딪치는 소리까지 들립니다. 「못 해요. 들키면, 들키면 나는… [tremble]아, 시발, 나 빵장수예요. 빵 굽는 사람이라고요.[/tremble] 그래도 풀어는 줄 거지요?」 | `leave`, `turned` |
| [leave](../04_Dialogue_Database/lg_pavel.md#node-leave) | `bowl` 3번; `shame` 2번 | 파벨은 당신을 붙잡지 않습니다. 「[fade]…그래요. 그게 맞지요.[/fade]」 멀어지면서 귀를 기울여 보지만, 물통 치는 소리는 끝까지 나지 않습니다. | 끝 |
| [go](../04_Dialogue_Database/lg_pavel.md#node-go) | `greet` 4번; `why` 1번 실패; `why` 2번 | 「고마워요. 정말 고마워요.」 파벨은 그러면서 물통을 품에 꼭 안습니다. 나가겠다는 사람이 물통은 왜 챙기는지 모르겠습니다. | — |
| [again](../04_Dialogue_Database/lg_pavel.md#node-again) | 시작 | 「족쇄는요? 풀리겠지요?」 | `bowl`, `stay` |
| [stay](../04_Dialogue_Database/lg_pavel.md#node-stay) | `again` 1번 실패 | 당신이 물통을 쳐다보자 파벨이 얼른 내려놓습니다. 「[wary]그냥, 버릇이에요.[/wary]」 | — |
| [left](../04_Dialogue_Database/lg_pavel.md#node-left) | 시작 | 파벨은 벽을 보고 돌아앉아 있습니다. 물통은 문밖에 나와 있는데, 스스로 내놓은 모양입니다. | `turned` |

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

> 우리를 팔았다. 빵은 맛있었다고 한다.

`data/content/name_lines.json:31`
