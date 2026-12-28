# st_shelter_c — 저녁의 집 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 수사 / Brother of Evening |
| 인물 | [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_2.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_shelter_c.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_2.md)에게 말 걸기(칸 104,49) | 조건 없음(항상) | `data/maps/house_of_evening.json:103` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_shelter_c.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「시트를 갈아야 하는데, 더러워지질 않습…"]
  n1["q0<br/>「매일이요. 한 번은 제가 일부러 차를 …"]
  n0 -->|"1. 그래도 가는 거예요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_shelter_c.json:12` · 화자 저녁의 집 수사

> 「[whisper]시트를 갈아야 하는데, 더러워지질 않습니다. 이 일을 배울 때 어머니가 그러셨어요. 때 묻는 게 사는 거라고.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래도 가는 거예요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_shelter_c.json:39` · 화자 저녁의 집 수사

> 「[whisper]매일이요. 한 번은 제가 일부러 차를 쏟았습니다. 빨래를 하고 싶어서요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
