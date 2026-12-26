# dead_gaol_eight — 여덟 사람의 뼈

| 항목 | 내용 |
|---|---|
| 화자 | 여덟 사람의 뼈 / The Bones of Eight |
| 인물 | [여덟 사람의 뼈](../03_NPC_Database/_voices.md#voicedead_gaol_eight) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 3, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/dead_gaol_eight.json` |
| 기획 메모(원본 note_ko) | 등불 없는 옥 수문 앞의 여덟 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 살펴보기 `gate_dead` | `corpse` 그리고 꺼짐(`dead_gaol_eight_done`) | `data/dialogues/dead_gaol_eight.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/dead_gaol_eight.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["ask<br/>뼈 여덟 벌이 한꺼번에 말을 합니다. 조…"]
  n1["a0<br/>「다들 남겠다고 했다. 제비를 뽑았다. …<br/>⚑dead_gaol_eight_q0"]
  n2["a1<br/>「바깥. 바람 냄새가 났다. 감개는 셋이…<br/>⚑dead_gaol_eight_q1<br/>⚑lg_drain_known"]
  n3["a2<br/>「이름을 불러 다오. 번호 말고. 명부에…<br/>⚑dead_gaol_eight_q2"]
  n4(["rest<br/>쇠살을 붙들고 있던 손가락뼈들이 달그락 …<br/>⚑dead_gaol_eight_done"])
  class n4 fin
  n0 -->|"🔒1. 왜 감개를 돌리지 않았어요?"| n1
  n0 -->|"🔒2. 이 물길은 어디로 나가요?"| n2
  n0 -->|"🔒3. 밖에 전할 말이 있어요?"| n3
  n0 -->|"4. 이제 쉬세요. 여덟 분 다."| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/dead_gaol_eight.json:10` · 화자 여덟 사람의 뼈

> 뼈 여덟 벌이 한꺼번에 말을 합니다. 조금씩 박자가 어긋나서, 같은 말이 메아리처럼 겹쳐 들립니다. 「[wave]…먼저. 먼저. 가라고. 했다.[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 감개를 돌리지 않았어요? | 꺼짐(`dead_gaol_eight_q0`) | → [a0](#node-a0) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 이 물길은 어디로 나가요? | 꺼짐(`dead_gaol_eight_q1`) | → [a1](#node-a1) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 밖에 전할 말이 있어요? | 꺼짐(`dead_gaol_eight_q2`) | → [a2](#node-a2) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 이제 쉬세요. 여덟 분 다. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `14` |

### node a0

`data/dialogues/dead_gaol_eight.json:16` · 화자 여덟 사람의 뼈

> 「다들 남겠다고 했다. 제비를 뽑았다. 짧은 게 나왔는데 다들 제 것이 짧다고 했다. 물이 찼다.」

도착 효과: 깃발 켬: [`dead_gaol_eight_q0`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_q0) / 경험치 +50(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `17` |

### node a1

`data/dialogues/dead_gaol_eight.json:19` · 화자 여덟 사람의 뼈

> 「바깥. 바람 냄새가 났다. 감개는 셋이 돌리면 빠르다. 하나는 남아야 한다.」

도착 효과: 깃발 켬: [`dead_gaol_eight_q1`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_q1) / 깃발 켬: [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `20` |

### node a2

`data/dialogues/dead_gaol_eight.json:22` · 화자 여덟 사람의 뼈

> 「[sad][slow]이름을 불러 다오.[/slow] 번호 말고. 명부에 있다. 사십일부터 사십팔.[/sad]」

도착 효과: 깃발 켬: [`dead_gaol_eight_q2`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_q2) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `23` |

### node rest

`data/dialogues/dead_gaol_eight.json:25` · 화자 여덟 사람의 뼈 · **대화 끝**

> 쇠살을 붙들고 있던 손가락뼈들이 달그락 떨어져 내립니다. 여덟 사람이 한꺼번에 손을 놓았습니다.

도착 효과: 깃발 켬: [`dead_gaol_eight_done`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_done)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rest](#node-rest) | ask「이제 쉬세요. 여덟 분 다.」 | 깃발 켬: [`dead_gaol_eight_done`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_done) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dead_gaol_eight_q0`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_q0) | 이 대화 안에서만 쓰임 |
| [`dead_gaol_eight_q1`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_q1) | 이 대화 안에서만 쓰임 |
| [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_drain_known` — 맵 변화: mark<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 gate |
| [`dead_gaol_eight_q2`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_q2) | 이 대화 안에서만 쓰임 |
| [`dead_gaol_eight_done`](../10_World_State_and_Flags/flags_def.md#dead_gaol_eight_done) | 이 대화 안에서만 쓰임 |
