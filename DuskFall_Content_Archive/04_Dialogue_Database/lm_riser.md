# lm_riser — 일어선 빚꾼

| 항목 | 내용 |
|---|---|
| 화자 | 일어선 빚꾼 / Risen Debtor |
| 인물 | [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 0(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 1/2 방문 |
| 원본 | `data/dialogues/lm_riser.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)에게 말 걸기(칸 32,43) | `lm_crowd_won` | `data/maps/lent_market.json:326` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)에게 말 걸기(칸 37,44) | `lm_crowd_won` | `data/maps/lent_market.json:337` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md)에게 말 걸기(칸 40,45) | `lm_crowd_won` | `data/maps/lent_market.json:348` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_market_freed` | [b](#node-b) | `data/dialogues/lm_riser.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_riser.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_market_freed "| n1
  n0(["a<br/>「도리깨는 쳐 봤어도 창은 처음이에요. …"])
  class n0 fin
  n1(["b<br/>「이겼는데 배가 고파요. 이기면 안 고플…"])
  class n1 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_riser.json:9` · 화자 일어선 빚꾼 · **대화 끝**

> 「도리깨는 쳐 봤어도 창은 처음이에요. 끝이 뾰족한 도리깨라고 생각하려고요.」

### node b

`data/dialogues/lm_riser.json:10` · 화자 일어선 빚꾼 · **대화 끝**

> 「[tired]이겼는데 배가 고파요. 이기면 안 고플 줄 알았어요.[/tired]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [a](#node-a) | 바로 | 변화 없음 |
| [b](#node-b) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
