# dead_trapper — 거미줄에 싸인 덫꾼

| 항목 | 내용 |
|---|---|
| 화자 | 거미줄에 싸인 덫꾼 / The Web-Wrapped Trapper |
| 인물 | [거미줄에 싸인 덫꾼](../03_NPC_Database/_voices.md#voicedead_trapper) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 3, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/dead_trapper.json` |
| 기획 메모(원본 note_ko) | 잿개울 거미 굴의 덫꾼 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 살펴보기 `den_victim` | `corpse` 그리고 꺼짐(`dead_trapper_done`) | `data/dialogues/dead_trapper.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/dead_trapper.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["ask<br/>거미줄에 칭칭 감긴 채로 입이 있는 자리…"]
  n1["a0<br/>「숲 어귀. 칼집 셋. 그 왼쪽. 하나 …<br/>⚑dead_trapper_q0"]
  n2["a1<br/>「안쪽 굴. 자루. 물약 둘. 아껴 뒀다…<br/>⚑dead_trapper_q1"]
  n3["a2<br/>「새끼 넷. 덫에. 나는 못 봤다고 했다…<br/>⚑dead_trapper_q2"]
  n4(["rest<br/>몸을 감싼 거미줄이 숨을 쉬듯 한 번 부…<br/>⚑dead_trapper_done"])
  class n4 fin
  n0 -->|"🔒1. 덫은 어디에 묻었어요?"| n1
  n0 -->|"🔒2. 짐은 어디 있어요?"| n2
  n0 -->|"🔒3. 거미가 왜 당신을 안 먹었어요?"| n3
  n0 -->|"4. 조심할게요. 이제 쉬세요."| n4
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/dead_trapper.json:10` · 화자 거미줄에 싸인 덫꾼

> 거미줄에 칭칭 감긴 채로 입이 있는 자리만 움찔거립니다. 실에 막혀 목소리가 먹먹합니다. 「[fear][wave]…이빨. 이빨 조심.[/wave][/fear]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 덫은 어디에 묻었어요? | 꺼짐(`dead_trapper_q0`) | → [a0](#node-a0) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 짐은 어디 있어요? | 꺼짐(`dead_trapper_q1`) | → [a1](#node-a1) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 거미가 왜 당신을 안 먹었어요? | 꺼짐(`dead_trapper_q2`) | → [a2](#node-a2) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 조심할게요. 이제 쉬세요. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `14` |

### node a0

`data/dialogues/dead_trapper.json:16` · 화자 거미줄에 싸인 덫꾼

> 「숲 어귀. 칼집 셋. 그 왼쪽. 하나 더. 굴 앞. 내가 묻고 내가 밟았다.」

도착 효과: 깃발 켬: [`dead_trapper_q0`](../10_World_State_and_Flags/flags_def.md#dead_trapper_q0) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `17` |

### node a1

`data/dialogues/dead_trapper.json:19` · 화자 거미줄에 싸인 덫꾼

> 「안쪽 굴. 자루. 물약 둘. 아껴 뒀다. 아끼면 안 되는 거였다.」

도착 효과: 깃발 켬: [`dead_trapper_q1`](../10_World_State_and_Flags/flags_def.md#dead_trapper_q1)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `20` |

### node a2

`data/dialogues/dead_trapper.json:22` · 화자 거미줄에 싸인 덫꾼

> 「[sad]새끼 넷. 덫에. 나는 못 봤다고 했다. [slow]봤다.[/slow][/sad]」

도착 효과: 깃발 켬: [`dead_trapper_q2`](../10_World_State_and_Flags/flags_def.md#dead_trapper_q2)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `23` |

### node rest

`data/dialogues/dead_trapper.json:25` · 화자 거미줄에 싸인 덫꾼 · **대화 끝**

> 몸을 감싼 거미줄이 숨을 쉬듯 한 번 부풀었다가 푹 꺼집니다. 그 뒤로는 움직이지 않습니다.

도착 효과: 깃발 켬: [`dead_trapper_done`](../10_World_State_and_Flags/flags_def.md#dead_trapper_done)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rest](#node-rest) | ask「조심할게요. 이제 쉬세요.」 | 깃발 켬: [`dead_trapper_done`](../10_World_State_and_Flags/flags_def.md#dead_trapper_done) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`dead_trapper_q0`](../10_World_State_and_Flags/flags_def.md#dead_trapper_q0) | 이 대화 안에서만 쓰임 |
| [`dead_trapper_q1`](../10_World_State_and_Flags/flags_def.md#dead_trapper_q1) | 이 대화 안에서만 쓰임 |
| [`dead_trapper_q2`](../10_World_State_and_Flags/flags_def.md#dead_trapper_q2) | 이 대화 안에서만 쓰임 |
| [`dead_trapper_done`](../10_World_State_and_Flags/flags_def.md#dead_trapper_done) | 이 대화 안에서만 쓰임 |
