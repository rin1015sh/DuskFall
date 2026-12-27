# bond_tis_1 — 티스

| 항목 | 내용 |
|---|---|
| 화자 | 티스 / Tis |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_tis_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `tis` · 우선순위 8 | [favor: tis_20] 그리고 꺼짐(`bond_tis_1`) | `data/dialogues/bond_tis_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 60 | [favor: tis_20] 그리고 꺼짐(`bond_tis_1`) | `data/dialogues/bond_tis_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_tis_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>티스가 당신 앞에 컵 세 개를 엎어 놓습…"]
  n1["ask<br/>티스가 소매를 텁니다. 동전이 떨어지지 …"]
  n2(["spark<br/>돌아가던 컵이 멈춥니다. 티스가 웃으려다…<br/>⚑bond_tis_1<br/>⚑spark_tis"])
  class n2 fin
  n3(["pal<br/>「그 말 하는 사람이 제일 잘 속아.」 …<br/>⚑bond_tis_1"])
  class n3 fin
  n4(["off<br/>「그래? 아쉽네.」 티스가 컵을 하나씩 …<br/>⚑bond_tis_1"])
  class n4 fin
  n0 -->|"1. 셋 다 비었죠? 동전은 당신 소매…"| n1
  n0 -->|"2. 내 비밀은 이거예요. 컵 말고 당…"| n2
  n0 -->|"3. 한 판 더 해요. 이번엔 안 속아…"| n3
  n0 -->|"4. 속임수에는 관심 없어요."| n4
  n1 -->|"1. 내 비밀은 이거예요. 컵 말고 당…"| n2
  n1 -->|"2. 한 판 더 해요. 이번엔 안 속아…"| n3
  n1 -->|"3. 속임수에는 관심 없어요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_tis_1.json:11` · 화자 티스

> 티스가 당신 앞에 컵 세 개를 엎어 놓습니다. 「[grin]동전 어디 있게? 맞히면 비밀 하나 줄게. 틀리면 네가 하나 주고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 셋 다 비었죠? 동전은 당신 소매에 있고. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `11` |
| 2 | 내 비밀은 이거예요. 컵 말고 당신만 보고 있었어요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(min, side, side_fight) · 엔진 실행 | `11` |
| 3 | 한 판 더 해요. 이번엔 안 속아요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 속임수에는 관심 없어요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_tis_1.json:12` · 화자 티스

> 티스가 소매를 텁니다. 동전이 떨어지지 않습니다. 「땡. [smile]네 주머니에 있어.[/smile]」 정말로 거기 있습니다. 「그래도 반은 맞혔으니까 반만 줄게. …나 요즘 네 말투 연습 안 해. [whisper]잘 안 돼서.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내 비밀은 이거예요. 컵 말고 당신만 보고 있었어요. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `12` |
| 2 | 한 판 더 해요. 이번엔 안 속아요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 속임수에는 관심 없어요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_tis_1.json:13` · 화자 티스 · **대화 끝**

> 돌아가던 컵이 멈춥니다. 티스가 웃으려다가 실패합니다. 「[surprise]…야. 그건 반칙이지.[/surprise]」 티스는 당신 주머니의 동전을 도로 가져가지 않습니다. 「갖고 있어. [whisper]나중에 찾으러 갈 핑계야.[/whisper]」

도착 효과: 깃발 켬: [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1) / 깃발 켬: [`spark_tis`](../10_World_State_and_Flags/flags_stuv.md#spark_tis) / {"type": "favor", "who": "tis", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 4}"}

### node pal

`data/dialogues/bond_tis_1.json:14` · 화자 티스 · **대화 끝**

> 「[grin]그 말 하는 사람이 제일 잘 속아.[/grin]」 당신은 그 뒤로 일곱 판을 내리 집니다. 티스는 비밀을 하나도 묻지 않습니다. 장부에 달아 두겠다고 하는군요.

도착 효과: 깃발 켬: [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1) / {"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"}

### node off

`data/dialogues/bond_tis_1.json:15` · 화자 티스 · **대화 끝**

> 「그래? 아쉽네.」 티스가 컵을 하나씩 포갭니다. 마지막 컵 밑에서 동전이 하나 더 나옵니다.

도착 효과: 깃발 켬: [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「내 비밀은 이거예요. 컵 말고 당신만 보고 있었…」 | 깃발 켬: [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1)<br>깃발 켬: [`spark_tis`](../10_World_State_and_Flags/flags_stuv.md#spark_tis)<br>{"type": "favor", "who": "tis", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 4}"} |
| [pal](#node-pal) | greet「한 판 더 해요. 이번엔 안 속아요.」 | 깃발 켬: [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1)<br>{"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"} |
| [off](#node-off) | greet「속임수에는 관심 없어요.」 | 깃발 켬: [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_tis_1`](../10_World_State_and_Flags/flags_abc.md#bond_tis_1) | 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 캠프 대화 조건 |
| [`spark_tis`](../10_World_State_and_Flags/flags_stuv.md#spark_tis) | 대화 [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) — 시작 노드 갈림(heart) |
