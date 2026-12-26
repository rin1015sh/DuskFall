# dead_courier_talk — 엎어진 전령

| 항목 | 내용 |
|---|---|
| 화자 | 엎어진 전령 / The Fallen Courier |
| 인물 | [엎어진 전령](../03_NPC_Database/_voices.md#voicedead_courier_talk) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 3, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/dead_courier_talk.json` |
| 기획 메모(원본 note_ko) | 언덕길 전령 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [언덕길](../02_World_and_Maps/ember_road.md) 살펴보기 `dead_courier` | `corpse` 그리고 꺼짐(`dead_courier_talk_done`) | `data/dialogues/dead_courier_talk.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/dead_courier_talk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["ask<br/>전령이 입을 열자 말보다 먼저 재가 흘러…"]
  n1["a0<br/>「받는 이. 바르탄 영주 오드릭. 보내는…<br/>⚑dead_courier_talk_q0"]
  n2["a1<br/>「재를 두른 자들. 숲을 태웠다. 숨을 …<br/>⚑dead_courier_talk_q1"]
  n3["a2<br/>「받는 이. 집. 늦는다고. …많이 늦는…<br/>⚑dead_courier_talk_q2"]
  n4(["rest<br/>가방 끈을 꼭 쥐고 있던 손가락이 스르르…<br/>⚑dead_courier_talk_done"])
  class n4 fin
  n0 -->|"🔒1. 누구에게 가는 편지였어요?"| n1
  n0 -->|"🔒2. 불은 누가 질렀어요?"| n2
  n0 -->|"🔒3. 더 전할 말이 있어요?"| n3
  n0 -->|"4. 다 받았어요. 이제 쉬세요."| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/dead_courier_talk.json:10` · 화자 엎어진 전령

> 전령이 입을 열자 말보다 먼저 재가 흘러나옵니다. 그러고도 전할 것이 남은 모양입니다. 「[wave]…전달. 사항.[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구에게 가는 편지였어요? | 꺼짐(`dead_courier_talk_q0`) | → [a0](#node-a0) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 불은 누가 질렀어요? | 꺼짐(`dead_courier_talk_q1`) | → [a1](#node-a1) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 더 전할 말이 있어요? | 꺼짐(`dead_courier_talk_q2`) | → [a2](#node-a2) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 다 받았어요. 이제 쉬세요. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `14` |

### node a0

`data/dialogues/dead_courier_talk.json:16` · 화자 엎어진 전령

> 「받는 이. 바르탄 영주 오드릭. 보내는 이. 저녁의 집. '올해는 열로 모자랍니다.' 이상.」

도착 효과: 깃발 켬: [`dead_courier_talk_q0`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_q0) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `17` |

### node a1

`data/dialogues/dead_courier_talk.json:19` · 화자 엎어진 전령

> 「재를 두른 자들. 숲을 태웠다. 숨을 데를 없애려고. 나는 거기 숨어 있었다.」

도착 효과: 깃발 켬: [`dead_courier_talk_q1`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_q1)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `20` |

### node a2

`data/dialogues/dead_courier_talk.json:22` · 화자 엎어진 전령

> 「받는 이. 집. 늦는다고. [fade]…많이 늦는다고.[/fade]」

도착 효과: 깃발 켬: [`dead_courier_talk_q2`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_q2)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `23` |

### node rest

`data/dialogues/dead_courier_talk.json:25` · 화자 엎어진 전령 · **대화 끝**

> 가방 끈을 꼭 쥐고 있던 손가락이 스르르 풀립니다. 이제 전할 것을 다 전한 모양입니다.

도착 효과: 깃발 켬: [`dead_courier_talk_done`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_done)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rest](#node-rest) | ask「다 받았어요. 이제 쉬세요.」 | 깃발 켬: [`dead_courier_talk_done`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_done) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dead_courier_talk_q0`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_q0) | 이 대화 안에서만 쓰임 |
| [`dead_courier_talk_q1`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_q1) | 이 대화 안에서만 쓰임 |
| [`dead_courier_talk_q2`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_q2) | 이 대화 안에서만 쓰임 |
| [`dead_courier_talk_done`](../10_World_State_and_Flags/flags_def.md#dead_courier_talk_done) | 이 대화 안에서만 쓰임 |
