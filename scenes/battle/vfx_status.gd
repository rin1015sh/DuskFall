extends RefCounted
## 상태 이상 고리 효과 표(2026-12-13 — 효과·동작 빈 곳 채우기 4단계, vfx.gd STATUS_FX를 옮겨 넓힘).
## 상태 → [고리 효과 이름(assets/pixel_fx st_*), 머리 위인가]. 이름 표(FX) > 앞·뒤 글자 규칙(PREFIX·READY) 순.
## 일부러 효과가 없는 상태는 QUIET(장부·무기 코팅·자세 등 — 몸 그림이 맡거나 화면에 띄울 것이 없음). 새 상태는 tests/test_status_fx.gd가 셋 중 하나에 들게 검사한다.
## 몸 색(얼음·돌·껍질·흐림)은 body_tint — actor_view가 상태 색에 곱한다.
## 새 고리 그림(2026-12-13 tools/pixelfx/src/fx/duskfall/status-loop.js): web 거미줄·vines 덩굴·drips 젖음·glow 강화(꼬리별)·mark 표식·veil 실명·sweat 공포.

const FX := {
	# SRD 기본 상태
	"blinded": ["st_blind", true], "charmed": ["st_charmed", true], "dominated": ["st_charmed", true], "confused": ["st_confused", true], "force_sphere": ["st_glow_arcane", false], "globe_warded": ["st_glow_arcane", false], "frightened": ["st_fear", true], "incapacitated": ["st_stunned", true],
	"paralyzed": ["st_stunned", true], "poisoned": ["st_poisoned", false], "restrained": ["st_bind", false], "stunned": ["st_stunned", true],
	"unconscious": ["st_sleep", true],
	# 환경
	"wet": ["st_wet", false], "chilled": ["st_slowed", false], "frozen": ["st_glow_cold", false], "electrocuted": ["st_stunned", true],
	"burning": ["st_burning", false], "acid": ["st_poisoned", false], "hobbled": ["st_slowed", false],
	# 주문
	"outlined": ["st_mark_holy", true], "slowed": ["st_slowed", true], "time_drag": ["st_slowed", true], "frost_stiff": ["st_glow_cold", false], "heavy_step": ["st_slowed", false], "miasma": ["st_poisoned", false], "war_cry": ["st_rage", false],
	"stiffening": ["st_slowed", false], "bled_dry": ["st_bleeding", false], "lured": ["st_charmed", true], "engulfed": ["st_poisoned", false], "wracked": ["st_poisoned", false], "sapped_strength": ["st_cursed", false], "swallowed": ["st_poisoned", false], "whelmed": ["st_wet", false], "rotting_curse": ["st_cursed", true], "enfeebled": ["st_cursed", false], "sanctuary_ward": ["st_glow_holy", false],
	"warded": ["st_glow_arcane", false], "protected_from_types": ["st_glow_arcane", false], "cursed": ["st_cursed", true],
	"hunters_marked": ["st_mark", true], "ensnared": ["st_vines", false], "barkskin": ["st_glow_nature", false], "seared": ["st_burning", false],
	"shining": ["st_glow_holy", false], "divine_favor": ["st_glow_holy", false], "heroism": ["st_glow_holy", false], "mocked": ["st_confused", true],
	"bone_chilled": ["st_cursed", false], "contagion_poisoned": ["st_poisoned", false], "innate_sorcery": ["st_glow_arcane", false],
	"hexed": ["st_mark_hex", true], "death_warded": ["st_glow_holy", false], "free_movement": ["st_glow_arcane", false], "nightmare": ["st_cursed", true],
	"acid_burn": ["st_poisoned", false], "fire_shield_warm": ["st_glow_fire", false], "fire_shield_chill": ["st_glow_cold", false],
	"dancing": ["st_confused", true], "tricksters_blessing": ["st_glow_arcane", false], "symbiotic_entity": ["st_glow_nature", false],
	"magic_awareness": ["st_glow_arcane", false], "bolstering_boon": ["st_glow_arcane", false], "holy_rebuke": ["st_glow_holy", false],
	"healing_radiance": ["st_glow_holy", false], "natures_wrath": ["st_vines", false], "abjured": ["st_fear", true], "countercharm": ["st_glow_arcane", false],
	"inquisitors_might": ["st_glow_lightning", false], "vow_of_enmity": ["st_mark", true], "righteous_clarity": ["st_glow_holy", false],
	"champion_challenged": ["st_mark_holy", true], "spiteful_suffering": ["st_cursed", true], "tides_of_chaos": ["st_glow_arcane", false],
	"surge_blur": ["st_glow_arcane", false], "surge_shield": ["st_glow_arcane", false], "ill_omen": ["st_fear", true], "crawling_gnaw": ["st_poisoned", false], "hexblades_curse": ["st_cursed", true],
	"divine_sense_active": ["st_glow_holy", false], "branded": ["st_mark_holy", true], "jolted": ["st_confused", true], "rime_mantle": ["st_glow_cold", false],
	"challenged_duel": ["st_mark", true], "maddened": ["st_confused", true], "enthralled": ["st_charmed", true], "phantasm": ["st_fear", true],
	"zealous": ["st_glow_fire", false], "thunder_echo": ["st_glow_lightning", false], "heated": ["st_glow_fire", false], "asleep": ["st_sleep", true],
	"hypnotized": ["st_charmed", true],
	# 전투
	"hamstrung": ["st_slowed", false], "reeling": ["st_confused", true], "crippled": ["st_slowed", false], "off_balance": ["st_confused", true],
	"bleeding": ["st_bleeding", false], "open_wound": ["st_bleeding", false], "raging": ["st_rage", false], "bardic_inspiration": ["st_glow_holy", false],
	"dazed": ["st_confused", true], "infernal_wound": ["st_bleeding", false], "pit_fiend_poison": ["st_poisoned", false], "distracted": ["st_confused", true],
	"goaded": ["st_mark", true], "feeble": ["st_cursed", false], "thorn_bound": ["st_vines", false], "panache_goaded": ["st_mark", true],
	"duplicity_distracted": ["st_confused", true], "bladesong": ["st_glow_arcane", false], "bladesong_greater": ["st_glow_arcane", false],
	"frenzy": ["st_rage", false], "incited": ["st_rage", false], "giants_rage": ["st_rage", false], "wholeness": ["st_glow_holy", false],
	"resonating_ki": ["st_glow_arcane", false], "fire_snake_fangs": ["st_glow_fire", false], "drunk": ["st_confused", true],
	"withered_healing": ["st_cursed", false], "baned": ["st_cursed", true],
	# 마법 물품(2026-12-25)
	"arcane_acuity": ["st_glow_arcane", false], "radiating_orb": ["st_glow_holy", false], "lightning_charges": ["st_glow_lightning", false],
	"force_conduit": ["st_glow_arcane", false], "built_heat": ["st_glow_fire", false], "unsteady": ["st_confused", true], "silenced": ["st_cursed", true],
	"ruptured": ["st_bleeding", false], "shade_cursed": ["st_cursed", true], "garroted": ["st_bleeding", false], "numbed": ["st_stunned", true],
	"laughing": ["st_confused", true], "ember_guard": ["st_glow_fire", false], "mirror_shell": ["st_glow_arcane", false], "incense_aura": ["st_glow_holy", false],
	"celestial_shot": ["st_glow_holy", false], "celestial_haste": ["st_glow_holy", false], "favour_fire": ["st_glow_fire", false],
	"favour_cold": ["st_glow_cold", false], "favour_lightning": ["st_glow_lightning", false],
	# 우두머리(boss.gd)
	"boss_ward": ["st_glow_holy", false], "oathless": ["st_rage", false], "lamp_oiled": ["st_glow_shadow", false],
}
## 앞 글자 → 효과(같은 갈래가 여럿인 상태 묶음)
const PREFIX := {"disease_": ["st_poisoned", false], "toxin_": ["st_poisoned", false], "rage_": ["st_rage", false], "wm_": ["st_glow_arcane", false],
	"starry_": ["st_glow_holy", false], "mantle_": ["st_glow_holy", false]}
