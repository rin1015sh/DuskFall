# st_porter — 문 닫아 주는 앤

| 항목 | 내용 |
|---|---|
| 화자 | 문 닫아 주는 앤 / Ann, Who Shuts Doors |
| 인물 | [문 닫아 주는 앤](../03_NPC_Database/calledan__ch_porter.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_porter.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [문 닫아 주는 앤](../03_NPC_Database/calledan__ch_porter.md)에게 말 걸기(칸 149,100) | 조건 없음(항상) | `data/maps/calledan.json:3244` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_porter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「발 닦고 들어와요. 아니, 우리 집 말…"]
  n1["q0<br/>「얼굴만요. 눈을 뜨고 있잖아요. 먼지 …"]
  n2["q1<br/>「하루에 네 집. 아흐레면 한 바퀴예요.…"]
  n0 -->|"1. 굳은 사람들을 닦아 줘요?"| n1
  n0 -->|"2. 혼자서 그 많은 집을요?"| n2
  n1 -->|"1. 혼자서 그 많은 집을요?"| n2
  n2 -->|"1. 굳은 사람들을 닦아 줘요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_porter.json:12` · 화자 문 닫아 주는 앤

> 「발 닦고 들어와요. 아니, 우리 집 말고, 앞으로 남의 집 들어갈 때요. 나올 때 문도 닫고. 바람 들어가면 먼지가 앉아서 내가 또 닦아야 돼요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 굳은 사람들을 닦아 줘요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | 혼자서 그 많은 집을요? | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_porter.json:46` · 화자 문 닫아 주는 앤

> 「얼굴만요. 눈을 뜨고 있잖아요. 먼지 앉으면 따갑지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 혼자서 그 많은 집을요? | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_porter.json:73` · 화자 문 닫아 주는 앤

> 「하루에 네 집. 아흐레면 한 바퀴예요. 한 바퀴 돌면 첫 집에 또 먼지가 있고. 사는 게 원래 그런 거지, 뭐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 굳은 사람들을 닦아 줘요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
