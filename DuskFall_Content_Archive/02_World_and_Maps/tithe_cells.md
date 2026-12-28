# 초소 지하 감방 (tithe_cells)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Cells Below the Watch |
| 상태 | **구현 완료** |
| 위치 | 1막 |
| 크기 | 107×35칸(층·굴 자리 포함, 바깥 62×35) |
| 권장 레벨 | 1(진행표 레벨 1, 경험치 배율 3.0) |
| 빛 | dim |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/tithe_cells.json` |
| 기획 메모(원본 note_ko) | 튜토리얼(2026-12-26). 바르탄의 수금꾼들이 경계로 넘길 사람을 모아 두는 지하 감방 — 플레이어는 까닭을 모른다(첫 시간에는 바르탄 이름을 말하지 않는다). 감방 → 복도(조는 간수) → 압수품 창고 → 초소 → 긴 복도(천장이 내려앉는다) → 의무실(하룻밤) → 기름 창고(죄수들의 봉기) → 무너진 통로 → 계단 → ashbrook_vale 남쪽 길. 깃발 tc_*. |

## 배치도

![초소 지하 감방 배치도](images/tithe_cells.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 계단을 올라 밖으로 [3, 29] | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | `cells_entry` | 조건 없음(항상) | `data/maps/tithe_cells.json:182` |

들어오는 맵 이동이 없다. 새 게임이 여기서 시작한다.

## 안의 장소

### (이름 없는 구역 cell_row)

`cell_row` · 구역 · `data/maps/tithe_cells.json:197`

- 사람: [티스 마르로우](../03_NPC_Database/tis.md); [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md) (꺼짐(`tc_gaoler_fooled`))
- 살펴볼 것: 옆 감방의 벽(조사 DC 10)
- 물체·장치: 문(잠김) 1개(`cell_a`); 문 2개(`cell_b`, `cell_c`); 장치 1개(`loose_bar`)

### 압수품 창고

`belongings` · 구역 · `data/maps/tithe_cells.json:187`

- 물체·장치: 상자·담긴 물건 1개(`belongings_chest`)

### 수금꾼의 방

`guardroom` · 구역 · `data/maps/tithe_cells.json:188`

- 사람: [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_a)
- 물체·장치: 상자·담긴 물건 1개(`guard_crate`)

### 장부방

`ledger_room` · 구역 · `data/maps/tithe_cells.json:189`

- 살펴볼 것: 펼쳐진 장부(조사 DC 12)

### 내려앉는 복도

`long_hall` · 구역 · `data/maps/tithe_cells.json:190`

- 사람: [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a) 3명 (조건에 따라)

### 의무실

`infirmary` · 구역 · `data/maps/tithe_cells.json:191`

- 사람: [오딜](../03_NPC_Database/tithe_cells__odile.md)
- 살펴볼 것: 침대 옆의 석판(의학 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`bed_cupboard`)

### 기름 창고

`oil_store` · 구역 · `data/maps/tithe_cells.json:192`

- 사람: [짐꾼](../03_NPC_Database/_groups.md#tithe_cellscarter); [수금꾼 조장](../03_NPC_Database/_groups.md#tithe_cellsforeman); [다락의 쇠뇌잡이](../03_NPC_Database/_groups.md#tithe_cellslookout); [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b) (`tc_tis_joined`); [하다](../03_NPC_Database/tithe_cells__hada.md); [오빈](../03_NPC_Database/tithe_cells__obin.md); [젠트](../03_NPC_Database/tithe_cells__jent.md)
- 살펴볼 것: 기름 냄새(감지 DC 10)
- 물체·장치: 상자·담긴 물건 2개(`oil_crate`, `loft_steps`); 쏟아지는 통 5개(`oil_a`, `oil_b`, `oil_c`, `lamp_oil_a`, `lamp_oil_b`)
- 사건: 대화 [tc_revolt](../04_Dialogue_Database/tc_revolt.md)

### 무너진 통로

`fallen_way` · 구역 · `data/maps/tithe_cells.json:193`

- 사람: [들보에 깔린 남자](../03_NPC_Database/tc_corin.md) (꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`)); [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) (꺼짐(`tc_freed_corin`))

### (이름 없는 구역 way_out)

`way_out` · 구역 · `data/maps/tithe_cells.json:373`

