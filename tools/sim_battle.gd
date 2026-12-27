extends SceneTree
## 밸런스 점검 시뮬레이션(/balance-check). 같은 조우를 시드만 바꿔 여러 번 돌린다.
## 실행: godot --headless --path . -s res://tools/sim_battle.gd -- --encounter=example_1 --runs=200
##   --swap=<클래스>: 기준 파티에서 같은 역할(ai_role: melee 전사·ranged 로그·caster 위저드·healer 클레릭)의 한 명을 그 클래스 추천 빌드로 바꾼다.
##   --classes: 모든 클래스를 하나씩 바꿔 넣어 표로(승률·바꿔 넣은 캐릭터의 피해·쓰러짐).
##   --brand=<힘,…>: 첫 사람에게 낙인의 힘(held_breath,evening_walk,amber_gaze 또는 clear_eyes).
##   --gear: 레벨에 맞는 마법 물품을 끼운다(5~: 무기·갑옷·방패 +1, 11~: 보호의 망토, 13~: 무기 +2, 15~: 갑옷·방패 +2 — SRD 등급 기준 1차 가정).
## 파티·적 모두 단순 AI(scripts/ai/simple_ai.gd). 조우 난이도는 SRD 5.2.1 XP Budget per Character.

## level = 통주행(tools/sim_story.gd — 다 돌아본 파티)에서 그 싸움에 실제로 들어선 레벨(2026-12-24 — 전에는 문서의 짐작이라 1~4 높았다)
const ENCOUNTERS := {
	"example_1": {"note": "룰북 9단계 예시 전투 1(1레벨, 고블린 전사 4)", "level": 1, "map": "test_arena",
		"foes": [["goblin_warrior", "goblin_a"], ["goblin_warrior", "goblin_b"], ["goblin_warrior", "goblin_c"], ["goblin_warrior", "goblin_d"]]},
	"example_2": {"note": "룰북 9단계 예시 전투 2(3레벨, 고블린 두목 + 고블린 전사 3)", "level": 3, "map": "test_arena",
		"foes": [["goblin_boss", "goblin_a"], ["goblin_warrior", "goblin_b"], ["goblin_warrior", "goblin_c"], ["goblin_warrior", "goblin_d"]]},
	"example_3": {"note": "룰북 9단계 예시 전투 3(5레벨, 오우거 2 + 고블린 전사 4)", "level": 5, "map": "test_arena",
		"foes": [["ogre", "goblin_a"], ["ogre", "goblin_c"], ["goblin_warrior", "goblin_b"], ["goblin_warrior", "goblin_d"],
			["goblin_warrior", "x:9,9"], ["goblin_warrior", "x:13,6"]]},
	"cult_l3": {"note": "주문 쓰는 몬스터 시험(3레벨, 사제 + 광신도 지도자 + 사제 시종 + 광신도 — 2026-12-05)", "level": 3, "map": "test_arena",
		"foes": [["priest", "goblin_a"], ["cultist_fanatic", "goblin_c"], ["priest_acolyte", "goblin_b"], ["cultist", "goblin_d"]]},
	"tier1_l7": {"note": "1구간 시험(7레벨, 와이번 + 키메라)", "level": 7, "map": "test_arena",
		"foes": [["wyvern", "goblin_a"], ["chimera", "goblin_c"]]},
	"tier1_l10": {"note": "1구간 시험(10레벨, 젊은 적룡 + 바위 거인)", "level": 10, "map": "test_arena",
		"foes": [["young_red_dragon", "goblin_a"], ["stone_giant", "goblin_c"]]},
	"tier2_l13": {"note": "2구간 시험(13레벨, 뿔 악마 + 레모라즈)", "level": 13, "map": "test_arena",
		"foes": [["horned_devil", "goblin_a"], ["remorhaz", "goblin_c"]]},
	"tier2_l15": {"note": "2구간 시험(15레벨, 성룡 녹룡 + 얼음 악마)", "level": 15, "map": "test_arena",
		"foes": [["adult_green_dragon", "goblin_a"], ["ice_devil", "goblin_c"]]},
	"tier3_l17": {"note": "3구간 시험(17레벨, 성룡 청룡 + 강철 골렘)", "level": 17, "map": "test_arena",
		"foes": [["adult_blue_dragon", "goblin_a"], ["iron_golem", "goblin_c"]]},
	"tier3_l20": {"note": "3구간 시험(20레벨, 구덩이 악마 + 발로르)", "level": 20, "map": "test_arena",
		"foes": [["pit_fiend", "goblin_a"], ["balor", "goblin_c"]]},
	"av_shrine": {"note": "잿개울 골짜기 ⑥ 길가 사당(2레벨, 좀비 4·해골 2 — 브루나와 함께)", "level": 2, "map": "ashbrook_vale", "zone": "shrine",
		"party_at": [[65, 112], [66, 113], [66, 111], [65, 114]],
		"foes": [["zombie", "shrine_dead_a"], ["skeleton", "shrine_dead_b"], ["zombie", "shrine_dead_c"], ["zombie", "shrine_dead_d"], ["skeleton", "shrine_dead_e"], ["zombie", "shrine_dead_f"]]},
	"av_farm": {"note": "잿개울 골짜기 ① 불탄 농가(1레벨, 늑대 2)", "level": 2, "map": "ashbrook_vale", "zone": "farm",
		"party_at": [[50, 104], [51, 105], [50, 106], [52, 103]],
		"foes": [["wolf", "farm_wolf_a"], ["wolf", "farm_wolf_c"]]},
	"av_toll": {"note": "잿개울 골짜기 ② 다리 통행소(1레벨, 산적 2 + 순찰 — 대화 실패)", "level": 2, "map": "ashbrook_vale", "zone": "toll",
		"party_at": [[70, 88], [71, 89], [72, 88], [73, 89]],
		"foes": [["bandit", "toll_boss"], ["bandit", "toll_bandit_a"]]},
	"av_hollow": {"note": "잿개울 골짜기 ③ 고블린 움푹 땅(2레벨, 고블린 두목 + 전사 + 능선 망꾼)", "level": 2, "map": "ashbrook_vale", "zone": "hollow",
		"party_at": [[33, 62], [34, 63], [32, 63], [35, 62]],
		"foes": [["goblin_boss", "hollow_boss"], ["goblin_warrior", "hollow_goblin_a"], ["goblin_warrior", "hollow_lookout"]]},
	"av_tower": {"note": "잿개울 골짜기 ④ 감시탑 고원(3레벨, 산적 두목 + 산적)", "level": 2, "map": "ashbrook_vale", "zone": "tower",
		"party_at": [[64, 50], [65, 51], [63, 51], [66, 50]],
		"foes": [["bandit_captain", "tower_captain"], ["bandit", "tower_bandit_a"]]},
	"av_grove": {"note": "잿개울 골짜기 ⑤ 거미 숲(2레벨, 큰 거미 2)", "level": 2, "map": "ashbrook_vale", "zone": "grove",
		"party_at": [[120, 60], [121, 61], [119, 61], [120, 62]],
		"foes": [["giant_spider", "grove_spider_a"], ["giant_spider", "grove_spider_b"]]},
	"er_ambush": {"note": "언덕길 ① 바위 협로 매복(3레벨, 사이라 + 재망토 기사 4 — 대화 실패, 정면 길)", "level": 3, "map": "ember_road", "zone": "ambush",
		"party_at": [[29, 52], [30, 53], [28, 53], [31, 52]],
		"foes": [["sayra_bell", "sayra"], ["ashcloak_knight", "ashcloak_nw_a"], ["ashcloak_knight", "ashcloak_nw_b"],
			["ashcloak_knight", "ashcloak_se_a"], ["ashcloak_knight", "ashcloak_se_b"]]},
	"er_wreck": {"note": "언덕길 ② 불탄 마차(3레벨, 늘어진 그림자 4)", "level": 3, "map": "ember_road", "zone": "wreck",
		"party_at": [[57, 22], [58, 23], [56, 23], [57, 24]],
		"foes": [["long_shadow", "shade_a"], ["long_shadow", "shade_b"], ["long_shadow", "shade_c"], ["long_shadow", "shade_d"]]},
	"er_den": {"note": "언덕길 ③ 늑대 굴(3레벨, 다이어 울프 + 늑대 3)", "level": 3, "map": "ember_road", "zone": "wolf_den",
		"party_at": [[13, 41], [12, 42], [14, 42], [13, 43]],
		"foes": [["dire_wolf", "den_alpha"], ["wolf", "den_wolf_a"], ["wolf", "den_wolf_b"], ["wolf", "den_wolf_c"]]},
	"vm_manor": {"note": "바르탄 영지 ① 장원 들킴(4레벨, 영지 경비 4 — 정문 안 마당)", "level": 4, "map": "vartan_march", "zone": "manor",
		"party_at": [[67, 43], [68, 43], [66, 44], [69, 44]],
		"foes": [["vartan_guard", "manor_guard_0"], ["vartan_guard", "manor_guard_1"], ["vartan_guard", "manor_guard_2"], ["vartan_guard", "manor_guard_5"]]},
	"vm_tithe": {"note": "바르탄 영지 ② 헌납의 밤 정면(4레벨, 오드릭 + 경비 4 + 이렌(재망토 기사로 대신) + 수사 1)", "level": 4, "map": "vartan_march", "zone": "tithe_gate",
		"party_at": [[99, 93], [99, 95], [98, 94], [98, 96]],
		"foes": [["odric_vartan", "odric"], ["vartan_guard", "tithe_guard_0"], ["vartan_guard", "tithe_guard_1"], ["vartan_guard", "tithe_guard_2"],
			["vartan_guard", "tithe_guard_3"], ["ashcloak_knight", "iren"], ["priest_acolyte", "tithe_monk_0"]]},
	"vm_tithe_iren_gone": {"note": "바르탄 영지 ② 헌납의 밤 — 이렌 따로 설득(iren_withdrew) 뒤(4레벨, 오드릭 + 경비 4)", "level": 4, "map": "vartan_march", "zone": "tithe_gate",
		"party_at": [[99, 93], [99, 95], [98, 94], [98, 96]],
		"foes": [["odric_vartan", "odric"], ["vartan_guard", "tithe_guard_0"], ["vartan_guard", "tithe_guard_1"], ["vartan_guard", "tithe_guard_2"],
			["vartan_guard", "tithe_guard_3"]]},
	"vm_border_watch": {"note": "바르탄 영지 ③ 버려진 초소(5레벨, 호박 망령 3 — 등잔 꺼짐)", "level": 4, "map": "vartan_march", "zone": "border_watch",
		"party_at": [[137, 59], [138, 59], [136, 60], [139, 60]],
		"foes": [["amber_wraith", "amber_wraith_0"], ["amber_wraith", "amber_wraith_1"], ["ghoul", "amber_wraith_2"]]},
	"af_crater": {"note": "호박 평원 ① 떨어진 해 구덩이(6레벨, 호박 망령 4 — 그림자 칸, 조각 깨기 없이)", "level": 5, "map": "amber_fields", "zone": "crater",
		"party_at": [[92, 56], [93, 57], [91, 57], [92, 58]],
		"foes": [["amber_wraith", "crater_wraith_0"], ["amber_wraith", "crater_wraith_1"], ["amber_wraith", "crater_wraith_2"], ["amber_wraith", "crater_wraith_3"]]},
	"af_wraiths_b": {"note": "호박 평원 ② 남동 들 그림자(6레벨, 호박 망령 4 + 와이번)", "level": 6, "map": "amber_fields", "zone": "field_wraiths_b",
		"party_at": [[118, 100], [119, 101], [117, 101], [118, 102]],
		"foes": [["amber_wraith", "field_wraith_b_0"], ["amber_wraith", "field_wraith_b_1"], ["amber_wraith", "field_wraith_b_2"], ["amber_wraith", "field_wraith_b_3"], ["wyvern", "field_wyvern"]]},
	"af_ashcloak_camp": {"note": "호박 평원 ③ 재망토 야영지 적대(7레벨, 마로크 + 고참 기사 4 — 정면)", "level": 6, "map": "amber_fields", "zone": "ashcloak_camp",
		"party_at": [[80, 30], [81, 31], [79, 31], [80, 32]],
		"foes": [["marok_els", "marok"], ["ashcloak_veteran", "ashcloak_camp_0"], ["ashcloak_veteran", "ashcloak_camp_1"], ["ashcloak_veteran", "ashcloak_camp_2"], ["ashcloak_veteran", "ashcloak_camp_3"]]},
	"af_ashcloak_hunt": {"note": "호박 평원 ④ 협곡 복수조(6레벨, 고참 기사 5)", "level": 6, "map": "amber_fields", "zone": "ashcloak_hunt",
		"party_at": [[41, 32], [42, 33], [40, 33], [41, 34]],
		"foes": [["ashcloak_veteran", "hunt_avenger_0"], ["ashcloak_veteran", "hunt_avenger_1"], ["ashcloak_veteran", "hunt_avenger_2"], ["ashcloak_veteran", "hunt_avenger_3"], ["ashcloak_veteran", "hunt_avenger_4"]]},
	"af_debt": {"note": "호박 평원 ⑤ 빚 매복(6레벨, 페넬(사제) + 수사 2 + 경비 2)", "level": 6, "map": "amber_fields", "zone": "debt_ambush",
		"party_at": [[38, 91], [38, 93], [37, 92], [37, 94]],
		"foes": [["priest", "fenel"], ["priest_acolyte", "debt_0"], ["priest_acolyte", "debt_1"], ["vartan_guard", "debt_2"], ["vartan_guard", "debt_3"]]},
	"af_lamps": {"note": "호박 평원 ⑥ 꺼진 등불 길(7레벨, 늘어진 그림자 5 — 가로등 켜지 않고 정면)", "level": 6, "map": "amber_fields", "zone": "lamps",
		"party_at": [[102, 73], [102, 74], [101, 73], [101, 74]],
		"foes": [["long_shadow", "lamp_shade_0"], ["long_shadow", "lamp_shade_1"], ["bell_crier", "lamp_shade_2"], ["long_shadow", "lamp_shade_3"]]},
	"af_royal_house": {"note": "호박 평원 ⑦ 왕도 매복 — 저녁의 집 복수(6레벨, 황혼 물든 마법사 2 + 사제 1 + 수사 2)", "level": 6, "map": "amber_fields", "zone": "royal_road",
		"party_at": [[121, 76], [121, 77], [120, 76], [120, 77]],
		"foes": [["dusk_mage", "rr_house_0"], ["dusk_mage", "rr_house_1"], ["priest_acolyte", "rr_house_2"], ["priest", "rr_house_3"], ["priest_acolyte", "rr_house_4"]]},
	"af_royal_ashcloak": {"note": "호박 평원 ⑧ 왕도 매복 — 재망토 복수조(6레벨, 재망토 기사 6)", "level": 6, "map": "amber_fields", "zone": "royal_road",
		"party_at": [[121, 76], [121, 77], [120, 76], [120, 77]],
		"foes": [["ashcloak_veteran", "rr_ashcloak_0"], ["ashcloak_veteran", "rr_ashcloak_1"], ["ashcloak_veteran", "rr_ashcloak_2"], ["ashcloak_veteran", "rr_ashcloak_3"], ["ashcloak_veteran", "rr_ashcloak_4"], ["ashcloak_veteran", "rr_ashcloak_5"]]},
	"af_royal_hounds": {"note": "호박 평원 ⑨ 왕도 매복 — 황혼 사냥개 3(8레벨)", "level": 6, "map": "amber_fields", "zone": "royal_road",
		"party_at": [[121, 76], [121, 77], [120, 76], [120, 77]],
		"foes": [["dusk_hound", "rr_hound_0"], ["dusk_hound", "rr_hound_1"], ["dusk_hound", "rr_hound_2"]]},
	"ob_stacks": {"note": "옛 천문관 ① 서고(7레벨, 황혼 물든 마법사 3)", "level": 7, "map": "old_observatory", "zone": "stacks",
		"party_at": [[40, 25], [39, 25], [41, 25], [40, 26]],
		"foes": [["dusk_mage", "stacks_mage_0"], ["dusk_mage", "stacks_mage_1"], ["dusk_mage", "stacks_mage_2"]]},
	"ob_calc": {"note": "옛 천문관 ② 계산실(7레벨, 부원장 오스렐 + 황혼 물든 마법사 3)", "level": 7, "map": "old_observatory", "zone": "calc_room",
		"party_at": [[140, 10], [140, 11], [141, 10], [141, 11]],
		"foes": [["osrel", "osrel"], ["dusk_mage", "calc_mage_0"], ["dusk_mage", "calc_mage_1"], ["dusk_mage", "calc_mage_2"]]},
	"sg_square": {"note": "일곱째 관문 ① 광장(7레벨, 호박 망령 5 — 등잔 켜지 않고 큰길에서)", "level": 7, "map": "seventh_gate", "zone": "square",
		"party_at": [[40, 50], [41, 50], [40, 49], [41, 49]],
		"foes": [["amber_wraith", "square_wraith_0"], ["amber_wraith", "square_wraith_1"], ["amber_wraith", "square_wraith_2"], ["amber_wraith", "square_wraith_3"], ["ghoul", "square_wraith_4"]]},
	"sg_tower_stair": {"note": "일곱째 관문 ② 탑 계단(7레벨, 늘어진 그림자 4 — 덧문 열지 않고)", "level": 7, "map": "seventh_gate", "zone": "tower_stair",
		"party_at": [[135, 4], [134, 4], [135, 5], [134, 3]],
		"foes": [["long_shadow", "stair_shade_0"], ["long_shadow", "stair_shade_1"], ["long_shadow", "stair_shade_2"], ["long_shadow", "stair_shade_3"]]},
	"os_cloister": {"note": "올루네 사원 ① 회랑(8레벨, 일어선 사제 = 호박 망령 6 — 노래도 종도 쓰지 않고)", "level": 8, "map": "olune_sanctum", "zone": "cloister",
		"party_at": [[40, 50], [41, 50], [40, 51], [41, 51]],
		"foes": [["amber_wraith", "court_priest_0"], ["amber_wraith", "court_priest_1"], ["amber_wraith", "court_priest_2"], ["amber_wraith", "court_priest_3"], ["amber_wraith", "court_priest_4"], ["amber_wraith", "court_priest_5"]]},
	"os_bell_tower": {"note": "올루네 사원 ② 종루(8레벨, 종 지기 + 호박 망령 3 — 선택)", "level": 8, "map": "olune_sanctum", "zone": "bell_tower",
		"party_at": [[168, 10], [167, 10], [168, 9], [167, 11]],
		"foes": [["bell_keeper", "bell_keeper"], ["amber_wraith", "belfry_priest_0"], ["amber_wraith", "belfry_priest_1"], ["amber_wraith", "belfry_priest_2"]]},
	"ag_keepers": {"note": "호박 정원(8레벨, 정원 수호자 6 — 왕을 거부하면. 단·꽃잎·빠져나가기를 쓰지 않고 정면으로)", "level": 8, "map": "amber_garden", "zone": "garden",
		"party_at": [[20, 22], [21, 22], [20, 23], [21, 23]],
		"foes": [["garden_keeper", "keeper_lisea"], ["garden_keeper", "keeper_first"], ["garden_keeper", "keeper_second"], ["garden_keeper", "keeper_third"], ["garden_keeper", "keeper_grandson"], ["garden_keeper", "keeper_teacher"]]},
	"ca_festival": {"note": "칼레단 ① 축제 거리(9레벨, 호박 망령 6 — 횃불 켜지 않고)", "level": 9, "map": "calledan", "zone": "festival_street",
		"party_at": [[31, 94], [32, 95], [30, 95], [32, 92]],
		"allies": [["lantern_bearer", "march_0", "last_march"], ["lantern_bearer", "march_1", "last_march"], ["lantern_bearer", "march_2", "last_march"], ["lantern_bearer", "march_3", "last_march"], ["lantern_bearer", "march_4", "last_march"], ["lantern_bearer", "march_5", "last_march"]],
		"foes": [["amber_wraith", "fest_wraith_0"], ["amber_wraith", "fest_wraith_1"], ["bell_crier", "fest_wraith_2"], ["amber_wraith", "fest_wraith_3"], ["amber_wraith", "fest_wraith_4"], ["amber_wraith", "fest_wraith_5"]]},
	"ca_square": {"note": "칼레단 ② 광장 막힘(9레벨, 재망토 기사 4 — 혼자 가기로 하고 정면)", "level": 9, "map": "calledan", "zone": "square",
		"party_at": [[74, 69], [75, 69], [76, 69], [75, 71]],
		"foes": [["ashcloak_veteran", "block_knight_0"], ["ashcloak_veteran", "block_knight_1"], ["ashcloak_veteran", "block_knight_2"], ["ashcloak_veteran", "block_knight_3"]]},
	"ca_square_house": {"note": "칼레단 ②-2 광장 막힘(9레벨, 세레이 + 수사 2)", "level": 9, "map": "calledan", "zone": "square",
		"party_at": [[74, 73], [75, 73], [76, 73], [75, 74]],
		"foes": [["serei_dahm", "block_serei"], ["priest", "block_priest_0"], ["priest", "block_priest_1"]]},
	"ca_observatory": {"note": "칼레단 ③ 천문원(10레벨, 황혼 물든 마법사 5 — 주문을 고쳐 주지 않고)", "level": 10, "map": "calledan", "zone": "observatory_quarter",
		"party_at": [[101, 35], [101, 36], [102, 35], [102, 36]],
		"foes": [["dusk_mage", "obs_mage_0"], ["dusk_mage", "obs_mage_1"], ["dusk_mage", "obs_mage_2"], ["dusk_mage", "obs_mage_3"], ["dusk_mage", "obs_mage_4"]]},
	"ca_west_tower": {"note": "칼레단 ④ 서쪽 망루(10레벨, 깊은 그림자 5 — 덧문 열지 않고)", "level": 10, "map": "calledan", "zone": "west_tower",
		"party_at": [[212, 28], [213, 28], [212, 27], [213, 27]],
		"foes": [["deep_shadow", "west_shade_0"], ["deep_shadow", "west_shade_1"], ["deep_shadow", "west_shade_2"], ["deep_shadow", "west_shade_3"], ["deep_shadow", "west_shade_4"]]},
	"ca_sewer": {"note": "칼레단 ⑤ 하수로(10레벨, 거미 4 + 깊은 그림자 3)", "level": 10, "map": "calledan", "zone": "sewer",
		"party_at": [[212, 127], [212, 128], [211, 127], [211, 128]],
		"foes": [["giant_spider", "sewer_spider_0"], ["giant_spider", "sewer_spider_1"], ["giant_spider", "sewer_spider_2"], ["giant_spider", "sewer_spider_3"], ["deep_shadow", "sewer_shade_0"], ["deep_shadow", "sewer_shade_1"], ["deep_shadow", "sewer_shade_2"]]},
	"gt_lamplighter": {"note": "칼레단 ⑥ 정문 광장(10레벨, 점등인 + 늘어진 그림자 4 — 등도 켜지 않고 혼자)", "level": 10, "map": "calledan", "zone": "gate_square",
		"party_at": [[129, 66], [129, 65], [128, 66], [129, 67]],
		"foes": [["lamplighter", "lamplighter"], ["long_shadow", "gate_shade_0"], ["long_shadow", "gate_shade_1"], ["long_shadow", "gate_shade_2"], ["long_shadow", "gate_shade_3"]]},
	"gn_floor1": {"note": "해시계탑 ① 홀(10레벨, 망령 4 — 덧문 열지 않고)", "level": 10, "map": "gnomon", "zone": "hall",
		"party_at": [[27, 27], [28, 27], [26, 27], [27, 26]],
		"foes": [["amber_wraith", "hall_wraith_0"], ["amber_wraith", "hall_wraith_1"], ["amber_wraith", "hall_wraith_2"], ["amber_wraith", "hall_wraith_3"]]},
	"gn_floor2": {"note": "해시계탑 ② 회랑(10레벨, 궁정 마법사 3 + 왕의 시종 골렘 — 왕명 패 없이)", "level": 10, "map": "gnomon", "zone": "gallery",
		"party_at": [[111, 15], [112, 15], [110, 15], [111, 16]],
		"foes": [["court_mage", "court_mage_0"], ["court_mage", "court_mage_1"], ["court_mage", "court_mage_2"], ["king_golem", "king_golem"]]},
	"gn_floor2_order": {"note": "해시계탑 ② 회랑(10레벨, 왕명 패로 골렘을 멈춘 뒤)", "level": 10, "map": "gnomon", "zone": "gallery",
		"party_at": [[111, 15], [112, 15], [110, 15], [111, 16]],
		"foes": [["court_mage", "court_mage_0"], ["court_mage", "court_mage_1"], ["court_mage", "court_mage_2"]]},
	"gn_chapel": {"note": "해시계탑 ④ 예배당(10레벨, 대사제 브루나 + 사제 3)", "level": 10, "map": "gnomon", "zone": "chapel",
		"party_at": [[147, 15], [148, 15], [146, 15], [147, 16]],
		"foes": [["high_priest_bruna", "high_priest_bruna"], ["priest", "chapel_brother_0"], ["priest", "chapel_brother_1"], ["priest", "chapel_brother_2"]]},
	"gn_vesperon": {"note": "해시계탑 꼭대기(10레벨, 베스페론 — 거울 하나도 돌리지 않고)", "level": 10, "map": "gnomon", "zone": "gnomon_top",
		"party_at": [[183, 51], [184, 51], [182, 51], [183, 52]],
		"foes": [["vesperon", "vesperon"]]},
	"gn_iren": {"note": "해시계탑 꼭대기(10레벨, 이렌과의 마지막 싸움)", "level": 10, "map": "gnomon", "zone": "gnomon_top",
		"party_at": [[183, 51], [184, 51], [182, 51], [183, 52]],
		"foes": [["iren_foe", "iren_foe"]]},
	"gn_sayra": {"note": "해시계탑 꼭대기(10레벨, 사이라와의 마지막 싸움)", "level": 10, "map": "gnomon", "zone": "gnomon_top",
		"party_at": [[183, 51], [184, 51], [182, 51], [183, 52]],
		"foes": [["sayra_foe", "sayra_foe"]]},
	"he_cloister": {"note": "저녁의 집 ① 회랑 침입 들킴(6레벨, 경비 수사 2(사제) + 수사 2)", "level": 6, "map": "house_of_evening", "zone": "cloister",
		"party_at": [[82, 106], [84, 106], [83, 108], [81, 108]],
		"foes": [["priest", "cloister_warden_0"], ["priest", "cloister_warden_1"], ["priest_acolyte", "cloister_brother_0"], ["priest_acolyte", "cloister_brother_1"]]},
	"he_shelter": {"note": "저녁의 집 ② 쉼터 해방 강행(6레벨, 세레이 + 수사 4 + 늘어진 그림자 3 — 등불 살아 있음)", "level": 6, "map": "house_of_evening", "zone": "shelter",
		"party_at": [[80, 45], [84, 45], [82, 47], [82, 43]],
		"foes": [["serei_dahm", "serei_below"], ["priest_acolyte", "shelter_brother_0"], ["priest_acolyte", "shelter_brother_1"], ["priest_acolyte", "shelter_brother_2"],
			["priest_acolyte", "shelter_brother_3"], ["long_shadow", "long_shadow_0"], ["long_shadow", "long_shadow_1"], ["long_shadow", "long_shadow_2"]]},
	"he_shelter_iren": {"note": "저녁의 집 ③ 쉼터 + 이렌(계단 아래 — 설득 실패, 6레벨)", "level": 6, "map": "house_of_evening", "zone": "shelter",
		"party_at": [[80, 45], [84, 45], [82, 47], [82, 43]],
		"foes": [["serei_dahm", "serei_below"], ["ashcloak_knight", "iren_guard"], ["priest_acolyte", "shelter_brother_0"], ["priest_acolyte", "shelter_brother_1"],
			["priest_acolyte", "shelter_brother_2"], ["priest_acolyte", "shelter_brother_3"], ["long_shadow", "long_shadow_0"], ["long_shadow", "long_shadow_1"], ["long_shadow", "long_shadow_2"]]},
	"he_shelter_lamp": {"note": "저녁의 집 ④ 쉼터 — 등불을 먼저 깸(6레벨, 세레이 + 수사 4, 그림자 없음)", "level": 6, "map": "house_of_evening", "zone": "shelter",
		"party_at": [[80, 45], [84, 45], [82, 47], [82, 43]],
		"foes": [["serei_dahm", "serei_below"], ["priest_acolyte", "shelter_brother_0"], ["priest_acolyte", "shelter_brother_1"], ["priest_acolyte", "shelter_brother_2"],
			["priest_acolyte", "shelter_brother_3"]]},
	"hill_path": {"note": "시범 맵 hill_path(1레벨, 고원 궁수 2·둔덕 1·지면 1 고블린 전사 + 동굴 입구 고블린 두목)", "level": 1, "map": "hill_path", "zone": "hill",
		"foes": [["goblin_warrior", "hill_archer_a"], ["goblin_warrior", "hill_archer_b"], ["goblin_warrior", "mound_goblin"],
			["goblin_boss", "cave_guard"], ["goblin_warrior", "path_goblin"]]},
}

