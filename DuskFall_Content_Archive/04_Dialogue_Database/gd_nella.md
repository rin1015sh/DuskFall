# gd_nella — 산파 넬라

| 항목 | 내용 |
|---|---|
| 화자 | 산파 넬라 / Nella the Midwife |
| 인물 | [산파 넬라](../03_NPC_Database/lent_market__gd_nella.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/gd_nella.json` |
| 기획 메모(원본 note_ko) | 문을 닫은 날에 먼저 나간 사람 — 그날 뒤로 아이를 이백열하나 받았다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [산파 넬라](../03_NPC_Database/lent_market__gd_nella.md)에게 말 걸기(칸 36,40) | `gd_out_nella` | `data/maps/lent_market.json:614` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [동행: torvan] | [torvan](#node-torvan) | `data/dialogues/gd_nella.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gd_nella.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" 동행: torvan "| n2
  n0["greet<br/>손이 붉은 할머니가 대야를 비웁니다. 「…"]
  n1(["gate<br/>「내 뒤에 하나 더 있었어요. 만삭이었고…"])
  class n1 fin
  n2["torvan<br/>손이 붉은 할머니가 토르방을 보자마자 말…"]
  n3(["torvan2<br/>토르방이 입속으로 숫자를 한 번 되풀이합…"])
  class n3 fin
  n0 -->|"1. 그날 문 앞은 어땠어요?"| n1
  n2 -->|"1. (토르방을 본다)"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gd_nella.json:21` · 화자 산파 넬라

> 손이 붉은 할머니가 대야를 비웁니다. 「이백열하나. 일곱째 관문에서 나온 뒤로 받은 애들이에요. 누가 세라고 한 건 아닌데 세게 되데요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그날 문 앞은 어땠어요? | — | → [gate](#node-gate) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (인사한다) | — | — | 구현 완료 — 엔진 실행 | `35` |

### node gate

`data/dialogues/gd_nella.json:43` · 화자 산파 넬라 · **대화 끝**

> 「내 뒤에 하나 더 있었어요. 만삭이었고.」 넬라가 대야를 털어 엎어 놓습니다. 「이백열둘째는 아직 문 안에 있는 거지.」

### node torvan

`data/dialogues/gd_nella.json:51` · 화자 산파 넬라

> 손이 붉은 할머니가 토르방을 보자마자 말합니다. 넬라: 「이백열하나.」 토르방: 「뭐가.」 넬라: 「자네가 날 먼저 밀어내고 나서 받은 애들. 듣고 싶지 않아도 들어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (토르방을 본다) | — | → [torvan2](#node-torvan2) | 구현 완료 — 엔진 실행 | `58` |

### node torvan2

`data/dialogues/gd_nella.json:67` · 화자 산파 넬라 · **대화 끝**

> 토르방이 입속으로 숫자를 한 번 되풀이합니다. 넬라가 젖은 손으로 그의 뺨을 두 번 두드립니다. 넬라: 「수염은 깎고. 딸이 못 알아봐.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [gate](#node-gate) | greet「그날 문 앞은 어땠어요?」 | 변화 없음 |
| [torvan2](#node-torvan2) | torvan「(토르방을 본다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
