# st_last_march — 등을 든 사람

| 항목 | 내용 |
|---|---|
| 화자 | 등을 든 사람 / Lantern-Bearer |
| 인물 | [등을 든 사람](../03_NPC_Database/calledan__march_0.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 6(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/st_last_march.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)에게 말 걸기(칸 31,98) | 꺼짐(`fest_march_done`) | `data/maps/calledan.json:3280` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)에게 말 걸기(칸 31,100) | 꺼짐(`fest_march_done`) | `data/maps/calledan.json:3281` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)에게 말 걸기(칸 31,102) | 꺼짐(`fest_march_done`) | `data/maps/calledan.json:3282` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)에게 말 걸기(칸 30,104) | 꺼짐(`fest_march_done`) | `data/maps/calledan.json:3283` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)에게 말 걸기(칸 30,106) | 꺼짐(`fest_march_done`) | `data/maps/calledan.json:3284` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등을 든 사람](../03_NPC_Database/calledan__march_0.md)에게 말 걸기(칸 30,108) | 꺼짐(`fest_march_done`) | `data/maps/calledan.json:3285` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_last_march.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>굳은 인파 속에 등 여섯 개가 켜져 있습…"]
  n1["why<br/>「앞에 서 있잖소, 저것들이.」 노인의 …"]
  n2["go<br/>뒤에 선 여자가 등을 고쳐 듭니다. 「그…"]
  n0 -->|"1. 왜 멈췄어요?"| n1
  n0 -->|"2. 우리가 앞을 트겠습니다."| n2
  n1 -->|"1. 우리가 앞을 트겠습니다."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_last_march.json:12` · 화자 등을 든 사람

> 굳은 인파 속에 등 여섯 개가 켜져 있습니다. 맨 앞 노인은 발을 반쯤 든 채로 북쪽을 봅니다. 불꽃만 흔들립니다. 「…광장까지. 이름 읽는 데까지만 가면 되는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 멈췄어요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 우리가 앞을 트겠습니다. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `26` |
| 3 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `33` |

### node why

`data/dialogues/st_last_march.json:46` · 화자 등을 든 사람

> 「앞에 서 있잖소, 저것들이.」 노인의 눈이 거리 저편을 가리킵니다. 인파 사이에서 호박빛 어깨 하나가 이쪽으로 돌아섭니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리가 앞을 트겠습니다. | — | → [go](#node-go) | 구현 완료 — 엔진 실행 | `53` |
| 2 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `60` |

### node go

`data/dialogues/st_last_march.json:73` · 화자 등을 든 사람

> 뒤에 선 여자가 등을 고쳐 듭니다. 「그럼 걸을게요. 저것들 하나씩 다 잡으려 들지 마요. 우리 앞만 비면 돼요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `80` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