var _encs: Dictionary = ENCOUNTERS.merged(JSON.parse_string(FileAccess.get_file_as_string("res://tools/sim_regions.json"))["encounters"])  # + 월드 확장 지역
## SRD XP Budget per Character(낮음·보통·높음)
const BUDGET := {1: [50, 75, 100], 2: [100, 150, 200], 3: [150, 225, 400], 4: [250, 375, 500], 5: [500, 750, 1100],
	6: [600, 1000, 1400], 7: [750, 1300, 1700], 8: [1000, 1700, 2100], 9: [1300, 2000, 2600], 10: [1600, 2300, 3100],
	11: [1900, 2900, 4100], 12: [2200, 3700, 4700], 13: [2600, 4200, 5400], 14: [2900, 4900, 6200], 15: [3300, 5400, 7800],
	16: [3800, 6100, 9800], 17: [4500, 7200, 11700], 18: [5000, 8700, 14200], 19: [5500, 10700, 17200], 20: [6400, 13200, 22000]}

var _done := false
var _gear := false


## 레벨에 맞는 마법 물품(--gear): 칸의 무기·갑옷·방패를 +N 변형으로, 11레벨부터 보호의 망토.
static func gear_up(c: Node, lv: int) -> void:
	if lv < 5 or not c.has_meta("spec"):
		return
	var Builder: Variant = load("res://scripts/rules/character_builder.gd")
	var spec: Dictionary = c.get_meta("spec").duplicate(true)
	var slots: Dictionary = c.equipment.duplicate()
	for k: String in slots:
		var id := str(slots[k])
		if id == "" or id.contains("_plus_"):
			continue
		var is_armor: bool = k == "armor" or id == "shield"
		var n := (2 if lv >= 15 else 1) if is_armor else (2 if lv >= 13 else 1)
		if Engine.get_main_loop().root.get_node("RulesDB").has_entry("item", "%s_plus_%d" % [id, n]):
			slots[k] = "%s_plus_%d" % [id, n]
	if lv >= 11 and str(slots.get("cloak", "")) == "":
		slots["cloak"] = "cloak_of_protection"
	spec["equipment"] = slots
	for k: String in ["armor", "shield", "weapons"]:
		spec.erase(k)
	Builder.reapply(c, spec)


