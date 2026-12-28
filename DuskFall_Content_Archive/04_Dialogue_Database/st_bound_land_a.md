# st_bound_land_a — 바르탄 사람

| 항목 | 내용 |
|---|---|
| 화자 | 바르탄 사람 / Vartan Villager |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_bound_land_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 142,62) | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) | `data/maps/calledan.json:3935` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) 그 자리의 사람에게 말 걸기(칸 144,64) | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) | `data/maps/calledan.json:3985` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_bound_land_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「사슬요? 아, 이거요. 영주님이 채우셨…"]
  n1["q0<br/>「무섭죠. 근데 옆집도 여기 있고 앞집도…"]
  n0 -->|"1. 무섭지 않아요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_bound_land_a.json:12` · 화자 바르탄 사람

> 「사슬요? 아, 이거요. 영주님이 채우셨어요. 저희가 해 달라고 했고요. 땅이 끌려가면 같이 끌려가겠다고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무섭지 않아요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_bound_land_a.json:39` · 화자 바르탄 사람

> 「무섭죠. 근데 옆집도 여기 있고 앞집도 여기 있어서, 안 오면 그게 더 무서웠을 거예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
