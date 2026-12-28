# 도구·잡화

50개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).

### acid_vial

**산 약병** / Acid — 일반 · 구현 완료

- 설명: 던지기: 반경 1칸, 민첩 내성 DC 13 실패 시 2d6 산 피해, 산 표면
- 데이터 메모: BG3: 공격 하나 대신 던진다(던지기 거리). 반경 1칸(2m) 민첩 내성 DC 13 실패 시 2d6 산, 산 표면.
- 값 16 gp · 무게 0.45 kg
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `sw_pudding_crate` ×3; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `vm_ankheg_crate` ×2; 상점 「캠프 보급관」 재고 ×2; 연금술: 독샘 ×2, 마법사의 잉크 ×1 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#49(x=816,y=48,48px)` · 원본 `data/content/items.json:489`

### alchemists_fire

**연금술사의 불** / Alchemist's Fire — 일반 · 구현 완료

- 설명: 던지기: 반경 2칸: 연소 3턴, 화염 표면
- 데이터 메모: BG3: 공격 하나 대신 던진다(던지기 거리). 반경 2칸(3m) 연소 3턴 + 불 표면.
- 값 13 gp · 무게 0.45 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `hollow_stash`; [언덕길](../02_World_and_Maps/ember_road.md): 살펴보기 「돌무더기 밑」 성공; [언덕길](../02_World_and_Maps/ember_road.md): 살펴보기 「돌무더기 밑」 성공; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 `rise_guard_1` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 물체·상자 `os_hydra_crate` ×3; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 `collector_a`; 상점 「캠프 보급관」 재고 ×2; 연금술: 꺼지지 않는 불씨 ×1, 고블린 노리개 ×2 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#54(x=1056,y=48,48px)` · 원본 `data/content/items.json:519`

### holy_water

**성수** / Holy Water — 일반 · 구현 완료

- 설명: 던지기: 반경 1칸, 민첩 내성 DC 13 실패 시 3d6 광휘 피해, 물 표면
- 데이터 메모: BG3: 공격 하나 대신 던진다(던지기 거리). 반경 1칸(2m) 악마·언데드 민첩 내성 DC 13 — 3d6 광휘(성공 절반), 물 표면.
- 값 20 gp · 무게 0.45 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 저녁의 집 수사 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 저녁의 집 수사 `rr_house_3` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `ch_vestry`(잠김 DC 10) ×2; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 저녁의 집 수사 `block_priest_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 수금 수사 페넬 `fenel_last` — 조건: (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 저녁의 집 수사 2명(총 ×2); [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `nave_crate`; [해시계탑](../02_World_and_Maps/gnomon.md): 물체·상자 `chapel_crate` ×2; [해시계탑](../02_World_and_Maps/gnomon.md): 품·시체 — 저녁의 수사 3명(총 ×3); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 경비 수사 2명(총 ×2); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 저녁의 집 수사 `shelter_brother_3`; [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `sift_chest`(잠김 DC 15); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `store_chest`(잠김 DC 15) ×2; [한낮 수도원](../02_World_and_Maps/noonhold.md): 물체·상자 `nave_pantry`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 파수 수사 `abbot_guard_0` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 숙사 지기 수사 `dorm_monk` — 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 저녁을 보는 수사 2명(총 ×2); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 한낮의 파수 수사 `gate_warden_2` — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 한낮의 수사 `nave_monk_0` — 조건: 꺼짐(`nh_mirror_broken`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 물체·상자 `sg_vampires_chest`(잠김 DC 15) ×3; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `vm_graves_chest`(잠김 DC 15) ×2; 상점 「캠프 보급관」 재고; 상점 「물방앗간 보급」 재고 ×2; 상점 「레나의 베틀 가게」 재고; 연금술: 흐르는 물방울 ×2, 기도 패 ×1 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#541(x=1392,y=768,48px)` · 원본 `data/content/items.json:547`

### oil_flask

**기름병** / Oil — 일반 · 구현 완료

