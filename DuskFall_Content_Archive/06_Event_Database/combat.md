# 전투·죽음·물러남

352개. 원본 JSON: [events.json](events.json)

## 초소 지하 감방

### 초소 지하 감방 — 수금꾼의 방

`combat:tithe_cells/guardroom` · `data/maps/tithe_cells.json:188`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 수금꾼 ×1
- 결과 깃발: `zone_cleared:guardroom`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 초소 지하 감방 — 내려앉는 복도

`combat:tithe_cells/long_hall` · `data/maps/tithe_cells.json:190`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `tc_tis_joined`
- 내용: 적: 달려온 수금꾼 ×3 · 구역을 빠져나가면 끝남
- 결과 깃발: [`tc_hall_out`](../10_World_State_and_Flags/flags_stuv.md#tc_hall_out)
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 초소 지하 감방 — 기름 창고

`combat:tithe_cells/oil_store` · `data/maps/tithe_cells.json:192`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `tc_tis_joined`
- 내용: 적: 짐꾼 ×1, 수금꾼 조장 ×1, 다락의 쇠뇌잡이 ×1, 수금꾼 ×1 · 조건이 맞으면 아군 참전
- 결과 깃발: `zone_cleared:oil_store`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 티스 마르로우을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_tis`, 켜짐 `spared_tis` | [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis) → [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`)(막힘) | `data/maps/tithe_cells.json:14` |
| 이름 있는 인물의 죽음 | 들보에 깔린 남자을(를) 쓰러뜨린다 | 꺼짐(`tc_freed_corin`) 그리고 꺼짐(`dead_tc_corin`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_tc_corin`, 켜짐 `spared_tc_corin` | — | `data/maps/tithe_cells.json:156` |

## 잿개울 골짜기

### 잿개울 골짜기 — 매가 도는 바위

`combat:ashbrook_vale/av_hawks` · `data/maps/ashbrook_vale.json:854`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 붉은매 ×3, 큰수리 ×1
- 결과 깃발: `zone_cleared:av_hawks`
- 시뮬레이션에서 실제로 싸움: 없음

### 잿개울 골짜기 — 윙윙거리는 덤불

`combat:ashbrook_vale/av_nest` · `data/maps/ashbrook_vale.json:855`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰지네 ×2, 큰말벌 ×2
- 결과 깃발: `zone_cleared:av_nest`
- 시뮬레이션에서 실제로 싸움: 없음

### 잿개울 골짜기 — 밀렵꾼 야영지

`combat:ashbrook_vale/av_poachers` · `data/maps/ashbrook_vale.json:856`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 왈패 ×1, 척후 ×2
- 결과 깃발: `zone_cleared:av_poachers`
- 시뮬레이션에서 실제로 싸움: 없음

### 잿개울 골짜기 — 멧돼지 진창

`combat:ashbrook_vale/av_boar` · `data/maps/ashbrook_vale.json:857`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰멧돼지 ×1
- 결과 깃발: `zone_cleared:av_boar`
- 시뮬레이션에서 실제로 싸움: 없음

### 잿개울 골짜기 — 벌통을 엎은 곰

`combat:ashbrook_vale/av_bears` · `data/maps/ashbrook_vale.json:858`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 흑곰 ×2
- 결과 깃발: `zone_cleared:av_bears`
- 시뮬레이션에서 실제로 싸움: 없음

### 잿개울 골짜기 — 코볼트 굴 앞

`combat:ashbrook_vale/av_kobolds` · `data/maps/ashbrook_vale.json:859`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 코볼트 전사 ×4
- 결과 깃발: `zone_cleared:av_kobolds`
- 시뮬레이션에서 실제로 싸움: 없음

### 잿개울 골짜기 — 불탄 농가

`combat:ashbrook_vale/farm` · `data/maps/ashbrook_vale.json:852`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 늑대 ×2 · 증원 2번
- 결과 깃발: `zone_cleared:farm`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk
- 뒤따르는 것: `zone_cleared:farm` → 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md)

### 잿개울 골짜기 — 골짜기 남쪽 길목

`combat:ashbrook_vale/south_road` · `data/maps/ashbrook_vale.json:861`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`)
- 내용: 적: 고블린 두목 ×1, 고블린 졸개 ×3, 일어선 피난민 ×2 · 조건이 맞으면 아군 참전
- 결과 깃발: [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak), [`grushak_ran`](../10_World_State_and_Flags/flags_ghij.md#grushak_ran), [`spared_grushak`](../10_World_State_and_Flags/flags_stuv.md#spared_grushak), `zone_cleared:south_road`
- 시뮬레이션에서 실제로 싸움: dead, fight, min_fight, side_fight, x_erase
- 뒤따르는 것: [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) → 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)(막힘); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`)(막힘); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`)(막힘); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) 등 7곳; [`grushak_ran`](../10_World_State_and_Flags/flags_ghij.md#grushak_ran) → 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)(막힘); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md); [`spared_grushak`](../10_World_State_and_Flags/flags_stuv.md#spared_grushak) → 이름의 책 `grushak`(막힘); `zone_cleared:south_road` → 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md)

### 잿개울 골짜기 — 다리 통행소

`combat:ashbrook_vale/toll` · `data/maps/ashbrook_vale.json:863`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 산적 칼잡이 ×2 · 증원 3번
- 결과 깃발: `zone_cleared:toll`
- 시뮬레이션에서 실제로 싸움: min_fight, side_fight
- 뒤따르는 것: `zone_cleared:toll` → 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)

### 잿개울 골짜기 — 고블린 움푹 땅