## 원소가 뒤에 붙는 무기·몸 강화(transmuters_stone_fire·elemental_edge_cold·elemental_cleaver_acid) → 그 원소 빛
const ELEMENT_PREFIX := ["transmuters_stone_", "absorbed_", "elemental_edge_", "elemental_cleaver_"]
const ELEMENT_GLOW := {"fire": "st_glow_fire", "cold": "st_glow_cold", "lightning": "st_glow_lightning", "acid": "st_glow_nature",
	"thunder": "st_glow_lightning", "speed": "st_glow_arcane", "radiant": "st_glow_holy", "necrotic": "st_glow_shadow", "poison": "st_glow_nature"}
## 다음 무기 명중을 기다리는 강타(_ready) → 이름에 든 원소 낱말의 빛(없으면 신성)
const READY_WORDS := {"searing": "st_glow_fire", "thunderclap": "st_glow_lightning", "wrath": "st_glow_lightning", "mind": "st_glow_arcane",
	"exile": "st_glow_arcane", "ensnaring": "st_glow_nature"}
## 일부러 고리 효과가 없는 상태(장부·자세·무기 코팅·다른 그림이 맡음 — 투명은 반투명 몸, 엎드림은 눕는 자세, 날기는 높이)
const QUIET := ["polymorphed", "name_held", "vow_strike", "vow_shield", "vow_rise", "invisible", "prone", "petrified", "coated_weapon", "flying", "levitating", "ethereal", "spider_climbing", "water_walking",
	"water_breathing", "divine_sensed", "banished", "feasted", "surge_teleport", "vow_of_enmity_self", "feigning_death",
	"surprised", "winded", "weak_grip", "disarmed", "armor_unproficient", "encumbered", "heavily_encumbered", "wild_shaped", "heroic_inspiration",
	"reactionless", "evasive_footwork", "spurred", "defensive_flourish", "frenzied_strain", "dirty_advantage", "shadow_stepped",
	"life_of_the_party", "relentless_avenger", "vigilant",
	"momentum", "gale_step", "mind_edge", "clockwork_linked", "giant_form", "arcane_battery", "life_essence", "force_rounds", "weapon_revealed",
	"rusted", "scarlet_1", "scarlet_2", "scarlet_3"]
