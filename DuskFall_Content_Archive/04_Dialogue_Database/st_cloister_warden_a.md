# st_cloister_warden_a — 경비 수사

| 항목 | 내용 |
|---|---|
| 화자 | 경비 수사 / Warden Brother |
| 인물 | [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_cloister_warden_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md)에게 말 걸기(칸 83,114) | 꺼짐(`house_wardens_away`) | `data/maps/house_of_evening.json:483` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_cloister_warden_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「무기는 끈으로 묶어 주십시오. …끈이 …"]
  n1["q0<br/>「그래도 됩니까?」 수사가 재빨리 허리를…"]
  n0 -->|"1. 그냥 허리띠로 써요."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_cloister_warden_a.json:12` · 화자 경비 수사

> 「[stern]무기는 끈으로 묶어 주십시오.[/stern] …끈이 없으시면 제 것을 드리지요. 허리띠였는데, 이제 바지가 흘러내립니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그냥 허리띠로 써요. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_cloister_warden_a.json:39` · 화자 경비 수사

> 「[surprise]그래도 됩니까?[/surprise]」 수사가 재빨리 허리를 동여맵니다. 「못 본 걸로 하겠습니다. 칼 말입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
