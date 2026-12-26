# dead_wet_walker — 젖은 종지기

| 항목 | 내용 |
|---|---|
| 화자 | 젖은 종지기 / The Drowned Ringer |
| 인물 | [젖은 종지기](../03_NPC_Database/_voices.md#voicedead_wet_walker) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 3, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/dead_wet_walker.json` |
| 기획 메모(원본 note_ko) | 종골의 젖은 종지기 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 `wet_walker` | `corpse` 그리고 꺼짐(`dead_wet_walker_done`) | `data/dialogues/dead_wet_walker.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/dead_wet_walker.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["ask<br/>종지기가 입을 벌리자 물부터 쏟아집니다.…"]
  n1["a0<br/>「종이 부른다. 하겐이 부른다. 올라가라…<br/>⚑dead_wet_walker_q0<br/>⚑db_bell_heard"]
  n2["a1<br/>「둑 위. 등불 하나. 여자. 손잡이를 …<br/>⚑dead_wet_walker_q1<br/>⚑db_oda_suspect<br/>⚑db_doorways"]
  n3["a2<br/>「당기지 마라. 같이 잡아라. 그 사람은…<br/>⚑dead_wet_walker_q2"]
  n4(["rest<br/>내내 쥐고 있던 밧줄을 놓듯이 손이 펴집…<br/>⚑dead_wet_walker_done"])
  class n4 fin
  n0 -->|"🔒1. 왜 물에서 걸어 나왔어요?"| n1
  n0 -->|"🔒2. 수문은 누가 닫았어요?"| n2
  n0 -->|"🔒3. 종은 어떻게 멈춰요?"| n3
  n0 -->|"4. 그만 올라와도 돼요. 이제 쉬세요…"| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/dead_wet_walker.json:10` · 화자 젖은 종지기

> 종지기가 입을 벌리자 물부터 쏟아집니다. 물이 다 빠지고 나서야 말이 나옵니다. 「[wave]…아직. 울리나.[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 물에서 걸어 나왔어요? | 꺼짐(`dead_wet_walker_q0`) | → [a0](#node-a0) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 수문은 누가 닫았어요? | 꺼짐(`dead_wet_walker_q1`) | → [a1](#node-a1) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 종은 어떻게 멈춰요? | 꺼짐(`dead_wet_walker_q2`) | → [a2](#node-a2) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 그만 올라와도 돼요. 이제 쉬세요. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `14` |

### node a0

`data/dialogues/dead_wet_walker.json:16` · 화자 젖은 종지기

> 「[gold]종[/gold]이 부른다. 하겐이 부른다. 올라가라고. 다들 올라가라고. 그래서 올라온다. [slow]죽었어도.[/slow]」

도착 효과: 깃발 켬: [`dead_wet_walker_q0`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_q0) / 깃발 켬: [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `17` |

### node a1

`data/dialogues/dead_wet_walker.json:19` · 화자 젖은 종지기

> 「둑 위. 등불 하나. 여자. 손잡이를 돌렸다. 울면서 셌다. 계단에 선 아이들을.」

도착 효과: 깃발 켬: [`dead_wet_walker_q1`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_q1) / 깃발 켬: [`db_oda_suspect`](../10_World_State_and_Flags/flags_def.md#db_oda_suspect) / 깃발 켬: [`db_doorways`](../10_World_State_and_Flags/flags_def.md#db_doorways)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `20` |

### node a2

`data/dialogues/dead_wet_walker.json:22` · 화자 젖은 종지기

> 「당기지 마라. 같이 잡아라. 그 사람은 혼자 잡고 있다.」

도착 효과: 깃발 켬: [`dead_wet_walker_q2`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_q2) / 경험치 +50(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `23` |

### node rest

`data/dialogues/dead_wet_walker.json:25` · 화자 젖은 종지기 · **대화 끝**

> 내내 쥐고 있던 밧줄을 놓듯이 손이 펴집니다. 손바닥에 고여 있던 물이 손가락 사이로 흘러내립니다.

도착 효과: 깃발 켬: [`dead_wet_walker_done`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_done)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rest](#node-rest) | ask「그만 올라와도 돼요. 이제 쉬세요.」 | 깃발 켬: [`dead_wet_walker_done`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_done) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dead_wet_walker_q0`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_q0) | 이 대화 안에서만 쓰임 |
| [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | 대화 [db_pim/greet2](../04_Dialogue_Database/db_pim.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 heard |
| [`dead_wet_walker_q1`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_q1) | 이 대화 안에서만 쓰임 |
| [`db_oda_suspect`](../10_World_State_and_Flags/flags_def.md#db_oda_suspect) | 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 hands |
| [`db_doorways`](../10_World_State_and_Flags/flags_def.md#db_doorways) | 대화 [db_hagen/greet](../04_Dialogue_Database/db_hagen.md#node-greet) 선택지 4 — 선택지 조건 |
| [`dead_wet_walker_q2`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_q2) | 이 대화 안에서만 쓰임 |
| [`dead_wet_walker_done`](../10_World_State_and_Flags/flags_def.md#dead_wet_walker_done) | 이 대화 안에서만 쓰임 |
