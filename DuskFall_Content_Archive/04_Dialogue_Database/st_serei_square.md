# st_serei_square — 원장 세레이

| 항목 | 내용 |
|---|---|
| 화자 | 원장 세레이 / Abbot Serei |
| 인물 | [원장 세레이](../03_NPC_Database/serei.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_serei_square.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)에게 말 걸기(칸 88,68) | (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) | `data/maps/calledan.json:3337` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_serei_square.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「쉼터 사람들을 데리고 나오는 데 이틀이…"]
  n1["q0<br/>「시간이 흐르면 다시 아프겠지요. 아픈 …"]
  n0 -->|"1. 그 사람들은 어떻게 돼요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_serei_square.json:12` · 화자 원장 세레이

> 「쉼터 사람들을 데리고 나오는 데 이틀이 걸렸어요. 다들 해가 어느 쪽이냐고 물으시더군요. 저도 모른다고 했습니다. 처음으로 모른다고 했어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 사람들은 어떻게 돼요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_serei_square.json:39` · 화자 원장 세레이

> 「시간이 흐르면 다시 아프겠지요. 아픈 데 대는 손이 저희한테 마흔여섯 개 있습니다. 세어 봤어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
