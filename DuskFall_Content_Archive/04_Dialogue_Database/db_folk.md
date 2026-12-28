# db_folk — 종골 사람

| 항목 | 내용 |
|---|---|
| 화자 | 종골 사람 / Bellhollow Villager |
| 인물 | [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md), [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/db_folk.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md)에게 말 걸기(칸 38,23) | 꺼짐(`db_bell_sold`) | `data/maps/drowned_bells.json:115` |
| [종골](../02_World_and_Maps/drowned_bells.md)의 [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md)에게 말 걸기(칸 53,22) | 꺼짐(`db_bell_sold`) | `data/maps/drowned_bells.json:127` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `db_oda_exposed` | [c](#node-c) | `data/dialogues/db_folk.json:7` |
| 2 | (`db_bell_right` 또는 `db_bell_broken`) | [b](#node-b) | `data/dialogues/db_folk.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/db_folk.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" db_oda_exposed "| n3
  S -->|"( db_bell_right  또는  db_bell_broken )"| n2
  n0["a<br/>「쉰둘 세고 나면 자도 돼요. 여긴 그래…"]
  n1["a2<br/>「아래 있는 사람들요. 이름을 부르면 울…"]
  n2["b<br/>「어제는 아무도 안 셌어요. 자다가 깼는…"]
  n3["c<br/>「오다가 갔대요. 욕해 주려고 밤새 말을…"]
  n0 -->|"1. 쉰둘이 누구예요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/db_folk.json:9` · 화자 종골 사람

> 「쉰둘 세고 나면 자도 돼요. 여긴 그래요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쉰둘이 누구예요? | — | → [a2](#node-a2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node a2

`data/dialogues/db_folk.json:10` · 화자 종골 사람

> 「[calm]아래 있는 사람들요. [tremble]이름을 부르면 울까 봐[/tremble] 수로 세요.[/calm]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물 쪽을 한 번 돌아본다) | — | 깃발 켬: [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node b

`data/dialogues/db_folk.json:11` · 화자 종골 사람

> 「어제는 아무도 안 셌어요. 자다가 깼는데 조용해서. 다시 잤어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잘됐네요. 푹 주무세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node c

`data/dialogues/db_folk.json:12` · 화자 종골 사람

> 「오다가 갔대요. 욕해 주려고 밤새 말을 골라 갔는데 빈집이더라고요. 골라 둔 말은 이제 어디다 버려요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | 대화 [db_pim/greet2](../04_Dialogue_Database/db_pim.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 heard |
