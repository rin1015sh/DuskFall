# lm_knife — 트릭의 칼잡이

| 항목 | 내용 |
|---|---|
| 화자 | 트릭의 칼잡이 / Trick's Knife |
| 인물 | [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 1 · 선택지 0(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 1/1 방문 |
| 원본 | `data/dialogues/lm_knife.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)에게 말 걸기(칸 51,60) | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | `data/maps/lent_market.json:303` |
| [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)에게 말 걸기(칸 48,62) | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | `data/maps/lent_market.json:314` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_knife.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0(["a<br/>「말 걸지 마. 나 벽이야. 벽이 대답하…"])
  class n0 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_knife.json:8` · 화자 트릭의 칼잡이 · **대화 끝**

> 「[angry]말 걸지 마. 나 벽이야. 벽이 대답하는 거 봤냐, 시발.[/angry]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [a](#node-a) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
