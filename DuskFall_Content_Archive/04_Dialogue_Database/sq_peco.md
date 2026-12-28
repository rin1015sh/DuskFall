# sq_peco — 돌 놓는 페코

| 항목 | 내용 |
|---|---|
| 화자 | 돌 놓는 페코 / Peco the Stone Player |
| 인물 | [돌 놓는 페코](../03_NPC_Database/lent_market__peco.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/sq_peco.json` |
| 기획 메모(원본 note_ko) | 하루장터의 세 돌 잇기 상대(market_stones). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [돌 놓는 페코](../03_NPC_Database/lent_market__peco.md)에게 말 걸기(칸 29,46) | 조건 없음(항상) | `data/maps/lent_market.json:175` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_peco.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>노인이 물통을 엎어 놓고 그 위에 분필로…"]
  n1["rule<br/>「돌 셋을 번갈아 놓아. 한 줄이 되면 …"]
  n2(["play<br/>노인이 손바닥으로 판을 쓱 문지릅니다."])
  class n2 fin
  n3(["bye<br/>「돌은 어디 안 가.」 노인이 돌 하나를…"])
  class n3 fin
  n0 -->|"1. 한 판 둬요."| n2
  n0 -->|"2. 어떻게 하는 놀이예요?"| n1
  n0 -->|"3. 다음에요."| n3
  n1 -->|"1. 한 판 둬요."| n2
  n1 -->|"2. 다음에요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_peco.json:9` · 화자 돌 놓는 페코

> 노인이 물통을 엎어 놓고 그 위에 분필로 아홉 칸을 그렸습니다. 흰 돌 셋, 검은 돌 셋. 「[grin]앉아, 앉아.[/grin] 하루를 걸면 조합이 잡아가니까, 돈만 받아.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 판 둬요. | — | → [play](#node-play) | 구현 완료 — 엔진 실행 | `9` |
| 2 | 어떻게 하는 놀이예요? | — | → [rule](#node-rule) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 3 | 다음에요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `9` |

### node rule

`data/dialogues/sq_peco.json:10` · 화자 돌 놓는 페코

> 「돌 셋을 번갈아 놓아. 한 줄이 되면 이겨. 다 놓고도 줄이 안 나오면? [b]한 칸씩 밀어.[/b] 그래서 비기는 법이 없지. 첫 돌은 가운데 못 놔. 그건 어머니가 정한 거야. 안 그러면 내가 맨날 이겼거든.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 판 둬요. | — | → [play](#node-play) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 다음에요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node play

`data/dialogues/sq_peco.json:11` · 화자 돌 놓는 페코 · **대화 끝**

> 노인이 손바닥으로 판을 쓱 문지릅니다.

도착 효과: {"type": "play_table", "table": "market_stones", "ko": "{\"type\": \"play_table\", \"table\": \"market_stones\"}"}

### node bye

`data/dialogues/sq_peco.json:12` · 화자 돌 놓는 페코 · **대화 끝**

> 「돌은 어디 안 가.」 노인이 돌 하나를 딱 소리 나게 내려놓습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [play](#node-play) | greet「한 판 둬요.」 | {"type": "play_table", "table": "market_stones", "ko": "{\"type\": \"play_table\", \"table\": \"market_stones\"}"} |
| [bye](#node-bye) | greet「다음에요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
