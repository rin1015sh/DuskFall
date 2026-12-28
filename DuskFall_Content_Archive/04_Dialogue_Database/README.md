# 대화 데이터베이스

대화 475개, 노드 3190개, 선택지 4383개(조건 1047, 판정 286), 끝 노드 1198개. 대사는 원본 그대로이며 `[shout]` 같은 표시도 원본의 연출 표시다. 영어 원문은 `dialogues.json`·CSV·탐색기에 있다.

파일: [dialogues.json](dialogues.json) · [dialogue_nodes.csv](dialogue_nodes.csv) · [dialogue_options.csv](dialogue_options.csv)

**읽는 법**

- 선택지의 효과는 판정에 **성공했을 때만** 일어난다. 실패한 판정은 다시 시도할 수 없다(그 선택지가 사라진다. 남은 선택지가 하나도 없으면 다시 보인다).
- 「대답」이 있는 선택지는 도착한 노드의 글 대신 그 대답이 보인다. 효과와 다음 선택지는 도착한 노드를 따른다.
- 경험치·아이템·금화 보상은 인물과 노드마다 한 번만 준다.
- 캠프에서 쉬는 동료와 말하면 엔진이 「파티 교대」 선택지를 덧붙인다(데이터에는 없다).
- 상태 칸의 「엔진 실행」은 조건을 맞춰 준 상태에서 실제 엔진으로 그 선택지를 골라 본 결과이고, 「줄거리 시뮬레이션」은 처음부터 이어서 진행한 자동 플레이다. `*`는 같은 노드로 가는 다른 선택지일 수도 있다는 뜻이다.

