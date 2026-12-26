# camp_leonic_act3 — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 4/4 방문 |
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
  n0 -->|"1. 아버지가 저 안에 있다던데요."| n1
  n0 -->|"2. 그 모자, 어떻게 할 거예요?"| n2
  n0 -->|"3. 쉬어요."| n3
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_leonic_act3.json:20` · 화자 레오닉 바르탄

> 레오닉이 모자를 손에 들고 있습니다. 쓰지도 않고 내려놓지도 않는 것을 보니, 아직 마음을 정하지 못한 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아버지가 저 안에 있다던데요. | — | → [father](#node-father) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `27` |
| 2 | 그 모자, 어떻게 할 거예요? | — | → [hat](#node-hat) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `34` |
| 3 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `41` |

### node father

`data/dialogues/camp_leonic_act3.json:50` · 화자 레오닉 바르탄

> 모자를 쥔 레오닉의 손에 힘이 들어갑니다. 「[sad]예. 마지막 헌납을 하러 오셨다고 들었습니다. 열 명이라고 합니다. 계약하던 열두 살의 저는 아버지가 저를 자랑스러워하시기를 바랐습니다. 지금은… 부끄러워하셔도 괜찮을 것 같습니다. 제가 옳다면요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `57` |

### node hat

`data/dialogues/camp_leonic_act3.json:66` · 화자 레오닉 바르탄

> 「내일 정하겠습니다. 미루는 것으로 보이시겠지만, 정말로 내일이 아니면 정할 수 없는 일이라서요.」

조건부 대사 — `leonic_pact_broken`일 때 위 글 대신:

> 레오닉이 들고 있던 모자를 무릎에 내려놓습니다. 「계약을 깨던 날 한 번 벗었습니다. 햇볕이 정수리에 닿더군요. 낯설었습니다. 그러고도 도로 썼습니다. 벗을 까닭은 있는데, 벗고 설 자리가 아직 없어서요. 내일 정하겠습니다.」

조건부 대사 — `leonic_pact_renegotiated`일 때 위 글 대신:

> 레오닉이 모자챙을 잡고 천천히 돌립니다. 그런데 바닥에 비친 그림자는 따라 움직이지 않습니다. 「[tired]그림자를 팔아서 지킨 모자입니다. 아직 그쪽에 매인 몸이라, 벗어도 벗은 것이 아닐 겁니다. 그 등이 꺼지기 전에는요. 내일 정하겠습니다.[/tired]」

조건부 대사 — `leonic_paid_with_ally`일 때 위 글 대신:

> 레오닉이 대답 대신 모자부터 깊이 눌러씁니다. 「…쓰고 있어야 합니다. 벗으면 제가 누구를 골랐는지, [tremble]얼굴에 다 적혀 있을 것 같아서요.[/tremble] 내일 정하겠습니다. 내일은 피할 수 없을 테니까요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `73` |

### node leave

`data/dialogues/camp_leonic_act3.json:82` · 화자 레오닉 바르탄 · **대화 끝**

> 「편히 쉬십시오.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
