# 기억의 투기장 (memory_arena)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Arena of Memory |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 52×46칸(층·굴 자리 포함) |
| 권장 레벨 | 12(진행표 레벨 12, 경험치 배율 0.6) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/memory_arena.json` |
| 기획 메모(원본 note_ko) | 3막 도전 전투(52×46, 12레벨) — 책 『왕이 이긴 싸움들』 속의 타원 투기장. 남문으로 들어와 모래판(2) 가운데의 기록관에게 싸울 장을 고른다. 셋을 이기면 둘째 묶음(푸른 용·붉은 용), 다섯을 이기면 셋째 묶음(발로르·구덩이 악마)이 열린다. 검은 용·흰 용·붉은 용 장에서는 바닥이 바뀐다(floods). 책 속은 하루가 가지 않아 야영할 수 있다. |

## 배치도

![기억의 투기장 배치도](images/memory_arena.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 책을 덮고 나가기 [25, 45] | [이름의 서고](../02_World_and_Maps/name_library.md) | `book_entry` | 조건 없음(항상) | `data/maps/memory_arena.json:230` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [이름의 서고](../02_World_and_Maps/name_library.md) | 책 속으로 들어가기 — 『왕이 이긴 싸움들』 | 조건 없음(항상) |

## 안의 장소

### 왕이 이긴 싸움들

`ma_sand` · 구역 · `data/maps/memory_arena.json:12`

- 사람: [형 카드룬](../03_NPC_Database/ma_fire_a.md) (`ma_call_fire` 그리고 꺼짐(`dead_ma_fire_a`)); [아우 카드렉](../03_NPC_Database/ma_fire_b.md) (`ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`)); [긴 겨울](../03_NPC_Database/ma_white.md) (`ma_call_white` 그리고 꺼짐(`dead_ma_white`)); [늪의 어머니](../03_NPC_Database/ma_black.md) (`ma_call_black` 그리고 꺼짐(`dead_ma_black`)); [거짓말하는 숲](../03_NPC_Database/ma_green.md) (`ma_call_green` 그리고 꺼짐(`dead_ma_green`)); [모래 위의 천둥](../03_NPC_Database/ma_blue.md) (`ma_call_blue` 그리고 꺼짐(`dead_ma_blue`)); [성을 먹은 불](../03_NPC_Database/ma_red.md) (`ma_call_red` 그리고 꺼짐(`dead_ma_red`)); [재의 왕자](../03_NPC_Database/ma_balor.md) (`ma_call_balor` 그리고 꺼짐(`dead_ma_balor`)); [계약을 쓴 자](../03_NPC_Database/ma_pit.md) (`ma_call_pit` 그리고 꺼짐(`dead_ma_pit`)); [기록관 에벤](../03_NPC_Database/ma_eben.md) ((`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`))
- 살펴볼 것: 왕의 자리(통찰 DC 13), 관중석(감지 DC 12)
- 사건: 조우 `ma_sand`

### 기억의 투기장 남문

`ma_gate` · 구역 · 이동 지점 기억의 투기장 남문 · `data/maps/memory_arena.json:56`

- 물체·장치: 상자·담긴 물건 1개(`ma_supply`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [기록관 에벤](../03_NPC_Database/ma_eben.md) | 왕이 이긴 싸움들 | 27,33 | ma_book | (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) | [ma_eben](../04_Dialogue_Database/ma_eben.md) | `155` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `ma_crowd_0` | — | 구역 밖 | 7,22 | 항상 |
| `ma_crowd_1` | — | 구역 밖 | 9,18 | 항상 |
| `ma_crowd_2` | — | 구역 밖 | 11,15 | 항상 |
| `ma_crowd_3` | — | 구역 밖 | 14,13 | 항상 |
| `ma_crowd_4` | — | 구역 밖 | 18,11 | 항상 |
| `ma_crowd_5` | — | 구역 밖 | 22,10 | 항상 |
| `ma_crowd_6` | — | 구역 밖 | 26,9 | 항상 |
| `ma_crowd_7` | — | 구역 밖 | 30,10 | 항상 |
| `ma_crowd_8` | — | 구역 밖 | 34,11 | 항상 |
| `ma_crowd_9` | — | 구역 밖 | 38,13 | 항상 |
| `ma_crowd_10` | — | 구역 밖 | 41,15 | 항상 |
| `ma_crowd_11` | — | 구역 밖 | 43,18 | 항상 |
| `ma_crowd_12` | — | 구역 밖 | 45,22 | 항상 |
| `ma_crowd_13` | — | 구역 밖 | 5,21 | 항상 |
| `ma_crowd_14` | — | 구역 밖 | 7,18 | 항상 |
| `ma_crowd_15` | — | 구역 밖 | 9,15 | 항상 |
| `ma_crowd_16` | — | 구역 밖 | 11,12 | 항상 |
| `ma_crowd_17` | — | 구역 밖 | 14,10 | 항상 |
| `ma_crowd_18` | — | 구역 밖 | 18,9 | 항상 |
| `ma_crowd_19` | — | 구역 밖 | 22,8 | 항상 |
| `ma_crowd_20` | — | 구역 밖 | 26,7 | 항상 |
| `ma_crowd_21` | — | 구역 밖 | 30,8 | 항상 |
| `ma_crowd_22` | — | 구역 밖 | 34,9 | 항상 |
| `ma_crowd_23` | — | 구역 밖 | 38,10 | 항상 |
| `ma_crowd_24` | — | 구역 밖 | 41,12 | 항상 |
| `ma_crowd_25` | — | 구역 밖 | 43,15 | 항상 |
| `ma_crowd_26` | — | 구역 밖 | 45,18 | 항상 |
| `ma_crowd_27` | — | 구역 밖 | 47,21 | 항상 |
| `ma_king` | — | 구역 밖 | 26,7 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 왕이 이긴 싸움들 | [형 카드룬](../03_NPC_Database/ma_fire_a.md) (`fire_giant`) | 1 | `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_a`) | — | `65` |
| 왕이 이긴 싸움들 | [아우 카드렉](../03_NPC_Database/ma_fire_b.md) (`fire_giant`) | 1 | `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`) | — | `75` |
| 왕이 이긴 싸움들 | [긴 겨울](../03_NPC_Database/ma_white.md) (`adult_white_dragon`) | 1 | `ma_call_white` 그리고 꺼짐(`dead_ma_white`) | — | `85` |
| 왕이 이긴 싸움들 | [늪의 어머니](../03_NPC_Database/ma_black.md) (`adult_black_dragon`) | 1 | `ma_call_black` 그리고 꺼짐(`dead_ma_black`) | — | `95` |
| 왕이 이긴 싸움들 | [거짓말하는 숲](../03_NPC_Database/ma_green.md) (`adult_green_dragon`) | 1 | `ma_call_green` 그리고 꺼짐(`dead_ma_green`) | — | `105` |
| 왕이 이긴 싸움들 | [모래 위의 천둥](../03_NPC_Database/ma_blue.md) (`adult_blue_dragon`) | 1 | `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`) | — | `115` |
| 왕이 이긴 싸움들 | [성을 먹은 불](../03_NPC_Database/ma_red.md) (`adult_red_dragon`) | 1 | `ma_call_red` 그리고 꺼짐(`dead_ma_red`) | — | `125` |
| 왕이 이긴 싸움들 | [재의 왕자](../03_NPC_Database/ma_balor.md) (`balor`) | 1 | `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`) | — | `135` |
| 왕이 이긴 싸움들 | [계약을 쓴 자](../03_NPC_Database/ma_pit.md) (`contract_writer`) | 1 | `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`) | — | `145` |

### 조우 덧붙임(증원·정예·전리품)

**ma_sand** 구역 「왕이 이긴 싸움들」 `data/content/regions/memory_arena_encounters.json:5`


## 살펴보기

**왕의 자리** `ma_box` — 통찰 DC 13 · 칸 26,36 · 왕이 이긴 싸움들 · `data/maps/memory_arena.json:248`

- 성공: 관중석 높은 자리에 젊은 왕이 손을 들고 서 있습니다. 머리가 아직 검습니다. 이긴 사람의 손짓인데, 얼굴은 모래판 위의 누군가를 세고 있습니다. 한 명이 모자란 얼굴입니다.
- 실패: 관중석 높은 자리에 젊은 왕이 손을 들고 서 있습니다. 머리가 아직 검습니다. 이긴 사람의 손짓입니다.

**관중석** `ma_crowd_look` — 감지 DC 12 · 칸 10,25 · 왕이 이긴 싸움들 · `data/maps/memory_arena.json:268`

- 성공: 관중의 얼굴이 자세히 보면 몇 가지뿐입니다. 글쓴이가 아는 얼굴이 많지 않았나 봅니다. 맨 앞줄 끝의 한 사람만은 주름까지 그려져 있습니다. 책을 무릎에 올려놓은 젊은이입니다.
- 실패: 똑같은 얼굴 셋이 나란히 앉아 있습니다. 그 뒤에도 같은 셋입니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `ma_supply` | 상자·담긴 물건 | 기억의 투기장 남문 | 24,40 | 안에 든 것: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2<br>내구 8 · AC 15 | `237` |

## 숨은 것과 함정

없다.

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:521` |
| 깃발이 켜지면 [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:521` |
| 깃발이 켜지면 [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:521` |
| 깃발이 켜지면 [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:529` |
| 깃발이 켜지면 [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:529` |
| 깃발이 켜지면 [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:529` |
| 깃발이 켜지면 [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:537` |
| 깃발이 켜지면 [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:537` |
| 깃발이 켜지면 [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:537` |
| 깃발이 켜지면 [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:545` |
| 깃발이 켜지면 [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:545` |
| 깃발이 켜지면 [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:545` |
| 깃발이 켜지면 [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:553` |
| 깃발이 켜지면 [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:553` |
| 깃발이 켜지면 [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:553` |
| 깃발이 켜지면 [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:561` |
| 깃발이 켜지면 [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:561` |
| 깃발이 켜지면 [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:561` |
| 깃발이 켜지면 [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:569` |
| 깃발이 켜지면 [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:569` |
| 깃발이 켜지면 [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:569` |
| 깃발이 켜지면 [`dead_ma_fire_a`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_a) | 장치 | {"link": {"count": "ma_brothers", "flag": "ma_fire_done", "need": 2.0}} | `data/maps/memory_arena.json:577` |
| 깃발이 켜지면 [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b) | 장치 | {"link": {"count": "ma_brothers", "flag": "ma_fire_done", "need": 2.0}} | `data/maps/memory_arena.json:578` |
| 깃발이 켜지면 [`ma_fire_done`](../10_World_State_and_Flags/flags_klmn.md#ma_fire_done) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}} | `data/maps/memory_arena.json:579` |
| 깃발이 켜지면 [`ma_fire_done`](../10_World_State_and_Flags/flags_klmn.md#ma_fire_done) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}} | `data/maps/memory_arena.json:579` |
| 깃발이 켜지면 [`ma_fire_done`](../10_World_State_and_Flags/flags_klmn.md#ma_fire_done) | 장치 | {"link": {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0}} | `data/maps/memory_arena.json:579` |
| 물이 빠짐 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) | 물 | {"note": "ma_mire_0"} | `data/maps/memory_arena.json:306` |
| 물이 빠짐 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) | 물 | {"note": "ma_mire_1"} | `data/maps/memory_arena.json:329` |
| 물이 빠짐 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) | 물 | {"note": "ma_mire_2"} | `data/maps/memory_arena.json:352` |
| 물이 빠짐 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) | 물 | {"note": "ma_ice_0"} | `data/maps/memory_arena.json:375` |
| 물이 빠짐 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) | 물 | {"note": "ma_ice_1"} | `data/maps/memory_arena.json:399` |
| 물이 빠짐 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) | 물 | {"note": "ma_ice_2"} | `data/maps/memory_arena.json:423` |
| 물이 빠짐 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) | 물 | {"note": "ma_fire_0"} | `data/maps/memory_arena.json:447` |
| 물이 빠짐 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) | 물 | {"note": "ma_fire_1"} | `data/maps/memory_arena.json:471` |
| 물이 빠짐 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) | 물 | {"note": "ma_fire_2"} | `data/maps/memory_arena.json:495` |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) | 나타남: 기록관 에벤; 사라짐: 재의 왕자 |
| [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) | 나타남: 기록관 에벤; 사라짐: 늪의 어머니 |
| [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) | 나타남: 기록관 에벤; 사라짐: 모래 위의 천둥 |
| [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben) | 사라짐: 기록관 에벤 |
| [`dead_ma_fire_a`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_a) | 나타남: 기록관 에벤; 사라짐: 형 카드룬 |
| [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b) | 나타남: 기록관 에벤; 사라짐: 아우 카드렉 |
| [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) | 나타남: 기록관 에벤; 사라짐: 거짓말하는 숲 |
| [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) | 나타남: 기록관 에벤; 사라짐: 계약을 쓴 자 |
| [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) | 나타남: 기록관 에벤; 사라짐: 성을 먹은 불 |
| [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) | 나타남: 기록관 에벤; 사라짐: 긴 겨울 |
| [`ma_call_balor`](../10_World_State_and_Flags/flags_klmn.md#ma_call_balor) | 사라짐: 기록관 에벤; 나타남: 재의 왕자 |
| [`ma_call_black`](../10_World_State_and_Flags/flags_klmn.md#ma_call_black) | 사라짐: 기록관 에벤; 나타남: 늪의 어머니 |
| [`ma_call_blue`](../10_World_State_and_Flags/flags_klmn.md#ma_call_blue) | 사라짐: 기록관 에벤; 나타남: 모래 위의 천둥 |
| [`ma_call_fire`](../10_World_State_and_Flags/flags_klmn.md#ma_call_fire) | 사라짐: 기록관 에벤 ×2; 나타남: 형 카드룬; 나타남: 아우 카드렉 |
| [`ma_call_green`](../10_World_State_and_Flags/flags_klmn.md#ma_call_green) | 사라짐: 기록관 에벤; 나타남: 거짓말하는 숲 |
| [`ma_call_pit`](../10_World_State_and_Flags/flags_klmn.md#ma_call_pit) | 사라짐: 기록관 에벤; 나타남: 계약을 쓴 자 |
| [`ma_call_red`](../10_World_State_and_Flags/flags_klmn.md#ma_call_red) | 사라짐: 기록관 에벤; 나타남: 성을 먹은 불 |
| [`ma_call_white`](../10_World_State_and_Flags/flags_klmn.md#ma_call_white) | 사라짐: 기록관 에벤; 나타남: 긴 겨울 |
| [`ma_wrote`](../10_World_State_and_Flags/flags_klmn.md#ma_wrote) | 사라짐: 기록관 에벤 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [ma_eben](../04_Dialogue_Database/ma_eben.md) | 의 기록관 에벤에게 말 걸기(칸 27,33) — (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) |
| 컷신 | [memory_arena_arrive](../06_Event_Database/cutscenes.md#memory_arena_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 퀘스트 단계 balor, 퀘스트 단계 black, 퀘스트 단계 blank, 퀘스트 단계 blue, 퀘스트 단계 fire, 퀘스트 단계 green, 퀘스트 단계 left (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 met, 퀘스트 단계 pit, 퀘스트 단계 red, 퀘스트 단계 white, 퀘스트 단계 wrote (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 기록관 에벤 `ma_eben` — 조건: (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 품·시체 — 기록관 에벤 `ma_eben` ×10 — 조건: (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `ma_supply` ×2 |
| [보라 벌레 독소](../07_Item_and_Equipment_Database/item_gear.md#purple_worm_toxin) | 이름 있는 전리품 — 거짓말하는 숲 `ma_green` — 조건: `ma_call_green` 그리고 꺼짐(`dead_ma_green`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `ma_supply` ×2 |
| [주문 두루마리: 쌍둥이 관문](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_twin_gate) | 이름 있는 전리품 — 모래 위의 천둥 `ma_blue` — 조건: `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`) |
| [주문 두루마리: 죽음의 원](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_circle_of_death) | 이름 있는 전리품 — 긴 겨울 `ma_white` — 조건: `ma_call_white` 그리고 꺼짐(`dead_ma_white`) |
| [주문 두루마리: 치유](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_heal) | 이름 있는 전리품 — 성을 먹은 불 `ma_red` — 조건: `ma_call_red` 그리고 꺼짐(`dead_ma_red`) |
| [주문 두루마리: 해악](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_harm) | 이름 있는 전리품 — 늪의 어머니 `ma_black` — 조건: `ma_call_black` 그리고 꺼짐(`dead_ma_black`) |
| [진홍 송곳니 단검](../07_Item_and_Equipment_Database/magic_weapons.md#crimson_fang_dagger) | 이름 있는 전리품 — 재의 왕자 `ma_balor` — 조건: `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `ma_supply` ×2 |
| [핏빛 송곳니 소검](../07_Item_and_Equipment_Database/magic_weapons.md#crimson_fang_shortsword) | 이름 있는 전리품 — 계약을 쓴 자 `ma_pit` — 조건: `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`) |
