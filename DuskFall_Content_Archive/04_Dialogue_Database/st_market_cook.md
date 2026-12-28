# st_market_cook — 밥집 도나

| 항목 | 내용 |
|---|---|
| 화자 | 밥집 도나 / Donna of the Eating House |
| 인물 | [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_market_cook.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md)에게 말 걸기(칸 24,44) | 조건 없음(항상) | `data/maps/lent_market.json:2059` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_market_cook.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「앉아요. 오늘은 콩죽, 내일은 어제 남…"]
  n1["q0<br/>「매일요. 죽 한 그릇에 십 분이래요. …"]
  n0 -->|"1. 시간으로 내겠다는 사람도 있어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_market_cook.json:12` · 화자 밥집 도나

> 「앉아요. 오늘은 콩죽, 내일은 어제 남은 콩죽. 돈으로 내요. 시간으로는 안 받아요, 우리 집은.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 시간으로 내겠다는 사람도 있어요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_market_cook.json:39` · 화자 밥집 도나

> 「매일요. 죽 한 그릇에 십 분이래요. 십 분이면 [sad]애가 넘어졌다 일어나서 자랑하러 올 시간인데.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
