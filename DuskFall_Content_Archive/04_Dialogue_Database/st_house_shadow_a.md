# st_house_shadow_a — 긴 그림자

| 항목 | 내용 |
|---|---|
| 화자 | 긴 그림자 / Long Shadow |
| 인물 | [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_house_shadow_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md)에게 말 걸기(칸 73,30) | 꺼짐(`evening_lamp_broken`) | `data/maps/house_of_evening.json:566` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md)에게 말 걸기(칸 91,17) | 꺼짐(`evening_lamp_broken`) | `data/maps/house_of_evening.json:567` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_house_shadow_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>그림자가 침상 곁에 웅크리고 앉아 누군가…"]
  n1["q0<br/>그림자가 당신 손을 오랫동안 보고 있습니…"]
  n0 -->|"1. (이불을 대신 여며 준다)"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_house_shadow_a.json:12` · 화자 긴 그림자

> 그림자가 침상 곁에 웅크리고 앉아 누군가의 머리맡을 지킵니다. 손이 이불을 여미려다 천을 그대로 지나갑니다. 「[wave]…추울 텐데…[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (이불을 대신 여며 준다) | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (천천히 물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_house_shadow_a.json:39` · 화자 긴 그림자

> 그림자가 당신 손을 오랫동안 보고 있습니다. 「[wave]…됐다…[/wave]」 벽에 드리운 어깨가 조금 내려앉습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (천천히 물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
