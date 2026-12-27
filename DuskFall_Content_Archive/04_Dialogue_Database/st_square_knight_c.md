# st_square_knight_c — 재망토 기사

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 기사 / Ashcloak Knight |
| 인물 | [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_square_knight_c.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md)에게 말 걸기(칸 64,73) | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | `data/maps/calledan.json:3326` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_square_knight_c.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「저쪽 흰옷들이랑 눈 마주치지 마라. 눈…"]
  n1["q0<br/>「그 말을 아까 저쪽 수사도 하더라. 그…"]
  n0 -->|"1. 안 싸우면 되잖아."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_square_knight_c.json:12` · 화자 재망토 기사

> 「저쪽 흰옷들이랑 눈 마주치지 마라. 눈 마주치면 인사를 한다. 그럼 나도 해야 되고, 그럼 이따가 베기가 나쁘다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 싸우면 되잖아. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(king, seat, x_erase, x_rite) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_square_knight_c.json:39` · 화자 재망토 기사

> 「[grin]그 말을 아까 저쪽 수사도 하더라. 그래서 인사했지. 망했다.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
