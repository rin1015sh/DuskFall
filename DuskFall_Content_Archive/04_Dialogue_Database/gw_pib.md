# gw_pib — 잠든 채 걷는 핍

| 항목 | 내용 |
|---|---|
| 화자 | 잠든 채 걷는 핍 / Pib, Who Walks Asleep |
| 인물 | [잠든 채 걷는 핍](../03_NPC_Database/pib.md) |
| 상태 | **구현 완료** |
| 맵 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 9(조건 1, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/gw_pib.json` |
| 기획 메모(원본 note_ko) | 굳은 새끼 여덟 가운데 반만 잠든 아이. 정착 갈래가 아니어도 새끼들을 옮길 수 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)에게 말 걸기(칸 262,14) | 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) | `data/maps/greyear_warren.json:53` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gw_pib.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>여덟 아이 가운데 하나가 눈을 감은 채로…"]
  n1["mama<br/>「갓 쓴 엄마. 저 아래. 우리 꿈을 먹…"]
  n2["gone<br/>핍의 감은 눈꺼풀 밑에서 눈동자가 이리저…"]
  n3["talk<br/>「제일 작아서. 뿌리가 나한테는 반만 감…"]
  n4["carry<br/>아이는 생각보다 훨씬 가볍습니다. 당신은…"]
  n0 -->|"1. 엄마가 누구니?"| n1
  n0 -->|"2. 넌 어떻게 말을 하니?"| n3
  n0 -->|"🔒3. (뿌리를 끊었다) 가자. 우물방으…"| n4
  n1 -->|"1. 꿈이 다 없어지면 어떻게 되니?"| n2
  n3 -->|"1. 엄마가 누구니?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gw_pib.json:9` · 화자 잠든 채 걷는 핍

> 여덟 아이 가운데 하나가 눈을 감은 채로 당신 쪽으로 돌아섭니다. 발목에 감긴 뿌리가 길게 따라 늘어납니다. 「[wave]…술래야?[/wave] 나 안 숨었어. 엄마가 노래해서 못 숨었어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄마가 누구니? | — | → [mama](#node-mama) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | 넌 어떻게 말을 하니? | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `9` |
| 3 | (뿌리를 끊었다) 가자. 우물방으로. | `gw_roots_cut` | → [carry](#node-carry) | 구현 완료 — 엔진 실행 | `9` |
| 4 | 아니야. 더 자. | — | 깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) / 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node mama

`data/dialogues/gw_pib.json:10` · 화자 잠든 채 걷는 핍

> 「갓 쓴 엄마. 저 아래. 우리 꿈을 먹어. 맛있대. 대신 안 아프게 해 준대. 안 늙게 해 준대.」 아이가 눈을 감은 채 손가락을 하나씩 꼽습니다. 「[sad]꿈이 이제 [b]세 개[/b]밖에 안 남았어. 술래잡기 꿈이랑, 버섯죽 꿈이랑, 할매 꿈.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꿈이 다 없어지면 어떻게 되니? | — | → [gone](#node-gone)<br>깃발 켬: [`gw_heard_mother`](../10_World_State_and_Flags/flags_ghij.md#gw_heard_mother) / 깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |

### node gone

`data/dialogues/gw_pib.json:11` · 화자 잠든 채 걷는 핍

> 핍의 감은 눈꺼풀 밑에서 눈동자가 이리저리 움직입니다. 「몰라. 저기 버섯 걸어 다니는 거 봤지? 걔들도 옛날에 꿈이 있었대.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …데리러 올게. | — | 깃발 켬: [`gw_dreams_running_out`](../10_World_State_and_Flags/flags_ghij.md#gw_dreams_running_out) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node talk

`data/dialogues/gw_pib.json:12` · 화자 잠든 채 걷는 핍

> 「제일 작아서. 뿌리가 나한테는 반만 감겼어. 그래서 반만 자.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄마가 누구니? | — | → [mama](#node-mama) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그럼 나머지 반도 좀 자. | — | 깃발 켬: [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node carry

`data/dialogues/gw_pib.json:13` · 화자 잠든 채 걷는 핍

> 아이는 생각보다 훨씬 가볍습니다. 당신은 한 명씩 안아서 우물방으로 나릅니다. 여덟 번째인 핍은 제 발로 걷겠다고 우깁니다. 눈은 여전히 감은 채입니다. 「엄마가 울어. [fade]근데 이제 작게 들려.[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (우물방에 줄을 세워 눕힌다) | — | 깃발 켬: [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) / 경험치 +120(맵별 배율 적용) / 아이템 얻음: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) | 대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_know_kids` — 맵 변화: mark<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 kids |
| [`gw_heard_mother`](../10_World_State_and_Flags/flags_ghij.md#gw_heard_mother) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 맵 변화 `gw_heard_mother` — 맵 변화: mark<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작 |
| [`gw_dreams_running_out`](../10_World_State_and_Flags/flags_ghij.md#gw_dreams_running_out) | 대화 [gw_mother/why](../04_Dialogue_Database/gw_mother.md#node-why) 선택지 1 — 선택지 조건<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 three |
| [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) | 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 시작 노드 갈림(done)<br>대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) — 대화 뒤 한마디 조건(bruna)<br>대화 [gw_grushak_well/greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gw_grushak_well/greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [gw_mother/greet](../04_Dialogue_Database/gw_mother.md#node-greet) 선택지 2 — 선택지 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_0` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_1` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_2` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_3` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_4` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_4` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_5` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_5` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_6` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_6` — 굳은 사람·장면 인물 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_7` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 장면 인물 `kid_safe_7` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 시작<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 moved<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 burned_safe (완료)<br>퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) — 퀘스트 단계 burned_lost (완료)(꺼져 있어야 함)<br>에필로그 `byroads/gw_kids_wake` — 에필로그 장면<br>에필로그 `byroads/gw_kids_worn` — 에필로그 장면(꺼져 있어야 함)<br>사건 장부 `d_gw_kids_moved` — 사건 장부 |
