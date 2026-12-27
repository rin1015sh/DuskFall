# st_back_a — 숯골 사람

| 항목 | 내용 |
|---|---|
| 화자 | 숯골 사람 / Charcoal Folk |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/2 방문 |
| 원본 | `data/dialogues/st_back_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 그 자리의 사람에게 말 걸기(칸 33,33) | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) | `data/maps/charcoal_wood.json:261` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 그 자리의 사람에게 말 걸기(칸 34,32) | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) | `data/maps/charcoal_wood.json:271` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_back_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「우리 집 침대가 줄었어요! 엄마는 제가…"]
  n1["q0<br/>「그쵸? 밥을 많이 먹어서 그래요. 오우…"]
  n0 -->|"1. 며칠이면 클 수도 있지."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_back_a.json:12` · 화자 숯골 사람

> 「[smile]우리 집 침대가 줄었어요! 엄마는 제가 큰 거래요. 근데 거기 며칠밖에 안 있었거든요?[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 며칠이면 클 수도 있지. | — | → [q0](#node-q0) | 구현 완료 — 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_back_a.json:39` · 화자 숯골 사람

> 「그쵸? 밥을 많이 먹어서 그래요. [whisper]오우거 등에도 타 봤어요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
