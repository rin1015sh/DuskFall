# st_praying_warden_b — 경비 수사

| 항목 | 내용 |
|---|---|
| 화자 | 경비 수사 / Warden Brother |
| 인물 | [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_praying_warden_b.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md)에게 말 걸기(칸 83,70) | `house_wardens_away` | `data/maps/house_of_evening.json:244` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_praying_warden_b.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「어젯밤 담을 넘은 사람이 있다고 해서 …"]
  n1["q0<br/>「담 안에서 밖으로 넘은 줄 알았거든요.…"]
  n0 -->|"1. 그 사람 편을 드네요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_praying_warden_b.json:12` · 화자 경비 수사

> 「어젯밤 담을 넘은 사람이 있다고 해서 다들 여기 모여 빌고 있습니다. 누군지 잡히면 큰일이라고. …그분이요. 저희 말고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 사람 편을 드네요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_praying_warden_b.json:39` · 화자 경비 수사

> 「담 안에서 밖으로 넘은 줄 알았거든요. 안으로 넘었다더군요. 그건 좀 이상한 분입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
