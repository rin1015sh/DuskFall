# st_pilgrim_a — 병든 순례자

| 항목 | 내용 |
|---|---|
| 화자 | 병든 순례자 / Sick Pilgrim |
| 인물 | [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_0.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_pilgrim_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_0.md)에게 말 걸기(칸 70,128) | 조건 없음(항상) | `data/maps/house_of_evening.json:169` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_pilgrim_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「먼저 가세요. 저는 좀 앉아 있으려고요…"]
  n1["q0<br/>「폐요. 염색 일을 스무 해 했거든요. …"]
  n0 -->|"1. 어디가 아파요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_pilgrim_a.json:12` · 화자 병든 순례자

> 「먼저 가세요. 저는 좀 앉아 있으려고요. 앉은 김에 줄도 서고, 줄 선 김에 앉아 있고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어디가 아파요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_pilgrim_a.json:39` · 화자 병든 순례자

> 「폐요. 염색 일을 스무 해 했거든요. 기침하면 파란 게 나와요. 예쁜 파랑인데, 그 색은 이제 아무도 못 내요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