- 설명: 던지기: 반경 2칸, 기름 표면
- 데이터 메모: BG3: 공격 하나 대신 던진다(던지기 거리). 반경 2칸(3m) 기름 표면(불이 붙는다).
- 값 7 gp · 무게 0.45 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `river_crate`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `alley_crate` ×2; [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `west_stores` ×3; [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `water_stores` ×4; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 물체·상자 `slope_crate` ×2; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 숯을 세는 병사 `cw_guard_a` — 조건: 꺼짐(`cw_drove`); [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `lm_lamp_crate` ×2; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `store_crate` ×2; [한낮 수도원](../02_World_and_Maps/noonhold.md): 물체·상자 `gorge_crate`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 물체·상자 `stacks_larder`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 물체·상자 `tower_stores` ×2; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 물체·상자 `wall_chest`(잠김 DC 15); [별배 무덤](../02_World_and_Maps/starwreck.md): 품·시체 — 유리 줍는 마디 `madi` — 조건: 꺼짐(`dead_madi`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 물체·상자 `oil_crate` ×2; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `gallery_crate` ×2; 상점 「캠프 보급관」 재고 ×3; 상점 「물방앗간 보급」 재고 ×3; 상점 「느린 해 여관 물건」 재고 ×4; 상점 「레나의 베틀 가게」 재고 ×2; 상점 「처마 밑 보따리」 재고 ×2; 상점 「마디의 유리 자루」 재고 ×3 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#659(x=912,y=960,48px)` · 원본 `data/content/items.json:589`

### flashblinder

**섬광탄** / Flashblinder — 고급 · 구현 완료

- 설명: 던지기: 반경 4칸, 건강 내성 DC 16 실패 시 실명 10턴
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 4칸(6m) 건강 내성 DC 16 실패 시 실명 10턴. 값은 추정.
- 값 30 gp · 무게 0.5 kg
- 얻는 곳: 연금술: 한낮 유리 ×5, 태엽 부스러기 ×2 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#392(x=384,y=576,48px)` · 원본 `data/content/items.json:4825`

### grease_bottle

**기름때 병** / Grease Bottle — 일반 · 구현 완료

- 설명: 던지기: 반경 2칸, 민첩 내성 DC 12 실패 시 넘어짐 1턴, 미끄러운 기름 표면
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 2칸(3m) 기름때 표면, 민첩 내성 DC 12 실패 시 넘어짐. 값은 추정.
- 값 15 gp · 무게 0.5 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 `rise_guard_3` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#483(x=144,y=720,48px)` · 원본 `data/content/items.json:4854`

### ochre_jelly_slime

**황토 젤리 점액** / Ochre Jelly Slime — 일반 · 구현 완료

- 설명: 던지기: 반경 1칸: 1d4+2 화염 피해, 연소 5턴
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 1칸 1d4+2 화염 + 연소 5턴(내성 없음). 값은 추정.
- 값 10 gp · 무게 0.5 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `lm_slops_crate` ×2 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#656(x=768,y=960,48px)` · 원본 `data/content/items.json:4883`

### smokepowder_bomb

**연기 화약 폭탄** / Smokepowder Bomb — 고급 · 구현 완료

- 설명: 던지기: 반경 3칸, 민첩 내성 DC 12 실패 시 3d4+9 역장 피해
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 3칸(4m) 3d4+9 역장, 민첩 내성 DC 12 성공 절반. 값은 추정.
- 값 30 gp · 무게 0.5 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 거간꾼 트릭 `trick` — 조건: 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 트릭의 칼잡이 2명(총 ×2); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`); [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `sw_roper_crate`; 상점 「캠프 보급관」 재고; 상점 「이름 없는 가게」 재고 ×2; 연금술: 꺼지지 않는 불씨 ×3, 병사의 허리띠 고리 ×2 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#817(x=816,y=1200,48px)` · 원본 `data/content/items.json:4915`

### spiked_bulb

**가시 구근** / Spiked Bulb — 일반 · 구현 완료

- 설명: 던지기: 반경 3칸: 1 관통 피해, 출혈 1턴
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 3칸(4m) 관통 1 + 출혈 1턴. 값은 추정.
- 값 20 gp · 무게 0.5 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 장터에서 온 빚꾼 `lm_debtor_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#1007(x=720,y=1488,48px)` · 원본 `data/content/items.json:4952`

### web_grenade

**거미줄 수류탄** / Web Grenade — 일반 · 구현 완료

- 설명: 던지기: 반경 2칸, 거미줄 표면
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 2칸(3m) 거미줄 표면. 값은 추정.
- 값 20 gp · 무게 0.5 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래 재는 이 `rise_guard_2` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 `rise_guard_4` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `vm_webs_crate` ×2; 연금술: 거미줄 타래 ×5, 태엽 부스러기 ×1 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#1131(x=528,y=1680,48px)` · 원본 `data/content/items.json:4984`

### concussion_grenade

**충격 수류탄** / Concussion Grenade — 희귀 · 구현 완료

- 설명: 던지기: 반경 1칸, 민첩 내성 DC 18 실패 시 5d10+18 천둥 피해
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 1칸(2m) 5d10+18 천둥, 민첩 내성 DC 18 성공 절반. 값은 추정.
- 값 80 gp · 무게 0.5 kg
- 얻는 곳: 대화 [sq_gren/gift](../04_Dialogue_Database/sq_gren.md#node-gift)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#179(x=912,y=240,48px)` · 원본 `data/content/items.json:5005`

### poisonous_slime_bomb

**독 점액 폭탄** / Poisonous Slime Bomb — 일반 · 구현 완료

- 설명: 던지기: 반경 2칸, 건강 내성 DC 11 실패 시 1d4+1 독 피해, 중독 1턴
- 데이터 메모: BG3(bg3.wiki Grenades): 공격 하나 대신 던진다. 반경 2칸(3m) 1d4+1 독, 건강 내성 DC 11 실패 시 중독 1턴(독 구름은 뺌). 값은 추정.
- 값 15 gp · 무게 0.5 kg
- 얻는 곳: 연금술: 홀씨 갓 ×2, 뼈 호루라기 ×2 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#693(x=1008,y=1008,48px)` · 원본 `data/content/items.json:5042`

### arrow_of_acid

**산의 화살** / Arrow of Acid — 일반 · 구현 완료

- 설명: 화살: 반경 1칸, 민첩 내성 DC 13 실패 시 2d4 산 피해, 산 표면
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 대상 칸 반경 1칸 2d4 산(민첩 내성 무효) + 산 표면.
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 진영을 지키는 병사 `cw_guard_b` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`) · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#66(x=96,y=96,48px)` · 원본 `data/content/items.json:5083`

### arrow_of_fire

**불의 화살** / Arrow of Fire — 일반 · 구현 완료

- 설명: 화살: 반경 1칸, 민첩 내성 DC 13 실패 시 2d4 화염 피해, 화염 표면
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 반경 1칸 2d4 화염(민첩 내성 무효) + 불 표면 2턴.
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `ashcloak_armory` ×4; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `av_hawks_crate` ×2; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `undercroft_cache` ×3; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `den_egg_cache` ×4; [언덕길](../02_World_and_Maps/ember_road.md): 물체·상자 `ledge_lookout_kit` ×3; 대화 [marok_camp/tl_wind](../04_Dialogue_Database/marok_camp.md#node-tl_wind) ×4; 상점 「캠프 보급관」 재고 ×5 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#74(x=480,y=96,48px)` · 원본 `data/content/items.json:5114`

### arrow_of_ice

**얼음 화살** / Arrow of Ice — 일반 · 구현 완료

- 설명: 화살: 반경 1칸, 민첩 내성 DC 13 실패 시 2d4 냉기 피해, 얼음 표면
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 반경 1칸 2d4 냉기(민첩 내성 무효) + 얼음 표면 2턴.
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `watch_pack` ×4; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `bf_plinth_chest`(잠김 DC 15) ×3; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `bf_quiver` ×5; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 영지 경비(조우 `vm_manor`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 물체·상자 `bf_plinth_chest`(잠김 DC 15) ×3; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 물체·상자 `bf_quiver` ×5; 상점 「캠프 보급관」 재고 ×5 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#76(x=576,y=96,48px)` · 원본 `data/content/items.json:5146`

### arrow_of_lightning

**번개 줄기** / Arrow of Lightning — 일반 · 구현 완료

- 설명: 화살: 반경 1칸, 민첩 내성 DC 13 실패 시 2d4 번개 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 반경 1칸 2d4 번개(민첩 내성 무효).
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 물체·상자 `gs_red_dragon_chest`(잠김 DC 20) ×3 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#77(x=624,y=96,48px)` · 원본 `data/content/items.json:5178`

### arrow_of_darkness

**어둠의 화살** / Arrow of Darkness — 고급 · 구현 완료

- 설명: 화살: 반경 2칸
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 반경 2칸(3m) 마법 어둠 3턴.
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `ledge_crate` ×3 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#70(x=288,y=96,48px)` · 원본 `data/content/items.json:5208`

### arrow_of_roaring_thunder

**울리는 천둥 화살** / Arrow of Roaring Thunder — 고급 · 구현 완료

- 설명: 화살: 반경 1칸
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 반경 1칸 생물 근력 내성 실패 시 3칸 밀려남.
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#81(x=816,y=96,48px)` · 원본 `data/content/items.json:5232`

### arrow_of_many_targets

**여러 표적 화살** / Arrow of Many Targets — 희귀 · 구현 완료

- 설명: 화살: 맞으면 4칸 안 적 3명에게 튄다
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 명중하면 대상 4칸 안 다른 적 3명에게 무기 피해 절반.
- 값 50 gp · 무게 0.05 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `alley_chest`(잠김 DC 15) ×4; [해시계탑](../02_World_and_Maps/gnomon.md): 물체·상자 `guard_crate` ×3
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#78(x=672,y=96,48px)` · 원본 `data/content/items.json:5255`

### arrow_of_arcane_interference

**마법 방해 화살** / Arrow of Arcane Interference — 희귀 · 구현 완료

- 설명: 화살: 명중하면 집중이 끊긴다
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 명중하면 집중이 끊긴다(침묵은 상태가 없어 뺌).
- 값 50 gp · 무게 0.05 kg
- 얻는 곳: [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 물체·상자 `quarry_box` ×2
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#67(x=144,y=96,48px)` · 원본 `data/content/items.json:5278`

### arrow_of_sorrow

**비탄의 화살** / Arrow of Sorrow — 고급 · 구현 완료

- 설명: 화살: 1d4 사령 피해 추가; 회복 막힘 1턴
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 명중 +1d4 사령, 1턴 회복 불가.
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#82(x=864,y=96,48px)` · 원본 `data/content/items.json:5302`

### arrow_of_piercing

**꿰뚫는 화살** / Arrow of Piercing — 일반 · 구현 완료

- 설명: 화살: 대상 뒤 한 줄로 꿰뚫는다
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 명중하면 대상 바로 뒤 생물에게 무기 피해 절반.
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [옛 천문관](../02_World_and_Maps/old_observatory.md): 물체·상자 `ob_gargoyles_crate` ×3; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `sw_earth_crate` ×3 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#80(x=768,y=96,48px)` · 원본 `data/content/items.json:5333`

### barbed_arrow

**미늘 화살** / Barbed Arrow — 일반 · 구현 완료

- 설명: 화살: 출혈 1턴
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 명중하면 출혈.
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `av_poachers_chest`(잠김 DC 10) ×3 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#91(x=1296,y=96,48px)` · 원본 `data/content/items.json:5355`

### smokepowder_arrow

**연기 화약 화살** / Smokepowder Arrow — 희귀 · 구현 완료

- 설명: 화살: 반경 3칸, 민첩 내성 DC 13 실패 시 4d6 화염 피해, 4d6 역장 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 반경 3칸(5m) 4d6 화염 + 4d6 역장(민첩 내성 절반 — [확인 필요] 밀쳐냄은 뺌).
- 값 80 gp · 무게 0.05 kg
- 얻는 곳: 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth) ×3; 대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof) ×3; 대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie) ×3
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#816(x=768,y=1200,48px)` · 원본 `data/content/items.json:5380`

### arrow_of_aberration_slaying

**기괴체 처치 화살** / Arrow of Aberration Slaying — 매우 희귀 · 구현 완료

- 설명: 화살: 기괴체에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 기괴체에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 80 gp · 무게 0.05 kg
- 얻는 곳: [이름의 서고](../02_World_and_Maps/name_library.md): 물체·상자 `nl_returns` ×3
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#65(x=48,y=96,48px)` · 원본 `data/content/items.json:5429`

### arrow_of_beast_slaying

**야수 처치 화살** / Arrow of Beast Slaying — 고급 · 구현 완료

- 설명: 화살: 짐승에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 야수에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `af_mammoth_crate` ×3; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 물체·상자 `os_chimera_chest`(잠김 DC 15) ×3; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `vm_griffons_crate` ×2 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#68(x=192,y=96,48px)` · 원본 `data/content/items.json:5451`

### arrow_of_construct_slaying

**구조물 처치 화살** / Arrow of Construct Slaying — 고급 · 구현 완료

- 설명: 화살: 구조체에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 구조물에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 10 gp · 무게 0.05 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `ca_clay_chest`(잠김 DC 20) ×3; [옛 천문관](../02_World_and_Maps/old_observatory.md): 물체·상자 `ob_mage_chest`(잠김 DC 15) ×2 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#69(x=240,y=96,48px)` · 원본 `data/content/items.json:5473`

### arrow_of_dragon_slaying

**용 처치 화살** / Arrow of Dragon Slaying — 매우 희귀 · 구현 완료

- 설명: 화살: 용에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 용에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 80 gp · 무게 0.05 kg
- 얻는 곳: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 물체·상자 `hoard_chest`(잠김 DC 20) ×2
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#71(x=336,y=96,48px)` · 원본 `data/content/items.json:5495`

### arrow_of_elemental_slaying

**원소 처치 화살** / Arrow of Elemental Slaying — 고급 · 구현 완료

- 설명: 화살: 정령에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 원소에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 물체·상자 `af_ember_crate` ×2; [옛 천문관](../02_World_and_Maps/old_observatory.md): 물체·상자 `ob_wind_crate` ×2 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#72(x=384,y=96,48px)` · 원본 `data/content/items.json:5517`

### arrow_of_fiend_slaying

**악마 처치 화살** / Arrow of Fiend Slaying — 고급 · 구현 완료

- 설명: 화살: 악마에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 악마에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `ca_devil_chest`(잠김 DC 20) ×3; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 조장 `foreman`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 물체·상자 `vs_vrock_crate` ×2 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#73(x=432,y=96,48px)` · 원본 `data/content/items.json:5539`

### arrow_of_humanoid_slaying

**인간형 처치 화살** / Arrow of Humanoid Slaying — 매우 희귀 · 구현 완료

- 설명: 화살: 인간형에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 인간형에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 80 gp · 무게 0.05 kg
- 얻는 곳: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 물체·상자 `captain_chest`(잠김 DC 15)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#75(x=528,y=96,48px)` · 원본 `data/content/items.json:5561`

### arrow_of_monstrosity_slaying

**괴물 처치 화살** / Arrow of Monstrosity Slaying — 고급 · 구현 완료

- 설명: 화살: 괴물에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 괴물에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: [옛 천문관](../02_World_and_Maps/old_observatory.md): 물체·상자 `ob_manticores_crate` ×2; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined` · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#79(x=720,y=96,48px)` · 원본 `data/content/items.json:5583`

### arrow_of_undead_slaying

**언데드 처치 화살** / Arrow of Undead Slaying — 고급 · 구현 완료

- 설명: 화살: 언데드에게 치명타 피해
- 데이터 메모: BG3(bg3.wiki Arrows): 활·석궁 원거리 공격 하나 + 언데드에 명중하면 무기 피해 주사위 한 번 더(BG3 무기 피해 2배).
- 값 20 gp · 무게 0.05 kg
- 얻는 곳: [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 물체·상자 `sg_wraith_crate` ×2; 상점 「느린 해 여관 물건」 재고 ×4 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#83(x=912,y=96,48px)` · 원본 `data/content/items.json:5605`

### basic_poison

**기본 독** / Basic Poison — 일반 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 기본 독 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 11 실패 중독.
- 값 20 gp · 무게 0.2 kg
- 얻는 곳: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 정원지기 수사 `gardener`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)); 상점 「캠프 보급관」 재고 ×2; 상점 「저녁의 집 물품」 재고 ×3; 연금술: 독샘 ×3, 짐승 송곳니 ×1 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기; 품에서 훔치면 쪽지 글이 나옴 — pocket `odd_gardener`
- 아이콘 `assets/icons/items.png#94(x=1440,y=96,48px)` · 원본 `data/content/items.json:5627`

### crawler_mucus

**기어다니는 자 점액** / Crawler Mucus — 희귀 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 기어다니는 자 점액 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 13 실패 중독·마비 2턴.
- 값 50 gp · 무게 0.2 kg
- 얻는 곳: [이름의 서고](../02_World_and_Maps/name_library.md): 물체·상자 `nl_lost`; [옛 천문관](../02_World_and_Maps/old_observatory.md): 물체·상자 `ob_phase_crate`
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#300(x=576,y=432,48px)` · 원본 `data/content/items.json:5648`

### dark_elf_poison

**어둠 엘프 독** / Dark Elf Poison — 고급 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 어둠 엘프 독 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 13 실패 중독·잠듦 3턴.
- 값 30 gp · 무게 0.2 kg
- 얻는 곳: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 물체·상자 `he_pilgrims_chest`(잠김 DC 15) ×2; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 `bout_second_1` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`); 상점 「저녁의 집 물품」 재고; 상점 「이름 없는 가게」 재고 ×2; 연금술: 어둠 조각 ×4, 독샘 ×1 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#309(x=1008,y=432,48px)` · 원본 `data/content/items.json:5669`

### malice

**악의** / Malice — 희귀 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 악의 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 15 실패 실명·중독 3턴.
- 값 90 gp · 무게 0.2 kg
- 얻는 곳: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 물체·상자 `drowned_pack`
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#610(x=96,y=912,48px)` · 원본 `data/content/items.json:5690`

### purple_worm_toxin

**보라 벌레 독소** / Purple Worm Toxin — 매우 희귀 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 보라 벌레 독소 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 19 실패 다음 턴 1d10 독.
- 값 160 gp · 무게 0.2 kg
- 얻는 곳: [기억의 투기장](../02_World_and_Maps/memory_arena.md): 이름 있는 전리품 — 거짓말하는 숲 `ma_green` — 조건: `ma_call_green` 그리고 꺼짐(`dead_ma_green`)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#718(x=672,y=1056,48px)` · 원본 `data/content/items.json:5711`

### serpent_fang_toxin

**뱀 송곳니 독소** / Serpent Fang Toxin — 고급 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 뱀 송곳니 독소 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 13 실패 다음 턴 1d6 독.
- 값 40 gp · 무게 0.2 kg
- 얻는 곳: [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `db_toads_crate`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 물체·상자 `nest_hoard`(잠김 DC 20)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#785(x=816,y=1152,48px)` · 원본 `data/content/items.json:5732`

### simple_toxin

**간단한 독소** / Simple Toxin — 일반 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 간단한 독소 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 11 실패 다음 턴 1d4 독.
- 값 25 gp · 무게 0.2 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `av_nest_crate`; 연금술: 독샘 ×4, 수의 조각 ×1 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#811(x=528,y=1200,48px)` · 원본 `data/content/items.json:5753`

### wyvern_toxin

**와이번 독소** / Wyvern Toxin — 희귀 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 와이번 독소 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 건강 DC 15 실패 다음 턴 1d8 독.
- 값 65 gp · 무게 0.2 kg
- 얻는 곳: 대화 [gs_wida/got](../04_Dialogue_Database/gs_wida.md#node-got)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#1149(x=1392,y=1680,48px)` · 원본 `data/content/items.json:5774`

### oil_of_bane

**재앙의 기름** / Oil of Bane — 희귀 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 재앙의 기름 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 명중 시 매력 DC 11 실패 재앙(명중·내성 −1d4) 2턴.
- 값 40 gp · 무게 0.1 kg
- 얻는 곳: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 물체·상자 `captain_chest`(잠김 DC 15)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#661(x=1008,y=960,48px)` · 원본 `data/content/items.json:5795`

### oil_of_accuracy

**정확의 기름** / Oil of Accuracy — 고급 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 정확의 기름 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 무기 명중 +2.
- 값 20 gp · 무게 0.1 kg
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `ca_forge_chest`(잠김 DC 20); [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `roof_chest`(잠김 DC 15); 연금술: 마법사의 잉크 ×2, 한낮 유리 ×3 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#660(x=960,y=960,48px)` · 원본 `data/content/items.json:5816`

### diluted_oil_of_sharpness

**묽은 예리함의 기름** / Diluted Oil of Sharpness — 고급 · 구현 완료

- 설명: 무기에 바르기(보너스 행동): 명중하면 묽은 예리함의 기름 바름, 10턴
- 데이터 메모: BG3(bg3.wiki Coatings): 보너스 행동으로 무기에 발라 10턴. 코팅은 하나만. 무기 명중·피해 +1.
- 값 25 gp · 무게 0.1 kg
- 얻는 곳: 연금술: 별쇠 부스러기 ×3, 인형의 쇳조각 ×2 · 상점 무작위 진열 후보(이름 없는 가게)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#325(x=240,y=480,48px)` · 원본 `data/content/items.json:5837`

### bell_dust

**종 가루** / Bell Dust — 고급 · 구현 완료

- 설명: 던지기: 반경 1칸, 건강 내성 DC 13 실패 시 2d8 천둥 피해
- 데이터 메모: 던지기: 반경 1칸, 건강 DC 13 실패 시 천둥 2d8. 종 구덩이의 청동 가루 — 부딪치면 운다.
- 값 30 gp · 무게 0.2 kg
- 얻는 곳: [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `quarry_chest`(잠김 DC 15); [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `founder_chest`(잠김 DC 0) ×2; 대화 [db_pim_bell/sell](../04_Dialogue_Database/db_pim_bell.md#node-sell) 선택지 1 ×3; 상점 「레나의 베틀 가게」 재고 ×2
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#101(x=240,y=144,48px)` · 원본 `data/content/regions/drowned_bells_items.json:12`

### spore_flask

**홀씨 병** / Spore Flask — 고급 · 구현 완료

- 설명: 던지기: 반경 2칸, 건강 내성 DC 14 실패 시 3d6 독 피해, 중독 1턴
- 데이터 메모: 던지기: 반경 2칸, 건강 DC 14 실패 시 독 3d6 + 중독 1턴.
- 값 45 gp · 무게 0.3 kg
- 얻는 곳: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 물체·상자 `terrace_chest`(잠김 DC 15) ×2; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 물체·상자 `gallery_chest`(잠김 DC 10) ×2
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#1019(x=1296,y=1488,48px)` · 원본 `data/content/regions/greyear_warren_items.json:10`

### hourglass_sand

**시간 모래 한 줌** / A Handful of Hour-Sand — 고급 · 구현 완료

- 설명: 던지기: 반경 1칸, 지혜 내성 DC 13 실패 시 느려짐 2턴
- 데이터 메모: 던지기: 반경 1칸, 지혜 DC 13 실패 시 2턴 느려짐(감속 주문과 같은 상태).
- 값 40 gp · 무게 0.2 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `yard_goods`; [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `sift_chest`(잠김 DC 15) ×2; [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `archive_chest`(잠김 DC 15); [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `hours_chest`(잠김 DC 15) ×2; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 밀을 파는 사람 `folk_0` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 모래시계 조합 경비 `gate_guard_2` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 심부름꾼 핌 `pim_runner` — 조건: `db_pim_leaves` 그리고 꺼짐(`dead_pim`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 조합장 살로메 바인 `salome` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 하를 `sd_harl` — 조건: `sd_sold`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 빚꾼 장사꾼 `stall_folk` — 조건: `lm_market_freed`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 감독 바스코 `vasco` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 저울지기 벨로 `vello` ×3 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); 상점 「조합 가게」 재고 ×2; 상점 「조합 가게(지분 가진 이)」 재고 ×6
- 쓰는 곳: 마시기·던지기·쓰기; 품에서 훔치면 쪽지 글이 나옴 — pocket `vello`
- 아이콘 `assets/icons/items.png#550(x=288,y=816,48px)` · 원본 `data/content/regions/lent_market_items.json:6`

### lantern_glass

**간수장의 등유리** / Warden's Lamp-Glass — 고급 · 구현 완료

- 설명: 던지기: 반경 2칸, 건강 내성 DC 15 실패 시 2d6 광휘 피해, 실명 1턴
- 데이터 메모: 던지기: 반경 2칸, 건강 DC 15 실패 시 광휘 2d6과 1턴 눈멂. 십오 년 치 빛이 유리에 배었다.
- 값 60 gp · 무게 0.3 kg
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `warden_chest`(잠김 DC 20); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`)
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#579(x=144,y=864,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:11`

### ash_glass_beads

**재 유리구슬** / Ash-Glass Beads — 고급 · 구현 완료

- 설명: 던지기: 반경 1칸, 건강 내성 DC 13 실패 시 1d8 광휘 피해, 실명 1턴
- 데이터 메모: 던지기: 반경 1칸, 건강 DC 13 실패 시 광휘 1d8과 실명 1턴. 반지가 녹아 굳은 유리다.
- 값 26 gp · 무게 0.1 kg
- 얻는 곳: [한낮 수도원](../02_World_and_Maps/noonhold.md): 물체·상자 `cellar_chest`(잠김 DC 15); 대화 [nh_hesta/truth](../04_Dialogue_Database/nh_hesta.md#node-truth) 선택지 1; 상점 「처마 밑 보따리」 재고
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#84(x=960,y=96,48px)` · 원본 `data/content/regions/noonhold_items.json:13`

### star_powder

**별가루** / Star Powder — 고급 · 구현 완료

- 설명: 던지기: 반경 2칸, 민첩 내성 DC 14 실패 시 3d6 광휘 피해, 실명 1턴
- 데이터 메모: 던지기: 반경 2칸, 민첩 DC 14 실패 시 광휘 3d6 + 실명 1턴.
- 값 50 gp · 무게 0.1 kg
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `field_crate`; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `camp_cache`(잠김 DC 15) ×2; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `hold_locker`(잠김 DC 20) ×3; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `captain_chest`(잠김 DC 15) ×2; [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `prow_chest`(잠김 DC 15) ×2; 상점 「마디의 유리 자루」 재고 ×4
- 쓰는 곳: 마시기·던지기·쓰기
- 아이콘 `assets/icons/items.png#1037(x=624,y=1536,48px)` · 원본 `data/content/regions/starwreck_items.json:11`
