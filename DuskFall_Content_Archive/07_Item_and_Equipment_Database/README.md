# 아이템과 장비 데이터베이스

총 1045종(아이템 997, 기본 무기 35, 기본 갑옷 13). 엔진이 몬스터마다 만들어 내는 시체 물건(`corpse_*`) 140종은 콘텐츠가 아니라 자동 생성물이라 목록에서 뺐다.

파일: [items.json](items.json) · [items.csv](items.csv) · [item_sources.csv](item_sources.csv) · [shops.md](shops.md) · [alchemy.md](alchemy.md) · [loot_rules.md](loot_rules.md)

상태 뜻: **구현 완료** = 본편에서 얻는 길이 있고 쓰거나 팔 수 있다. **사용되지 않음** = 데이터는 있으나 본편에서 얻는 길이 없다. **확인 필요** = 얻지만 쓰임도 값도 없다(이야기 소품일 수 있다).

| 묶음 | 개수 | 정해진 곳에서 얻음 | 상점 무작위로만 | 얻는 길 없음 |
|---|---|---|---|---|
| [화폐](item_currency.md) | 1 | 1 | 0 | 0 |
| [물약](item_potion.md) | 32 | 29 | 0 | 3 |
| [도구](item_tool.md) | 2 | 2 | 0 | 0 |
| [주문 두루마리](item_scroll.md) | 163 | 49 | 0 | 114 |
| [마법 무기](magic_weapons.md) | 229 | 41 | 188 | 0 |
| [마법 갑옷·방패](magic_armor.md) | 96 | 18 | 78 | 0 |
| [마법 장신구(머리·망토·장갑·장화·목걸이·반지)](magic_accessories.md) | 177 | 90 | 87 | 0 |
| [도구·잡화](item_gear.md) | 50 | 41 | 0 | 9 |
| [음식(야영 보급품)](item_food.md) | 183 | 132 | 0 | 51 |
| [이야기 물건](item_misc.md) | 31 | 30 | 0 | 1 |
| [연금술 재료](item_material.md) | 33 | 30 | 0 | 3 |
| [기본 무기·갑옷](basic_weapons_armor.md) | 48 | 30 | 0 | 18 |

## 이야기·퀘스트와 이어진 아이템

