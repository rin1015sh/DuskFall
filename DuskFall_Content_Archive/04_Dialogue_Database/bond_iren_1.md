# bond_iren_1 — 이렌

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 / Iren |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_iren_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `iren` · 우선순위 8 | [favor: iren_10] 그리고 꺼짐(`bond_iren_1`) | `data/dialogues/bond_iren_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 60 | [favor: iren_10] 그리고 꺼짐(`bond_iren_1`) | `data/dialogues/bond_iren_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_iren_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이렌이 구운 양파를 반으로 갈라 당신에게…"]
  n1["ask<br/>「아프진 않아요. 조용해요. 물속에서 위…"]
  n2(["spark<br/>이렌의 숨이 멎습니다. 하나, 둘, 셋.…<br/>⚑bond_iren_1<br/>⚑spark_iren"])
  class n2 fin
  n3(["pal<br/>「고마워요. 부탁은 안 하려고 했는데.」…<br/>⚑bond_iren_1"])
  class n3 fin
  n4(["off<br/>「그럼 제가 이득이네요.」 이렌은 정말로…<br/>⚑bond_iren_1"])
  class n4 fin
  n0 -->|"1. 숨 멎는 건, 아파요?"| n1
  n0 -->|"2. 일부러 있는 거예요. 첫 숨을 놓…"| n2
  n0 -->|"3. 그럼 다음에도 옆에 있을게요."| n3
  n0 -->|"4. 탄 건 안 먹어요."| n4
  n1 -->|"1. 일부러 있는 거예요. 첫 숨을 놓…"| n2
  n1 -->|"2. 그럼 다음에도 옆에 있을게요."| n3
  n1 -->|"3. 탄 건 안 먹어요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_iren_1.json:11` · 화자 이렌

> 이렌이 구운 양파를 반으로 갈라 당신에게 내밉니다. 탄 쪽입니다. 「[smile]여기가 제일 맛있어요. 드리는 거예요, 아까워하면서.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숨 멎는 건, 아파요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `11` |
| 2 | 일부러 있는 거예요. 첫 숨을 놓치기 싫어서. | — | → [spark](#node-spark) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 그럼 다음에도 옆에 있을게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 탄 건 안 먹어요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_iren_1.json:12` · 화자 이렌

> 「아프진 않아요. 조용해요. 물속에서 위를 보는 것 같고.」 이렌이 양파를 한 겹 벗깁니다. 「요즘은 올라올 때 [slow]누가 있나 먼저 봐요.[/slow] 당신이 자주 있더라고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 일부러 있는 거예요. 첫 숨을 놓치기 싫어서. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `12` |
| 2 | 그럼 다음에도 옆에 있을게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 탄 건 안 먹어요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_iren_1.json:13` · 화자 이렌 · **대화 끝**

> 이렌의 숨이 멎습니다. 하나, 둘, 셋. 돌아온 숨은 웃음이 섞여 있습니다. 「[surprise]이건 병 때문이 아니에요. …정말이에요.[/surprise]」 그가 남은 반쪽도 당신에게 줍니다. 이번에는 아까워하지 않습니다.

도착 효과: 깃발 켬: [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1) / 깃발 켬: [`spark_iren`](../10_World_State_and_Flags/flags_stuv.md#spark_iren) / {"type": "favor", "who": "iren", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 4}"}

### node pal

`data/dialogues/bond_iren_1.json:14` · 화자 이렌 · **대화 끝**

> 「고마워요. 부탁은 안 하려고 했는데.」 이렌이 당신의 손등을 두 번 두드립니다. 쉬는 거니 놀라지 말라는, 둘만의 신호가 생겼습니다.

도착 효과: 깃발 켬: [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1) / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}

### node off

`data/dialogues/bond_iren_1.json:15` · 화자 이렌 · **대화 끝**

> 「그럼 제가 이득이네요.」 이렌은 정말로 기뻐하며 탄 쪽을 먹습니다.

도착 효과: 깃발 켬: [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「일부러 있는 거예요. 첫 숨을 놓치기 싫어서.」 | 깃발 켬: [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1)<br>깃발 켬: [`spark_iren`](../10_World_State_and_Flags/flags_stuv.md#spark_iren)<br>{"type": "favor", "who": "iren", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 4}"} |
| [pal](#node-pal) | greet「그럼 다음에도 옆에 있을게요.」 | 깃발 켬: [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1)<br>{"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"} |
| [off](#node-off) | greet「탄 건 안 먹어요.」 | 깃발 켬: [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_iren_1`](../10_World_State_and_Flags/flags_abc.md#bond_iren_1) | 대화 [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) — 긴 휴식 장면 조건<br>대화 [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) — 캠프 대화 조건 |
| [`spark_iren`](../10_World_State_and_Flags/flags_stuv.md#spark_iren) | 대화 [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) — 시작 노드 갈림(heart) |