var _difficulty := "normal"
var _lamps := false  # --lamps: 적만 둘 넘게 선 멈춘 줄(volleys.gd)을 곧바로 푼다 — 등까지 가는 걸음은 세지 않은 후한 셈
var _brand := ""  # --brand=<힘,…>


func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	var args := {}
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		args[kv[0]] = kv[1] if kv.size() > 1 else "true"
	_gear = args.has("gear")
	_difficulty = str(args.get("difficulty", "normal"))
	_player = args.has("player")
	if args.has("elite"):  # --elite=<세기 p>: 조우의 정예 배율을 덮어써 재 본다(tools/sim_curve.sh --tune)
		var p := float(args["elite"])
		for eid: String in root.get_node("RulesDB").ids("encounter"):
			root.get_node("RulesDB").get_entry("encounter", eid)["elite"] = elite_for(p)
	_line = args.has("line")
	_lamps = args.has("lamps")
	_under = int(args.get("under", "0"))  # --under=<n>: 곁길을 건너뛴 파티(조우 레벨보다 n 낮게)
	_brand = str(args.get("brand", ""))
	_log = args.has("log")  # --difficulty=hard(적 역할 AI — 2026-12-05)
	var ids: Array = [args.get("encounter", "")] if args.has("encounter") else _encs.keys()
	var cap: int = int(JSON.parse_string(FileAccess.get_file_as_string("res://data/rules/progression.json"))["level_cap"])
	for id: String in ids:
		if int(_encs[id]["level"]) > cap:
			# 레벨 상한(progression.json level_cap)을 넘는 조우는 캐릭터를 만들 수 없다 — 상한을 올리면 다시 돈다
			print("== %s: 레벨 %d > 상한 %d — 건너뜀" % [id, int(_encs[id]["level"]), cap])
			continue
		if args.has("classes"):
			class_table(id, int(args.get("runs", "100")))
		else:
			report(id, int(args.get("runs", "200")), str(args.get("swap", "")))
	quit()
	return true


