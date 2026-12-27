# camp_isern_act2 — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 14(조건 5, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 9/11 방문 |
| 원본 | `data/dialogues/camp_isern_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(이세른). '그 밤' = [C-이세른-2] 직후. '너도 공범'이면 떠남. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_isern_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_isern_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이세른이 하늘을 올려다보고 있습니다. 별…"]
  n1["restored<br/>이세른이 손끝에 밴 묵은 잉크를 문지르며…"]
  n2["restored2<br/>「나도. 그 사람은 고맙다고 할 줄 알았…"]
  n3["burned<br/>이세른이 편지지를 돌려 당신에게 보여 줍…"]
  n4["student<br/>「그 노인이 나를 그렇게 불렀을 때 나는…"]
  n5(["accuse<br/>이세른이 변명 한마디 없이 당신을 똑바로…<br/>⚑isern_left<br/>－동료"])
  class n5 fin
  n6["daily<br/>「별이요. 여기서는 뜨지 않지만 위치는 …"]
  n7(["leave<br/>이세른은 고개를 끄덕이고 다시 별 없는 …"])
  class n7 fin
  n8["close<br/>이세른이 당신의 맥을 짚습니다. 하나, …"]
  n9(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n9 fin
  n10(["close_end<br/>이세른은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_isern"])
  class n10 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n8
  n0 -->|"🔒2. 오늘은 편지지를 안 꺼냈네요."| n1
  n0 -->|"🔒3. 그걸 태우고도 편지를 쓰네요."| n3
  n0 -->|"🔒4. 그 노인이 당신을 가장 좋은 학생…"| n4
  n0 -->|"🔒5. 당신도 공범이에요. 아침이 되면 …"| n5
  n0 -->|"6. 명상할 때는 뭘 봐요?"| n6
  n0 -->|"7. 쉬어요."| n7
  n1 -->|"1. 예전 당신이 더 좋았어요."| n2
  n2 -->|"1. 연습치고는 괜찮았어요."| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  n8 -->|"1. (그대로 조금 더 있는다)"| n9
  n8 -->|"2. …할 말이 있어요. 우리, 그만해…"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_isern_act2.json:10` · 화자 이세른 몰라스

> 이세른이 하늘을 올려다보고 있습니다. 별은 하나도 떠 있지 않은데, 눈은 어느 한 곳을 정해 두고 보는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: isern] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 오늘은 편지지를 안 꺼냈네요. | `isern_memory_restored` | → [restored](#node-restored) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 그걸 태우고도 편지를 쓰네요. | `isern_letter_burned` | → [burned](#node-burned) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 그 노인이 당신을 가장 좋은 학생이라고 불렀죠. | `vesperon_met` | → [student](#node-student) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 5 | 당신도 공범이에요. 아침이 되면 모두에게 말하겠어요. | `isern_memory_restored` | → [accuse](#node-accuse) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `10` |
| 6 | 명상할 때는 뭘 봐요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 7 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node restored

`data/dialogues/camp_isern_act2.json:11` · 화자 이세른 몰라스

> 이세른이 손끝에 밴 묵은 잉크를 문지르며 말합니다. 「[sad]이제 안 써. 쓸 필요가 없지. 얼굴이 선명하니까. 마렌 얼굴이 선명해지니까 내가 한 짓도 선명해졌어. [drop]둘이 한 묶음이더라.[/drop][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 예전 당신이 더 좋았어요. | — | → [restored2](#node-restored2) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node restored2

`data/dialogues/camp_isern_act2.json:12` · 화자 이세른 몰라스

> 「나도. 그 사람은 고맙다고 할 줄 알았으니까.」 이세른이 등을 돌리려다 말고 당신을 봅니다. 「[slow]…고마워.[/slow] 방금 건 연습이야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 연습치고는 괜찮았어요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |

### node burned

`data/dialogues/camp_isern_act2.json:13` · 화자 이세른 몰라스

> 이세른이 편지지를 돌려 당신에게 보여 줍니다. '마렌에게. 미안하다.'라고 적혀 있습니다. 「[sad]계속 쓰고는 있는데, 첫 줄이 바뀌었어요. 무엇이 미안한지 모르고 쓰는 사과라서, 이것도 사과로 쳐도 되는지는 아직 검산하지 못했어요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node student

`data/dialogues/camp_isern_act2.json:14` · 화자 이세른 몰라스

> 「[sad]그 노인이 나를 그렇게 불렀을 때 나는 기뻤어요. 정확히는 숨 한 번 쉴 동안이었는데, 그 한 번 때문에 나머지를 전부 의심하게 돼요.[/sad]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른은 별 없는 하늘에서 눈을 떼지 않고 대답합니다. 「[sad]기뻤어. 숨 한 번 쉴 동안. 15년 전에는 더 오래 기뻤지. [slow]그게 일곱 명 값이었고.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node accuse

`data/dialogues/camp_isern_act2.json:15` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 변명 한마디 없이 당신을 똑바로 보다가 자리에서 일어섭니다. 「[stern][drop]맞아. 공범이야.[/drop] 그럼 공범답게 주인에게 돌아가지. 칼레단에서 봐. 어느 쪽에 서 있을지는 그때 계산할게.[/stern]」

도착 효과: 깃발 켬: [`isern_left`](../10_World_State_and_Flags/flags_ghij.md#isern_left) / 파티 이탈: 이세른 몰라스

### node daily

`data/dialogues/camp_isern_act2.json:16` · 화자 이세른 몰라스

> 「별이요. 여기서는 뜨지 않지만 위치는 외우고 있어서, 지금 당신 머리 위에 류트자리가 있다는 것도 알아요. 정식 이름은 아니고 마렌이 붙인 거예요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 손가락으로 허공에 줄을 몇 개 그어 보입니다. 「[smile]별. 안 떠도 자리는 외우니까. 지금 당신 머리 위에 류트자리가 있어. 정식 이름 아니야. 마렌이 붙였어. 이제 기억나.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |

### node leave

`data/dialogues/camp_isern_act2.json:17` · 화자 이세른 몰라스 · **대화 끝**

> 이세른은 고개를 끄덕이고 다시 별 없는 하늘을 올려다봅니다.

### node close

`data/dialogues/camp_isern_act2.json:18` · 화자 이세른 몰라스

> 이세른이 당신의 맥을 짚습니다. 하나, 둘. 요즘은 늘 셋에서 그만둡니다. 이유를 물으니 [whisper]충분한 표본이라서[/whisper]라고 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `18` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `18` |

### node close_stay

`data/dialogues/camp_isern_act2.json:19` · 화자 이세른 몰라스 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_isern_act2.json:20` · 화자 이세른 몰라스 · **대화 끝**

> 이세른은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) / {"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [accuse](#node-accuse) | greet「당신도 공범이에요. 아침이 되면 모두에게 말하겠…」 | 깃발 켬: [`isern_left`](../10_World_State_and_Flags/flags_ghij.md#isern_left)<br>파티 이탈: 이세른 몰라스 |
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern)<br>{"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_left`](../10_World_State_and_Flags/flags_ghij.md#isern_left) | 대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [isern_maren/greet](../04_Dialogue_Database/isern_maren.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 isern_left<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 end_isern_left (완료)<br>에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
| [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) | 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