`combat:ashbrook_vale/hollow` · `data/maps/ashbrook_vale.json:852`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 고블린 두목 ×1, 고블린 검사 ×2 · 증원 2번
- 결과 깃발: [`dead_hollow_boss`](../10_World_State_and_Flags/flags_def.md#dead_hollow_boss), [`spared_hollow_boss`](../10_World_State_and_Flags/flags_stuv.md#spared_hollow_boss), `zone_cleared:hollow`
- 시뮬레이션에서 실제로 싸움: dead, fight, x_erase
- 뒤따르는 것: [`dead_hollow_boss`](../10_World_State_and_Flags/flags_def.md#dead_hollow_boss) → 이름의 책 `hollow_boss`; [`spared_hollow_boss`](../10_World_State_and_Flags/flags_stuv.md#spared_hollow_boss) → 이름의 책 `hollow_boss`(막힘); `zone_cleared:hollow` → 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md)

### 잿개울 골짜기 — 무너진 감시탑

`combat:ashbrook_vale/tower` · `data/maps/ashbrook_vale.json:852`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 산적 두목 ×1, 산적 칼잡이 ×1 · 증원 1번
- 결과 깃발: [`dead_tower_captain`](../10_World_State_and_Flags/flags_def.md#dead_tower_captain), [`spared_tower_captain`](../10_World_State_and_Flags/flags_stuv.md#spared_tower_captain), `zone_cleared:tower`
- 시뮬레이션에서 실제로 싸움: dead, fight, x_erase
- 뒤따르는 것: [`dead_tower_captain`](../10_World_State_and_Flags/flags_def.md#dead_tower_captain) → 이름의 책 `tower_captain`; [`spared_tower_captain`](../10_World_State_and_Flags/flags_stuv.md#spared_tower_captain) → 이름의 책 `tower_captain`(막힘); `zone_cleared:tower` → 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)

### 잿개울 골짜기 — 거미 숲

`combat:ashbrook_vale/grove` · `data/maps/ashbrook_vale.json:852`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 거대 거미 ×2 · 증원 2번
- 결과 깃발: `zone_cleared:grove`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk
- 뒤따르는 것: `zone_cleared:grove` → 퀘스트 [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md)

### 잿개울 골짜기 — 길가 사당

`combat:ashbrook_vale/shrine` · `data/maps/ashbrook_vale.json:867`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`)
- 내용: 적: 일어선 피난민 ×6 · 조건이 맞으면 아군 참전
- 결과 깃발: `zone_cleared:shrine`
- 시뮬레이션에서 실제로 싸움: dead, fight, min_fight, side_fight, x_erase

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 맨발의 농부을(를) 쓰러뜨린다 | 꺼짐(`bt_done`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_felik`, 켜짐 `spared_felik` | [`dead_felik`](../10_World_State_and_Flags/flags_def.md#dead_felik) → 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) | `data/maps/ashbrook_vale.json:586` |
| 이름 있는 인물의 죽음 | 토르방 하르크을(를) 쓰러뜨린다 | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_torvan`, 켜짐 `spared_torvan` | [`dead_torvan`](../10_World_State_and_Flags/flags_def.md#dead_torvan) → [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`)(막힘) | `data/maps/ashbrook_vale.json:701` |
| 이름 있는 인물의 죽음 | 이세른 몰라스을(를) 쓰러뜨린다 | 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_isern`, 켜짐 `spared_isern` | [`dead_isern`](../10_World_State_and_Flags/flags_def.md#dead_isern) → [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`)(막힘) | `data/maps/ashbrook_vale.json:713` |
| 이름 있는 인물의 죽음 | 산적 칼잡이을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_hamon`, 켜짐 `spared_hamon` | [`dead_hamon`](../10_World_State_and_Flags/flags_def.md#dead_hamon) → 이름의 책 `hamon`<br>[`spared_hamon`](../10_World_State_and_Flags/flags_stuv.md#spared_hamon) → 이름의 책 `hamon`(막힘) | `data/maps/ashbrook_vale.json:735` |
| 이름 있는 인물의 죽음 | 티스 마르로우을(를) 쓰러뜨린다 | 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_tis`, 켜짐 `spared_tis` | [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis) → [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`)(막힘) | `data/maps/ashbrook_vale.json:751` |
| 이름 있는 인물의 죽음 | 브루나 오스케을(를) 쓰러뜨린다 | 꺼짐(`bruna_at_march`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_bruna`, 켜짐 `spared_bruna` | [`dead_bruna`](../10_World_State_and_Flags/flags_def.md#dead_bruna) → [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [브루나 오스케](../03_NPC_Database/bruna.md)(`bruna`)(막힘) | `data/maps/ashbrook_vale.json:762` |
| 적이 물러남 | 고블린 두목의 HP가 50% 이하가 되면 | — | 그만! 그만. 너희 안 맛있다. 간다. 애들아, 간다! | 켜짐 `grushak_ran` | [`grushak_ran`](../10_World_State_and_Flags/flags_ghij.md#grushak_ran) → 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)(막힘); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) | `data/maps/ashbrook_vale.json:723` |
| 이름 있는 인물의 죽음 | 고블린 두목을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_grushak`, 켜짐 `spared_grushak` | [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) → 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)(막힘); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`)(막힘); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`)(막힘); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) 등 7곳<br>[`spared_grushak`](../10_World_State_and_Flags/flags_stuv.md#spared_grushak) → 이름의 책 `grushak`(막힘) | `data/maps/ashbrook_vale.json:723` |
| 이름 있는 인물의 죽음 | 고블린 두목을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_hollow_boss`, 켜짐 `spared_hollow_boss` | [`dead_hollow_boss`](../10_World_State_and_Flags/flags_def.md#dead_hollow_boss) → 이름의 책 `hollow_boss`<br>[`spared_hollow_boss`](../10_World_State_and_Flags/flags_stuv.md#spared_hollow_boss) → 이름의 책 `hollow_boss`(막힘) | `data/maps/ashbrook_vale.json:742` |
| 이름 있는 인물의 죽음 | 산적 두목을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_tower_captain`, 켜짐 `spared_tower_captain` | [`dead_tower_captain`](../10_World_State_and_Flags/flags_def.md#dead_tower_captain) → 이름의 책 `tower_captain`<br>[`spared_tower_captain`](../10_World_State_and_Flags/flags_stuv.md#spared_tower_captain) → 이름의 책 `tower_captain`(막힘) | `data/maps/ashbrook_vale.json:745` |

## 언덕길

### 언덕길 — 통행세 걷는 셋

`combat:ember_road/er_fury` · `data/maps/ember_road.json:650`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 왈패 ×2, 광전사 ×1
- 결과 깃발: `zone_cleared:er_fury`
- 시뮬레이션에서 실제로 싸움: 없음

### 언덕길 — 뼈를 묻는 언덕

`combat:ember_road/er_hounds` · `data/maps/ember_road.json:651`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰하이에나 ×1, 쌍두견 ×2
- 결과 깃발: `zone_cleared:er_hounds`
- 시뮬레이션에서 실제로 싸움: 없음

### 언덕길 — 노래가 들리는 벼랑

`combat:ember_road/er_harpies` · `data/maps/ember_road.json:652`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 하피 ×3
- 결과 깃발: `zone_cleared:er_harpies`
- 시뮬레이션에서 실제로 싸움: 없음

### 언덕길 — 바위 협로

`combat:ember_road/ambush` · `data/maps/ember_road.json:653`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 재망토 부관 사이라 ×1, 재망토 기사 ×4 · 증원 1번
- 결과 깃발: [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled), `zone_cleared:ambush`
- 시뮬레이션에서 실제로 싸움: dead, fight, min_fight, side_fight, x_erase
- 뒤따르는 것: [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) → 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md); 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md); 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1; 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 등 9곳

### 언덕길 — 불탄 마차 행렬

`combat:ember_road/wreck` · `data/maps/ember_road.json:654`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 늘어진 그림자 ×4 · 매복 있음 · 증원 2번
- 결과 깃발: `zone_cleared:wreck`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 언덕길 — 늑대 굴

`combat:ember_road/wolf_den` · `data/maps/ember_road.json:655`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 다이어 울프 ×1, 늑대 ×3 · 증원 2번
- 결과 깃발: `zone_cleared:wolf_den`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 적이 물러남 | 재망토 부관 사이라의 HP가 50% 이하가 되면 | — | …그만. 그만해! | 켜짐 `ashcloak_fled`, 꺼짐 `ashcloak_slain` | [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) → 대화 [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md); 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md); 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 1; 대화 [ashcloak_hunt/greet](../04_Dialogue_Database/ashcloak_hunt.md#node-greet) 선택지 2 등 9곳 | `data/maps/ember_road.json:571` |

## 바르탄 영지

### 바르탄 영지 — 깃발 없는 부대

`combat:vartan_march/vm_deserters` · `data/maps/vartan_march.json:484`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 고블린 졸개 ×3, 홉고블린 대장 ×1
- 결과 깃발: `zone_cleared:vm_deserters`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 하얀 나무들

`combat:vartan_march/vm_webs` · `data/maps/vartan_march.json:485`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 거대 거미 ×1, 거미사람 ×2 · 매복 있음
- 결과 깃발: `zone_cleared:vm_webs`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 파헤쳐진 묘

`combat:vartan_march/vm_graves` · `data/maps/vartan_march.json:486`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 가스트 ×1, 오우거 좀비 ×1
- 결과 깃발: `zone_cleared:vm_graves`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 단추가 떨어진 길

`combat:vartan_march/vm_werewolf` · `data/maps/vartan_march.json:487`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 다이어 울프 ×1, 늑대인간 ×1
- 결과 깃발: `zone_cleared:vm_werewolf`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 곡식 훔치는 자들

`combat:vartan_march/vm_wererats` · `data/maps/vartan_march.json:488`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰쥐 ×3, 쥐인간 ×2
- 결과 깃발: `zone_cleared:vm_wererats`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 말이 사라지는 풀밭

`combat:vartan_march/vm_griffons` · `data/maps/vartan_march.json:489`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 그리폰 ×2
- 결과 깃발: `zone_cleared:vm_griffons`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 꺼진 밭고랑

`combat:vartan_march/vm_ankheg` · `data/maps/vartan_march.json:490`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 땅굴벌레 ×2
- 결과 깃발: `zone_cleared:vm_ankheg`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 저녁을 부르는 모임

`combat:vartan_march/vm_cult` · `data/maps/vartan_march.json:491`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 광신도 지도자 ×1, 광신도 ×4
- 결과 깃발: `zone_cleared:vm_cult`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — (이름 없는 구역 `camp_night`)

`combat:vartan_march/camp_night` · `data/maps/vartan_march.json:482`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `vm_night_raid`
- 내용: 적: 늘어진 그림자 ×3, 호박 망령 ×1
- 결과 깃발: `zone_cleared:camp_night`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 피난민 캠프

`combat:vartan_march/camp` · `data/maps/vartan_march.json:494`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `vm_night_raid`
- 내용: 적: 늘어진 그림자 ×3, 호박 망령 ×1
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄 영지 — 버려진 초소

`combat:vartan_march/border_watch` · `data/maps/vartan_march.json:500`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 호박 망령 ×2, 돌아오지 못한 말몰이 ×1 · 증원 2번
- 결과 깃발: `zone_cleared:border_watch`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 간장독 할머니을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_denna`, 켜짐 `spared_denna` | [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna) → 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) | `data/maps/vartan_march.json:49` |
| 이름 있는 인물의 죽음 | 과부 이다을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ida`, 켜짐 `spared_ida` | [`dead_ida`](../10_World_State_and_Flags/flags_def.md#dead_ida) → 이름의 책 `ida`<br>[`spared_ida`](../10_World_State_and_Flags/flags_stuv.md#spared_ida) → 이름의 책 `ida`(막힘) | `data/maps/vartan_march.json:116` |
| 이름 있는 인물의 죽음 | 보르스 데일을(를) 쓰러뜨린다 | 꺼짐(`torvan_captain_killed`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_bors`, 켜짐 `spared_bors` | [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors) → 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md); 이름의 책 `bors`<br>[`spared_bors`](../10_World_State_and_Flags/flags_stuv.md#spared_bors) → 이름의 책 `bors`(막힘) | `data/maps/vartan_march.json:136` |
| 이름 있는 인물의 죽음 | 미오의 어머니을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_mio_mother`, 켜짐 `spared_mio_mother` | [`dead_mio_mother`](../10_World_State_and_Flags/flags_def.md#dead_mio_mother) → 이름의 책 `mio_mother`<br>[`spared_mio_mother`](../10_World_State_and_Flags/flags_stuv.md#spared_mio_mother) → 이름의 책 `mio_mother`(막힘) | `data/maps/vartan_march.json:148` |
| 이름 있는 인물의 죽음 | 오렐 수사을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_orel`, 켜짐 `spared_orel` | [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`) 등 5곳<br>[`spared_orel`](../10_World_State_and_Flags/flags_stuv.md#spared_orel) → 이름의 책 `orel`(막힘) | `data/maps/vartan_march.json:185` |
| 적이 물러남 | 오드릭 바르탄의 HP가 25% 이하가 되면 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | …그만. 데려가라. 일 년이다. 일 년 뒤엔 너희 몫이다. | 켜짐 `act1_refugees_saved`, 켜짐 `odric_yielded` | [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) → 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md); 대화 [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md); 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md); 대화 [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) 등 65곳 | `data/maps/vartan_march.json:254` |
| 이름 있는 인물의 죽음 | 오드릭 바르탄을(를) 쓰러뜨린다 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_odric`, 켜짐 `spared_odric` | [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)(`odric`)(막힘); 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md); 이름의 책 `odric`<br>[`spared_odric`](../10_World_State_and_Flags/flags_stuv.md#spared_odric) → 이름의 책 `odric`(막힘) | `data/maps/vartan_march.json:254` |
| 적이 물러남 | 이렌 콜의 HP가 15% 이하가 되면 | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`) | …여기까지입니다. 경계 안에서 다시 뵙지요. | 켜짐 `iren_fled_tithe` | — | `data/maps/vartan_march.json:271` |

## 호박 평원

### 호박 평원 — 거울을 깨는 집

`combat:amber_fields/af_medusa` · `data/maps/amber_fields.json:1915`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 메두사 ×1
- 결과 깃발: `zone_cleared:af_medusa`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 돌담 미로

`combat:amber_fields/af_minotaurs` · `data/maps/amber_fields.json:1916`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 미노타우로스 ×2
- 결과 깃발: `zone_cleared:af_minotaurs`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 엎어진 곡마단

`combat:amber_fields/af_circus` · `data/maps/amber_fields.json:1917`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 코뿔소 ×1, 왕뱀 ×1, 유인원 ×2, 호랑이 ×2
- 결과 깃발: `zone_cleared:af_circus`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 북쪽에서 온 짐승

`combat:amber_fields/af_mammoth` · `data/maps/amber_fields.json:1918`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 매머드 ×1
- 결과 깃발: `zone_cleared:af_mammoth`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 집을 의자로 쓰는 둘

`combat:amber_fields/af_giants` · `data/maps/amber_fields.json:1919`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 오우거 ×1, 언덕거인 ×1
- 결과 깃발: `zone_cleared:af_giants`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 춤추는 고리

`combat:amber_fields/af_ring` · `data/maps/amber_fields.json:1920`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰뿔사슴 ×1, 깜빡개 ×2, 스프라이트 ×2, 사티로스 ×2, 드라이어드 ×1
- 결과 깃발: `zone_cleared:af_ring`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 돌 짐승 우리

`combat:amber_fields/af_basilisks` · `data/maps/amber_fields.json:1921`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 코카트리스 ×2, 바실리스크 ×2
- 결과 깃발: `zone_cleared:af_basilisks`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 타는 두렁

`combat:amber_fields/af_ember` · `data/maps/amber_fields.json:1922`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 불 정령 ×1
- 결과 깃발: `zone_cleared:af_ember`
- 시뮬레이션에서 실제로 싸움: 없음

### 호박 평원 — 떨어진 해 구덩이

`combat:amber_fields/crater` · `data/maps/amber_fields.json:1928`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)
- 내용: 적: 호박 망령 ×4, 재망토 정찰병 ×2 · 증원 2번
- 결과 깃발: `zone_cleared:crater`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### 호박 평원 — (이름 없는 구역 `field_wraiths_a`)

`combat:amber_fields/field_wraiths_a` · `data/maps/amber_fields.json:1931`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 호박 망령 ×2, 새참을 알리던 이 ×1
- 결과 깃발: `zone_cleared:field_wraiths_a`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 호박 평원 — (이름 없는 구역 `field_wraiths_b`)

`combat:amber_fields/field_wraiths_b` · `data/maps/amber_fields.json:1932`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 호박 망령 ×4, 와이번 ×1 · 증원 1번
- 결과 깃발: `zone_cleared:field_wraiths_b`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 호박 평원 — 꺼진 등불 길

`combat:amber_fields/lamps` · `data/maps/amber_fields.json:1933`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 늘어진 그림자 ×3, 등불 끄던 이 ×1 · 매복 있음 · 증원 2번
- 결과 깃발: `zone_cleared:lamps`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### 호박 평원 — 멈춘 축제 행렬

`combat:amber_fields/royal_road` · `data/maps/amber_fields.json:1935`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) / 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) / 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`) / 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`)
- 내용: 적: 황혼 물든 마법사 ×2, 사제 시종 ×1, 저녁의 집 수사 ×2, 재망토 복수조 ×6, 황혼 사냥개 ×6 · 매복 있음 · 증원 2번
- 결과 깃발: [`dead_rr_ashcloak_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_ashcloak_0), [`dead_rr_hound_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_hound_0), [`dead_rr_hound_late_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_hound_late_0), [`dead_rr_house_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_house_0), [`rr_ashcloak_done`](../10_World_State_and_Flags/flags_opqr.md#rr_ashcloak_done), [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done), [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done), [`spared_rr_ashcloak_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_ashcloak_0), [`spared_rr_hound_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_hound_0), [`spared_rr_hound_late_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_hound_late_0), [`spared_rr_house_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_house_0), `zone_cleared:royal_road`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk
- 뒤따르는 것: [`rr_ashcloak_done`](../10_World_State_and_Flags/flags_opqr.md#rr_ashcloak_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`)(막힘) 등 11곳; [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`)(막힘) 등 11곳; [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`)(막힘) 등 12곳

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 간장독 할머니을(를) 쓰러뜨린다 | `act1_refugees_saved` 그리고 `cr_done` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_denna`, 켜짐 `spared_denna` | [`dead_denna`](../10_World_State_and_Flags/flags_def.md#dead_denna) → 퀘스트 [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) | `data/maps/amber_fields.json:818` |
| 이름 있는 인물의 죽음 | 할다을(를) 쓰러뜨린다 | `act1_refugees_saved` 그리고 꺼짐(`bell_5`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_halda`, 켜짐 `spared_halda` | [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda) → 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2(막힘); 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3; [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`)(막힘); 이름의 책 `halda`<br>[`spared_halda`](../10_World_State_and_Flags/flags_stuv.md#spared_halda) → 이름의 책 `halda`(막힘) | `data/maps/amber_fields.json:838` |
| 이름 있는 인물의 죽음 | 치유사 오세을(를) 쓰러뜨린다 | `act1_refugees_saved` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ose`, 켜짐 `spared_ose` | [`dead_ose`](../10_World_State_and_Flags/flags_def.md#dead_ose) → 이름의 책 `ose`<br>[`spared_ose`](../10_World_State_and_Flags/flags_stuv.md#spared_ose) → 이름의 책 `ose`(막힘) | `data/maps/amber_fields.json:850` |
| 이름 있는 인물의 죽음 | 과부 이다을(를) 쓰러뜨린다 | `act1_refugees_saved` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ida`, 켜짐 `spared_ida` | [`dead_ida`](../10_World_State_and_Flags/flags_def.md#dead_ida) → 이름의 책 `ida`<br>[`spared_ida`](../10_World_State_and_Flags/flags_stuv.md#spared_ida) → 이름의 책 `ida`(막힘) | `data/maps/amber_fields.json:862` |
| 이름 있는 인물의 죽음 | 보르스 데일을(를) 쓰러뜨린다 | `act1_refugees_saved` 그리고 `torvan_captain_spared` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_bors`, 켜짐 `spared_bors` | [`dead_bors`](../10_World_State_and_Flags/flags_def.md#dead_bors) → 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md); 이름의 책 `bors`<br>[`spared_bors`](../10_World_State_and_Flags/flags_stuv.md#spared_bors) → 이름의 책 `bors`(막힘) | `data/maps/amber_fields.json:874` |
| 이름 있는 인물의 죽음 | 이웃 마타을(를) 쓰러뜨린다 | `met_rowena` 그리고 꺼짐(`per_in_camp`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_per_neighbor`, 켜짐 `spared_per_neighbor` | [`dead_per_neighbor`](../10_World_State_and_Flags/flags_def.md#dead_per_neighbor) → 이름의 책 `per_neighbor`<br>[`spared_per_neighbor`](../10_World_State_and_Flags/flags_stuv.md#spared_per_neighbor) → 이름의 책 `per_neighbor`(막힘) | `data/maps/amber_fields.json:906` |
| 이름 있는 인물의 죽음 | 오렐 수사을(를) 쓰러뜨린다 | `act1_refugees_given` 그리고 꺼짐(`dead_orel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_orel`, 켜짐 `spared_orel` | [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`inn_orel`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`); 이름의 책 `orel`<br>[`spared_orel`](../10_World_State_and_Flags/flags_stuv.md#spared_orel) → 이름의 책 `orel`(막힘) | `data/maps/amber_fields.json:917` |
| 이름 있는 인물의 죽음 | 마로크 엘스을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_marok`, 켜짐 `spared_marok` | [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3; 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2(막힘) 등 10곳<br>[`spared_marok`](../10_World_State_and_Flags/flags_stuv.md#spared_marok) → 이름의 책 `marok`(막힘) | `data/maps/amber_fields.json:948` |
| 이름 있는 인물의 죽음 | 로웨나 마르로우을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rowena`, 켜짐 `spared_rowena` | [`dead_rowena`](../10_World_State_and_Flags/flags_def.md#dead_rowena) → 이름의 책 `rowena`<br>[`spared_rowena`](../10_World_State_and_Flags/flags_stuv.md#spared_rowena) → 이름의 책 `rowena`(막힘) | `data/maps/amber_fields.json:1122` |
| 이름 있는 인물의 죽음 | 수금 수사 페넬을(를) 쓰러뜨린다 | `act1_odric_blackmailed` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_fenel`, 켜짐 `spared_fenel` | [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel) → 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`)(막힘); 이름의 책 `fenel`<br>[`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel) → 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1; 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`) 등 5곳 | `data/maps/amber_fields.json:1193` |
| 이름 있는 인물의 죽음 | 페란을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_feran`, 켜짐 `spared_feran` | [`dead_feran`](../10_World_State_and_Flags/flags_def.md#dead_feran) → 이름의 책 `feran`<br>[`spared_feran`](../10_World_State_and_Flags/flags_stuv.md#spared_feran) → 이름의 책 `feran`(막힘) | `data/maps/amber_fields.json:1261` |
| 이름 있는 인물의 죽음 | 치유사 유니을(를) 쓰러뜨린다 | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_yuni`, 켜짐 `spared_nh_yuni` | [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`)(막힘); 이름의 책 `nh_yuni`<br>[`spared_nh_yuni`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_yuni) → 이름의 책 `nh_yuni`(막힘) | `data/maps/amber_fields.json:1438` |
| 이름 있는 인물의 죽음 | 미오의 어머니을(를) 쓰러뜨린다 | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_mio_mother`, 켜짐 `spared_mio_mother` | [`dead_mio_mother`](../10_World_State_and_Flags/flags_def.md#dead_mio_mother) → 이름의 책 `mio_mother`<br>[`spared_mio_mother`](../10_World_State_and_Flags/flags_stuv.md#spared_mio_mother) → 이름의 책 `mio_mother`(막힘) | `data/maps/amber_fields.json:1451` |
| 이름 있는 인물의 죽음 | 미오을(를) 쓰러뜨린다 | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_mio`, 켜짐 `spared_mio` | [`dead_mio`](../10_World_State_and_Flags/flags_def.md#dead_mio) → 이름의 책 `mio`<br>[`spared_mio`](../10_World_State_and_Flags/flags_stuv.md#spared_mio) → 이름의 책 `mio`(막힘) | `data/maps/amber_fields.json:1463` |
| 이름 있는 인물의 죽음 | 황혼 물든 마법사을(를) 쓰러뜨린다 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rr_house_0`, 켜짐 `rr_house_done`, 켜짐 `spared_rr_house_0` | [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`)(막힘) 등 12곳 | `data/maps/amber_fields.json:1272` |
| 이름 있는 인물의 죽음 | 재망토 복수조을(를) 쓰러뜨린다 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rr_ashcloak_0`, 켜짐 `rr_ashcloak_done`, 켜짐 `spared_rr_ashcloak_0` | [`rr_ashcloak_done`](../10_World_State_and_Flags/flags_opqr.md#rr_ashcloak_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`)(막힘) 등 11곳 | `data/maps/amber_fields.json:1313` |
| 이름 있는 인물의 죽음 | 황혼 사냥개을(를) 쓰러뜨린다 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rr_hound_0`, 켜짐 `rr_hounds_done`, 켜짐 `spared_rr_hound_0` | [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`)(막힘) 등 11곳 | `data/maps/amber_fields.json:1375` |
| 이름 있는 인물의 죽음 | 황혼 사냥개을(를) 쓰러뜨린다 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rr_hound_late_0`, 켜짐 `rr_hounds_done`, 켜짐 `spared_rr_hound_late_0` | [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`)(막힘) 등 11곳 | `data/maps/amber_fields.json:1404` |

## 저녁의 집 본원

### 저녁의 집 본원 — 걸어온 두엄더미

`combat:house_of_evening/he_mound` · `data/maps/house_of_evening.json:274`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 보랏빛 균사 ×3, 썩은 덩굴무지 ×1
- 결과 깃발: `zone_cleared:he_mound`
- 시뮬레이션에서 실제로 싸움: 없음

### 저녁의 집 본원 — 기도가 틀린 순례자들

`combat:house_of_evening/he_pilgrims` · `data/maps/house_of_evening.json:275`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 첩자 ×1, 암살자 ×1
- 결과 깃발: `zone_cleared:he_pilgrims`
- 시뮬레이션에서 실제로 싸움: 없음

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 원장 세레이 담을(를) 쓰러뜨린다 | 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_serei`, 켜짐 `spared_serei` | [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2(막힘) 등 10곳<br>[`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) → 이름의 책 `serei`(막힘) | `data/maps/house_of_evening.json:23` |
| 이름 있는 인물의 죽음 | 원장 세레이 담을(를) 쓰러뜨린다 | `serei_went_down` 그리고 꺼짐(`dead_serei`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_serei`, 켜짐 `spared_serei` | [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2(막힘) 등 10곳<br>[`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) → 이름의 책 `serei`(막힘) | `data/maps/house_of_evening.json:34` |
| 적이 물러남 | 이렌 콜의 HP가 15% 이하가 되면 | 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`) | …여기까지예요. 원장님을… 부탁드려요. | 켜짐 `iren_fled_shelter` | — | `data/maps/house_of_evening.json:132` |

## 옛 천문관

### 옛 천문관 — 가시 박힌 바위

`combat:old_observatory/ob_manticores` · `data/maps/old_observatory.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 만티코어 ×2
- 결과 깃발: `zone_cleared:ob_manticores`
- 시뮬레이션에서 실제로 싸움: 없음

### 옛 천문관 — 조각상이 하나 많은 뜰

`combat:old_observatory/ob_gargoyles` · `data/maps/old_observatory.json:14`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 가고일 ×3 · 매복 있음
- 결과 깃발: `zone_cleared:ob_gargoyles`
- 시뮬레이션에서 실제로 싸움: 없음

### 옛 천문관 — 꿰맨 사람

`combat:old_observatory/ob_golem` · `data/maps/old_observatory.json:15`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 호문쿨루스 ×2, 살 골렘 ×1
- 결과 깃발: `zone_cleared:ob_golem`
- 시뮬레이션에서 실제로 싸움: 없음

### 옛 천문관 — 끊어졌다 이어지는 거미줄

`combat:old_observatory/ob_phase` · `data/maps/old_observatory.json:16`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 위상거미 ×3 · 매복 있음
- 결과 깃발: `zone_cleared:ob_phase`
- 시뮬레이션에서 실제로 싸움: 없음

### 옛 천문관 — 바람이 잠긴 자리

`combat:old_observatory/ob_wind` · `data/maps/old_observatory.json:17`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 공기 정령 ×1
- 결과 깃발: `zone_cleared:ob_wind`
- 시뮬레이션에서 실제로 싸움: 없음

### 옛 천문관 — 두고 간 연구실

`combat:old_observatory/ob_mage` · `data/maps/old_observatory.json:18`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 나는 칼 ×1, 움직이는 갑옷 ×1, 마법사 ×1
- 결과 깃발: `zone_cleared:ob_mage`
- 시뮬레이션에서 실제로 싸움: 없음

### 옛 천문관 — (이름 없는 구역 `stacks`)

`combat:old_observatory/stacks` · `data/maps/old_observatory.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 황혼 물든 마법사 ×3 · 증원 1번
- 결과 깃발: `zone_cleared:stacks`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### 옛 천문관 — (이름 없는 구역 `calc_room`)

`combat:old_observatory/calc_room` · `data/maps/old_observatory.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 부원장 오스렐 ×1, 황혼 물든 마법사 ×3 · 증원 1번
- 단계가 바뀌는 적: 부원장 오스렐
- 결과 깃발: [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel), [`spared_osrel`](../10_World_State_and_Flags/flags_stuv.md#spared_osrel), `zone_cleared:calc_room`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, solo, x_erase
- 뒤따르는 것: [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7(막힘); 대화 [osrel](../04_Dialogue_Database/osrel.md)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`)(막힘); 이름의 책 `osrel`; [`spared_osrel`](../10_World_State_and_Flags/flags_stuv.md#spared_osrel) → 이름의 책 `osrel`(막힘)

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 부원장 오스렐을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_osrel`, 켜짐 `spared_osrel` | [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7(막힘); 대화 [osrel](../04_Dialogue_Database/osrel.md)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [천문원장 오스렐](../03_NPC_Database/osrel.md)(`osrel_square`)(막힘); 이름의 책 `osrel`<br>[`spared_osrel`](../10_World_State_and_Flags/flags_stuv.md#spared_osrel) → 이름의 책 `osrel`(막힘) | `data/maps/old_observatory.json:11` |

## 고갯길

### 고갯길 — 등지느러미가 지나간 땅

`combat:high_pass/hp_bulette` · `data/maps/high_pass.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 땅상어 ×1
- 결과 깃발: `zone_cleared:hp_bulette`
- 시뮬레이션에서 실제로 싸움: 없음

### 고갯길 — 서리가 앞서 가는 길

`combat:high_pass/hp_wolves` · `data/maps/high_pass.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 겨울늑대 ×3
- 결과 깃발: `zone_cleared:hp_wolves`
- 시뮬레이션에서 실제로 싸움: 없음

### 고갯길 — 고갯길 골짜기

`combat:high_pass/hp_troll` · `data/maps/high_pass.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 트롤 ×1
- 결과 깃발: `zone_cleared:hp_troll`
- 시뮬레이션에서 실제로 싸움: 없음

### 고갯길 — 둥지 바위

`combat:high_pass/hp_nest` · `data/maps/high_pass.json:15`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 와이번 ×2
- 결과 깃발: `zone_cleared:hp_nest`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 우편지기 도린을(를) 쓰러뜨린다 | 꺼짐(`dead_hp_dorrin`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_hp_dorrin`, 켜짐 `spared_hp_dorrin` | [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin) → 퀘스트 [늦은 편지](../05_Quest_Database/sq_late_mail.md) | `data/maps/high_pass.json:31` |

## 일곱째 관문

### 일곱째 관문 — 덧창 닫힌 집터

`combat:seventh_gate/sg_vampires` · `data/maps/seventh_gate.json:774`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰박쥐 ×3, 흡혈귀 수하 ×1
- 결과 깃발: `zone_cleared:sg_vampires`
- 시뮬레이션에서 실제로 싸움: 없음

### 일곱째 관문 — 길을 잘못 가르치는 불빛

`combat:seventh_gate/sg_mummies` · `data/maps/seventh_gate.json:775`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 도깨비불 ×2, 미라 ×1
- 결과 깃발: `zone_cleared:sg_mummies`
- 시뮬레이션에서 실제로 싸움: 없음

### 일곱째 관문 — 주인 없는 짐

`combat:seventh_gate/sg_mimics` · `data/maps/seventh_gate.json:776`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 미믹 ×2 · 매복 있음
- 결과 깃발: `zone_cleared:sg_mimics`
- 시뮬레이션에서 실제로 싸움: 없음

### 일곱째 관문 — 마구간지기의 밤

`combat:seventh_gate/sg_stable` · `data/maps/seventh_gate.json:777`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 유령 ×1, 미노타우로스 해골 ×1, 해골 군마 ×2
- 결과 깃발: `zone_cleared:sg_stable`
- 시뮬레이션에서 실제로 싸움: 없음

### 일곱째 관문 — 발소리 없는 행렬

`combat:seventh_gate/sg_wraith` · `data/maps/seventh_gate.json:778`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 그림자 ×2, 망령 ×3, 악령 ×1
- 결과 깃발: `zone_cleared:sg_wraith`
- 시뮬레이션에서 실제로 싸움: 없음

### 일곱째 관문 — 일곱째 관문 광장

`combat:seventh_gate/square` · `data/maps/seventh_gate.json:780`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`seventh_anchor_cut`)
- 내용: 적: 호박 망령 ×4, 성문 밑에서 굶던 이 ×1 · 증원 2번
- 결과 깃발: `zone_cleared:square`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### 일곱째 관문 — (이름 없는 구역 `tower_stair`)

`combat:seventh_gate/tower_stair` · `data/maps/seventh_gate.json:244`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 늘어진 그림자 ×4 · 증원 2번
- 결과 깃발: `zone_cleared:tower_stair`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 카스 엘스을(를) 쓰러뜨린다 | 꺼짐(`seventh_anchor_cut`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_kas`, 켜짐 `knows_cut_hastens`, 켜짐 `seventh_anchor_cut`, 켜짐 `spared_kas` | [`dead_kas`](../10_World_State_and_Flags/flags_def.md#dead_kas) → 이름의 책 `kas`<br>[`knows_cut_hastens`](../10_World_State_and_Flags/flags_klmn.md#knows_cut_hastens) → 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md); 퀘스트 [일곱 닻](../05_Quest_Database/mq_seven_anchors.md)<br>[`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2; 대화 [gd_ruo](../04_Dialogue_Database/gd_ruo.md); 대화 [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) 등 78곳<br>[`spared_kas`](../10_World_State_and_Flags/flags_stuv.md#spared_kas) → 이름의 책 `kas`(막힘) | `data/maps/seventh_gate.json:429` |

## 올루네 사원

### 올루네 사원 — 머리 수를 세지 마라

`combat:olune_sanctum/os_hydra` · `data/maps/olune_sanctum.json:41`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 히드라 ×1
- 결과 깃발: `zone_cleared:os_hydra`
- 시뮬레이션에서 실제로 싸움: 없음

### 올루네 사원 — 아이를 세는 집

`combat:olune_sanctum/os_oni` · `data/maps/olune_sanctum.json:42`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 광전사 ×2, 오니 ×1
- 결과 깃발: `zone_cleared:os_oni`
- 시뮬레이션에서 실제로 싸움: 없음

### 올루네 사원 — 나무가 비켜서지 않는 숲

`combat:olune_sanctum/os_grove` · `data/maps/olune_sanctum.json:43`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 깨어난 나무 ×2, 나무지기 ×1
- 결과 깃발: `zone_cleared:os_grove`
- 시뮬레이션에서 실제로 싸움: 없음

### 올루네 사원 — 담 밖의 풀밭

`combat:olune_sanctum/os_chimera` · `data/maps/olune_sanctum.json:44`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 키메라 ×1
- 결과 깃발: `zone_cleared:os_chimera`
- 시뮬레이션에서 실제로 싸움: 없음

### 올루네 사원 — (이름 없는 구역 `cloister`)

`combat:olune_sanctum/cloister` · `data/maps/olune_sanctum.json:47`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`os_priests_rest`)
- 내용: 적: 일어선 사제 ×6 · 증원 2번
- 결과 깃발: `zone_cleared:cloister`
- 시뮬레이션에서 실제로 싸움: dead, fight, leave, solo, talk, x_erase

### 올루네 사원 — 종탑

`combat:olune_sanctum/bell_tower` · `data/maps/olune_sanctum.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 종 지기 ×1, 일어선 사제 ×3 · 증원 2번
- 단계가 바뀌는 적: 종 지기
- 결과 깃발: `zone_cleared:bell_tower`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 원장 세레이 담을(를) 쓰러뜨린다 | `serei_met_bruna` 그리고 꺼짐(`dead_serei`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_serei`, 켜짐 `spared_serei` | [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2(막힘) 등 10곳<br>[`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) → 이름의 책 `serei`(막힘) | `data/maps/olune_sanctum.json:69` |

## 호박 정원

### 호박 정원 — 호박 정원

`combat:amber_garden/garden` · `data/maps/amber_garden.json:188`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 (`garden_awake` 또는 `dead_keeper_first`) / (`garden_awake` 또는 `dead_keeper_grandson`) / (`garden_awake` 또는 `dead_keeper_lisea`) / (`garden_awake` 또는 `dead_keeper_second`) / (`garden_awake` 또는 `dead_keeper_teacher`) / (`garden_awake` 또는 `dead_keeper_third`)
- 내용: 적: 왕비의 석상 ×1, 첫째의 석상 ×1, 둘째의 석상 ×1, 셋째의 석상 ×1, 손자의 석상 ×1, 스승의 석상 ×1 · 구역을 빠져나가면 끝남
- 결과 깃발: [`dead_keeper_first`](../10_World_State_and_Flags/flags_def.md#dead_keeper_first), [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson), [`dead_keeper_lisea`](../10_World_State_and_Flags/flags_def.md#dead_keeper_lisea), [`dead_keeper_second`](../10_World_State_and_Flags/flags_def.md#dead_keeper_second), [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher), [`dead_keeper_third`](../10_World_State_and_Flags/flags_def.md#dead_keeper_third), [`spared_keeper_first`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_first), [`spared_keeper_grandson`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_grandson), [`spared_keeper_lisea`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_lisea), [`spared_keeper_second`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_second), [`spared_keeper_teacher`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_teacher), [`spared_keeper_third`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_third), `zone_cleared:garden`
- 꺼지는 깃발: `garden_awake`
- 시뮬레이션에서 실제로 싸움: dead, fight, x_erase
- 뒤따르는 것: [`dead_keeper_first`](../10_World_State_and_Flags/flags_def.md#dead_keeper_first) → [호박 정원](../02_World_and_Maps/amber_garden.md)의 [첫째의 석상](../03_NPC_Database/keeper_first.md)(`keeper_first`); [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_first`(막힘); [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson) → [호박 정원](../02_World_and_Maps/amber_garden.md)의 [손자의 석상](../03_NPC_Database/keeper_grandson.md)(`keeper_grandson`); [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_grandson`(막힘); [`dead_keeper_lisea`](../10_World_State_and_Flags/flags_def.md#dead_keeper_lisea) → [호박 정원](../02_World_and_Maps/amber_garden.md)의 [왕비의 석상](../03_NPC_Database/keeper_lisea.md)(`keeper_lisea`); [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_lisea`(막힘); [`dead_keeper_second`](../10_World_State_and_Flags/flags_def.md#dead_keeper_second) → [호박 정원](../02_World_and_Maps/amber_garden.md)의 [둘째의 석상](../03_NPC_Database/keeper_second.md)(`keeper_second`); [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_second`(막힘); [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher) → [호박 정원](../02_World_and_Maps/amber_garden.md)의 [스승의 석상](../03_NPC_Database/keeper_teacher.md)(`keeper_teacher`); [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_teacher`(막힘); [`dead_keeper_third`](../10_World_State_and_Flags/flags_def.md#dead_keeper_third) → [호박 정원](../02_World_and_Maps/amber_garden.md)의 [셋째의 석상](../03_NPC_Database/keeper_third.md)(`keeper_third`); [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_third`(막힘)

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 왕비의 석상을(를) 쓰러뜨린다 | (`garden_awake` 또는 `dead_keeper_lisea`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_keeper_lisea`, 켜짐 `spared_keeper_lisea` | [`dead_keeper_lisea`](../10_World_State_and_Flags/flags_def.md#dead_keeper_lisea) → [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_lisea`(막힘) | `data/maps/amber_garden.json:203` |
| 이름 있는 인물의 죽음 | 첫째의 석상을(를) 쓰러뜨린다 | (`garden_awake` 또는 `dead_keeper_first`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_keeper_first`, 켜짐 `spared_keeper_first` | [`dead_keeper_first`](../10_World_State_and_Flags/flags_def.md#dead_keeper_first) → [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_first`(막힘) | `data/maps/amber_garden.json:229` |
| 이름 있는 인물의 죽음 | 둘째의 석상을(를) 쓰러뜨린다 | (`garden_awake` 또는 `dead_keeper_second`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_keeper_second`, 켜짐 `spared_keeper_second` | [`dead_keeper_second`](../10_World_State_and_Flags/flags_def.md#dead_keeper_second) → [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_second`(막힘) | `data/maps/amber_garden.json:255` |
| 이름 있는 인물의 죽음 | 셋째의 석상을(를) 쓰러뜨린다 | (`garden_awake` 또는 `dead_keeper_third`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_keeper_third`, 켜짐 `spared_keeper_third` | [`dead_keeper_third`](../10_World_State_and_Flags/flags_def.md#dead_keeper_third) → [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_third`(막힘) | `data/maps/amber_garden.json:281` |
| 이름 있는 인물의 죽음 | 손자의 석상을(를) 쓰러뜨린다 | (`garden_awake` 또는 `dead_keeper_grandson`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_keeper_grandson`, 켜짐 `spared_keeper_grandson` | [`dead_keeper_grandson`](../10_World_State_and_Flags/flags_def.md#dead_keeper_grandson) → [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_grandson`(막힘) | `data/maps/amber_garden.json:307` |
| 이름 있는 인물의 죽음 | 스승의 석상을(를) 쓰러뜨린다 | (`garden_awake` 또는 `dead_keeper_teacher`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_keeper_teacher`, 켜짐 `spared_keeper_teacher` | [`dead_keeper_teacher`](../10_World_State_and_Flags/flags_def.md#dead_keeper_teacher) → [호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_teacher`(막힘) | `data/maps/amber_garden.json:333` |

## 왕도 칼레단

### 왕도 칼레단 — 집 지키는 흙 사람

`combat:calledan/ca_clay` · `data/maps/calledan.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 움직이는 갑옷 ×3, 진흙 골렘 ×1
- 결과 깃발: `zone_cleared:ca_clay`
- 시뮬레이션에서 실제로 싸움: 없음

### 왕도 칼레단 — 꺼지지 않는 대장간

`combat:calledan/ca_forge` · `data/maps/calledan.json:14`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 용암 메피트 ×2, 마그민 ×2, 아제르 파수병 ×2, 샐러맨더 ×1
- 결과 깃발: `zone_cleared:ca_forge`
- 시뮬레이션에서 실제로 싸움: 없음

### 왕도 칼레단 — 명령을 못 들은 부대

`combat:calledan/ca_knights` · `data/maps/calledan.json:15`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 경비병 ×3, 기사 ×2, 경비대장 ×1
- 결과 깃발: `zone_cleared:ca_knights`
- 시뮬레이션에서 실제로 싸움: 없음

### 왕도 칼레단 — 등 꺼진 뒷마당

`combat:calledan/ca_devil` · `data/maps/calledan.json:16`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 뿔 악마 ×1
- 결과 깃발: `zone_cleared:ca_devil`
- 시뮬레이션에서 실제로 싸움: 없음

### 왕도 칼레단 — 축제 거리

`combat:calledan/festival_street` · `data/maps/calledan.json:18`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 호박 망령 ×5, 축제 종지기 ×1
- 결과 깃발: `zone_cleared:festival_street`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### 왕도 칼레단 — 축제 광장

`combat:calledan/square` · `data/maps/calledan.json:20`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` / `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` / `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`) / `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`)
- 내용: 적: 재망토 기사 ×4, 원장 세레이 담 ×1, 저녁의 집 수사 ×2, 황혼 물든 마법사 ×3 · 증원 3번 · 구역을 빠져나가면 끝남 · 조건이 맞으면 아군 참전
- 단계가 바뀌는 적: 원장 세레이 담
- 결과 깃발: [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei), [`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei), [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed)
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, leave, solo, talk
- 뒤따르는 것: [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2(막힘) 등 11곳; [`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) → 이름의 책 `serei`(막힘); [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_0`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_1`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_2`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0)(`block_knight_3`)(막힘) 등 14곳

### 왕도 칼레단 — 천문원 구역

`combat:calledan/observatory_quarter` · `data/maps/calledan.json:21`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`observatory_calmed`)
- 내용: 적: 황혼 물든 마법사 ×5 · 증원 2번
- 결과 깃발: `zone_cleared:observatory_quarter`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 왕도 칼레단 — 서쪽 망루

`combat:calledan/west_tower` · `data/maps/calledan.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 깊은 그림자 ×5 · 증원 1번
- 결과 깃발: `zone_cleared:west_tower`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

### 왕도 칼레단 — 칼레단 하수로

`combat:calledan/sewer` · `data/maps/calledan.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 거대 거미 ×4, 깊은 그림자 ×3 · 증원 1번
- 결과 깃발: `zone_cleared:sewer`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 마로크 엘스을(를) 쓰러뜨린다 | `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_marok`, 켜짐 `spared_marok` | [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 1(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 2(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 3; 대화 [camp_sayra_act3/greet](../04_Dialogue_Database/camp_sayra_act3.md#node-greet) 선택지 2(막힘) 등 9곳<br>[`spared_marok`](../10_World_State_and_Flags/flags_stuv.md#spared_marok) → 이름의 책 `marok`(막힘) | `data/maps/calledan.json:67` |
| 이름 있는 인물의 죽음 | 원장 세레이 담을(를) 쓰러뜨린다 | (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_serei`, 켜짐 `spared_serei` | [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2(막힘) 등 10곳<br>[`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) → 이름의 책 `serei`(막힘) | `data/maps/calledan.json:111` |
| 이름 있는 인물의 죽음 | 부원장 오스렐을(를) 쓰러뜨린다 | 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_osrel`, 켜짐 `spared_osrel` | [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 7(막힘); 대화 [osrel](../04_Dialogue_Database/osrel.md)(막힘); 이름의 책 `osrel`<br>[`spared_osrel`](../10_World_State_and_Flags/flags_stuv.md#spared_osrel) → 이름의 책 `osrel`(막힘) | `data/maps/calledan.json:144` |
| 이름 있는 인물의 죽음 | 점등인 카일렌 모르을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lamplighter`, 켜짐 `gate_open`, 켜짐 `spared_lamplighter` | [`dead_lamplighter`](../10_World_State_and_Flags/flags_def.md#dead_lamplighter) → 이름의 책 `lamplighter`; 코드 `brand`<br>[`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) → 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)(막힘); 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_0`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md)(`gate_shade_1`)(막힘) 등 9곳<br>[`spared_lamplighter`](../10_World_State_and_Flags/flags_stuv.md#spared_lamplighter) → 이름의 책 `lamplighter`(막힘) | `data/maps/calledan.json:305` |
| 이름 있는 인물의 죽음 | 오드릭 바르탄을(를) 쓰러뜨린다 | 꺼짐(`dead_odric`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_odric`, 켜짐 `spared_odric` | [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) → 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md); 이름의 책 `odric`<br>[`spared_odric`](../10_World_State_and_Flags/flags_stuv.md#spared_odric) → 이름의 책 `odric`(막힘) | `data/maps/calledan.json:321` |
| 이름 있는 인물의 죽음 | 다리야을(를) 쓰러뜨린다 | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_dariya`, 켜짐 `spared_dariya` | [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square`(막힘) 등 8곳<br>[`spared_dariya`](../10_World_State_and_Flags/flags_stuv.md#spared_dariya) → 이름의 책 `dariya`(막힘) | `data/maps/calledan.json:434` |
| 이름 있는 인물의 죽음 | 다리야을(를) 쓰러뜨린다 | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_dariya`, 켜짐 `spared_dariya` | [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square`(막힘) 등 8곳<br>[`spared_dariya`](../10_World_State_and_Flags/flags_stuv.md#spared_dariya) → 이름의 책 `dariya`(막힘) | `data/maps/calledan.json:458` |
| 이름 있는 인물의 죽음 | 재망토 하벨을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_havel`, 켜짐 `spared_lg_havel` | [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`)(막힘); 이름의 책 `lg_havel`<br>[`spared_lg_havel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_havel) → 이름의 책 `lg_havel`(막힘) | `data/maps/calledan.json:484` |
| 이름 있는 인물의 죽음 | 노래꾼 시에나을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_free_siena` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_siena`, 켜짐 `spared_lg_siena` | [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`)(막힘); 이름의 책 `lg_siena`<br>[`spared_lg_siena`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_siena) → 이름의 책 `lg_siena`(막힘) | `data/maps/calledan.json:497` |
| 이름 있는 인물의 죽음 | 심부름꾼 미로을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_free_miro` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_miro`, 켜짐 `spared_lg_miro` | [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`)(막힘); 이름의 책 `lg_miro`<br>[`spared_lg_miro`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_miro) → 이름의 책 `lg_miro`(막힘) | `data/maps/calledan.json:510` |
| 이름 있는 인물의 죽음 | 서기 도르나을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_free_dorna` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_dorna`, 켜짐 `spared_lg_dorna` | [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`)(막힘); 이름의 책 `lg_dorna`<br>[`spared_lg_dorna`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_dorna) → 이름의 책 `lg_dorna`(막힘) | `data/maps/calledan.json:523` |
| 이름 있는 인물의 죽음 | 등지기 베라을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_vera`, 켜짐 `spared_lg_vera` | [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`)(막힘); 이름의 책 `lg_vera`<br>[`spared_lg_vera`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_vera) → 이름의 책 `lg_vera`(막힘) | `data/maps/calledan.json:536` |
| 이름 있는 인물의 죽음 | 빵장수 파벨을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_pavel`, 켜짐 `spared_lg_pavel` | [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`)(막힘); 이름의 책 `lg_pavel`<br>[`spared_lg_pavel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_pavel) → 이름의 책 `lg_pavel`(막힘) | `data/maps/calledan.json:549` |
| 이름 있는 인물의 죽음 | 판사 로엔 하스트을(를) 쓰러뜨린다 | `lg_home` 그리고 `lg_judge_free` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_roen`, 켜짐 `spared_lg_roen` | [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`)(막힘); 이름의 책 `lg_roen`<br>[`spared_lg_roen`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_roen) → 이름의 책 `lg_roen`(막힘) | `data/maps/calledan.json:562` |
| 이름 있는 인물의 죽음 | 루카을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_fence_ruka`, 켜짐 `dead_ruka`, 켜짐 `spared_fence_ruka` | [`dead_fence_ruka`](../10_World_State_and_Flags/flags_def.md#dead_fence_ruka) → 이름의 책 `fence_ruka`<br>[`spared_fence_ruka`](../10_World_State_and_Flags/flags_stuv.md#spared_fence_ruka) → 이름의 책 `fence_ruka`(막힘) | `data/maps/calledan.json:575` |
| 이름 있는 인물의 죽음 | 할다을(를) 쓰러뜨린다 | `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_halda`, 켜짐 `spared_halda` | [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda) → 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2(막힘); 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3; 이름의 책 `halda`<br>[`spared_halda`](../10_World_State_and_Flags/flags_stuv.md#spared_halda) → 이름의 책 `halda`(막힘) | `data/maps/calledan.json:588` |
| 이름 있는 인물의 죽음 | 수금 수사 페넬을(를) 쓰러뜨린다 | (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_fenel`, 켜짐 `spared_fenel` | [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel) → 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`)(막힘); 이름의 책 `fenel`<br>[`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel) → 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1; 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_vault`); 이름의 책 `fenel`(막힘) | `data/maps/calledan.json:600` |
| 이름 있는 인물의 죽음 | 베 짜는 레나을(를) 쓰러뜨린다 | `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_renna`, 켜짐 `spared_renna` | [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna) → 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2; 에필로그 `byroads/renna_voice`(막힘); 이름의 책 `renna`<br>[`spared_renna`](../10_World_State_and_Flags/flags_stuv.md#spared_renna) → 이름의 책 `renna`(막힘) | `data/maps/calledan.json:612` |
| 이름 있는 인물의 죽음 | 눈먼 셀마을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_selma`, 켜짐 `spared_selma` | [`dead_selma`](../10_World_State_and_Flags/flags_def.md#dead_selma) → 퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) | `data/maps/calledan.json:11` |
| 이름 있는 인물의 죽음 | 할다을(를) 쓰러뜨린다 | `act1_refugees_saved` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_halda`, 켜짐 `spared_halda` | [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda) → 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2(막힘); 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 3; [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [할다](../03_NPC_Database/halda.md)(`halda`)(막힘); 이름의 책 `halda`<br>[`spared_halda`](../10_World_State_and_Flags/flags_stuv.md#spared_halda) → 이름의 책 `halda`(막힘) | `data/maps/calledan.json:11` |
| 이름 있는 인물의 죽음 | 오렐 수사을(를) 쓰러뜨린다 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_orel`, 켜짐 `spared_orel` | [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [오렐 수사](../03_NPC_Database/orel.md)(`orel`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md)(`inn_keeper_other`); 이름의 책 `orel`<br>[`spared_orel`](../10_World_State_and_Flags/flags_stuv.md#spared_orel) → 이름의 책 `orel`(막힘) | `data/maps/calledan.json:11` |
| 이름 있는 인물의 죽음 | 테반 루크을(를) 쓰러뜨린다 | 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_teven`, 켜짐 `spared_teven` | [`dead_teven`](../10_World_State_and_Flags/flags_def.md#dead_teven) → 퀘스트 [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md); 종 `bell_4`(막힘); 이름의 책 `teven`<br>[`spared_teven`](../10_World_State_and_Flags/flags_stuv.md#spared_teven) → 이름의 책 `teven`(막힘) | `data/maps/calledan.json:11` |
| 이름 있는 인물의 죽음 | 원장 세레이 담을(를) 쓰러뜨린다 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_serei`, 켜짐 `spared_serei` | [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) → 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4(막힘); 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1; 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2(막힘) 등 10곳<br>[`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) → 이름의 책 `serei`(막힘) | `data/maps/calledan.json:213` |

## 해시계탑

### 해시계탑 — (이름 없는 구역 `hall`)

`combat:gnomon/hall` · `data/maps/gnomon.json:110`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 호박 망령 ×8 · 증원 2번
- 결과 깃발: `zone_cleared:hall`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 해시계탑 — (이름 없는 구역 `gallery`)

`combat:gnomon/gallery` · `data/maps/gnomon.json:304`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`kings_order`)
- 내용: 적: 궁정 마법사 ×6, 왕의 시종 골렘 ×2 · 증원 1번
- 단계가 바뀌는 적: 왕의 시종 골렘
- 결과 깃발: `zone_cleared:gallery`
- 시뮬레이션에서 실제로 싸움: alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk

### 해시계탑 — (이름 없는 구역 `gnomon_top`)

`combat:gnomon/gnomon_top` · `data/maps/gnomon.json:908`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `iren_fought_last` / `sayra_fought_last`
- 내용: 적: 이렌 콜 ×2, 사이라 벨 ×2 · 증원 2번
- 단계가 바뀌는 적: 사이라 벨, 이렌 콜
- 결과 깃발: [`dead_iren`](../10_World_State_and_Flags/flags_def.md#dead_iren), [`dead_sayra`](../10_World_State_and_Flags/flags_def.md#dead_sayra), [`spared_iren`](../10_World_State_and_Flags/flags_stuv.md#spared_iren), [`spared_sayra`](../10_World_State_and_Flags/flags_stuv.md#spared_sayra)
- 시뮬레이션에서 실제로 싸움: dead, fight, leave, min_fight, side_fight

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 저녁의 대사제 브루나을(를) 쓰러뜨린다 | `bruna_voice_embraced` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_bruna_foe`, 켜짐 `spared_bruna_foe` | [`dead_bruna_foe`](../10_World_State_and_Flags/flags_def.md#dead_bruna_foe) → 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md); 이름의 책 `bruna_foe`<br>[`spared_bruna_foe`](../10_World_State_and_Flags/flags_stuv.md#spared_bruna_foe) → 이름의 책 `bruna_foe`(막힘) | `data/maps/gnomon.json:639` |
| 이름 있는 인물의 죽음 | 마렌을(를) 쓰러뜨린다 | 꺼짐(`maren_freed`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_maren`, 켜짐 `spared_maren` | [`dead_maren`](../10_World_State_and_Flags/flags_def.md#dead_maren) → 이름의 책 `maren`<br>[`spared_maren`](../10_World_State_and_Flags/flags_stuv.md#spared_maren) → 이름의 책 `maren`(막힘) | `data/maps/gnomon.json:861` |
| 이름 있는 인물의 죽음 | 베스페론을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `act3_vesperon_fell`, 켜짐 `dead_vesperon`, 켜짐 `spared_vesperon` | [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) → 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md); 대화 [iren_last](../04_Dialogue_Database/iren_last.md); 대화 [last_bell](../04_Dialogue_Database/last_bell.md); 대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 1 등 12곳<br>[`dead_vesperon`](../10_World_State_and_Flags/flags_def.md#dead_vesperon) → 이름의 책 `vesperon`<br>[`spared_vesperon`](../10_World_State_and_Flags/flags_stuv.md#spared_vesperon) → 이름의 책 `vesperon`(막힘) | `data/maps/gnomon.json:1245` |
| 이름 있는 인물의 죽음 | 이렌 콜을(를) 쓰러뜨린다 | `iren_fought_last` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_iren`, 켜짐 `spared_iren` | — | `data/maps/gnomon.json:1256` |
| 이름 있는 인물의 죽음 | 사이라 벨을(를) 쓰러뜨린다 | `sayra_fought_last` | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_sayra`, 켜짐 `spared_sayra` | — | `data/maps/gnomon.json:1257` |

## 종골

### 종골 — 약초 할멈의 물가

`combat:drowned_bells/db_hag` · `data/maps/drowned_bells.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 악어 ×2, 녹색 마귀할멈 ×1
- 결과 깃발: `zone_cleared:db_hag`
- 시뮬레이션에서 실제로 싸움: 없음

### 종골 — 울음 많은 갈대밭

`combat:drowned_bells/db_toads` · `data/maps/drowned_bells.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰독사 ×2, 왕두꺼비 ×2
- 결과 깃발: `zone_cleared:db_toads`
- 시뮬레이션에서 실제로 싸움: 없음

### 종골 — 물 위의 종루

`combat:drowned_bells/belfry` · `data/maps/drowned_bells.json:626`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `db_tower_rung` 그리고 꺼짐(`db_tower_held`)
- 내용: 적: 물에 묻힌 사람 ×3 · 증원 2번 · 4라운드 버티면 끝남
- 결과 깃발: [`db_tower_held`](../10_World_State_and_Flags/flags_def.md#db_tower_held), `zone_cleared:belfry`
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`db_tower_held`](../10_World_State_and_Flags/flags_def.md#db_tower_held) → [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_0`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_1`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`tower_drowned_2`)(막힘); 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md)

### 종골 — 물에 묻은 마을

`combat:drowned_bells/lower_town` · `data/maps/drowned_bells.json:19`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `db_lower_dry`
- 내용: 적: 물에 묻힌 사람 ×4, 종 울리는 망자 ×1 · 증원 2번
- 결과 깃발: `zone_cleared:lower_town`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 종골 — 종 구덩이

`combat:drowned_bells/bell_pit` · `data/maps/drowned_bells.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`db_hagen_done`)
- 내용: 적: 물에 묻힌 종장이 하겐 ×1, 물에 묻힌 사람 ×2, 종 울리는 망자 ×1
- 단계가 바뀌는 적: 물에 묻힌 종장이 하겐
- 결과 깃발: [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done), [`dead_hagen_rote`](../10_World_State_and_Flags/flags_def.md#dead_hagen_rote), [`spared_hagen_rote`](../10_World_State_and_Flags/flags_stuv.md#spared_hagen_rote), `zone_cleared:bell_pit`
- 시뮬레이션에서 실제로 싸움: side_fight
- 뒤따르는 것: [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) → 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md)(막힘); 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md)(막힘); 대화 [db_oda](../04_Dialogue_Database/db_oda.md); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`)(막힘) 등 12곳; [`dead_hagen_rote`](../10_World_State_and_Flags/flags_def.md#dead_hagen_rote) → 이름의 책 `hagen_rote`; [`spared_hagen_rote`](../10_World_State_and_Flags/flags_stuv.md#spared_hagen_rote) → 이름의 책 `hagen_rote`(막힘)

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 종지기 그렌을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gren`, 켜짐 `spared_gren` | [`dead_gren`](../10_World_State_and_Flags/flags_def.md#dead_gren) → 퀘스트 [조용한 종](../05_Quest_Database/sq_quiet_bells.md) | `data/maps/drowned_bells.json:30` |
| 이름 있는 인물의 죽음 | 촌장 오다 벨름을(를) 쓰러뜨린다 | 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_oda_belm`, 켜짐 `spared_oda_belm` | [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm) → 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md); 이름의 책 `oda_belm`<br>[`spared_oda_belm`](../10_World_State_and_Flags/flags_stuv.md#spared_oda_belm) → 이름의 책 `oda_belm`(막힘) | `data/maps/drowned_bells.json:49` |
| 이름 있는 인물의 죽음 | 베 짜는 레나을(를) 쓰러뜨린다 | 꺼짐(`db_bell_sold`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_renna`, 켜짐 `spared_renna` | [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna) → 대화 [db_pim/greet](../04_Dialogue_Database/db_pim.md#node-greet) 선택지 2; [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`)(막힘); 에필로그 `byroads/renna_voice`(막힘); 이름의 책 `renna`<br>[`spared_renna`](../10_World_State_and_Flags/flags_stuv.md#spared_renna) → 이름의 책 `renna`(막힘) | `data/maps/drowned_bells.json:62` |
| 이름 있는 인물의 죽음 | 뱃사공 핌을(를) 쓰러뜨린다 | 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_pim`, 켜짐 `spared_pim` | [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) → [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`)(막힘); 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) 등 5곳<br>[`spared_pim`](../10_World_State_and_Flags/flags_stuv.md#spared_pim) → 이름의 책 `pim`(막힘) | `data/maps/drowned_bells.json:76` |
| 이름 있는 인물의 죽음 | 뱃사공 핌을(를) 쓰러뜨린다 | `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_pim`, 켜짐 `spared_pim` | [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) → [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`)(막힘); 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) 등 5곳<br>[`spared_pim`](../10_World_State_and_Flags/flags_stuv.md#spared_pim) → 이름의 책 `pim`(막힘) | `data/maps/drowned_bells.json:89` |
| 이름 있는 인물의 죽음 | 뱃사공 핌을(를) 쓰러뜨린다 | (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_pim`, 켜짐 `spared_pim` | [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) → [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_runner`)(막힘); 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) 등 5곳<br>[`spared_pim`](../10_World_State_and_Flags/flags_stuv.md#spared_pim) → 이름의 책 `pim`(막힘) | `data/maps/drowned_bells.json:102` |
| 이름 있는 인물의 죽음 | 인양꾼 라스코 둔을(를) 쓰러뜨린다 | 꺼짐(`dead_lasko_dunn`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `db_handle`, 켜짐 `db_lasko_dead`, 켜짐 `dead_lasko_dunn`, 켜짐 `spared_lasko_dunn` | [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle) → 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md); [종골](../02_World_and_Maps/drowned_bells.md) 살펴보기 인양꾼 두목의 궤짝 `lasko_locker`(막힘); [종골](../02_World_and_Maps/drowned_bells.md) 물체·장치 `sluice_winch`; 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) 등 5곳<br>[`db_lasko_dead`](../10_World_State_and_Flags/flags_def.md#db_lasko_dead) → 퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md)<br>[`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn) → 이름의 책 `lasko_dunn`<br>[`spared_lasko_dunn`](../10_World_State_and_Flags/flags_stuv.md#spared_lasko_dunn) → 이름의 책 `lasko_dunn`(막힘) | `data/maps/drowned_bells.json:139` |
| 이름 있는 인물의 죽음 | 물에 묻힌 종장이 하겐을(를) 쓰러뜨린다 | 꺼짐(`db_hagen_done`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `db_hagen_done`, 켜짐 `dead_hagen_rote`, 켜짐 `spared_hagen_rote` | [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) → 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md)(막힘); 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md)(막힘); 대화 [db_oda](../04_Dialogue_Database/db_oda.md); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`)(막힘) 등 11곳<br>[`dead_hagen_rote`](../10_World_State_and_Flags/flags_def.md#dead_hagen_rote) → 이름의 책 `hagen_rote`<br>[`spared_hagen_rote`](../10_World_State_and_Flags/flags_stuv.md#spared_hagen_rote) → 이름의 책 `hagen_rote`(막힘) | `data/maps/drowned_bells.json:162` |

## 한낮 수도원

### 한낮 수도원 — 해바라기하는 짐승들

`combat:noonhold/nh_lions` · `data/maps/noonhold.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 사자 ×3
- 결과 깃발: `zone_cleared:nh_lions`
- 시뮬레이션에서 실제로 싸움: 없음

### 한낮 수도원 — 녹가루 쌓인 비탈

`combat:noonhold/nh_scorpion` · `data/maps/noonhold.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 큰도마뱀 ×2, 녹먹이 ×1, 큰전갈 ×1
- 결과 깃발: `zone_cleared:nh_scorpion`
- 시뮬레이션에서 실제로 싸움: 없음

### 한낮 수도원 — 마른 폭포 협곡

`combat:noonhold/dry_gorge` · `data/maps/noonhold.json:17`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 재가 된 순례자 ×2, 재가 되라고 말하던 이 ×1 · 증원 1번
- 결과 깃발: `zone_cleared:dry_gorge`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 한낮 수도원 — 재 창고

`combat:noonhold/ash_cellar` · `data/maps/noonhold.json:190`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 재가 된 순례자 ×12
- 결과 깃발: `zone_cleared:ash_cellar`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 한낮 수도원 — 와이번 둥지

`combat:noonhold/wyvern_nest` · `data/maps/noonhold.json:20`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`)
- 내용: 적: 벼랑의 푸른 어미 ×1
- 단계가 바뀌는 적: 벼랑의 푸른 어미
- 결과 깃발: [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain), `zone_cleared:wyvern_nest`
- 시뮬레이션에서 실제로 싸움: 없음
- 뒤따르는 것: [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) → 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md); 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake`(막힘); 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) 등 6곳

### 한낮 수도원 — 미끼 터

`combat:noonhold/bait_shelf` · `data/maps/noonhold.json:19`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`)
- 내용: 적: 벼랑의 푸른 어미 ×1
- 단계가 바뀌는 적: 벼랑의 푸른 어미
- 결과 깃발: [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain)
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) → 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md); 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake`(막힘); 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) 등 6곳

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 헤스타 하른을(를) 쓰러뜨린다 | 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_hesta_harn`, 켜짐 `spared_hesta_harn` | [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn) → 퀘스트 [사라진 순례자](../05_Quest_Database/sq_pilgrims.md); 이름의 책 `hesta_harn`<br>[`spared_hesta_harn`](../10_World_State_and_Flags/flags_stuv.md#spared_hesta_harn) → 이름의 책 `hesta_harn`(막힘) | `data/maps/noonhold.json:35` |
| 이름 있는 인물의 죽음 | 사냥꾼 게르트을(를) 쓰러뜨린다 | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_gert`, 켜짐 `spared_nh_gert` | [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert_back`)(막힘); 이름의 책 `nh_gert`<br>[`spared_nh_gert`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_gert) → 이름의 책 `nh_gert`(막힘) | `data/maps/noonhold.json:36` |
| 이름 있는 인물의 죽음 | 사냥꾼 게르트을(를) 쓰러뜨린다 | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_gert`, 켜짐 `spared_nh_gert` | [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [사냥꾼 게르트](../03_NPC_Database/nh_gert.md)(`gert`)(막힘); 이름의 책 `nh_gert`<br>[`spared_nh_gert`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_gert) → 이름의 책 `nh_gert`(막힘) | `data/maps/noonhold.json:37` |
| 이름 있는 인물의 죽음 | 처마지기 노나을(를) 쓰러뜨린다 | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_nona`, 켜짐 `spared_nh_nona` | [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona) → 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 2; 대화 [nh_yuni/eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) 선택지 2; [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona_back`)(막힘); 이름의 책 `nh_nona`<br>[`spared_nh_nona`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_nona) → 이름의 책 `nh_nona`(막힘) | `data/maps/noonhold.json:38` |
| 이름 있는 인물의 죽음 | 처마지기 노나을(를) 쓰러뜨린다 | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_nona`, 켜짐 `spared_nh_nona` | [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona) → 대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 2; 대화 [nh_yuni/eaves2](../04_Dialogue_Database/nh_yuni.md#node-eaves2) 선택지 2; [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [처마지기 노나](../03_NPC_Database/nh_nona.md)(`nona`)(막힘); 이름의 책 `nh_nona`<br>[`spared_nh_nona`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_nona) → 이름의 책 `nh_nona`(막힘) | `data/maps/noonhold.json:39` |
| 이름 있는 인물의 죽음 | 욜 하른을(를) 쓰러뜨린다 | `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_yol_harn`, 켜짐 `spared_yol_harn` | [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_cell`)(막힘); 이름의 책 `yol_harn`<br>[`spared_yol_harn`](../10_World_State_and_Flags/flags_stuv.md#spared_yol_harn) → 이름의 책 `yol_harn`(막힘) | `data/maps/noonhold.json:40` |
| 이름 있는 인물의 죽음 | 견습 수사 유니을(를) 쓰러뜨린다 | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_yuni`, 켜짐 `spared_nh_yuni` | [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_cell`)(막힘); 이름의 책 `nh_yuni`<br>[`spared_nh_yuni`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_yuni) → 이름의 책 `nh_yuni`(막힘) | `data/maps/noonhold.json:41` |
| 이름 있는 인물의 죽음 | 견습 수사 유니을(를) 쓰러뜨린다 | 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nh_yuni`, 켜짐 `spared_nh_yuni` | [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_mill`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [치유사 유니](../03_NPC_Database/nh_yuni.md)(`yuni_eaves`)(막힘); 이름의 책 `nh_yuni`<br>[`spared_nh_yuni`](../10_World_State_and_Flags/flags_stuv.md#spared_nh_yuni) → 이름의 책 `nh_yuni`(막힘) | `data/maps/noonhold.json:42` |
| 이름 있는 인물의 죽음 | 욜 하른을(를) 쓰러뜨린다 | 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_yol_harn`, 켜짐 `spared_yol_harn` | [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [욜 하른](../03_NPC_Database/yol_harn.md)(`yol_eaves`)(막힘); 이름의 책 `yol_harn`<br>[`spared_yol_harn`](../10_World_State_and_Flags/flags_stuv.md#spared_yol_harn) → 이름의 책 `yol_harn`(막힘) | `data/maps/noonhold.json:43` |
| 이름 있는 인물의 죽음 | 옛 원장 에드빈을(를) 쓰러뜨린다 | 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_edwin_sorel`, 켜짐 `spared_edwin_sorel` | [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror`; 이름의 책 `edwin_sorel`<br>[`spared_edwin_sorel`](../10_World_State_and_Flags/flags_stuv.md#spared_edwin_sorel) → 이름의 책 `edwin_sorel`(막힘) | `data/maps/noonhold.json:44` |
| 이름 있는 인물의 죽음 | 옛 원장 에드빈을(를) 쓰러뜨린다 | `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_edwin_sorel`, 켜짐 `spared_edwin_sorel` | [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_court`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror`; 이름의 책 `edwin_sorel`<br>[`spared_edwin_sorel`](../10_World_State_and_Flags/flags_stuv.md#spared_edwin_sorel) → 이름의 책 `edwin_sorel`(막힘) | `data/maps/noonhold.json:45` |
| 이름 있는 인물의 죽음 | 원장 에드빈을(를) 쓰러뜨린다 | `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_edwin_sorel`, 켜짐 `spared_edwin_sorel` | [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel) → [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `noon_great_mirror`; 이름의 책 `edwin_sorel`<br>[`spared_edwin_sorel`](../10_World_State_and_Flags/flags_stuv.md#spared_edwin_sorel) → 이름의 책 `edwin_sorel`(막힘) | `data/maps/noonhold.json:46` |
| 이름 있는 인물의 죽음 | 문지기 수사 가브을(를) 쓰러뜨린다 | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gav`, 켜짐 `nh_gate_open`, 켜짐 `spared_gav` | [`dead_gav`](../10_World_State_and_Flags/flags_def.md#dead_gav) → 이름의 책 `gav`<br>[`nh_gate_open`](../10_World_State_and_Flags/flags_klmn.md#nh_gate_open) → 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md)(막힘); 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md)<br>[`spared_gav`](../10_World_State_and_Flags/flags_stuv.md#spared_gav) → 이름의 책 `gav`(막힘) | `data/maps/noonhold.json:47` |
| 이름 있는 인물의 죽음 | 원장 하룬 벨을(를) 쓰러뜨린다 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_harun_vell`, 켜짐 `nh_harun_down`, 켜짐 `nh_harun_slain`, 켜짐 `spared_harun_vell` | [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell) → 이름의 책 `harun_vell`<br>[`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) → 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md)(막힘); 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md); 대화 [nh_yol/greet](../04_Dialogue_Database/nh_yol.md#node-greet) 선택지 4; [한낮 수도원](../02_World_and_Maps/noonhold.md)의 [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md)(`edwin_noon`) 등 12곳<br>[`nh_harun_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_slain) → 대화 [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md); 퀘스트 [두 원장](../05_Quest_Database/sq_two_abbots.md)<br>[`spared_harun_vell`](../10_World_State_and_Flags/flags_stuv.md#spared_harun_vell) → 이름의 책 `harun_vell`(막힘) | `data/maps/noonhold.json:55` |
| 이름 있는 인물의 죽음 | 벼랑의 푸른 어미을(를) 쓰러뜨린다 | 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) | 죽으면 켜지는 깃발 | 켜짐 `nh_wyvern_slain` | [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) → 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md); 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake`(막힘); 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) 등 6곳 | `data/maps/noonhold.json:68` |
| 이름 있는 인물의 죽음 | 벼랑의 푸른 어미을(를) 쓰러뜨린다 | `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`) | 죽으면 켜지는 깃발 | 켜짐 `nh_wyvern_slain` | [`nh_wyvern_slain`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_slain) → 대화 [nh_gert](../04_Dialogue_Database/nh_gert.md); 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md)(막힘); [한낮 수도원](../02_World_and_Maps/noonhold.md) 물체·장치 `bait_stake`(막힘); 퀘스트 [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) 등 6곳 | `data/maps/noonhold.json:69` |

## 하루장터

### 하루장터 — 투기장에서 쫓겨난 자들

`combat:lent_market/lm_gladiator` · `data/maps/lent_market.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 왈패 ×2, 버그베어 추적자 ×1, 검투사 ×1
- 결과 깃발: `zone_cleared:lm_gladiator`
- 시뮬레이션에서 실제로 싸움: 없음

### 하루장터 — 장터 구정물 웅덩이

`combat:lent_market/lm_slops` · `data/maps/lent_market.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 회색 점액 ×1, 젤라틴 큐브 ×1, 황토 젤리 ×1
- 결과 깃발: `zone_cleared:lm_slops`
- 시뮬레이션에서 실제로 싸움: 없음

### 하루장터 — (이름 없는 구역 `vault_front`)

`combat:lent_market/vault_front` · `data/maps/lent_market.json:1249`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lm_alarm` 그리고 꺼짐(`lm_golem_down`)
- 내용: 적: 저울 골렘 ×1, 유리 사냥개 ×2
- 단계가 바뀌는 적: 저울 골렘
- 결과 깃발: [`lm_golem_down`](../10_World_State_and_Flags/flags_klmn.md#lm_golem_down), `zone_cleared:vault_front`
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`lm_golem_down`](../10_World_State_and_Flags/flags_klmn.md#lm_golem_down) → [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`vault_golem`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_1`)(막힘); 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md)

### 하루장터 — 모래 투기장

`combat:lent_market/arena` · `data/maps/lent_market.json:21`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) / `lm_bout2` 그리고 꺼짐(`lm_bout2_won`) / `lm_bout3` 그리고 꺼짐(`lm_bout3_won`)
- 내용: 적: 개 부리는 이 오슬로 ×1, 유리 사냥개 ×8, 저울 골렘 ×1, 느린 칼 하단 ×1, 모래시계 조합 경비 ×2, 모래 재는 이 ×1 · 4라운드 버티면 끝남
- 단계가 바뀌는 적: 개 부리는 이 오슬로, 느린 칼 하단, 저울 골렘
- 결과 깃발: [`lm_bout1_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout1_won), [`lm_bout2_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout2_won), [`lm_bout3_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3_won), `zone_cleared:arena`
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`lm_bout1_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout1_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 개 부리는 이 오슬로(`houndmaster`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_1`)(막힘) 등 6곳; [`lm_bout2_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout2_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 저울 골렘(`bout_golem`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_glass_1`)(막힘) 등 6곳; [`lm_bout3_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 느린 칼 하단(`hadan`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_1`)(막힘) 등 5곳

### 하루장터 — 하루장터

`combat:lent_market/plaza` · `data/maps/lent_market.json:16`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lm_uprising` 그리고 꺼짐(`lm_market_freed`)
- 내용: 적: 조합장 살로메 바인 ×1, 모래시계 조합 경비 ×4, 모래 재는 이 ×1 · 증원 1번 · 조건이 맞으면 아군 참전
- 단계가 바뀌는 적: 조합장 살로메 바인
- 결과 깃발: [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed), [`lm_salome_dead`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_dead), [`lm_salome_fled`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_fled), `zone_cleared:plaza`
- 시뮬레이션에서 실제로 싸움: 없음
- 뒤따르는 것: [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) → 대화 [lm_after](../04_Dialogue_Database/lm_after.md); 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md)(막힘); 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4(막힘); 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) 등 72곳

### 하루장터 — 체질장

`combat:lent_market/sift_hall` · `data/maps/lent_market.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`)
- 내용: 적: 조합장 살로메 바인 ×1, 모래시계 조합 경비 ×3, 모래 재는 이 ×1
- 단계가 바뀌는 적: 조합장 살로메 바인
- 결과 깃발: [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed), [`lm_salome_dead`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_dead), [`lm_salome_fled`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_fled), `zone_cleared:sift_hall`
- 시뮬레이션에서 실제로 싸움: 없음
- 뒤따르는 것: [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) → 대화 [lm_after](../04_Dialogue_Database/lm_after.md); 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md)(막힘); 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4(막힘); 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) 등 72곳

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 그릇 장수 밀라을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_mila`, 켜짐 `spared_mila` | [`dead_mila`](../10_World_State_and_Flags/flags_def.md#dead_mila) → 퀘스트 [고양이 회의](../05_Quest_Database/sq_cat_council.md) | `data/maps/lent_market.json:33` |
| 이름 있는 인물의 죽음 | 느린 일꾼을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_duncan`, 켜짐 `spared_duncan` | [`dead_duncan`](../10_World_State_and_Flags/flags_def.md#dead_duncan) → 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) | `data/maps/lent_market.json:198` |
| 이름 있는 인물의 죽음 | 저울지기 벨로을(를) 쓰러뜨린다 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_vello`, 켜짐 `spared_vello` | [`dead_vello`](../10_World_State_and_Flags/flags_def.md#dead_vello) → 이름의 책 `vello`<br>[`spared_vello`](../10_World_State_and_Flags/flags_stuv.md#spared_vello) → 이름의 책 `vello`(막힘) | `data/maps/lent_market.json:225` |
| 이름 있는 인물의 죽음 | 조합장 살로메 바인을(를) 쓰러뜨린다 | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_salome`, 켜짐 `spared_salome` | [`dead_salome`](../10_World_State_and_Flags/flags_def.md#dead_salome) → 이름의 책 `salome`<br>[`spared_salome`](../10_World_State_and_Flags/flags_stuv.md#spared_salome) → 이름의 책 `salome`(막힘) | `data/maps/lent_market.json:238` |
| 이름 있는 인물의 죽음 | 빚꾼 다리야을(를) 쓰러뜨린다 | 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_dariya`, 켜짐 `spared_dariya` | [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`)(막힘) 등 8곳<br>[`spared_dariya`](../10_World_State_and_Flags/flags_stuv.md#spared_dariya) → 이름의 책 `dariya`(막힘) | `data/maps/lent_market.json:251` |
| 이름 있는 인물의 죽음 | 유스을(를) 쓰러뜨린다 | `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_yus`, 켜짐 `spared_yus` | [`dead_yus`](../10_World_State_and_Flags/flags_def.md#dead_yus) → 이름의 책 `yus`<br>[`spared_yus`](../10_World_State_and_Flags/flags_stuv.md#spared_yus) → 이름의 책 `yus`(막힘) | `data/maps/lent_market.json:264` |
| 이름 있는 인물의 죽음 | 여인숙 주인 오르벤을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_orven`, 켜짐 `spared_orven` | [`dead_orven`](../10_World_State_and_Flags/flags_def.md#dead_orven) → 이름의 책 `orven`<br>[`spared_orven`](../10_World_State_and_Flags/flags_stuv.md#spared_orven) → 이름의 책 `orven`(막힘) | `data/maps/lent_market.json:277` |
| 이름 있는 인물의 죽음 | 거간꾼 트릭을(를) 쓰러뜨린다 | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_trick`, 켜짐 `lm_trick_gone`, 켜짐 `spared_trick` | [`dead_trick`](../10_World_State_and_Flags/flags_def.md#dead_trick) → 이름의 책 `trick`<br>[`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) → [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`)(막힘); 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md)<br>[`spared_trick`](../10_World_State_and_Flags/flags_stuv.md#spared_trick) → 이름의 책 `trick`(막힘) | `data/maps/lent_market.json:289` |
| 이름 있는 인물의 죽음 | 체질꾼 베른을(를) 쓰러뜨린다 | 꺼짐(`dead_bern_sifter`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_bern_sifter`, 켜짐 `spared_bern_sifter` | [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter) → 대화 [lm_rally_talk/start](../04_Dialogue_Database/lm_rally_talk.md#node-start) 선택지 1(막힘); 이름의 책 `bern_sifter`<br>[`spared_bern_sifter`](../10_World_State_and_Flags/flags_stuv.md#spared_bern_sifter) → 이름의 책 `bern_sifter`(막힘) | `data/maps/lent_market.json:325` |
| 이름 있는 인물의 죽음 | 투기장 주인 베르게을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_berge`, 켜짐 `spared_berge` | [`dead_berge`](../10_World_State_and_Flags/flags_def.md#dead_berge) → 이름의 책 `berge`<br>[`spared_berge`](../10_World_State_and_Flags/flags_stuv.md#spared_berge) → 이름의 책 `berge`(막힘) | `data/maps/lent_market.json:338` |
| 이름 있는 인물의 죽음 | 심부름꾼 핌을(를) 쓰러뜨린다 | `db_pim_leaves` 그리고 꺼짐(`dead_pim`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_pim`, 켜짐 `spared_pim` | [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) → [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`)(막힘); [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`)(막힘); 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) 등 5곳<br>[`spared_pim`](../10_World_State_and_Flags/flags_stuv.md#spared_pim) → 이름의 책 `pim`(막힘) | `data/maps/lent_market.json:350` |
| 이름 있는 인물의 죽음 | 저울 골렘을(를) 쓰러뜨린다 | `lm_alarm` 그리고 꺼짐(`lm_golem_down`) | 죽으면 켜지는 깃발 | 켜짐 `lm_golem_down` | [`lm_golem_down`](../10_World_State_and_Flags/flags_klmn.md#lm_golem_down) → [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`vault_glass_1`)(막힘); 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) | `data/maps/lent_market.json:504` |
| 적이 물러남 | 개 부리는 이 오슬로의 HP가 0% 이하가 되면 | `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) | 졌다! 개들은 놔둬. 개들은 잘못 없어! | 켜짐 `lm_bout1_won` | [`lm_bout1_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout1_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_1`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_2`)(막힘) 등 5곳 | `data/maps/lent_market.json:508` |
| 이름 있는 인물의 죽음 | 개 부리는 이 오슬로을(를) 쓰러뜨린다 | `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) | 죽으면 켜지는 깃발 | 켜짐 `lm_bout1_won` | [`lm_bout1_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout1_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_1`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 유리 사냥개(`bout_hound_2`)(막힘) 등 5곳 | `data/maps/lent_market.json:508` |
| 적이 물러남 | 느린 칼 하단의 HP가 25% 이하가 되면 | `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) | …거기까지. 십오 년 만에 제때 맞았군. | 켜짐 `lm_bout3_won` | [`lm_bout3_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_1`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`bout_second_2`)(막힘) | `data/maps/lent_market.json:527` |
| 이름 있는 인물의 죽음 | 느린 칼 하단을(를) 쓰러뜨린다 | `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) | 죽으면 켜지는 깃발 | 켜짐 `lm_bout3_won` | [`lm_bout3_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3_won) → 대화 [lm_berge](../04_Dialogue_Database/lm_berge.md); [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 모래시계 조합 경비(`bout_second_1`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 모래 재는 이(`bout_second_2`)(막힘) | `data/maps/lent_market.json:527` |
| 적이 물러남 | 조합장 살로메 바인의 HP가 20% 이하가 되면 | `lm_uprising` 그리고 꺼짐(`lm_market_freed`) | 그만. 장부는 가져가요. 대신 한 가지만 세어 봐요. 내 등 밑에서 안 굳은 사람이 몇인지. | 켜짐 `lm_market_freed`, 켜짐 `lm_salome_fled` | [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) → 대화 [lm_after](../04_Dialogue_Database/lm_after.md); 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md)(막힘); 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4(막힘); 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) 등 71곳 | `data/maps/lent_market.json:540` |
| 이름 있는 인물의 죽음 | 조합장 살로메 바인을(를) 쓰러뜨린다 | `lm_uprising` 그리고 꺼짐(`lm_market_freed`) | 죽으면 켜지는 깃발 | 켜짐 `lm_market_freed`, 켜짐 `lm_salome_dead` | [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) → 대화 [lm_after](../04_Dialogue_Database/lm_after.md); 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md)(막힘); 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4(막힘); 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) 등 71곳 | `data/maps/lent_market.json:540` |
| 적이 물러남 | 조합장 살로메 바인의 HP가 20% 이하가 되면 | `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) | 그만. 장부는 가져가요. 대신 한 가지만 세어 봐요. 내 등 밑에서 안 굳은 사람이 몇인지. | 켜짐 `lm_market_freed`, 켜짐 `lm_salome_fled` | [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) → 대화 [lm_after](../04_Dialogue_Database/lm_after.md); 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md)(막힘); 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4(막힘); 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) 등 71곳 | `data/maps/lent_market.json:561` |
| 이름 있는 인물의 죽음 | 조합장 살로메 바인을(를) 쓰러뜨린다 | `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) | 죽으면 켜지는 깃발 | 켜짐 `lm_market_freed`, 켜짐 `lm_salome_dead` | [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) → 대화 [lm_after](../04_Dialogue_Database/lm_after.md); 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md)(막힘); 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4(막힘); 대화 [lm_bern](../04_Dialogue_Database/lm_bern.md) 등 71곳 | `data/maps/lent_market.json:561` |

## 회색귀 옛 굴

### 회색귀 옛 굴 — 안개 드는 빈터

`combat:greyear_warren/gw_green_dragon` · `data/maps/greyear_warren.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 젊은 녹룡 ×1
- 결과 깃발: `zone_cleared:gw_green_dragon`
- 시뮬레이션에서 실제로 싸움: 없음

### 회색귀 옛 굴 — 버섯 숲

`combat:greyear_warren/cap_forest` · `data/maps/greyear_warren.json:17`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 젊은 녹룡 ×1, 버섯 걸음이 ×2, 홀씨 피리꾼 ×1
- 결과 깃발: `zone_cleared:cap_forest`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 회색귀 옛 굴 — 버섯밭 계단

`combat:greyear_warren/warren` · `data/maps/greyear_warren.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 (`goblins_slain` 또는 `goblins_scattered`)
- 내용: 적: 버섯 걸음이 ×3, 홀씨 피리꾼 ×1, 굴에 돌아온 망령 ×4 · 증원 1번
- 결과 깃발: `zone_cleared:warren`
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: `zone_cleared:warren` → 퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md)

### 회색귀 옛 굴 — 어미버섯 굴

`combat:greyear_warren/mother_cap` · `data/maps/greyear_warren.json:16`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`gw_mother_asleep`) / 꺼짐(`gw_mother_asleep`) 그리고 꺼짐(`gw_mother_spared`)
- 내용: 적: 어미버섯 ×1, 버섯 걸음이 ×2 · 증원 1번
- 단계가 바뀌는 적: 어미버섯
- 결과 깃발: [`dead_mother_cap`](../10_World_State_and_Flags/flags_def.md#dead_mother_cap), [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned), [`spared_mother_cap`](../10_World_State_and_Flags/flags_stuv.md#spared_mother_cap), `zone_cleared:mother_cap`
- 시뮬레이션에서 실제로 싸움: 없음
- 뒤따르는 것: [`dead_mother_cap`](../10_World_State_and_Flags/flags_def.md#dead_mother_cap) → 이름의 책 `mother_cap`; [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned) → 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md); 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md)(막힘); 퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md); 퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) 등 7곳; [`spared_mother_cap`](../10_World_State_and_Flags/flags_stuv.md#spared_mother_cap) → 이름의 책 `mother_cap`(막힘)

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 회색귀 두목 그루샥을(를) 쓰러뜨린다 | `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_grushak`, 켜짐 `spared_grushak` | [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) → 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)(막힘); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`)(막힘); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md)(막힘) 등 6곳<br>[`spared_grushak`](../10_World_State_and_Flags/flags_stuv.md#spared_grushak) → 이름의 책 `grushak`(막힘) | `data/maps/greyear_warren.json:29` |
| 이름 있는 인물의 죽음 | 회색귀 두목 그루샥을(를) 쓰러뜨린다 | `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_grushak`, 켜짐 `spared_grushak` | [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) → 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md)(막힘); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`)(막힘); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md); 퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md)(막힘) 등 6곳<br>[`spared_grushak`](../10_World_State_and_Flags/flags_stuv.md#spared_grushak) → 이름의 책 `grushak`(막힘) | `data/maps/greyear_warren.json:42` |
| 이름 있는 인물의 죽음 | 잠든 채 걷는 핍을(를) 쓰러뜨린다 | 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_pib`, 켜짐 `spared_pib` | [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib) → [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib_well`)(막힘); 이름의 책 `pib`<br>[`spared_pib`](../10_World_State_and_Flags/flags_stuv.md#spared_pib) → 이름의 책 `pib`(막힘) | `data/maps/greyear_warren.json:55` |
| 이름 있는 인물의 죽음 | 핍을(를) 쓰러뜨린다 | `gw_kids_moved` 그리고 꺼짐(`dead_pib`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_pib`, 켜짐 `spared_pib` | [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib) → [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [잠든 채 걷는 핍](../03_NPC_Database/pib.md)(`pib`)(막힘); 이름의 책 `pib`<br>[`spared_pib`](../10_World_State_and_Flags/flags_stuv.md#spared_pib) → 이름의 책 `pib`(막힘) | `data/maps/greyear_warren.json:68` |
| 이름 있는 인물의 죽음 | 어미버섯을(를) 쓰러뜨린다 | 꺼짐(`gw_mother_asleep`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_mother_cap`, 켜짐 `gw_mother_burned`, 켜짐 `spared_mother_cap` | [`dead_mother_cap`](../10_World_State_and_Flags/flags_def.md#dead_mother_cap) → 이름의 책 `mother_cap`<br>[`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned) → 대화 [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md); 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md)(막힘); 퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md); 퀘스트 [어미버섯](../05_Quest_Database/sq_mother_cap.md) 등 7곳<br>[`spared_mother_cap`](../10_World_State_and_Flags/flags_stuv.md#spared_mother_cap) → 이름의 책 `mother_cap`(막힘) | `data/maps/greyear_warren.json:16` |

## 별배 무덤

### 별배 무덤 — 따라 움직이는 돌기둥

`combat:starwreck/sw_roper` · `data/maps/starwreck.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 녹먹이 ×1, 바위촉수 ×1 · 매복 있음
- 결과 깃발: `zone_cleared:sw_roper`
- 시뮬레이션에서 실제로 싸움: 없음

### 별배 무덤 — 별심장 방

`combat:starwreck/heart_hold` · `data/maps/starwreck.json:337`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 녹먹이 ×1, 바위촉수 ×1, 별심장 파수 ×1 · 매복 있음 · 증원 1번
- 단계가 바뀌는 적: 별심장 파수
- 결과 깃발: [`dead_heart_warden`](../10_World_State_and_Flags/flags_def.md#dead_heart_warden), [`spared_heart_warden`](../10_World_State_and_Flags/flags_stuv.md#spared_heart_warden), [`sw_warden_down`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_down), `zone_cleared:heart_hold`
- 시뮬레이션에서 실제로 싸움: side_fight
- 뒤따르는 것: [`sw_warden_down`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_down) → 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4(막힘); 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md)(막힘)

### 별배 무덤 — 검게 녹은 갑판

`combat:starwreck/sw_pudding` · `data/maps/starwreck.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 검은 푸딩 ×2
- 결과 깃발: `zone_cleared:sw_pudding`
- 시뮬레이션에서 실제로 싸움: 없음

### 별배 무덤 — 동전 냄새를 맡는 돌

`combat:starwreck/sw_xorn` · `data/maps/starwreck.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 녹먹이 ×1, 조른 ×1
- 결과 깃발: `zone_cleared:sw_xorn`
- 시뮬레이션에서 실제로 싸움: 없음

### 별배 무덤 — 돌이 돌아앉는 자리

`combat:starwreck/sw_earth` · `data/maps/starwreck.json:14`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 흙 정령 ×1
- 결과 깃발: `zone_cleared:sw_earth`
- 시뮬레이션에서 실제로 싸움: 없음

### 별배 무덤 — 파편밭

`combat:starwreck/wreck_field` · `data/maps/starwreck.json:17`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 별벌레 ×3, 별쇠 파수병 ×1
- 결과 깃발: `zone_cleared:wreck_field`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 별배 무덤 — 부러진 뱃머리

`combat:starwreck/broken_prow` · `data/maps/starwreck.json:340`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 별벌레 ×2
- 시뮬레이션에서 실제로 싸움: 없음

### 별배 무덤 — 갈라진 선체

`combat:starwreck/wreck_field_east` · `data/maps/starwreck.json:18`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 별벌레 ×2, 별쇠 파수병 ×1
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 별배 무덤 — 기운 갑판

`combat:starwreck/ship_deck` · `data/maps/starwreck.json:339`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`sw_loop_broken`)
- 내용: 적: 선장 오르마 ×1, 되풀이하는 선원 ×2, 되풀이하는 포수 ×2 · 증원 1번
- 단계가 바뀌는 적: 선장 오르마
- 결과 깃발: `zone_cleared:ship_deck`
- 시뮬레이션에서 실제로 싸움: 없음

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 별 줍는 노인을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_osk`, 켜짐 `spared_osk` | [`dead_osk`](../10_World_State_and_Flags/flags_def.md#dead_osk) → 퀘스트 [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) | `data/maps/starwreck.json:29` |
| 이름 있는 인물의 죽음 | 시계지기 유그을(를) 쓰러뜨린다 | 꺼짐(`dead_yug`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_yug`, 켜짐 `spared_yug` | [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug) → 이름의 책 `yug`<br>[`spared_yug`](../10_World_State_and_Flags/flags_stuv.md#spared_yug) → 이름의 책 `yug`(막힘) | `data/maps/starwreck.json:36` |
| 이름 있는 인물의 죽음 | 유리 줍는 마디을(를) 쓰러뜨린다 | 꺼짐(`dead_madi`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_madi`, 켜짐 `spared_madi` | [`dead_madi`](../10_World_State_and_Flags/flags_def.md#dead_madi) → 이름의 책 `madi`<br>[`spared_madi`](../10_World_State_and_Flags/flags_stuv.md#spared_madi) → 이름의 책 `madi`(막힘) | `data/maps/starwreck.json:60` |
| 이름 있는 인물의 죽음 | 항해사 아인을(를) 쓰러뜨린다 | `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ain`, 켜짐 `spared_ain` | [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) → [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain_camp`)(막힘); 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md); 이름의 책 `ain`<br>[`spared_ain`](../10_World_State_and_Flags/flags_stuv.md#spared_ain) → 이름의 책 `ain`(막힘) | `data/maps/starwreck.json:83` |
| 이름 있는 인물의 죽음 | 항해사 아인을(를) 쓰러뜨린다 | `sw_ain_ashore` 그리고 꺼짐(`dead_ain`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ain`, 켜짐 `spared_ain` | [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) → [별배 무덤](../02_World_and_Maps/starwreck.md)의 [항해사 아인](../03_NPC_Database/ain.md)(`ain`)(막힘); 퀘스트 [마지막 항해사](../05_Quest_Database/sq_navigator.md); 이름의 책 `ain`<br>[`spared_ain`](../10_World_State_and_Flags/flags_stuv.md#spared_ain) → 이름의 책 `ain`(막힘) | `data/maps/starwreck.json:107` |
| 이름 있는 인물의 죽음 | 별심장 파수을(를) 쓰러뜨린다 | — | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_heart_warden`, 켜짐 `spared_heart_warden`, 켜짐 `sw_warden_down` | [`sw_warden_down`](../10_World_State_and_Flags/flags_stuv.md#sw_warden_down) → 대화 [sw_ain/choice](../04_Dialogue_Database/sw_ain.md#node-choice) 선택지 4(막힘); 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md)(막힘) | `data/maps/starwreck.json:142` |

## 빛 없는 옥

### 빛 없는 옥 — 큰 배수로

`combat:lightless_gaol/storm_drain` · `data/maps/lightless_gaol.json:15`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) / `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 `lg_free_pavel` 그리고 꺼짐(`lg_pavel_turned`) / `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) / `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`)
- 내용: 적: 형리 타울 ×1, 간수장 바스크 ×1, 등불 간수 ×5, 사슬잡이 간수 ×1 · 증원 1번 · 4라운드 버티면 끝남 · 구역을 빠져나가면 끝남 · 조건이 맞으면 아군 참전
- 단계가 바뀌는 적: 간수장 바스크, 형리 타울
- 결과 깃발: [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask), [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul), [`lg_fled`](../10_World_State_and_Flags/flags_klmn.md#lg_fled), [`lg_held`](../10_World_State_and_Flags/flags_klmn.md#lg_held), [`lg_taul_down`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_down), [`spared_lg_bask`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_bask), [`spared_lg_taul`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_taul), `zone_cleared:storm_drain`
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`)(막힘); 이름의 책 `lg_bask`; [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`)(막힘); 이름의 책 `lg_taul`; [`lg_fled`](../10_World_State_and_Flags/flags_klmn.md#lg_fled) → 대화 [lg_after](../04_Dialogue_Database/lg_after.md); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`lg_face_vera`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`)(막힘) 등 12곳; [`lg_held`](../10_World_State_and_Flags/flags_klmn.md#lg_held) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`)(막힘) 등 10곳; [`lg_taul_down`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_down) → 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md); 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md)(막힘); [`spared_lg_bask`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_bask) → 이름의 책 `lg_bask`(막힘); [`spared_lg_taul`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_taul) → 이름의 책 `lg_taul`(막힘)

### 빛 없는 옥 — 첫째 옥

`combat:lightless_gaol/first_gaol` · `data/maps/lightless_gaol.json:619`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lg_riot` 그리고 꺼짐(`lg_gate_up`)
- 내용: 적: 등불 간수 ×3, 사슬잡이 간수 ×1 · 증원 1번
- 결과 깃발: `zone_cleared:first_gaol`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 빛 없는 옥 — 물 감옥

`combat:lightless_gaol/water_gaol` · `data/maps/lightless_gaol.json:620`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `lg_water_dry`
- 내용: 적: 물 밑의 죄수 ×4 · 증원 1번
- 결과 깃발: `zone_cleared:water_gaol`
- 시뮬레이션에서 실제로 싸움: side, side_fight

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 재망토 하벨을(를) 쓰러뜨린다 | 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_havel`, 켜짐 `spared_lg_havel` | [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel_wait`)(막힘); 이름의 책 `lg_havel`<br>[`spared_lg_havel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_havel) → 이름의 책 `lg_havel`(막힘) | `data/maps/lightless_gaol.json:26` |
| 이름 있는 인물의 죽음 | 노래꾼 시에나을(를) 쓰러뜨린다 | 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_siena`, 켜짐 `spared_lg_siena` | [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena_wait`)(막힘); 이름의 책 `lg_siena`<br>[`spared_lg_siena`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_siena) → 이름의 책 `lg_siena`(막힘) | `data/maps/lightless_gaol.json:39` |
| 이름 있는 인물의 죽음 | 노래꾼 시에나을(를) 쓰러뜨린다 | `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_siena`, 켜짐 `spared_lg_siena` | [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [노래꾼 시에나](../03_NPC_Database/lg_siena.md)(`siena`)(막힘); 이름의 책 `lg_siena`<br>[`spared_lg_siena`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_siena) → 이름의 책 `lg_siena`(막힘) | `data/maps/lightless_gaol.json:52` |
| 이름 있는 인물의 죽음 | 빵장수 파벨을(를) 쓰러뜨린다 | 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_pavel`, 켜짐 `spared_lg_pavel` | [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel_wait`)(막힘); 이름의 책 `lg_pavel`<br>[`spared_lg_pavel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_pavel) → 이름의 책 `lg_pavel`(막힘) | `data/maps/lightless_gaol.json:65` |
| 이름 있는 인물의 죽음 | 빵장수 파벨을(를) 쓰러뜨린다 | `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_pavel`, 켜짐 `spared_lg_pavel` | [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [빵장수 파벨](../03_NPC_Database/lg_pavel.md)(`pavel`)(막힘); 이름의 책 `lg_pavel`<br>[`spared_lg_pavel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_pavel) → 이름의 책 `lg_pavel`(막힘) | `data/maps/lightless_gaol.json:78` |
| 이름 있는 인물의 죽음 | 심부름꾼 미로을(를) 쓰러뜨린다 | 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_miro`, 켜짐 `spared_lg_miro` | [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro_wait`)(막힘); 이름의 책 `lg_miro`<br>[`spared_lg_miro`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_miro) → 이름의 책 `lg_miro`(막힘) | `data/maps/lightless_gaol.json:91` |
| 이름 있는 인물의 죽음 | 심부름꾼 미로을(를) 쓰러뜨린다 | `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_miro`, 켜짐 `spared_lg_miro` | [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [심부름꾼 미로](../03_NPC_Database/lg_miro.md)(`miro`)(막힘); 이름의 책 `lg_miro`<br>[`spared_lg_miro`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_miro) → 이름의 책 `lg_miro`(막힘) | `data/maps/lightless_gaol.json:104` |
| 이름 있는 인물의 죽음 | 서기 도르나을(를) 쓰러뜨린다 | 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_dorna`, 켜짐 `spared_lg_dorna` | [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna_wait`)(막힘); 이름의 책 `lg_dorna`<br>[`spared_lg_dorna`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_dorna) → 이름의 책 `lg_dorna`(막힘) | `data/maps/lightless_gaol.json:117` |
| 이름 있는 인물의 죽음 | 서기 도르나을(를) 쓰러뜨린다 | `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_dorna`, 켜짐 `spared_lg_dorna` | [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [서기 도르나](../03_NPC_Database/lg_dorna.md)(`dorna`)(막힘); 이름의 책 `lg_dorna`<br>[`spared_lg_dorna`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_dorna) → 이름의 책 `lg_dorna`(막힘) | `data/maps/lightless_gaol.json:130` |
| 이름 있는 인물의 죽음 | 등지기 베라을(를) 쓰러뜨린다 | 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_vera`, 켜짐 `spared_lg_vera` | [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera_wait`)(막힘); 이름의 책 `lg_vera`<br>[`spared_lg_vera`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_vera) → 이름의 책 `lg_vera`(막힘) | `data/maps/lightless_gaol.json:143` |
| 이름 있는 인물의 죽음 | 등지기 베라을(를) 쓰러뜨린다 | `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_vera`, 켜짐 `spared_lg_vera` | [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [등지기 베라](../03_NPC_Database/lg_vera.md)(`vera`)(막힘); 이름의 책 `lg_vera`<br>[`spared_lg_vera`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_vera) → 이름의 책 `lg_vera`(막힘) | `data/maps/lightless_gaol.json:156` |
| 이름 있는 인물의 죽음 | 재망토 하벨을(를) 쓰러뜨린다 | `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_havel`, 켜짐 `spared_lg_havel` | [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel) → [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`lg_face_havel`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)(`havel`)(막힘); 이름의 책 `lg_havel`<br>[`spared_lg_havel`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_havel) → 이름의 책 `lg_havel`(막힘) | `data/maps/lightless_gaol.json:169` |
| 이름 있는 인물의 죽음 | 판사 로엔 하스트을(를) 쓰러뜨린다 | 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_roen`, 켜짐 `spared_lg_roen` | [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`)(막힘); 이름의 책 `lg_roen`<br>[`spared_lg_roen`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_roen) → 이름의 책 `lg_roen`(막힘) | `data/maps/lightless_gaol.json:182` |
| 이름 있는 인물의 죽음 | 판사 로엔 하스트을(를) 쓰러뜨린다 | `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_roen`, 켜짐 `spared_lg_roen` | [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`)(막힘); 이름의 책 `lg_roen`<br>[`spared_lg_roen`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_roen) → 이름의 책 `lg_roen`(막힘) | `data/maps/lightless_gaol.json:195` |
| 이름 있는 인물의 죽음 | 형리 타울을(를) 쓰러뜨린다 | 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_taul`, 켜짐 `spared_lg_taul` | [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`)(막힘); 이름의 책 `lg_taul`<br>[`spared_lg_taul`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_taul) → 이름의 책 `lg_taul`(막힘) | `data/maps/lightless_gaol.json:208` |
| 이름 있는 인물의 죽음 | 형리 타울을(를) 쓰러뜨린다 | `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_taul`, 켜짐 `spared_lg_taul` | [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_wild`)(막힘); 이름의 책 `lg_taul`<br>[`spared_lg_taul`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_taul) → 이름의 책 `lg_taul`(막힘) | `data/maps/lightless_gaol.json:220` |
| 이름 있는 인물의 죽음 | 간수장 바스크을(를) 쓰러뜨린다 | 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_bask`, 켜짐 `spared_lg_bask` | [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`)(막힘); 이름의 책 `lg_bask`<br>[`spared_lg_bask`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_bask) → 이름의 책 `lg_bask`(막힘) | `data/maps/lightless_gaol.json:346` |
| 이름 있는 인물의 죽음 | 수금 수사 페넬을(를) 쓰러뜨린다 | 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_fenel`, 켜짐 `spared_fenel` | [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel) → 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md)(막힘); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`)(막힘); 이름의 책 `fenel`<br>[`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel) → 대화 [fenel_last/greet](../04_Dialogue_Database/fenel_last.md#node-greet) 선택지 1; 대화 [fenel_note](../04_Dialogue_Database/fenel_note.md); [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [수금 수사 페넬](../03_NPC_Database/fenel.md)(`fenel_last`); 이름의 책 `fenel`(막힘) | `data/maps/lightless_gaol.json:406` |
| 이름 있는 인물의 죽음 | 형리 타울을(를) 쓰러뜨린다 | `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_taul`, 켜짐 `lg_taul_down`, 켜짐 `spared_lg_taul` | [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [형리 타울](../03_NPC_Database/lg_taul.md)(`taul_ally`)(막힘); 이름의 책 `lg_taul`<br>[`lg_taul_down`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_down) → 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md); 퀘스트 [마지막 형](../05_Quest_Database/sq_last_sentence.md)(막힘)<br>[`spared_lg_taul`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_taul) → 이름의 책 `lg_taul`(막힘) | `data/maps/lightless_gaol.json:232` |
| 이름 있는 인물의 죽음 | 간수장 바스크을(를) 쓰러뜨린다 | `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_lg_bask`, 켜짐 `spared_lg_bask` | [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask) → [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask`)(막힘); 이름의 책 `lg_bask`<br>[`spared_lg_bask`](../10_World_State_and_Flags/flags_stuv.md#spared_lg_bask) → 이름의 책 `lg_bask`(막힘) | `data/maps/lightless_gaol.json:367` |

## 숯굽는 숲

### 숯굽는 숲 — 놀들의 먹이터

`combat:charcoal_wood/cw_gnolls` · `data/maps/charcoal_wood.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 놀 전사 ×4
- 결과 깃발: `zone_cleared:cw_gnolls`
- 시뮬레이션에서 실제로 싸움: 없음

### 숯굽는 숲 — (이름 없는 구역 `west_ditch`)

`combat:charcoal_wood/west_ditch` · `data/maps/charcoal_wood.json:17`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 놀 전사 ×1
- 시뮬레이션에서 실제로 싸움: 없음

### 숯굽는 숲 — 늑대 웅덩이

`combat:charcoal_wood/worg_hollow` · `data/maps/charcoal_wood.json:16`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 워그 ×3
- 결과 깃발: `zone_cleared:worg_hollow`
- 시뮬레이션에서 실제로 싸움: side, side_fight

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 숯막 주인 마고을(를) 쓰러뜨린다 | 꺼짐(`dead_cw_mago`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_cw_mago`, 켜짐 `spared_cw_mago` | [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago) → 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | `data/maps/charcoal_wood.json:30` |
| 이름 있는 인물의 죽음 | 마고의 남편 루드을(를) 쓰러뜨린다 | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rud`, 켜짐 `spared_rud` | [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud) → [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`)(막힘) | `data/maps/charcoal_wood.json:73` |
| 이름 있는 인물의 죽음 | 마고의 남편 루드을(를) 쓰러뜨린다 | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rud`, 켜짐 `spared_rud` | [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud) → [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`)(막힘) | `data/maps/charcoal_wood.json:86` |
| 이름 있는 인물의 죽음 | 카락 검은손을(를) 쓰러뜨린다 | 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_cw_captain`, 켜짐 `spared_cw_captain` | [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) → 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md); 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md); 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3; 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 등 17곳 | `data/maps/charcoal_wood.json:123` |

## 얼어붙은 여울

### 얼어붙은 여울 — 낄낄거리는 눈보라

`combat:frozen_ford/ff_mephits` · `data/maps/frozen_ford.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 겨울늑대 ×2, 얼음 메피트 ×3
- 결과 깃발: `zone_cleared:ff_mephits`
- 시뮬레이션에서 실제로 싸움: 없음

### 얼어붙은 여울 — 얼지 않는 웅덩이

`combat:frozen_ford/ff_water` · `data/maps/frozen_ford.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 물 정령 ×2
- 결과 깃발: `zone_cleared:ff_water`
- 시뮬레이션에서 실제로 싸움: 없음

### 얼어붙은 여울 — 눈 덮인 사냥터

`combat:frozen_ford/ff_white_dragon` · `data/maps/frozen_ford.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 젊은 백룡 ×1
- 결과 깃발: `zone_cleared:ff_white_dragon`
- 시뮬레이션에서 실제로 싸움: 없음

### 얼어붙은 여울 — 멈춘 강

`combat:frozen_ford/ice_field` · `data/maps/frozen_ford.json:18`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`ff_thaw`)
- 내용: 적: 서리 망령 ×3
- 결과 깃발: `zone_cleared:ice_field`
- 시뮬레이션에서 실제로 싸움: side, side_fight

### 얼어붙은 여울 — 얼음 밑 굴

`combat:frozen_ford/under_ice` · `data/maps/frozen_ford.json:14`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`ff_thaw`)
- 내용: 적: 레모라즈 ×1
- 결과 깃발: [`dead_ff_worm`](../10_World_State_and_Flags/flags_def.md#dead_ff_worm), [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead), [`spared_ff_worm`](../10_World_State_and_Flags/flags_stuv.md#spared_ff_worm)
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead) → 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md); 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3(막힘); 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 4; 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)

### 얼어붙은 여울 — (이름 없는 구역 `worm_den`)

`combat:frozen_ford/worm_den` · `data/maps/frozen_ford.json:15`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`ff_thaw`)
- 내용: 적: 레모라즈 ×1
- 결과 깃발: [`dead_ff_worm`](../10_World_State_and_Flags/flags_def.md#dead_ff_worm), [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead), [`spared_ff_worm`](../10_World_State_and_Flags/flags_stuv.md#spared_ff_worm)
- 시뮬레이션에서 실제로 싸움: 없음
- 뒤따르는 것: [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead) → 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md); 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3(막힘); 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 4; 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md)

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 나루터의 엘케을(를) 쓰러뜨린다 | 꺼짐(`dead_ff_elke`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ff_elke`, 켜짐 `spared_ff_elke` | [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke) → 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | `data/maps/frozen_ford.json:37` |
| 이름 있는 인물의 죽음 | 뱃사공 요스트을(를) 쓰러뜨린다 | `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ff_jost`, 켜짐 `spared_ff_jost` | — | `data/maps/frozen_ford.json:62` |
| 이름 있는 인물의 죽음 | 서리 거인 흐루나을(를) 쓰러뜨린다 | 꺼짐(`dead_ff_hruna`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ff_hruna`, 켜짐 `spared_ff_hruna` | [`dead_ff_hruna`](../10_World_State_and_Flags/flags_def.md#dead_ff_hruna) → 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md); 대화 [ff_orm](../04_Dialogue_Database/ff_orm.md); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_low`; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) 물체·장치 `brazier_mid` 등 7곳 | `data/maps/frozen_ford.json:85` |
| 이름 있는 인물의 죽음 | 흰 이빨 이스킬을(를) 쓰러뜨린다 | 꺼짐(`dead_iskil`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_iskil`, 켜짐 `spared_iskil` | [`dead_iskil`](../10_World_State_and_Flags/flags_def.md#dead_iskil) → 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md); 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md); 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md)(막힘); 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) 등 5곳 | `data/maps/frozen_ford.json:108` |
| 이름 있는 인물의 죽음 | 보모 할멈 뭅을(를) 쓰러뜨린다 | 꺼짐(`dead_ff_mup`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ff_mup`, 켜짐 `spared_ff_mup` | — | `data/maps/frozen_ford.json:166` |
| 이름 있는 인물의 죽음 | 카락 검은손을(를) 쓰러뜨린다 | (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_cw_captain`, 켜짐 `spared_cw_captain` | [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) → 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md); 대화 [cw_rud](../04_Dialogue_Database/cw_rud.md); 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3; 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 2 등 17곳 | `data/maps/frozen_ford.json:190` |
| 이름 있는 인물의 죽음 | 레모라즈을(를) 쓰러뜨린다 | 꺼짐(`ff_thaw`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ff_worm`, 켜짐 `ff_worm_dead`, 켜짐 `spared_ff_worm` | [`ff_worm_dead`](../10_World_State_and_Flags/flags_def.md#ff_worm_dead) → 대화 [ff_hruna](../04_Dialogue_Database/ff_hruna.md); 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 3(막힘); 대화 [ff_hruna/family](../04_Dialogue_Database/ff_hruna.md#node-family) 선택지 4; 퀘스트 [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | `data/maps/frozen_ford.json:204` |

## 거인의 돌계단

### 거인의 돌계단 — 그을린 비탈

`combat:giant_stair/gs_red_dragon` · `data/maps/giant_stair.json:11`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 젊은 적룡 ×1
- 결과 깃발: `zone_cleared:gs_red_dragon`
- 시뮬레이션에서 실제로 싸움: 없음

### 거인의 돌계단 — 깎다 만 채석장

`combat:giant_stair/quarry` · `data/maps/giant_stair.json:13`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 깎다 만 것 ×3
- 결과 깃발: `zone_cleared:quarry`
- 시뮬레이션에서 실제로 싸움: side, side_fight

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 측량사 위다을(를) 쓰러뜨린다 | 꺼짐(`dead_gs_wida`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_wida`, 켜짐 `spared_gs_wida` | — | `data/maps/giant_stair.json:28` |
| 이름 있는 인물의 죽음 | 보룬을(를) 쓰러뜨린다 | 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_borun`, 켜짐 `spared_gs_borun` | [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) → 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md); 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md); [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun_top`)(막힘); 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) 등 7곳 | `data/maps/giant_stair.json:51` |
| 이름 있는 인물의 죽음 | 보룬을(를) 쓰러뜨린다 | `gs_met` 그리고 꺼짐(`dead_gs_borun`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_borun`, 켜짐 `spared_gs_borun` | [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) → 대화 [gs_vesna](../04_Dialogue_Database/gs_vesna.md); 대화 [gs_wida](../04_Dialogue_Database/gs_wida.md); [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [보룬](../03_NPC_Database/gs_borun.md)(`borun`)(막힘); 퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) 등 7곳 | `data/maps/giant_stair.json:63` |
| 이름 있는 인물의 죽음 | 베스나을(를) 쓰러뜨린다 | 꺼짐(`dead_gs_vesna`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_vesna`, 켜짐 `spared_gs_vesna` | [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna) → 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md); 대화 [gs_borun](../04_Dialogue_Database/gs_borun.md); 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1; 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2(막힘) 등 9곳 | `data/maps/giant_stair.json:75` |
| 이름 있는 인물의 죽음 | 하나 더을(를) 쓰러뜨린다 | 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_golem`, 켜짐 `spared_gs_golem` | [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem) → [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more_top`)(막힘) | `data/maps/giant_stair.json:98` |
| 이름 있는 인물의 죽음 | 하나 더을(를) 쓰러뜨린다 | `gs_laid` 그리고 꺼짐(`dead_gs_golem`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_golem`, 켜짐 `spared_gs_golem` | [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem) → [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [하나 더](../03_NPC_Database/gs_golem.md)(`one_more`)(막힘) | `data/maps/giant_stair.json:110` |
| 이름 있는 인물의 죽음 | 세 입을(를) 쓰러뜨린다 | 꺼짐(`dead_gs_three`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_gs_three`, 켜짐 `gs_rope`, 켜짐 `spared_gs_three` | [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three) → 대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 1; 퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md)(막힘); 퀘스트 [다수결](../05_Quest_Database/sq_three_mouths.md); 에필로그 `byroads/gs_vote`(막힘)<br>[`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope) → 대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 3(막힘); 대화 [gs_borun/golem](../04_Dialogue_Database/gs_borun.md#node-golem) 선택지 1(막힘); 대화 [gs_borun/pushed](../04_Dialogue_Database/gs_borun.md#node-pushed) 선택지 1(막힘); 대화 [gs_borun/knew](../04_Dialogue_Database/gs_borun.md#node-knew) 선택지 1(막힘) 등 13곳 | `data/maps/giant_stair.json:122` |

## 이름의 서고

### 이름의 서고 — 되돌아온 책

`combat:name_library/nl_stacks` · `data/maps/name_library.json:183`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`nl_names_free`)
- 내용: 적: 못 갚은 것 ×3
- 결과 깃발: `zone_cleared:nl_stacks`
- 시뮬레이션에서 실제로 싸움: side

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 사서을(를) 쓰러뜨린다 | 꺼짐(`dead_nl_golem`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nl_golem`, 켜짐 `spared_nl_golem` | [`dead_nl_golem`](../10_World_State_and_Flags/flags_def.md#dead_nl_golem) → 에필로그 `byroads/nl_patron`(막힘) | `data/maps/name_library.json:16` |
| 이름 있는 인물의 죽음 | 채권관 벨리크을(를) 쓰러뜨린다 | 꺼짐(`nl_void`) 그리고 꺼짐(`nl_evicted`) 그리고 꺼짐(`dead_nl_belic`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nl_belic`, 켜짐 `spared_nl_belic` | [`dead_nl_belic`](../10_World_State_and_Flags/flags_def.md#dead_nl_belic) → 대화 [nl_golem/names](../04_Dialogue_Database/nl_golem.md#node-names) 선택지 2(막힘); 대화 [nl_golem/card](../04_Dialogue_Database/nl_golem.md#node-card) 선택지 1(막힘); 대화 [nl_golem/again](../04_Dialogue_Database/nl_golem.md#node-again) 선택지 2(막힘); 대화 [nl_sissera/again](../04_Dialogue_Database/nl_sissera.md#node-again) 선택지 1(막힘) 등 10곳 | `data/maps/name_library.json:17` |
| 이름 있는 인물의 죽음 | 감사관 시세라을(를) 쓰러뜨린다 | 꺼짐(`dead_nl_sissera`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nl_sissera`, 켜짐 `spared_nl_sissera` | — | `data/maps/name_library.json:18` |
| 이름 있는 인물의 죽음 | 이름 없는 여자을(를) 쓰러뜨린다 | 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nl_marthe`, 켜짐 `spared_nl_marthe` | [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe) → [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe_named`)(막힘); 에필로그 `byroads/nl_supper`(막힘) | `data/maps/name_library.json:19` |
| 이름 있는 인물의 죽음 | 마르테을(를) 쓰러뜨린다 | `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nl_marthe`, 켜짐 `spared_nl_marthe` | [`dead_nl_marthe`](../10_World_State_and_Flags/flags_def.md#dead_nl_marthe) → [이름의 서고](../02_World_and_Maps/name_library.md)의 [이름 없는 여자](../03_NPC_Database/nl_marthe.md)(`nl_marthe`)(막힘); 에필로그 `byroads/nl_supper`(막힘) | `data/maps/name_library.json:20` |
| 이름 있는 인물의 죽음 | 이름 없는 남자을(를) 쓰러뜨린다 | 꺼짐(`dead_nl_cornel`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_nl_cornel`, 켜짐 `spared_nl_cornel` | [`dead_nl_cornel`](../10_World_State_and_Flags/flags_def.md#dead_nl_cornel) → 퀘스트 [빈 이름표](../05_Quest_Database/sq_two_blanks.md); 에필로그 `byroads/nl_verdict`(막힘) | `data/maps/name_library.json:21` |

## 해 없는 시험

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 거울 속의 나을(를) 쓰러뜨린다 | `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`) | 죽으면 켜지는 깃발 | 켜짐 `tl_mirror_done` | [`tl_mirror_done`](../10_World_State_and_Flags/flags_stuv.md#tl_mirror_done) → 대화 [trial_mirror](../04_Dialogue_Database/trial_mirror.md)(막힘); [해 없는 시험](../02_World_and_Maps/sunless_trial.md) 물체·장치 `tl_shard_mirror` | `data/maps/sunless_trial.json:17` |

## 기억의 투기장

### 기억의 투기장 — 왕이 이긴 싸움들

`combat:memory_arena/ma_sand` · `data/maps/memory_arena.json:12`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`) / `ma_call_black` 그리고 꺼짐(`dead_ma_black`) / `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`) / `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_a`) / `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`) / `ma_call_green` 그리고 꺼짐(`dead_ma_green`) / `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`) / `ma_call_red` 그리고 꺼짐(`dead_ma_red`) / `ma_call_white` 그리고 꺼짐(`dead_ma_white`)
- 내용: 적: 형 카드룬 ×1, 아우 카드렉 ×1, 긴 겨울 ×1, 늪의 어머니 ×1, 거짓말하는 숲 ×1, 모래 위의 천둥 ×1, 성을 먹은 불 ×1, 재의 왕자 ×1, 계약을 쓴 자 ×1
- 단계가 바뀌는 적: 계약을 쓴 자
- 결과 깃발: [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor), [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black), [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue), [`dead_ma_fire_a`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_a), [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b), [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green), [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit), [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red), [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white), [`spared_ma_balor`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_balor), [`spared_ma_black`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_black), [`spared_ma_blue`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_blue), [`spared_ma_fire_a`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_fire_a), [`spared_ma_fire_b`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_fire_b), [`spared_ma_green`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_green), [`spared_ma_pit`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_pit), [`spared_ma_red`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_red), [`spared_ma_white`](../10_World_State_and_Flags/flags_stuv.md#spared_ma_white)
- 시뮬레이션에서 실제로 싸움: side, side_fight
- 뒤따르는 것: [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 8; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 8; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 8; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [재의 왕자](../03_NPC_Database/ma_balor.md)(`ma_balor`)(막힘) 등 7곳; [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [늪의 어머니](../03_NPC_Database/ma_black.md)(`ma_black`)(막힘) 등 10곳; [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 6; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 6; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 6; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [모래 위의 천둥](../03_NPC_Database/ma_blue.md)(`ma_blue`)(막힘) 등 7곳; [`dead_ma_fire_a`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_a) → [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [형 카드룬](../03_NPC_Database/ma_fire_a.md)(`ma_fire_a`)(막힘); [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`); [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_a`; [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b) → [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [아우 카드렉](../03_NPC_Database/ma_fire_b.md)(`ma_fire_b`)(막힘); [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`); [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b`; [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 5; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 5; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 5; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [거짓말하는 숲](../03_NPC_Database/ma_green.md)(`ma_green`)(막힘) 등 7곳; [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [계약을 쓴 자](../03_NPC_Database/ma_pit.md)(`ma_pit`)(막힘) 등 7곳; [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [성을 먹은 불](../03_NPC_Database/ma_red.md)(`ma_red`)(막힘) 등 10곳; [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [긴 겨울](../03_NPC_Database/ma_white.md)(`ma_white`)(막힘) 등 10곳

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 기록관 에벤을(를) 쓰러뜨린다 | (`dead_ma_fire_a` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_fire_b` 또는 꺼짐(`ma_call_fire`)) 그리고 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) 그리고 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) 그리고 (`dead_ma_green` 또는 꺼짐(`ma_call_green`)) 그리고 (`dead_ma_blue` 또는 꺼짐(`ma_call_blue`)) 그리고 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) 그리고 (`dead_ma_balor` 또는 꺼짐(`ma_call_balor`)) 그리고 (`dead_ma_pit` 또는 꺼짐(`ma_call_pit`)) 그리고 꺼짐(`ma_wrote`) 그리고 꺼짐(`dead_ma_eben`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_eben`, 켜짐 `spared_ma_eben` | [`dead_ma_eben`](../10_World_State_and_Flags/flags_def.md#dead_ma_eben) → 퀘스트 [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | `data/maps/memory_arena.json:30` |
| 이름 있는 인물의 죽음 | 형 카드룬을(를) 쓰러뜨린다 | `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_a`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_fire_a`, 켜짐 `spared_ma_fire_a` | [`dead_ma_fire_a`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_a) → [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`); [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_a` | `data/maps/memory_arena.json:21` |
| 이름 있는 인물의 죽음 | 아우 카드렉을(를) 쓰러뜨린다 | `ma_call_fire` 그리고 꺼짐(`dead_ma_fire_b`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_fire_b`, 켜짐 `spared_ma_fire_b` | [`dead_ma_fire_b`](../10_World_State_and_Flags/flags_def.md#dead_ma_fire_b) → [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`); [기억의 투기장](../02_World_and_Maps/memory_arena.md) 맵 변화 `dead_ma_fire_b` | `data/maps/memory_arena.json:22` |
| 이름 있는 인물의 죽음 | 긴 겨울을(를) 쓰러뜨린다 | `ma_call_white` 그리고 꺼짐(`dead_ma_white`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_white`, 켜짐 `spared_ma_white` | [`dead_ma_white`](../10_World_State_and_Flags/flags_def.md#dead_ma_white) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 3; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 3; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 3; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 9곳 | `data/maps/memory_arena.json:23` |
| 이름 있는 인물의 죽음 | 늪의 어머니을(를) 쓰러뜨린다 | `ma_call_black` 그리고 꺼짐(`dead_ma_black`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_black`, 켜짐 `spared_ma_black` | [`dead_ma_black`](../10_World_State_and_Flags/flags_def.md#dead_ma_black) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 4; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 4; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 4; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 9곳 | `data/maps/memory_arena.json:24` |
| 이름 있는 인물의 죽음 | 거짓말하는 숲을(를) 쓰러뜨린다 | `ma_call_green` 그리고 꺼짐(`dead_ma_green`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_green`, 켜짐 `spared_ma_green` | [`dead_ma_green`](../10_World_State_and_Flags/flags_def.md#dead_ma_green) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 5; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 5; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 5; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 6곳 | `data/maps/memory_arena.json:25` |
| 이름 있는 인물의 죽음 | 모래 위의 천둥을(를) 쓰러뜨린다 | `ma_call_blue` 그리고 꺼짐(`dead_ma_blue`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_blue`, 켜짐 `spared_ma_blue` | [`dead_ma_blue`](../10_World_State_and_Flags/flags_def.md#dead_ma_blue) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 6; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 6; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 6; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 6곳 | `data/maps/memory_arena.json:26` |
| 이름 있는 인물의 죽음 | 성을 먹은 불을(를) 쓰러뜨린다 | `ma_call_red` 그리고 꺼짐(`dead_ma_red`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_red`, 켜짐 `spared_ma_red` | [`dead_ma_red`](../10_World_State_and_Flags/flags_def.md#dead_ma_red) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 7; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 7; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 7; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 9곳 | `data/maps/memory_arena.json:27` |
| 이름 있는 인물의 죽음 | 재의 왕자을(를) 쓰러뜨린다 | `ma_call_balor` 그리고 꺼짐(`dead_ma_balor`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_balor`, 켜짐 `spared_ma_balor` | [`dead_ma_balor`](../10_World_State_and_Flags/flags_def.md#dead_ma_balor) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 8; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 8; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 8; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 6곳 | `data/maps/memory_arena.json:28` |
| 이름 있는 인물의 죽음 | 계약을 쓴 자을(를) 쓰러뜨린다 | `ma_call_pit` 그리고 꺼짐(`dead_ma_pit`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_ma_pit`, 켜짐 `spared_ma_pit` | [`dead_ma_pit`](../10_World_State_and_Flags/flags_def.md#dead_ma_pit) → 대화 [ma_eben/where](../04_Dialogue_Database/ma_eben.md#node-where) 선택지 9; 대화 [ma_eben/again](../04_Dialogue_Database/ma_eben.md#node-again) 선택지 9; 대화 [ma_eben/again2](../04_Dialogue_Database/ma_eben.md#node-again2) 선택지 9; [기억의 투기장](../02_World_and_Maps/memory_arena.md)의 [기록관 에벤](../03_NPC_Database/ma_eben.md)(`ma_eben`) 등 6곳 | `data/maps/memory_arena.json:29` |

## 바르탄, 먹힌 뒤

### 바르탄, 먹힌 뒤 — 그림자가 먼저 온 밭

`combat:vartan_swallowed/vs_shadows` · `data/maps/vartan_swallowed.json:66`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 그림자 ×4, 악령 ×1
- 결과 깃발: `zone_cleared:vs_shadows`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄, 먹힌 뒤 — 영주의 마구간

`combat:vartan_swallowed/vs_nightmares` · `data/maps/vartan_swallowed.json:67`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 임프 ×2, 나이트메어 ×2
- 결과 깃발: `zone_cleared:vs_nightmares`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄, 먹힌 뒤 — 재가 되는 발자국

`combat:vartan_swallowed/vs_hounds` · `data/maps/vartan_swallowed.json:68`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 지옥견 ×3
- 결과 깃발: `zone_cleared:vs_hounds`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄, 먹힌 뒤 — 깃털이 내리는 밭

`combat:vartan_swallowed/vs_vrock` · `data/maps/vartan_swallowed.json:69`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 드레치 ×3, 쿼짓 ×2, 브록 ×1
- 결과 깃발: `zone_cleared:vs_vrock`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄, 먹힌 뒤 — (이름 없는 구역 `tithe_gate`)

`combat:vartan_swallowed/tithe_gate` · `data/maps/vartan_swallowed.json:72`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 황혼 사냥개 ×3, 와이트 ×1
- 결과 깃발: `zone_cleared:tithe_gate`
- 시뮬레이션에서 실제로 싸움: 없음

### 바르탄, 먹힌 뒤 — 등을 켜 둔 장원

`combat:vartan_swallowed/manor` · `data/maps/vartan_swallowed.json:71`

- 시작: 적이 파티를 보거나 파티가 먼저 친다 · 등장 조건 꺼짐(`vs_lamp_carried`)
- 내용: 적: 호박 망령 ×15, 깊은 그림자 ×3
- 결과 깃발: `zone_cleared:manor`
- 시뮬레이션에서 실제로 싸움: 없음
- 뒤따르는 것: `zone_cleared:manor` → 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md)

## 숲속 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp.json:314` |

## 밀밭 가 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_amber.json:319` |

## 무너진 담 밑 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_march.json:333` |

## 눈막이 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_snow.json:314` |

## 옛 단 위의 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_crag.json:333` |

## 재 들판 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_ash.json:313` |

## 갈대섬 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_marsh.json:308` |

## 성문 밖 여인숙 마당

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_city.json:280` |

## 바위 밑 캠프

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 이름 있는 인물의 죽음 | 리네을(를) 쓰러뜨린다 | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | 죽이면 dead_, 비살상이면 spared_ 깃발 | 켜짐 `dead_rine_child`, 켜짐 `spared_rine_child` | — | `data/maps/camp_cave.json:305` |

## 테스트 공간

### 테스트 공간 — (이름 없는 구역 `sandbox`)

`combat:sandbox/sandbox` · `data/maps/sandbox.json:3`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 허수아비 ×5
- 시뮬레이션에서 실제로 싸움: 없음

## 시험 동굴

### 시험 동굴 — (이름 없는 구역 `arena`)

`combat:test_arena/arena` · `data/maps/test_arena.json:123`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: goblin_a ×1
- 시뮬레이션에서 실제로 싸움: 없음

## 숲 여울

### 숲 여울 — 게 구멍이 난 둑

`combat:forest_ford/fr_bank` · `data/maps/forest_ford.json:37`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 피모기 ×2, 큰게 ×2
- 결과 깃발: `zone_cleared:fr_bank`
- 시뮬레이션에서 실제로 싸움: 없음

### 숲 여울 — 쥐가 파먹은 나무둥치

`combat:forest_ford/fr_rats` · `data/maps/forest_ford.json:38`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 불딱정벌레 ×1, 큰쥐 ×3
- 결과 깃발: `zone_cleared:fr_rats`
- 시뮬레이션에서 실제로 싸움: 없음

### 숲 여울 — 여울 언덕

`combat:forest_ford/hill` · `data/maps/forest_ford.json:39`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 고블린 검사 ×2, 고블린 졸개 ×2
- 결과 깃발: `zone_cleared:hill`
- 시뮬레이션에서 실제로 싸움: 없음

## 바위 언덕길

### 바위 언덕길 — 바위 언덕

`combat:hill_path/hill` · `data/maps/hill_path.json:207`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 고블린 검사 ×4, 고블린 두목 ×1
- 결과 깃발: `zone_cleared:hill`
- 시뮬레이션에서 실제로 싸움: 없음

## 가라앉은 성소 협곡

### 가라앉은 성소 협곡 — (이름 없는 구역 `gorge`)

`combat:sunken_ruin/gorge` · `data/maps/sunken_ruin.json:601`

- 시작: 적이 파티를 보거나 파티가 먼저 친다
- 내용: 적: 고블린 검사 ×3
- 시뮬레이션에서 실제로 싸움: 없음

## 맵을 가리지 않음

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_torvan` | 뒤에 서라. 이번엔 안 닫는다. | 켜짐 `vow_kept_torvan` | — | `data/content/vows.json:5` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_tis` | 신호 봤어. 내가 뒤에서. | 켜짐 `vow_kept_tis` | — | `data/content/vows.json:19` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_isern` | 깨운다고 했죠. 계산에 넣어 뒀어요. | 켜짐 `vow_kept_isern` | — | `data/content/vows.json:33` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_bruna` | 오늘 장례 휴무예요. 전부 다요. | 켜짐 `vow_kept_bruna` | — | `data/content/vows.json:47` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_leonic` | 제 뒤로 오십시오. 예의상이 아닙니다. | 켜짐 `vow_kept_leonic` | — | `data/content/vows.json:61` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_iren` | 손, 놓지 마세요. 한 번은 돌아올게요. | 켜짐 `vow_kept_iren` | — | `data/content/vows.json:75` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_sayra` | 안 놔. 이번엔. | 켜짐 `vow_kept_sayra` | — | `data/content/vows.json:89` |
| 전투 중 동료의 약속 | 상대 vesperon와 싸울 때 | `vow_orso` | 네 박자에 들어간다. 하나, 둘— | 켜짐 `vow_kept_orso` | — | `data/content/vows.json:103` |
