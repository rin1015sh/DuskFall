# lg_face_roen — 판사 로엔 하스트

| 항목 | 내용 |
|---|---|
| 화자 | 판사 로엔 하스트 / Judge Roen Hast |
| 인물 | [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 1(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 1/1 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/lg_face_roen.json` |
| 기획 메모(원본 note_ko) | 데려온 판사 — 광장에서 판결을 읽는다. 왕 앞의 말(vesperon_last)로 이어진다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)에게 말 걸기(칸 76,81) | `lg_home` 그리고 `lg_judge_free` | `data/maps/calledan.json:1493` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_face_roen.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>판사가 분수 턱에 올라서서 판결문을 읽고…"]
  n1(["king<br/>「전할 것 없소. 탑까지 들릴 거요. 거…"])
  class n1 fin
  n0 -->|"1. 왕한테도 전할게요."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_face_roen.json:9` · 화자 판사 로엔 하스트

> 판사가 분수 턱에 올라서서 판결문을 읽고, 산 사람들이 굳은 사람들 틈에 섞여 듣고 있습니다. 한 줄을 읽고 숨을 고른 다음 또 한 줄을 읽습니다. 그런데 줄과 줄 사이가 조금씩 길어지는 것 같습니다. 「[stern]열한 줄까지 왔소. 서른 줄이오. [slow]끝까지 갈 거요.[/slow][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왕한테도 전할게요. | — | → [king](#node-king) | 구현 완료 — 엔진 실행 | `9` |

### node king

`data/dialogues/lg_face_roen.json:10` · 화자 판사 로엔 하스트 · **대화 끝**

> 「전할 것 없소. 탑까지 들릴 거요. 거기 있는 사람한테 하나만 물어 주시오. 물었느냐고.」

도착 효과: 대화 끝

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [king](#node-king) | greet「왕한테도 전할게요.」 | 대화 끝 |

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
