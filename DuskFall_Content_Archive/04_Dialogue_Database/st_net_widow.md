# st_net_widow — 그물 집 사브

| 항목 | 내용 |
|---|---|
| 화자 | 그물 집 사브 / Sabe of the Net House |
| 인물 | [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_net_widow.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md)에게 말 걸기(칸 20,19) | 조건 없음(항상) | `data/maps/drowned_bells.json:1566` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_net_widow.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「들어와요, 문 활짝 열고. 닫아 두면 …"]
  n1["q0<br/>「반은 남편, 반은 나. 왼손잡이라 매듭…"]
  n0 -->|"1. 누구 그물이에요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_net_widow.json:12` · 화자 그물 집 사브

> 「들어와요, 문 활짝 열고. 닫아 두면 물소리가 나거든요. 물은 벌써 다 빠졌는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구 그물이에요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_net_widow.json:39` · 화자 그물 집 사브

> 「반은 남편, 반은 나. 왼손잡이라 매듭이 거꾸로예요. 그게 싫어서 평생 잔소리했는데, 지금은 그 반쪽만 못 자르겠어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