- 사건: 대화 [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md)

### 초소 지하

`cells` · 건물 1층 · `data/maps/tithe_cells.json:204`

도면 메모: 초소 지하 — 감방 셋·복도·압수품 창고·초소·장부방·긴 복도·의무실·기름 창고·무너진 통로

- 사람: [티스 마르로우](../03_NPC_Database/tis.md); [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md) (꺼짐(`tc_gaoler_fooled`)); [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_a); [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a) 3명 (조건에 따라); [짐꾼](../03_NPC_Database/_groups.md#tithe_cellscarter); [수금꾼 조장](../03_NPC_Database/_groups.md#tithe_cellsforeman); [다락의 쇠뇌잡이](../03_NPC_Database/_groups.md#tithe_cellslookout); [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b) (`tc_tis_joined`); [하다](../03_NPC_Database/tithe_cells__hada.md); [오빈](../03_NPC_Database/tithe_cells__obin.md); [젠트](../03_NPC_Database/tithe_cells__jent.md); [오딜](../03_NPC_Database/tithe_cells__odile.md); [들보에 깔린 남자](../03_NPC_Database/tc_corin.md) (꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`)); [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) (꺼짐(`tc_freed_corin`))
- 살펴볼 것: 옆 감방의 벽(조사 DC 10), 펼쳐진 장부(조사 DC 12), 침대 옆의 석판(의학 DC 10), 기름 냄새(감지 DC 10)
- 물체·장치: 문(잠김) 2개(`cell_a`, `belongings_door`); 문 8개(`cell_b`, `cell_c`, `guard_door`, `ledger_door`, `hall_door`, `bed_door`, `oil_door`, `way_door`); 장치 1개(`loose_bar`); 상자·담긴 물건 5개(`belongings_chest`, `guard_crate`, `bed_cupboard`, `oil_crate`, `loft_steps`); 쏟아지는 통 5개(`oil_a`, `oil_b`, `oil_c`, `lamp_oil_a`, `lamp_oil_b`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [티스 마르로우](../03_NPC_Database/tis.md) | (이름 없는 구역 `cell_row`) | 9,4 | — | 항상 | [tc_tis](../04_Dialogue_Database/tc_tis.md) | `14` |
| [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md) | (이름 없는 구역 `cell_row`) | 20,8 | tc_gaol | 꺼짐(`tc_gaoler_fooled`) | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) | `23` |
| [하다](../03_NPC_Database/tithe_cells__hada.md) | 기름 창고 | 53,23 | tc_rebels | 항상 | [tc_revolt](../04_Dialogue_Database/tc_revolt.md) | `109` |
| [오빈](../03_NPC_Database/tithe_cells__obin.md) | 기름 창고 | 53,25 | tc_rebels | 항상 | [tc_revolt](../04_Dialogue_Database/tc_revolt.md) | `121` |
| [젠트](../03_NPC_Database/tithe_cells__jent.md) | 기름 창고 | 55,25 | tc_rebels | 항상 | [tc_revolt](../04_Dialogue_Database/tc_revolt.md) | `133` |
| [오딜](../03_NPC_Database/tithe_cells__odile.md) | 의무실 | 54,4 | tc_prisoners | 항상 | [tc_odile](../04_Dialogue_Database/tc_odile.md) | `145` |
| [들보에 깔린 남자](../03_NPC_Database/tc_corin.md) | 무너진 통로 | 9,26 | tc_prisoners | 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`) | [tc_trapped](../04_Dialogue_Database/tc_trapped.md) | `156` |
| [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) | 무너진 통로 | 10,26 | tc_prisoners | 꺼짐(`tc_freed_corin`) | [tc_trapped](../04_Dialogue_Database/tc_trapped.md) | `169` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 수금꾼의 방 | [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_a) (`tithe_collector`) | 1 | 항상 | — | `35` |
| 내려앉는 복도 | [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a) (`tithe_collector`) | 2 | 항상 | — | `44` |
| 내려앉는 복도 | [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a) (`tithe_collector`) | 1 | `tc_tis_joined` | — | `62` |
| 기름 창고 | [짐꾼](../03_NPC_Database/_groups.md#tithe_cellscarter) (`tithe_collector`) | 1 | 항상 | — | `72` |
| 기름 창고 | [수금꾼 조장](../03_NPC_Database/_groups.md#tithe_cellsforeman) (`tithe_collector`) | 1 | 항상 | — | `81` |
| 기름 창고 | [다락의 쇠뇌잡이](../03_NPC_Database/_groups.md#tithe_cellslookout) (`bandit`) | 1 | 항상 | — | `90` |
| 기름 창고 | [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b) (`tithe_collector`) | 1 | `tc_tis_joined` | — | `99` |

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 수금꾼의 방(`guardroom`), 기름 창고(`oil_store`)

## 살펴보기

**옆 감방의 벽** `cell_tally` — 조사 DC 10 · 칸 15,3 · (이름 없는 구역 `cell_row`) · `data/maps/tithe_cells.json:526`

- 성공: 벽에 숫자가 새겨져 있습니다. 열넷까지 있고, 옆마다 다른 사람의 글씨로 이름이 붙어 있습니다. 열다섯째부터는 아직 비어 있습니다. — 켜지는 태그 [`tc_names`](../10_World_State_and_Flags/flags_stuv.md#tc_names)
- 실패: 벽에 숫자와 이름이 빼곡합니다. 너무 어두워서 다 읽을 수는 없지만, 글씨가 전부 다릅니다. — 켜지는 태그 [`tc_names`](../10_World_State_and_Flags/flags_stuv.md#tc_names)

**펼쳐진 장부** `sack_ledger` — 조사 DC 12 · 칸 42,4 · 장부방 · `data/maps/tithe_cells.json:545`

- 성공: 「밀가루 열일곱 자루. 북쪽 길, 밤에만. 자루가 말을 하거든 재갈을 물릴 것.」 자루마다 키와 나이가 적혀 있습니다. 열일곱째 자루는 당신입니다. 맨 밑에는 밀 이삭 셋을 묶은 도장이 찍혀 있습니다. — 켜지는 태그 [`tc_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_ledger)
- 실패: 「밀가루 열일곱 자루. 북쪽 길, 밤에만.」 그런데 자루마다 키와 나이가 적혀 있습니다. 맨 밑에는 밀 이삭 도장이 있습니다. — 켜지는 태그 [`tc_ledger`](../10_World_State_and_Flags/flags_stuv.md#tc_ledger)

**침대 옆의 석판** `bed_chart` — 의학 DC 10 · 칸 54,6 · 의무실 · `data/maps/tithe_cells.json:567`

- 성공: 환자마다 이름 대신 번호가 있고, 옆에 「걸을 수 있음」이라고만 적혀 있습니다. 다 나았는지는 적지 않습니다.
- 실패: 환자마다 번호가 있고 같은 말이 적혀 있습니다. 「걸을 수 있음.」

**기름 냄새** `oil_look` — 감지 DC 10 · 칸 48,22 · 기름 창고 · `data/maps/tithe_cells.json:582`

- 성공: 통 셋이 새고 있고, 바로 옆 바닥에 등잔이 놓여 있습니다. 저 등잔이 깨지면 이 방 한가운데가 불바다가 됩니다. 누가 그 옆에 서 있을 때면 더 좋겠습니다. — 켜지는 태그 [`tc_oil`](../10_World_State_and_Flags/flags_stuv.md#tc_oil)
- 실패: 기름 냄새가 코를 찌릅니다. 불은 조심하는 편이 좋겠습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `cell_a` | 문(잠김) | (이름 없는 구역 `cell_row`) | 4,6 | 잠김 DC 10, 열쇠 `tc_ring`<br>내구 18 · AC 15 | `394` |
| `cell_b` | 문 | (이름 없는 구역 `cell_row`) | 10,6 | 내구 18 · AC 15 | `405` |
| `cell_c` | 문 | (이름 없는 구역 `cell_row`) | 16,6 | 내구 18 · AC 15 | `415` |
| `belongings_door` | 문(잠김) | 초소 지하 | 6,10 | 잠김 DC 10, 열쇠 `tc_ring`<br>내구 18 · AC 15 | `425` |
| `guard_door` | 문 | 초소 지하 | 26,8 | 내구 18 · AC 15 | `436` |
| `ledger_door` | 문 | 초소 지하 | 39,7 | 내구 18 · AC 15 | `446` |
| `hall_door` | 문 | 초소 지하 | 33,14 | 내구 18 · AC 15 | `456` |
| `bed_door` | 문 | 초소 지하 | 53,14 | 내구 18 · AC 15 | `466` |
| `oil_door` | 문 | 초소 지하 | 56,19 | 내구 18 · AC 15 | `476` |
| `way_door` | 문 | 초소 지하 | 20,25 | 내구 18 · AC 15 | `486` |
| `loose_bar` | 장치 | (이름 없는 구역 `cell_row`) | 3,6 | 판정 운동 DC 10<br>작동 → 깃발 `tc_cell_open` 켬 · note {"en": "The bars bend, and the latch comes out with them", "ko": "창살이 휘면서 문의 걸쇠까지 빠집니다"}<br>내구 30 · AC 19 | `496` |
| `belongings_chest` | 상자·담긴 물건 | 압수품 창고 | 8,11 | 안에 든 것: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `513` |
| `guard_crate` | 상자·담긴 물건 | 수금꾼의 방 | 37,12 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 8 · AC 15 | `514` |
| `bed_cupboard` | 상자·담긴 물건 | 의무실 | 50,2 | 안에 든 것: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `515` |
| `oil_crate` | 상자·담긴 물건 | 기름 창고 | 49,27 | 안에 든 것: [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `516` |
| `oil_a` | 쏟아지는 통 | 기름 창고 | 35,23 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 12 | `517` |
| `oil_b` | 쏟아지는 통 | 기름 창고 | 33,25 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 12 | `518` |
| `oil_c` | 쏟아지는 통 | 기름 창고 | 28,22 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 12 | `519` |
| `lamp_oil_a` | 쏟아지는 통 | 기름 창고 | 36,25 | 쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 12 | `520` |
| `lamp_oil_b` | 쏟아지는 통 | 기름 창고 | 29,23 | 쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 12 | `521` |
| `loft_steps` | 상자·담긴 물건 | 기름 창고 | 44,20 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×9, [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) ×2<br>내구 8 · AC 15 | `522` |

## 숨은 것과 함정

- 판정으로만 드러나는 단서: 옆 감방의 벽(조사 DC 10) → `tc_names`
- 판정으로만 드러나는 단서: 펼쳐진 장부(조사 DC 12) → `tc_ledger`
- 판정으로만 드러나는 단서: 기름 냄새(감지 DC 10) → `tc_oil`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| cell_row | tc_gaol | `tc_gaoler_ok` | 어… 어? 야, 너 어떻게 나왔어. 들어가. 얼른 들어가! |

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`tc_cell_open`](../10_World_State_and_Flags/flags_stuv.md#tc_cell_open) | 자물쇠 열림 | {"object": "cell_a"} | `data/maps/tithe_cells.json:199` |
| 깃발이 켜지면 [`tc_cell_open`](../10_World_State_and_Flags/flags_stuv.md#tc_cell_open) | 지도 표시 | 열린 감방 문 {"object": "cell_a"} | `data/maps/tithe_cells.json:199` |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_tc_corin`](../10_World_State_and_Flags/flags_def.md#dead_tc_corin) | 사라짐: 들보에 깔린 남자 |
| [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) | 사라짐: 들보에 깔린 남자; 사라짐: 돌을 파내는 아이 |
| [`tc_gaoler_fooled`](../10_World_State_and_Flags/flags_stuv.md#tc_gaoler_fooled) | 사라짐: 졸린 간수 |
| [`tc_tis_joined`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_joined) | 나타남: 달려온 수금꾼; 나타남: 수금꾼 |

- 빠져나갈 수 있는 전투(구역 「내려앉는 복도」, 세력 `tc_hall`): 켜짐 tc_hall_out 꺼짐 없음
- 함께 싸우는 아군: 세력 `tc_rebels`, 구역 「기름 창고」, 조건 `tc_revolt`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) | 의 졸린 간수에게 말 걸기(칸 20,8) — 꺼짐(`tc_gaoler_fooled`) |
| 대화 | [tc_odile](../04_Dialogue_Database/tc_odile.md) | 의 오딜에게 말 걸기(칸 54,4) |
| 대화 | [tc_revolt](../04_Dialogue_Database/tc_revolt.md) | 의 하다에게 말 걸기(칸 53,23); 의 오빈에게 말 걸기(칸 53,25); 의 젠트에게 말 걸기(칸 55,25); 구역 진입:  구역 「기름 창고」(`oil_store`) · 필요한 인물 `hada` — 꺼짐(`tc_oil_won`) |
| 대화 | [tc_tis](../04_Dialogue_Database/tc_tis.md) | 의 티스 마르로우에게 말 걸기(칸 9,4) |
| 대화 | [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) | 구역 진입:  구역 「way_out」(`way_out`) · 필요한 인물 `tis` — [동행: tis] |
| 대화 | [tc_trapped](../04_Dialogue_Database/tc_trapped.md) | 의 들보에 깔린 남자에게 말 걸기(칸 9,26) — 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`); 의 돌을 파내는 아이에게 말 걸기(칸 10,26) — 꺼짐(`tc_freed_corin`) |
| 컷신 | [cells_wake](../06_Event_Database/cutscenes.md#cells_wake) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 퀘스트 단계 cell, 퀘스트 단계 corin, 퀘스트 단계 free, 퀘스트 단계 ledger, 퀘스트 단계 revolt, 퀘스트 단계 tis, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 시체 — 수금꾼 `collector_a` |
| [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring) | 품·시체 — 졸린 간수 `gaoler` — 조건: 꺼짐(`tc_gaoler_fooled`)<br>대화 [tc_gaoler/fooled](../04_Dialogue_Database/tc_gaoler.md#node-fooled) |
| [감자튀김](../07_Item_and_Equipment_Database/item_food.md#frites) | 시체 — 수금꾼 `collector_a` |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 젠트 `jent` |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 다락의 쇠뇌잡이 `lookout` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 돌을 파내는 아이 `bessa` — 조건: 꺼짐(`tc_freed_corin`)<br>품·시체 — 들보에 깔린 남자 `corin` — 조건: 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`)<br>품·시체 — 오딜 `odile` |
| [관문 셰리](../07_Item_and_Equipment_Database/item_food.md#portal_sherry) | 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined` |
| [괴물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_monstrosity_slaying) | 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined` |
| [구수한 맥주](../07_Item_and_Equipment_Database/item_food.md#malty_beer) | 품·시체 — 졸린 간수 `gaoler` — 조건: 꺼짐(`tc_gaoler_fooled`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `guard_crate` ×12<br>물체·상자 `loft_steps` ×9<br>품·시체 — 돌을 파내는 아이 `bessa` ×8 — 조건: 꺼짐(`tc_freed_corin`)<br>시체 — 짐꾼 `carter` ×5<br>시체 — 달려온 수금꾼 3명(총 ×38)<br>시체 — 수금꾼 2명(총 ×22)<br>품·시체 — 들보에 깔린 남자 `corin` ×4 — 조건: 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`)<br>시체 — 수금꾼 조장 `foreman` ×12<br>품·시체 — 졸린 간수 `gaoler` ×3 — 조건: 꺼짐(`tc_gaoler_fooled`)<br>시체 — 하다 `hada` ×7<br>시체 — 젠트 `jent` ×7<br>시체 — 다락의 쇠뇌잡이 `lookout` ×17<br>시체 — 오빈 `obin` ×5<br>품·시체 — 오딜 `odile` ×7<br>새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다) ×40 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `oil_crate` ×2 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다) ×4 |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 시체 — 짐꾼 `carter`<br>시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined`<br>시체 — 오빈 `obin` |
| [노움 로제](../07_Item_and_Equipment_Database/item_food.md#gnomish_blush) | 시체 — 다락의 쇠뇌잡이 `lookout` |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 하다 `hada` |
| [대충 썬 햄](../07_Item_and_Equipment_Database/item_food.md#roughly_cut_ham) | 시체 — 수금꾼 조장 `foreman` |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined`<br>대화 [tc_tis/tools](../04_Dialogue_Database/tc_tis.md#node-tools) ×2<br>새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다) |
| [돼지 등심](../07_Item_and_Equipment_Database/item_food.md#pork_loin) | 시체 — 하다 `hada` |
| [땋은 페이스트리](../07_Item_and_Equipment_Database/item_food.md#puff_pastry_braid) | 시체 — 하다 `hada`<br>시체 — 다락의 쇠뇌잡이 `lookout` |
| [라즈베리](../07_Item_and_Equipment_Database/item_food.md#raspberry) | 시체 — 짐꾼 `carter` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `bed_cupboard` |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 수금꾼 조장 `foreman` |
| [붉은 피망](../07_Item_and_Equipment_Database/item_food.md#red_pepper) | 시체 — 수금꾼 조장 `foreman` |
| [붉은갓 버섯](../07_Item_and_Equipment_Database/item_food.md#blushcap_mushroom) | 품·시체 — 들보에 깔린 남자 `corin` — 조건: 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`) |
| [빛갓 버섯](../07_Item_and_Equipment_Database/item_food.md#glowcap_mushroom) | 시체 — 젠트 `jent` |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 돌을 파내는 아이 `bessa` — 조건: 꺼짐(`tc_freed_corin`)<br>품·시체 — 오딜 `odile` |
| [서리 에일](../07_Item_and_Equipment_Database/item_food.md#frost_ale) | 시체 — 오빈 `obin` |
| [섞은 커피](../07_Item_and_Equipment_Database/item_food.md#mixed_coffee) | 시체 — 달려온 수금꾼 `chaser_a` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 달려온 수금꾼 2명(총 ×2) |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 다락의 쇠뇌잡이 `lookout` |
| [시큼한 빵](../07_Item_and_Equipment_Database/item_food.md#sourdough_bread) | 품·시체 — 오딜 `odile` |
| [악마 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fiend_slaying) | 시체 — 수금꾼 조장 `foreman` |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 품·시체 — 돌을 파내는 아이 `bessa` — 조건: 꺼짐(`tc_freed_corin`) |
| [얼룩 달걀](../07_Item_and_Equipment_Database/item_food.md#speckled_egg) | 시체 — 짐꾼 `carter` |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 시체 — 수금꾼 `collector_a` |
| [완두콩 수프](../07_Item_and_Equipment_Database/item_food.md#split_pea_soup) | 시체 — 수금꾼 `collector_a` |
| [으깬 감자](../07_Item_and_Equipment_Database/item_food.md#mashed_potatoes) | 시체 — 젠트 `jent` |
| [자두 탄산주](../07_Item_and_Equipment_Database/item_food.md#plum_fizz) | 품·시체 — 돌을 파내는 아이 `bessa` — 조건: 꺼짐(`tc_freed_corin`) |
| [장미 불와인](../07_Item_and_Equipment_Database/item_food.md#rose_firewine) | 시체 — 달려온 수금꾼 `chaser_c` — 조건: `tc_tis_joined` |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 시체 — 달려온 수금꾼 2명(총 ×2)<br>시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined`<br>시체 — 하다 `hada`<br>시체 — 다락의 쇠뇌잡이 `lookout` |
| [찢어진 현상 전단](../07_Item_and_Equipment_Database/item_material.md#torn_bounty) | 시체 — 짐꾼 `carter`<br>시체 — 달려온 수금꾼 2명(총 ×2)<br>시체 — 젠트 `jent` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `belongings_chest`<br>물체·상자 `guard_crate`<br>물체·상자 `bed_cupboard`<br>물체·상자 `oil_crate`<br>시체 — 수금꾼 조장 `foreman`<br>시체 — 다락의 쇠뇌잡이 `lookout`<br>대화 [tc_odile/come](../04_Dialogue_Database/tc_odile.md#node-come)<br>새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다) |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 오딜 `odile` |
| [토막 낸 돼지고기](../07_Item_and_Equipment_Database/item_food.md#chopped_up_pig) | 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined` |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 물체·상자 `loft_steps` ×2 |
| [피 뺀 돼지고기](../07_Item_and_Equipment_Database/item_food.md#bloodless_pig_meat) | 시체 — 달려온 수금꾼 `chaser_a` ×2 |
| [함정 해체 도구](../07_Item_and_Equipment_Database/item_tool.md#trap_disarm_kit) | 새 게임 시작 소지품(감방에서는 빼앗긴 짐 상자에 있다) |
| [햇살 멜론 반쪽](../07_Item_and_Equipment_Database/item_food.md#sunmelon_half) | 시체 — 달려온 수금꾼 `chaser_c` — 조건: `tc_tis_joined` |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 시체 — 다락의 쇠뇌잡이 `lookout` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `guard_crate` ×2 |