## 모든 클래스를 하나씩 바꿔 넣어 비교한다.
func class_table(id: String, runs: int) -> void:
	var enc: Dictionary = _encs[id]
	print("== %s: %s — 클래스 비교(%d회씩)" % [id, enc["note"], runs])
	print("   | 클래스 | 바꾼 자리 | 승률 | 라운드 | 파티 쓰러짐 | 사망 | 그 캐릭터 피해/전투 | 그 캐릭터 쓰러짐 |")
	for cid: String in root.get_node("RulesDB").ids("class"):
		var st := {"wins": 0, "rounds": 0, "downs": 0, "deaths": 0, "dmg": 0, "self_downs": 0, "slot": ""}
		for s in runs:
			root.get_node("Dice").set_seed(1000 + s)
			var r := run_once(enc, cid)
			st["wins"] += 1 if r["win"] else 0
			st["rounds"] += r["rounds"]
			st["downs"] += r["downs"]
			st["deaths"] += r["deaths"]
			st["dmg"] += r["swap_damage"]
			st["self_downs"] += r["swap_downs"]
			st["slot"] = r["swap_slot"]
		print("   | %s | %s | %.0f%% | %.1f | %.2f | %.2f | %.1f | %.2f |" % [cid, st["slot"], 100.0 * st["wins"] / runs, float(st["rounds"]) / runs,
			float(st["downs"]) / runs, float(st["deaths"]) / runs, float(st["dmg"]) / runs, float(st["self_downs"]) / runs])