## 몸 색(곱하기): 얼음·돌·껍질·흐릿함
const TINT := {"name_taken": Color(0.62, 0.66, 0.78, 0.5), "frozen": Color(0.7, 0.88, 1.15), "petrified": Color(0.62, 0.62, 0.64), "stiffening": Color(0.8, 0.8, 0.82), "rusted": Color(1.0, 0.82, 0.68), "barkskin": Color(0.92, 0.82, 0.68),
	"chilled": Color(0.88, 0.96, 1.08), "ethereal": Color(0.85, 0.9, 1.1, 0.5), "surge_blur": Color(1, 1, 1, 0.7)}


## 상태 → [효과, 머리 위] (없으면 [])
static func fx_for(id: String) -> Array:
	if FX.has(id):
		return FX[id]
	if id.begins_with("coat_"):
		return []
	for p: String in PREFIX:
		if id.begins_with(p):
			return PREFIX[p]
	for p: String in ELEMENT_PREFIX:
		if id.begins_with(p) and ELEMENT_GLOW.has(id.trim_prefix(p)):
			return [ELEMENT_GLOW[id.trim_prefix(p)], false]
	if id.ends_with("_ready"):
		for w: String in READY_WORDS:
			if id.begins_with(w):
				return [READY_WORDS[w], false]
		return ["st_glow_holy", false]
	return []


## 일부러 효과가 없는 상태인가(코팅 coat_*도)
static func is_quiet(id: String) -> bool:
	return id in QUIET or id.begins_with("coat_")


## 생물의 몸 색(걸린 상태의 TINT를 곱함 — 없으면 흰색)
static func body_tint(c: Object) -> Color:
	var col := Color.WHITE
	for id: String in TINT:
		if c.has_condition(id):
			var t: Color = TINT[id]
			col = Color(col.r * t.r, col.g * t.g, col.b * t.b, col.a * t.a)
	return col
