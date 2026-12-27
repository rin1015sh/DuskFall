# st_debt_guard — 저녁의 집 경비

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 경비 / House of Evening Guard |
| 인물 | [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_debt_guard.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md)에게 말 걸기(칸 46,87) | `act1_odric_blackmailed` | `data/maps/amber_fields.json:1202` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md)에게 말 걸기(칸 46,95) | `act1_odric_blackmailed` | `data/maps/amber_fields.json:1213` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_debt_guard.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「난 삯 받고 서 있는 거요. 길을 막으…"]
  n1["q0<br/>「무섭게 생겼으니까 무섭게 있으라는 거지…"]
  n0 -->|"1. 그게 뭔데요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_debt_guard.json:12` · 화자 저녁의 집 경비

> 「난 삯 받고 서 있는 거요. 길을 막으라면 막고, 비키라면 비키고. 지금은 '막지는 말고 서 있으라'고 하는군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그게 뭔데요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_debt_guard.json:39` · 화자 저녁의 집 경비

> 「무섭게 생겼으니까 무섭게 있으라는 거지.」 경비가 한숨을 쉽니다. 「우리 딸은 안 무서워하던데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