## 세기 p → 정예 배율(encounters.json elite를 정할 때 쓰는 자). HP는 조금만 — HP로 올리면 한 판이 16라운드까지 늘어진다(재 봄 2026-12-24).
static func elite_for(p: float) -> Dictionary:
	return {"hp": snappedf(1.0 + 0.3 * p, 0.05), "dmg": snappedf(1.0 + 0.6 * p, 0.05), "hit": roundi(1.2 * p)}


var _log := false
var _under := 0
## --player: 파티를 사람처럼 두는 모형(tools/player_model.gd)이 둔다 · --line: 조우마다 한 줄(tools/sim_curve.sh가 표로 모음)
var _player := false
var _line := false


func report(id: String, runs: int, swap: String = "") -> void:
	var enc: Dictionary = _encs[id].duplicate()
	enc["level"] = maxi(1, int(enc["level"]) - _under)
	var Dice: Node = root.get_node("Dice")
	var stats := {"wins": 0, "rounds": 0, "downs": 0, "deaths": 0, "slots": 0, "potions": 0, "hz": 0, "hz_party": 0, "hz_foes": 0, "back": [], "lamps": []}
	var xp := 0
	for f: Array in enc["foes"]:
		xp += int(root.get_node("RulesDB").get_entry("monster", f[0])["xp"])
	for s in runs:
		Dice.set_seed(1000 + s)
		var r := run_once(enc, swap)
		if _log and s == 0:
			for e: Dictionary in Dice.roll_log:  # --log: 첫 전투의 판정 기록(주문·내성 등 글 줄)
				if e.has("text"):
					print("     ", e["text"])
		stats["hp_left"] = float(stats.get("hp_left", 0.0)) + float(r["hp_left"])
		stats["wins"] += 1 if r["win"] else 0
		stats["rounds"] += r["rounds"]
		stats["back"].append(r["back"])
		stats["lamps"].append(r["lamps"])
		stats["downs"] += r["downs"]
		stats["deaths"] += r["deaths"]
		stats["slots"] += r["slots"]
		stats["hz"] += r["hz"]
		stats["hz_party"] += r["hz_party"]
		stats["hz_foes"] += r["hz_foes"]
	if _line:
		print("LINE|%s|%d|%.0f|%.1f|%.2f|%.2f|%.0f|%.1f" % [id, enc["level"], 100.0 * stats["wins"] / runs, float(stats["rounds"]) / runs,
			float(stats["downs"]) / runs, float(stats["deaths"]) / runs, 100.0 * float(stats["hp_left"]) / runs, float(stats["slots"]) / runs])
		return
	var b: Array = BUDGET[enc["level"]]
	var diff := "낮음 미만"
	if xp >= b[2] * 4:
		diff = "높음 이상"
	elif xp >= b[1] * 4:
		diff = "보통~높음"
	elif xp >= b[0] * 4:
		diff = "낮음~보통"
	print("== %s: %s" % [id, enc["note"]])
	print("   XP %d (파티 4명 예산 낮음 %d / 보통 %d / 높음 %d) → %s" % [xp, b[0] * 4, b[1] * 4, b[2] * 4, diff])
	print("   %d회: 승률 %.0f%%, 평균 %.1f라운드, 쓰러짐 %.2f회/전투, 사망 %.2f명/전투, 주문 슬롯 %.1f개/전투" % [
		runs, 100.0 * stats["wins"] / runs, float(stats["rounds"]) / runs, float(stats["downs"]) / runs,
		float(stats["deaths"]) / runs, float(stats["slots"]) / runs])
	if stats["back"].max() > 0:
		print("   되감김(판마다 횟수): ", stats["back"])
	if stats["lamps"].max() > 0:
		print("   닿은 등(판마다): ", stats["lamps"])
	if stats["hz"] > 0:
		print("   장치(2026-12-19): %.2f개 터짐/전투, 바위·무너짐에 맞은 파티 %.2f명·적 %.2f명/전투" % [
			float(stats["hz"]) / runs, float(stats["hz_party"]) / runs, float(stats["hz_foes"]) / runs])


