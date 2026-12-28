# st_tithe_monk — 저녁의 집 수사

| 항목 | 내용 |
|---|---|
| 화자 | 저녁의 집 수사 / Brother of Evening |
| 인물 | [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_tithe_monk.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md)에게 말 걸기(칸 113,92) | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | `data/maps/vartan_march.json:765` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_tithe_monk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「열두 분입니다. 명부에는 열 분으로 적…"]
  n1["q0<br/>수사가 명부를 덮었다가 다시 펼칩니다. …"]
  n0 -->|"1. 다 돌려보내면 되잖아요."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_tithe_monk.json:12` · 화자 저녁의 집 수사

> 「열두 분입니다. 명부에는 열 분으로 적혀 있고요. 둘이 남는데, 아무도 돌아가겠다고 하질 않습니다. 줄 끝에 계신 분들이 부부라서요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다 돌려보내면 되잖아요. | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_tithe_monk.json:39` · 화자 저녁의 집 수사

> 수사가 명부를 덮었다가 다시 펼칩니다. 「[sad]…저도 처음 해에는 그 말을 했습니다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
