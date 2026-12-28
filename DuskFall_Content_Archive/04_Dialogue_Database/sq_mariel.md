# sq_mariel — 마리엘

| 항목 | 내용 |
|---|---|
| 화자 | 마리엘 / Mariel |
| 인물 | [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md), [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 4(조건 2, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/sq_mariel.json` |
| 기획 메모(원본 note_ko) | 농가 지하실에 숨은 위니의 어머니. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)에게 말 걸기(칸 43,84) | `wn_mother` 그리고 `wn_done` | `data/maps/ashbrook_vale.json:608` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)에게 말 걸기(칸 222,59) | `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`) | `data/maps/ashbrook_vale.json:620` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wn_done` | [thanks](#node-thanks) | `data/dialogues/sq_mariel.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [hide](#node-hide) | `data/dialogues/sq_mariel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wn_done "| n3
  n0["hide<br/>선반 뒤에서 식칼이 먼저 나옵니다. 칼을…"]
  n1["calm<br/>여자가 칼을 내리지만 놓지는 않습니다. …"]
  n2(["told<br/>칼이 바닥에 떨어집니다. 여자는 두 손으…<br/>⚑wn_mother"])
  class n2 fin
  n3(["thanks<br/>마리엘이 문의 빨간 칠을 손톱으로 긁어 …"])
  class n3 fin
  n0 -->|"🔒1. 위니가 집에서 기다려요. 콩이랑 …"| n2
  n0 -->|"🔒2. 위니를 찾았어요. 다리 옆에 앉아…"| n2
  n0 -->|"3. 칼 내려놔요. 해치지 않아요."| n1
  n1 -->|"1. 위니라면 찾았어요. 무사해요."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node hide

`data/dialogues/sq_mariel.json:10` · 화자 마리엘

> 선반 뒤에서 식칼이 먼저 나옵니다. 칼을 쥔 여자의 두 손이 떨리고 있습니다. 「[tremble]가까이 오지 마. 위에 늑대가… 당신들, 사람이야?[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 위니가 집에서 기다려요. 콩이랑 같이요. | `wn_home` | → [told](#node-told) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 위니를 찾았어요. 다리 옆에 앉아 있었어요. | 꺼짐(`wn_home`) | → [told](#node-told) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 칼 내려놔요. 해치지 않아요. | — | → [calm](#node-calm) | 구현 완료 — 엔진 실행 | `10` |

### node calm

`data/dialogues/sq_mariel.json:11` · 화자 마리엘

> 여자가 칼을 내리지만 놓지는 않습니다. 「딸을 찾아야 돼요. 여섯 살이에요. 신발을 늘 바꿔 신어요. [shake]내가 뛰라고 했어요.[/shake]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 위니라면 찾았어요. 무사해요. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `11` |

### node told

`data/dialogues/sq_mariel.json:12` · 화자 마리엘 · **대화 끝**

> 칼이 바닥에 떨어집니다. 여자는 두 손으로 입을 막고 한 번 크게 숨을 들이쉽니다. 「[slow]…신발은요. 또 바꿔 신었던가요.[/slow]」 대답을 듣기도 전에 여자는 이미 사다리를 오르고 있습니다.

도착 효과: 깃발 켬: [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother)

### node thanks

`data/dialogues/sq_mariel.json:13` · 화자 마리엘 · **대화 끝**

> 마리엘이 문의 빨간 칠을 손톱으로 긁어 보고 있습니다. 「한 겹 더 발라야겠어요. [smile]멀리서도 보이게.[/smile] 우리도 곧 하루장터로 갈 거예요. 거기서 보면 꼭 아는 척해요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [told](#node-told) | hide「위니가 집에서 기다려요. 콩이랑 같이요.」 | 깃발 켬: [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother) |
| [thanks](#node-thanks) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother) | 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 시작 노드 갈림(home)<br>대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 1 — 선택지 조건<br>대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_winny_home/wait](../04_Dialogue_Database/sq_winny_home.md#node-wait) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 mother<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 done_all (완료) |
