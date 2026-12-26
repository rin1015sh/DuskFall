# gw_grushak — 회색귀 두목 그루샥

| 항목 | 내용 |
|---|---|
| 화자 | 회색귀 두목 그루샥 / Grushak of the Greyears |
| 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) |
| 상태 | **구현 완료** |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 7(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/gw_grushak.json` |
| 기획 메모(원본 note_ko) | 1막에서 회색귀를 정착시켰을 때만. 지름길을 열어 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)에게 말 걸기(칸 34,18) | `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`) | `data/maps/greyear_warren.json:27` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gw_grushak.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>덤불 위로 귀 두 개가 먼저 쑥 올라옵니…"]
  n1["home<br/>「열다섯 해 전 우리 집. 버섯밭 여섯 …"]
  n2["way<br/>「큰 입구는 안 좋다. 버섯이 걸어 다닌…"]
  n3["stay<br/>「안 간다. 할매한테 전할 말 받아 왔다…"]
  n0 -->|"1. 여기가 너희 옛 굴이야?"| n1
  n0 -->|"2. 안으로 들어가려고."| n2
  n0 -->|"3. 여긴 위험해. 돌아가."| n3
  n1 -->|"1. 그래서 온 거구나. 부르러."| n2
  n3 -->|"1. 그럼 같이 가자."| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gw_grushak.json:9` · 화자 회색귀 두목 그루샥

> 덤불 위로 귀 두 개가 먼저 쑥 올라옵니다. 낯익은 회색 귀입니다. 「[grin]키 큰 친구. 할매가 그랬다. 너희가 이쪽으로 갈 거라고. 할매는 다 안다. 나는 이틀만 있다 간다. 발이 벌써 무겁다.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기가 너희 옛 굴이야? | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `9` |
| 2 | 안으로 들어가려고. | — | → [way](#node-way) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 여긴 위험해. 돌아가. | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `9` |

### node home

`data/dialogues/gw_grushak.json:10` · 화자 회색귀 두목 그루샥

> 「[sad]열다섯 해 전 우리 집. 버섯밭 여섯 단, 우물 하나, 새끼방 하나. 할매는 앞서 뛰었고 타브 할배는 우물에 남았다. 물 한 동이만 더 긷고 간다고.[/sad]」 그루샥이 손등으로 코를 훔칩니다. 「[sad]새끼 여덟도 남았다. 술래잡기하느라 안 들었다. 부르는 소리를.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서 온 거구나. 부르러. | — | → [way](#node-way)<br>깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) | 구현 완료 — 엔진 실행 | `10` |

### node way

`data/dialogues/gw_grushak.json:11` · 화자 회색귀 두목 그루샥

> 「큰 입구는 안 좋다. 버섯이 걸어 다닌다. 원래 안 걸었다. 뒷길 있다. 남쪽 바위 뒤. 내가 밀면 열린다. 우물방으로 바로 간다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 앞장서 줘. | — | 깃발 켬: [`gw_shortcut_open`](../10_World_State_and_Flags/flags_ghij.md#gw_shortcut_open) / 깃발 켬: [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) / 깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |
| 2 | 우리는 정면으로 갈게. 너는 우물방에서 기다려. | — | 깃발 켬: [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) / 깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node stay

`data/dialogues/gw_grushak.json:12` · 화자 회색귀 두목 그루샥

> 「안 간다. 할매한테 전할 말 받아 왔다. 타브 할배한테. 외웠다. 잊어버리면 할매가 나를 저주한다. 다정하게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 같이 가자. | — | → [way](#node-way) | 구현 완료 — 엔진 실행 | `12` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) | 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_know_kids` — 맵 변화: mark<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 kids |
| [`gw_shortcut_open`](../10_World_State_and_Flags/flags_ghij.md#gw_shortcut_open) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 물체·장치 `shortcut_lever` — 장치 사용 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_shortcut_open` — 맵 변화: break<br>퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 resettled<br>퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 grushak_waits(꺼져 있어야 함) |
| [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건<br>퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 resettled<br>퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 grushak_waits |
