# dead_caravan — 죽은 마부

| 항목 | 내용 |
|---|---|
| 화자 | 죽은 마부 / A Dead Drover |
| 인물 | [죽은 마부](../03_NPC_Database/_voices.md#voicedead_caravan) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 3, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/dead_caravan.json` |
| 기획 메모(원본 note_ko) | 남쪽 길 행렬의 죽은 마부 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 `caravan_wreck` | `corpse` 그리고 꺼짐(`dead_caravan_done`) | `data/dialogues/dead_caravan.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/dead_caravan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["ask<br/>죽은 마부의 턱이 삐걱 열립니다. 눈은 …"]
  n1["a0<br/>「하늘이 접혔다. 천처럼. 손이 뜨거웠다…<br/>⚑dead_caravan_q0"]
  n2["a1<br/>「작은 손. 빵을 먼저 집었다. 그다음에…<br/>⚑dead_caravan_q1<br/>⚑goblin_starving"]
  n3["a2<br/>「마차 궤짝. 바닥에 고리. 당기면 열린…<br/>⚑dead_caravan_q2<br/>⚑knows_wagon_chest<br/>⚑wagon_latch_known"]
  n4(["rest<br/>턱이 천천히 닫힙니다. 손을 대 보니 손…<br/>⚑dead_caravan_done"])
  class n4 fin
  n0 -->|"🔒1. 그날 밤 무슨 일이 있었어요?"| n1
  n0 -->|"🔒2. 누가 당신을 죽였어요?"| n2
  n0 -->|"🔒3. 어디 숨겨 둔 게 있어요?"| n3
  n0 -->|"4. 고마워요. 이제 쉬세요."| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/dead_caravan.json:10` · 화자 죽은 마부

> 죽은 마부의 턱이 삐걱 열립니다. 눈은 감긴 그대로이고, 목소리는 아주 먼 데서 오는 것처럼 들립니다. 「[wave]…묻는 말에만. 답한다.[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그날 밤 무슨 일이 있었어요? | 꺼짐(`dead_caravan_q0`) | → [a0](#node-a0) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 누가 당신을 죽였어요? | 꺼짐(`dead_caravan_q1`) | → [a1](#node-a1) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 어디 숨겨 둔 게 있어요? | 꺼짐(`dead_caravan_q2`) | → [a2](#node-a2) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 고마워요. 이제 쉬세요. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `14` |

### node a0

`data/dialogues/dead_caravan.json:16` · 화자 죽은 마부

> 「하늘이 접혔다. 천처럼. 손이 뜨거웠다. 넘어졌다. 말이 울었다. 말은 안 넘어졌다.」

도착 효과: 깃발 켬: [`dead_caravan_q0`](../10_World_State_and_Flags/flags_def.md#dead_caravan_q0)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `17` |

### node a1

`data/dialogues/dead_caravan.json:19` · 화자 죽은 마부

> 「작은 손. 빵을 먼저 집었다. 그다음에 나를 봤다. [slow]울면서 찔렀다.[/slow]」

도착 효과: 깃발 켬: [`dead_caravan_q1`](../10_World_State_and_Flags/flags_def.md#dead_caravan_q1) / 깃발 켬: [`goblin_starving`](../10_World_State_and_Flags/flags_ghij.md#goblin_starving)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `20` |

### node a2

`data/dialogues/dead_caravan.json:22` · 화자 죽은 마부

> 「마차 궤짝. 바닥에 고리. 당기면 열린다. 훈제한 것. 빵. 겨울 것.」

도착 효과: 깃발 켬: [`dead_caravan_q2`](../10_World_State_and_Flags/flags_def.md#dead_caravan_q2) / 깃발 켬: [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) / 깃발 켬: [`wagon_latch_known`](../10_World_State_and_Flags/flags_wxyz.md#wagon_latch_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `23` |

### node rest

`data/dialogues/dead_caravan.json:25` · 화자 죽은 마부 · **대화 끝**

> 턱이 천천히 닫힙니다. 손을 대 보니 손등에 난 반원 자국부터 식어 가고 있습니다.

도착 효과: 깃발 켬: [`dead_caravan_done`](../10_World_State_and_Flags/flags_def.md#dead_caravan_done)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rest](#node-rest) | ask「고마워요. 이제 쉬세요.」 | 깃발 켬: [`dead_caravan_done`](../10_World_State_and_Flags/flags_def.md#dead_caravan_done) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dead_caravan_q0`](../10_World_State_and_Flags/flags_def.md#dead_caravan_q0) | 이 대화 안에서만 쓰임 |
| [`dead_caravan_q1`](../10_World_State_and_Flags/flags_def.md#dead_caravan_q1) | 이 대화 안에서만 쓰임 |
| [`goblin_starving`](../10_World_State_and_Flags/flags_ghij.md#goblin_starving) | 대화 [goblin_toll/greet](../04_Dialogue_Database/goblin_toll.md#node-greet) 선택지 3 — 선택지 조건 |
| [`dead_caravan_q2`](../10_World_State_and_Flags/flags_def.md#dead_caravan_q2) | 이 대화 안에서만 쓰임 |
| [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `knows_wagon_chest` — 맵 변화: mark<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 시작<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 단계 chest |
| [`wagon_latch_known`](../10_World_State_and_Flags/flags_wxyz.md#wagon_latch_known) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 맵 변화 `wagon_latch_known` — 맵 변화: unlock |
| [`dead_caravan_done`](../10_World_State_and_Flags/flags_def.md#dead_caravan_done) | 이 대화 안에서만 쓰임 |
