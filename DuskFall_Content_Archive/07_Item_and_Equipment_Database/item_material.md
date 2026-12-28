# 연금술 재료

33개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).

### star_rivet

**별쇠 못** / Star-Iron Rivet — 일반 · 구현 완료

- 분위기 글: 별배의 옆구리를 잡고 있던 못. 밤에 보면 푸르스름하다.
- 값 60 gp · 무게 0.4 kg
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_4`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_3`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_2`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_1`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `star_rivet_0`
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_osk/wait](../04_Dialogue_Database/sq_osk.md#node-wait) 선택지 3; 대화에서 건넴(노드 `sq_osk/truth`) — 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth); 대화에서 건넴(노드 `sq_osk/proof`) — 대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof); 대화에서 건넴(노드 `sq_osk/lie`) — 대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie); 연금술 재료 → 언덕 거인 힘의 영약 — recipe `elixir_of_hill_giant_strength`
- 아이콘 `assets/icons/items.png#1038(x=672,y=1536,48px)` · 원본 `data/content/items.json:25133`

### wolf_pelt

**늑대 가죽** / Wolf Pelt — 일반 · 구현 완료

- 분위기 글: 목덜미 털이 유난히 두껍다. 해가 멈춘 뒤로 털갈이를 하지 않는다.
- 값 4 gp · 무게 0.5 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 늑대 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 늑대(조우 `av_farm`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 워그 3명(총 ×3); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 다이어 울프 `den_alpha`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 늑대 2명(총 ×2); [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 늑대(조우 `er_den`)
- 쓰는 곳: 연금술 재료 → 멋진 도약 물약 — recipe `potion_of_glorious_vaulting`; 연금술 재료 → 나무껍질의 영약 — recipe `elixir_of_barkskin`
- 아이콘 `assets/icons/items.png#1144(x=1152,y=1680,48px)` · 원본 `data/content/loot_items.json:5`

### beast_fang

**짐승 송곳니** / Beast Fang — 일반 · 구현 완료

- 분위기 글: 끝이 닳은 쪽이 늙은 짐승의 것이다.
- 값 2 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 오우거 `af_giants_1`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 와이번 `field_wyvern` ×3; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `av_boar_crate` ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 코볼트 전사 `av_kobolds_1`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 늑대 `farm_wolf_c`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 두목 `hollow_boss`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 늑대(조우 `av_farm`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 고블린 검사(조우 `av_hollow`) 2명(총 ×2); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 물체·상자 `cw_gnolls_crate` ×2; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 놀 전사 4명(총 ×4); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 조는 간수 보름 `cw_jailer` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 뭉치 `cw_ogre_friend` — 조건: `cw_ogre_ally`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 워그 2명(총 ×2); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 다이어 울프 `den_alpha`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 늑대 `den_wolf_a`; [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 늑대(조우 `er_den`); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 젊은 백룡 `ff_white_dragon_0` ×2; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 모그 `mog_tent` — 조건: `ff_mog_home`; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`); [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 젊은 적룡 `gs_red_dragon_0` ×3; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 젊은 녹룡 `gw_green_dragon_0` ×3; [고갯길](../02_World_and_Maps/high_pass.md): 물체·상자 `hp_wolves_crate` ×3; [고갯길](../02_World_and_Maps/high_pass.md): 시체 — 트롤 `hp_troll_0`; [고갯길](../02_World_and_Maps/high_pass.md): 시체 — 와이번 2명(총 ×4); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 벼랑의 푸른 어미 2명(총 ×5); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `vm_werewolf_crate` ×3; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 고블린 졸개 2명(총 ×2); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 다이어 울프 `vm_werewolf_1`
- 개발용 맵에만 있는 자리: forest_ford, hill_path, sunken_ruin
- 쓰는 곳: 연금술 재료 → 기본 독 — recipe `basic_poison`
- 아이콘 `assets/icons/items.png#98(x=96,y=144,48px)` · 원본 `data/content/loot_items.json:23`

### spider_silk

**거미줄 타래** / Skein of Spider Silk — 일반 · 구현 완료

- 분위기 글: 손에 붙지 않게 감으려면 침을 조금 묻힌다.
- 값 3 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 `crater_wraith_1`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 저녁의 집 수사 `debt_1` — 조건: `act1_odric_blackmailed`; [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 늘어진 그림자(조우 `af_lamps`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 거대 거미 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 거대 거미(조우 `av_grove`) 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 다리야 `dariya_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 늦게 온 상인 `inn_keeper_other` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 부원장 오스렐 `osrel_square` — 조건: 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 거대 거미 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 저녁의 집 수사 `square_brother_0` — 조건: 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 거대 거미(조우 `ca_sewer`); [숲속 캠프](../02_World_and_Maps/camp.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [재 들판 캠프](../02_World_and_Maps/camp_ash.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [바위 밑 캠프](../02_World_and_Maps/camp_cave.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [눈막이 캠프](../02_World_and_Maps/camp_snow.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 산파 넬라 `gd_nella` — 조건: `gd_out_nella`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 늙은 시계공 하르 `lm_clockmaker`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래 재는 이 `sift_guard_2` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 `calc_mage_2`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 호박 망령(조우 `sg_square`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 젠트 `jent`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 거대 거미 `vm_webs_2`
- 쓰는 곳: 연금술 재료 → 깃털 낙하 물약 — recipe `potion_of_feather_fall`; 연금술 재료 → 거미줄 수류탄 — recipe `web_grenade`
- 아이콘 `assets/icons/items.png#1005(x=624,y=1488,48px)` · 원본 `data/content/loot_items.json:41`

### venom_gland

**독샘** / Venom Gland — 일반 · 구현 완료

- 분위기 글: 누르지 말 것.
- 값 6 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 와이번 `field_wyvern`; [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 황혼 물든 마법사(조우 `af_royal_road`) ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 거대 거미(조우 `av_grove`) 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 2명(총 ×3); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 호박 망령 `fest_wraith_5`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 거대 거미 `sewer_spider_3`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) ×2; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 젊은 백룡 `ff_white_dragon_0`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 젊은 적룡 `gs_red_dragon_0`; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 궁정 마법사 `court_mage_1` ×2; [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 사제(조우 `gn_chapel`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 젊은 녹룡 `gw_green_dragon_0`; [고갯길](../02_World_and_Maps/high_pass.md): 시체 — 와이번 `nest_wyvern_1`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 암살자 `he_pilgrims_0`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 경비 수사 `praying_warden_1` — 조건: `house_wardens_away`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 저녁의 집 수사 `shelter_brother_2`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 한낮의 파수 수사 `gate_warden_2` — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 벼랑의 푸른 어미 `wyvern_baited` — 조건: `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 `calc_mage_0`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_cloister`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 사제 시종(조우 `vm_manor`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 호박 망령 `vs_wraith_1` — 조건: 꺼짐(`vs_lamp_carried`)
- 쓰는 곳: 연금술 재료 → 해독제 — recipe `antidote`; 연금술 재료 → 산 약병 — recipe `acid_vial`; 연금술 재료 → 기본 독 — recipe `basic_poison`; 연금술 재료 → 간단한 독소 — recipe `simple_toxin`; 연금술 재료 → 어둠 엘프 독 — recipe `dark_elf_poison`
- 아이콘 `assets/icons/items.png#1104(x=768,y=1632,48px)` · 원본 `data/content/loot_items.json:59`

### wyvern_plume

**와이번의 목깃** / Wyvern Ruff — 일반 · 구현 완료

- 분위기 글: 햇빛 쪽만 색이 바랬다. 멈춘 뒤로 같은 쪽으로만 앉았다.
- 값 8 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 와이번 `field_wyvern`; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 젊은 백룡 `ff_white_dragon_0`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 젊은 적룡 `gs_red_dragon_0`; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 젊은 녹룡 `gw_green_dragon_0`; [고갯길](../02_World_and_Maps/high_pass.md): 시체 — 와이번 2명(총 ×2); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 벼랑의 푸른 어미 2명(총 ×2)
- 쓰는 곳: 연금술 재료 → 깃털 낙하 물약 — recipe `potion_of_feather_fall`; 연금술 재료 → 비행 물약 — recipe `potion_of_flying`
- 아이콘 `assets/icons/items.png#1148(x=1344,y=1680,48px)` · 원본 `data/content/loot_items.json:77`

### goblin_trinket

**고블린 노리개** / Goblin Trinket — 일반 · 구현 완료

- 분위기 글: 강가의 조약돌을 하도 만져서 윤이 난다.
- 값 2 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 미오 `mio` — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 코볼트 전사 3명(총 ×3); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 검사 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 두목 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 졸개 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 고블린 검사(조우 `av_hollow`) 2명(총 ×2); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 고블린 아이 모그 `mog_rock` — 조건: 꺼짐(`ff_mog_home`); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 모그 `mog_tent` — 조건: `ff_mog_home`; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 회색귀 두목 그루샥 2명(총 ×2); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 잠든 채 걷는 핍 `pib` — 조건: 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 핍 `pib_well` — 조건: `gw_kids_moved` 그리고 꺼짐(`dead_pib`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 사슬에 묶인 회색귀 `chained_greyear_0` — 조건: `goblins_sold`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 고블린 졸개 3명(총 ×3)
- 개발용 맵에만 있는 자리: forest_ford, hill_path, sunken_ruin
- 쓰는 곳: 연금술 재료 → 연금술사의 불 — recipe `alchemists_fire`
- 아이콘 `assets/icons/items.png#470(x=1056,y=672,48px)` · 원본 `data/content/loot_items.json:95`

### soldier_buckle

**병사의 허리띠 고리** / Soldier's Buckle — 일반 · 구현 완료

- 분위기 글: 안쪽에 이름을 새겼다가 지운 자국이 있다.
- 값 2 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 5명(총 ×5); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 영지 경비(조우 `af_debt`) 3명(총 ×3); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 재망토 고참 기사(조우 `ca_square`) 2명(총 ×2); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 기사 2명(총 ×2); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 부관 사이라 `sayra`; [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 재망토 기사(조우 `er_ambush`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 광신도 `vm_cult_1`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 고블린 졸개 `vm_deserters_3`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 오우거 좀비 `vm_graves_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 가스트 `vm_graves_1`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 호박 망령 `vm_night_3` — 조건: `vm_night_raid`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 거미사람 `vm_webs_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 늑대인간 `vm_werewolf_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 호박 망령(조우 `vm_border_watch`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 영지 경비(조우 `vm_manor`) 4명(총 ×4); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 사제 시종(조우 `vm_manor`)
- 쓰는 곳: 연금술 재료 → 연기 화약 폭탄 — recipe `smokepowder_bomb`
- 아이콘 `assets/icons/items.png#819(x=912,y=1200,48px)` · 원본 `data/content/loot_items.json:113`

### knight_signet

**기사의 인장 반지** / Knight's Signet — 일반 · 구현 완료

- 분위기 글: 문장은 알아볼 수 없지만 봉급은 끊긴 지 오래다.
- 값 7 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_2` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 진영을 지키는 병사 `cw_guard_b` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 증원 시체 — 홉고블린 전사(조우 `cw_camp`)
- 쓰는 곳: 연금술 재료 → 영웅의 영약 — recipe `elixir_of_heroism`
- 아이콘 `assets/icons/items.png#574(x=1440,y=816,48px)` · 원본 `data/content/loot_items.json:131`

### torn_bounty

**찢어진 현상 전단** / Torn Bounty Notice — 일반 · 구현 완료

- 분위기 글: 그린 얼굴이 산적 자신을 닮았다.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 산적 칼잡이(조우 `av_tower`); [재 들판 캠프](../02_World_and_Maps/camp_ash.md): 시체 — 산적 두목 `camp_keeper`; [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md): 시체 — 산적 두목 `camp_keeper`; [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md): 시체 — 산적 두목 `camp_keeper`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 짐꾼 `carter`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 달려온 수금꾼 2명(총 ×2); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 젠트 `jent`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1085(x=1392,y=1584,48px)` · 원본 `data/content/loot_items.json:149`

### pawned_ring

**저당 잡힌 반지** / Pawned Ring — 일반 · 구현 완료

- 분위기 글: 끈에 딱지가 매여 있다. '사흘.'
- 값 6 gp · 무게 0.1 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 `toll_bandit_a`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 산적 칼잡이(조우 `av_toll`) 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 장터에서 온 빚꾼 2명(총 ×2); [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md): 시체 — 산적 두목 `camp_keeper`; [재 들판 캠프](../02_World_and_Maps/camp_ash.md): 시체 — 산적 두목 `camp_keeper`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 6명(총 ×6); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래 재는 이 2명(총 ×2); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 조합장 살로메 바인 `salome_plaza` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래 재는 이(조우 `lm_hall`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 달려온 수금꾼 2명(총 ×2); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 하다 `hada`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 다락의 쇠뇌잡이 `lookout`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#676(x=192,y=1008,48px)` · 원본 `data/content/loot_items.json:167`

### evening_incense

**저녁 향** / Evening Incense — 일반 · 구현 완료

- 분위기 글: 반쯤 타다 만 것. 끝까지 태우면 잠이 든다고 한다.
- 값 3 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 사제 시종(조우 `af_debt`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 사제 시종(조우 `af_royal_road`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 2명(총 ×3); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 돌아온 아들 하인 `ch_returned_son`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 할다 `inn_halda` — 조건: `act1_refugees_saved`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 사제 시종(조우 `ca_square`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `gt_lamplighter`); [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 사제(조우 `gn_chapel`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 함정 `shelter_censer` 해체(DC 14) ×2; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 원장 세레이 담 `serei_below` — 조건: `serei_went_down` 그리고 꺼짐(`dead_serei`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_cloister`) 2명(총 ×2); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_shelter`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 파수 수사 `abbot_guard_0` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 저녁을 보는 수사 `dusk_monk_0` — 조건: (`nh_mirrors_dark` 또는 `nh_mirror_broken`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 한낮의 수사 `nave_monk_1` — 조건: 꺼짐(`nh_mirror_broken`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 마법사 `ob_mage_0`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 깊은 그림자(조우 `sg_tower_stair`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 `bound_refugee_10` — 조건: 꺼짐(`act1_refugees_given`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 광신도 `vm_cult_2`
- 쓰는 곳: 연금술 재료 → 수면 물약 — recipe `potion_of_sleep`
- 아이콘 `assets/icons/items.png#377(x=1200,y=528,48px)` · 원본 `data/content/loot_items.json:185`

### prayer_tag

**기도 패** / Prayer Tag — 일반 · 구현 완료

- 분위기 글: 앞에는 신의 이름, 뒤에는 사람의 이름.
- 값 2 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 사제 시종 `rr_house_2` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 저녁의 집 수사 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 사제 시종(조우 `af_royal_road`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 원장 세레이 담 `block_serei` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 사제(조우 `ca_square`); [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 사제(조우 `gn_chapel`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_cloister`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제(조우 `he_cloister`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 파수 수사 2명(총 ×2); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 수사 `abbot_guard_2` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 광신도 2명(총 ×2); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 사제 시종(조우 `vm_manor`)
- 쓰는 곳: 연금술 재료 → 성수 — recipe `holy_water`
- 아이콘 `assets/icons/items.png#712(x=384,y=1056,48px)` · 원본 `data/content/loot_items.json:203`

### loose_pages

**주문서 낱장** / Loose Spellbook Pages — 일반 · 구현 완료

- 분위기 글: 여백에 다른 글씨로 '이 부분은 틀렸다'고 적혀 있다.
- 값 6 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 황혼 물든 마법사 `rr_house_0` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 황혼 물든 마법사(조우 `af_royal_road`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 8명(총 ×8); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 2명(총 ×2); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 궁정 마법사 `court_mage_0`; [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 궁정 마법사(조우 `gn_floor2`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 3명(총 ×3)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#604(x=1344,y=864,48px)` · 원본 `data/content/loot_items.json:221`

### star_ink

**마법사의 잉크** / Mage's Ink — 일반 · 구현 완료

- 분위기 글: 흔들면 잠깐 별자리가 보인다.
- 값 4 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 저녁의 집 수사 `house_monk_0` — 조건: `act1_refugees_given`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 7명(총 ×8); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 저녁의 집 수사 `gate_brother_0` — 조건: 꺼짐(`act3_with_house`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 2명(총 ×2); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 궁정 마법사 `court_mage_1`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 어린 수련자 `novice_0`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 옛 원장 에드빈 `edwin_noon` — 조건: `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 3명(총 ×3); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 부원장 오스렐 `osrel`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 증원 시체 — 황혼 물든 마법사(조우 `ob_stacks`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_bell_tower`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 광신도 `vm_cult_2`
- 쓰는 곳: 연금술 재료 → 산 약병 — recipe `acid_vial`; 연금술 재료 → 정확의 기름 — recipe `oil_of_accuracy`
- 아이콘 `assets/icons/items.png#1033(x=432,y=1536,48px)` · 원본 `data/content/loot_items.json:239`

### grave_silver

**부장 은화** / Grave Silver — 일반 · 구현 완료

- 분위기 글: 눈 위에 올려 두던 것이다. 둘이 한 벌이다.
- 값 3 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 7명(총 ×11); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 새참을 알리던 이 `field_wraith_a_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 늘어진 그림자 3명(총 ×4); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 호박 망령(조우 `af_crater`) 2명(총 ×4); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 늘어진 그림자(조우 `af_lamps`) 2명(총 ×3); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 깊은 그림자(조우 `af_lamps`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 호박 망령(조우 `af_wraiths_b`) ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 일어선 피난민 4명(총 ×7); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 호박 망령 `fest_wraith_0`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 축제 종지기 `fest_wraith_2`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 늘어진 그림자 2명(총 ×3); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 3명(총 ×4); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_west_tower`) 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) ×2; [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 사람 3명(총 ×5); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 종 울리는 망자 `pit_crier` ×2 — 조건: 꺼짐(`db_hagen_done`); [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_belfry`) 2명(총 ×2); [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_street`) ×2; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 늘어진 그림자 3명(총 ×4); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 서리 망령 2명(총 ×2); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 증원 시체 — 서리 망령(조우 `ff_dragon`) ×2; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 호박 망령 3명(총 ×3); [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 호박 망령(조우 `gn_floor1`) 2명(총 ×4); [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 깊은 그림자(조우 `gn_floor1`) ×2; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 굴에 돌아온 망령 2명(총 ×3); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 늘어진 그림자 2명(총 ×4); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 등불 간수 5명(총 ×7); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 사슬잡이 간수 3명(총 ×4); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 등불 간수(조우 `lg_drain`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 등불 간수(조우 `lg_office`) ×2; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 물 밑의 죄수(조우 `lg_water`) ×2; [이름의 서고](../02_World_and_Maps/name_library.md): 시체 — 못 갚은 것 2명(총 ×3); [이름의 서고](../02_World_and_Maps/name_library.md): 증원 시체 — 못 갚은 것(조우 `nl_office`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 재가 된 순례자 `cellar_ash_1` ×2; [한낮 수도원](../02_World_and_Maps/noonhold.md): 증원 시체 — 재가 된 순례자(조우 `nh_gorge`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 일어선 사제 5명(총 ×7); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_bell_tower`) 2명(총 ×4); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_cloister`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 미라 `sg_mummies_0`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 도깨비불 `sg_mummies_2` ×2; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 해골 군마 `sg_stable_0` ×2; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 미노타우로스 해골 `sg_stable_2`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 유령 `sg_stable_3`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 그림자 `sg_wraith_5` ×2; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 호박 망령 2명(총 ×4); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 성문 밑에서 굶던 이 `square_wraith_4` ×2 — 조건: 꺼짐(`seventh_anchor_cut`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 늘어진 그림자 2명(총 ×2); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 호박 망령(조우 `sg_square`) 2명(총 ×3); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 늘어진 그림자(조우 `sg_tower_stair`) 2명(총 ×3); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 선장 오르마 `echo_0` ×2 — 조건: 꺼짐(`sw_loop_broken`); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 되풀이하는 선원 2명(총 ×2); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 되풀이하는 포수 `echo_4` ×2 — 조건: 꺼짐(`sw_loop_broken`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 호박 망령 `amber_wraith_0` ×2; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 돌아오지 못한 말몰이 `amber_wraith_2`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 늘어진 그림자 2명(총 ×3); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 호박 망령(조우 `vm_border_watch`) 2명(총 ×4); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 깊은 그림자 `vs_shadow` ×2; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 그림자 2명(총 ×2); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 호박 망령 3명(총 ×5); 대화 [sq_magpie/spoon](../04_Dialogue_Database/sq_magpie.md#node-spoon)
- 쓰는 곳: 연금술 재료 → 사령 저항의 영약 — recipe `elixir_of_necrotic_resistance`
- 아이콘 `assets/icons/items.png#474(x=1248,y=672,48px)` · 원본 `data/content/loot_items.json:257`

### shroud_scrap

**수의 조각** / Scrap of Shroud — 일반 · 구현 완료

- 분위기 글: 바느질이 촘촘하다. 누군가 오래 걸려 지었다.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 5명(총 ×5); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 호박 망령(조우 `af_crater`) 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 늘어진 그림자(조우 `af_lamps`) 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 깊은 그림자(조우 `af_lamps`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 일어선 피난민 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 호박 망령 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 축제 종지기 `fest_wraith_2`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 늘어진 그림자 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 점등인 카일렌 모르 `lamplighter`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 4명(총 ×4); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_west_tower`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) 2명(총 ×2); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 사람 3명(총 ×3); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 종 울리는 망자 `pit_crier` — 조건: 꺼짐(`db_hagen_done`); [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_belfry`); [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 종 울리는 망자(조우 `db_belfry`); [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_street`); [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 늘어진 그림자(조우 `er_wreck`) 2명(총 ×2); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 서리 망령 3명(총 ×3); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 호박 망령 3명(총 ×3); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 베스페론 `vesperon`; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 굴에 돌아온 망령 `shade_1` — 조건: (`goblins_slain` 또는 `goblins_scattered`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 등불 간수 6명(총 ×6); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 사슬잡이 간수 `riot_3` — 조건: `lg_riot` 그리고 꺼짐(`lg_gate_up`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 물 밑의 죄수 3명(총 ×3); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 물 밑의 죄수(조우 `lg_water`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 등불 간수(조우 `lg_yard`); [이름의 서고](../02_World_and_Maps/name_library.md): 증원 시체 — 못 갚은 것(조우 `nl_office`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 재가 된 순례자 4명(총 ×4); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 일어선 사제 6명(총 ×6); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_bell_tower`) 2명(총 ×2); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_cloister`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 미라 `sg_mummies_0`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 도깨비불 `sg_mummies_1`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 해골 군마 `sg_stable_0`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 유령 `sg_stable_3`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 악령 `sg_wraith_0`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 망령 `sg_wraith_1`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 그림자 `sg_wraith_5`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 호박 망령 2명(총 ×2); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 성문 밑에서 굶던 이 `square_wraith_4` — 조건: 꺼짐(`seventh_anchor_cut`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 늘어진 그림자 `stair_shade_2`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 호박 망령(조우 `sg_square`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 깊은 그림자(조우 `sg_tower_stair`); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 되풀이하는 포수 `echo_3` — 조건: 꺼짐(`sw_loop_broken`); [별배 무덤](../02_World_and_Maps/starwreck.md): 증원 시체 — 되풀이하는 선원(조우 `sw_deck`); [별배 무덤](../02_World_and_Maps/starwreck.md): 증원 시체 — 되풀이하는 포수(조우 `sw_deck`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 호박 망령 2명(총 ×2); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 오우거 좀비 `vm_graves_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 가스트 `vm_graves_1`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 늘어진 그림자 `vm_night_0` — 조건: `vm_night_raid`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 호박 망령(조우 `vm_border_watch`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 깊은 그림자 `vs_shadow`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 그림자 `vs_shadows_4`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 호박 망령 2명(총 ×2)
- 쓰는 곳: 연금술 재료 → 냉기 저항의 영약 — recipe `elixir_of_cold_resistance`; 연금술 재료 → 간단한 독소 — recipe `simple_toxin`
- 아이콘 `assets/icons/items.png#804(x=192,y=1200,48px)` · 원본 `data/content/loot_items.json:275`

### amber_petal

**굳은 꽃잎** / Hardened Petal — 일반 · 구현 완료

- 분위기 글: 호박 속에 꽃잎 한 장. 떨어지던 모양 그대로다.
- 값 5 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 깜빡개 `af_ring_6`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 3명(총 ×3); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 새참을 알리던 이 `field_wraith_a_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 늘어진 그림자 `lamp_shade_3`; [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 호박 망령(조우 `af_crater`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 영지 경비(조우 `af_debt`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 사제 시종(조우 `af_debt`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 산적 칼잡이(조우 `av_tower`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 늘어진 그림자 `gate_shade_2` — 조건: 꺼짐(`gate_open`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 등을 든 사람 `march_3` — 조건: 꺼짐(`fest_march_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `obs_mage_1` ×2 — 조건: 꺼짐(`observatory_calmed`); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 궁정 마법사 2명(총 ×4); [해시계탑](../02_World_and_Maps/gnomon.md): 품·시체 — 마렌 `maren` — 조건: 꺼짐(`maren_freed`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 경비 수사 `cloister_brother_0`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 첩자 `he_pilgrims_1`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 늘어진 그림자 `long_shadow_0` — 조건: 꺼짐(`evening_lamp_broken`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_cloister`); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 2명(총 ×3); [옛 천문관](../02_World_and_Maps/old_observatory.md): 증원 시체 — 황혼 물든 마법사(조우 `ob_stacks`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 일어선 사제 2명(총 ×2); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 오니 `os_oni_0`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 광전사 `os_oni_2`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_bell_tower`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_cloister`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 해골 군마 `sg_stable_1`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 유령 `sg_stable_3`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 호박 망령 `square_wraith_3` — 조건: 꺼짐(`seventh_anchor_cut`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 늘어진 그림자 `stair_shade_3`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 호박 망령(조우 `sg_square`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 호박 망령 `vs_wraith_3` — 조건: 꺼짐(`vs_lamp_carried`)
- 쓰는 곳: 연금술 재료 → 치유 물약 — recipe `potion_of_healing`; 연금술 재료 → 상급 치유 물약 — recipe `potion_of_greater_healing`; 연금술 재료 → 최상급 치유 물약 — recipe `potion_of_superior_healing`
- 아이콘 `assets/icons/items.png#56(x=1152,y=48,48px)` · 원본 `data/content/loot_items.json:293`

### dusk_shard

**어둠 조각** / Shard of Dusk — 일반 · 구현 완료

- 분위기 글: 낮에는 보이지 않는다. 그러니까 여기서는 늘 조금만 보인다.
- 값 6 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 8명(총 ×8); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 황혼 사냥개 4명(총 ×4); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 호박 망령(조우 `af_crater`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 늘어진 그림자(조우 `af_lamps`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 황혼 사냥개(조우 `af_royal_road`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 호박 망령(조우 `af_wraiths_b`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 호박 망령 `fest_wraith_0`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 늘어진 그림자 `gate_shade_3` — 조건: 꺼짐(`gate_open`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 3명(총 ×3); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_sewer`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_west_tower`); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 늘어진 그림자 `shade_c`; [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 늘어진 그림자(조우 `er_wreck`) 2명(총 ×2); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 호박 망령 2명(총 ×2); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 굴에 돌아온 망령 `shade_2` — 조건: (`goblins_slain` 또는 `goblins_scattered`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 일어선 사제 3명(총 ×3); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_bell_tower`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_cloister`) 2명(총 ×2); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 호박 망령 `square_wraith_1` — 조건: 꺼짐(`seventh_anchor_cut`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 늘어진 그림자 2명(총 ×2); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 증원 시체 — 늘어진 그림자(조우 `sg_tower_stair`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 호박 망령 `amber_wraith_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 호박 망령(조우 `vm_border_watch`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 황혼 사냥개 2명(총 ×2); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 호박 망령 `vs_wraith_1` — 조건: 꺼짐(`vs_lamp_carried`)
- 쓰는 곳: 연금술 재료 → 비행 물약 — recipe `potion_of_flying`; 연금술 재료 → 사령 저항의 영약 — recipe `elixir_of_necrotic_resistance`; 연금술 재료 → 어둠 엘프 독 — recipe `dark_elf_poison`
- 아이콘 `assets/icons/items.png#340(x=960,y=480,48px)` · 원본 `data/content/loot_items.json:311`

### ember_core

**꺼지지 않는 불씨** / Undying Ember — 일반 · 구현 완료

- 분위기 글: 주머니에 넣어도 된다. 다만 잊어버리지는 말 것.
- 값 9 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 불 정령 `af_ember_0` · 상점 무작위 진열 후보(마디의 유리 자루, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 연금술 재료 → 화염 저항의 영약 — recipe `elixir_of_fire_resistance`; 연금술 재료 → 냉기 저항의 영약 — recipe `elixir_of_cold_resistance`; 연금술 재료 → 영웅의 영약 — recipe `elixir_of_heroism`; 연금술 재료 → 연금술사의 불 — recipe `alchemists_fire`; 연금술 재료 → 연기 화약 폭탄 — recipe `smokepowder_bomb`
- 아이콘 `assets/icons/items.png#368(x=768,y=528,48px)` · 원본 `data/content/loot_items.json:329`

### water_core

**흐르는 물방울** / Running Drop — 일반 · 구현 완료

- 분위기 글: 기울이면 물이 아래가 아니라 북쪽으로 흐른다.
- 값 9 gp · 무게 0.1 kg
- 얻는 곳: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 물 정령 2명(총 ×2) · 상점 무작위 진열 후보(마디의 유리 자루, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 연금술 재료 → 상급 치유 물약 — recipe `potion_of_greater_healing`; 연금술 재료 → 최상급 치유 물약 — recipe `potion_of_superior_healing`; 연금술 재료 → 성수 — recipe `holy_water`
- 아이콘 `assets/icons/items.png#1127(x=336,y=1680,48px)` · 원본 `data/content/loot_items.json:347`

### earth_core

**두근거리는 돌** / Beating Stone — 일반 · 구현 완료

- 분위기 글: 귀에 대면 아주 느린 맥이 있다.
- 값 9 gp · 무게 0.1 kg
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 흙 정령 `sw_earth_0` · 상점 무작위 진열 후보(마디의 유리 자루, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 연금술 재료 → 나무껍질의 영약 — recipe `elixir_of_barkskin`
- 아이콘 `assets/icons/items.png#350(x=1440,y=480,48px)` · 원본 `data/content/loot_items.json:365`

### construct_plate

**인형의 쇳조각** / Construct Plating — 일반 · 구현 완료

- 분위기 글: 안쪽에 만든 이의 지문이 남아 있다.
- 값 6 gp · 무게 0.5 kg
- 얻는 곳: [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 손자의 석상 `keeper_grandson` — 조건: (`garden_awake` 또는 `dead_keeper_grandson`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 왕비의 석상 `keeper_lisea` — 조건: (`garden_awake` 또는 `dead_keeper_lisea`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 둘째의 석상 `keeper_second` — 조건: (`garden_awake` 또는 `dead_keeper_second`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 스승의 석상 `keeper_teacher` — 조건: (`garden_awake` 또는 `dead_keeper_teacher`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 셋째의 석상 `keeper_third` — 조건: (`garden_awake` 또는 `dead_keeper_third`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 움직이는 갑옷 `ca_clay_1`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 깎다 만 것 `gs_half_0`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 하나 더 2명(총 ×2); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 유리 사냥개 8명(총 ×8); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 저울 골렘 `bout_golem` — 조건: `lm_bout2` 그리고 꺼짐(`lm_bout2_won`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 함정 `drain_blades` 해체(DC 15); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 살 골렘 `ob_golem_0`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 움직이는 갑옷 `ob_mage_1`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 나는 칼 `ob_mage_2`; [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 별심장 파수 `heart_warden`; [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 별쇠 파수병 `sentry_a`
- 개발용 맵에만 있는 자리: sandbox
- 쓰는 곳: 연금술 재료 → 묽은 예리함의 기름 — recipe `diluted_oil_of_sharpness`
- 아이콘 `assets/icons/items.png#181(x=1008,y=240,48px)` · 원본 `data/content/loot_items.json:383`

### clear_spring

**태엽 부스러기** / Broken Mainspring — 일반 · 구현 완료

- 분위기 글: 아직 조금 감겨 있다.
- 값 5 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 `field_wraith_b_0`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 저녁의 집 수사 `rr_house_4` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 손자의 석상 `keeper_grandson` — 조건: (`garden_awake` 또는 `dead_keeper_grandson`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 왕비의 석상 `keeper_lisea` — 조건: (`garden_awake` 또는 `dead_keeper_lisea`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 둘째의 석상 `keeper_second` — 조건: (`garden_awake` 또는 `dead_keeper_second`); [호박 정원](../02_World_and_Maps/amber_garden.md): 시체 — 스승의 석상 `keeper_teacher` — 조건: (`garden_awake` 또는 `dead_keeper_teacher`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 움직이는 갑옷 `ca_clay_3`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 `west_shade_4`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 재망토 고참 기사(조우 `ca_square`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 품·시체 — 숯쟁이 벤노 `benno`; [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 그물 집 사브 `db_net_widow`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 깎다 만 것 `gs_half_1`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 시체 — 하나 더 `one_more` — 조건: 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`); [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 궁정 마법사(조우 `gn_floor2`) ×2; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_cloister`); [하루장터](../02_World_and_Maps/lent_market.md): 함정 `vault_spring` 해체(DC 15) ×3; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 유리 사냥개 4명(총 ×4); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 저울 골렘 `vault_golem` — 조건: `lm_alarm` 그리고 꺼짐(`lm_golem_down`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 함정 `drain_blades` 해체(DC 15); [이름의 서고](../02_World_and_Maps/name_library.md): 시체 — 사서 `nl_golem` — 조건: 꺼짐(`dead_nl_golem`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 살 골렘 `ob_golem_0`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 호문쿨루스 `ob_golem_1`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 나는 칼 `ob_mage_2`; [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 별쇠 파수병 2명(총 ×2); [해 없는 시험](../02_World_and_Maps/sunless_trial.md): 시체 — 거울 속의 나 `tl_reflection` — 조건: `tl_mirror_seen` 그리고 꺼짐(`tl_mirror_done`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 2명(총 ×2); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 광신도 `vm_cult_3`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 황혼 사냥개 `vs_hound_2`
- 개발용 맵에만 있는 자리: sandbox
- 쓰는 곳: 연금술 재료 → 멋진 도약 물약 — recipe `potion_of_glorious_vaulting`; 연금술 재료 → 가속 물약 — recipe `potion_of_speed`; 연금술 재료 → 번개 저항의 영약 — recipe `elixir_of_lightning_resistance`; 연금술 재료 → 거미줄 수류탄 — recipe `web_grenade`; 연금술 재료 → 섬광탄 — recipe `flashblinder`
- 아이콘 `assets/icons/items.png#169(x=432,y=240,48px)` · 원본 `data/content/loot_items.json:401`

### spore_cap

**홀씨 갓** / Spore Cap — 일반 · 구현 완료

- 분위기 글: 두드리면 푸른 가루가 난다. 말소리에 닿으면 가루가 떤다.
- 값 4 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 늘어진 그림자 `lamp_shade_0`; [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 영지 경비(조우 `af_debt`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 `tower_bandit_a`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 저녁의 집 수사 `block_priest_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `obs_mage_1` — 조건: 꺼짐(`observatory_calmed`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 `west_shade_0`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 사제(조우 `ca_square`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 어미버섯 `mother_cap` ×2 — 조건: 꺼짐(`gw_mother_asleep`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 버섯 걸음이 6명(총 ×7); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 굴에 돌아온 망령 `shade_1` — 조건: (`goblins_slain` 또는 `goblins_scattered`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 홀씨 피리꾼 2명(총 ×3); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 증원 시체 — 버섯 걸음이(조우 `gw_mother`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 증원 시체 — 버섯 걸음이(조우 `gw_warren`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 썩은 덩굴무지 `he_mound_0` ×2; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 보랏빛 균사 2명(총 ×2); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 마리엘 `mariel_market` — 조건: 꺼짐(`wn_mother_left`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 숙사 지기 수사 `dorm_monk` — 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 나무지기 `os_grove_0` ×2; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 깨어난 나무 2명(총 ×2); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 광전사 `os_oni_2`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_bell_tower`)
- 쓰는 곳: 연금술 재료 → 치유 물약 — recipe `potion_of_healing`; 연금술 재료 → 해독제 — recipe `antidote`; 연금술 재료 → 독 점액 폭탄 — recipe `poisonous_slime_bomb`
- 아이콘 `assets/icons/items.png#1018(x=1248,y=1488,48px)` · 원본 `data/content/loot_items.json:419`

### bone_whistle

**뼈 호루라기** / Bone Whistle — 일반 · 구현 완료

- 분위기 글: 사람 귀에는 들리지 않는다. 개들이 돌아본다.
- 값 4 gp · 무게 0.1 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 `brek`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 검사 2명(총 ×2); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 일어선 피난민 `shrine_dead_a` — 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 두목 `tower_captain`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 통나무 끄는 오우거 `cw_ogre` — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 하피 `er_harpies_2`; [고갯길](../02_World_and_Maps/high_pass.md): 시체 — 트롤 `hp_troll_0`
- 개발용 맵에만 있는 자리: hill_path
- 쓰는 곳: 연금술 재료 → 독 점액 폭탄 — recipe `poisonous_slime_bomb`
- 아이콘 `assets/icons/items.png#119(x=1104,y=144,48px)` · 원본 `data/content/loot_items.json:437`

### bell_chip

**젖은 종 부스러기** / Wet Bell Chip — 일반 · 구현 완료

- 분위기 글: 물에 담그면 아주 작게 울린다.
- 값 4 gp · 무게 0.1 kg
- 얻는 곳: [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 함정 `cloister_chime` 해체(DC 15) ×3
- 쓰는 곳: 연금술 재료 → 화염 저항의 영약 — recipe `elixir_of_fire_resistance`
- 아이콘 `assets/icons/items.png#100(x=192,y=144,48px)` · 원본 `data/content/loot_items.json:455`

### noon_glass

**한낮 유리** / Noon Glass — 일반 · 구현 완료

- 분위기 글: 들여다보면 해가 정수리에 있다.
- 값 4 gp · 무게 0.1 kg
- 얻는 곳: [한낮 수도원](../02_World_and_Maps/noonhold.md): 함정 `cellar_noon_glass` 해체(DC 15) ×3; [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 재가 된 순례자 `cellar_ash_1`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 재가 되라고 말하던 이 `gorge_ash_3`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 증원 시체 — 재가 된 순례자(조우 `nh_gorge`)
- 쓰는 곳: 연금술 재료 → 경계의 영약 — recipe `elixir_of_vigilance`; 연금술 재료 → 섬광탄 — recipe `flashblinder`; 연금술 재료 → 정확의 기름 — recipe `oil_of_accuracy`
- 아이콘 `assets/icons/items.png#649(x=432,y=960,48px)` · 원본 `data/content/loot_items.json:473`

### star_iron_crumb

**별쇠 부스러기** / Star-iron Crumb — 일반 · 구현 완료

- 분위기 글: 무게가 있다 없다 한다.
- 값 5 gp · 무게 0.1 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 유리 사냥개 `vault_glass_1` — 조건: `lm_alarm` 그리고 꺼짐(`lm_golem_down`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 2명(총 ×2); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 가고일 `ob_gargoyles_2`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 나는 칼 `ob_mage_2`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 공기 정령 `ob_wind_0`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 부원장 오스렐 `osrel`; [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 되풀이하는 포수 `echo_4` — 조건: 꺼짐(`sw_loop_broken`); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 별심장 파수 `heart_warden`; [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 별벌레 `mite_1`; [별배 무덤](../02_World_and_Maps/starwreck.md): 증원 시체 — 별벌레(조우 `sw_heart`) ×2
- 쓰는 곳: 연금술 재료 → 번개 저항의 영약 — recipe `elixir_of_lightning_resistance`; 연금술 재료 → 묽은 예리함의 기름 — recipe `diluted_oil_of_sharpness`
- 아이콘 `assets/icons/items.png#1036(x=576,y=1536,48px)` · 원본 `data/content/loot_items.json:491`

### lost_hour

**흘린 한 시간** / Spilled Hour — 일반 · 구현 완료

- 분위기 글: 손에 쥐면 방금 무엇을 하려 했는지 잊는다.
- 값 6 gp · 무게 0.1 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 장터에서 온 빚꾼 `lm_debtor_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 함정 `shelter_censer` 해체(DC 14); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 유리 사냥개 2명(총 ×2); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 4명(총 ×4); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 회색 점액 `lm_slops_2`; [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`)
- 쓰는 곳: 연금술 재료 → 수면 물약 — recipe `potion_of_sleep`; 연금술 재료 → 가속 물약 — recipe `potion_of_speed`
- 아이콘 `assets/icons/items.png#605(x=1392,y=864,48px)` · 원본 `data/content/loot_items.json:509`

### gaol_tally

**날을 센 나무패** / Tally Stick — 일반 · 구현 완료

- 분위기 글: 금이 삼천 개쯤 되다가 멈췄다.
- 값 2 gp · 무게 0.1 kg
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 등불 간수 8명(총 ×9); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 사슬잡이 간수 4명(총 ×5); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 형리 타울 `taul` — 조건: 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 물 밑의 죄수 `water_1` ×2 — 조건: `lg_water_dry`; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 등불 간수(조우 `lg_drain`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 물 밑의 죄수(조우 `lg_water`)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#419(x=144,y=624,48px)` · 원본 `data/content/loot_items.json:527`

### sundial_splinter

**해시계 조각** / Sundial Splinter — 일반 · 구현 완료

- 분위기 글: 그림자가 언제나 같은 쪽으로 눕는다.
- 값 6 gp · 무게 0.1 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 진흙 골렘 `ca_clay_0`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 뿔 악마 `ca_devil_0`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 마그민 `ca_forge_4`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 경비대장 `ca_knights_0`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 호박 망령 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 축제 종지기 `fest_wraith_2`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 `sewer_shade_1`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_west_tower`) 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) 2명(총 ×2); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 궁정 마법사 `court_mage_2`; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 호박 망령 `hall_wraith_3`; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 베스페론 `vesperon`
- 쓰는 곳: 연금술 재료 → 경계의 영약 — recipe `elixir_of_vigilance`
- 아이콘 `assets/icons/items.png#1053(x=1392,y=1536,48px)` · 원본 `data/content/loot_items.json:545`

### vartan_scrip

**바르탄 급료표** / Vartan Pay Chit — 일반 · 구현 완료

- 분위기 글: '다음 달에.' 여섯 번 적혀 있다.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 영지 경비(조우 `af_debt`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 영지 경비(조우 `vm_manor`) 3명(총 ×3)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1099(x=528,y=1632,48px)` · 원본 `data/content/loot_items.json:563`