const ROLE_SLOT := {"melee": "fighter", "ranged": "rogue", "caster": "wizard", "healer": "cleric"}


func _map_spawn_cell(map_id: String, sid: String) -> Vector2i:
	for sp: Dictionary in root.get_node("RulesDB").get_entry("map", map_id).get("spawns", []):
		if str(sp["id"]) == sid:
			return Vector2i(int(sp["cell"][0]), int(sp["cell"][1]))
	return Vector2i.ZERO


## 싸움터 둘레 24칸 밖을 막는다: 큰 지역 맵에서 길찾기가 온 맵을 훑느라 한 판에 4초씩 걸렸다. 싸움은 그 안에서 끝난다.
func _fence(grid: Node, who: Array) -> void:
	var box := Rect2i(grid.cell_of(who[0]), Vector2i.ONE)
	for c: Node in who:
		box = box.expand(grid.cell_of(c))
	box = box.grow(24)
	for x in range(box.position.x, box.end.x + 1):
		for y in range(box.position.y, box.end.y + 1):
			if (x == box.position.x or x == box.end.x or y == box.position.y or y == box.end.y) and grid.in_bounds(Vector2i(x, y)) \
					and grid.creature_at(Vector2i(x, y)) == null:
				grid.set_flag(Vector2i(x, y), "impassable")


