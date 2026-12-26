# db_diver — 인양꾼

| 항목 | 내용 |
|---|---|
| 화자 | 인양꾼 / Salvager |
| 인물 | [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | indifferent |
| 규모 | 노드 2 · 선택지 2(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/db_diver.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md)에게 말 걸기(칸 38,71) | 조건 없음(항상) | `data/maps/drowned_bells.json:119` |
| [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md)에게 말 걸기(칸 49,69) | 조건 없음(항상) | `data/maps/drowned_bells.json:120` |
| [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md)에게 말 걸기(칸 34,70) | 조건 없음(항상) | `data/maps/drowned_bells.json:121` |
| [종골](../02_World_and_Maps/drowned_bells.md)의 [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md)에게 말 걸기(칸 51,71) | 조건 없음(항상) | `data/maps/drowned_bells.json:122` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`db_lasko_cleared` 또는 `db_salvage_deal`) | [b](#node-b) | `data/dialogues/db_diver.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/db_diver.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( db_lasko_cleared  또는  db_salvage_deal …"| n1
  n0["a<br/>「물 밑에서 손을 잡혔어. 염병, 놓으라…"]
  n1["b<br/>「라스코 저 새끼가 밥을 먹어. 석 달 …"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/db_diver.json:9` · 화자 인양꾼

> 「[surprise]물 밑에서 손을 잡혔어. 염병, 놓으라니까 놓더라고. …[slow]말을 알아들은 거잖아, 그거.[/slow][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node b

`data/dialogues/db_diver.json:10` · 화자 인양꾼

> 「[grin]라스코 저 새끼가 밥을 먹어. 석 달 만에. 내 것까지 처먹더라니까.[/grin]」 입으로는 욕을 하는데 자꾸 웃음이 새어 나옵니다. 어지간히 마음을 졸였던 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
