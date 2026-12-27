# st_waiting_d — 번호표를 쥔 사람

| 항목 | 내용 |
|---|---|
| 화자 | 번호표를 쥔 사람 / One Holding a Number |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [이름의 서고](../02_World_and_Maps/name_library.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_waiting_d.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) 그 자리의 사람에게 말 걸기(칸 3,30) | 꺼짐(`nl_names_free`) | `data/maps/name_library.json:56` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_waiting_d.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>옆 사람에게 기대 졸던 노인이 눈을 뜹니…"]
  n1["q0<br/>「이 친구 어깨가 배길 만큼.」 옆 사람…"]
  n0 -->|"1. 언제부터 기다렸어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_waiting_d.json:12` · 화자 번호표를 쥔 사람

> 옆 사람에게 기대 졸던 노인이 눈을 뜹니다. 「해가 떴나?」 당신이 고개를 젓자 도로 기댑니다. 「그럼 깨우지 말게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 언제부터 기다렸어요? | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_waiting_d.json:39` · 화자 번호표를 쥔 사람

> 「이 친구 어깨가 배길 만큼.」 옆 사람이 「사 년요」 하고 대신 대답합니다. 어깨는 빼지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