func run_once(enc: Dictionary, swap: String = "") -> Dictionary:
	var Roster: Variant = load("res://scenes/battle/test_roster.gd")
	var MF: Variant = load("res://scripts/rules/monster_factory.gd")
	var AI: Variant = load("res://scripts/ai/simple_ai.gd")
	var b: Dictionary = Roster.build(enc["map"], enc["level"])
	var w: Dictionary = b["world"]
	if not w.has("options"):
		w["options"] = {}
	w["options"]["difficulty"] = _difficulty
	var grid: Node = w["grid"]
	var spawns := {}
	for f: Node in b["foes"]:
		spawns[str(f.name)] = grid.cell_of(f)
		grid.remove(f)
		f.free()
	w["held_spawns"] = {}  # 위에서 치운 이들을 깃발이 다시 부르지 않게
	if enc.has("party"):  # 정해진 사람만(감방 — 주인공 혼자 또는 티스와 둘). 장비는 되찾은 뒤
		var CB: Variant = load("res://scripts/rules/character_builder.gd")
		for old2: Node in b["party"]:
			grid.remove(old2)
			old2.free()
		b["party"].clear()
		for cls2: String in enc["party"]:
			b["party"].append(CB.build(CB.default_spec(cls2, enc["level"]))["creature"])
			b["party"][-1].name = cls2
		w["party"] = b["party"]
	if enc.has("flags"):  # 깃발이 서야 열리는 싸움터(물 빠진 마을 — 월드 확장 지역)
		w["flags"] = {}
		for f2: String in enc["flags"]:
			w["flags"][f2] = true
		load("res://scripts/rules/floods.gd").update(w)
	if _brand != "":  # --brand=held_breath,evening_walk,amber_gaze: 첫 사람(플레이어 자리)에게 낙인의 힘(brand.gd, 2026-12-25)
		var bs: Dictionary = b["party"][0].get_meta("spec").duplicate(true)
		bs["brand"] = Array(_brand.split(","))
		load("res://scripts/rules/character_builder.gd").reapply(b["party"][0], bs)
	var swapped: Node = null
	var slot_class := ""
	if swap != "":
		var cls: Dictionary = root.get_node("RulesDB").get_entry("class", swap)
		slot_class = str(ROLE_SLOT.get(str(cls.get("ai_role", "melee")), "fighter"))
		for i in b["party"].size():
			var old: Node = b["party"][i]
			if old.class_id == slot_class:
				var Builder: Variant = load("res://scripts/rules/character_builder.gd")
				var nc: Node = Builder.build(Builder.default_spec(swap, enc["level"]))["creature"]
				nc.name = old.name
				nc.inventory = old.inventory.duplicate()
				var at: Vector2i = grid.cell_of(old)
				grid.remove(old)
				old.free()
				grid.place(nc, at)
				b["party"][i] = nc
				w["party"] = b["party"]
				swapped = nc
				break
	if _player:  # 사람은 물약을 들고 다닌다(맵마다 4~7병이 놓여 있다 — 한 사람에 하나)
		for pc: Node in b["party"]:
			var pot := "potion_of_healing" if int(enc["level"]) < 5 else "potion_of_greater_healing"
			pc.inventory[pot] = int(pc.inventory.get(pot, 0)) + 1
	if _gear:
		for pc: Node in b["party"]:
			gear_up(pc, int(enc["level"]))
	var dealt := {"n": 0, "downs": 0}
	var on_dmg := func(info: Dictionary) -> void:
		var a: Variant = info.get("opts", {}).get("attacker")
		if swapped != null and a == swapped and info["target"].team != "party":
			dealt["n"] += int(info.get("amount", 0))
	root.get_node("EventBus").on_damage_taken.connect(on_dmg)
	# 큰 지역 맵: 파티를 전투 구역 앞 자리로(맵 시작 자리는 멀다)
	var pat: Array = enc.get("party_at", [])
	for i in mini(pat.size(), b["party"].size()):
		grid.remove(b["party"][i])
	for i in mini(pat.size(), b["party"].size()):
		grid.place(b["party"][i], Vector2i(int(pat[i][0]), int(pat[i][1])))
	var foes: Array = []
	for f: Array in enc["foes"]:
		var m: Node = MF.spawn(f[0])
		m.name = str(f[1]).replace(":", "_").replace(",", "_")  # 증원의 부르는 이(encounters.json caller)를 스폰 이름으로 찾는다
		var cell: Vector2i = spawns.get(f[1], _map_spawn_cell(enc["map"], str(f[1])))  # 조건 스폰(when)은 맵 데이터 자리
		if str(f[1]).begins_with("x:"):
			var p: PackedStringArray = str(f[1]).trim_prefix("x:").split(",")
			cell = Vector2i(int(p[0]), int(p[1]))
		m.set_meta("home_zone", str(enc.get("zone", "arena")))
		grid.place(m, cell, int(m.get_meta("cells", 1)))
		foes.append(m)
	_fence(grid, b["party"] + foes)
	for af: Array in enc.get("allies", []):  # 같이 싸우는 이웃(맵 allies — 전투가 시작되면 파티 편이 된다. 승패에는 안 센다)
		var al: Node = MF.spawn(af[0])
		al.name = str(af[1])
		al.team = "neutral"
		al.faction = str(af[2])
		grid.place(al, _map_spawn_cell(enc["map"], str(af[1])), int(al.get_meta("cells", 1)))
		for sp: Dictionary in root.get_node("RulesDB").get_entry("map", enc["map"]).get("spawns", []):
			if str(sp["id"]) == str(af[1]) and sp.has("light"):  # 등을 든 행렬(march.gd)
				grid.light_sources.append({"id": "carried_" + str(af[1]), "cell": grid.cell_of(al), "creature": al, "bright": int(sp["light"]["bright"]), "dim": int(sp["light"].get("dim", 0))})
		foes.append(al)
	var slots_before := 0
	for c: Node in b["party"]:
		for k: String in c.resources.keys():
			if k.begins_with("spell_slot"):
				slots_before += int(c.resources[k]["current"])
	var downs := {"n": 0}
	var on_zero := func(info: Dictionary) -> void:
		if info["creature"].team == "party":
			downs["n"] += 1
			if info["creature"] == swapped:
				dealt["downs"] += 1
	root.get_node("EventBus").on_hp_zero.connect(on_zero)
	# 장치(기름통·화약통·매단 짐·쐐기·받침): 전투 중 없어진 수, 바위·무너짐에 맞은 편
	var hz_before := 0
	for o: Dictionary in grid.objects.values():
		if o.has("contents") or o.has("burst") or o.has("on_break"):
			hz_before += 1
	var hz := {"party": 0, "foes": 0, "back": 0}
	var on_hz := func(ctx: Dictionary) -> void:
		hz["back"] += int(str(ctx.get("kind", "")) == "rewind")  # 되풀이하는 싸움(time_loop.gd): 되감긴 횟수
		var cells: Array = ctx.get("hit_cells", ctx.get("cells", []))
		for cc: Vector2i in cells:
			var who: Node = grid.creature_at(cc)
			if who != null:
				hz["party" if who.team == "party" else "foes"] += 1
	root.get_node("EventBus").on_contraption.connect(on_hz)
	var tm: Node = w["turns"]
	tm.start_combat(enc.get("zone", "arena"))
	var steps := 0
	while tm.in_combat and steps < 600:
		steps += 1
		var g: Array = tm.current_group()
		if g.is_empty():
			break
		if _player and g[0].team == "party":
			load("res://tools/player_model.gd").take_turn(w, g[0])  # 오토로드가 뜬 뒤에 읽는다
		else:
			AI.take_turn(w, g[0])
		if tm.in_combat and _lamps:
			_loose_volleys(w)
		if tm.in_combat:
			tm.end_turn(g[0])
	if tm.in_combat:  # 교착: 끝나지 않은 판은 누가 어디 서 있는지 남긴다
		print("교착 %s: " % str(enc.get("zone", "")), tm.order.filter(func(c: Node) -> bool: return not c.dead).map(
			func(c: Node) -> String: return "%s(%s)%s HP%d 이동%d %s" % [c.name, c.team, grid.cell_of(c), c.hp, c.speed(), c.conditions.map(func(x: Dictionary) -> String: return str(x["id"]))]))
	root.get_node("EventBus").on_hp_zero.disconnect(on_zero)
	root.get_node("EventBus").on_contraption.disconnect(on_hz)
	var hz_after := 0
	for o: Dictionary in grid.objects.values():
		if o.has("contents") or o.has("burst") or o.has("on_break"):
			hz_after += 1
	root.get_node("EventBus").on_damage_taken.disconnect(on_dmg)
	var slots_after := 0
	for c: Node in b["party"]:
		for k: String in c.resources.keys():
			if k.begins_with("spell_slot"):
				slots_after += int(c.resources[k]["current"])
	var left := 0.0
	for c: Node in b["party"]:
		left += clampf(float(c.hp) / maxf(1.0, c.hp_max), 0.0, 1.0) / b["party"].size()
	var out := {"hp_left": left, "win": tm.result == "victory", "rounds": tm.round_number, "downs": downs["n"],
		"deaths": b["party"].filter(func(c: Node) -> bool: return c.dead).size(), "slots": slots_before - slots_after,
		"swap_damage": dealt["n"], "swap_downs": dealt["downs"], "swap_slot": slot_class,
		"hz": hz_before - hz_after, "hz_party": hz["party"], "hz_foes": hz["foes"], "back": hz["back"],
		"lamps": w.get("flags", {}).keys().filter(func(f: Variant) -> bool: return str(f).begins_with("march_lamp_")).size()}
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	for id: Variant in Sp.instances.keys():
		Sp.end_instance(id)
	Sp.instances.clear()
	for n: Node in [w["grid"], w["surfaces"], w["reactions"], w["turns"]] + b["party"] + foes + w.get("summons", []):
		if is_instance_valid(n):
			n.free()
	return out


func _loose_volleys(w: Dictionary) -> void:
	var Volleys: GDScript = load("res://scripts/rules/volleys.gd")
	for e: Dictionary in Volleys.list(w):
		var on: Array = Volleys.cells(e).map(func(c: Vector2i) -> Node: return w["grid"].creature_at(c)).filter(func(c: Node) -> bool: return c != null and not c.dead)
		if on.filter(func(c: Node) -> bool: return c.team == "enemy").size() >= 2 and not on.any(func(c: Node) -> bool: return c.team != "enemy"):
			Volleys.loose(w, str(e["id"]))
