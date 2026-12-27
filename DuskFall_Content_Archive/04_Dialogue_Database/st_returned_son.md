# st_returned_son — 돌아온 아들 하인

| 항목 | 내용 |
|---|---|
| 화자 | 돌아온 아들 하인 / Hein, the Son Come Home |
| 인물 | [돌아온 아들 하인](../03_NPC_Database/calledan__ch_returned_son.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_returned_son.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [돌아온 아들 하인](../03_NPC_Database/calledan__ch_returned_son.md)에게 말 걸기(칸 64,116) | 조건 없음(항상) | `data/maps/calledan.json:2979` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_returned_son.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>남자가 굳은 여자 앞에 의자를 놓고 마주…"]
  n1["q0<br/>「물 뜨러 우물에 갔었어요. 열두 살 때…"]
  n2["q1<br/>「세 번이요.」 그가 두 손을 펴 여자 …"]
  n0 -->|"1. 어떻게 살아 있어요?"| n1
  n0 -->|"2. 손은 씻었어요?"| n2
  n1 -->|"1. 손은 씻었어요?"| n2
  n2 -->|"1. 어떻게 살아 있어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_returned_son.json:12` · 화자 돌아온 아들 하인

> 남자가 굳은 여자 앞에 의자를 놓고 마주 앉아 있습니다. 여자가 가리키는 손끝이 남자의 이마에 닿을 듯합니다. 「[smile]밥 먹기 전에 손 씻으래요. 지금 저 손가락이 그 말이에요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어떻게 살아 있어요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | 손은 씻었어요? | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_returned_son.json:46` · 화자 돌아온 아들 하인

> 「물 뜨러 우물에 갔었어요. 열두 살 때. 성문 밖 우물이 더 시원해서요. 그게 다예요. 정말 그게 다예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손은 씻었어요? | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_returned_son.json:73` · 화자 돌아온 아들 하인

> 「세 번이요.」 그가 두 손을 펴 여자 앞에 보여 줍니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어떻게 살아 있어요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
