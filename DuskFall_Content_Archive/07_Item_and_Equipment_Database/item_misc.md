# 이야기 물건

31개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).

### tc_ring

**간수의 열쇠 꾸러미** / Gaoler's Key Ring — 일반 · 구현 완료

- 데이터 메모: 초소 지하 감방(tithe_cells) — 플레이어 감방과 압수품 창고의 열쇠. 졸린 간수의 허리춤에 있다(pockets.json tc_gaoler).
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 품·시체 — 졸린 간수 `gaoler` — 조건: 꺼짐(`tc_gaoler_fooled`); 대화 [tc_gaoler/fooled](../04_Dialogue_Database/tc_gaoler.md#node-fooled)
- 쓰는 곳: 자물쇠 `cell_a`의 열쇠 — [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `cell_a`; 자물쇠 `belongings_door`의 열쇠 — [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) 물체·장치 `belongings_door`
- 아이콘 `assets/icons/items.png#1070(x=672,y=1584,48px)` · 원본 `data/content/items.json:25038`

### dawn_shard

**새벽 조각** / Dawn Shard — 희귀 · 구현 완료

- 데이터 메모: 황혼낙하 2막 이야기 물건. 셋째 닻이 끊어질 때 떨어진 해의 조각. 멈춘 사람 하나의 시간을 다시 흐르게 한다. 한 번만 — 쓰임은 대화 선택지로만(값 0이라 팔 수 없다).
- 값 0 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 살펴보기 「유리 흙」 성공; 대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce)
- 쓰는 곳: 대화에서 건넴(노드 `torvan_rine/shard`) — 대화 [torvan_rine/shard](../04_Dialogue_Database/torvan_rine.md#node-shard); 대화에서 건넴(노드 `torvan_rine_alone/shard`) — 대화 [torvan_rine_alone/shard](../04_Dialogue_Database/torvan_rine_alone.md#node-shard)
- 아이콘 `assets/icons/items.png#310(x=1056,y=432,48px)` · 원본 `data/content/items.json:25053`

### lump_of_coal

**숯 한 덩이** / Lump of Coal — 일반 · 구현 완료

- 데이터 메모: 재수 없는 소매치기의 장갑이 훔칠 때마다 남기는 숯. 쓸모는 없다.
- 값 0 gp · 무게 0.05 kg
- 얻는 곳: [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 물체·상자 `kiln_b` ×2
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 1; 선택하면 건넴 — 대화 [ff_mup/coal_no](../04_Dialogue_Database/ff_mup.md#node-coal_no) 선택지 1
- 아이콘 `assets/icons/items.png#606(x=1440,y=864,48px)` · 원본 `data/content/items.json:25107`

### farm_ring

**농가 안주인의 은반지** / The Farmwife's Silver Ring — 일반 · 구현 완료

- 분위기 글: 안쪽에 사과 한 알이 새겨져 있다.
- 값 25 gp · 무게 0.02 kg
- 얻는 곳: 대화 [sq_felik/ring](../04_Dialogue_Database/sq_felik.md#node-ring)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#382(x=1440,y=528,48px)` · 원본 `data/content/items.json:25122`

### wage_day

**이름이 적힌 하루** / A Day with a Name on It — 일반 · 구현 완료

- 분위기 글: 모래 한 병. 종이에 '둔칸, 하루'라고 적혀 있다.
- 값 0 gp · 무게 0.2 kg
- 얻는 곳: 대화 [sq_vasco/give](../04_Dialogue_Database/sq_vasco.md#node-give); 대화 [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all); 대화 [sq_vasco/bribe](../04_Dialogue_Database/sq_vasco.md#node-bribe)
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 1; 선택하면 건넴 — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 1
- 아이콘 `assets/icons/items.png#1112(x=1152,y=1632,48px)` · 원본 `data/content/items.json:25123`

### magpie_chick

**까치 새끼** / Magpie Chick — 일반 · 구현 완료

- 분위기 글: 꽉 쥐면 안 된다. 숨 쉬게.
- 값 0 gp · 무게 0.1 kg
- 얻는 곳: 대화 [sq_midge/nest](../04_Dialogue_Database/sq_midge.md#node-nest)
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_magpie/peck](../04_Dialogue_Database/sq_magpie.md#node-peck) 선택지 1; 선택하면 건넴 — 대화 [sq_magpie/peck](../04_Dialogue_Database/sq_magpie.md#node-peck) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_midge/again](../04_Dialogue_Database/sq_midge.md#node-again) 선택지 2
- 아이콘 `assets/icons/items.png#609(x=48,y=912,48px)` · 원본 `data/content/items.json:25124`

### foreman_ledger

**감독의 품삯 장부** / The Foreman's Wage Ledger — 일반 · 구현 완료

- 분위기 글: 받았다는 서명 마흔 개가 전부 같은 글씨다.
- 값 2 gp · 무게 0.8 kg
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 물체·상자 `vasco_desk`
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_vasco/dun](../04_Dialogue_Database/sq_vasco.md#node-dun) 선택지 1
- 아이콘 `assets/icons/items.png#398(x=672,y=576,48px)` · 원본 `data/content/items.json:25125`

### sealed_box

**봉한 상자** / Sealed Box — 일반 · 구현 완료

- 분위기 글: 뚜껑에 '열어 보지 마시오'라고 적혀 있다. 밤에 귀를 대면 새소리가 난다.
- 값 0 gp · 무게 1.2 kg
- 얻는 곳: 대화 [sq_rund/take](../04_Dialogue_Database/sq_rund.md#node-take)
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [lm_stall/a](../04_Dialogue_Database/lm_stall.md#node-a) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [lm_stall/p](../04_Dialogue_Database/lm_stall.md#node-p) 선택지 2; 선택하면 건넴 — 대화 [lm_stall/morning](../04_Dialogue_Database/lm_stall.md#node-morning) 선택지 1; 대화에서 건넴(노드 `sq_box_night/open`) — 대화 [sq_box_night/open](../04_Dialogue_Database/sq_box_night.md#node-open); 선택지 조건(지니고 있어야 보임) — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 2; 선택하면 건넴 — 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 1; 선택하면 건넴 — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 1; 대화에서 건넴(노드 `sq_odette/own`) — 대화 [sq_odette/own](../04_Dialogue_Database/sq_odette.md#node-own)
- 아이콘 `assets/icons/items.png#781(x=624,y=1152,48px)` · 원본 `data/content/items.json:25127`

### empty_box

**빈 상자** / Empty Box — 일반 · 구현 완료

- 분위기 글: 바닥에서 아직 빵 냄새가 난다.
- 값 0 gp · 무게 0.6 kg
- 얻는 곳: 대화 [sq_box_night/open](../04_Dialogue_Database/sq_box_night.md#node-open)
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 3; 대화에서 건넴(노드 `sq_odette/told`) — 대화 [sq_odette/told](../04_Dialogue_Database/sq_odette.md#node-told); 대화에서 건넴(노드 `sq_odette/pay`) — 대화 [sq_odette/pay](../04_Dialogue_Database/sq_odette.md#node-pay); 대화에서 건넴(노드 `sq_odette/nothing`) — 대화 [sq_odette/nothing](../04_Dialogue_Database/sq_odette.md#node-nothing)
- 아이콘 `assets/icons/items.png#374(x=1056,y=528,48px)` · 원본 `data/content/items.json:25128`

### odette_ring

**오데트의 가느다란 반지** / Odette's Thin Ring — 일반 · 구현 완료

- 분위기 글: 열다섯 해를 끼고 있어서 닳았다.
- 값 0 gp · 무게 0.02 kg
- 얻는 곳: 대화 [sq_odette/own](../04_Dialogue_Database/sq_odette.md#node-own); 대화 [sq_odette/told](../04_Dialogue_Database/sq_odette.md#node-told); 대화 [sq_odette/pay](../04_Dialogue_Database/sq_odette.md#node-pay); 대화 [sq_odette/sold](../04_Dialogue_Database/sq_odette.md#node-sold); 대화 [sq_odette/gave](../04_Dialogue_Database/sq_odette.md#node-gave)
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 2; 선택하면 건넴 — 대화 [sq_feren/greet](../04_Dialogue_Database/sq_feren.md#node-greet) 선택지 2
- 아이콘 `assets/icons/items.png#658(x=864,y=960,48px)` · 원본 `data/content/items.json:25129`

### soy_crock

**예순 해 된 간장독** / A Sixty-Year Soy Crock — 일반 · 구현 완료

- 분위기 글: 뛰거나 떨어지면 깨진다. 맨 밑에는 시어머니가 담근 것이 아직 있다.
- 값 0 gp · 무게 45 kg
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `denna_crock`
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 4; 대화에서 건넴(노드 `sq_denna/whole`) — 대화 [sq_denna/whole](../04_Dialogue_Database/sq_denna.md#node-whole)
- 아이콘 `assets/icons/items.png#827(x=1296,y=1200,48px)` · 원본 `data/content/items.json:25130`

### soy_dregs

**간장 한 국자** / One Ladle of Soy — 일반 · 사용되지 않음

- 분위기 글: 깨진 독의 바닥에 고여 있던 것. 예순 해의 나머지.
- 값 0 gp · 무게 0.3 kg
- 얻는 곳: 정해진 곳 없음 ⚠
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 3; 대화에서 건넴(노드 `sq_denna/seed`) — 대화 [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed); 대화에서 건넴(노드 `sq_denna/mended`) — 대화 [sq_denna/mended](../04_Dialogue_Database/sq_denna.md#node-mended); 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/swap_no](../04_Dialogue_Database/sq_denna.md#node-swap_no) 선택지 1
- 아이콘 `assets/icons/items.png#828(x=1344,y=1200,48px)` · 원본 `data/content/items.json:25131`

### plain_crock

**빈 독** / An Empty Crock — 일반 · 구현 완료

- 분위기 글: 아직 아무 이야기도 담기지 않았다.
- 값 1 gp · 무게 22 kg
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 물체·상자 `camp_crock`
- 쓰는 곳: 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/wait](../04_Dialogue_Database/sq_denna.md#node-wait) 선택지 4; 선택지 조건(지니고 있어야 보임) — 대화 [sq_denna/honest](../04_Dialogue_Database/sq_denna.md#node-honest) 선택지 1; 대화에서 건넴(노드 `sq_denna/seed`) — 대화 [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed); 대화에서 건넴(노드 `sq_denna/swap_ok`) — 대화 [sq_denna/swap_ok](../04_Dialogue_Database/sq_denna.md#node-swap_ok); 대화에서 건넴(노드 `sq_denna/flee`) — 대화 [sq_denna/flee](../04_Dialogue_Database/sq_denna.md#node-flee)
- 아이콘 `assets/icons/items.png#687(x=720,y=1008,48px)` · 원본 `data/content/items.json:25132`

### candle_stub

**타다 남은 초** / Candle Stub — 일반 · 구현 완료

- 분위기 글: 심지가 아직 손톱만큼 남았다.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 보르스 데일 `bors` — 조건: `act1_refugees_saved` 그리고 `torvan_captain_spared`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 피난민 `mill_refugee_0` — 조건: `act1_refugees_saved`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 재망토 하벨 `lg_face_havel` — 조건: `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 등을 든 사람 `march_2` — 조건: 꺼짐(`fest_march_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 쉼터에서 깨어난 이 `procession_0` — 조건: `house_kept_freed`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 `sewer_shade_1`; [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md): 시체 — 산적 두목 `camp_keeper`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 조는 간수 보름 `cw_jailer` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 품·시체 — 토비 `tobi_home` — 조건: `cw_tobi_home`; [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 뱃사공 핌 `pim_after` — 조건: (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 느린 일꾼 `duncan`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 왈패 `lm_gladiator_2`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 돌 놓는 페코 `peco`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 보미 `sd_bomi` — 조건: `sd_sold`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 하를 `sd_harl` — 조건: `sd_sold`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 조합 가게 점원 `stall_guild` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); [이름의 서고](../02_World_and_Maps/name_library.md): 품·시체 — 이름 없는 여자 `nl_marthe` — 조건: 꺼짐(`nl_names_free`) 그리고 꺼짐(`dead_nl_marthe`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 재가 되라고 말하던 이 `gorge_ash_3`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 처마지기 노나 `nona` — 조건: 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 광전사 `os_oni_1`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 증원 시체 — 호박 망령(조우 `os_cloister`); [별배 무덤](../02_World_and_Maps/starwreck.md): 품·시체 — 시계지기 유그 `yug` — 조건: 꺼짐(`dead_yug`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 품·시체 — 오딜 `odile`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 보르스 데일 `bors` — 조건: 꺼짐(`torvan_captain_killed`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 사슬에 묶인 회색귀 `chained_greyear_2` — 조건: `goblins_sold`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 깊은 그림자 `vs_shadow`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#151(x=1104,y=192,48px)` · 원본 `data/content/loot_items.json:581`

### broken_blade

**부러진 칼날** / Broken Blade — 일반 · 구현 완료

- 분위기 글: 누가 갈아 보려다 그만둔 자국이 있다.
- 값 2 gp · 무게 0.6 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 코볼트 전사 `av_kobolds_2`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 일어선 피난민 `shrine_dead_c` — 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 위니 `winny_door` — 조건: `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 재망토 기사 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 깊은 그림자 `west_shade_1`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 품·시체 — 마고의 남편 루드 `rud_yard` — 조건: (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`); [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 진흙 파는 토비 `db_mud_digger`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 기사 `ashcloak_se_a`; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 이렌 콜 `iren_foe` — 조건: `iren_fought_last`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 처마지기 노나 `nona_back` — 조건: `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 견습 수사 유니 `yuni_eaves` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 조장 `foreman`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 `bound_refugee_1` — 조건: 꺼짐(`act1_refugees_given`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 피난민 `refugee_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 영지 경비 `tithe_guard_1` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 호박 망령(조우 `vm_border_watch`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 영지 경비(조우 `vm_manor`)
- 개발용 맵에만 있는 자리: forest_ford
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#144(x=768,y=192,48px)` · 원본 `data/content/loot_items.json:599`

### rusty_nails

**녹슨 못 한 줌** / Handful of Rusty Nails — 일반 · 구현 완료

- 분위기 글: 굽은 것을 하나하나 펴 두었다.
- 값 1 gp · 무게 0.2 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 정찰병 `crater_ally_1` — 조건: (`ashcloak_truce` 또는 `ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 피난민 `mill_refugee_1` — 조건: `act1_refugees_saved`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 고요골 사람 `stillvale_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 길 잃은 아이 `winny` — 조건: 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 인양꾼 잠수꾼 `diver_1`; [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 뱃사공 핌 `pim_pit` — 조건: `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_cloister`); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 개 부리는 이 오슬로 `houndmaster` — 조건: `lm_bout1` 그리고 꺼짐(`lm_bout1_won`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 오데트 `odette`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 2명(총 ×2); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래 재는 이 `sift_guard_2` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 사슬잡이 간수 `riot_3` — 조건: `lg_riot` 그리고 꺼짐(`lg_gate_up`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 영지 경비 `manor_guard_0`
- 개발용 맵에만 있는 자리: hill_path
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#768(x=0,y=1152,48px)` · 원본 `data/content/loot_items.json:617`

### twine

**노끈 타래** / Coil of Twine — 일반 · 구현 완료

- 분위기 글: 매듭이 열두 개. 무엇을 센 걸까.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 기사 `ashcloak_camp_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 `field_wraith_b_0`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 숨어 있는 여자 `mariel_cellar` — 조건: `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 `toll_bandit_a`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 고블린 검사(조우 `av_hollow`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 할다 `inn_halda` — 조건: `act1_refugees_saved`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 이름 없는 문지기 `lc_gatekeeper`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 등을 든 사람 `march_4` — 조건: 꺼짐(`fest_march_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 사제 시종(조우 `ca_square`); [재 들판 캠프](../02_World_and_Maps/camp_ash.md): 시체 — 산적 두목 `camp_keeper`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 통나무 끄는 오우거 `cw_ogre` — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 사람 `drowned_2` — 조건: `db_lower_dry`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 기사 `ashcloak_se_a`; [언덕길](../02_World_and_Maps/ember_road.md): 품·시체 — 숯쟁이 메라 `kiln_wife`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 부관 사이라 `sayra`; [고갯길](../02_World_and_Maps/high_pass.md): 품·시체 — 우편지기 도린 `dorrin` — 조건: 꺼짐(`dead_hp_dorrin`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 줄 선 여행자 `folk_3` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 조합장 살로메 바인 `salome` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 등불 간수 `chase_1` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 망령 `sg_wraith_1`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 그림자 `sg_wraith_5`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 간장독 할머니 `denna`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 호박 망령(조우 `vm_border_watch`); [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1093(x=240,y=1632,48px)` · 원본 `data/content/loot_items.json:635`

### whetstone

**숫돌** / Whetstone — 일반 · 구현 완료

- 분위기 글: 가운데가 우묵하게 닳았다.
- 값 2 gp · 무게 0.5 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_4` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 사제 시종(조우 `af_royal_road`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 왈패 `av_poachers_2`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 재망토 기사 `gate_knight_2` — 조건: `act3_with_ashcloak`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 등을 든 사람 `march_5` — 조건: 꺼짐(`fest_march_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 사제(조우 `ca_square`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 품·시체 — 숯쟁이 벤노 `benno`; [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 사람 `drowned_3` — 조건: `db_lower_dry`; [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 늘어진 그림자(조우 `er_wreck`); [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 사제(조우 `gn_chapel`); [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_shelter`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 우편꾼 델 `gd_dell` — 조건: `gd_out_dell`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 `sift_guard_1` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 빵장수 파벨 `pavel` — 조건: 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 마법사 `ob_mage_0`; [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 일어선 사제 2명(총 ×2); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 늘어진 그림자 `stair_shade_2`; [별배 무덤](../02_World_and_Maps/starwreck.md): 증원 시체 — 되풀이하는 선원(조우 `sw_deck`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 피난민 `refugee_6`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 늘어진 그림자 `vm_night_0` — 조건: `vm_night_raid`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1134(x=672,y=1680,48px)` · 원본 `data/content/loot_items.json:653`

### ink_pot

**마른 잉크병** / Dried Ink Pot — 일반 · 구현 완료

- 분위기 글: 물을 부으면 한 줄쯤은 더 쓰겠다.
- 값 2 gp · 무게 0.2 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 새참을 알리던 이 `field_wraith_a_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 루오 `gd_ruo` — 조건: `gd_out_ruo`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 사제 시종 `rr_house_2` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 고요골 사람 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 치유사 유니 `yuni_mill` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 코볼트 전사 `av_kobolds_1`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 산적 칼잡이(조우 `av_toll`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `block_mage_1` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 원장 세레이 담 `block_serei` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 판사 로엔 하스트 `lg_face_roen` — 조건: `lg_home` 그리고 `lg_judge_free`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 재망토 고참 기사(조우 `ca_square`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 사제 시종(조우 `ca_square`); [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md): 시체 — 산적 두목 `camp_keeper`; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 궁정 마법사 `court_mage_1`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 펠릭 `felik_market` — 조건: `bt_met`; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 등불 간수 `chase_3` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 빵장수 파벨 `pavel_wait` — 조건: `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 물 밑의 죄수 `water_3` — 조건: `lg_water_dry`; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 등불 간수(조우 `lg_office`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 견습 수사 유니 `yuni_cell` — 조건: 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 해골 군마 `sg_stable_1`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 시체 — 악령 `sg_wraith_0`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 `bound_refugee_6` — 조건: 꺼짐(`act1_refugees_given`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 광신도 `vm_cult_0`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#561(x=816,y=816,48px)` · 원본 `data/content/loot_items.json:671`

### iron_scrap

**쇳조각** / Iron Scrap — 일반 · 구현 완료

- 분위기 글: 대장간에서는 이런 것도 받는다.
- 값 1 gp · 무게 0.4 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 척후 `av_poachers_0`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 마리엘 `mariel_home` — 조건: `wn_mother` 그리고 `wn_done`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 `tower_bandit_a`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 산적 칼잡이(조우 `av_toll`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `block_mage_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 페렌 `lc_feren`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 재망토 기사 2명(총 ×2); [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 인양꾼 잠수꾼 `diver_0`; [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 재망토 기사(조우 `er_ambush`); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 서리 망령 `ff_shade_0` — 조건: 꺼짐(`ff_thaw`); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 사이라 벨 `sayra_foe` — 조건: `sayra_fought_last`; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 핍 `pib_well` — 조건: `gw_kids_moved` 그리고 꺼짐(`dead_pib`); [고갯길](../02_World_and_Maps/high_pass.md): 시체 — 트롤 `hp_troll_0`; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 서기 도르나 `dorna_wait` — 조건: `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 심부름꾼 미로 `miro_wait` — 조건: `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`); [이름의 서고](../02_World_and_Maps/name_library.md): 증원 시체 — 못 갚은 것(조우 `nl_office`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 옛 원장 에드빈 `edwin` — 조건: 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 품·시체 — 카스 엘스 `kas` — 조건: 꺼짐(`seventh_anchor_cut`); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 선장 오르마 `echo_0` — 조건: 꺼짐(`sw_loop_broken`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 달려온 수금꾼 2명(총 ×2)
- 개발용 맵에만 있는 자리: forest_ford
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#563(x=912,y=816,48px)` · 원본 `data/content/loot_items.json:689`

### leather_belt

**낡은 허리띠** / Worn Belt — 일반 · 구현 완료

- 분위기 글: 구멍을 새로 뚫은 자리가 셋이다.
- 값 2 gp · 무게 0.3 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 과부 이다 `ida` — 조건: `act1_refugees_saved`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 등불 끄던 이 `lamp_shade_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 저녁의 집 수사 `rr_house_3` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 검사 `farm_settler_a` — 조건: `goblins_resettled`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 경비병 2명(총 ×2); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 등지기 베라 `lg_face_vera` — 조건: `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `gt_lamplighter`); [숲속 캠프](../02_World_and_Maps/camp.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [재 들판 캠프](../02_World_and_Maps/camp_ash.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [바위 밑 캠프](../02_World_and_Maps/camp_cave.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [눈막이 캠프](../02_World_and_Maps/camp_snow.md): 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 왈패 `er_fury_2`; [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 품·시체 — 측량사 위다 `wida` — 조건: 꺼짐(`dead_gs_wida`); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 검투사 `lm_gladiator_0`; [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 품·시체 — 관문 마을 사람 2명(총 ×2); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 짐꾼 `carter`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 `collector_b` — 조건: `tc_tis_joined`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 오빈 `obin`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 `bound_refugee_7` — 조건: 꺼짐(`act1_refugees_given`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 과부 이다 `ida`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 피난민 2명(총 ×2)
- 개발용 맵에만 있는 자리: hill_path
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#585(x=432,y=864,48px)` · 원본 `data/content/loot_items.json:707`

### rusty_buckle

**녹슨 고리쇠** / Rusty Buckle — 일반 · 구현 완료

- 분위기 글: 짝은 어디선가 잃어버렸다.
- 값 1 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 저녁의 집 경비 `debt_3` — 조건: `act1_odric_blackmailed`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 정찰대 `hunt_scout_1` — 조건: `ashcloak_fled`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_5` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 늦게 온 상인 `inn_keeper_other` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 원장 세레이 담 `serei_square` — 조건: (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_sewer`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 숯마당 병사 `cw_yard_guard` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`); [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 종 울리는 망자 `drowned_4` — 조건: `db_lower_dry`; [언덕길](../02_World_and_Maps/ember_road.md): 품·시체 — 다친 전령 `rund`; [언덕길](../02_World_and_Maps/ember_road.md): 증원 시체 — 재망토 기사(조우 `er_ambush`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 의심하는 수련자 유트 `novice_1`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 병든 순례자 `pilgrim_1`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 차례를 기다리는 소프 `pilgrim_2` — 조건: 꺼짐(`waiting_sent_home`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 모래 재는 이 `hall_guard_1` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래 재는 이(조우 `lm_hall`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 등지기 베라 `vera` — 조건: 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 한낮의 수사 `abbot_guard_2` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 욜 하른 `yol_eaves` — 조건: `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 `stacks_mage_1`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 하다 `hada`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 늘어진 그림자 `vm_night_1` — 조건: `vm_night_raid`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#767(x=1488,y=1104,48px)` · 원본 `data/content/loot_items.json:725`

### dog_eared_book

**귀 접힌 책** / Dog-Eared Book — 일반 · 구현 완료

- 분위기 글: 접힌 쪽마다 같은 이름에 줄이 그어져 있다.
- 값 4 gp · 무게 0.5 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 늘어진 그림자 `lamp_shade_1`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 산적 칼잡이 `hamon`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 고블린 졸개 `road_gob_b`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 증원 시체 — 산적 칼잡이(조우 `av_toll`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 다리야 `dariya_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 쉼터에서 깨어난 이 2명(총 ×2); [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md): 시체 — 산적 두목 `camp_keeper`; [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md): 시체 — 산적 두목 `camp_keeper`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 놀 전사 `cw_gnolls_2`; [종골](../02_World_and_Maps/drowned_bells.md): 시체 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`); [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_street`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 부엌 수사 `cook`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 병든 순례자 `pilgrim_5`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 늙은 시계공 하르 `lm_clockmaker`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 밥집 도나 `lm_cook`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 마리엘 `mariel_market` — 조건: 꺼짐(`wn_mother_left`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 등불 간수 2명(총 ×2); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 형리 타울 `taul_ally` — 조건: `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); [이름의 서고](../02_World_and_Maps/name_library.md): 품·시체 — 마르테 `nl_marthe_named` — 조건: `nl_names_free` 그리고 꺼짐(`dead_nl_marthe`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 2명(총 ×2); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 고블린 졸개 `vm_deserters_2`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#327(x=336,y=480,48px)` · 원본 `data/content/loot_items.json:743`

### clipped_coin

**가장자리를 깎은 은화** / Clipped Silver — 일반 · 구현 완료

- 분위기 글: 깎아 낸 은이 더 비쌌을 것이다.
- 값 2 gp · 무게 0.02 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 `crater_wraith_2`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 페란 `feran`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 위니 `winny_shrine` — 조건: `wn_shrine`; [바위 밑 캠프](../02_World_and_Maps/camp_cave.md): 시체 — 산적 두목 `camp_keeper`; [눈막이 캠프](../02_World_and_Maps/camp_snow.md): 시체 — 산적 두목 `camp_keeper`; [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 품·시체 — 마고의 남편 루드 `rud` — 조건: 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 기사 `ashcloak_nw_a`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 광전사 `er_fury_0`; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 증원 시체 — 서리 망령(조우 `ff_giant`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 첩자 `he_pilgrims_1`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 낮에 자는 로브 `lm_shift_day`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래 재는 이 `rise_guard_2` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 모래시계 조합 경비 `sift_guard_3` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 판사 로엔 하스트 `roen_wait` — 조건: `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`); [이름의 서고](../02_World_and_Maps/name_library.md): 품·시체 — 이름 없는 남자 `nl_cornel` — 조건: 꺼짐(`dead_nl_cornel`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 사냥꾼 게르트 `gert` — 조건: 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 증원 시체 — 황혼 물든 마법사(조우 `ob_calc`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 일어선 사제 `court_priest_3` — 조건: 꺼짐(`os_priests_rest`); [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 품·시체 — 관문 마을 사람 `awake_1` — 조건: `seventh_anchor_cut`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 수금꾼 `collector_a`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 묶인 피난민 2명(총 ×2); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 피난민 `refugee_5`
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#170(x=480,y=240,48px)` · 원본 `data/content/loot_items.json:761`

### torch_stub

**횃불 밑동** / Torch Stub — 일반 · 구현 완료

- 분위기 글: 손잡이 쪽에 이를 악문 자국이 있다.
- 값 1 gp · 무게 0.4 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 기사 `ashcloak_camp_3`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_1` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 품·시체 — 맨발의 농부 `felik` — 조건: 꺼짐(`bt_done`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` — 조건: `house_kept_freed`; [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 인양꾼 잠수꾼 `diver_3`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 늘어진 그림자 `shade_b`; [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 시체 — 서리 망령 `ff_shade_1` — 조건: 꺼짐(`ff_thaw`); [해시계탑](../02_World_and_Maps/gnomon.md): 품·시체 — 마렌 `maren` — 조건: 꺼짐(`maren_freed`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 산파 넬라 `gd_nella` — 조건: `gd_out_nella`; [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 모래시계 조합 경비 `hall_guard_3` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 위니 `winny_market` — 조건: `wn_done`; [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 사슬잡이 간수 `chase_2` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 서기 도르나 `dorna` — 조건: 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 헤스타 하른 `hesta` — 조건: 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`); [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 시체 — 광전사 `os_oni_2`; [별배 무덤](../02_World_and_Maps/starwreck.md): 품·시체 — 별 줍는 노인 `osk`; [별배 무덤](../02_World_and_Maps/starwreck.md): 증원 시체 — 되풀이하는 포수(조우 `sw_deck`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 영지 경비 `manor_guard_2`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 영지 경비(조우 `vm_manor`)
- 개발용 맵에만 있는 자리: hill_path
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1084(x=1344,y=1584,48px)` · 원본 `data/content/loot_items.json:779`

### bandage

**깨끗한 붕대** / Clean Bandage — 일반 · 구현 완료

- 분위기 글: 한 번 빨아서 다시 말아 둔 것이다.
- 값 2 gp · 무게 0.1 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 기사 `ashcloak_camp_1`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 호박 망령 `crater_wraith_3`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 재망토 복수조 `hunt_avenger_2` — 조건: `ashcloak_slain`; [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 늘어진 그림자 `lamp_shade_3`; [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 로완의 누이 리스 `lis_mill` — 조건: `act1_refugees_saved` 그리고 `wl_saved`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 돌아온 아들 하인 `ch_returned_son`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 재망토 기사 `gate_knight_1` — 조건: `act3_with_ashcloak`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 심부름꾼 미로 `lg_face_miro` — 조건: `lg_home` 그리고 `lg_free_miro`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `obs_mage_4` — 조건: 꺼짐(`observatory_calmed`); [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md): 시체 — 산적 두목 `camp_keeper`; [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_belfry`); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 왈패 `er_fury_1`; [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 재가 된 순례자 `cellar_ash_1`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 넬 `manor_nell`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 품·시체 — 영지 경비 2명(총 ×2)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#89(x=1200,y=96,48px)` · 원본 `data/content/loot_items.json:797`

### incense_stick

**향 몇 자루** / Incense Sticks — 일반 · 구현 완료

- 분위기 글: 누굴 위해 피우려던 것인지는 모른다.
- 값 2 gp · 무게 0.05 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 치유사 오세 `ose` — 조건: `act1_refugees_saved`; [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 코볼트 전사 `av_kobolds_3`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 저녁의 집 수사 `block_priest_1` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `square_mage_1` — 조건: 꺼짐(`square_blocked`); [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 그물 집 사브 `db_net_widow`; [종골](../02_World_and_Maps/drowned_bells.md): 증원 시체 — 물에 묻힌 사람(조우 `db_street`); [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 호박 망령 `hall_wraith_1`; [해시계탑](../02_World_and_Maps/gnomon.md): 시체 — 저녁의 대사제 브루나 `high_priest_bruna` — 조건: `bruna_voice_embraced`; [해시계탑](../02_World_and_Maps/gnomon.md): 증원 시체 — 호박 망령(조우 `gn_floor1`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 증원 시체 — 사제 시종(조우 `he_cloister`); [옛 천문관](../02_World_and_Maps/old_observatory.md): 시체 — 황혼 물든 마법사 `stacks_mage_0`; [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 시체 — 다락의 쇠뇌잡이 `lookout`; [바르탄 영지](../02_World_and_Maps/vartan_march.md): 증원 시체 — 영지 경비(조우 `vm_manor`)
- 개발용 맵에만 있는 자리: hill_path
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#558(x=672,y=816,48px)` · 원본 `data/content/loot_items.json:815`

### rusted_trap_key

**어디 것인지 모를 열쇠** / Key to Nothing — 일반 · 구현 완료

- 분위기 글: 맞는 자물쇠를 못 찾고도 버리지 못했다.
- 값 1 gp · 무게 0.05 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 저녁의 집 수사 `rr_house_4` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 품·시체 — 고요골 사람 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 깊은 그림자(조우 `af_lamps`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 이름을 적는 도렌 `ch_namer`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 품·시체 — 테오 `gd_teo` — 조건: `gd_out_teo`; [왕도 칼레단](../02_World_and_Maps/calledan.md): 시체 — 황혼 물든 마법사 `obs_mage_2` — 조건: 꺼짐(`observatory_calmed`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 문지기 우그 `cw_gate` — 조건: 꺼짐(`cw_drove`); [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 품·시체 — 뱃사공 요스트 `jost` — 조건: `ff_thaw` 그리고 꺼짐(`dead_ff_jost`); [하루장터](../02_World_and_Maps/lent_market.md): 품·시체 — 모래시계 조합 경비 `gate_guard_0` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 시체 — 형리 타울 `taul_wild` — 조건: `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 증원 시체 — 등불 간수(조우 `lg_block`); [이름의 서고](../02_World_and_Maps/name_library.md): 시체 — 못 갚은 것 `nl_unpaid_0` — 조건: 꺼짐(`nl_names_free`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); [별배 무덤](../02_World_and_Maps/starwreck.md): 시체 — 되풀이하는 포수 `echo_3` — 조건: 꺼짐(`sw_loop_broken`); [초소 지하 감방](../02_World_and_Maps/tithe_cells.md): 품·시체 — 돌을 파내는 아이 `bessa` — 조건: 꺼짐(`tc_freed_corin`)
- 개발용 맵에만 있는 자리: sunken_ruin
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#766(x=1440,y=1104,48px)` · 원본 `data/content/loot_items.json:833`

### stale_crust

**주머니 속 빵 껍질** / Pocket Crust — 일반 · 구현 완료

- 분위기 글: 먼지를 털면 아직 먹을 수는 있다.
- 값 1 gp · 무게 0.05 kg
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 시체 — 재망토 복수조 `rr_ashcloak_2` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 영지 경비(조우 `af_debt`) 2명(총 ×2); [호박 평원](../02_World_and_Maps/amber_fields.md): 증원 시체 — 늘어진 그림자(조우 `af_lamps`); [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 시체 — 일어선 피난민 `shrine_dead_b` — 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 재망토 고참 기사(조우 `ca_square`); [왕도 칼레단](../02_World_and_Maps/calledan.md): 증원 시체 — 깊은 그림자(조우 `ca_west_tower`); [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md): 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`); [종골](../02_World_and_Maps/drowned_bells.md): 품·시체 — 그물 깁는 사람 `folk_0` — 조건: 꺼짐(`db_bell_sold`); [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 재망토 기사 `ashcloak_nw_b`; [언덕길](../02_World_and_Maps/ember_road.md): 시체 — 늘어진 그림자 `shade_d`; [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 시체 — 굴에 돌아온 망령 `shade_1` — 조건: (`goblins_slain` 또는 `goblins_scattered`); [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 품·시체 — 어린 수련자 `novice_0`; [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 느린 칼 하단 `hadan` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`); [하루장터](../02_World_and_Maps/lent_market.md): 시체 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`); [하루장터](../02_World_and_Maps/lent_market.md): 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 품·시체 — 판사 로엔 하스트 `roen` — 조건: 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`); [한낮 수도원](../02_World_and_Maps/noonhold.md): 품·시체 — 사냥꾼 게르트 `gert_back` — 조건: `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`); [바르탄 영지](../02_World_and_Maps/vartan_march.md): 시체 — 사슬에 묶인 회색귀 `chained_greyear_0` — 조건: `goblins_sold`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 시체 — 호박 망령 `vs_wraith_1` — 조건: 꺼짐(`vs_lamp_carried`)
- 쓰는 곳: 팔기만 할 수 있음
- 아이콘 `assets/icons/items.png#1030(x=288,y=1536,48px)` · 원본 `data/content/loot_items.json:851`

### lg_cell_keys

**감방 열쇠 뭉치** / The Cell Keys — 일반 · 구현 완료

- 데이터 메모: 빛 없는 옥의 감방·창고·쪽문 열쇠. 초소 열쇠판에 걸려 있다.
- 값 1 gp · 무게 0.5 kg
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 물체·상자 `key_board`
- 쓰는 곳: 자물쇠 `drain_wicket`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `drain_wicket`; 자물쇠 `cell_havel`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_havel`; 자물쇠 `cell_siena`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_siena`; 자물쇠 `cell_empty`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_empty`; 자물쇠 `cell_pavel`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_pavel`; 자물쇠 `cell_miro`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `cell_miro`; 자물쇠 `store_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `store_door`; 자물쇠 `question_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `question_door`; 자물쇠 `deep_door`의 열쇠 — [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `deep_door`
- 아이콘 `assets/icons/items.png#591(x=720,y=864,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:12`

### kols_letter

**이렌 콜의 쪽지** / Iren Kol's Note — 일반 · 구현 완료

- 데이터 메모: 「아인, 네가 배에 남아 있는 걸 안다. 못 데리러 가서 미안하다. 살아서 갚겠다. 이렌.」 스무 해 전 것이다.
- 값 0 gp · 무게 0.0 kg
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `camp_cache`(잠김 DC 15)
- 쓰는 곳: 선택하면 건넴 — 대화 [sw_ain_camp/greet](../04_Dialogue_Database/sw_ain_camp.md#node-greet) 선택지 2
- 아이콘 `assets/icons/items.png#575(x=1488,y=816,48px)` · 원본 `data/content/regions/starwreck_items.json:12`
