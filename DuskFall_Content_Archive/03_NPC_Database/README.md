# 인물 데이터베이스

인물 325명(동료 8명 포함), 무리·이름 없는 인물 묶음 21개(47명), 사물·짐승·공용 화자 12개.

파일: [npcs.json](npcs.json) · [npcs.csv](npcs.csv) · [npc_lines.csv](npc_lines.csv) · [무리](_groups.md) · [사물·짐승·공용 화자](_voices.md)

성격과 설정은 데이터에 따로 적힌 곳이 없다. 그래서 대사 원문과 기획 문서 인용만 싣고, 해석은 쓰지 않았다.

## 동료

| 인물 | 세력 | 맵 | 대화 | 대사 노드 | 관련 퀘스트 | 적으로 나오나 | 상점 | 상태 |
|---|---|---|---|---|---|---|---|---|
| [토르방 하르크](../03_NPC_Database/torvan.md) | `hark` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 14 | 130 | [일곱째 관문](../05_Quest_Database/cq_torvan.md), [새벽 조각](../05_Quest_Database/sq_dawn_shard.md), [열셋](../05_Quest_Database/torvan_thirteen.md) | 중립 | — | 부분 구현 |
| [이세른 몰라스](../03_NPC_Database/isern.md) | — | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [언덕길](../02_World_and_Maps/ember_road.md), [옛 천문관](../02_World_and_Maps/old_observatory.md) | 10 | 78 | [부치지 못한 편지](../05_Quest_Database/cq_isern.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) | 중립 | — | 부분 구현 |
| [티스 마르로우](../03_NPC_Database/tis.md) | — | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 11 | 99 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md), [마지막 인사](../05_Quest_Database/cq_tis.md), [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 중립 | — | 부분 구현 |
| [브루나 오스케](../03_NPC_Database/bruna.md) | `olune_shrine`, `gn_chapel` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [해시계탑](../02_World_and_Maps/gnomon.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 11 | 92 | [여섯 사람의 이름](../05_Quest_Database/bruna_six.md), [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md), [잿개울의 치유사](../05_Quest_Database/mq_healer.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [사당의 무덤](../05_Quest_Database/shrine_graves.md) | 중립 | — | 부분 구현 |
| [사이라 벨](../03_NPC_Database/sayra.md) | `ashcloak`, `top_sayra` | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [언덕길](../02_World_and_Maps/ember_road.md), [해시계탑](../02_World_and_Maps/gnomon.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 11 | 102 | [놓은 손](../05_Quest_Database/cq_sayra.md), [재 망토](../05_Quest_Database/mq_ashcloak.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 적 | — | 부분 구현 |
| [이렌 콜](../03_NPC_Database/iren.md) | `top_iren`, `house`, `iren`, `vartan` | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [해시계탑](../02_World_and_Maps/gnomon.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 12 | 83 | [멈춘 숨](../05_Quest_Database/cq_iren.md) | 적 | — | 부분 구현 |
| [오르소 케인](../03_NPC_Database/orso.md) | — | [왕도 칼레단](../02_World_and_Maps/calledan.md), [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 11 | 86 | [입장료](../05_Quest_Database/cq_orso.md) | 중립 | — | 부분 구현 |
| [레오닉 바르탄](../03_NPC_Database/leonic.md) | — | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | 9 | 87 | [등불 값](../05_Quest_Database/cq_leonic.md), [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) | 중립 | — | 부분 구현 |

## 인물

| 인물 | 세력 | 맵 | 대화 | 대사 노드 | 관련 퀘스트 | 적으로 나오나 | 상점 | 상태 |
|---|---|---|---|---|---|---|---|---|
| [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [로완](../03_NPC_Database/amber_fields__rowan_mill.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [간장독 할머니](../03_NPC_Database/denna.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 23 | [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md), [우는 우물](../05_Quest_Database/sq_weeping_well.md) | 중립 | — | 부분 구현 |
| [할다](../03_NPC_Database/halda.md) | `refugees`, `calledan_folk` | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) | 3 | 17 | — | 중립 | 있음 | 구현 완료 |
| [치유사 오세](../03_NPC_Database/ose.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 5 | — | 중립 | 있음 | 구현 완료 |
| [과부 이다](../03_NPC_Database/ida.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 2 | 10 | [마지막 인사](../05_Quest_Database/cq_tis.md) | 중립 | — | 구현 완료 |
| [보르스 데일](../03_NPC_Database/bors.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [일곱째 관문](../02_World_and_Maps/seventh_gate.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 2 | 15 | [일곱째 관문](../05_Quest_Database/cq_torvan.md) | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/amber_fields__mill_refugee_0.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [이웃 마타](../03_NPC_Database/per_neighbor.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [오렐 수사](../03_NPC_Database/orel.md) | `house`, `calledan_folk` | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 4 | 33 | [반해 낙인](../05_Quest_Database/mq_halfsun.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) | 중립 | 있음 | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_0.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 단장 마로크](../03_NPC_Database/marok.md) | `ashcloak`, `ashcloak_square` | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) | 2 | 22 | [놓은 손](../05_Quest_Database/cq_sayra.md), [재 망토](../05_Quest_Database/mq_ashcloak.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_0.md) | `ashcloak` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_1.md) | `ashcloak` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_2.md) | `ashcloak` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_3.md) | `ashcloak` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md) | `ashcloak_hunt` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | `ashcloak_hunt` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md) | `ashcloak_allies` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [로웨나 마르로우](../03_NPC_Database/rowena.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 13 | [마지막 인사](../05_Quest_Database/cq_tis.md) | 중립 | — | 구현 완료 |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_0.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_1.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_2.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_3.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_4.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_5.md) | `house` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [수금 수사 페넬](../03_NPC_Database/fenel.md) | `house_debt` | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md), [하루장터](../02_World_and_Maps/lent_market.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 4 | 28 | [입장료](../05_Quest_Database/cq_orso.md), [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md) | `house_debt` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md) | `house_debt` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [페란](../03_NPC_Database/feran.md) | `amber_folk` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 8 | [입장료](../05_Quest_Database/cq_orso.md) | 중립 | — | 구현 완료 |
| [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md) | `house_revenge` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md) | `ashcloak_hunt` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [황혼 사냥개](../03_NPC_Database/rr_hound_0.md) | `dusk_pack` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md) | `dusk_pack` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [치유사 유니](../03_NPC_Database/nh_yuni.md) | `mill`, `eaves`, `noon_kept` | [호박 평원](../02_World_and_Maps/amber_fields.md), [한낮 수도원](../02_World_and_Maps/noonhold.md) | 2 | 12 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | 있음 | 구현 완료 |
| [미오의 어머니](../03_NPC_Database/mio_mother.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 2 | 17 | [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | 중립 | — | 구현 완료 |
| [미오](../03_NPC_Database/mio.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 7 | — | 중립 | — | 구현 완료 |
| [대장장이 욘](../03_NPC_Database/amber_fields__gd_jon.md) | `gate_out` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [루오](../03_NPC_Database/amber_fields__gd_ruo.md) | `gate_out` | [호박 평원](../02_World_and_Maps/amber_fields.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [왕비의 석상](../03_NPC_Database/keeper_lisea.md) | `garden_keepers` | [호박 정원](../02_World_and_Maps/amber_garden.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [첫째의 석상](../03_NPC_Database/keeper_first.md) | `garden_keepers` | [호박 정원](../02_World_and_Maps/amber_garden.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [둘째의 석상](../03_NPC_Database/keeper_second.md) | `garden_keepers` | [호박 정원](../02_World_and_Maps/amber_garden.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [셋째의 석상](../03_NPC_Database/keeper_third.md) | `garden_keepers` | [호박 정원](../02_World_and_Maps/amber_garden.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [손자의 석상](../03_NPC_Database/keeper_grandson.md) | `garden_keepers` | [호박 정원](../02_World_and_Maps/amber_garden.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [스승의 석상](../03_NPC_Database/keeper_teacher.md) | `garden_keepers` | [호박 정원](../02_World_and_Maps/amber_garden.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md) | `magpie` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 6 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md) | 중립 | — | 구현 완료 |
| [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md) | `goblin_child` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 16 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md) | 중립 | — | 구현 완료 |
| [맨발의 농부](../03_NPC_Database/felik.md) | `farmer` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 17 | [왼짝 장화](../05_Quest_Database/sq_left_boot.md) | 중립 | — | 구현 완료 |
| [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md) | `red_door` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 6 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 중립 | — | 구현 완료 |
| [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md) | `red_door` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 4 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 중립 | — | 구현 완료 |
| [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md) | `red_door` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 4 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 중립 | — | 구현 완료 |
| [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) | `red_door` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 11 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 중립 | — | 구현 완료 |
| [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md) | `red_door` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 9 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 중립 | — | 구현 완료 |
| [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) | `road_goblins`, `greyears` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 3 | 28 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md), [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md), [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md), [어미버섯](../05_Quest_Database/sq_mother_cap.md) | 적 | — | 구현 완료 |
| [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) | — | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 7 | [반해 낙인](../05_Quest_Database/mq_halfsun.md), [잿개울의 치유사](../05_Quest_Database/mq_healer.md), [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) | 중립 | — | 구현 완료 |
| [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md) | `settled_goblins` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_b.md) | `settled_goblins` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md) | `settled_goblins` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md) | `toll_bandits` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 10 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | 적 | — | 구현 완료 |
| [이야기꾼 니브](../03_NPC_Database/hollow_boss.md) | `hollow_goblins` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 15 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | 적 | — | 구현 완료 |
| [두목 하르트 벤](../03_NPC_Database/tower_captain.md) | `tower_bandits` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 10 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | 적 | — | 구현 완료 |
| [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md) | `vartan` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 5 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | 중립 | — | 구현 완료 |
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | `last_march` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 2 | 6 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md) | `ashcloak_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md) | `ashcloak_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md) | `ashcloak_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [원장 세레이](../03_NPC_Database/serei.md) | `house_square`, `square_foes`, `house` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 4 | 35 | [반해 낙인](../05_Quest_Database/mq_halfsun.md), [저녁의 집](../05_Quest_Database/mq_house_of_evening.md), [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) | 적 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md) | `house_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md) | `house_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [천문원장 오스렐](../03_NPC_Database/osrel.md) | `mage_square`, `ob_calc` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [옛 천문관](../02_World_and_Maps/old_observatory.md) | 2 | 5 | — | 적 | — | 구현 완료 |
| [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_0.md) | `mage_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_1.md) | `mage_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) | `mage_calm` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 1 | — | 중립 | — | 구현 완료 |
| [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) | `gate_lamp` | [호박 평원](../02_World_and_Maps/amber_fields.md), [왕도 칼레단](../02_World_and_Maps/calledan.md) | 3 | 40 | [등불 값](../05_Quest_Database/cq_leonic.md), [해시계탑](../05_Quest_Database/mq_gnomon.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) | 중립 | — | 구현 완료 |
| [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md) | `gate_lamp` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) | `gate_lamp` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [오드릭 바르탄](../03_NPC_Database/odric.md) | `vartan_gate`, `vartan` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 2 | 35 | [등불 값](../05_Quest_Database/cq_leonic.md), [점 찍힌 이름](../05_Quest_Database/leonic_roll.md), [경계를 넘어](../05_Quest_Database/mq_crossing.md), [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md), [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md), [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md) | `house_gate` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md) | `house_gate` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) | `ashcloak_ally` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 1 | — | 중립 | — | 구현 완료 |
| [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [다리야](../03_NPC_Database/dariya.md) | `lm_debtors`, `lm_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [하루장터](../02_World_and_Maps/lent_market.md) | 3 | 20 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) | 중립 | — | 구현 완료 |
| [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) | `lm_debtors` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 6 | — | 중립 | — | 구현 완료 |
| [재망토 하벨](../03_NPC_Database/lg_havel.md) | `lg_faces`, `lg_prisoners`, `lg_freed_fighter` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 7 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 중립 | — | 구현 완료 |
| [노래꾼 시에나](../03_NPC_Database/lg_siena.md) | `lg_faces`, `lg_prisoners` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 7 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 중립 | — | 구현 완료 |
| [심부름꾼 미로](../03_NPC_Database/lg_miro.md) | `lg_faces`, `lg_prisoners` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 8 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 중립 | — | 구현 완료 |
| [서기 도르나](../03_NPC_Database/lg_dorna.md) | `lg_faces`, `lg_prisoners` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 8 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md), [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | 중립 | — | 구현 완료 |
| [등지기 베라](../03_NPC_Database/lg_vera.md) | `lg_faces`, `lg_prisoners` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 8 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 중립 | — | 구현 완료 |
| [빵장수 파벨](../03_NPC_Database/lg_pavel.md) | `lg_faces`, `lg_prisoners` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 13 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 중립 | — | 구현 완료 |
| [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | `lg_faces`, `lg_judge` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 3 | 20 | [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md), [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | 중립 | — | 구현 완료 |
| [루카](../03_NPC_Database/fence_ruka.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 8 | — | 중립 | 있음 | 구현 완료 |
| [베 짜는 레나](../03_NPC_Database/renna.md) | `folk`, `stilts` | [왕도 칼레단](../02_World_and_Maps/calledan.md), [종골](../02_World_and_Maps/drowned_bells.md) | 2 | 10 | [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) | 중립 | 있음 | 구현 완료 |
| [젊은 수사](../03_NPC_Database/calledan__house_asks.md) | `house_square` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [미라](../03_NPC_Database/calledan__gd_mira.md) | `gate_out` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [오스크의 손녀](../03_NPC_Database/calledan__gd_osk.md) | `gate_out` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [테오](../03_NPC_Database/calledan__gd_teo.md) | `gate_out` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [눈먼 셀마](../03_NPC_Database/selma.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 14 | [마지막 손님](../05_Quest_Database/sq_last_cup.md) | 중립 | — | 구현 완료 |
| [하슬로](../03_NPC_Database/calledan__lc_haslow.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 12 | [마지막 손님](../05_Quest_Database/sq_last_cup.md) | 중립 | — | 구현 완료 |
| [페렌](../03_NPC_Database/calledan__lc_feren.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 15 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md), [마지막 손님](../05_Quest_Database/sq_last_cup.md) | 중립 | — | 구현 완료 |
| [코빈](../03_NPC_Database/calledan__lc_corbin.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 11 | [마지막 손님](../05_Quest_Database/sq_last_cup.md) | 중립 | — | 구현 완료 |
| [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 8 | [마지막 손님](../05_Quest_Database/sq_last_cup.md) | 중립 | — | 구현 완료 |
| [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 6 | — | 중립 | 있음 | 구현 완료 |
| [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) | `calledan_folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [테반 루크](../03_NPC_Database/teven.md) | — | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 4 | [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) | 중립 | — | 구현 완료 |
| [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md) | `folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md) | `folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [돌아온 아들 하인](../03_NPC_Database/calledan__ch_returned_son.md) | `folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [문 닫아 주는 앤](../03_NPC_Database/calledan__ch_porter.md) | `folk` | [왕도 칼레단](../02_World_and_Maps/calledan.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [리네](../03_NPC_Database/rine_child.md) | — | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md) | — | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | 1 | 5 | — | 중립 | 있음 | 구현 완료 |
| [숯막 주인 마고](../03_NPC_Database/cw_mago.md) | `cw_burners` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 21 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 중립 | — | 구현 완료 |
| [숯쟁이 벤노](../03_NPC_Database/charcoal_wood__benno.md) | `cw_burners` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 7 | — | 중립 | — | 구현 완료 |
| [마고의 남편 루드](../03_NPC_Database/rud.md) | `cw_burners` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 8 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 중립 | — | 구현 완료 |
| [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md) | `cw_burners` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 6 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 중립 | — | 구현 완료 |
| [토비](../03_NPC_Database/charcoal_wood__tobi_home.md) | `cw_burners` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 6 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 중립 | — | 구현 완료 |
| [카락 검은손](../03_NPC_Database/cw_captain.md) | `cw_band`, `ff_kids` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md), [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 2 | 19 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 중립 | — | 구현 완료 |
| [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md) | `cw_band` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 9 | — | 중립 | — | 구현 완료 |
| [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md) | `cw_band` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md) | `cw_band` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md) | `cw_band` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md) | `cw_band` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 7 | — | 중립 | — | 구현 완료 |
| [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md) | `cw_ogre` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md) | `cw_burners` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md) | `cw_band` | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 1 | 4 | [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 중립 | — | 구현 완료 |
| [종지기 그렌](../03_NPC_Database/gren.md) | `stilts` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 12 | [조용한 종](../05_Quest_Database/sq_quiet_bells.md) | 중립 | — | 구현 완료 |
| [촌장 오다 벨름](../03_NPC_Database/oda_belm.md) | `stilts` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 13 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md), [건져 올린 몫](../05_Quest_Database/sq_salvage.md), [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) | 중립 | — | 구현 완료 |
| [뱃사공 핌](../03_NPC_Database/pim.md) | `stilts`, `lm_folk` | [종골](../02_World_and_Maps/drowned_bells.md), [하루장터](../02_World_and_Maps/lent_market.md) | 4 | 19 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md), [건져 올린 몫](../05_Quest_Database/sq_salvage.md), [모래의 출처](../05_Quest_Database/sq_sand_source.md) | 중립 | 있음 | 구현 완료 |
| [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md) | `stilts` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 4 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md) | 중립 | — | 구현 완료 |
| [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md) | `stilts` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 4 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md) | 중립 | — | 구현 완료 |
| [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) | `salvagers` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 14 | [건져 올린 몫](../05_Quest_Database/sq_salvage.md) | 중립 | — | 구현 완료 |
| [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) | `salvagers` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md) | `db_pit` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 6 | [물 밑의 종](../05_Quest_Database/sq_bell_below.md) | 적 | — | 구현 완료 |
| [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md) | `folk` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [진흙 파는 토비](../03_NPC_Database/drowned_bells__db_mud_digger.md) | `folk` | [종골](../02_World_and_Maps/drowned_bells.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [다친 전령](../03_NPC_Database/ember_road__rund.md) | `courier` | [언덕길](../02_World_and_Maps/ember_road.md) | 1 | 12 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | 중립 | — | 구현 완료 |
| [숯쟁이 도반](../03_NPC_Database/ember_road__kiln_man.md) | `kiln` | [언덕길](../02_World_and_Maps/ember_road.md) | 1 | 10 | — | 중립 | — | 구현 완료 |
| [숯쟁이 메라](../03_NPC_Database/ember_road__kiln_wife.md) | `kiln` | [언덕길](../02_World_and_Maps/ember_road.md) | 1 | 10 | — | 중립 | — | 구현 완료 |
| [나루터의 엘케](../03_NPC_Database/ff_elke.md) | `ff_landing` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 19 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | 중립 | — | 구현 완료 |
| [뱃사공 요스트](../03_NPC_Database/ff_jost.md) | `ff_landing` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md) | `ff_giants` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 17 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | 중립 | — | 부분 구현 |
| [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md) | `ff_giants` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 6 | — | 중립 | — | 구현 완료 |
| [흰 이빨 이스킬](../03_NPC_Database/iskil.md) | `ff_dragon` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 17 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) | 중립 | — | 구현 완료 |
| [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md) | `ff_kids` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 9 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) | 중립 | — | 구현 완료 |
| [모그](../03_NPC_Database/frozen_ford__mog_tent.md) | `ff_kids` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 9 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) | 중립 | — | 구현 완료 |
| [보모 할멈 뭅](../03_NPC_Database/ff_mup.md) | `ff_kids` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 1 | 14 | [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md), [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | 중립 | — | 구현 완료 |
| [레모라즈](../03_NPC_Database/ff_worm.md) | `ff_worm` | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 0 | 0 | [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | 적 | — | 구현 완료 |
| [측량사 위다](../03_NPC_Database/gs_wida.md) | `gs_folk` | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 1 | 16 | [마지막 단](../05_Quest_Database/sq_last_step.md), [다수결](../05_Quest_Database/sq_three_mouths.md) | 중립 | — | 구현 완료 |
| [보룬](../03_NPC_Database/gs_borun.md) | `gs_giants` | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 1 | 32 | [마지막 단](../05_Quest_Database/sq_last_step.md) | 중립 | — | 구현 완료 |
| [베스나](../03_NPC_Database/gs_vesna.md) | `gs_giants` | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 1 | 17 | [마지막 단](../05_Quest_Database/sq_last_step.md) | 중립 | — | 구현 완료 |
| [하나 더](../03_NPC_Database/gs_golem.md) | `gs_giants` | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 1 | 11 | [마지막 단](../05_Quest_Database/sq_last_step.md) | 중립 | — | 구현 완료 |
| [세 입](../03_NPC_Database/gs_three.md) | `gs_nest` | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 1 | 16 | [마지막 단](../05_Quest_Database/sq_last_step.md), [다수결](../05_Quest_Database/sq_three_mouths.md) | 중립 | — | 부분 구현 |
| [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md) | `gn_chapel` | [해시계탑](../02_World_and_Maps/gnomon.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md) | `gn_chapel` | [해시계탑](../02_World_and_Maps/gnomon.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md) | `gn_chapel` | [해시계탑](../02_World_and_Maps/gnomon.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [마렌](../03_NPC_Database/maren.md) | — | [해시계탑](../02_World_and_Maps/gnomon.md) | 1 | 8 | [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | 중립 | — | 구현 완료 |
| [베스페론](../03_NPC_Database/vesperon.md) | `gn_top` | [호박 정원](../02_World_and_Maps/amber_garden.md), [해시계탑](../02_World_and_Maps/gnomon.md) | 6 | 59 | [멈춘 숨](../05_Quest_Database/cq_iren.md), [부치지 못한 편지](../05_Quest_Database/cq_isern.md), [정원의 노인](../05_Quest_Database/mq_dream_garden.md), [해시계탑](../05_Quest_Database/mq_gnomon.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 중립 | — | 구현 완료 |
| [잠든 채 걷는 핍](../03_NPC_Database/pib.md) | `greyears` | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 2 | 10 | [어미버섯](../05_Quest_Database/sq_mother_cap.md) | 중립 | — | 구현 완료 |
| [어미버섯](../03_NPC_Database/mother_cap.md) | `gw_mother` | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 1 | 9 | [어미버섯](../05_Quest_Database/sq_mother_cap.md) | 적 | — | 구현 완료 |
| [우편지기 도린](../03_NPC_Database/hp_dorrin.md) | `hp_folk` | [고갯길](../02_World_and_Maps/high_pass.md) | 1 | 13 | [늦은 편지](../05_Quest_Database/sq_late_mail.md) | 중립 | — | 구현 완료 |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_1.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_0.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_1.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_0.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_1.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_2.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_3.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_2.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [정원지기 수사](../03_NPC_Database/house_of_evening__gardener.md) | `house_lay` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [부엌 수사](../03_NPC_Database/house_of_evening__cook.md) | `house_lay` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 6 | — | 중립 | — | 구현 완료 |
| [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md) | `house_lay` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md) | `house_lay` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 9 | — | 중립 | — | 구현 완료 |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_0.md) | `pilgrims` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_1.md) | `pilgrims` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md) | `pilgrims` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md) | `pilgrims` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_4.md) | `pilgrims` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_5.md) | `pilgrims` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_0.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md) | `house` | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [그릇 장수 밀라](../03_NPC_Database/mila.md) | `lm_small` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 16 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [후추](../03_NPC_Database/lent_market__cat_pepper.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 10 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [할멈](../03_NPC_Database/lent_market__cat_granny.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [잠꾸러기](../03_NPC_Database/lent_market__cat_dozy.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [세모](../03_NPC_Database/lent_market__cat_patch.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [반장갑](../03_NPC_Database/lent_market__cat_mittens.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [버터](../03_NPC_Database/lent_market__cat_butter.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [까망이](../03_NPC_Database/lent_market__cat_soot.md) | `lm_cats` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 중립 | — | 구현 완료 |
| [펠릭](../03_NPC_Database/lent_market__felik_market.md) | `farmer` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [콩이](../03_NPC_Database/lent_market__bean_market.md) | `red_door` | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 6 | [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 중립 | — | 구현 완료 |
| [위니](../03_NPC_Database/lent_market__winny_market.md) | `red_door` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [마리엘](../03_NPC_Database/lent_market__mariel_market.md) | `red_door` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [돌 놓는 페코](../03_NPC_Database/lent_market__peco.md) | `lm_small` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [감독 바스코](../03_NPC_Database/lent_market__vasco.md) | `lm_guild` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 12 | [받지 못한 품삯](../05_Quest_Database/sq_wages.md) | 중립 | — | 구현 완료 |
| [느린 일꾼](../03_NPC_Database/duncan.md) | `lm_small` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 11 | [받지 못한 품삯](../05_Quest_Database/sq_wages.md) | 중립 | — | 구현 완료 |
| [오데트](../03_NPC_Database/lent_market__odette.md) | `lm_small` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 20 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | 중립 | — | 구현 완료 |
| [저울지기 벨로](../03_NPC_Database/vello.md) | `lm_guild` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 9 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md), [시간 금고](../05_Quest_Database/sq_vault.md) | 중립 | 있음 | 구현 완료 |
| [조합장 살로메 바인](../03_NPC_Database/salome.md) | `lm_guild` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 18 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md), [모래의 출처](../05_Quest_Database/sq_sand_source.md), [시간 금고](../05_Quest_Database/sq_vault.md) | 중립 | — | 구현 완료 |
| [유스](../03_NPC_Database/yus.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [여인숙 주인 오르벤](../03_NPC_Database/orven.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) | 중립 | — | 구현 완료 |
| [거간꾼 트릭](../03_NPC_Database/trick.md) | `lm_trick` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 14 | [시간 금고](../05_Quest_Database/sq_vault.md) | 중립 | — | 구현 완료 |
| [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md) | `lm_trick` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 1 | — | 중립 | — | 구현 완료 |
| [체질꾼 베른](../03_NPC_Database/bern_sifter.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 10 | [모래의 출처](../05_Quest_Database/sq_sand_source.md) | 중립 | — | 구현 완료 |
| [투기장 주인 베르게](../03_NPC_Database/berge.md) | `lm_pit` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 12 | [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) | 중립 | — | 구현 완료 |
| [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [짐꾼](../03_NPC_Database/lent_market__folk_2.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md) | `lm_guild` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | 중립 | 있음 | 구현 완료 |
| [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 1 | — | 중립 | 있음 | 구현 완료 |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md) | `lm_guild` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) | `lm_hall_guard` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md) | `lm_hall_guard` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) | `lm_debtors` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [우편꾼 델](../03_NPC_Database/lent_market__gd_dell.md) | `gate_out` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [산파 넬라](../03_NPC_Database/lent_market__gd_nella.md) | `gate_out` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 4 | — | 중립 | — | 구현 완료 |
| [하를](../03_NPC_Database/lent_market__sd_harl.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 8 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) | 중립 | — | 구현 완료 |
| [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 3 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) | 중립 | — | 구현 완료 |
| [보미](../03_NPC_Database/lent_market__sd_bomi.md) | `lm_folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 7 | [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) | 중립 | — | 구현 완료 |
| [저울추 깎는 놀](../03_NPC_Database/lent_market__lm_weigher.md) | `folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md) | `folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [늙은 시계공 하르](../03_NPC_Database/lent_market__lm_clockmaker.md) | `folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md) | `folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md) | `folk` | [하루장터](../02_World_and_Maps/lent_market.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [형리 타울](../03_NPC_Database/lg_taul.md) | `lg_taul`, `lg_pursuit` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 2 | 11 | [마지막 형](../05_Quest_Database/sq_last_sentence.md) | 적 | — | 구현 완료 |
| [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md) | `lg_yard` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md) | `lg_yard` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) | `lg_block` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md) | `lg_block` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) | `lg_upper` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [간수장 바스크](../03_NPC_Database/lg_bask.md) | `lg_upper`, `lg_pursuit` | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 1 | 11 | [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | 적 | — | 구현 완료 |
| [형 카드룬](../03_NPC_Database/ma_fire_a.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [아우 카드렉](../03_NPC_Database/ma_fire_b.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | — | 적 | — | 구현 완료 |
| [긴 겨울](../03_NPC_Database/ma_white.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 구현 완료 |
| [늪의 어머니](../03_NPC_Database/ma_black.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 구현 완료 |
| [거짓말하는 숲](../03_NPC_Database/ma_green.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 구현 완료 |
| [모래 위의 천둥](../03_NPC_Database/ma_blue.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 확인 필요 |
| [성을 먹은 불](../03_NPC_Database/ma_red.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 확인 필요 |
| [재의 왕자](../03_NPC_Database/ma_balor.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 확인 필요 |
| [계약을 쓴 자](../03_NPC_Database/ma_pit.md) | `ma_memory` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 0 | 0 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 적 | — | 확인 필요 |
| [기록관 에벤](../03_NPC_Database/ma_eben.md) | `ma_book` | [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 1 | 29 | [왕이 이긴 싸움들](../05_Quest_Database/sq_kings_victories.md) | 중립 | — | 부분 구현 |
| [사서](../03_NPC_Database/nl_golem.md) | `nl_library` | [이름의 서고](../02_World_and_Maps/name_library.md) | 1 | 14 | [이름 대부계](../05_Quest_Database/sq_name_loans.md) | 중립 | — | 구현 완료 |
| [채권관 벨리크](../03_NPC_Database/nl_belic.md) | `nl_debt` | [이름의 서고](../02_World_and_Maps/name_library.md) | 1 | 17 | [이름 대부계](../05_Quest_Database/sq_name_loans.md) | 중립 | — | 구현 완료 |
| [감사관 시세라](../03_NPC_Database/nl_sissera.md) | `nl_audit` | [이름의 서고](../02_World_and_Maps/name_library.md) | 1 | 12 | [이름 대부계](../05_Quest_Database/sq_name_loans.md) | 중립 | — | 구현 완료 |
| [이름 없는 여자](../03_NPC_Database/nl_marthe.md) | `nl_folk` | [이름의 서고](../02_World_and_Maps/name_library.md) | 1 | 11 | [이름 대부계](../05_Quest_Database/sq_name_loans.md) | 중립 | — | 구현 완료 |
| [이름 없는 남자](../03_NPC_Database/nl_cornel.md) | `nl_folk` | [이름의 서고](../02_World_and_Maps/name_library.md) | 1 | 13 | [빈 이름표](../05_Quest_Database/sq_two_blanks.md) | 중립 | — | 구현 완료 |
| [헤스타 하른](../03_NPC_Database/hesta_harn.md) | `eaves` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 14 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [사냥꾼 게르트](../03_NPC_Database/nh_gert.md) | `eaves` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 9 | [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) | 중립 | — | 구현 완료 |
| [처마지기 노나](../03_NPC_Database/nh_nona.md) | `eaves` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 8 | — | 중립 | 있음 | 구현 완료 |
| [욜 하른](../03_NPC_Database/yol_harn.md) | `eaves`, `noon_kept` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 6 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | `noon_kept` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 3 | 9 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md), [두 원장](../05_Quest_Database/sq_two_abbots.md) | 중립 | — | 구현 완료 |
| [문지기 수사 가브](../03_NPC_Database/gav.md) | `noon_gate` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md) | `noon_gate` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 7 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md) | `noon_gate` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 7 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md) | `noon_monks` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 7 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md) | `noon_monks` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 7 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [원장 하룬 벨](../03_NPC_Database/harun_vell.md) | `noon_abbot` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 11 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md), [두 원장](../05_Quest_Database/sq_two_abbots.md) | 중립 | — | 구현 완료 |
| [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md) | `noon_abbot` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md) | `noon_abbot` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md) | `noon_abbot` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) | `noon_monks` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 7 | [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 중립 | — | 구현 완료 |
| [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) | `nh_wyvern` | [한낮 수도원](../02_World_and_Maps/noonhold.md) | 1 | 4 | [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) | 적 | — | 구현 완료 |
| [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | `gate_village` | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 2 | 7 | — | 중립 | — | 구현 완료 |
| [카스 엘스](../03_NPC_Database/kas.md) | — | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 1 | 5 | [반해 낙인](../05_Quest_Database/mq_halfsun.md), [일곱 닻](../05_Quest_Database/mq_seven_anchors.md), [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) | 중립 | — | 구현 완료 |
| [별 줍는 노인](../03_NPC_Database/osk.md) | `wreck_folk` | [별배 무덤](../02_World_and_Maps/starwreck.md) | 1 | 17 | [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) | 중립 | — | 구현 완료 |
| [시계지기 유그](../03_NPC_Database/yug.md) | `folk` | [별배 무덤](../02_World_and_Maps/starwreck.md) | 1 | 9 | [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) | 중립 | — | 구현 완료 |
| [유리 줍는 마디](../03_NPC_Database/madi.md) | `folk` | [별배 무덤](../02_World_and_Maps/starwreck.md) | 1 | 6 | — | 중립 | 있음 | 구현 완료 |
| [항해사 아인](../03_NPC_Database/ain.md) | `folk` | [별배 무덤](../02_World_and_Maps/starwreck.md) | 2 | 15 | [마지막 항해사](../05_Quest_Database/sq_navigator.md) | 중립 | — | 구현 완료 |
| [선장 오르마](../03_NPC_Database/starwreck__echo_0.md) | `sw_crew` | [별배 무덤](../02_World_and_Maps/starwreck.md) | 1 | 7 | [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) | 적 | — | 구현 완료 |
| [별심장 파수](../03_NPC_Database/heart_warden.md) | `sw_heart` | [별배 무덤](../02_World_and_Maps/starwreck.md) | 1 | 4 | — | 적 | — | 구현 완료 |
| [거울 속의 나](../03_NPC_Database/sunless_trial__tl_reflection.md) | `tl_mirror` | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) | 1 | 10 | — | 중립 | — | 구현 완료 |
| [goblin_a](../03_NPC_Database/test_arena__goblin_a.md) | — | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 1 | 17 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md), [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) | 중립 | — | 사용되지 않음 |
| [졸린 간수](../03_NPC_Database/tithe_cells__gaoler.md) | `tc_gaol` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 7 | — | 중립 | — | 구현 완료 |
| [하다](../03_NPC_Database/tithe_cells__hada.md) | `tc_rebels` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 12 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 중립 | — | 부분 구현 |
| [오빈](../03_NPC_Database/tithe_cells__obin.md) | `tc_rebels` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 12 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 중립 | — | 부분 구현 |
| [젠트](../03_NPC_Database/tithe_cells__jent.md) | `tc_rebels` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 12 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 중립 | — | 부분 구현 |
| [오딜](../03_NPC_Database/tithe_cells__odile.md) | `tc_prisoners` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 8 | — | 중립 | — | 부분 구현 |
| [들보에 깔린 남자](../03_NPC_Database/tc_corin.md) | `tc_prisoners` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 6 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 중립 | — | 구현 완료 |
| [돌을 파내는 아이](../03_NPC_Database/tithe_cells__bessa.md) | `tc_prisoners` | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 6 | [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 중립 | — | 구현 완료 |
| [로완](../03_NPC_Database/vartan_march__rowan_boy.md) | `refugees` | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 11 | — | 중립 | — | 구현 완료 |
| [하다](../03_NPC_Database/vartan_march__hada.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 8 | — | 중립 | — | 구현 완료 |
| [오빈](../03_NPC_Database/vartan_march__obin.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [젠트](../03_NPC_Database/vartan_march__jent.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [넬](../03_NPC_Database/vartan_march__manor_nell.md) | `vartan_kitchen` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 9 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_0.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_1.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_2.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_3.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_4.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_5.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_6.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [피난민](../03_NPC_Database/vartan_march__refugee_7.md) | `refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 5 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/vartan_march__house_monk.md) | `house` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 3 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_0.md) | `vartan_manor` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_1.md) | `vartan_manor` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_2.md) | `vartan_manor` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_3.md) | `vartan_manor` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_4.md) | `vartan_manor` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md) | `vartan_manor` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md) | `greyears` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_1.md) | `greyears` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_2.md) | `greyears` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md) | `vartan` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md) | `vartan` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md) | `vartan` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md) | `bound_refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md) | `bound_refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md) | `bound_refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md) | `bound_refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md) | `bound_refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md) | `bound_refugees` | [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 1 | 2 | — | 중립 | — | 구현 완료 |
| [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md) | `vartan_after` | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | 1 | 14 | [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) | 중립 | — | 구현 완료 |
| [리네](../03_NPC_Database/rine.md) | — | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 0 | 0 | — | — | — | 구현 완료 |
| [올루네](../03_NPC_Database/olune.md) | — | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 1 | 11 | [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md), [반해 낙인](../05_Quest_Database/mq_halfsun.md) | — | — | 구현 완료 |

## 묶음

| 묶음 | 맵 | 수 | 대화 | 상태 |
|---|---|---|---|---|
| [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0) | 호박 평원 | 2 | — | 구현 완료 |
| [새참을 알리던 이](../03_NPC_Database/_groups.md#amber_fieldsfield_wraith_a_2) | 호박 평원 | 1 | — | 구현 완료 |
| [등불 끄던 이](../03_NPC_Database/_groups.md#amber_fieldslamp_shade_2) | 호박 평원 | 1 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3) | 호박 평원 | 2 | — | 구현 완료 |
| [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1) | 호박 평원 | 5 | — | 구현 완료 |
| [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) | 잿개울 골짜기 | 6 | — | 구현 완료 |
| [축제 종지기](../03_NPC_Database/_groups.md#calledanfest_wraith_2) | 왕도 칼레단 | 1 | — | 구현 완료 |
| [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0) | 왕도 칼레단 | 4 | — | 구현 완료 |
| [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0) | 왕도 칼레단 | 2 | — | 구현 완료 |
| [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0) | 왕도 칼레단 | 3 | — | 구현 완료 |
| [재가 되라고 말하던 이](../03_NPC_Database/_groups.md#noonholdgorge_ash_3) | 한낮 수도원 | 1 | — | 구현 완료 |
| [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0) | 올루네 사원 | 6 | — | 구현 완료 |
| [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumbelfry_priest_0) | 올루네 사원 | 3 | — | 구현 완료 |
| [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4) | 일곱째 관문 | 1 | — | 구현 완료 |
| [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_a) | 초소 지하 감방 | 1 | — | 구현 완료 |
| [달려온 수금꾼](../03_NPC_Database/_groups.md#tithe_cellschaser_a) | 초소 지하 감방 | 3 | — | 구현 완료 |
| [짐꾼](../03_NPC_Database/_groups.md#tithe_cellscarter) | 초소 지하 감방 | 1 | — | 구현 완료 |
| [수금꾼 조장](../03_NPC_Database/_groups.md#tithe_cellsforeman) | 초소 지하 감방 | 1 | — | 구현 완료 |
| [다락의 쇠뇌잡이](../03_NPC_Database/_groups.md#tithe_cellslookout) | 초소 지하 감방 | 1 | — | 구현 완료 |
| [수금꾼](../03_NPC_Database/_groups.md#tithe_cellscollector_b) | 초소 지하 감방 | 1 | — | 구현 완료 |
| [돌아오지 못한 말몰이](../03_NPC_Database/_groups.md#vartan_marchamber_wraith_2) | 바르탄 영지 | 1 | — | 구현 완료 |

## 사물·짐승·공용 화자

| 화자 | 대화 | 맵 |
|---|---|---|
| [굴의 어미](../03_NPC_Database/_voices.md#voicebeast_den_alpha) | [beast_den_alpha](../04_Dialogue_Database/beast_den_alpha.md) | 언덕길 |
| [귀가 찢긴 늑대](../03_NPC_Database/_voices.md#voicebeast_farm_wolves) | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md) | 잿개울 골짜기 |
| [알을 품은 거미](../03_NPC_Database/_voices.md#voicebeast_grove_spiders) | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md) | 잿개울 골짜기 |
| [죽은 마부](../03_NPC_Database/_voices.md#voicedead_caravan) | [dead_caravan](../04_Dialogue_Database/dead_caravan.md) | 잿개울 골짜기 |
| [엎어진 전령](../03_NPC_Database/_voices.md#voicedead_courier_talk) | [dead_courier_talk](../04_Dialogue_Database/dead_courier_talk.md) | 언덕길 |
| [여덟 사람의 뼈](../03_NPC_Database/_voices.md#voicedead_gaol_eight) | [dead_gaol_eight](../04_Dialogue_Database/dead_gaol_eight.md) | 빛 없는 옥 |
| [거미줄에 싸인 덫꾼](../03_NPC_Database/_voices.md#voicedead_trapper) | [dead_trapper](../04_Dialogue_Database/dead_trapper.md) | 잿개울 골짜기 |
| [젖은 종지기](../03_NPC_Database/_voices.md#voicedead_wet_walker) | [dead_wet_walker](../04_Dialogue_Database/dead_wet_walker.md) | 종골 |
| [추궁하는 사람](../03_NPC_Database/_voices.md#voicelaw_confront) | [law_confront](../04_Dialogue_Database/law_confront.md) | — |
| [손목을 잡은 사람](../03_NPC_Database/_voices.md#voicepick_blackmail) | [pick_blackmail](../04_Dialogue_Database/pick_blackmail.md) | — |
| [손목을 잡은 사람](../03_NPC_Database/_voices.md#voicepick_fear) | [pick_fear](../04_Dialogue_Database/pick_fear.md) | — |
| [손목을 잡은 사람](../03_NPC_Database/_voices.md#voicepick_recruit) | [pick_recruit](../04_Dialogue_Database/pick_recruit.md) | — |
