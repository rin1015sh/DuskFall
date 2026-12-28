# 상점

가격 배율 P = max(1, 2.5 − 설득 보너스×0.1 − 난이도 보정 − 태도×0.005), 사는 값 = 값×P(올림), 파는 값 = 값÷P(내림). 평판 단계마다 5% 할인. 근거 `scripts/rules/shop.gd:1`.

## 캠프 보급관

`camp_quartermaster` · 금화 500 · 어디서나 문을 연다. 대신 별난 물건은 많지 않다. · 원본 `data/content/shops.json:5`

여는 곳: 대화 [camp_keeper/greet](../04_Dialogue_Database/camp_keeper.md#node-greet) 선택지 3 · 주인: — · 장물 취급(반값)

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 4 | 10 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 1 | 16 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 4 | 10 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 1 | 40 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 4 | 5 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 6 | 3 |
| [맥주 한 잔](../07_Item_and_Equipment_Database/item_food.md#mug_of_beer) | 3 | 1 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 2 | 25 |
| [함정 해체 도구](../07_Item_and_Equipment_Database/item_tool.md#trap_disarm_kit) | 2 | 25 |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 2 | 13 |
| [산 약병](../07_Item_and_Equipment_Database/item_gear.md#acid_vial) | 2 | 16 |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 1 | 20 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 3 | 7 |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 2 | 13 |
| [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) | 1 | 13 |
| [언덕 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_hill_giant_strength) | 1 | 30 |
| [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) | 5 | 10 |
| [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) | 5 | 10 |
| [기본 독](../07_Item_and_Equipment_Database/item_gear.md#basic_poison) | 2 | 20 |
| [연기 화약 폭탄](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_bomb) | 1 | 30 |
| [주문 두루마리: 방패](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_shield) | 1 | 50 |
| [주문 두루마리: 축복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bless) | 1 | 50 |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 1 | 16 |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 1 | 30 |
| [소검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortsword) | 1 | 16 |
| [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) | 1 | 40 |
| [손도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#handaxe) | 2 | 16 |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 1 | 16 |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 1 | 30 |
| [가죽 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#leather_armor) | 1 | 40 |
| [사슬 셔츠](../07_Item_and_Equipment_Database/basic_weapons_armor.md#chain_shirt) | 1 | 50 |
| [방패](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shield) | 1 | 10 |

무작위 마법 진열: 3개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["common", "uncommon", "rare"], "9": ["common", "uncommon", "rare", "very_rare"]} — 종이 울리면 바뀐다.

## 물방앗간 보급

`shop_mill` · 금화 250 · 음식과 약초. 셈은 느리지만 틀리지 않는다. · 원본 `data/content/shops.json:169`

여는 곳: 대화 [halda_mill/greet](../04_Dialogue_Database/halda_mill.md#node-greet) 선택지 1; 대화 [ose_healer/heir](../04_Dialogue_Database/ose_healer.md#node-heir); 대화 [ose_healer/halda_gone](../04_Dialogue_Database/ose_healer.md#node-halda_gone) · 주인: halda · 공동체 물방앗간 사람들

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 3 | 10 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 6 | 5 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 6 | 3 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 2 | 10 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 1 | 40 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 3 | 7 |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 2 | 20 |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 1 | 13 |
| [당근](../07_Item_and_Equipment_Database/item_food.md#carrot) | 4 | 3 |
| [차](../07_Item_and_Equipment_Database/item_food.md#tea) | 3 | 3 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [감싸는 치유의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_mending_shield) | 처음부터 |
| [지켜진 의지의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_the_guarded_will) | 신뢰 60 이상 |

## 저녁의 집 물품

`shop_house` · 금화 900 · 잠과 독과 성물. · 원본 `data/content/shops.json:237`

여는 곳: 대화 [orel_house_shop/greet](../04_Dialogue_Database/orel_house_shop.md#node-greet) 선택지 1 · 주인: orel · 공동체 저녁의 집

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 4 | 10 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 2 | 16 |
| [수면 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_sleep) | 3 | 25 |
| [주문 두루마리: 수면](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sleep) | 2 | 50 |
| [기본 독](../07_Item_and_Equipment_Database/item_gear.md#basic_poison) | 3 | 20 |
| [어둠 엘프 독](../07_Item_and_Equipment_Database/item_gear.md#dark_elf_poison) | 1 | 30 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 4 | 10 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 2 | 40 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [무덤뼈 관](../07_Item_and_Equipment_Database/magic_accessories.md#gravebone_crown) | 처음부터 |
| [무뎌진 사색의 머리띠](../07_Item_and_Equipment_Database/magic_accessories.md#dulled_band_of_thought) | 신뢰 60 이상 |

무작위 마법 진열: 4개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["common", "uncommon", "rare"], "9": ["common", "uncommon", "rare", "very_rare"]}, 칸 amulet, head, ring — 종이 울리면 바뀐다.

## 느린 해 여관 물건

`shop_calledan` · 금화 1600 · 도시 장비와 두루마리. · 원본 `data/content/shops.json:322`

여는 곳: 대화 [calledan_inn_halda/shop](../04_Dialogue_Database/calledan_inn_halda.md#node-shop); 대화 [calledan_inn_merchant/shop](../04_Dialogue_Database/calledan_inn_merchant.md#node-shop); 대화 [calledan_inn_orel/shop](../04_Dialogue_Database/calledan_inn_orel.md#node-shop) · 주인: — · 공동체 칼레단 사람들

| 물건 | 수량 | 기본값 |
|---|---|---|
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 4 | 16 |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 3 | 25 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 2 | 40 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 4 | 10 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 6 | 5 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 4 | 7 |
| [주문 두루마리: 소생](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_revivify) | 2 | 140 |
| [주문 두루마리: 햇빛](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_daylight) | 2 | 140 |
| [주문 두루마리: 상급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_restoration) | 1 | 290 |
| [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) | 1 | 30 |
| [언데드 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_undead_slaying) | 4 | 20 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 2 | 25 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [주문결속 방패](../07_Item_and_Equipment_Database/magic_armor.md#spellbinders_shield) | 처음부터 |
| [열성 기사의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#mantle_of_the_zealous_knight) | 신뢰 60 이상 |

무작위 마법 진열: 6개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["uncommon", "rare"], "9": ["uncommon", "rare", "very_rare"]}, 칸 weapon, armor, cloak — 종이 울리면 바뀐다.

## 이름 없는 가게

`shop_fence` · 금화 900 · 훔친 물건을 반값에 산다. 얼굴은 외우지 않는다. · 원본 `data/content/shops.json:418`

여는 곳: 대화 [calledan_fence/shop](../04_Dialogue_Database/calledan_fence.md#node-shop); 대화 [calledan_fence/tis2](../04_Dialogue_Database/calledan_fence.md#node-tis2); 대화 [calledan_fence/hot](../04_Dialogue_Database/calledan_fence.md#node-hot) · 주인: fence_ruka · 공동체 칼레단 사람들 · 장물 취급(반값)

| 물건 | 수량 | 기본값 |
|---|---|---|
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 4 | 25 |
| [함정 해체 도구](../07_Item_and_Equipment_Database/item_tool.md#trap_disarm_kit) | 2 | 25 |
| [투명 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_invisibility) | 2 | 65 |
| [연기 화약 폭탄](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_bomb) | 2 | 30 |
| [어둠 엘프 독](../07_Item_and_Equipment_Database/item_gear.md#dark_elf_poison) | 2 | 30 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 2 | 16 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [사라지는 도둑의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_the_vanishing_thief) | 처음부터 |
| [소리 없는 칼날의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#cowl_of_the_silent_knife) | 신뢰 60 이상 |

무작위 마법 진열: 4개, 레벨별 등급 {"1": ["common", "uncommon"], "9": ["rare", "very_rare"]}, 칸 hands, feet, cloak, ring — 종이 울리면 바뀐다.

## 레나의 베틀 가게

`shop_stilts` · 금화 260 · 옷과 망토. · 원본 `data/content/regions/drowned_bells_shops.json:5`

여는 곳: 대화 [db_pim/heir](../04_Dialogue_Database/db_pim.md#node-heir); 대화 [db_renna/shop](../04_Dialogue_Database/db_renna.md#node-shop) · 주인: renna · 공동체 물말뚝 마을

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 3 | 10 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 4 | 5 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 1 | 40 |
| [종 가루](../07_Item_and_Equipment_Database/item_gear.md#bell_dust) | 2 | 30 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 1 | 25 |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 1 | 20 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 2 | 7 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [그늘진 두건](../07_Item_and_Equipment_Database/magic_accessories.md#shadowed_cowl) | 처음부터 |
| [물결 부르는 로브](../07_Item_and_Equipment_Database/magic_armor.md#tidecallers_robe) | `db_bell_right` |

무작위 마법 진열: 3개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, 칸 cloak, feet, hands, head — 종이 울리면 바뀐다.

## 조합 가게

`shop_lent_guild` · 금화 420 · 시간 모래와 신속한 것들. · 원본 `data/content/regions/lent_market_shops.json:5`

여는 곳: 대화 [lm_stall/a](../04_Dialogue_Database/lm_stall.md#node-a) 선택지 1 · 주인: vello · 공동체 하루장터

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 4 | 10 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 3 | 16 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 2 | 40 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 4 | 5 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 2 | 25 |
| [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) | 2 | 40 |
| [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) | 1 | 20 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [세월의 도리깨](../07_Item_and_Equipment_Database/magic_weapons.md#epochal_flail) | 처음부터 |

무작위 마법 진열: 4개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, 칸 ring, hands, feet — 종이 울리면 바뀐다.

## 조합 가게(지분 가진 이)

`shop_lent_partner` · 금화 900 · 지분 가진 이의 선반. · 원본 `data/content/regions/lent_market_shops.json:6`

여는 곳: 대화 [lm_stall/p](../04_Dialogue_Database/lm_stall.md#node-p) 선택지 1 · 주인: — · 공동체 하루장터

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 4 | 10 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 3 | 16 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 2 | 40 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 4 | 5 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 2 | 25 |
| [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) | 6 | 40 |
| [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) | 3 | 20 |
| [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) | 2 | 30 |
| [빌린 하루](../07_Item_and_Equipment_Database/item_potion.md#lent_day) | 1 | 60 |

무작위 마법 진열: 5개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, 칸 ring, hands, feet, amulet — 종이 울리면 바뀐다.

## 빚꾼들의 장

`shop_lent_folk` · 금화 260 · 저당 잡힌 물건. 어디서 났는지는 서로 묻지 않는다. · 원본 `data/content/regions/lent_market_shops.json:7`

여는 곳: 대화 [lm_stall_folk/a](../04_Dialogue_Database/lm_stall_folk.md#node-a) 선택지 1 · 주인: — · 공동체 하루장터 · 장물 취급(반값)

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 4 | 10 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 3 | 16 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 2 | 40 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 4 | 5 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 2 | 25 |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 1 | 25 |
| [교묘한 움직임의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_guileful_movement) | 1 | 40 |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 2 | 13 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [광대의 전쟁 망치](../07_Item_and_Equipment_Database/magic_weapons.md#jesters_warhammer) | 처음부터 |

무작위 마법 진열: 4개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, 칸 weapon, shield — 종이 울리면 바뀐다.

## 처마 밑 보따리

`shop_eaves` · 금화 280 · 빛과 연고. · 원본 `data/content/regions/noonhold_shops.json:5`

여는 곳: 대화 [nh_nona/shop](../04_Dialogue_Database/nh_nona.md#node-shop); 대화 [nh_yuni/heir](../04_Dialogue_Database/nh_yuni.md#node-heir) · 주인: nona · 공동체 처마 밑

| 물건 | 수량 | 기본값 |
|---|---|---|
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 3 | 10 |
| [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) | 1 | 28 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 4 | 5 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 1 | 40 |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 2 | 13 |
| [재 유리구슬](../07_Item_and_Equipment_Database/item_gear.md#ash_glass_beads) | 1 | 26 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 2 | 7 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [빛창 기사 투구](../07_Item_and_Equipment_Database/magic_accessories.md#radiant_lancer_helm) | 처음부터 |

무작위 마법 진열: 2개, 레벨별 등급 {"1": ["common", "uncommon"], "5": ["uncommon", "rare"]}, 칸 head, amulet — 종이 울리면 바뀐다.

## 마디의 유리 자루

`madi_glass` · 금화 520 · 유리와 별쇠. · 원본 `data/content/regions/starwreck_shops.json:5`

여는 곳: 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 1; 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 2 · 주인: madi · 공동체 별난파 해변

| 물건 | 수량 | 기본값 |
|---|---|---|
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 3 | 16 |
| [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) | 4 | 50 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 2 | 40 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 3 | 7 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 1 | 25 |

특별 물건:

| 물건 | 조건 |
|---|---|
| [반딧불 로켓](../07_Item_and_Equipment_Database/magic_accessories.md#firefly_locket) | 처음부터 |

무작위 마법 진열: 3개, 레벨별 등급 {"1": ["uncommon"], "7": ["uncommon", "rare"]}, 칸 ring, amulet — 종이 울리면 바뀐다.
