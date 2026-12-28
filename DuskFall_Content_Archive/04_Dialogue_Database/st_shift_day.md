# st_shift_day — 낮에 자는 로브

| 항목 | 내용 |
|---|---|
| 화자 | 낮에 자는 로브 / Rob, Who Sleeps Days |
| 인물 | [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_shift_day.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md)에게 말 걸기(칸 58,58) | 조건 없음(항상) | `data/maps/lent_market.json:2128` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_shift_day.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>침대 반쪽에 걸터앉은 남자가 하품을 합니…"]
  n1["q0<br/>「코를 풀면 종이를 접어서 버리고, 사탕…"]
  n0 -->|"1. 어떤 사람 같아요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_shift_day.json:12` · 화자 낮에 자는 로브

> 침대 반쪽에 걸터앉은 남자가 하품을 합니다. 「조용히요. 아니, 나 말고. 이 방에 밤 사람이 또 살아요. 얼굴은 못 봤어요. 내가 나가면 들어오니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어떤 사람 같아요? | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_shift_day.json:39` · 화자 낮에 자는 로브

> 「코를 풀면 종이를 접어서 버리고, 사탕을 놔두면 꼭 껍질을 돌려줘요. 접은 껍질이 새 모양이에요. [smile]벌써 스물일곱 마리.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
