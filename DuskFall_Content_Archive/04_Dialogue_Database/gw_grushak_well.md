# gw_grushak_well — 회색귀 두목 그루샥

| 항목 | 내용 |
|---|---|
| 화자 | 회색귀 두목 그루샥 / Grushak of the Greyears |
| 인물 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) |
| 상태 | **구현 완료** |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 12(조건 5, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 0/7 방문 |
| 원본 | `data/dialogues/gw_grushak_well.json` |
| 기획 메모(원본 note_ko) | 우물방. 니브의 말·하수로 지도·새끼 옮기기(뿌리 마디 셋). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)에게 말 걸기(칸 170,12) | `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) | `data/maps/greyear_warren.json:42` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `gw_kids_moved` 그리고 (`gw_mother_burned` 또는 `gw_mother_asleep` 또는 `gw_mother_spared`) | [done](#node-done) | `data/dialogues/gw_grushak_well.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gw_grushak_well.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" gw_kids_moved  그리고 ( gw_mother_burned  …"| n6
  n0["greet<br/>그루샥이 굳어 버린 노인 옆에 쪼그려 앉…"]
  n1["words<br/>그루샥이 일어나 가슴을 펴더니, 외워 온…"]
  n2["map<br/>「할매가 젊어서 왕도에 훔치러 다녔다. …"]
  n3["greet2<br/>그루샥이 다시 노인 옆에 앉습니다. 이번…"]
  n4["carry<br/>「뿌리가 잡고 있다. 억지로 떼면 발목 …"]
  n5["moved<br/>그루샥은 여덟 번을 업어 나르면서 한 번…"]
  n6["done<br/>그루샥이 코를 킁킁거립니다. 「버섯 냄새…"]
  n0 -->|"🔒1. 할머니 말씀을 전해 드려."| n1
  n0 -->|"🔒2. 새끼들을 옮길 수 있을까?"| n4
  n0 -->|"🔒3. 왕도로 가는 길을 아니?"| n2
  n1 -->|"1. 들으셨을 거야."| n2
  n2 -->|"1. (지도를 받는다)"| n3
  n3 -->|"🔒1. 새끼들을 옮길 수 있을까?"| n4
  n4 -->|"🔒1. 끊었어. 옮기자."| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gw_grushak_well.json:11` · 화자 회색귀 두목 그루샥

> 그루샥이 굳어 버린 노인 옆에 쪼그려 앉아 두레박을 들여다보고 있습니다. 「[sad]물이 아직 차다. [whisper]할배, 물 아직 차요.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 할머니 말씀을 전해 드려. | 꺼짐(`gw_brother_told`) | → [words](#node-words) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 새끼들을 옮길 수 있을까? | `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`) | → [carry](#node-carry) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 왕도로 가는 길을 아니? | 꺼짐(`greyear_tunnel_map`) | → [map](#node-map) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 금방 올게. 할배 곁에 있어 줘. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node words

`data/dialogues/gw_grushak_well.json:12` · 화자 회색귀 두목 그루샥

> 그루샥이 일어나 가슴을 펴더니, 외워 온 말을 한 번에 쏟아 냅니다. 「[proud]할매가 그랬다. 버섯 많이 길러 놨다고. 지붕 샌다고. 네가 고치라고. [slow]물은 됐으니 그만 긷고 오라고.[/slow] 끝.[/proud]」 노인은 대답하지 않습니다. 그런데 두레박의 물이 한 번 흔들립니다. 그루샥은 그걸 대답으로 칩니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 들으셨을 거야. | — | → [map](#node-map)<br>깃발 켬: [`gw_brother_told`](../10_World_State_and_Flags/flags_ghij.md#gw_brother_told) / 경험치 +80(맵별 배율 적용) | 구현 완료 — 엔진 실행 | `12` |

### node map

`data/dialogues/gw_grushak_well.json:13` · 화자 회색귀 두목 그루샥

> 「할매가 젊어서 왕도에 훔치러 다녔다. 물길로. 그려 줬다. 물 관리청 밑에서 네모난 탑까지. 버섯 그림은 여기서 쉬었다는 뜻. 너 가져라. 나는 왕도 안 간다. 거기 고블린 없다. 맛없다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지도를 받는다) | — | → [greet2](#node-greet2)<br>깃발 켬: [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map) | 구현 완료 — 엔진 실행 | `13` |

### node greet2

`data/dialogues/gw_grushak_well.json:14` · 화자 회색귀 두목 그루샥

> 그루샥이 다시 노인 옆에 앉습니다. 이번에는 노인에게 등을 기대고 앉았습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 새끼들을 옮길 수 있을까? | `gw_know_kids` 그리고 꺼짐(`gw_kids_moved`) | → [carry](#node-carry) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 금방 올게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node carry

`data/dialogues/gw_grushak_well.json:15` · 화자 회색귀 두목 그루샥

> 「뿌리가 잡고 있다. 억지로 떼면 발목 부러진다. 마디가 셋이다. 셋 다 끊으면 놓는다. 그럼 내가 업는다. 여덟 번 왔다 갔다. 할 수 있다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끊었어. 옮기자. | `gw_roots_cut` | → [moved](#node-moved) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 끊고 올게. | — | 깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) / 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node moved

`data/dialogues/gw_grushak_well.json:16` · 화자 회색귀 두목 그루샥

> 그루샥은 여덟 번을 업어 나르면서 한 번도 앉아 쉬지 않습니다. 다 옮긴 뒤에는 술래를 맨 앞에, 도망가는 아이들을 그 뒤에 줄 세워 놓습니다. 「깨면 이어서 해야 하니까.」 그러고는 끼고 있던 장갑을 벗어 당신에게 내밉니다. 「할매가 그랬다. 빚지면 제일 좋은 걸 주라고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (장갑을 받는다) | — | 깃발 켬: [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) / 아이템 얻음: [그루샥의 악수](../07_Item_and_Equipment_Database/magic_accessories.md#grushaks_grip) ×1 / 경험치 +120(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `16` |

### node done

`data/dialogues/gw_grushak_well.json:17` · 화자 회색귀 두목 그루샥

> 그루샥이 코를 킁킁거립니다. 「[grin]버섯 냄새가 바뀌었다. 집 냄새다. 이틀 됐다. 나 간다. 할매한테 다 말한다. 과장해서.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조심해서 가. | — | 깃발 켬: [`gw_grushak_home`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_home) / 대화 끝 | 구현 완료 — 엔진 실행 | `17` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 브루나 오스케 | `gw_kids_moved` | 하나도 안 끌었어요. 다 업었어요, 저 덩치로, 발끝도 안 닿게. …아이고, 이런 염— 먼지예요, 먼지. 눈에 들어갔어요. | `data/dialogues/gw_grushak_well.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gw_brother_told`](../10_World_State_and_Flags/flags_ghij.md#gw_brother_told) | 퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 end_resettled (완료) |
| [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map) | 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 8 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 맵 이동 → 해시계탑 — 맵 이동 칸 조건<br>퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 map |
| [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_know_kids` — 맵 변화: mark<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 kids |
| [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) | 대화 [gw_mother/greet](../04_Dialogue_Database/gw_mother.md#node-greet) 선택지 2 — 선택지 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_0` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_1` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_2` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_3` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_4` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_5` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_6` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_7` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 moved<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 burned_safe (완료)<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 burned_lost (완료)(꺼져 있어야 함)<br>에필로그 `byroads/gw_kids_wake` — 에필로그 장면<br>에필로그 `byroads/gw_kids_worn` — 에필로그 장면(꺼져 있어야 함)<br>사건 장부 `d_gw_kids_moved` — 사건 장부 |
| [`gw_grushak_home`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_home) | 에필로그 `byroads/grushak_home` — 에필로그 장면 |
