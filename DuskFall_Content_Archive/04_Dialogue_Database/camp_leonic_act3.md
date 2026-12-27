# camp_leonic_act3 — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 8(조건 1, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 4/7 방문 |
| 원본 | `data/dialogues/camp_leonic_act3.json` |
| 기획 메모(원본 note_ko) | 3막 캠프(레오닉). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 30 | `act3_started` | `data/dialogues/camp_leonic_act3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_leonic_act3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레오닉이 모자를 손에 들고 있습니다. 쓰…"]
  n1["father<br/>모자를 쥔 레오닉의 손에 힘이 들어갑니다…"]
  n2["hat<br/>「내일 정하겠습니다. 미루는 것으로 보이…"]
  n3(["leave<br/>「편히 쉬십시오.」"])
  class n3 fin
  n4["close<br/>레오닉이 모자를 벗어 옆에 놓고 기다립니…"]
  n5(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n5 fin
  n6(["close_end<br/>레오닉은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_leonic"])
  class n6 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n4
  n0 -->|"2. 아버지가 저 안에 있다던데요."| n1
  n0 -->|"3. 그 모자, 어떻게 할 거예요?"| n2
  n0 -->|"4. 쉬어요."| n3
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  n4 -->|"1. (그대로 조금 더 있는다)"| n5
  n4 -->|"2. …할 말이 있어요. 우리, 그만해…"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_leonic_act3.json:10` · 화자 레오닉 바르탄

> 레오닉이 모자를 손에 들고 있습니다. 쓰지도 않고 내려놓지도 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: leonic] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 아버지가 저 안에 있다던데요. | — | → [father](#node-father) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 그 모자, 어떻게 할 거예요? | — | → [hat](#node-hat) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node father

`data/dialogues/camp_leonic_act3.json:11` · 화자 레오닉 바르탄

> 모자를 쥔 레오닉의 손에 힘이 들어갑니다. 「[sad]예. 마지막 헌납을 하러 오셨다고 들었습니다. 열 명이라고 합니다. 계약하던 열두 살의 저는 아버지가 저를 자랑스러워하시기를 바랐습니다. 지금은… 부끄러워하셔도 괜찮을 것 같습니다. 제가 옳다면요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node hat

`data/dialogues/camp_leonic_act3.json:12` · 화자 레오닉 바르탄

> 「내일 정하겠습니다. 미루는 것으로 보이시겠지만, 정말로 내일이 아니면 정할 수 없는 일이라서요.」

조건부 대사 — `leonic_pact_broken`일 때 위 글 대신:

> 레오닉이 들고 있던 모자를 무릎에 내려놓습니다. 「계약을 깨던 날 한 번 벗었습니다. 햇볕이 정수리에 닿더군요. 낯설었습니다. 그러고도 도로 썼습니다. 벗을 까닭은 있는데, 벗고 설 자리가 아직 없어서요. 내일 정하겠습니다.」

조건부 대사 — `leonic_pact_renegotiated`일 때 위 글 대신:

> 레오닉이 모자챙을 잡고 천천히 돌립니다. 그런데 바닥에 비친 그림자는 따라 움직이지 않습니다. 「[tired]그림자를 팔아서 지킨 모자입니다. 아직 그쪽에 매인 몸이라, 벗어도 벗은 것이 아닐 겁니다. 그 등이 꺼지기 전에는요. 내일 정하겠습니다.[/tired]」

조건부 대사 — `leonic_paid_with_ally`일 때 위 글 대신:

> 레오닉이 대답 대신 모자부터 깊이 눌러씁니다. 「…쓰고 있어야 합니다. 벗으면 제가 누구를 골랐는지, [tremble]얼굴에 다 적혀 있을 것 같아서요.[/tremble] 내일 정하겠습니다. 내일은 피할 수 없을 테니까요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |

### node leave

`data/dialogues/camp_leonic_act3.json:13` · 화자 레오닉 바르탄 · **대화 끝**

> 「편히 쉬십시오.」

### node close

`data/dialogues/camp_leonic_act3.json:14` · 화자 레오닉 바르탄

> 레오닉이 모자를 벗어 옆에 놓고 기다립니다. 언제부터인가 그것이 신호가 되었습니다. 「[smile]오늘도 함께 계시겠습니까?[/smile]」 당신은 오늘 몫의 대답을 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `14` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `14` |

### node close_stay

`data/dialogues/camp_leonic_act3.json:15` · 화자 레오닉 바르탄 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_leonic_act3.json:16` · 화자 레오닉 바르탄 · **대화 끝**

> 레오닉은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) / {"type": "favor", "who": "leonic", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic)<br>{"type": "favor", "who": "leonic", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) | 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함) |