## 호박 평원

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [af_mio](../04_Dialogue_Database/af_mio.md) | 미오 | [미오의 어머니](../03_NPC_Database/mio_mother.md), [미오](../03_NPC_Database/mio.md) | 7 | 8 | 0 | 3 | 구현 완료 |
| [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | 재망토 정찰대 | [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md), [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | 4 | 3 | 0 | 3 | 구현 완료 |
| [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) | 칼레단 성문 | — | 4 | 3 | 0 | 3 | 구현 완료 |
| [debt_collector](../04_Dialogue_Database/debt_collector.md) | 수금 수사 페넬 | [수금 수사 페넬](../03_NPC_Database/fenel.md) | 6 | 5 | 2 | 5 | 구현 완료 |
| [gd_jon](../04_Dialogue_Database/gd_jon.md) | 대장장이 욘 | [대장장이 욘](../03_NPC_Database/amber_fields__gd_jon.md) | 5 | 4 | 0 | 3 | 구현 완료 |
| [gd_ruo](../04_Dialogue_Database/gd_ruo.md) | 루오 | [루오](../03_NPC_Database/amber_fields__gd_ruo.md) | 5 | 3 | 0 | 3 | 구현 완료 |
| [halda_mill](../04_Dialogue_Database/halda_mill.md) | 할다 | [할다](../03_NPC_Database/halda.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md) | 점등인 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) | 15 | 26 | 0 | 1 | 구현 완료 |
| [marok_camp](../04_Dialogue_Database/marok_camp.md) | 재망토 단장 마로크 | [재망토 단장 마로크](../03_NPC_Database/marok.md) | 19 | 32 | 5 | 2 | 구현 완료 |
| [nh_yuni_mill](../04_Dialogue_Database/nh_yuni_mill.md) | 치유사 유니 | [치유사 유니](../03_NPC_Database/nh_yuni.md) | 3 | 5 | 0 | 0 | 구현 완료 |
| [orel_house_shop](../04_Dialogue_Database/orel_house_shop.md) | 오렐 수사 | [오렐 수사](../03_NPC_Database/orel.md) | 4 | 3 | 0 | 3 | 구현 완료 |
| [orso_toll](../04_Dialogue_Database/orso_toll.md) | 페란 | [페란](../03_NPC_Database/feran.md) | 8 | 6 | 1 | 5 | 구현 완료 |
| [ose_healer](../04_Dialogue_Database/ose_healer.md) | 치유사 오세 | [치유사 오세](../03_NPC_Database/ose.md) | 5 | 4 | 0 | 4 | 구현 완료 |
| [per_arrives](../04_Dialogue_Database/per_arrives.md) | 이웃 마타 | [이웃 마타](../03_NPC_Database/per_neighbor.md) | 3 | 2 | 0 | 2 | 구현 완료 |
| [sq_denna](../04_Dialogue_Database/sq_denna.md) | 간장독 할머니 | [간장독 할머니](../03_NPC_Database/denna.md) | 23 | 27 | 1 | 12 | 부분 구현 |
| [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | 로완 | [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md), [로완](../03_NPC_Database/amber_fields__rowan_mill.md), [로완](../03_NPC_Database/vartan_march__rowan_boy.md) | 11 | 9 | 0 | 6 | 구현 완료 |
| [st_bors_mill](../04_Dialogue_Database/st_bors_mill.md) | 보르스 데일 | [보르스 데일](../03_NPC_Database/bors.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_camp_knight_0](../04_Dialogue_Database/st_camp_knight_0.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_camp_knight_1](../04_Dialogue_Database/st_camp_knight_1.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_camp_knight_2](../04_Dialogue_Database/st_camp_knight_2.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_camp_knight_3](../04_Dialogue_Database/st_camp_knight_3.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_3.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md) | 재망토 정찰병 | [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md) | 저녁의 집 경비 | [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_fields_monk_a](../04_Dialogue_Database/st_fields_monk_a.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_fields_monk_b](../04_Dialogue_Database/st_fields_monk_b.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_ida_mill](../04_Dialogue_Database/st_ida_mill.md) | 과부 이다 | [과부 이다](../03_NPC_Database/ida.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_mill_refugee_0](../04_Dialogue_Database/st_mill_refugee_0.md) | 피난민 | [피난민](../03_NPC_Database/amber_fields__mill_refugee_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_mill_refugee_1](../04_Dialogue_Database/st_mill_refugee_1.md) | 피난민 | [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_stillvale_0](../04_Dialogue_Database/st_stillvale_0.md) | 고요골 사람 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_stillvale_1](../04_Dialogue_Database/st_stillvale_1.md) | 고요골 사람 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_stillvale_2](../04_Dialogue_Database/st_stillvale_2.md) | 고요골 사람 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_stillvale_3](../04_Dialogue_Database/st_stillvale_3.md) | 고요골 사람 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_3.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_stillvale_4](../04_Dialogue_Database/st_stillvale_4.md) | 고요골 사람 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_4.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_stillvale_5](../04_Dialogue_Database/st_stillvale_5.md) | 고요골 사람 | [고요골 사람](../03_NPC_Database/amber_fields__stillvale_5.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [tis_rowena](../04_Dialogue_Database/tis_rowena.md) | 로웨나 마르로우 | [로웨나 마르로우](../03_NPC_Database/rowena.md) | 13 | 10 | 1 | 7 | 구현 완료 |

## 호박 정원

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | 베스페론 | [베스페론](../03_NPC_Database/vesperon.md) | 15 | 32 | 0 | 3 | 구현 완료 |

## 잿개울 골짜기

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [bandit_toll](../04_Dialogue_Database/bandit_toll.md) | 통행소 산적 | [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md) | 10 | 11 | 4 | 7 | 구현 완료 |
| [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md) | 귀가 찢긴 늑대 | [귀가 찢긴 늑대](../03_NPC_Database/_voices.md#voicebeast_farm_wolves) | 6 | 7 | 1 | 4 | 구현 완료 |
| [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md) | 알을 품은 거미 | [알을 품은 거미](../03_NPC_Database/_voices.md#voicebeast_grove_spiders) | 5 | 6 | 1 | 3 | 구현 완료 |
| [dead_caravan](../04_Dialogue_Database/dead_caravan.md) | 죽은 마부 | [죽은 마부](../03_NPC_Database/_voices.md#voicedead_caravan) | 5 | 7 | 0 | 1 | 구현 완료 |
| [dead_trapper](../04_Dialogue_Database/dead_trapper.md) | 거미줄에 싸인 덫꾼 | [거미줄에 싸인 덫꾼](../03_NPC_Database/_voices.md#voicedead_trapper) | 5 | 7 | 0 | 1 | 구현 완료 |
| [dying_merchant](../04_Dialogue_Database/dying_merchant.md) | 쓰러진 상인 하몬 | [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) | 7 | 11 | 0 | 1 | 구현 완료 |
| [goblin_toll](../04_Dialogue_Database/goblin_toll.md) | 고블린 두목 그루샥 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md), [goblin_a](../03_NPC_Database/test_arena__goblin_a.md) | 17 | 22 | 4 | 9 | 구현 완료 |
| [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) | 이야기꾼 니브 | [이야기꾼 니브](../03_NPC_Database/hollow_boss.md) | 15 | 23 | 6 | 5 | 구현 완료 |
| [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 22 | 45 | 3 | 6 | 구현 완료 |
| [recruit_isern](../04_Dialogue_Database/recruit_isern.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 17 | 44 | 2 | 3 | 구현 완료 |
| [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | 점쟁이 티스 | [티스 마르로우](../03_NPC_Database/tis.md) | 18 | 25 | 2 | 9 | 구현 완료 |
| [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 20 | 29 | 2 | 5 | 구현 완료 |
| [sq_bean](../04_Dialogue_Database/sq_bean.md) | 콩이 | [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md), [콩이](../03_NPC_Database/lent_market__bean_market.md) | 6 | 6 | 1 | 4 | 구현 완료 |
| [sq_felik](../04_Dialogue_Database/sq_felik.md) | 펠릭 | [맨발의 농부](../03_NPC_Database/felik.md) | 17 | 24 | 2 | 8 | 구현 완료 |
| [sq_magpie](../04_Dialogue_Database/sq_magpie.md) | 까치 | [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md) | 6 | 5 | 0 | 4 | 구현 완료 |
| [sq_mariel](../04_Dialogue_Database/sq_mariel.md) | 마리엘 | [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md), [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [sq_midge](../04_Dialogue_Database/sq_midge.md) | 꼬마 고블린 모기 | [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md) | 16 | 23 | 3 | 9 | 구현 완료 |
| [sq_winny](../04_Dialogue_Database/sq_winny.md) | 위니 | [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md) | 9 | 16 | 0 | 5 | 구현 완료 |
| [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | 위니 | [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) | 11 | 10 | 0 | 7 | 구현 완료 |
| [st_settler_a](../04_Dialogue_Database/st_settler_a.md) | 밭에 사는 회색귀 | [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md) | 3 | 5 | 0 | 0 | 구현 완료 |
| [st_settler_b](../04_Dialogue_Database/st_settler_b.md) | 밭에 사는 회색귀 | [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_b.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_settler_c](../04_Dialogue_Database/st_settler_c.md) | 밭에 사는 회색귀 | [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [tis_road](../04_Dialogue_Database/tis_road.md) | 티스 마르로우 | [티스 마르로우](../03_NPC_Database/tis.md) | 10 | 14 | 1 | 4 | 구현 완료 |
| [torvan_graves](../04_Dialogue_Database/torvan_graves.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 14 | 20 | 1 | 6 | 구현 완료 |
| [tower_captain](../04_Dialogue_Database/tower_captain.md) | 두목 하르트 벤 | [두목 하르트 벤](../03_NPC_Database/tower_captain.md) | 10 | 18 | 3 | 4 | 구현 완료 |
| [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) | 감독관 브렉 | [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md) | 5 | 7 | 0 | 1 | 구현 완료 |

## 왕도 칼레단

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) | 1 | 0 | 0 | 1 | 구현 완료 |
| [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) | 칼레단 성문 마당 | — | 2 | 1 | 0 | 1 | 구현 완료 |
| [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | 쉼터에서 깨어난 이 | [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md), [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) | 3 | 2 | 0 | 2 | 구현 완료 |
| [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | 황혼 물든 마법사 | [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) | 1 | 0 | 0 | 1 | 구현 완료 |
| [calledan_factions](../04_Dialogue_Database/calledan_factions.md) | 축제 광장 | — | 12 | 11 | 2 | 10 | 구현 완료 |
| [calledan_fence](../04_Dialogue_Database/calledan_fence.md) | 이름 없는 가게의 루카 | [루카](../03_NPC_Database/fence_ruka.md) | 8 | 9 | 0 | 4 | 구현 완료 |
| [calledan_halda](../04_Dialogue_Database/calledan_halda.md) | 할다 | [할다](../03_NPC_Database/halda.md) | 6 | 9 | 0 | 1 | 구현 완료 |
| [calledan_house_asks](../04_Dialogue_Database/calledan_house_asks.md) | 젊은 수사 | [젊은 수사](../03_NPC_Database/calledan__house_asks.md) | 4 | 3 | 0 | 3 | 구현 완료 |
| [calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md) | 할다 | [할다](../03_NPC_Database/halda.md) | 7 | 10 | 0 | 2 | 구현 완료 |
| [calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md) | 늦게 온 상인 | [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md) | 6 | 8 | 0 | 2 | 구현 완료 |
| [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md) | 오렐 수사 | [오렐 수사](../03_NPC_Database/orel.md) | 13 | 18 | 1 | 4 | 구현 완료 |
| [calledan_odric](../04_Dialogue_Database/calledan_odric.md) | 오드릭 바르탄 | [오드릭 바르탄](../03_NPC_Database/odric.md) | 17 | 25 | 0 | 3 | 구현 완료 |
| [calledan_renna](../04_Dialogue_Database/calledan_renna.md) | 베 짜는 레나 | [베 짜는 레나](../03_NPC_Database/renna.md) | 3 | 3 | 0 | 2 | 구현 완료 |
| [fenel_last](../04_Dialogue_Database/fenel_last.md) | 수금 수사 페넬 | [수금 수사 페넬](../03_NPC_Database/fenel.md) | 9 | 13 | 0 | 3 | 구현 완료 |
| [first_anchor](../04_Dialogue_Database/first_anchor.md) | 닻 테반 루크 | [테반 루크](../03_NPC_Database/teven.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [gd_mira](../04_Dialogue_Database/gd_mira.md) | 미라 | [미라](../03_NPC_Database/calledan__gd_mira.md) | 4 | 3 | 0 | 2 | 구현 완료 |
| [gd_osk](../04_Dialogue_Database/gd_osk.md) | 오스크의 손녀 | [오스크의 손녀](../03_NPC_Database/calledan__gd_osk.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [gd_teo](../04_Dialogue_Database/gd_teo.md) | 테오 | [테오](../03_NPC_Database/calledan__gd_teo.md) | 5 | 3 | 0 | 3 | 구현 완료 |
| [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) | 점등인 카일렌 모르 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) | 17 | 24 | 5 | 8 | 구현 완료 |
| [lg_after](../04_Dialogue_Database/lg_after.md) | 배수로 밖 | — | 6 | 6 | 0 | 0 | 구현 완료 |
| [lg_face_dorna](../04_Dialogue_Database/lg_face_dorna.md) | 서기 도르나 | [서기 도르나](../03_NPC_Database/lg_dorna.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_face_havel](../04_Dialogue_Database/lg_face_havel.md) | 재망토 하벨 | [재망토 하벨](../03_NPC_Database/lg_havel.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_face_miro](../04_Dialogue_Database/lg_face_miro.md) | 심부름꾼 미로 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_face_pavel](../04_Dialogue_Database/lg_face_pavel.md) | 빵장수 파벨 | [빵장수 파벨](../03_NPC_Database/lg_pavel.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_face_roen](../04_Dialogue_Database/lg_face_roen.md) | 판사 로엔 하스트 | [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | 2 | 1 | 0 | 1 | 구현 완료 |
| [lg_face_siena](../04_Dialogue_Database/lg_face_siena.md) | 노래꾼 시에나 | [노래꾼 시에나](../03_NPC_Database/lg_siena.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_face_vera](../04_Dialogue_Database/lg_face_vera.md) | 등지기 베라 | [등지기 베라](../03_NPC_Database/lg_vera.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_well](../04_Dialogue_Database/lg_well.md) | 마른 우물 | — | 3 | 4 | 0 | 0 | 구현 완료 |
| [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | 다리야 | [다리야](../03_NPC_Database/dariya.md), [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) | 6 | 9 | 0 | 0 | 구현 완료 |
| [orso_mother](../04_Dialogue_Database/orso_mother.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 4 | 3 | 0 | 2 | 구현 완료 |
| [sq_corbin](../04_Dialogue_Database/sq_corbin.md) | 코빈 | [코빈](../03_NPC_Database/calledan__lc_corbin.md) | 11 | 11 | 2 | 7 | 구현 완료 |
| [sq_feren](../04_Dialogue_Database/sq_feren.md) | 페렌 | [페렌](../03_NPC_Database/calledan__lc_feren.md) | 15 | 16 | 2 | 10 | 구현 완료 |
| [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) | 이름 없는 문지기 | [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md) | 8 | 12 | 0 | 4 | 구현 완료 |
| [sq_haslow](../04_Dialogue_Database/sq_haslow.md) | 하슬로 | [하슬로](../03_NPC_Database/calledan__lc_haslow.md) | 12 | 16 | 2 | 7 | 구현 완료 |
| [sq_selma](../04_Dialogue_Database/sq_selma.md) | 눈먼 셀마 | [눈먼 셀마](../03_NPC_Database/selma.md) | 14 | 21 | 0 | 4 | 구현 완료 |
| [st_bound_land_a](../04_Dialogue_Database/st_bound_land_a.md) | 바르탄 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_land_b](../04_Dialogue_Database/st_bound_land_b.md) | 바르탄 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_land_c](../04_Dialogue_Database/st_bound_land_c.md) | 바르탄 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_land_d](../04_Dialogue_Database/st_bound_land_d.md) | 바르탄 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gate_brother_a](../04_Dialogue_Database/st_gate_brother_a.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gate_brother_b](../04_Dialogue_Database/st_gate_brother_b.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md) | 긴 그림자 | [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md) | 긴 그림자 | [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_last_march](../04_Dialogue_Database/st_last_march.md) | 등을 든 사람 | [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 3 | 6 | 0 | 0 | 구현 완료 |
| [st_last_march_square](../04_Dialogue_Database/st_last_march_square.md) | 등을 든 사람 | [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 3 | 6 | 0 | 0 | 구현 완료 |
| [st_looter](../04_Dialogue_Database/st_looter.md) | 빈집 도는 셉 | [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_marok_square](../04_Dialogue_Database/st_marok_square.md) | 재망토 단장 마로크 | [재망토 단장 마로크](../03_NPC_Database/marok.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_namer](../04_Dialogue_Database/st_namer.md) | 이름을 적는 도렌 | [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_osrel_square](../04_Dialogue_Database/st_osrel_square.md) | 천문원장 오스렐 | [천문원장 오스렐](../03_NPC_Database/osrel.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_porter](../04_Dialogue_Database/st_porter.md) | 문 닫아 주는 앤 | [문 닫아 주는 앤](../03_NPC_Database/calledan__ch_porter.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_returned_son](../04_Dialogue_Database/st_returned_son.md) | 돌아온 아들 하인 | [돌아온 아들 하인](../03_NPC_Database/calledan__ch_returned_son.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_serei_square](../04_Dialogue_Database/st_serei_square.md) | 원장 세레이 | [원장 세레이](../03_NPC_Database/serei.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_brother_a](../04_Dialogue_Database/st_square_brother_a.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_brother_b](../04_Dialogue_Database/st_square_brother_b.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_knight_a](../04_Dialogue_Database/st_square_knight_a.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_knight_b](../04_Dialogue_Database/st_square_knight_b.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_knight_c](../04_Dialogue_Database/st_square_knight_c.md) | 재망토 기사 | [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_mage_a](../04_Dialogue_Database/st_square_mage_a.md) | 황혼 물든 마법사 | [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_square_mage_b](../04_Dialogue_Database/st_square_mage_b.md) | 황혼 물든 마법사 | [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |

## 숲속 캠프

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | 캠프지기 우르사 | [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md) | 5 | 5 | 0 | 3 | 구현 완료 |
| [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 9 | 15 | 0 | 5 | 구현 완료 |
| [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 10 | 15 | 0 | 4 | 구현 완료 |
| [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | 사이라 벨 | [사이라 벨](../03_NPC_Database/sayra.md) | 14 | 21 | 0 | 5 | 구현 완료 |
| [rine_camp](../04_Dialogue_Database/rine_camp.md) | 리네 | [리네](../03_NPC_Database/rine_child.md) | 5 | 4 | 0 | 3 | 구현 완료 |

## 숯굽는 숲

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [cw_benno](../04_Dialogue_Database/cw_benno.md) | 숯쟁이 벤노 | [숯쟁이 벤노](../03_NPC_Database/charcoal_wood__benno.md) | 7 | 8 | 0 | 3 | 구현 완료 |
| [cw_captain](../04_Dialogue_Database/cw_captain.md) | 카락 검은손 | [카락 검은손](../03_NPC_Database/cw_captain.md) | 14 | 29 | 4 | 5 | 구현 완료 |
| [cw_gate](../04_Dialogue_Database/cw_gate.md) | 문지기 우그 | [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md) | 9 | 7 | 0 | 7 | 구현 완료 |
| [cw_guard](../04_Dialogue_Database/cw_guard.md) | 홉고블린 병사 | [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md), [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md), [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md) | 5 | 4 | 0 | 3 | 구현 완료 |
| [cw_jailer](../04_Dialogue_Database/cw_jailer.md) | 조는 간수 보름 | [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md) | 7 | 5 | 2 | 6 | 구현 완료 |
| [cw_mago](../04_Dialogue_Database/cw_mago.md) | 숯막 주인 마고 | [숯막 주인 마고](../03_NPC_Database/cw_mago.md) | 21 | 28 | 0 | 6 | 구현 완료 |
| [cw_ogre](../04_Dialogue_Database/cw_ogre.md) | 통나무 끄는 오우거 | [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md), [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md) | 11 | 15 | 5 | 6 | 구현 완료 |
| [cw_rud](../04_Dialogue_Database/cw_rud.md) | 마고의 남편 루드 | [마고의 남편 루드](../03_NPC_Database/rud.md) | 8 | 9 | 1 | 4 | 구현 완료 |
| [cw_sewer](../04_Dialogue_Database/cw_sewer.md) | 바느질하는 고블린 니트 | [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [cw_tobi](../04_Dialogue_Database/cw_tobi.md) | 가마 속의 아이 토비 | [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md), [토비](../03_NPC_Database/charcoal_wood__tobi_home.md) | 6 | 7 | 1 | 4 | 구현 완료 |
| [st_back_a](../04_Dialogue_Database/st_back_a.md) | 숯골 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_back_b](../04_Dialogue_Database/st_back_b.md) | 숯골 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_held_a](../04_Dialogue_Database/st_held_a.md) | 붙들린 숯쟁이 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_held_b](../04_Dialogue_Database/st_held_b.md) | 붙들린 숯쟁이 | — | 2 | 3 | 0 | 0 | 구현 완료 |

## 종골

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [db_arrive](../04_Dialogue_Database/db_arrive.md) | 종골 말뚝마을 | — | 2 | 2 | 0 | 0 | 구현 완료 |
| [db_diver](../04_Dialogue_Database/db_diver.md) | 인양꾼 | [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) | 2 | 2 | 0 | 0 | 구현 완료 |
| [db_folk](../04_Dialogue_Database/db_folk.md) | 종골 사람 | [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md), [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md) | 4 | 5 | 0 | 0 | 구현 완료 |
| [db_hagen](../04_Dialogue_Database/db_hagen.md) | 물에 묻힌 종장이 하겐 | [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md) | 6 | 13 | 6 | 1 | 구현 완료 |
| [db_lasko](../04_Dialogue_Database/db_lasko.md) | 인양꾼 라스코 둔 | [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) | 14 | 23 | 3 | 4 | 구현 완료 |
| [db_oda](../04_Dialogue_Database/db_oda.md) | 촌장 오다 벨름 | [촌장 오다 벨름](../03_NPC_Database/oda_belm.md) | 13 | 28 | 2 | 1 | 구현 완료 |
| [db_pim](../04_Dialogue_Database/db_pim.md) | 뱃사공 핌 | [뱃사공 핌](../03_NPC_Database/pim.md) | 7 | 13 | 0 | 2 | 구현 완료 |
| [db_pim_after](../04_Dialogue_Database/db_pim_after.md) | 뱃사공 핌 | [뱃사공 핌](../03_NPC_Database/pim.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) | 뱃사공 핌 | [뱃사공 핌](../03_NPC_Database/pim.md) | 4 | 7 | 0 | 0 | 구현 완료 |
| [db_renna](../04_Dialogue_Database/db_renna.md) | 베 짜는 레나 | [베 짜는 레나](../03_NPC_Database/renna.md) | 7 | 11 | 0 | 2 | 구현 완료 |
| [dead_wet_walker](../04_Dialogue_Database/dead_wet_walker.md) | 젖은 종지기 | [젖은 종지기](../03_NPC_Database/_voices.md#voicedead_wet_walker) | 5 | 7 | 0 | 1 | 구현 완료 |
| [sq_gren](../04_Dialogue_Database/sq_gren.md) | 종지기 그렌 | [종지기 그렌](../03_NPC_Database/gren.md) | 12 | 12 | 1 | 6 | 구현 완료 |
| [st_mud_digger](../04_Dialogue_Database/st_mud_digger.md) | 진흙 파는 토비 | [진흙 파는 토비](../03_NPC_Database/drowned_bells__db_mud_digger.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_net_widow](../04_Dialogue_Database/st_net_widow.md) | 그물 집 사브 | [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md) | 2 | 3 | 0 | 0 | 구현 완료 |

## 언덕길

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [ashcloak_ambush](../04_Dialogue_Database/ashcloak_ambush.md) | 재망토 부관 사이라 | [사이라 벨](../03_NPC_Database/sayra.md) | 12 | 21 | 6 | 4 | 구현 완료 |
| [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md) | 굴의 어미 | [굴의 어미](../03_NPC_Database/_voices.md#voicebeast_den_alpha) | 7 | 7 | 2 | 5 | 구현 완료 |
| [dead_courier_talk](../04_Dialogue_Database/dead_courier_talk.md) | 엎어진 전령 | [엎어진 전령](../03_NPC_Database/_voices.md#voicedead_courier_talk) | 5 | 7 | 0 | 1 | 구현 완료 |
| [kiln_couple](../04_Dialogue_Database/kiln_couple.md) | 숯쟁이 부부 | [숯쟁이 도반](../03_NPC_Database/ember_road__kiln_man.md), [숯쟁이 메라](../03_NPC_Database/ember_road__kiln_wife.md) | 10 | 14 | 1 | 3 | 구현 완료 |
| [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 7 | 11 | 0 | 3 | 구현 완료 |
| [sq_rund](../04_Dialogue_Database/sq_rund.md) | 룬드 | [다친 전령](../03_NPC_Database/ember_road__rund.md) | 12 | 22 | 2 | 3 | 구현 완료 |

## 얼어붙은 여울

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [ff_elke](../04_Dialogue_Database/ff_elke.md) | 나루터의 엘케 | [나루터의 엘케](../03_NPC_Database/ff_elke.md) | 19 | 27 | 0 | 6 | 구현 완료 |
| [ff_hruna](../04_Dialogue_Database/ff_hruna.md) | 서리 거인 흐루나 | [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md) | 17 | 21 | 2 | 9 | 부분 구현 |
| [ff_iskil](../04_Dialogue_Database/ff_iskil.md) | 흰 이빨 이스킬 | [흰 이빨 이스킬](../03_NPC_Database/iskil.md) | 17 | 21 | 2 | 7 | 구현 완료 |
| [ff_jost](../04_Dialogue_Database/ff_jost.md) | 뱃사공 요스트 | [뱃사공 요스트](../03_NPC_Database/ff_jost.md) | 5 | 5 | 0 | 2 | 구현 완료 |
| [ff_karak](../04_Dialogue_Database/ff_karak.md) | 카락 검은손 | [카락 검은손](../03_NPC_Database/cw_captain.md) | 5 | 4 | 0 | 3 | 구현 완료 |
| [ff_mog](../04_Dialogue_Database/ff_mog.md) | 고블린 아이 모그 | [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md), [모그](../03_NPC_Database/frozen_ford__mog_tent.md) | 9 | 7 | 0 | 5 | 구현 완료 |
| [ff_mup](../04_Dialogue_Database/ff_mup.md) | 보모 할멈 뭅 | [보모 할멈 뭅](../03_NPC_Database/ff_mup.md) | 14 | 27 | 0 | 4 | 구현 완료 |
| [ff_orm](../04_Dialogue_Database/ff_orm.md) | 흐루나의 남편 오름 | [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md) | 6 | 3 | 0 | 5 | 구현 완료 |
| [st_giant_child](../04_Dialogue_Database/st_giant_child.md) | 거인 아이 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gob_kid_a](../04_Dialogue_Database/st_gob_kid_a.md) | 고블린 아이 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gob_kid_b](../04_Dialogue_Database/st_gob_kid_b.md) | 고블린 아이 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gob_kid_c](../04_Dialogue_Database/st_gob_kid_c.md) | 고블린 아이 | — | 2 | 3 | 0 | 0 | 구현 완료 |

## 거인의 돌계단

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [gs_borun](../04_Dialogue_Database/gs_borun.md) | 보룬 | [보룬](../03_NPC_Database/gs_borun.md) | 32 | 51 | 0 | 10 | 구현 완료 |
| [gs_chimera](../04_Dialogue_Database/gs_chimera.md) | 세 입 | [세 입](../03_NPC_Database/gs_three.md) | 16 | 78 | 5 | 4 | 부분 구현 |
| [gs_golem](../04_Dialogue_Database/gs_golem.md) | 하나 더 | [하나 더](../03_NPC_Database/gs_golem.md) | 11 | 19 | 1 | 4 | 구현 완료 |
| [gs_vesna](../04_Dialogue_Database/gs_vesna.md) | 베스나 | [베스나](../03_NPC_Database/gs_vesna.md) | 17 | 21 | 1 | 8 | 구현 완료 |
| [gs_wida](../04_Dialogue_Database/gs_wida.md) | 측량사 위다 | [측량사 위다](../03_NPC_Database/gs_wida.md) | 16 | 21 | 0 | 8 | 구현 완료 |

## 해시계탑

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [bruna_bell](../04_Dialogue_Database/bruna_bell.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 3 | 2 | 0 | 2 | 구현 완료 |
| [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) | 저녁의 대사제 브루나 | [브루나 오스케](../03_NPC_Database/bruna.md) | 3 | 3 | 2 | 2 | 구현 완료 |
| [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md) | 해시계탑 계단 | — | 3 | 2 | 0 | 2 | 구현 완료 |
| [iren_last](../04_Dialogue_Database/iren_last.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 5 | 6 | 3 | 4 | 구현 완료 |
| [isern_maren](../04_Dialogue_Database/isern_maren.md) | 마렌 | [마렌](../03_NPC_Database/maren.md) | 8 | 10 | 1 | 5 | 구현 완료 |
| [last_bell](../04_Dialogue_Database/last_bell.md) | 마지막 종 | — | 9 | 9 | 0 | 7 | 구현 완료 |
| [sayra_last](../04_Dialogue_Database/sayra_last.md) | 사이라 벨 | [사이라 벨](../03_NPC_Database/sayra.md) | 3 | 3 | 2 | 2 | 구현 완료 |
| [spare_anchor](../04_Dialogue_Database/spare_anchor.md) | 베스페론의 목소리 | [베스페론](../03_NPC_Database/vesperon.md) | 4 | 3 | 0 | 3 | 구현 완료 |
| [st_gnomon_brother_a](../04_Dialogue_Database/st_gnomon_brother_a.md) | 저녁의 수사 | [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gnomon_brother_b](../04_Dialogue_Database/st_gnomon_brother_b.md) | 저녁의 수사 | [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gnomon_brother_c](../04_Dialogue_Database/st_gnomon_brother_c.md) | 저녁의 수사 | [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [vesperon_last](../04_Dialogue_Database/vesperon_last.md) | 베스페론 | [베스페론](../03_NPC_Database/vesperon.md) | 19 | 45 | 3 | 5 | 구현 완료 |

## 회색귀 옛 굴

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [gw_grushak](../04_Dialogue_Database/gw_grushak.md) | 회색귀 두목 그루샥 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) | 4 | 7 | 0 | 0 | 구현 완료 |
| [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) | 회색귀 두목 그루샥 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) | 7 | 12 | 0 | 0 | 구현 완료 |
| [gw_mother](../04_Dialogue_Database/gw_mother.md) | 어미버섯 | [어미버섯](../03_NPC_Database/mother_cap.md) | 9 | 19 | 4 | 1 | 구현 완료 |
| [gw_pib](../04_Dialogue_Database/gw_pib.md) | 잠든 채 걷는 핍 | [잠든 채 걷는 핍](../03_NPC_Database/pib.md) | 5 | 9 | 0 | 0 | 구현 완료 |
| [gw_pib_after](../04_Dialogue_Database/gw_pib_after.md) | 핍 | [잠든 채 걷는 핍](../03_NPC_Database/pib.md) | 5 | 6 | 0 | 2 | 구현 완료 |

## 고갯길

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) | 우편지기 도린 | [우편지기 도린](../03_NPC_Database/hp_dorrin.md) | 13 | 17 | 0 | 2 | 구현 완료 |

## 저녁의 집 본원

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [abbess_serei](../04_Dialogue_Database/abbess_serei.md) | 원장 세레이 담 | [원장 세레이](../03_NPC_Database/serei.md) | 24 | 35 | 5 | 9 | 구현 완료 |
| [house_cook](../04_Dialogue_Database/house_cook.md) | 부엌 수사 | [부엌 수사](../03_NPC_Database/house_of_evening__cook.md) | 6 | 7 | 0 | 2 | 구현 완료 |
| [house_doubter](../04_Dialogue_Database/house_doubter.md) | 의심하는 수련자 유트 | [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md) | 9 | 7 | 2 | 6 | 구현 완료 |
| [house_waiting](../04_Dialogue_Database/house_waiting.md) | 차례를 기다리는 두 사람 | [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md), [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md) | 11 | 13 | 2 | 5 | 구현 완료 |
| [iren_hospice](../04_Dialogue_Database/iren_hospice.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 8 | 8 | 2 | 5 | 구현 완료 |
| [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 5 | 5 | 1 | 3 | 구현 완료 |
| [orel_letters](../04_Dialogue_Database/orel_letters.md) | 편지 묶음 | [오렐 수사](../03_NPC_Database/orel.md) | 8 | 6 | 2 | 6 | 구현 완료 |
| [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md) | 원장 세레이 담 | [원장 세레이](../03_NPC_Database/serei.md) | 2 | 1 | 0 | 1 | 구현 완료 |
| [st_cloister_brother_a](../04_Dialogue_Database/st_cloister_brother_a.md) | 경비 수사 | [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_cloister_brother_b](../04_Dialogue_Database/st_cloister_brother_b.md) | 경비 수사 | [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_cloister_warden_a](../04_Dialogue_Database/st_cloister_warden_a.md) | 경비 수사 | [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_cloister_warden_b](../04_Dialogue_Database/st_cloister_warden_b.md) | 경비 수사 | [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_gardener](../04_Dialogue_Database/st_gardener.md) | 정원지기 수사 | [정원지기 수사](../03_NPC_Database/house_of_evening__gardener.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md) | 긴 그림자 | [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_house_shadow_b](../04_Dialogue_Database/st_house_shadow_b.md) | 긴 그림자 | [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_novice](../04_Dialogue_Database/st_novice.md) | 어린 수련자 | [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_pilgrim_a](../04_Dialogue_Database/st_pilgrim_a.md) | 병든 순례자 | [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_pilgrim_b](../04_Dialogue_Database/st_pilgrim_b.md) | 병든 순례자 | [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_pilgrim_c](../04_Dialogue_Database/st_pilgrim_c.md) | 병든 순례자 | [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_4.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_pilgrim_d](../04_Dialogue_Database/st_pilgrim_d.md) | 병든 순례자 | [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_5.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_praying_warden_a](../04_Dialogue_Database/st_praying_warden_a.md) | 경비 수사 | [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_praying_warden_b](../04_Dialogue_Database/st_praying_warden_b.md) | 경비 수사 | [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_shelter_a](../04_Dialogue_Database/st_shelter_a.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_shelter_b](../04_Dialogue_Database/st_shelter_b.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_shelter_c](../04_Dialogue_Database/st_shelter_c.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_shelter_d](../04_Dialogue_Database/st_shelter_d.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_3.md) | 2 | 3 | 0 | 0 | 구현 완료 |

## 하루장터

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [fenel_note](../04_Dialogue_Database/fenel_note.md) | 쪽지 | [수금 수사 페넬](../03_NPC_Database/fenel.md) | 3 | 3 | 0 | 1 | 구현 완료 |
| [gd_dell](../04_Dialogue_Database/gd_dell.md) | 우편꾼 델 | [우편꾼 델](../03_NPC_Database/lent_market__gd_dell.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [gd_nella](../04_Dialogue_Database/gd_nella.md) | 산파 넬라 | [산파 넬라](../03_NPC_Database/lent_market__gd_nella.md) | 4 | 3 | 0 | 2 | 구현 완료 |
| [lm_after](../04_Dialogue_Database/lm_after.md) | 하루장터 | — | 3 | 3 | 0 | 0 | 구현 완료 |
| [lm_arrive](../04_Dialogue_Database/lm_arrive.md) | 하루장터 | [다리야](../03_NPC_Database/dariya.md) | 2 | 2 | 0 | 0 | 구현 완료 |
| [lm_berge](../04_Dialogue_Database/lm_berge.md) | 투기장 주인 베르게 | [투기장 주인 베르게](../03_NPC_Database/berge.md) | 12 | 18 | 0 | 2 | 구현 완료 |
| [lm_bern](../04_Dialogue_Database/lm_bern.md) | 체질꾼 베른 | [체질꾼 베른](../03_NPC_Database/bern_sifter.md) | 10 | 15 | 3 | 1 | 구현 완료 |
| [lm_dariya](../04_Dialogue_Database/lm_dariya.md) | 빚꾼 다리야 | [다리야](../03_NPC_Database/dariya.md) | 12 | 17 | 1 | 1 | 구현 완료 |
| [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) | 밀을 파는 사람 | [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md) | 4 | 0 | 0 | 4 | 구현 완료 |
| [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) | 하루를 사는 노인 | [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) | 4 | 0 | 0 | 4 | 구현 완료 |
| [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) | 짐꾼 | [짐꾼](../03_NPC_Database/lent_market__folk_2.md) | 4 | 0 | 0 | 4 | 구현 완료 |
| [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) | 줄 선 여행자 | [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md) | 4 | 0 | 0 | 4 | 구현 완료 |
| [lm_guard](../04_Dialogue_Database/lm_guard.md) | 모래시계 조합 경비 | [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md), [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md), [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md) | 2 | 2 | 0 | 0 | 구현 완료 |
| [lm_knife](../04_Dialogue_Database/lm_knife.md) | 트릭의 칼잡이 | [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md) | 1 | 0 | 0 | 1 | 구현 완료 |
| [lm_orven](../04_Dialogue_Database/lm_orven.md) | 여인숙 주인 오르벤 | [여인숙 주인 오르벤](../03_NPC_Database/orven.md) | 4 | 7 | 0 | 0 | 구현 완료 |
| [lm_pim](../04_Dialogue_Database/lm_pim.md) | 심부름꾼 핌 | [뱃사공 핌](../03_NPC_Database/pim.md) | 6 | 9 | 0 | 0 | 구현 완료 |
| [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) | 장종 | — | 7 | 12 | 4 | 2 | 구현 완료 |
| [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) | 받침의 반지 | — | 1 | 1 | 0 | 0 | 구현 완료 |
| [lm_riser](../04_Dialogue_Database/lm_riser.md) | 일어선 빚꾼 | [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) | 2 | 0 | 0 | 2 | 구현 완료 |
| [lm_salome](../04_Dialogue_Database/lm_salome.md) | 조합장 살로메 바인 | [조합장 살로메 바인](../03_NPC_Database/salome.md) | 18 | 39 | 2 | 1 | 구현 완료 |
| [lm_stall](../04_Dialogue_Database/lm_stall.md) | 조합 가게 점원 | [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md) | 4 | 8 | 0 | 1 | 구현 완료 |
| [lm_stall_folk](../04_Dialogue_Database/lm_stall_folk.md) | 빚꾼 장사꾼 | [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md) | 1 | 2 | 0 | 0 | 구현 완료 |
| [lm_trick](../04_Dialogue_Database/lm_trick.md) | 거간꾼 트릭 | [거간꾼 트릭](../03_NPC_Database/trick.md) | 14 | 24 | 2 | 2 | 구현 완료 |
| [lm_vello](../04_Dialogue_Database/lm_vello.md) | 저울지기 벨로 | [저울지기 벨로](../03_NPC_Database/vello.md) | 9 | 18 | 2 | 3 | 구현 완료 |
| [lm_yus](../04_Dialogue_Database/lm_yus.md) | 유스 | [유스](../03_NPC_Database/yus.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [sd_ama](../04_Dialogue_Database/sd_ama.md) | 밥집 주인 | [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md) | 3 | 2 | 0 | 2 | 구현 완료 |
| [sd_bomi](../04_Dialogue_Database/sd_bomi.md) | 보미 | [보미](../03_NPC_Database/lent_market__sd_bomi.md) | 7 | 3 | 0 | 5 | 구현 완료 |
| [sd_harl](../04_Dialogue_Database/sd_harl.md) | 하를 | [하를](../03_NPC_Database/lent_market__sd_harl.md) | 8 | 6 | 0 | 5 | 구현 완료 |
| [sd_wake](../04_Dialogue_Database/sd_wake.md) | 이튿날 | — | 2 | 2 | 0 | 0 | 구현 완료 |
| [sd_wall](../04_Dialogue_Database/sd_wall.md) | 벽의 분필 글씨 | — | 3 | 5 | 1 | 0 | 구현 완료 |
| [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md) | 버터 | [버터](../03_NPC_Database/lent_market__cat_butter.md) | 9 | 6 | 1 | 7 | 구현 완료 |
| [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md) | 잠꾸러기 | [잠꾸러기](../03_NPC_Database/lent_market__cat_dozy.md) | 9 | 6 | 1 | 7 | 구현 완료 |
| [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md) | 할멈 | [할멈](../03_NPC_Database/lent_market__cat_granny.md) | 9 | 6 | 1 | 7 | 구현 완료 |
| [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md) | 반장갑 | [반장갑](../03_NPC_Database/lent_market__cat_mittens.md) | 9 | 6 | 1 | 7 | 구현 완료 |
| [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md) | 세모 | [세모](../03_NPC_Database/lent_market__cat_patch.md) | 9 | 6 | 1 | 7 | 구현 완료 |
| [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md) | 까망이 | [까망이](../03_NPC_Database/lent_market__cat_soot.md) | 9 | 6 | 1 | 7 | 구현 완료 |
| [sq_duncan](../04_Dialogue_Database/sq_duncan.md) | 둔칸 | [느린 일꾼](../03_NPC_Database/duncan.md) | 11 | 13 | 0 | 6 | 구현 완료 |
| [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) | 펠릭 | [펠릭](../03_NPC_Database/lent_market__felik_market.md) | 4 | 0 | 0 | 4 | 구현 완료 |
| [sq_mila](../04_Dialogue_Database/sq_mila.md) | 그릇 장수 밀라 | [그릇 장수 밀라](../03_NPC_Database/mila.md) | 16 | 17 | 2 | 9 | 구현 완료 |
| [sq_odette](../04_Dialogue_Database/sq_odette.md) | 오데트 | [오데트](../03_NPC_Database/lent_market__odette.md) | 20 | 24 | 0 | 11 | 구현 완료 |
| [sq_peco](../04_Dialogue_Database/sq_peco.md) | 돌 놓는 페코 | [돌 놓는 페코](../03_NPC_Database/lent_market__peco.md) | 4 | 5 | 0 | 2 | 구현 완료 |
| [sq_pepper](../04_Dialogue_Database/sq_pepper.md) | 후추 | [후추](../03_NPC_Database/lent_market__cat_pepper.md) | 10 | 9 | 0 | 5 | 구현 완료 |
| [sq_vasco](../04_Dialogue_Database/sq_vasco.md) | 감독 바스코 | [감독 바스코](../03_NPC_Database/lent_market__vasco.md) | 12 | 19 | 2 | 6 | 구현 완료 |
| [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) | 마리엘 | [위니](../03_NPC_Database/lent_market__winny_market.md), [마리엘](../03_NPC_Database/lent_market__mariel_market.md) | 11 | 12 | 0 | 6 | 구현 완료 |
| [st_clockmaker](../04_Dialogue_Database/st_clockmaker.md) | 늙은 시계공 하르 | [늙은 시계공 하르](../03_NPC_Database/lent_market__lm_clockmaker.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_lamplighter](../04_Dialogue_Database/st_lamplighter.md) | 등잔 가게 미라 | [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_market_cook](../04_Dialogue_Database/st_market_cook.md) | 밥집 도나 | [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_returned_a](../04_Dialogue_Database/st_returned_a.md) | 돌아온 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_returned_b](../04_Dialogue_Database/st_returned_b.md) | 돌아온 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_returned_c](../04_Dialogue_Database/st_returned_c.md) | 돌아온 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_returned_d](../04_Dialogue_Database/st_returned_d.md) | 돌아온 아이 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_returned_e](../04_Dialogue_Database/st_returned_e.md) | 돌아온 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_returned_f](../04_Dialogue_Database/st_returned_f.md) | 돌아온 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_shift_day](../04_Dialogue_Database/st_shift_day.md) | 낮에 자는 로브 | [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_weigher](../04_Dialogue_Database/st_weigher.md) | 저울추 깎는 놀 | [저울추 깎는 놀](../03_NPC_Database/lent_market__lm_weigher.md) | 2 | 3 | 0 | 0 | 구현 완료 |

## 빛 없는 옥

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [dead_gaol_eight](../04_Dialogue_Database/dead_gaol_eight.md) | 여덟 사람의 뼈 | [여덟 사람의 뼈](../03_NPC_Database/_voices.md#voicedead_gaol_eight) | 5 | 7 | 0 | 1 | 구현 완료 |
| [fenel_vault](../04_Dialogue_Database/fenel_vault.md) | 수금 수사 페넬 | [수금 수사 페넬](../03_NPC_Database/fenel.md) | 10 | 14 | 3 | 5 | 구현 완료 |
| [lg_bask](../04_Dialogue_Database/lg_bask.md) | 간수장 바스크 | [간수장 바스크](../03_NPC_Database/lg_bask.md) | 11 | 19 | 3 | 3 | 구현 완료 |
| [lg_descend](../04_Dialogue_Database/lg_descend.md) | 우물 바닥 | — | 2 | 2 | 0 | 0 | 구현 완료 |
| [lg_dorna](../04_Dialogue_Database/lg_dorna.md) | 서기 도르나 | [서기 도르나](../03_NPC_Database/lg_dorna.md) | 5 | 7 | 0 | 0 | 구현 완료 |
| [lg_havel](../04_Dialogue_Database/lg_havel.md) | 재망토 하벨 | [재망토 하벨](../03_NPC_Database/lg_havel.md) | 4 | 5 | 0 | 0 | 구현 완료 |
| [lg_miro](../04_Dialogue_Database/lg_miro.md) | 심부름꾼 미로 | [심부름꾼 미로](../03_NPC_Database/lg_miro.md) | 5 | 7 | 0 | 0 | 구현 완료 |
| [lg_pavel](../04_Dialogue_Database/lg_pavel.md) | 빵장수 파벨 | [빵장수 파벨](../03_NPC_Database/lg_pavel.md) | 10 | 19 | 4 | 1 | 구현 완료 |
| [lg_roen](../04_Dialogue_Database/lg_roen.md) | 판사 로엔 하스트 | [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | 16 | 28 | 1 | 2 | 구현 완료 |
| [lg_siena](../04_Dialogue_Database/lg_siena.md) | 노래꾼 시에나 | [노래꾼 시에나](../03_NPC_Database/lg_siena.md) | 4 | 5 | 0 | 0 | 구현 완료 |
| [lg_taul](../04_Dialogue_Database/lg_taul.md) | 형리 타울 | [형리 타울](../03_NPC_Database/lg_taul.md) | 10 | 23 | 2 | 0 | 구현 완료 |
| [lg_taul_oath](../04_Dialogue_Database/lg_taul_oath.md) | 형리 타울 | [형리 타울](../03_NPC_Database/lg_taul.md) | 1 | 1 | 0 | 0 | 구현 완료 |
| [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | 등불 간수 | [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md), [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md), [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md), [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md), [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) | 8 | 14 | 4 | 2 | 구현 완료 |
| [lg_vera](../04_Dialogue_Database/lg_vera.md) | 등지기 베라 | [등지기 베라](../03_NPC_Database/lg_vera.md) | 5 | 6 | 0 | 0 | 구현 완료 |
| [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | 배수로에 모인 사람들 | [재망토 하벨](../03_NPC_Database/lg_havel.md), [노래꾼 시에나](../03_NPC_Database/lg_siena.md), [심부름꾼 미로](../03_NPC_Database/lg_miro.md), [서기 도르나](../03_NPC_Database/lg_dorna.md), [등지기 베라](../03_NPC_Database/lg_vera.md), [빵장수 파벨](../03_NPC_Database/lg_pavel.md), [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | 2 | 3 | 0 | 0 | 구현 완료 |

## 기억의 투기장

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [ma_eben](../04_Dialogue_Database/ma_eben.md) | 기록관 에벤 | [기록관 에벤](../03_NPC_Database/ma_eben.md) | 29 | 68 | 0 | 12 | 부분 구현 |

## 이름의 서고

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [nl_belic](../04_Dialogue_Database/nl_belic.md) | 채권관 벨리크 | [채권관 벨리크](../03_NPC_Database/nl_belic.md) | 17 | 28 | 0 | 7 | 구현 완료 |
| [nl_cornel](../04_Dialogue_Database/nl_cornel.md) | 이름 없는 남자 | [이름 없는 남자](../03_NPC_Database/nl_cornel.md) | 13 | 16 | 3 | 6 | 구현 완료 |
| [nl_golem](../04_Dialogue_Database/nl_golem.md) | 사서 | [사서](../03_NPC_Database/nl_golem.md) | 14 | 23 | 0 | 5 | 구현 완료 |
| [nl_marthe](../04_Dialogue_Database/nl_marthe.md) | 이름 없는 여자 | [이름 없는 여자](../03_NPC_Database/nl_marthe.md) | 11 | 12 | 0 | 4 | 구현 완료 |
| [nl_sissera](../04_Dialogue_Database/nl_sissera.md) | 감사관 시세라 | [감사관 시세라](../03_NPC_Database/nl_sissera.md) | 12 | 19 | 0 | 5 | 구현 완료 |
| [st_waiting_a](../04_Dialogue_Database/st_waiting_a.md) | 번호표를 쥔 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_waiting_b](../04_Dialogue_Database/st_waiting_b.md) | 번호표를 쥔 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_waiting_c](../04_Dialogue_Database/st_waiting_c.md) | 번호표를 쥔 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_waiting_d](../04_Dialogue_Database/st_waiting_d.md) | 번호표를 쥔 사람 | — | 2 | 3 | 0 | 0 | 구현 완료 |

## 한낮 수도원

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [nh_edwin](../04_Dialogue_Database/nh_edwin.md) | 옛 원장 에드빈 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | 4 | 6 | 0 | 0 | 구현 완료 |
| [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) | 원장 에드빈 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | 2 | 2 | 0 | 0 | 구현 완료 |
| [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) | 옛 원장 에드빈 | [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | 3 | 5 | 0 | 0 | 구현 완료 |
| [nh_gav](../04_Dialogue_Database/nh_gav.md) | 문지기 수사 가브 | [문지기 수사 가브](../03_NPC_Database/gav.md) | 8 | 15 | 2 | 2 | 구현 완료 |
| [nh_gert](../04_Dialogue_Database/nh_gert.md) | 사냥꾼 게르트 | [사냥꾼 게르트](../03_NPC_Database/nh_gert.md) | 9 | 14 | 0 | 1 | 구현 완료 |
| [nh_harun](../04_Dialogue_Database/nh_harun.md) | 원장 하룬 벨 | [원장 하룬 벨](../03_NPC_Database/harun_vell.md) | 11 | 21 | 4 | 2 | 구현 완료 |
| [nh_hesta](../04_Dialogue_Database/nh_hesta.md) | 헤스타 하른 | [헤스타 하른](../03_NPC_Database/hesta_harn.md) | 14 | 18 | 1 | 1 | 구현 완료 |
| [nh_monk](../04_Dialogue_Database/nh_monk.md) | 한낮의 수사 | [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md), [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md), [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md), [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md), [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) | 7 | 9 | 1 | 1 | 구현 완료 |
| [nh_nona](../04_Dialogue_Database/nh_nona.md) | 처마지기 노나 | [처마지기 노나](../03_NPC_Database/nh_nona.md) | 8 | 15 | 0 | 1 | 구현 완료 |
| [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) | 벼랑의 푸른 어미 | [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) | 4 | 4 | 1 | 2 | 구현 완료 |
| [nh_yol](../04_Dialogue_Database/nh_yol.md) | 욜 하른 | [욜 하른](../03_NPC_Database/yol_harn.md) | 6 | 9 | 1 | 2 | 구현 완료 |
| [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | 견습 수사 유니 | [치유사 유니](../03_NPC_Database/nh_yuni.md) | 9 | 12 | 0 | 2 | 구현 완료 |
| [st_abbot_guard_a](../04_Dialogue_Database/st_abbot_guard_a.md) | 원장의 호위 수사 | [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_abbot_guard_b](../04_Dialogue_Database/st_abbot_guard_b.md) | 원장의 호위 수사 | [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_abbot_guard_c](../04_Dialogue_Database/st_abbot_guard_c.md) | 원장의 호위 수사 | [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |

## 옛 천문관

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [isern_letter](../04_Dialogue_Database/isern_letter.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 5 | 5 | 1 | 3 | 구현 완료 |
| [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 1 | 0 | 0 | 1 | 구현 완료 |
| [osrel](../04_Dialogue_Database/osrel.md) | 부원장 오스렐 | [천문원장 오스렐](../03_NPC_Database/osrel.md) | 3 | 4 | 2 | 2 | 구현 완료 |

## 올루네 사원

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [cloister_song](../04_Dialogue_Database/cloister_song.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 4 | 3 | 2 | 3 | 구현 완료 |
| [olune_last](../04_Dialogue_Database/olune_last.md) | 올루네 | [올루네](../03_NPC_Database/olune.md) | 11 | 15 | 0 | 5 | 구현 완료 |
| [serei_olune](../04_Dialogue_Database/serei_olune.md) | 원장 세레이 담 | [원장 세레이](../03_NPC_Database/serei.md) | 7 | 6 | 0 | 4 | 구현 완료 |
| [trial_stair](../04_Dialogue_Database/trial_stair.md) | 우는 석상 | — | 3 | 2 | 0 | 2 | 구현 완료 |

## 일곱째 관문

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [gate_villager](../04_Dialogue_Database/gate_villager.md) | 관문 마을 사람 | [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | 3 | 2 | 0 | 2 | 구현 완료 |
| [sayra_gate](../04_Dialogue_Database/sayra_gate.md) | 사이라 벨 | [사이라 벨](../03_NPC_Database/sayra.md) | 8 | 7 | 1 | 4 | 구현 완료 |
| [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) | 닻 카스 엘스 | [카스 엘스](../03_NPC_Database/kas.md) | 5 | 7 | 0 | 2 | 구현 완료 |
| [sky_sinks](../04_Dialogue_Database/sky_sinks.md) | 관문 마을 사람 | [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | 4 | 4 | 0 | 2 | 구현 완료 |
| [st_rine_awake](../04_Dialogue_Database/st_rine_awake.md) | 리네 | — | 2 | 3 | 0 | 0 | 구현 완료 |
| [torvan_faces](../04_Dialogue_Database/torvan_faces.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 5 | 8 | 0 | 1 | 구현 완료 |
| [torvan_rine](../04_Dialogue_Database/torvan_rine.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 9 | 8 | 1 | 4 | 구현 완료 |
| [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 5 | 5 | 0 | 2 | 구현 완료 |

## 별배 무덤

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [sq_osk](../04_Dialogue_Database/sq_osk.md) | 별 줍는 노인 | [별 줍는 노인](../03_NPC_Database/osk.md) | 17 | 17 | 2 | 9 | 구현 완료 |
| [sw_ain](../04_Dialogue_Database/sw_ain.md) | 항해사 아인 | [항해사 아인](../03_NPC_Database/ain.md) | 12 | 19 | 0 | 0 | 구현 완료 |
| [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md) | 항해사 아인 | [항해사 아인](../03_NPC_Database/ain.md) | 3 | 5 | 0 | 0 | 구현 완료 |
| [sw_captain](../04_Dialogue_Database/sw_captain.md) | 선장 오르마 | [선장 오르마](../03_NPC_Database/starwreck__echo_0.md) | 7 | 10 | 2 | 1 | 구현 완료 |
| [sw_madi](../04_Dialogue_Database/sw_madi.md) | 유리 줍는 마디 | [유리 줍는 마디](../03_NPC_Database/madi.md) | 6 | 14 | 0 | 0 | 구현 완료 |
| [sw_warden](../04_Dialogue_Database/sw_warden.md) | 별심장 파수 | [별심장 파수](../03_NPC_Database/heart_warden.md) | 4 | 6 | 1 | 1 | 구현 완료 |
| [sw_yug](../04_Dialogue_Database/sw_yug.md) | 시계지기 유그 | [시계지기 유그](../03_NPC_Database/yug.md) | 9 | 17 | 0 | 0 | 구현 완료 |

## 해 없는 시험

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [trial_end](../04_Dialogue_Database/trial_end.md) | 그늘진 제단 | — | 8 | 9 | 0 | 5 | 구현 완료 |
| [trial_mirror](../04_Dialogue_Database/trial_mirror.md) | 거울 속의 나 | [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md) | 10 | 15 | 1 | 3 | 구현 완료 |

## 초소 지하 감방

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [tc_gaoler](../04_Dialogue_Database/tc_gaoler.md) | 졸린 간수 | [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md) | 7 | 9 | 2 | 5 | 구현 완료 |
| [tc_odile](../04_Dialogue_Database/tc_odile.md) | 오딜 | [오딜](../03_NPC_Database/tithe_cells__odile.md) | 8 | 30 | 0 | 2 | 부분 구현 |
| [tc_revolt](../04_Dialogue_Database/tc_revolt.md) | 하다 | [하다](../03_NPC_Database/tithe_cells__hada.md), [오빈](../03_NPC_Database/tithe_cells__obin.md), [젠트](../03_NPC_Database/tithe_cells__jent.md) | 12 | 23 | 5 | 6 | 부분 구현 |
| [tc_tis](../04_Dialogue_Database/tc_tis.md) | 옆방의 하플링 | [티스 마르로우](../03_NPC_Database/tis.md) | 10 | 56 | 8 | 2 | 부분 구현 |
| [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) | 티스 | [티스 마르로우](../03_NPC_Database/tis.md) | 6 | 9 | 3 | 3 | 구현 완료 |
| [tc_trapped](../04_Dialogue_Database/tc_trapped.md) | 코린과 베사 | [들보에 깔린 남자](../03_NPC_Database/tc_corin.md), [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) | 6 | 8 | 2 | 4 | 구현 완료 |

## 바르탄 영지

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [border_threshold](../04_Dialogue_Database/border_threshold.md) | 황혼 경계 | — | 4 | 5 | 0 | 2 | 구현 완료 |
| [bruna_mio](../04_Dialogue_Database/bruna_mio.md) | 미오의 어머니 | [미오의 어머니](../03_NPC_Database/mio_mother.md) | 10 | 6 | 2 | 7 | 구현 완료 |
| [hada_march](../04_Dialogue_Database/hada_march.md) | 하다 | [하다](../03_NPC_Database/vartan_march__hada.md) | 8 | 14 | 0 | 3 | 구현 완료 |
| [house_outpost](../04_Dialogue_Database/house_outpost.md) | 오렐 수사 | [오렐 수사](../03_NPC_Database/orel.md) | 8 | 13 | 0 | 1 | 구현 완료 |
| [iren_convoy](../04_Dialogue_Database/iren_convoy.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 6 | 9 | 0 | 2 | 구현 완료 |
| [iren_tithe](../04_Dialogue_Database/iren_tithe.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 5 | 4 | 1 | 3 | 구현 완료 |
| [manor_servant](../04_Dialogue_Database/manor_servant.md) | 넬 | [넬](../03_NPC_Database/vartan_march__manor_nell.md) | 9 | 14 | 4 | 0 | 구현 완료 |
| [orso_relics](../04_Dialogue_Database/orso_relics.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 5 | 5 | 0 | 3 | 구현 완료 |
| [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 9 | 14 | 0 | 4 | 구현 완료 |
| [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) | 레오닉 바르탄 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 23 | 43 | 1 | 7 | 구현 완료 |
| [recruit_orso](../04_Dialogue_Database/recruit_orso.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 9 | 12 | 0 | 3 | 구현 완료 |
| [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) | 티스 마르로우 | [티스 마르로우](../03_NPC_Database/tis.md) | 8 | 14 | 0 | 2 | 구현 완료 |
| [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 9 | 15 | 0 | 3 | 구현 완료 |
| [sq_well](../04_Dialogue_Database/sq_well.md) | 오래된 우물 | — | 17 | 25 | 4 | 6 | 구현 완료 |
| [st_bound_a](../04_Dialogue_Database/st_bound_a.md) | 묶인 피난민 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_b](../04_Dialogue_Database/st_bound_b.md) | 묶인 피난민 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_c](../04_Dialogue_Database/st_bound_c.md) | 묶인 피난민 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_d](../04_Dialogue_Database/st_bound_d.md) | 묶인 피난민 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_e](../04_Dialogue_Database/st_bound_e.md) | 묶인 피난민 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_bound_f](../04_Dialogue_Database/st_bound_f.md) | 묶인 피난민 | [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_greyear_0](../04_Dialogue_Database/st_greyear_0.md) | 사슬에 묶인 회색귀 | [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_greyear_1](../04_Dialogue_Database/st_greyear_1.md) | 사슬에 묶인 회색귀 | [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_greyear_2](../04_Dialogue_Database/st_greyear_2.md) | 사슬에 묶인 회색귀 | [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_jent_march](../04_Dialogue_Database/st_jent_march.md) | 젠트 | [젠트](../03_NPC_Database/vartan_march__jent.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_manor_guard_0](../04_Dialogue_Database/st_manor_guard_0.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_manor_guard_1](../04_Dialogue_Database/st_manor_guard_1.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_manor_guard_2](../04_Dialogue_Database/st_manor_guard_2.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_manor_guard_3](../04_Dialogue_Database/st_manor_guard_3.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_3.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_manor_guard_4](../04_Dialogue_Database/st_manor_guard_4.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_4.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_manor_guard_5](../04_Dialogue_Database/st_manor_guard_5.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_march_monk](../04_Dialogue_Database/st_march_monk.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/vartan_march__house_monk.md) | 3 | 7 | 0 | 0 | 구현 완료 |
| [st_obin_march](../04_Dialogue_Database/st_obin_march.md) | 오빈 | [오빈](../03_NPC_Database/vartan_march__obin.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_0](../04_Dialogue_Database/st_refugee_0.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_1](../04_Dialogue_Database/st_refugee_1.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_2](../04_Dialogue_Database/st_refugee_2.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_2.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_3](../04_Dialogue_Database/st_refugee_3.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_3.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_4](../04_Dialogue_Database/st_refugee_4.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_4.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_5](../04_Dialogue_Database/st_refugee_5.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_5.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_6](../04_Dialogue_Database/st_refugee_6.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_6.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) | 피난민 | [피난민](../03_NPC_Database/vartan_march__refugee_7.md) | 5 | 7 | 0 | 0 | 구현 완료 |
| [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_tithe_guard_b](../04_Dialogue_Database/st_tithe_guard_b.md) | 바르탄 병사 | [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [st_tithe_monk](../04_Dialogue_Database/st_tithe_monk.md) | 저녁의 집 수사 | [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md) | 2 | 3 | 0 | 0 | 구현 완료 |
| [tis_ida](../04_Dialogue_Database/tis_ida.md) | 과부 이다 | [과부 이다](../03_NPC_Database/ida.md) | 8 | 5 | 0 | 6 | 구현 완료 |
| [tithe_night](../04_Dialogue_Database/tithe_night.md) | 오드릭 바르탄 | [오드릭 바르탄](../03_NPC_Database/odric.md) | 18 | 32 | 6 | 5 | 구현 완료 |
| [torvan_bors](../04_Dialogue_Database/torvan_bors.md) | 보르스 데일 | [보르스 데일](../03_NPC_Database/bors.md) | 12 | 12 | 1 | 6 | 구현 완료 |

## 바르탄, 먹힌 뒤

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [leonic_mother_letter](../04_Dialogue_Database/leonic_mother_letter.md) | 레오닉 바르탄 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 5 | 6 | 0 | 1 | 구현 완료 |
| [vartan_steward](../04_Dialogue_Database/vartan_steward.md) | 집사 엠릭 | [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md) | 14 | 21 | 2 | 3 | 구현 완료 |

## (맵과 무관 — 휴식·캠프·코드)

| 대화 | 화자 | 인물 | 노드 | 선택지 | 판정 | 끝 | 상태 |
|---|---|---|---|---|---|---|---|
| [bond_bruna_1](../04_Dialogue_Database/bond_bruna_1.md) | 브루나 | [브루나 오스케](../03_NPC_Database/bruna.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_bruna_2](../04_Dialogue_Database/bond_bruna_2.md) | 브루나 | [브루나 오스케](../03_NPC_Database/bruna.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) | 브루나 | [브루나 오스케](../03_NPC_Database/bruna.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_iren_1](../04_Dialogue_Database/bond_iren_1.md) | 이렌 | [이렌 콜](../03_NPC_Database/iren.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) | 이렌 | [이렌 콜](../03_NPC_Database/iren.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) | 이렌 | [이렌 콜](../03_NPC_Database/iren.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_isern_1](../04_Dialogue_Database/bond_isern_1.md) | 이세른 | [이세른 몰라스](../03_NPC_Database/isern.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) | 이세른 | [이세른 몰라스](../03_NPC_Database/isern.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) | 이세른 | [이세른 몰라스](../03_NPC_Database/isern.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_leonic_1](../04_Dialogue_Database/bond_leonic_1.md) | 레오닉 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) | 레오닉 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) | 레오닉 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_orso_1](../04_Dialogue_Database/bond_orso_1.md) | 오르소 | [오르소 케인](../03_NPC_Database/orso.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_orso_2](../04_Dialogue_Database/bond_orso_2.md) | 오르소 | [오르소 케인](../03_NPC_Database/orso.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) | 오르소 | [오르소 케인](../03_NPC_Database/orso.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_sayra_1](../04_Dialogue_Database/bond_sayra_1.md) | 사이라 | [사이라 벨](../03_NPC_Database/sayra.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_sayra_2](../04_Dialogue_Database/bond_sayra_2.md) | 사이라 | [사이라 벨](../03_NPC_Database/sayra.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) | 사이라 | [사이라 벨](../03_NPC_Database/sayra.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_tis_1](../04_Dialogue_Database/bond_tis_1.md) | 티스 | [티스 마르로우](../03_NPC_Database/tis.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) | 티스 | [티스 마르로우](../03_NPC_Database/tis.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) | 티스 | [티스 마르로우](../03_NPC_Database/tis.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_torvan_1](../04_Dialogue_Database/bond_torvan_1.md) | 토르방 | [토르방 하르크](../03_NPC_Database/torvan.md) | 5 | 7 | 0 | 3 | 구현 완료 |
| [bond_torvan_2](../04_Dialogue_Database/bond_torvan_2.md) | 토르방 | [토르방 하르크](../03_NPC_Database/torvan.md) | 8 | 7 | 0 | 5 | 부분 구현 |
| [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) | 토르방 | [토르방 하르크](../03_NPC_Database/torvan.md) | 6 | 4 | 0 | 4 | 구현 완료 |
| [bond_two](../04_Dialogue_Database/bond_two.md) | 모닥불 | — | 11 | 19 | 0 | 9 | 구현 완료 |
| [camp_bruna_act1](../04_Dialogue_Database/camp_bruna_act1.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 12 | 17 | 0 | 4 | 구현 완료 |
| [camp_bruna_act2](../04_Dialogue_Database/camp_bruna_act2.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 12 | 16 | 0 | 3 | 구현 완료 |
| [camp_bruna_act3](../04_Dialogue_Database/camp_bruna_act3.md) | 브루나 오스케 | [브루나 오스케](../03_NPC_Database/bruna.md) | 8 | 10 | 0 | 3 | 구현 완료 |
| [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 9 | 12 | 0 | 3 | 구현 완료 |
| [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 10 | 14 | 0 | 3 | 구현 완료 |
| [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) | 이렌 콜 | [이렌 콜](../03_NPC_Database/iren.md) | 7 | 8 | 0 | 3 | 구현 완료 |
| [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 11 | 15 | 0 | 4 | 구현 완료 |
| [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 11 | 14 | 0 | 4 | 구현 완료 |
| [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) | 이세른 몰라스 | [이세른 몰라스](../03_NPC_Database/isern.md) | 7 | 8 | 0 | 3 | 구현 완료 |
| [camp_last_night](../04_Dialogue_Database/camp_last_night.md) | 마지막 야영 | — | 42 | 73 | 0 | 1 | 구현 완료 |
| [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md) | 레오닉 바르탄 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 12 | 16 | 1 | 3 | 구현 완료 |
| [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) | 레오닉 바르탄 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 10 | 14 | 0 | 3 | 구현 완료 |
| [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) | 레오닉 바르탄 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 7 | 8 | 0 | 3 | 구현 완료 |
| [camp_orso_act1](../04_Dialogue_Database/camp_orso_act1.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 10 | 14 | 0 | 3 | 구현 완료 |
| [camp_orso_act2](../04_Dialogue_Database/camp_orso_act2.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 10 | 14 | 0 | 3 | 구현 완료 |
| [camp_orso_act3](../04_Dialogue_Database/camp_orso_act3.md) | 오르소 케인 | [오르소 케인](../03_NPC_Database/orso.md) | 8 | 10 | 0 | 3 | 구현 완료 |
| [camp_party](../04_Dialogue_Database/camp_party.md) | 동료 | — | 16 | 0 | 0 | 16 | 구현 완료 |
| [camp_sayra_act1](../04_Dialogue_Database/camp_sayra_act1.md) | 사이라 벨 | [사이라 벨](../03_NPC_Database/sayra.md) | 12 | 16 | 1 | 3 | 구현 완료 |
| [camp_sayra_act2](../04_Dialogue_Database/camp_sayra_act2.md) | 사이라 벨 | [사이라 벨](../03_NPC_Database/sayra.md) | 11 | 16 | 0 | 3 | 구현 완료 |
| [camp_sayra_act3](../04_Dialogue_Database/camp_sayra_act3.md) | 사이라 벨 | [사이라 벨](../03_NPC_Database/sayra.md) | 12 | 14 | 0 | 5 | 구현 완료 |
| [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md) | 티스 마르로우 | [티스 마르로우](../03_NPC_Database/tis.md) | 12 | 18 | 0 | 3 | 구현 완료 |
| [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md) | 티스 마르로우 | [티스 마르로우](../03_NPC_Database/tis.md) | 12 | 15 | 1 | 4 | 구현 완료 |
| [camp_torvan_act1](../04_Dialogue_Database/camp_torvan_act1.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 14 | 19 | 1 | 5 | 구현 완료 |
| [camp_torvan_act2](../04_Dialogue_Database/camp_torvan_act2.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 13 | 17 | 1 | 4 | 구현 완료 |
| [clash_leonic_isern](../04_Dialogue_Database/clash_leonic_isern.md) | 레오닉과 이세른 | [레오닉 바르탄](../03_NPC_Database/leonic.md) | 11 | 10 | 3 | 8 | 구현 완료 |
| [clash_orso_iren](../04_Dialogue_Database/clash_orso_iren.md) | 오르소와 이렌 | [오르소 케인](../03_NPC_Database/orso.md) | 11 | 10 | 3 | 8 | 구현 완료 |
| [clash_sayra_bruna](../04_Dialogue_Database/clash_sayra_bruna.md) | 사이라와 브루나 | [사이라 벨](../03_NPC_Database/sayra.md) | 11 | 10 | 3 | 8 | 구현 완료 |
| [clash_torvan_tis](../04_Dialogue_Database/clash_torvan_tis.md) | 토르방과 티스 | [토르방 하르크](../03_NPC_Database/torvan.md) | 11 | 10 | 3 | 8 | 구현 완료 |
| [dream_garden_1](../04_Dialogue_Database/dream_garden_1.md) | 정원의 노인 | [베스페론](../03_NPC_Database/vesperon.md) | 8 | 12 | 0 | 2 | 구현 완료 |
| [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) | 정원의 노인 | [베스페론](../03_NPC_Database/vesperon.md) | 7 | 9 | 0 | 2 | 구현 완료 |
| [dream_garden_4](../04_Dialogue_Database/dream_garden_4.md) | 정원의 노인 | [베스페론](../03_NPC_Database/vesperon.md) | 6 | 7 | 0 | 2 | 구현 완료 |
| [eve_of_border](../04_Dialogue_Database/eve_of_border.md) | 경계 앞 마지막 밤 | — | 5 | 7 | 0 | 1 | 구현 완료 |
| [favor_bruna](../04_Dialogue_Database/favor_bruna.md) | 브루나 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_iren](../04_Dialogue_Database/favor_iren.md) | 이렌 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_isern](../04_Dialogue_Database/favor_isern.md) | 이세른 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_leonic](../04_Dialogue_Database/favor_leonic.md) | 레오닉 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_orso](../04_Dialogue_Database/favor_orso.md) | 오르소 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_sayra](../04_Dialogue_Database/favor_sayra.md) | 사이라 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_tis](../04_Dialogue_Database/favor_tis.md) | 티스 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [favor_torvan](../04_Dialogue_Database/favor_torvan.md) | 토르방 | — | 12 | 8 | 1 | 9 | 부분 구현 |
| [lamplighter_bill](../04_Dialogue_Database/lamplighter_bill.md) | 점등인 | [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) | 8 | 10 | 2 | 4 | 구현 완료 |
| [law_body](../04_Dialogue_Database/law_body.md) | 추궁하는 사람 | — | 7 | 14 | 3 | 0 | 구현 완료 |
| [law_confront](../04_Dialogue_Database/law_confront.md) | 추궁하는 사람 | [추궁하는 사람](../03_NPC_Database/_voices.md#voicelaw_confront) | 13 | 24 | 3 | 0 | 구현 완료 |
| [night_anchor](../04_Dialogue_Database/night_anchor.md) | 모닥불 | — | 10 | 17 | 0 | 1 | 구현 완료 |
| [night_border](../04_Dialogue_Database/night_border.md) | 모닥불 | — | 10 | 17 | 0 | 1 | 구현 완료 |
| [night_tithe](../04_Dialogue_Database/night_tithe.md) | 모닥불 | — | 10 | 17 | 0 | 1 | 구현 완료 |
| [night_well](../04_Dialogue_Database/night_well.md) | 잠결 | — | 3 | 2 | 0 | 2 | 구현 완료 |
| [pick_blackmail](../04_Dialogue_Database/pick_blackmail.md) | 손목을 잡은 사람 | [손목을 잡은 사람](../03_NPC_Database/_voices.md#voicepick_blackmail) | 4 | 6 | 1 | 0 | 구현 완료 |
| [pick_fear](../04_Dialogue_Database/pick_fear.md) | 손목을 잡은 사람 | [손목을 잡은 사람](../03_NPC_Database/_voices.md#voicepick_fear) | 4 | 6 | 0 | 0 | 구현 완료 |
| [pick_recruit](../04_Dialogue_Database/pick_recruit.md) | 손목을 잡은 사람 | [손목을 잡은 사람](../03_NPC_Database/_voices.md#voicepick_recruit) | 5 | 7 | 1 | 0 | 구현 완료 |
| [sq_box_night](../04_Dialogue_Database/sq_box_night.md) | 봉한 상자 | — | 4 | 3 | 0 | 3 | 구현 완료 |
| [tis_last_night](../04_Dialogue_Database/tis_last_night.md) | 티스 마르로우 | [티스 마르로우](../03_NPC_Database/tis.md) | 4 | 4 | 2 | 3 | 구현 완료 |
| [torvan_gate](../04_Dialogue_Database/torvan_gate.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 6 | 6 | 3 | 4 | 구현 완료 |
| [torvan_gate_day](../04_Dialogue_Database/torvan_gate_day.md) | 토르방 하르크 | [토르방 하르크](../03_NPC_Database/torvan.md) | 5 | 6 | 0 | 2 | 구현 완료 |
| [vm_camp_night](../04_Dialogue_Database/vm_camp_night.md) | 한밤 | — | 6 | 9 | 1 | 0 | 구현 완료 |
