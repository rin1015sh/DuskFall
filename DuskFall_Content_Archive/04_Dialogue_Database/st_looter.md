# st_looter — 빈집 도는 셉

| 항목 | 내용 |
|---|---|
| 화자 | 빈집 도는 셉 / Sepp the House-Picker |
| 인물 | [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/3 방문 |
| 원본 | `data/dialogues/st_looter.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md)에게 말 걸기(칸 16,69) | 꺼짐(`square_blocked`) | `data/maps/calledan.json:1931` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_looter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>자루를 멘 남자가 화들짝 놀라 두 손을 …"]
  n1["q0<br/>「…아무 말도 안 하죠. 그래서 숟가락만…"]
  n2["q1<br/>「…우리 애 거예요. 여기, 우리 집이었…"]
  n0 -->|"1. 뭐라던가요?"| n1
  n0 -->|"2. 신발은 왜 챙겼어요?"| n2
  n1 -->|"1. 신발은 왜 챙겼어요?"| n2
  n2 -->|"1. 뭐라던가요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_looter.json:12` · 화자 빈집 도는 셉

> 자루를 멘 남자가 화들짝 놀라 두 손을 듭니다. 자루가 떨어지며 숟가락 소리가 납니다. 「[fear]안 훔쳤어요. 아니, 훔쳤는데, 주인이 저기 서 있어서 물어는 봤어요.[/fear]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭐라던가요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(black, king, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | 신발은 왜 챙겼어요? | — | → [q1](#node-q1) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node q0

`data/dialogues/st_looter.json:46` · 화자 빈집 도는 셉

> 「…아무 말도 안 하죠. 그래서 숟가락만 가져가려고요. 말리면 두고 가고.」 그는 정말로 잠시 기다려 봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 신발은 왜 챙겼어요? | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(black, king, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `53` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node q1

`data/dialogues/st_looter.json:73` · 화자 빈집 도는 셉

> 「[sad]…우리 애 거예요. 여기, 우리 집이었거든요. 그날 나는 성 밖에 술 마시러 나가 있었고요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭐라던가요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `80` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `87` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
