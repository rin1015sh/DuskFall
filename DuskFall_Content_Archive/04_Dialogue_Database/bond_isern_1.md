# bond_isern_1 — 이세른

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 / Isern |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 7(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/bond_isern_1.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `isern` · 우선순위 8 | [favor: isern_20] 그리고 꺼짐(`bond_isern_1`) | `data/dialogues/bond_isern_1.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 60 | [favor: isern_20] 그리고 꺼짐(`bond_isern_1`) | `data/dialogues/bond_isern_1.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_isern_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이세른이 수첩에 막대를 긋고 있습니다. …"]
  n1["ask<br/>「모든 사람의 것을 세지는 않아요.」 이…"]
  n2(["spark<br/>이세른이 수첩을 거꾸로 듭니다. 알아차리…<br/>⚑bond_isern_1<br/>⚑spark_isern"])
  class n2 fin
  n3(["pal<br/>「그건 0이라서 셀 것이 없어요.」 그렇…<br/>⚑bond_isern_1"])
  class n3 fin
  n4(["off<br/>이세른이 고개를 끄덕이고 그 장을 깨끗이…<br/>⚑bond_isern_1"])
  class n4 fin
  n0 -->|"1. 왜 그런 걸 세요?"| n1
  n0 -->|"2. 세 번은 당신 때문이에요. 자꾸 …"| n2
  n0 -->|"3. 같이 세 줘요. 나는 당신이 웃은…"| n3
  n0 -->|"4. 세지 말아 주세요."| n4
  n1 -->|"1. 세 번은 당신 때문이에요. 자꾸 …"| n2
  n1 -->|"2. 같이 세 줘요. 나는 당신이 웃은…"| n3
  n1 -->|"3. 세지 말아 주세요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_isern_1.json:11` · 화자 이세른

> 이세른이 수첩에 막대를 긋고 있습니다. 「오늘 당신이 한숨을 쉰 횟수예요. 열한 번이에요. 어제보다 넷이 늘었어요. 원인을 알고 싶어요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 수첩에 막대를 긋고 있습니다. 「오늘 당신이 한숨 쉰 횟수야. 열한 번. 어제보다 넷이 늘었어. 원인을 알고 싶어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 그런 걸 세요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 세 번은 당신 때문이에요. 자꾸 쳐다보게 돼서. | — | → [spark](#node-spark) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 같이 세 줘요. 나는 당신이 웃은 횟수를 셀게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 세지 말아 주세요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/bond_isern_1.json:12` · 화자 이세른

> 「모든 사람의 것을 세지는 않아요.」 이세른이 제 말에 제가 놀란 듯 펜을 멈춥니다. 「…방금 그 문장은 기록하지 않겠어요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 「모두의 걸 세는 건 아니야.」 이세른이 제 말에 제가 놀란 듯 펜을 멈춥니다. 「…방금 그 문장은 기록 안 할래.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 세 번은 당신 때문이에요. 자꾸 쳐다보게 돼서. | — | → [spark](#node-spark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | 같이 세 줘요. 나는 당신이 웃은 횟수를 셀게요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 세지 말아 주세요. | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node spark

`data/dialogues/bond_isern_1.json:13` · 화자 이세른 · **대화 끝**

> 이세른이 수첩을 거꾸로 듭니다. 알아차리지 못한 것 같습니다. 「그, 그건 표본이 너무 작아요. 결론을 내기에는.」 그가 막대 셋에 동그라미를 칩니다. 「[whisper]관찰을… 계속하겠어요.[/whisper]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 수첩을 거꾸로 듭니다. 알아차리지 못한 것 같습니다. 「그, 그건 표본이 너무 작아. 결론을 내기엔.」 그가 막대 셋에 동그라미를 칩니다. 「[whisper]관찰은… 계속할게.[/whisper]」

도착 효과: 깃발 켬: [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1) / 깃발 켬: [`spark_isern`](../10_World_State_and_Flags/flags_stuv.md#spark_isern) / {"type": "favor", "who": "isern", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 4}"}

### node pal

`data/dialogues/bond_isern_1.json:14` · 화자 이세른 · **대화 끝**

> 「그건 0이라서 셀 것이 없어요.」 그렇게 말하면서 이세른의 입꼬리가 올라갑니다. 당신은 손가락 하나를 폅니다. 「[surprise]…이건 무효예요.[/surprise]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 「그건 0이라서 셀 게 없어.」 그렇게 말하면서 이세른의 입꼬리가 올라갑니다. 당신은 손가락 하나를 폅니다. 「[surprise]…이건 무효야.[/surprise]」

도착 효과: 깃발 켬: [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1) / {"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"}

### node off

`data/dialogues/bond_isern_1.json:15` · 화자 이세른 · **대화 끝**

> 이세른이 고개를 끄덕이고 그 장을 깨끗이 찢어 불에 넣습니다. 타는 동안 막대 열한 개가 잠깐 빛납니다.

도착 효과: 깃발 켬: [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [spark](#node-spark) | greet「세 번은 당신 때문이에요. 자꾸 쳐다보게 돼서.」 | 깃발 켬: [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1)<br>깃발 켬: [`spark_isern`](../10_World_State_and_Flags/flags_stuv.md#spark_isern)<br>{"type": "favor", "who": "isern", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 4}"} |
| [pal](#node-pal) | greet「같이 세 줘요. 나는 당신이 웃은 횟수를 셀게요…」 | 깃발 켬: [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1)<br>{"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"} |
| [off](#node-off) | greet「세지 말아 주세요.」 | 깃발 켬: [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_isern_1`](../10_World_State_and_Flags/flags_abc.md#bond_isern_1) | 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 캠프 대화 조건 |
| [`spark_isern`](../10_World_State_and_Flags/flags_stuv.md#spark_isern) | 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) — 시작 노드 갈림(heart) |
