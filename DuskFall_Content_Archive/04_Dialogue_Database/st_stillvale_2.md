# st_stillvale_2 — 고요골 사람

| 항목 | 내용 |
|---|---|
| 화자 | 고요골 사람 / Stillvale Villager |
| 인물 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_2.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_stillvale_2.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [고요골 사람](../03_NPC_Database/amber_fields__stillvale_2.md)에게 말 걸기(칸 92,113) | 조건 없음(항상) | `data/maps/amber_fields.json:1153` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_stillvale_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「우리 애가 여섯 살이에요. 작년에도 여…"]
  n1["q0<br/>「…일곱 살 되면 말을 태워 준다고 했거…"]
  n0 -->|"1. 애한테 물어봤어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_stillvale_2.json:12` · 화자 고요골 사람

> 「우리 애가 여섯 살이에요. 작년에도 여섯 살이었고요. 신발값이 안 들어서 좋아요. 좋죠. 좋은 거죠?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 애한테 물어봤어요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_stillvale_2.json:39` · 화자 고요골 사람

> 「…일곱 살 되면 말을 태워 준다고 했거든요. 요즘은 말 얘기를 안 해요. 저도 안 꺼내고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
