# 월드 상태와 깃발

깃발과 대화 태그 1137개. 게임에는 변수 이름이 아니라 켜짐·꺼짐 깃발이 세계 상태를 정한다. 깃발은 `world.flags`, 살펴보기·자동 판정이 켜는 것은 `world.dialogue_tags`에 있고, 대화 조건은 둘을 가리지 않고 읽는다.

파일: [flags.json](flags.json) · [flags.csv](flags.csv) · [큰 갈림길의 변화 추적](key_flag_chains.md)

깃발 문서: [ABC](flags_abc.md) · [DEF](flags_def.md) · [GHIJ](flags_ghij.md) · [KLMN](flags_klmn.md) · [OPQR](flags_opqr.md) · [STUV](flags_stuv.md) · [WXYZ](flags_wxyz.md) · [구역 정리·배경 목표](flags_x.md)

| 상태 | 수 |
|---|---|
| 구현 완료 | 966 |
| 켜지지만 읽는 곳 없음 | 169 |
| 사용되지 않음 | 2 |

| 종류 | 수 |
|---|---|
| 이야기 깃발 | 680 |
| 인물의 생사 | 179 |
| 대화 태그(살펴보기·자동 판정·주문) | 121 |
| 구역 정리 | 64 |
| 한 번 열린 대화 | 44 |
| 본 컷신 | 41 |
| 종 | 7 |
| 배경 목표 | 1 |

## 깃발이 아닌 상태

- 파티 구성: `<이름>_in_party` 조건으로 읽는다.
- 소지품: `item:<id>` 조건.
- 공동체 평판(−3~3)·동료가 본 표식·인물의 기억·수배: `scripts/rules/deeds.gd`, 대화 조건 `kin:` `shunned:` `regard:` `knows:` `wanted:`.
- 시간: 일곱 번의 종(`bell_1`~`bell_7`). 휴식은 시간을 흘리지 않는다.
- 맵마다의 상태(죽은 적, 연 상자, 함정): `world.map_states`에 저장된다(`scripts/rules/travel.gd:18`).
- 상점의 재고·금화·태도: `shop_stock`, `shop_gold`, `shop_attitude`.

## 가장 많은 것을 바꾸는 깃발

