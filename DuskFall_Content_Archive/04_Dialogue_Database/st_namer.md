# st_namer — 이름을 적는 도렌

| 항목 | 내용 |
|---|---|
| 화자 | 이름을 적는 도렌 / Doren, Who Writes Names |
| 인물 | [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_namer.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md)에게 말 걸기(칸 76,39) | 조건 없음(항상) | `data/maps/calledan.json:2453` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_namer.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>노인이 무릎에 판자를 얹고 굳은 신하들의…"]
  n1["q0<br/>「해가 지면 다들 한꺼번에 깨거나, 한꺼…"]
  n2["q1<br/>노인이 첫 장을 넘겨 보여 줍니다. 맨 …"]
  n0 -->|"1. 왜 적고 있어요?"| n1
  n0 -->|"2. 본인 이름도 적었어요?"| n2
  n1 -->|"1. 본인 이름도 적었어요?"| n2
  n2 -->|"1. 왜 적고 있어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_namer.json:12` · 화자 이름을 적는 도렌

> 노인이 무릎에 판자를 얹고 굳은 신하들의 이름을 적고 있습니다. 「저 양반은 콧대로 알았고, 저 부인은 반지로 알았소. 저기 저 젊은이가 문제요. 아무 특징이 없어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 적고 있어요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | 본인 이름도 적었어요? | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_namer.json:46` · 화자 이름을 적는 도렌

> 「해가 지면 다들 한꺼번에 깨거나, 한꺼번에 죽거나 할 거 아니오. 어느 쪽이든 부를 이름은 있어야지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 본인 이름도 적었어요? | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_namer.json:73` · 화자 이름을 적는 도렌

> 노인이 첫 장을 넘겨 보여 줍니다. 맨 윗줄에 이미 적혀 있습니다. 「급한 순서대로 적었소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 적고 있어요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
