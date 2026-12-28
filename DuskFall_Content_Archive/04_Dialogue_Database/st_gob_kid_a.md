# st_gob_kid_a — 고블린 아이

| 항목 | 내용 |
|---|---|
| 화자 | 고블린 아이 / Goblin Child |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_gob_kid_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 그 자리의 사람에게 말 걸기(칸 11,44) | 조건 없음(항상) | `data/maps/frozen_ford.json:275` |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 그 자리의 사람에게 말 걸기(칸 14,48) | 조건 없음(항상) | `data/maps/frozen_ford.json:335` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_gob_kid_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「나 이 흔들려!」 아이가 앞니를 손가락…"]
  n1["q0<br/>「우리 지붕 없는데.」 아이가 심각하게 …"]
  n0 -->|"1. 빠지면 지붕에 던져."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_gob_kid_a.json:12` · 화자 고블린 아이

> 「나 이 흔들려!」 아이가 앞니를 손가락으로 밀어 보입니다. 이는 꿈쩍도 하지 않습니다. 「열다섯 해째 흔들려.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 빠지면 지붕에 던져. | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_gob_kid_a.json:39` · 화자 고블린 아이

> 「우리 지붕 없는데.」 아이가 심각하게 생각합니다. 「할매 머리에 던질래.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
