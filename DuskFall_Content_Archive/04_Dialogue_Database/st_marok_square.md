# st_marok_square — 재망토 단장 마로크

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 단장 마로크 / Commander Marok Els |
| 인물 | [재망토 단장 마로크](../03_NPC_Database/marok.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_marok_square.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 단장 마로크](../03_NPC_Database/marok.md)에게 말 걸기(칸 63,70) | `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | `data/maps/calledan.json:3295` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_marok_square.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「여기가 근위대 사열 자리였네. 나는 저…"]
  n1["q0<br/>「열다섯 해 동안 쏜 화살 수를 아네. …"]
  n2["q1<br/>「그때는 내가 쏘겠네. 자네들 먼저. 그…"]
  n0 -->|"1. 후회해요?"| n1
  n0 -->|"2. 우리가 위에서 실패하면요?"| n2
  n1 -->|"1. 우리가 위에서 실패하면요?"| n2
  n2 -->|"1. 후회해요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_marok_square.json:12` · 화자 재망토 단장 마로크

> 「여기가 근위대 사열 자리였네. 나는 저 끝, 셋째 돌에 섰지. 지금 서 보니 돌이 좀 내려앉았군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 후회해요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(king, seat, x_rite) · 엔진 실행 | `19` |
| 2 | 우리가 위에서 실패하면요? | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_marok_square.json:46` · 화자 재망토 단장 마로크

> 「열다섯 해 동안 쏜 화살 수를 아네. 자네들이 문을 열면, 그 수를 왕께 고하고 나서 후회할 참일세.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리가 위에서 실패하면요? | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(king, seat, x_rite) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_marok_square.json:73` · 화자 재망토 단장 마로크

> 「그때는 [drop]내가 쏘겠네.[/drop] 자네들 먼저. 그게 부탁이라면 부탁이고.」 그가 당신 어깨를 툭 칩니다. 손이 무겁습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 후회해요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
