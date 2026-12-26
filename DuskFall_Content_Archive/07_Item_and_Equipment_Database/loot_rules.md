# 전리품 표와 품(소매치기)

표는 몬스터 종류·정체·고장이 맞으면 모두 굴린다. 굴림 시드가 맵과 인물 이름이라 결과는 매번 같다(`scripts/rules/loot.gd:28`).

## 전리품 표

### bandits

몬스터 bandit, tithe_collector, bandit_captain, broker_trick, salvage_diver, lasko_dunn · 정체 — · 맵 — · `data/content/loot_tables.json:5`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 2~9 |
| [찢어진 현상 전단](../07_Item_and_Equipment_Database/item_material.md#torn_bounty) | 35% | 1~1 |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 25% | 1~1 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 20% | 1~1 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 8% | 1~1 |

### captains

몬스터 bandit_captain, goblin_boss, ashcloak_veteran, hourglass_guard, sand_weigher · 정체 — · 맵 — · `data/content/loot_tables.json:41`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 40% | 1~1 |

### soldiers

몬스터 vartan_guard, ashcloak_knight, ashcloak_veteran, hobgoblin_warrior, sayra_bell, marok_els · 정체 — · 맵 — · `data/content/loot_tables.json:58`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 3~12 |
| [병사의 허리띠 고리](../07_Item_and_Equipment_Database/item_material.md#soldier_buckle) | 60% | 1~1 |
| [기사의 인장 반지](../07_Item_and_Equipment_Database/item_material.md#knight_signet) | 20% | 1~1 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 15% | 1~1 |

### vartan_pay

몬스터 vartan_guard, odric_vartan · 정체 — · 맵 — · `data/content/loot_tables.json:90`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [바르탄 급료표](../07_Item_and_Equipment_Database/item_material.md#vartan_scrip) | 60% | 1~1 |

### clergy

몬스터 priest, priest_acolyte, noon_acolyte, noon_warden, abbot_harun, serei_dahm, cultist, cultist_fanatic · 정체 — · 맵 — · `data/content/loot_tables.json:104`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 70% | 2~8 |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 60% | 1~1 |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 35% | 1~1 |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 12% | 1~1 |

### mages

몬스터 dusk_mage, court_mage, osrel · 정체 — · 맵 — · `data/content/loot_tables.json:138`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 80% | 4~14 |
| [주문서 낱장](../07_Item_and_Equipment_Database/item_material.md#loose_pages) | 60% | 1~1 |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 50% | 1~1 |
| [주문 두루마리: 마력탄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_magic_missile) | 12% | 1~1 |
| [주문 두루마리: 방패](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_shield) | 12% | 1~1 |

### guild

몬스터 hourglass_guard, sand_weigher, debtor_blade, pit_houndmaster, salome_vayne, hadan_slowblade · 정체 — · 맵 — · `data/content/loot_tables.json:171`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 5~16 |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 50% | 1~1 |
| [흘린 한 시간](../07_Item_and_Equipment_Database/item_material.md#lost_hour) | 20% | 1~1 |

### poor

몬스터 commoner · 정체 — · 맵 — · `data/content/loot_tables.json:199`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 70% | 1~4 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 20% | 1~1 |

### goblins

몬스터 goblin_minion, goblin_warrior, goblin_boss, kobold_warrior · 정체 — · 맵 — · `data/content/loot_tables.json:218`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 60% | 1~4 |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 60% | 1~1 |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 25% | 1~1 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 10% | 1~1 |

### wolves

몬스터 wolf, dire_wolf, worg, companion_wolf · 정체 — · 맵 — · `data/content/loot_tables.json:248`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [늑대 가죽](../07_Item_and_Equipment_Database/item_material.md#wolf_pelt) | 70% | 1~1 |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 40% | 1~1 |

### spiders

몬스터 giant_spider · 정체 — · 맵 — · `data/content/loot_tables.json:268`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 70% | 1~1 |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 40% | 1~1 |

### beasts

몬스터 brown_bear, cave_aurochs, giant_badger, panther, saber_toothed_tiger, crested_saurian, owlbear · 정체 — · 맵 — · `data/content/loot_tables.json:285`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [늑대 가죽](../07_Item_and_Equipment_Database/item_material.md#wolf_pelt) | 50% | 1~1 |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 70% | 1~1 |
| [생 스테이크](../07_Item_and_Equipment_Database/item_food.md#raw_steak) | 40% | 1~1 |

### dragons

몬스터 wyvern, noonhold_wyvern, young_white_dragon, young_green_dragon, young_red_dragon · 정체 — · 맵 — · `data/content/loot_tables.json:312`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 100% | 1~1 |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 70% | 1~1 |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 100% | 2~3 |

### undead

몬스터 — · 정체 undead · 맵 — · `data/content/loot_tables.json:339`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 50% | 1~2 |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 45% | 1~1 |

### shades

몬스터 long_shadow, deep_shadow, amber_wraith, warren_shade, dusk_hound · 정체 — · 맵 — · `data/content/loot_tables.json:358`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 35% | 1~1 |

### gaolers

몬스터 lg_turnkey, lg_chainman, lg_drowned_convict, lg_bask · 정체 — · 맵 — · `data/content/loot_tables.json:375`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [날을 센 나무패](../07_Item_and_Equipment_Database/item_material.md#gaol_tally) | 50% | 1~1 |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 60% | 2~8 |

### elementals

몬스터 fire_elemental · 정체 — · 맵 — · `data/content/loot_tables.json:397`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [꺼지지 않는 불씨](../07_Item_and_Equipment_Database/item_material.md#ember_core) | 100% | 1~1 |

### water

몬스터 water_elemental · 정체 — · 맵 — · `data/content/loot_tables.json:410`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [흐르는 물방울](../07_Item_and_Equipment_Database/item_material.md#water_core) | 100% | 1~1 |

### earth

몬스터 earth_elemental · 정체 — · 맵 — · `data/content/loot_tables.json:423`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [두근거리는 돌](../07_Item_and_Equipment_Database/item_material.md#earth_core) | 100% | 1~1 |

### constructs

몬스터 — · 정체 construct · 맵 — · `data/content/loot_tables.json:436`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 60% | 1~1 |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 45% | 1~1 |

### fungi

몬스터 — · 정체 plant · 맵 — · `data/content/loot_tables.json:453`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 75% | 1~2 |

### hounds

몬스터 glass_hound, star_mite · 정체 — · 맵 — · `data/content/loot_tables.json:468`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [별쇠 부스러기](../07_Item_and_Equipment_Database/item_material.md#star_iron_crumb) | 40% | 1~1 |

### ogres

몬스터 ogre, troll, gnoll_warrior, bugbear_warrior · 정체 — · 맵 — · `data/content/loot_tables.json:482`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 4~15 |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 60% | 1~1 |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 30% | 1~1 |

### region_hills

몬스터 — · 정체 — · 맵 ashbrook_vale, ember_road, hill_path · `data/content/loot_tables.json:508`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 15% | 1~1 |

### region_march

몬스터 — · 정체 — · 맵 vartan_march · `data/content/loot_tables.json:523`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [병사의 허리띠 고리](../07_Item_and_Equipment_Database/item_material.md#soldier_buckle) | 15% | 1~1 |

### region_amber

몬스터 — · 정체 — · 맵 amber_fields, amber_garden, seventh_gate, olune_sanctum, house_of_evening · `data/content/loot_tables.json:536`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 15% | 1~1 |

### region_bells

몬스터 — · 정체 — · 맵 drowned_bells · `data/content/loot_tables.json:553`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [젖은 종 부스러기](../07_Item_and_Equipment_Database/item_material.md#bell_chip) | 15% | 1~1 |

### region_noon

몬스터 — · 정체 — · 맵 noonhold · `data/content/loot_tables.json:566`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [한낮 유리](../07_Item_and_Equipment_Database/item_material.md#noon_glass) | 15% | 1~1 |

### region_stars

몬스터 — · 정체 — · 맵 starwreck, old_observatory · `data/content/loot_tables.json:579`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [별쇠 부스러기](../07_Item_and_Equipment_Database/item_material.md#star_iron_crumb) | 15% | 1~1 |

### region_lent

몬스터 — · 정체 — · 맵 lent_market · `data/content/loot_tables.json:593`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [흘린 한 시간](../07_Item_and_Equipment_Database/item_material.md#lost_hour) | 15% | 1~1 |

### region_gaol

몬스터 — · 정체 — · 맵 lightless_gaol · `data/content/loot_tables.json:606`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [날을 센 나무패](../07_Item_and_Equipment_Database/item_material.md#gaol_tally) | 15% | 1~1 |

### region_warren

몬스터 — · 정체 — · 맵 greyear_warren · `data/content/loot_tables.json:619`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 15% | 1~1 |

### region_king

몬스터 — · 정체 — · 맵 calledan, gnomon · `data/content/loot_tables.json:632`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [해시계 조각](../07_Item_and_Equipment_Database/item_material.md#sundial_splinter) | 15% | 1~1 |

## 품(소매치기)

### folk

사람 — · 세력 — · 몬스터 commoner · 들켰을 때 `report` · `data/content/pockets.json:5`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 3~14 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 40% | 1~1 |

### poor

사람 — · 세력 refugees, pilgrims, stilts, eaves · 몬스터 — · 들켰을 때 `fear` · `data/content/pockets.json:26`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 1~4 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 50% | 1~1 |

### clergy

사람 — · 세력 — · 몬스터 priest_acolyte, priest · 들켰을 때 `report` · `data/content/pockets.json:50`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 6~18 |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 35% | 1~1 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 30% | 1~1 |

### guards

사람 — · 세력 — · 몬스터 vartan_guard, ashcloak_veteran, hourglass_guard, sand_weigher · 들켰을 때 `report` · `data/content/pockets.json:78`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 10~30 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 40% | 1~1 |

### market

사람 — · 세력 lm_folk, lm_guild · 몬스터 — · 들켰을 때 `blackmail` · `data/content/pockets.json:102`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 15~60 |
| [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) | 25% | 1~1 |

### trick

사람 trick, trick_knife_0, trick_knife_1 · 세력 — · 몬스터 — · 들켰을 때 `recruit` · `data/content/pockets.json:124`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 40~90 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 100% | 1~1 |
| [연기 화약 폭탄](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_bomb) | 100% | 1~1 |

### pit

사람 berge, riser_0, riser_1, riser_2 · 세력 — · 몬스터 — · 들켰을 때 `violent` · `data/content/pockets.json:151`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 30~70 |
| [언덕 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_hill_giant_strength) | 60% | 1~1 |

### vello

사람 vello · 세력 — · 몬스터 — · 들켰을 때 `blackmail` · `data/content/pockets.json:175`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 80~140 |
| [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) | 100% | 2~3 |

쪽지(시간 모래 한 줌): 장부 조각 하나가 딸려 나왔다. '살로메 — 하루, 아직 안 갚음.' 조합장의 글씨다.

### halda

사람 halda · 세력 — · 몬스터 — · 들켰을 때 `report` · `data/content/pockets.json:202`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 12~20 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 100% | 2~2 |

쪽지(빨간 사과): 사과를 싼 종이에 적혀 있다. '다음 종에는 마흔둘. 자루는 서른.' 나누어 줄 몫을 세던 종이다.

### orel

사람 orel · 세력 — · 몬스터 — · 들켰을 때 `blackmail` · `data/content/pockets.json:229`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 25~40 |
| [수면 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_sleep) | 100% | 1~2 |

쪽지(수면 물약): 약병에 이름표가 붙어 있다. '오렐, 잠이 오지 않을 때.' 재우는 사람도 잠을 못 이룬다.

### renna

사람 renna · 세력 — · 몬스터 — · 들켰을 때 `report` · `data/content/pockets.json:256`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 20~35 |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 100% | 1~1 |

### lasko

사람 lasko · 세력 — · 몬스터 — · 들켰을 때 `recruit` · `data/content/pockets.json:276`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 40~80 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 100% | 2~2 |

### divers

사람 — · 세력 salvagers · 몬스터 — · 들켰을 때 `violent` · `data/content/pockets.json:296`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 8~22 |

### odd_gardener

사람 gardener · 세력 — · 몬스터 — · 들켰을 때 `report` · `data/content/pockets.json:311`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 2~5 |
| [기본 독](../07_Item_and_Equipment_Database/item_gear.md#basic_poison) | 100% | 1~1 |

쪽지(기본 독): 원예용이라고 적혀 있다. 글씨가 너무 정성스럽다.

### prisoners

사람 — · 세력 lg_prisoners · 몬스터 — · 들켰을 때 `fear` · `data/content/pockets.json:338`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 0~2 |

### turnkey

사람 — · 세력 — · 몬스터 lg_turnkey, lg_chainman · 들켰을 때 `violent` · `data/content/pockets.json:353`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 6~16 |

### goblins

사람 — · 세력 greyears, settled_goblins · 몬스터 — · 들켰을 때 `recruit` · `data/content/pockets.json:369`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 1~6 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 50% | 1~1 |

### madi

사람 madi · 세력 — · 몬스터 — · 들켰을 때 `report` · `data/content/pockets.json:391`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 20~45 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 100% | 1~1 |

### noon

사람 — · 세력 noon_monks, noon_gate · 몬스터 — · 들켰을 때 `report` · `data/content/pockets.json:411`

| 아이템 | 확률 | 수량 |
|---|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 100% | 4~10 |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 50% | 1~1 |