| 아이템 | 얻는 곳 | 쓰는 곳 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `ashcloak_armory`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 기사 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 정찰병 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 저녁의 집 수사 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 저녁의 집 경비 2명(총 ×2) | 선택하면 건넴 — 대화 [hada_march/seal](../04_Dialogue_Database/hada_march.md#node-seal) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_rund/ask](../04_Dialogue_Database/sq_rund.md#node-ask) 선택지 3; 선택하면 건넴 — 대화 [sq_rund/ask](../04_Dialogue_Database/sq_rund.md#node-ask) 선택지 3 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 저녁의 집 수사 `rr_house_3` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`); [호박 정원](../02_World_and_Maps/amber_garden.md): 물체·상자 `arbor_chest`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `inn_stores`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `ch_porter_crate`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 다리야 `dariya_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | 선택지 조건(지니고 있어야 보임) — 대화 [calledan_halda/greet](../04_Dialogue_Database/calledan_halda.md#node-greet) 선택지 3; 선택하면 건넴 — 대화 [calledan_halda/greet](../04_Dialogue_Database/calledan_halda.md#node-greet) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [cw_ogre/greet](../04_Dialogue_Database/cw_ogre.md#node-greet) 선택지 1; 선택하면 건넴 — 대화 [cw_ogre/greet](../04_Dialogue_Database/cw_ogre.md#node-greet) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [cw_ogre/why](../04_Dialogue_Database/cw_ogre.md#node-why) 선택지 1; 선택하면 건넴 — 대화 [cw_ogre/why](../04_Dialogue_Database/cw_ogre.md#node-why) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 3 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `stillvale_larder` ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `wagon_chest`(잠김 DC 15) ×4; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `farm_crate` ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `hollow_stash` ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `lost_pack` ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `overlook_cache` ×2 | 선택지 조건(지니고 있어야 보임) — 대화 [beast_farm_wolves/greet](../04_Dialogue_Database/beast_farm_wolves.md#node-greet) 선택지 3; 선택하면 건넴 — 대화 [beast_farm_wolves/greet](../04_Dialogue_Database/beast_farm_wolves.md#node-greet) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [beast_farm_wolves/speech](../04_Dialogue_Database/beast_farm_wolves.md#node-speech) 선택지 2; 선택하면 건넴 — 대화 [beast_farm_wolves/speech](../04_Dialogue_Database/beast_farm_wolves.md#node-speech) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [beast_grove_spiders/greet](../04_Dialogue_Database/beast_grove_spiders.md#node-greet) 선택지 3; 선택하면 건넴 — 대화 [beast_grove_spiders/greet](../04_Dialogue_Database/beast_grove_spiders.md#node-greet) 선택지 3 |
| [양배추](../07_Item_and_Equipment_Database/item_food.md#cabbage) | — | 선택지 조건(지니고 있어야 보임) — 대화 [gs_chimera/goat](../04_Dialogue_Database/gs_chimera.md#node-goat) 선택지 1; 선택하면 건넴 — 대화 [gs_chimera/goat](../04_Dialogue_Database/gs_chimera.md#node-goat) 선택지 1 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `stillvale_larder` ×3; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 간장독 할머니 `denna_mill` — 조건: `act1_refugees_saved` 그리고 `cr_done`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 로완의 누이 리스 `lis_mill` — 조건: `act1_refugees_saved` 그리고 `wl_saved`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 피난민 `mill_refugee_0` — 조건: `act1_refugees_saved`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 미오의 어머니 `mio_mother` — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 치유사 오세 `ose` — 조건: `act1_refugees_saved` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_well/down](../04_Dialogue_Database/sq_well.md#node-down) 선택지 3 |
| [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 두목 `tower_captain`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` — 조건: `house_kept_freed` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_cat_butter/greet](../04_Dialogue_Database/sq_cat_butter.md#node-greet) 선택지 2; 대화에서 건넴(노드 `sq_cat_butter/fish`) — 대화 [sq_cat_butter/fish](../04_Dialogue_Database/sq_cat_butter.md#node-fish); 선택지 조건(지니고 있어야 보임) — 대화 [sq_cat_dozy/greet](../04_Dialogue_Database/sq_cat_dozy.md#node-greet) 선택지 2; 대화에서 건넴(노드 `sq_cat_dozy/fish`) — 대화 [sq_cat_dozy/fish](../04_Dialogue_Database/sq_cat_dozy.md#node-fish); 선택지 조건(지니고 있어야 보임) — 대화 [sq_cat_granny/greet](../04_Dialogue_Database/sq_cat_granny.md#node-greet) 선택지 2; 대화에서 건넴(노드 `sq_cat_granny/fish`) — 대화 [sq_cat_granny/fish](../04_Dialogue_Database/sq_cat_granny.md#node-fish); 선택지 조건(지니고 있어야 보임) — 대화 [sq_cat_mittens/greet](../04_Dialogue_Database/sq_cat_mittens.md#node-greet) 선택지 2; 대화에서 건넴(노드 `sq_cat_mittens/fish`) — 대화 [sq_cat_mittens/fish](../04_Dialogue_Database/sq_cat_mittens.md#node-fish); 선택지 조건(지니고 있어야 보임) — 대화 [sq_cat_patch/greet](../04_Dialogue_Database/sq_cat_patch.md#node-greet) 선택지 2; 대화에서 건넴(노드 `sq_cat_patch/fish`) — 대화 [sq_cat_patch/fish](../04_Dialogue_Database/sq_cat_patch.md#node-fish); 선택지 조건(지니고 있어야 보임) — 대화 [sq_cat_soot/greet](../04_Dialogue_Database/sq_cat_soot.md#node-greet) 선택지 2; 대화에서 건넴(노드 `sq_cat_soot/fish`) — 대화 [sq_cat_soot/fish](../04_Dialogue_Database/sq_cat_soot.md#node-fish); 선택지 조건(지니고 있어야 보임) — 대화 [sq_pepper/greet](../04_Dialogue_Database/sq_pepper.md#node-greet) 선택지 3; 대화에서 건넴(노드 `sq_pepper/proud`) — 대화 [sq_pepper/proud](../04_Dialogue_Database/sq_pepper.md#node-proud) |
| [말린 소고기 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_beef_sausage) | [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 고요골 사람 `stillvale_2` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_bean/bark](../04_Dialogue_Database/sq_bean.md#node-bark) 선택지 3; 선택하면 건넴 — 대화 [sq_bean/bark](../04_Dialogue_Database/sq_bean.md#node-bark) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 3; 선택하면 건넴 — 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 3 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 대장장이 욘 `gd_jon` — 조건: `gd_out_jon`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 할다 `halda` ×2 — 조건: `act1_refugees_saved` 그리고 꺼짐(`bell_5`); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 고요골 사람 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 치유사 유니 `yuni_mill` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 숨어 있는 여자 `mariel_cellar` — 조건: `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 마리엘 `mariel_home` — 조건: `wn_mother` 그리고 `wn_done` | 선택지 조건(지니고 있어야 보임) — 대화 [gs_chimera/goat](../04_Dialogue_Database/gs_chimera.md#node-goat) 선택지 2; 선택하면 건넴 — 대화 [gs_chimera/goat](../04_Dialogue_Database/gs_chimera.md#node-goat) 선택지 2; 품에서 훔치면 쪽지 글이 나옴 — pocket `halda` |
| [수면 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_sleep) | [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `house_offering_box`(잠김 DC 15) ×2; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 오렐 수사 `orel` — 조건: `act1_refugees_given` 그리고 꺼짐(`dead_orel`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 오렐 수사 `orel`; 상점 「저녁의 집 물품」 재고 ×3; 연금술: 흘린 한 시간 ×3, 저녁 향 ×3 | 품에서 훔치면 쪽지 글이 나옴 — pocket `orel` |
| [기본 독](../07_Item_and_Equipment_Database/item_gear.md#basic_poison) | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 정원지기 수사 `gardener`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)); 상점 「캠프 보급관」 재고 ×2; 상점 「저녁의 집 물품」 재고 ×3; 연금술: 독샘 ×3, 짐승 송곳니 ×1 | 품에서 훔치면 쪽지 글이 나옴 — pocket `odd_gardener` |
| [간수의 열쇠 꾸러미](../07_Item_and_Equipment_Database/item_misc.md#tc_ring) | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 품·시체 — 졸린 간수 `gaoler` — 조건: 꺼짐(`tc_gaoler_fooled`); 대화 [tc_gaoler/fooled](../04_Dialogue_Database/tc_gaoler.md#node-fooled) | 자물쇠 `cell_a`의 열쇠 — [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `cell_a`; 자물쇠 `belongings_door`의 열쇠 — [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `belongings_door` |
| [새벽 조각](../07_Item_and_Equipment_Database/item_misc.md#dawn_shard) | [호박 평원](../02_World_and_Maps/amber_fields.md): 살펴보기 「유리 흙」 성공; 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) | 대화에서 건넴(노드 `torvan_rine/shard`) — 대화 [torvan_rine/shard](../04_Dialogue_Database/torvan_rine.md#node-shard); 대화에서 건넴(노드 `torvan_rine_alone/shard`) — 대화 [torvan_rine_alone/shard](../04_Dialogue_Database/torvan_rine_alone.md#node-shard) |
| [숯 한 덩이](../07_Item_and_Equipment_Database/item_misc.md#lump_of_coal) | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 물체·상자 `kiln_b` ×2 | 선택지 조건(지니고 있어야 보임) — 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 1; 선택하면 건넴 — 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 1 |
| [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) | 대화 [sq_vasco/give](../04_Dialogue_Database/sq_vasco.md#node-give); 대화 [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all); 대화 [sq_vasco/bribe](../04_Dialogue_Database/sq_vasco.md#node-bribe) | 선택지 조건(지니고 있어야 보임) — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 1; 선택하면 건넴 — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 1 |
| [까치 새끼](../07_Item_and_Equipment_Database/item_misc.md#magpie_chick) | 대화 [sq_midge/nest](../04_Dialogue_Database/sq_midge.md#node-nest) | 선택지 조건(지니고 있어야 보임) — 대화 [sq_magpie/peck](../04_Dialogue_Database/sq_magpie.md#node-peck) 선택지 1; 선택하면 건넴 — 대화 [sq_magpie/peck](../04_Dialogue_Database/sq_magpie.md#node-peck) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 2 |
| [감독의 품삯 장부](../07_Item_and_Equipment_Database/item_misc.md#foreman_ledger) | [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `vasco_desk` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_vasco/dun](../04_Dialogue_Database/sq_vasco.md#node-dun) 선택지 1 |
| [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) | 대화 [sq_midge/trade](../04_Dialogue_Database/sq_midge.md#node-trade); 대화 [sq_midge/ankle](../04_Dialogue_Database/sq_midge.md#node-ankle); 대화 [sq_midge/hat](../04_Dialogue_Database/sq_midge.md#node-hat); 대화 [sq_midge/coin](../04_Dialogue_Database/sq_midge.md#node-coin); 대화 [sq_midge/food](../04_Dialogue_Database/sq_midge.md#node-food); 대화 [sq_midge/scare](../04_Dialogue_Database/sq_midge.md#node-scare) | 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 1; 선택하면 건넴 — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 2; 선택하면 건넴 — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 4; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 1; 선택하면 건넴 — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 2; 선택하면 건넴 — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 4 |
| [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) | 대화 [sq_rund/take](../04_Dialogue_Database/sq_rund.md#node-take) | 선택지 조건(지니고 있어야 보임) — 대화 [lm_stall/a](../04_Dialogue_Database/lm_stall.md#node-a) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [lm_stall/p](../04_Dialogue_Database/lm_stall.md#node-p) 선택지 2; 선택하면 건넴 — 대화 [lm_stall/morning](../04_Dialogue_Database/lm_stall.md#node-morning) 선택지 1; 대화에서 건넴(노드 `sq_box_night/open`) — 대화 [sq_box_night/open](../04_Dialogue_Database/sq_box_night.md#node-open); 선택지 조건(지니고 있어야 보임) — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 2; 선택하면 건넴 — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 1; 선택하면 건넴 — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 1; 대화에서 건넴(노드 `sq_odette/own`) — 대화 [sq_odette/own](../04_Dialogue_Database/sq_odette.md#node-own) |
| [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) | 대화 [sq_box_night/open](../04_Dialogue_Database/sq_box_night.md#node-open) | 선택지 조건(지니고 있어야 보임) — 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 3; 대화에서 건넴(노드 `sq_odette/told`) — 대화 [sq_odette/told](../04_Dialogue_Database/sq_odette.md#node-told); 대화에서 건넴(노드 `sq_odette/pay`) — 대화 [sq_odette/pay](../04_Dialogue_Database/sq_odette.md#node-pay); 대화에서 건넴(노드 `sq_odette/nothing`) — 대화 [sq_odette/nothing](../04_Dialogue_Database/sq_odette.md#node-nothing) |
| [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) | 대화 [sq_odette/own](../04_Dialogue_Database/sq_odette.md#node-own); 대화 [sq_odette/told](../04_Dialogue_Database/sq_odette.md#node-told); 대화 [sq_odette/pay](../04_Dialogue_Database/sq_odette.md#node-pay); 대화 [sq_odette/sold](../04_Dialogue_Database/sq_odette.md#node-sold); 대화 [sq_odette/gave](../04_Dialogue_Database/sq_odette.md#node-gave) | 선택지 조건(지니고 있어야 보임) — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 2; 선택하면 건넴 — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 2 |
| [예순 해 된 간장독](../07_Item_and_Equipment_Database/item_misc.md#soy_crock) | [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `denna_crock` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 4; 대화에서 건넴(노드 `sq_denna/whole`) — 대화 [sq_denna/whole](../04_Dialogue_Database/sq_denna.md#node-whole) |
| [간장 한 국자](../07_Item_and_Equipment_Database/item_misc.md#soy_dregs) | — | 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 3; 대화에서 건넴(노드 `sq_denna/seed`) — 대화 [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed); 대화에서 건넴(노드 `sq_denna/mended`) — 대화 [sq_denna/mended](../04_Dialogue_Database/sq_denna.md#node-mended); 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/swap_no](../04_Dialogue_Database/sq_denna.md#node-swap_no) 선택지 1 |
| [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) | [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `camp_crock` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 4; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/honest](../04_Dialogue_Database/sq_denna.md#node-honest) 선택지 1; 대화에서 건넴(노드 `sq_denna/seed`) — 대화 [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed); 대화에서 건넴(노드 `sq_denna/swap_ok`) — 대화 [sq_denna/swap_ok](../04_Dialogue_Database/sq_denna.md#node-swap_ok); 대화에서 건넴(노드 `sq_denna/flee`) — 대화 [sq_denna/flee](../04_Dialogue_Database/sq_denna.md#node-flee) |
| [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) | [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_4`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_3`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_2`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_1`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_0` | 선택지 조건(지니고 있어야 보임) — 대화 [sq_osk/wait](../04_Dialogue_Database/sq_osk.md#node-wait) 선택지 3; 대화에서 건넴(노드 `sq_osk/truth`) — 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth); 대화에서 건넴(노드 `sq_osk/proof`) — 대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof); 대화에서 건넴(노드 `sq_osk/lie`) — 대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie); 연금술 재료 → 언덕 거인 힘의 영약 — recipe `elixir_of_hill_giant_strength` |
| [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) | [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `yard_goods`; [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `sift_chest`(잠김 DC 15) ×2; [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `archive_chest`(잠김 DC 15); [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `hours_chest`(잠김 DC 15) ×2; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 밀을 파는 사람 `folk_0` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | 품에서 훔치면 쪽지 글이 나옴 — pocket `vello` |
| [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) | 대화 [lm_ring_talk/start](../04_Dialogue_Database/lm_ring_talk.md#node-start) 선택지 1 | 선택하면 건넴 — 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1; 선택하면 건넴 — 대화 [lm_trick/given](../04_Dialogue_Database/lm_trick.md#node-given) 선택지 1; 선택하면 건넴 — 대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1 |
| [로엔의 판결문](../07_Item_and_Equipment_Database/magic_accessories.md#roens_verdict) | 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 | 선택하면 건넴 — 대화 [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) 선택지 1 |
| [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `key_board` | 자물쇠 `drain_wicket`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `drain_wicket`; 자물쇠 `cell_havel`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_havel`; 자물쇠 `cell_siena`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_siena`; 자물쇠 `cell_empty`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_empty`; 자물쇠 `cell_pavel`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_pavel`; 자물쇠 `cell_miro`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_miro`; 자물쇠 `store_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `store_door`; 자물쇠 `question_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `question_door`; 자물쇠 `deep_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `deep_door` |
| [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) | [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `starheart`; 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 | 선택하면 건넴 — 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4 |
| [이렌 콜의 쪽지](../07_Item_and_Equipment_Database/item_misc.md#kols_letter) | [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `camp_cache`(잠김 DC 15) | 선택하면 건넴 — 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2 |

## 이름 있는 전리품(unique)

| 아이템 | 종류 | 등급 | 얻는 곳 |
|---|---|---|---|
| [옛 영웅의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_the_old_hero) | 머리 | 전설 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) |
| [걸어 다니는 성채](../07_Item_and_Equipment_Database/magic_armor.md#walking_bastion) | 방패 | 전설 | [해시계탑](../02_World_and_Maps/gnomon.md): 이름 있는 전리품 — 왕의 시종 골렘 `king_golem` — 조건: 꺼짐(`kings_order`) |
| [기품 있는 레이피어](../07_Item_and_Equipment_Database/magic_weapons.md#gallant_rapier) | 무기 | 전설 | [하루장터](../02_World_and_Maps/lent_market.md): 이름 있는 전리품 — 느린 칼 하단 `hadan` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) |
| [새벽별 장궁](../07_Item_and_Equipment_Database/magic_weapons.md#dawnstar_longbow) | 무기 | 전설 | [별배 무덤](../02_World_and_Maps/starwreck.md): 이름 있는 전리품 — 별심장 파수 `heart_warden` |
| [무지개 대지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#prismatic_archstaff) | 무기 | 전설 | [해시계탑](../02_World_and_Maps/gnomon.md): 정해진 상자 `king_chest` |
| [달빛 밤의 창](../07_Item_and_Equipment_Database/magic_weapons.md#moonlit_night_spear) | 무기 | 전설 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 정해진 상자 `chapel_chest` |
| [저녁 그림자 창](../07_Item_and_Equipment_Database/magic_weapons.md#eventide_shadow_spear) | 무기 | 전설 | [옛 천문관](../02_World_and_Maps/old_observatory.md): 정해진 상자 `dome_chest` |
| [새벽 피 철퇴](../07_Item_and_Equipment_Database/magic_weapons.md#dawnblood_mace) | 무기 | 전설 | [해시계탑](../02_World_and_Maps/gnomon.md): 정해진 상자 `chapel_crate` |
| [균사 가죽 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#mycelial_leather) | 갑옷 | 매우 희귀 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 이름 있는 전리품 — 어미버섯 `mother_cap` — 조건: 꺼짐(`gw_mother_asleep`) |
| [아다만틴 부목 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#adamantine_splint_mail) | 갑옷 | 매우 희귀 | [해시계탑](../02_World_and_Maps/gnomon.md): 정해진 상자 `guard_crate` |
| [엮인 비전의 로브](../07_Item_and_Equipment_Database/magic_armor.md#robe_of_woven_arcana) | 갑옷 | 매우 희귀 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 정해진 상자 `garden_chest` |
| [물결 부르는 로브](../07_Item_and_Equipment_Database/magic_armor.md#tidecallers_robe) | 갑옷 | 매우 희귀 | 상점 「레나의 베틀 가게」 특별 물건 — 조건: `db_bell_right` |
| [강철 칙령의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlet_of_the_iron_decree) | 마법 물품 | 매우 희귀 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 등불 간수 `upper_a` — 조건: 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) |
| [숨 돌려주는 손](../07_Item_and_Equipment_Database/magic_accessories.md#hands_of_returning_breath) | 마법 물품 | 매우 희귀 | [해시계탑](../02_World_and_Maps/gnomon.md): 정해진 상자 `gal_crate` |
| [소리 없는 칼날의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#cowl_of_the_silent_knife) | 머리 | 매우 희귀 | 상점 「이름 없는 가게」 특별 물건(신뢰 60↑) |
| [위엄의 관](../07_Item_and_Equipment_Database/magic_accessories.md#diadem_of_majesty) | 머리 | 매우 희귀 | [호박 정원](../02_World_and_Maps/amber_garden.md): 정해진 상자 `last_room_box` |
| [주문 엮기 두건](../07_Item_and_Equipment_Database/magic_accessories.md#hood_of_spellweaving) | 머리 | 매우 희귀 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 황혼 물든 마법사 `obs_mage_0` — 조건: 꺼짐(`observatory_calmed`) |
| [은빛 혀의 모자](../07_Item_and_Equipment_Database/magic_accessories.md#silver_tongue_hat) | 머리 | 매우 희귀 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 정해진 상자 `alley_chest` |
| [주문실 망토](../07_Item_and_Equipment_Database/magic_accessories.md#spellthread_cloak) | 망토 | 매우 희귀 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 황혼 물든 마법사 `block_mage_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) |
| [열성 기사의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#mantle_of_the_zealous_knight) | 망토 | 매우 희귀 | 상점 「느린 해 여관 물건」 특별 물건(신뢰 60↑) |
| [야생 덩굴 모자](../07_Item_and_Equipment_Database/magic_accessories.md#wildgrowth_hat) | 머리 | 매우 희귀 | [호박 정원](../02_World_and_Maps/amber_garden.md): 정해진 상자 `arbor_chest` |
| [독실한 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#pious_pendant) | 목걸이 | 매우 희귀 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 정해진 상자 `crypt_chest` |
| [잿빛 계약 레이피어](../07_Item_and_Equipment_Database/magic_weapons.md#cinderpact_rapier) | 무기 | 매우 희귀 | [별배 무덤](../02_World_and_Maps/starwreck.md): 이름 있는 전리품 — 되풀이하는 포수 `echo_4` — 조건: 꺼짐(`sw_loop_broken`) |
| [낮을 세던 검](../07_Item_and_Equipment_Database/magic_weapons.md#day_counter) | 무기 | 매우 희귀 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `royal_seizures`(잠김 DC 0) |
| [로엔의 판결문](../07_Item_and_Equipment_Database/magic_accessories.md#roens_verdict) | 목걸이 | 매우 희귀 | 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 |
| [그늘 두른 가죽 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#shade_cloaked_leather) | 갑옷 | 희귀 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 정해진 상자 `drain_chest` |
| [예리한 집중의 로브](../07_Item_and_Equipment_Database/magic_armor.md#robe_of_keen_focus) | 갑옷 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 황혼 물든 마법사 `rr_house_0` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [떠돌이 악사의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_wandering_minstrel) | 마법 물품 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 정해진 상자 `river_chest` |
| [잊힌 명장의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#forgotten_masterwork_gauntlets) | 마법 물품 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 재망토 복수조 `hunt_avenger_0` — 조건: `ashcloak_slain` |
| [곡예꾼의 덧신](../07_Item_and_Equipment_Database/magic_accessories.md#tumblers_slippers) | 마법 물품 | 희귀 | [하루장터](../02_World_and_Maps/lent_market.md): 정해진 상자 `roof_chest` |
| [비켜 딛는 신](../07_Item_and_Equipment_Database/magic_accessories.md#sidestep_shoes) | 마법 물품 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 재망토 복수조 `rr_ashcloak_0` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [접힌 걸음 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_folded_step) | 마법 물품 | 희귀 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 점등인 카일렌 모르 `lamplighter` |
| [긴 행군의 정강이받이](../07_Item_and_Equipment_Database/magic_accessories.md#greaves_of_the_long_march) | 마법 물품 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 정해진 상자 `ashcloak_chest` |
| [주문검사의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_spellblade) | 마법 물품 | 희귀 | [옛 천문관](../02_World_and_Maps/old_observatory.md): 정해진 상자 `calc_office_chest` |
| [생기 흐름의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_vital_current) | 마법 물품 | 희귀 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 정해진 상자 `wall_chest` |
| [무덤뼈 관](../07_Item_and_Equipment_Database/magic_accessories.md#gravebone_crown) | 머리 | 희귀 | 상점 「저녁의 집 물품」 특별 물건 |
| [예리한 학자의 모자](../07_Item_and_Equipment_Database/magic_accessories.md#keen_scholars_cap) | 머리 | 희귀 | [옛 천문관](../02_World_and_Maps/old_observatory.md): 이름 있는 전리품 — 황혼 물든 마법사 `stacks_mage_0` |
| [사라지는 도둑의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_the_vanishing_thief) | 반지 | 희귀 | 상점 「이름 없는 가게」 특별 물건 |
| [깜박이는 반지](../07_Item_and_Equipment_Database/magic_accessories.md#flickering_ring) | 반지 | 희귀 | [해시계탑](../02_World_and_Maps/gnomon.md): 이름 있는 전리품 — 궁정 마법사 `court_mage_0` |
| [수호 고리 반지](../07_Item_and_Equipment_Database/magic_accessories.md#warding_loop_ring) | 반지 | 희귀 | [바르탄 영지](../02_World_and_Maps/vartan_march.md): 정해진 상자 `watch_locker` |
| [꿰뚫는 눈치의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_keen_insight) | 반지 | 희귀 | [하루장터](../02_World_and_Maps/lent_market.md): 정해진 상자 `sift_chest` |
| [노름꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#gamblers_ring) | 반지 | 희귀 | [하루장터](../02_World_and_Maps/lent_market.md): 이름 있는 전리품 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [일렁이는 몸의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_the_wavering_form) | 반지 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 와이번 `field_wyvern` |
| [맹세지기 반지](../07_Item_and_Equipment_Database/magic_accessories.md#vowkeeper_ring) | 반지 | 희귀 | [해시계탑](../02_World_and_Maps/gnomon.md): 이름 있는 전리품 — 저녁의 수사 `chapel_brother_0` — 조건: `bruna_voice_embraced`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 정해진 상자 `vs_cradle_box` |
| [지켜진 의지의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_the_guarded_will) | 반지 | 희귀 | 상점 「물방앗간 보급」 특별 물건(신뢰 60↑) |
| [치유의 단어 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#amulet_of_mending_words) | 목걸이 | 희귀 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed` |
| [노래꾼의 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#songweaver_amulet) | 목걸이 | 희귀 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 정해진 상자 `ringer_chest` |
| [고요한 메아리 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#amulet_of_silent_echoes) | 목걸이 | 희귀 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 정해진 상자 `abbess_chest` |
| [마음읽기 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#mindreaders_pendant) | 목걸이 | 희귀 | [옛 천문관](../02_World_and_Maps/old_observatory.md): 정해진 상자 `ring_chest` |
| [서리 장막 방패](../07_Item_and_Equipment_Database/magic_armor.md#frostveil_shield) | 방패 | 희귀 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 정해진 상자 `kas_chest` |
| [주문결속 방패](../07_Item_and_Equipment_Database/magic_armor.md#spellbinders_shield) | 방패 | 희귀 | 상점 「느린 해 여관 물건」 특별 물건 |
| [광대의 전쟁 망치](../07_Item_and_Equipment_Database/magic_weapons.md#jesters_warhammer) | 무기 | 희귀 | 상점 「빚꾼들의 장」 특별 물건 |
| [세월의 도리깨](../07_Item_and_Equipment_Database/magic_weapons.md#epochal_flail) | 무기 | 희귀 | 상점 「조합 가게」 특별 물건 |
| [만가 전쟁 망치](../07_Item_and_Equipment_Database/magic_weapons.md#dirge_warhammer) | 무기 | 희귀 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 이름 있는 전리품 — 종 지기 `bell_keeper` |
| [괴수 사냥 글레이브](../07_Item_and_Equipment_Database/magic_weapons.md#beasthunter_glaive) | 무기 | 희귀 | [하루장터](../02_World_and_Maps/lent_market.md): 이름 있는 전리품 — 개 부리는 이 오슬로 `houndmaster` — 조건: `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) |
| [해적의 시미터](../07_Item_and_Equipment_Database/magic_weapons.md#corsairs_scimitar) | 무기 | 희귀 | [종골](../02_World_and_Maps/drowned_bells.md): 이름 있는 전리품 — 인양꾼 라스코 둔 `lasko` — 조건: 꺼짐(`dead_lasko_dunn`) |
| [가시덤불 시미터](../07_Item_and_Equipment_Database/magic_weapons.md#briar_scimitar) | 무기 | 희귀 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 정해진 상자 `terrace_chest` |
| [비탄의 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#lament_staff) | 무기 | 희귀 | [옛 천문관](../02_World_and_Maps/old_observatory.md): 이름 있는 전리품 — 부원장 오스렐 `osrel` |
| [영혼 부름 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#spirit_caller_staff) | 무기 | 희귀 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 저녁의 집 수사 `block_priest_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` |
| [올루네의 작은 종](../07_Item_and_Equipment_Database/magic_accessories.md#olunes_little_bell) | 목걸이 | 희귀 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 물체·상자 `ringer_chest` |
| [종추 망치](../07_Item_and_Equipment_Database/magic_weapons.md#clapper_maul) | 무기 | 희귀 | 대화 [db_pim_bell/broken](../04_Dialogue_Database/db_pim_bell.md#node-broken) 선택지 1 |
| [저녁 종 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#evening_bell_pendant) | 목걸이 | 희귀 | 대화 [db_pim_bell/right](../04_Dialogue_Database/db_pim_bell.md#node-right) 선택지 1 |
| [종장이의 앞치마](../07_Item_and_Equipment_Database/magic_armor.md#founders_apron) | 갑옷 | 희귀 | [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `founder_chest`(잠김 DC 0) |
| [물막이 방패](../07_Item_and_Equipment_Database/magic_armor.md#floodgate_shield) | 방패 | 희귀 | [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `ringer_locker`(잠김 DC 25) |
| [홀씨 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#spore_staff) | 무기 | 희귀 | 대화 [gw_mother/sleep](../04_Dialogue_Database/gw_mother.md#node-sleep) 선택지 1 |
| [꿈의 갓](../07_Item_and_Equipment_Database/magic_accessories.md#dreaming_cap) | 머리 | 희귀 | 대화 [gw_mother/spare](../04_Dialogue_Database/gw_mother.md#node-spare) 선택지 1 |
| [홀씨 방독면](../07_Item_and_Equipment_Database/magic_accessories.md#spore_mask) | 머리 | 희귀 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 물체·상자 `gallery_chest`(잠김 DC 10) |
| [그루샥의 악수](../07_Item_and_Equipment_Database/magic_accessories.md#grushaks_grip) | 마법 물품 | 희귀 | 대화 [gw_grushak_well/moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) 선택지 1 |
| [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) | 반지 | 희귀 | 대화 [lm_ring_talk/start](../04_Dialogue_Database/lm_ring_talk.md#node-start) 선택지 1 |
| [체질꾼의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#sifters_gloves) | 마법 물품 | 희귀 | 대화 [lm_bern/gloves](../04_Dialogue_Database/lm_bern.md#node-gloves) 선택지 1 |
| [모래시계 조합 인장](../07_Item_and_Equipment_Database/magic_accessories.md#guild_seal) | 목걸이 | 희귀 | 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1 |
| [조합장의 셈 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#vayne_cane) | 무기 | 희귀 | 대화 [lm_after/fought](../04_Dialogue_Database/lm_after.md#node-fought) 선택지 1; 대화 [lm_after/burned](../04_Dialogue_Database/lm_after.md#node-burned) 선택지 1 |
| [투기장 유리 곡도](../07_Item_and_Equipment_Database/magic_weapons.md#pit_glass_scimitar) | 무기 | 희귀 | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 1 |
| [느린 칼의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#slowblade_boots) | 마법 물품 | 희귀 | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 2 |
| [개 부리는 이의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#houndmasters_hood) | 머리 | 희귀 | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 3 |
| [간수의 고리](../07_Item_and_Equipment_Database/magic_accessories.md#gaolers_ring) | 반지 | 희귀 | 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1; 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1; 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 |
| [여섯 번 기운 망토](../07_Item_and_Equipment_Database/magic_accessories.md#patched_cloak) | 망토 | 희귀 | 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 |
| [하스트의 판사봉](../07_Item_and_Equipment_Database/magic_weapons.md#judges_gavel) | 무기 | 희귀 | 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 |
| [사형수의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#condemned_hood) | 머리 | 희귀 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 형리 타울 `taul_wild` — 조건: `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1; 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 |
| [저녁밥 전곤](../07_Item_and_Equipment_Database/magic_weapons.md#supper_mace) | 무기 | 희귀 | 대화 [nh_edwin_noon/cover](../04_Dialogue_Database/nh_edwin_noon.md#node-cover) 선택지 1 |
| [깨진 정오](../07_Item_and_Equipment_Database/magic_weapons.md#shard_of_noon) | 무기 | 희귀 | 대화 [nh_edwin_noon/smash](../04_Dialogue_Database/nh_edwin_noon.md#node-smash) 선택지 1 |
| [원장의 볕 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#abbots_sun_gloves) | 마법 물품 | 희귀 | 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1; 대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1 |
| [푸른 비늘 망토](../07_Item_and_Equipment_Database/magic_accessories.md#blue_scale_cloak) | 망토 | 희귀 | 대화 [nh_gert/slain](../04_Dialogue_Database/nh_gert.md#node-slain) 선택지 1 |
| [날개의 부적](../07_Item_and_Equipment_Database/magic_accessories.md#wing_charm) | 목걸이 | 희귀 | 대화 [nh_wyvern/calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) 선택지 1 |
| [해를 세 든 렌즈](../07_Item_and_Equipment_Database/magic_accessories.md#noon_lens) | 목걸이 | 희귀 | [한낮 수도원](../02_World_and_Maps/noonhold.md): 물체·상자 `noon_coffer` |
| [별빛 나침반](../07_Item_and_Equipment_Database/magic_accessories.md#star_compass) | 목걸이 | 희귀 | 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1; 대화 [sw_ain/ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) 선택지 1; 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 |
| [항해사의 외투](../07_Item_and_Equipment_Database/magic_accessories.md#navigators_coat) | 망토 | 희귀 | 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1; 대화 [sw_ain_camp/note](../04_Dialogue_Database/sw_ain_camp.md#node-note) 선택지 1 |
| [별쇠 장검](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_blade) | 무기 | 희귀 | [별배 무덤](../02_World_and_Maps/starwreck.md): 이름 있는 전리품 — 별심장 파수 `heart_warden`; 대화 [sw_warden/stand](../04_Dialogue_Database/sw_warden.md#node-stand) 선택지 1 |
| [별쇠 활](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_bow) | 무기 | 희귀 | [별배 무덤](../02_World_and_Maps/starwreck.md): 이름 있는 전리품 — 별심장 파수 `heart_warden` |
| [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) | 반지 | 희귀 | [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `starheart`; 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 |
| [스며드는 그늘의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlets_of_creeping_shade) | 마법 물품 | 고급 | [바르탄 영지](../02_World_and_Maps/vartan_march.md): 이름 있는 전리품 — 영지 경비 `tithe_guard_0` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [조용한 손끝 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_quiet_fingers) | 마법 물품 | 고급 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 정해진 상자 `den_egg_cache` |
| [가시덤불 사수의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_bramble_archer) | 마법 물품 | 고급 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 이름 있는 전리품 — 고블린 두목 `hollow_boss` |
| [산성 늪 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_acid_wader) | 마법 물품 | 고급 | [종골](../02_World_and_Maps/drowned_bells.md): 이름 있는 전리품 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`) |
| [흔들림 없는 시위 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_steady_draw) | 마법 물품 | 고급 | [언덕길](../02_World_and_Maps/ember_road.md): 정해진 상자 `ledge_lookout_kit` |
| [감싸는 치유의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_mending_shield) | 마법 물품 | 고급 | 상점 「물방앗간 보급」 특별 물건 |
| [희미한 빛의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_pale_glow) | 마법 물품 | 고급 | [한낮 수도원](../02_World_and_Maps/noonhold.md): 정해진 상자 `ledge_chest` |
| [사뿐한 낙하의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_drifting_descent) | 마법 물품 | 고급 | [한낮 수도원](../02_World_and_Maps/noonhold.md): 이름 있는 전리품 — 벼랑의 푸른 어미 `wyvern_mother` — 조건: 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) |
| [무뎌진 사색의 머리띠](../07_Item_and_Equipment_Database/magic_accessories.md#dulled_band_of_thought) | 머리 | 고급 | 상점 「저녁의 집 물품」 특별 물건(신뢰 60↑) |
| [자유 의지의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_free_will) | 머리 | 고급 | [바르탄 영지](../02_World_and_Maps/vartan_march.md): 정해진 상자 `gallery_chest` |
| [엄한 심판자의 가면](../07_Item_and_Equipment_Database/magic_accessories.md#stern_judges_mask) | 머리 | 고급 | [한낮 수도원](../02_World_and_Maps/noonhold.md): 이름 있는 전리품 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) |
| [그늘진 두건](../07_Item_and_Equipment_Database/magic_accessories.md#shadowed_cowl) | 머리 | 고급 | 상점 「레나의 베틀 가게」 특별 물건 |
| [전투 집중의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_battle_focus) | 머리 | 고급 | [별배 무덤](../02_World_and_Maps/starwreck.md): 정해진 상자 `bridge_pack` |
| [빛창 기사 투구](../07_Item_and_Equipment_Database/magic_accessories.md#radiant_lancer_helm) | 머리 | 고급 | 상점 「처마 밑 보따리」 특별 물건 |
| [성큼걸음 반지](../07_Item_and_Equipment_Database/magic_accessories.md#striders_band) | 반지 | 고급 | [언덕길](../02_World_and_Maps/ember_road.md): 이름 있는 전리품 — 재망토 기사 `ashcloak_nw_a` |
| [맑은 눈 반지](../07_Item_and_Equipment_Database/magic_accessories.md#clear_eye_ring) | 반지 | 고급 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 정해진 상자 `overlook_cache` |
| [도약꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#leapers_ring) | 반지 | 고급 | [언덕길](../02_World_and_Maps/ember_road.md): 정해진 상자 `gorge_strongbox` |
| [나그네의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#wayfarers_ring) | 반지 | 고급 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 이름 있는 전리품 — 산적 `toll_boss` |
| [흥정꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#hagglers_ring) | 반지 | 고급 | [바르탄 영지](../02_World_and_Maps/vartan_march.md): 이름 있는 전리품 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [학자의 띠](../07_Item_and_Equipment_Database/magic_accessories.md#scholars_band) | 반지 | 고급 | [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `archive_strongbox`(잠김 DC 20) |
| [거짓 광택의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_false_luster) | 반지 | 고급 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed` |
| [숲지기 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#grovewarden_amulet) | 목걸이 | 고급 | [언덕길](../02_World_and_Maps/ember_road.md): 이름 있는 전리품 — 다이어 울프 `den_alpha` |
| [서리조각 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#rimeshard_amulet) | 목걸이 | 고급 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 이름 있는 전리품 — 흰 이빨 이스킬 `iskil` — 조건: 꺼짐(`dead_iskil`); [종골](../02_World_and_Maps/drowned_bells.md): 정해진 상자 `quarry_chest` |
| [반딧불 로켓](../07_Item_and_Equipment_Database/magic_accessories.md#firefly_locket) | 목걸이 | 고급 | 상점 「마디의 유리 자루」 특별 물건 |
| [벨벳 속삭임 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#velvet_whisper_amulet) | 목걸이 | 고급 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 정해진 상자 `dorm_cellar_box` |
| [조용한 조언의 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#pendant_of_quiet_counsel) | 목걸이 | 고급 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 이름 있는 전리품 — 저녁의 집 수사 `shelter_brother_0` |
| [고무의 전투판](../07_Item_and_Equipment_Database/magic_armor.md#rallying_warboard) | 방패 | 고급 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 정해진 상자 `undercroft_cache` |
| [망꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#lookouts_shield) | 방패 | 고급 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 정해진 상자 `tower_chest` |
| [가시껍질 방패](../07_Item_and_Equipment_Database/magic_armor.md#thornbark_shield) | 방패 | 고급 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 정해진 상자 `gallery_chest` |
| [재기수의 장궁](../07_Item_and_Equipment_Database/magic_weapons.md#ashrider_longbow) | 무기 | 고급 | [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 재망토 기사 `ashcloak_camp_0` |
| [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) | 무기 | 고급 | [종골](../02_World_and_Maps/drowned_bells.md): 이름 있는 전리품 — 인양꾼 라스코 둔 `lasko` — 조건: 꺼짐(`dead_lasko_dunn`); 대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1; 대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1; 대화 [db_lasko/father2](../04_Dialogue_Database/db_lasko.md#node-father2) |
| [쉰두 번째 반지](../07_Item_and_Equipment_Database/magic_accessories.md#drowned_ring) | 반지 | 고급 | [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `street_chest`(잠김 DC 15) |
| [둑지기 장화](../07_Item_and_Equipment_Database/magic_accessories.md#dam_keepers_boots) | 마법 물품 | 고급 | 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1; 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 |
| [회색 귀 부적](../07_Item_and_Equipment_Database/magic_accessories.md#greyear_charm) | 목걸이 | 고급 | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 물체·상자 `well_box`(잠김 DC 15) |
| [천 계단 샌들](../07_Item_and_Equipment_Database/magic_accessories.md#thousand_step_sandals) | 마법 물품 | 고급 | 대화 [nh_hesta/home](../04_Dialogue_Database/nh_hesta.md#node-home) 선택지 1 |
| [별빛 갈고리칼](../07_Item_and_Equipment_Database/magic_weapons.md#star_cutter) | 무기 | 고급 | [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `bridge_pack`(잠김 DC 15) |
| [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) | 마법 물품 | 일반 | 대화 [sq_midge/trade](../04_Dialogue_Database/sq_midge.md#node-trade); 대화 [sq_midge/ankle](../04_Dialogue_Database/sq_midge.md#node-ankle); 대화 [sq_midge/hat](../04_Dialogue_Database/sq_midge.md#node-hat); 대화 [sq_midge/coin](../04_Dialogue_Database/sq_midge.md#node-coin); 대화 [sq_midge/food](../04_Dialogue_Database/sq_midge.md#node-food); 대화 [sq_midge/scare](../04_Dialogue_Database/sq_midge.md#node-scare) |

## 본편에서 얻는 길이 없는 아이템

| 아이템 | 종류 | 등급 | 값 |
|---|---|---|---|
| [사프란 쌀 스튜](../07_Item_and_Equipment_Database/item_food.md#saffron_rice_stew) | 음식(야영 보급) | 일반 | 20 |
| [소고기 통구이](../07_Item_and_Equipment_Database/item_food.md#roast_beef_joint) | 음식(야영 보급) | 일반 | 20 |
| [항구식 으깬 요리](../07_Item_and_Equipment_Database/item_food.md#harbor_mash) | 음식(야영 보급) | 일반 | 15 |
| [항구식 해물 스튜](../07_Item_and_Equipment_Database/item_food.md#harbor_seafood_stew) | 음식(야영 보급) | 일반 | 15 |
| [든든한 저녁상](../07_Item_and_Equipment_Database/item_food.md#hearty_dinner) | 음식(야영 보급) | 일반 | 15 |
| [돼지고기 구이](../07_Item_and_Equipment_Database/item_food.md#roast_pork) | 음식(야영 보급) | 일반 | 15 |
| [칠면조 구이](../07_Item_and_Equipment_Database/item_food.md#roast_turkey) | 음식(야영 보급) | 일반 | 15 |
| [선지 소시지 접시](../07_Item_and_Equipment_Database/item_food.md#black_pudding_platter) | 음식(야영 보급) | 일반 | 12 |
| [얼룩 호박](../07_Item_and_Equipment_Database/item_food.md#carnival_squash) | 음식(야영 보급) | 일반 | 12 |
| [큰 물고기](../07_Item_and_Equipment_Database/item_food.md#large_fish) | 음식(야영 보급) | 일반 | 10 |
| [향긋한 버섯 스튜](../07_Item_and_Equipment_Database/item_food.md#fragrant_fungus_stew) | 음식(야영 보급) | 일반 | 10 |
| [가마우지 구이](../07_Item_and_Equipment_Database/item_food.md#grilled_cormorant) | 음식(야영 보급) | 일반 | 10 |
| [감자 스콘 접시](../07_Item_and_Equipment_Database/item_food.md#potato_scone_platter) | 음식(야영 보급) | 일반 | 10 |
| [생 스테이크](../07_Item_and_Equipment_Database/item_food.md#raw_steak) | 음식(야영 보급) | 일반 | 10 |
| [햇살 멜론](../07_Item_and_Equipment_Database/item_food.md#sunmelon) | 음식(야영 보급) | 일반 | 10 |
| [염소고기](../07_Item_and_Equipment_Database/item_food.md#chevon) | 음식(야영 보급) | 일반 | 8 |
| [스테이크 구이](../07_Item_and_Equipment_Database/item_food.md#grilled_steak) | 음식(야영 보급) | 일반 | 8 |
| [양배추](../07_Item_and_Equipment_Database/item_food.md#cabbage) | 음식(야영 보급) | 일반 | 7 |
| [바닷가 해물 수프](../07_Item_and_Equipment_Database/item_food.md#coastal_seafood_soup) | 음식(야영 보급) | 일반 | 7 |
| [애호박](../07_Item_and_Equipment_Database/item_food.md#courgette) | 음식(야영 보급) | 일반 | 7 |
| [양상추](../07_Item_and_Equipment_Database/item_food.md#head_of_lettuce) | 음식(야영 보급) | 일반 | 7 |
| [탁한 스튜](../07_Item_and_Equipment_Database/item_food.md#murky_stew) | 음식(야영 보급) | 일반 | 7 |
| [북부식 스튜](../07_Item_and_Equipment_Database/item_food.md#northern_stew) | 음식(야영 보급) | 일반 | 7 |
| [매운 새우 수프](../07_Item_and_Equipment_Database/item_food.md#spicy_shrimp_soup) | 음식(야영 보급) | 일반 | 7 |
| [당밀 타르트](../07_Item_and_Equipment_Database/item_food.md#treacle_tart) | 음식(야영 보급) | 일반 | 7 |
| [채소 맑은국](../07_Item_and_Equipment_Database/item_food.md#vegetable_broth) | 음식(야영 보급) | 일반 | 7 |
| [통닭](../07_Item_and_Equipment_Database/item_food.md#whole_chicken) | 음식(야영 보급) | 일반 | 6 |
| [푸른곰팡이 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#blue_cheese_wheel) | 음식(야영 보급) | 일반 | 5 |
| [과일 죽](../07_Item_and_Equipment_Database/item_food.md#fruit_porridge) | 음식(야영 보급) | 일반 | 5 |
| [벌집 꿀](../07_Item_and_Equipment_Database/item_food.md#honeycomb) | 음식(야영 보급) | 일반 | 5 |
| [양파 수프](../07_Item_and_Equipment_Database/item_food.md#onion_soup) | 음식(야영 보급) | 일반 | 5 |
| [감자 죽](../07_Item_and_Equipment_Database/item_food.md#potato_porridge) | 음식(야영 보급) | 일반 | 5 |
| [불맛 닭고기 소시지](../07_Item_and_Equipment_Database/item_food.md#fire_spiced_chicken_sausages) | 음식(야영 보급) | 일반 | 3 |
| [감자](../07_Item_and_Equipment_Database/item_food.md#potato) | 음식(야영 보급) | 일반 | 3 |
| [푸른갓 버섯](../07_Item_and_Equipment_Database/item_food.md#bluecap) | 음식(야영 보급) | 일반 | 2 |
| [고추냉이](../07_Item_and_Equipment_Database/item_food.md#horseradish) | 음식(야영 보급) | 일반 | 2 |
| [먹다 남은 사과](../07_Item_and_Equipment_Database/item_food.md#half_eaten_apple) | 음식(야영 보급) | 일반 | 1 |
| [상한 당밀 타르트](../07_Item_and_Equipment_Database/item_food.md#spoiled_treacle_tart) | 음식(야영 보급) | 일반 | 1 |
| [드라이 화이트 와인](../07_Item_and_Equipment_Database/item_food.md#dry_white_wine) | 음식(야영 보급) | 일반 | 6 |
| [호박빛 에일](../07_Item_and_Equipment_Database/item_food.md#amber_ale) | 음식(야영 보급) | 일반 | 6 |
| [항구 레드 와인](../07_Item_and_Equipment_Database/item_food.md#harbor_red_wine) | 음식(야영 보급) | 일반 | 6 |
| [한낮 리큐어](../07_Item_and_Equipment_Database/item_food.md#noon_liqueur) | 음식(야영 보급) | 일반 | 6 |
| [아이스 와인](../07_Item_and_Equipment_Database/item_food.md#ice_wine) | 음식(야영 보급) | 일반 | 6 |
| [뱃사람 위스키](../07_Item_and_Equipment_Database/item_food.md#sailors_whiskey) | 음식(야영 보급) | 일반 | 6 |
| [빈티지 진판델](../07_Item_and_Equipment_Database/item_food.md#vintage_zinfandel) | 음식(야영 보급) | 일반 | 6 |
| [용 볼빛 로제](../07_Item_and_Equipment_Database/item_food.md#dragon_blush_wine) | 음식(야영 보급) | 일반 | 6 |
| [디저트 와인](../07_Item_and_Equipment_Database/item_food.md#dessert_wine) | 음식(야영 보급) | 일반 | 4 |
| [와인](../07_Item_and_Equipment_Database/item_food.md#wine) | 음식(야영 보급) | 일반 | 4 |
| [황혼 와인](../07_Item_and_Equipment_Database/item_food.md#dusk_wine) | 음식(야영 보급) | 일반 | 1 |
| [늪지 와인](../07_Item_and_Equipment_Database/item_food.md#marsh_wine) | 음식(야영 보급) | 일반 | 1 |
| [싸구려 진판델](../07_Item_and_Equipment_Database/item_food.md#cheap_zinfandel) | 음식(야영 보급) | 일반 | 1 |
| [치료 물약](../07_Item_and_Equipment_Database/item_potion.md#remedial_potion) | 물약 | 고급 | 25 |
| [산 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_acid_resistance) | 물약 | 일반 | 10 |
| [광휘 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_radiant_resistance) | 물약 | 일반 | 10 |
| [황토 젤리 점액](../07_Item_and_Equipment_Database/item_gear.md#ochre_jelly_slime) | 도구·잡화 | 일반 | 10 |
| [번개 줄기](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_lightning) | 도구·잡화 | 일반 | 10 |
| [울리는 천둥 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_roaring_thunder) | 도구·잡화 | 고급 | 20 |
| [비탄의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_sorrow) | 도구·잡화 | 고급 | 20 |
| [꿰뚫는 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_piercing) | 도구·잡화 | 일반 | 10 |
| [미늘 화살](../07_Item_and_Equipment_Database/item_gear.md#barbed_arrow) | 도구·잡화 | 일반 | 10 |
| [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) | 도구·잡화 | 고급 | 20 |
| [구조물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_construct_slaying) | 도구·잡화 | 고급 | 10 |
| [원소 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_elemental_slaying) | 도구·잡화 | 고급 | 20 |
| [주문 두루마리: 산성 화살](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_acid_arrow) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 원조](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_aid) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 망자 조종](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_animate_dead) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 비전 자물쇠](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_arcane_lock) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 액운](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bane) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 희망의 등불](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_beacon_of_hope) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 실명/난청](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_blindness_deafness) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 점멸](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_blink) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 흐릿함](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_blur) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 불타는 손길](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_burning_hands) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 감정 진정](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_calm_emotions) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 인간형 매혹](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_charm_person) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 오색 보주](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_chromatic_orb) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 색채 분사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_color_spray) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 명령](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_command) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 주문 방해](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_counterspell) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 물 생성 또는 제거](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_create_or_destroy_water) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 암흑](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_darkness) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 암시야](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_darkvision) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 생각 탐지](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_detect_thoughts) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 변장](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_disguise_self) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 능력 강화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_enhance_ability) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 확대/축소](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_enlarge_reduce) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 신속 후퇴](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_expeditious_retreat) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 거짓 목숨](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_false_life) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 공포](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fear) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 깃털 낙하](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_feather_fall) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 소환수 찾기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_find_familiar) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 화염 구체](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flaming_sphere) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 안개 구름](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fog_cloud) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 결계 문양](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_glyph_of_warding) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 기름칠](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_grease) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 유도 화살](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_guiding_bolt) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 돌풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_gust_of_wind) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 가속](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_haste) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 치유의 단어](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_healing_word) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 지옥의 질책](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hellish_rebuke) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 끔찍한 웃음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hideous_laughter) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 인간형 포박](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hold_person) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 얼음 칼](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ice_knife) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 상처 유발](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_inflict_wounds) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 투명화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_invisibility) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 개방](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_knock) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 번개 줄기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lightning_bolt) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 활보](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_longstrider) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 마법사 갑옷](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_mage_armor) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 마법 무기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_magic_weapon) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 다중 치유의 단어](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_mass_healing_word) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 거울 분신](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_mirror_image) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 신출귀몰](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_pass_without_trace) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 치유의 기도](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_prayer_of_healing) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 에너지 보호](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_protection_from_energy) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 선악 보호](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_protection_from_evil_and_good) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 약화 광선](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ray_of_enfeeblement) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 저주 해제](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_remove_curse) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 작열 광선](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_scorching_ray) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 투명체 감지](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_see_invisibility) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 산산조각](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_shatter) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 신앙의 방패](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_shield_of_faith) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 진눈깨비 폭풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sleet_storm) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 감속](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_slow) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 동물과 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_animals) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 망자와 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_dead) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 영혼 수호자](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_spirit_guardians) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 영적 무기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_spiritual_weapon) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 악취 구름](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_stinking_cloud) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 천둥파](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_thunderwave) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 흡혈의 손길](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_vampiric_touch) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 수호의 결속](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_warding_bond) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 거미줄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_web) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 사냥꾼의 표식](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hunters_mark) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 맛있는 열매](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_goodberry) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 가시밭](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_spike_growth) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 신성한 강타](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_divine_smite) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 작열의 강타](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_searing_smite) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 불협화음의 속삭임](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_dissonant_whispers) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 저주](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hex) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 검은 촉수](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_black_tentacles) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 죽음 방비](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_death_ward) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 화염 방패](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fire_shield) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 자유 이동](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_freedom_of_movement) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 환영 살해자](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_phantasmal_killer) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 바위 피부](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_stoneskin) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 화염 벽](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_wall_of_fire) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 숲 정령 소환](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_conjure_woodland_beings) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 죽음의 구름](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cloudkill) | 주문 두루마리 | 희귀 | 290 |
| [주문 두루마리: 선악 해제](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_dispel_evil_and_good) | 주문 두루마리 | 희귀 | 290 |
| [주문 두루마리: 화염 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flame_strike) | 주문 두루마리 | 희귀 | 290 |
| [주문 두루마리: 괴물 포박](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_hold_monster) | 주문 두루마리 | 희귀 | 290 |
| [주문 두루마리: 곤충 떼](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_insect_plague) | 주문 두루마리 | 희귀 | 290 |
| [주문 두루마리: 다중 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_mass_cure_wounds) | 주문 두루마리 | 희귀 | 290 |
| [주문 두루마리: 서리 갑주](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_rime_mantle) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 결투 강요](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_binding_challenge) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 분노 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_wrath_strike) | 주문 두루마리 | 일반 | 50 |
| [주문 두루마리: 광휘 낙인](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_radiant_brand) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 칼날 회오리](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_whirling_blades) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 광기의 관](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_maddening_crown) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 매료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_enthrall) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 화염 검](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flame_blade) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 금속 가열](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_heat_metal) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 달빛](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_moonbeam) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 환영력](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_phantasmal_force) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 그늘 칼날](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_gloom_blade) | 주문 두루마리 | 고급 | 80 |
| [주문 두루마리: 섬광 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_glare_strike) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 낙뢰 소환](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_call_lightning) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 강철 세례](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_steel_barrage) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 열성의 망토](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_zealots_mantle) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 죽은 듯한 잠](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_deathly_repose) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 허공의 굶주림](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_void_hunger) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 폭풍 화살](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_storm_arrow) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 식물 성장](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_plant_growth) | 주문 두루마리 | 고급 | 140 |
| [주문 두루마리: 휘감는 덩굴](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_strangling_vine) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 정신 충격 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_mind_jolt_strike) | 주문 두루마리 | 희귀 | 200 |
| [주문 두루마리: 추방 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_exile_strike) | 주문 두루마리 | 희귀 | 290 |
| [간장 한 국자](../07_Item_and_Equipment_Database/item_misc.md#soy_dregs) | 이야기 물건 | 일반 | 0 |
| [꺼지지 않는 불씨](../07_Item_and_Equipment_Database/item_material.md#ember_core) | 연금술 재료 | 일반 | 9 |
| [흐르는 물방울](../07_Item_and_Equipment_Database/item_material.md#water_core) | 연금술 재료 | 일반 | 9 |
| [두근거리는 돌](../07_Item_and_Equipment_Database/item_material.md#earth_core) | 연금술 재료 | 일반 | 9 |
| [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) | simple_melee | — | 10 |
| [다트](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dart) | simple_ranged | — | 0.05 |
| [전투도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#battleaxe) | martial_melee | — | 50 |
| [도리깨](../07_Item_and_Equipment_Database/basic_weapons_armor.md#flail) | martial_melee | — | 50 |
| [글레이브](../07_Item_and_Equipment_Database/basic_weapons_armor.md#glaive) | martial_melee | — | 65 |
| [대형 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#maul) | martial_melee | — | 30 |
| [모닝스타](../07_Item_and_Equipment_Database/basic_weapons_armor.md#morningstar) | martial_melee | — | 50 |
| [장창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#pike) | martial_melee | — | 20 |
| [레이피어](../07_Item_and_Equipment_Database/basic_weapons_armor.md#rapier) | martial_melee | — | 65 |
| [전쟁 곡괭이](../07_Item_and_Equipment_Database/basic_weapons_armor.md#war_pick) | martial_melee | — | 50 |
| [징 박은 가죽 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#studded_leather_armor) | light | — | 100 |
| [생가죽 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#hide_armor) | medium | — | 60 |
| [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) | medium | — | 100 |
| [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) | medium | — | 180 |
| [고리 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#ring_mail) | heavy | — | 100 |
| [사슬 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#chain_mail) | heavy | — | 130 |
| [부목 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#splint_armor) | heavy | — | 240 |
| [판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#plate_armor) | heavy | — | 400 |
