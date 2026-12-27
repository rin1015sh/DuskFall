# st_square_brother_b — 저녁의 집 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 수사 / Brother of Evening |
| 인물 | [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_square_brother_b.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md)에게 말 걸기(칸 89,70) | 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) 그리고 꺼짐(`orel_letters_swapped`) | `data/maps/calledan.json:3359` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_square_brother_b.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「저 재망토 기사님이 아까 저한테 인사를…"]
  n1["q0<br/>「그런가요. 그럼 이따 또 해 보겠습니다…"]
  n0 -->|"1. 잘한 것 같은데요."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_square_brother_b.json:12` · 화자 저녁의 집 수사

> 「저 재망토 기사님이 아까 저한테 인사를 하셨어요. 그러고는 화를 내시던데, 제가 뭘 잘못했을까요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잘한 것 같은데요. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(king, seat, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_square_brother_b.json:39` · 화자 저녁의 집 수사

> 「그런가요. 그럼 이따 또 해 보겠습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