| 깃발 | 종류 | 켜는 곳 | 바꾸는 곳 | 막는 곳 | 시뮬레이션 |
|---|---|---|---|---|---|
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | 이야기 깃발 | 5 | 30 | 37 | 2 |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | 이야기 깃발 | 2 | 29 | 32 | 11 |
| [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) | 이야기 깃발 | 3 | 39 | 18 | 9 |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | 이야기 깃발 | 1 | 22 | 30 | 2 |
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 이야기 깃발 | 1 | 32 | 13 | 1 |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 이야기 깃발 | 4 | 25 | 14 | 13 |
| [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) | 이야기 깃발 | 1 | 15 | 23 | 2 |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | 이야기 깃발 | 1 | 19 | 16 | 0 |
| [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) | 이야기 깃발 | 1 | 24 | 9 | 0 |
| [`isern_memory_restored`](../10_World_State_and_Flags/flags_ghij.md#isern_memory_restored) | 이야기 깃발 | 2 | 25 | 7 | 8 |
| [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) | 이야기 깃발 | 5 | 32 | 0 | 13 |
| [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) | 이야기 깃발 | 2 | 17 | 13 | 0 |
| [`act2_started`](../10_World_State_and_Flags/flags_abc.md#act2_started) | 이야기 깃발 | 1 | 19 | 9 | 16 |
| [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) | 이야기 깃발 | 2 | 18 | 10 | 5 |
| [`act3_started`](../10_World_State_and_Flags/flags_abc.md#act3_started) | 이야기 깃발 | 1 | 18 | 7 | 16 |
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | 이야기 깃발 | 2 | 12 | 12 | 7 |
| [`nh_mirrors_dark`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_dark) | 이야기 깃발 | 1 | 12 | 11 | 2 |
| [`square_blocked`](../10_World_State_and_Flags/flags_stuv.md#square_blocked) | 이야기 깃발 | 1 | 12 | 11 | 4 |
| [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) | 이야기 깃발 | 5 | 20 | 1 | 2 |
| [`lm_share`](../10_World_State_and_Flags/flags_klmn.md#lm_share) | 이야기 깃발 | 1 | 15 | 6 | 0 |
| [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) | 이야기 깃발 | 2 | 8 | 12 | 0 |
| [`garden_awake`](../10_World_State_and_Flags/flags_ghij.md#garden_awake) | 이야기 깃발 | 1 | 7 | 12 | 3 |
| [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) | 이야기 깃발 | 6 | 5 | 13 | 2 |
| [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) | 이야기 깃발 | 2 | 13 | 4 | 9 |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | 이야기 깃발 | 6 | 11 | 6 | 2 |
| [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) | 이야기 깃발 | 1 | 4 | 13 | 0 |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | 이야기 깃발 | 1 | 6 | 11 | 0 |
| [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) | 이야기 깃발 | 3 | 16 | 1 | 3 |
| [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) | 이야기 깃발 | 2 | 16 | 0 | 7 |
| [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) | 이야기 깃발 | 1 | 12 | 4 | 1 |
| [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) | 이야기 깃발 | 1 | 16 | 0 | 7 |
| [`lamplighter_remembers`](../10_World_State_and_Flags/flags_klmn.md#lamplighter_remembers) | 이야기 깃발 | 7 | 7 | 9 | 12 |
| [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 이야기 깃발 | 3 | 9 | 7 | 0 |
| [`lg_riot`](../10_World_State_and_Flags/flags_klmn.md#lg_riot) | 이야기 깃발 | 1 | 7 | 9 | 2 |
| [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) | 이야기 깃발 | 1 | 9 | 7 | 0 |
| [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) | 이야기 깃발 | 3 | 11 | 4 | 1 |
| [`leonic_opened_land`](../10_World_State_and_Flags/flags_klmn.md#leonic_opened_land) | 이야기 깃발 | 1 | 7 | 8 | 0 |
| [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) | 이야기 깃발 | 1 | 10 | 4 | 5 |
| [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed) | 이야기 깃발 | 3 | 2 | 12 | 9 |
| [`tc_asked_quake`](../10_World_State_and_Flags/flags_stuv.md#tc_asked_quake) | 이야기 깃발 | 1 | 7 | 7 | 12 |
| [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) | 이야기 깃발 | 3 | 8 | 5 | 2 |
| [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) | 이야기 깃발 | 1 | 9 | 4 | 2 |
| [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) | 이야기 깃발 | 2 | 10 | 3 | 2 |
| [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | 이야기 깃발 | 1 | 10 | 3 | 2 |
| [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | 이야기 깃발 | 2 | 8 | 5 | 2 |
| [`os_priests_rest`](../10_World_State_and_Flags/flags_opqr.md#os_priests_rest) | 이야기 깃발 | 1 | 6 | 7 | 6 |
| [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) | 이야기 깃발 | 7 | 10 | 2 | 5 |
| [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5) | 종 | 1 | 11 | 1 | 16 |
| [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) | 이야기 깃발 | 2 | 4 | 8 | 2 |
| [`lg_fled`](../10_World_State_and_Flags/flags_klmn.md#lg_fled) | 이야기 깃발 | 1 | 1 | 11 | 0 |
| [`os_bell_e`](../10_World_State_and_Flags/flags_opqr.md#os_bell_e) | 이야기 깃발 | 1 | 7 | 5 | 12 |
| [`os_bell_w`](../10_World_State_and_Flags/flags_opqr.md#os_bell_w) | 이야기 깃발 | 1 | 7 | 5 | 12 |
| [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done) | 이야기 깃발 | 1 | 0 | 12 | 0 |
| [`act3_claimed_seat`](../10_World_State_and_Flags/flags_abc.md#act3_claimed_seat) | 이야기 깃발 | 1 | 9 | 2 | 3 |
| [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) | 이야기 깃발 | 1 | 9 | 2 | 11 |
| [`bruna_names_given`](../10_World_State_and_Flags/flags_abc.md#bruna_names_given) | 이야기 깃발 | 3 | 4 | 7 | 10 |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | 이야기 깃발 | 3 | 4 | 7 | 15 |
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | 인물의 생사 | 5 | 4 | 7 | 6 |
| [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) | 이야기 깃발 | 1 | 11 | 0 | 1 |
| [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected) | 이야기 깃발 | 1 | 10 | 1 | 1 |

## 켜지지만 읽는 곳이 없는 깃발

실제 오류는 아니다. 뒤 콘텐츠가 이어지지 않았거나 기록용일 수 있다.

[`ancient_text`](../10_World_State_and_Flags/flags_abc.md#ancient_text), [`any_creature`](../10_World_State_and_Flags/flags_abc.md#any_creature), [`bell_1`](../10_World_State_and_Flags/flags_abc.md#bell_1), [`bell_2`](../10_World_State_and_Flags/flags_abc.md#bell_2), [`bell_7`](../10_World_State_and_Flags/flags_abc.md#bell_7), [`bruna_met`](../10_World_State_and_Flags/flags_abc.md#bruna_met), [`chapter_register_read`](../10_World_State_and_Flags/flags_abc.md#chapter_register_read), [`charmed`](../10_World_State_and_Flags/flags_abc.md#charmed), [`db_heard_bell`](../10_World_State_and_Flags/flags_def.md#db_heard_bell), [`db_heard_road`](../10_World_State_and_Flags/flags_def.md#db_heard_road), [`dead_heart_warden`](../10_World_State_and_Flags/flags_def.md#dead_heart_warden), [`dead_iren`](../10_World_State_and_Flags/flags_def.md#dead_iren), [`dead_rr_ashcloak_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_ashcloak_0), [`dead_rr_hound_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_hound_0), [`dead_rr_hound_late_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_hound_late_0), [`dead_rr_house_0`](../10_World_State_and_Flags/flags_def.md#dead_rr_house_0), [`dead_ruka`](../10_World_State_and_Flags/flags_def.md#dead_ruka), [`dead_sayra`](../10_World_State_and_Flags/flags_def.md#dead_sayra), [`den_wolves_spared`](../10_World_State_and_Flags/flags_def.md#den_wolves_spared), [`disguised`](../10_World_State_and_Flags/flags_def.md#disguised), [`ember_warned`](../10_World_State_and_Flags/flags_def.md#ember_warned), [`eye_returned`](../10_World_State_and_Flags/flags_def.md#eye_returned), [`farm_cellar_known`](../10_World_State_and_Flags/flags_def.md#farm_cellar_known), [`fenel_found_line`](../10_World_State_and_Flags/flags_def.md#fenel_found_line), [`fenel_left`](../10_World_State_and_Flags/flags_def.md#fenel_left), [`garden_breaking_east`](../10_World_State_and_Flags/flags_ghij.md#garden_breaking_east), [`gate_night_paid`](../10_World_State_and_Flags/flags_ghij.md#gate_night_paid), `goal:decipher_text`, [`gw_grushak_home`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_home), [`gw_pup_has_your_name`](../10_World_State_and_Flags/flags_ghij.md#gw_pup_has_your_name), [`gw_vent_rhythm`](../10_World_State_and_Flags/flags_ghij.md#gw_vent_rhythm), [`house_told_wait`](../10_World_State_and_Flags/flags_ghij.md#house_told_wait), [`house_told_wake`](../10_World_State_and_Flags/flags_ghij.md#house_told_wake), [`iren_asked`](../10_World_State_and_Flags/flags_ghij.md#iren_asked), [`iren_fled_shelter`](../10_World_State_and_Flags/flags_ghij.md#iren_fled_shelter), [`iren_fled_tithe`](../10_World_State_and_Flags/flags_ghij.md#iren_fled_tithe), [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met), [`lg_answered`](../10_World_State_and_Flags/flags_klmn.md#lg_answered), [`lg_crack`](../10_World_State_and_Flags/flags_klmn.md#lg_crack), [`lg_knock_marks`](../10_World_State_and_Flags/flags_klmn.md#lg_knock_marks), [`lg_lamp_origin`](../10_World_State_and_Flags/flags_klmn.md#lg_lamp_origin), [`lg_slow_time`](../10_World_State_and_Flags/flags_klmn.md#lg_slow_time), [`lm_after_done`](../10_World_State_and_Flags/flags_klmn.md#lm_after_done), [`lm_half_price`](../10_World_State_and_Flags/flags_klmn.md#lm_half_price), [`lm_heard_road`](../10_World_State_and_Flags/flags_klmn.md#lm_heard_road), [`lm_heist_gift`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_gift), [`lm_prize_blade`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_blade), [`lm_prize_boots`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_boots), [`lm_prize_debt`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_debt), [`lm_prize_hood`](../10_World_State_and_Flags/flags_klmn.md#lm_prize_hood), [`lm_rally_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_rally_lost), [`lm_salome_dead`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_dead), [`lm_salome_fled`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_fled), [`lm_salome_warned`](../10_World_State_and_Flags/flags_klmn.md#lm_salome_warned), [`lm_yus_promise`](../10_World_State_and_Flags/flags_klmn.md#lm_yus_promise), [`mio_mother_keeps_bell`](../10_World_State_and_Flags/flags_klmn.md#mio_mother_keeps_bell), [`nh_shoes`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes), [`odric_heard_wife`](../10_World_State_and_Flags/flags_opqr.md#odric_heard_wife), [`odric_yielded`](../10_World_State_and_Flags/flags_opqr.md#odric_yielded), [`olune_seed_told`](../10_World_State_and_Flags/flags_opqr.md#olune_seed_told), [`omen`](../10_World_State_and_Flags/flags_opqr.md#omen), [`orel_letters_taken`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_taken), [`orel_sent_away`](../10_World_State_and_Flags/flags_opqr.md#orel_sent_away), [`orel_watching`](../10_World_State_and_Flags/flags_opqr.md#orel_watching), [`orso_met`](../10_World_State_and_Flags/flags_opqr.md#orso_met), [`osrel_withdrew`](../10_World_State_and_Flags/flags_opqr.md#osrel_withdrew), [`renna_lied`](../10_World_State_and_Flags/flags_opqr.md#renna_lied), [`renna_told`](../10_World_State_and_Flags/flags_opqr.md#renna_told), [`rope_cut_middle`](../10_World_State_and_Flags/flags_opqr.md#rope_cut_middle), [`rope_cut_north`](../10_World_State_and_Flags/flags_opqr.md#rope_cut_north), [`rope_cut_south`](../10_World_State_and_Flags/flags_opqr.md#rope_cut_south), [`rowena_letter_seen`](../10_World_State_and_Flags/flags_opqr.md#rowena_letter_seen), [`sayra_met`](../10_World_State_and_Flags/flags_stuv.md#sayra_met), [`serei_second_plate`](../10_World_State_and_Flags/flags_stuv.md#serei_second_plate), [`spared_bruna`](../10_World_State_and_Flags/flags_stuv.md#spared_bruna), [`spared_heart_warden`](../10_World_State_and_Flags/flags_stuv.md#spared_heart_warden), [`spared_iren`](../10_World_State_and_Flags/flags_stuv.md#spared_iren), [`spared_isern`](../10_World_State_and_Flags/flags_stuv.md#spared_isern), [`spared_keeper_first`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_first), [`spared_keeper_grandson`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_grandson), [`spared_keeper_lisea`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_lisea), [`spared_keeper_second`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_second), [`spared_keeper_teacher`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_teacher), [`spared_keeper_third`](../10_World_State_and_Flags/flags_stuv.md#spared_keeper_third), [`spared_rr_ashcloak_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_ashcloak_0), [`spared_rr_hound_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_hound_0), [`spared_rr_hound_late_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_hound_late_0), [`spared_rr_house_0`](../10_World_State_and_Flags/flags_stuv.md#spared_rr_house_0), [`spared_sayra`](../10_World_State_and_Flags/flags_stuv.md#spared_sayra), [`spared_tc_corin`](../10_World_State_and_Flags/flags_stuv.md#spared_tc_corin), [`spared_tis`](../10_World_State_and_Flags/flags_stuv.md#spared_tis), [`spared_torvan`](../10_World_State_and_Flags/flags_stuv.md#spared_torvan), [`suggested`](../10_World_State_and_Flags/flags_stuv.md#suggested), [`sw_ain_turned`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_turned), [`sw_know_lightning`](../10_World_State_and_Flags/flags_stuv.md#sw_know_lightning), [`sw_madi_offer`](../10_World_State_and_Flags/flags_stuv.md#sw_madi_offer), [`tc_names`](../10_World_State_and_Flags/flags_stuv.md#tc_names), [`tc_oil`](../10_World_State_and_Flags/flags_stuv.md#tc_oil), [`tc_tis_asked`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_asked), [`tc_tis_caught`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught), [`tc_tis_caught_bait`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_caught_bait), [`tc_tis_helped`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_helped), [`tc_torvan_unaware`](../10_World_State_and_Flags/flags_stuv.md#tc_torvan_unaware), [`tis_shared_mark`](../10_World_State_and_Flags/flags_stuv.md#tis_shared_mark), [`truth`](../10_World_State_and_Flags/flags_stuv.md#truth), [`vow_kept_bruna`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_bruna), [`vow_kept_iren`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_iren), [`vow_kept_isern`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_isern), [`vow_kept_leonic`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_leonic), [`vow_kept_orso`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_orso), [`vow_kept_sayra`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_sayra), [`vow_kept_tis`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_tis), [`vow_kept_torvan`](../10_World_State_and_Flags/flags_stuv.md#vow_kept_torvan), [`vs_told_lamp`](../10_World_State_and_Flags/flags_stuv.md#vs_told_lamp), [`waiting_left_alone`](../10_World_State_and_Flags/flags_wxyz.md#waiting_left_alone), `zone_cleared:ambush`, `zone_cleared:arena`, `zone_cleared:ash_cellar`, `zone_cleared:ashcloak_camp`, `zone_cleared:ashcloak_hunt`, `zone_cleared:belfry`, `zone_cleared:bell_pit`, `zone_cleared:bell_tower`, `zone_cleared:border_watch`, `zone_cleared:broken_stairs`, `zone_cleared:calc_room`, `zone_cleared:cap_forest`, `zone_cleared:cloister`, `zone_cleared:crater`, `zone_cleared:dry_gorge`, `zone_cleared:festival_street`, `zone_cleared:field_wraiths_a`, `zone_cleared:field_wraiths_b`, `zone_cleared:first_gaol`, `zone_cleared:gallery`, `zone_cleared:gaol_yard`, `zone_cleared:garden`, `zone_cleared:gate_square`, `zone_cleared:guardroom`, `zone_cleared:hall`, `zone_cleared:heart_hold`, `zone_cleared:lamps`, `zone_cleared:lower_town`, `zone_cleared:mother_cap`, `zone_cleared:noon_room`, `zone_cleared:noon_vault`, `zone_cleared:observatory_quarter`, `zone_cleared:oil_store`, `zone_cleared:plaza`, `zone_cleared:royal_road`, `zone_cleared:salvage`, `zone_cleared:sewer`, `zone_cleared:shelter`, `zone_cleared:ship_deck`, `zone_cleared:shrine`, `zone_cleared:sift_hall`, `zone_cleared:square`, `zone_cleared:stacks`, `zone_cleared:storm_drain`, `zone_cleared:tithe_gate`, `zone_cleared:tower_stair`, `zone_cleared:vault_front`, `zone_cleared:warden_office`, `zone_cleared:water_gaol`, `zone_cleared:west_tower`, `zone_cleared:wolf_den`, `zone_cleared:wreck`, `zone_cleared:wreck_field`, `zone_cleared:wyvern_nest`

## 읽지만 켜는 곳이 없는 깃발

없음
