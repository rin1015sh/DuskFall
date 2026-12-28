# cw_guard — 홉고블린 병사

| 항목 | 내용 |
|---|---|
| 화자 | 홉고블린 병사 / Hobgoblin Soldier |
| 인물 | [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md), [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md), [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 4(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 4/5 방문 |
| 원본 | `data/dialogues/cw_guard.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 — 병사들의 짧은 말. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md)에게 말 걸기(칸 18,12) | 꺼짐(`cw_drove`) | `data/maps/charcoal_wood.json:146` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md)에게 말 걸기(칸 22,14) | 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`) | `data/maps/charcoal_wood.json:157` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)에게 말 걸기(칸 36,33) | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) | `data/maps/charcoal_wood.json:168` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_deal` | [deal](#node-deal) | `data/dialogues/cw_guard.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_guard.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_deal "| n3
  n0["greet<br/>병사가 언 손가락에 입김을 붑니다. 「숯…"]
  n1["fingers<br/>장갑 낀 손에 손가락이 셋뿐입니다. 「둘…"]
  n2(["ford<br/>「해가 안 지는 땅 북쪽. 거기는 겨울이…<br/>⚑cw_ford_heard"])
  class n2 fin
  n3(["deal<br/>「대장이 웃었어.」 병사가 주위를 둘러보…"])
  class n3 fin
  n4(["leave<br/>입김이 한 번 더 하얗게 오릅니다."])
  class n4 fin
  n0 -->|"1. 손가락이 왜 그래?"| n1
  n0 -->|"2. (지나간다)"| n4
  n1 -->|"1. 어느 여울?"| n2
  n1 -->|"2. (지나간다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_guard.json:10` · 화자 홉고블린 병사

> 병사가 언 손가락에 입김을 붑니다. 「[stern]숯만 봐. 나 말고.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손가락이 왜 그래? | — | → [fingers](#node-fingers) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node fingers

`data/dialogues/cw_guard.json:11` · 화자 홉고블린 병사

> 장갑 낀 손에 손가락이 셋뿐입니다. 「둘은 여울에 두고 왔어. [slow]얼음이 달라고 해서.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어느 여울? | — | → [ford](#node-ford) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node ford

`data/dialogues/cw_guard.json:12` · 화자 홉고블린 병사 · **대화 끝**

> 「해가 안 지는 땅 북쪽. 거기는 [b]겨울이 멈췄어.[/b] 열다섯 해째 같은 눈이 내려.」 병사가 다시 숯마당을 봅니다. 「말 많이 했다. 가.」

도착 효과: 깃발 켬: [`cw_ford_heard`](../10_World_State_and_Flags/flags_abc.md#cw_ford_heard)

### node deal

`data/dialogues/cw_guard.json:13` · 화자 홉고블린 병사 · **대화 끝**

> 「대장이 웃었어.」 병사가 주위를 둘러보고 말합니다. 「[whisper]소문내지 마.[/whisper]」

### node leave

`data/dialogues/cw_guard.json:14` · 화자 홉고블린 병사 · **대화 끝**

> 입김이 한 번 더 하얗게 오릅니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ford](#node-ford) | greet「손가락이 왜 그래?」 → fingers「어느 여울?」 | 깃발 켬: [`cw_ford_heard`](../10_World_State_and_Flags/flags_abc.md#cw_ford_heard) |
| [deal](#node-deal) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(지나간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_ford_heard`](../10_World_State_and_Flags/flags_abc.md#cw_ford_heard) | ⚠ 쓰는 곳 없음 |
