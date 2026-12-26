# lm_guard — 모래시계 조합 경비

| 항목 | 내용 |
|---|---|
| 화자 | 모래시계 조합 경비 / Hourglass Guard |
| 인물 | [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md), [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md), [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 1/2 방문 |
| 원본 | `data/dialogues/lm_guard.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)에게 말 걸기(칸 38,19) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:180` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)에게 말 걸기(칸 47,19) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:190` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md)에게 말 걸기(칸 56,34) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:200` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)에게 말 걸기(칸 191,6) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:210` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md)에게 말 걸기(칸 192,9) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:220` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)에게 말 걸기(칸 186,9) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:230` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md)에게 말 걸기(칸 193,27) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | `data/maps/lent_market.json:240` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_share` | [p](#node-p) | `data/dialogues/lm_guard.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_guard.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_share "| n1
  n0["a<br/>경비의 허리춤에 작은 모래 주머니가 달려…"]
  n1["p<br/>경비가 당신의 인장을 보자마자 발을 모으…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_guard.json:9` · 화자 모래시계 조합 경비

> 경비의 허리춤에 작은 모래 주머니가 달려 있습니다. 아마 저것이 품삯일 겁니다. 「등 밑으로 다니십시오. 등 밖에서 쓰러지면 저희 책임이 아닙니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node p

`data/dialogues/lm_guard.json:10` · 화자 모래시계 조합 경비

> 경비가 당신의 인장을 보자마자 발을 모으고 자세를 고칩니다. 「지분 가진 분이시군요. 편히 다니십시오.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
