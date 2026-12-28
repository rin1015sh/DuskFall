# st_camp_knight_1 — 재망토 기사

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 기사 / Ashcloak Knight |
| 인물 | [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_1.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_camp_knight_1.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_1.md)에게 말 걸기(칸 90,14) | 조건 없음(항상) | `data/maps/amber_fields.json:960` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_camp_knight_1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「칼 좀 봐 줄래? 안 봐도 돼, 그냥 …"]
  n1["q0<br/>「그렇지? 들었냐, 카렐! 잘 갈렸대!」…"]
  n0 -->|"1. (칼날을 들여다본다) 잘 갈렸네."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_camp_knight_1.json:12` · 화자 재망토 기사

> 「[grin]칼 좀 봐 줄래? 안 봐도 돼, 그냥 누가 봐 줬으면 해서. 여섯 해째 가는데 아무도 칭찬을 안 해.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (칼날을 들여다본다) 잘 갈렸네. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_camp_knight_1.json:39` · 화자 재망토 기사

> 「[smile]그렇지? 들었냐, 카렐! 잘 갈렸대![/smile]」 건너편 기사가 손만 휘휘 젓습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
