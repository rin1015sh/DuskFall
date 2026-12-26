# lg_waiting — 배수로에 모인 사람들

| 항목 | 내용 |
|---|---|
| 화자 | 배수로에 모인 사람들 / Those Waiting at the Drain |
| 인물 | [재망토 하벨](../03_NPC_Database/lg_havel.md), [노래꾼 시에나](../03_NPC_Database/lg_siena.md), [심부름꾼 미로](../03_NPC_Database/lg_miro.md), [서기 도르나](../03_NPC_Database/lg_dorna.md), [등지기 베라](../03_NPC_Database/lg_vera.md), [빵장수 파벨](../03_NPC_Database/lg_pavel.md), [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/lg_waiting.json` |
| 기획 메모(원본 note_ko) | 풀려난 이들이 배수로에서 함께 쓰는 말. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)에게 말 걸기(칸 51,11) | `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`) | `data/maps/lightless_gaol.json:52` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)에게 말 걸기(칸 54,12) | `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`) | `data/maps/lightless_gaol.json:78` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)에게 말 걸기(칸 52,12) | `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`) | `data/maps/lightless_gaol.json:104` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)에게 말 걸기(칸 51,13) | `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`) | `data/maps/lightless_gaol.json:130` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)에게 말 걸기(칸 54,10) | `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`) | `data/maps/lightless_gaol.json:156` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)에게 말 걸기(칸 53,14) | `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) | `data/maps/lightless_gaol.json:169` |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)에게 말 걸기(칸 52,10) | `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) | `data/maps/lightless_gaol.json:195` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_waiting.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>물소리가 나는 곳 옆에 사람들이 등을 맞…"]
  n1["plan<br/>어둠 속에서 누군가 시험 삼아 숨을 크게…"]
  n0 -->|"1. 수문을 올리면 온 옥이 들어요. …"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_waiting.json:9` · 화자 배수로에 모인 사람들

> 물소리가 나는 곳 옆에 사람들이 등을 맞대고 앉아 있습니다. 등불은 없습니다. 그래도 숨소리만 듣고 옆에 누가 있는지 다 아는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 수문을 올리면 온 옥이 들어요. 큰 숨 네 번 쉴 동안은 우리가 막을게요. | — | → [plan](#node-plan) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | 조금만 더 기다려요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node plan

`data/dialogues/lg_waiting.json:10` · 화자 배수로에 모인 사람들

> 어둠 속에서 누군가 시험 삼아 숨을 크게 들이쉬는 소리가 납니다. 「[whisper]…네 번이면 돼요.[/whisper] 감개는 물 건너예요. 우리는 문 앞에 붙어 있을게요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (감개 쪽을 본다) | — | 깃발 켬: [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `storm_winch` — 장치 사용 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 맵 변화 `lg_drain_known` — 맵 변화: mark<br>퀘스트 [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) — 퀘스트 단계 gate |
