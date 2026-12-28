# st_returned_f — 돌아온 사람

| 항목 | 내용 |
|---|---|
| 화자 | 돌아온 사람 / One Who Came Back |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_returned_f.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md) 그 자리의 사람에게 말 걸기(칸 55,8) | `lm_market_freed` | `data/maps/lent_market.json:700` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_returned_f.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「집에 가는 길을 물었더니 다들 말을 돌…"]
  n1["q0<br/>「아뇨. 천천히 갈 거라서요. 빨리 가면…"]
  n0 -->|"1. 같이 가 줄까요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_returned_f.json:12` · 화자 돌아온 사람

> 「집에 가는 길을 물었더니 다들 말을 돌려요. 그래서 알았죠, 집이 없구나. 괜찮아요. 길은 있을 거 아니에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가 줄까요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_returned_f.json:39` · 화자 돌아온 사람

> 「아뇨. 천천히 갈 거라서요. 빨리 가면 빨리 알게 되잖아요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
