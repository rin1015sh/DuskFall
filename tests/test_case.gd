extends RefCounted
## 테스트 바탕. tests/test_*.gd는 이 파일을 상속하고 test_로 시작하는 메서드를 둔다.
## 실행기는 tests/run_all.gd.

var failures: PackedStringArray = []
## 실행기가 넣어 준다. 오토로드는 tree.root.get_node("RulesDB")처럼 찾는다.
var tree: SceneTree

const CreatureScript := preload("res://scripts/rules/creature.gd")
var _owned: Array[Node] = []


## 테스트용 생물을 만든다. 테스트가 끝나면 실행기가 cleanup()으로 지운다.
func make_creature(values: Dictionary = {}) -> Node:
	var c: Node = CreatureScript.new()
	c.setup(values)
	_owned.append(c)
	return c


const GridWorldScript := preload("res://scripts/rules/grid_world.gd")
const SurfaceSystemScript := preload("res://scripts/rules/surface_system.gd")


## 테스트가 끝나면 지울 노드로 등록한다.
func own(n: Node) -> Node:
	_owned.append(n)
	return n


## 글자 지도로 격자를 만든다('#' 벽, 숫자 = 높이).
func make_grid(rows: Array, material: String = "stone") -> Node:
	return own(GridWorldScript.new().setup_from_rows(rows, material))


func make_surfaces(grid: Node) -> Node:
	return own(SurfaceSystemScript.new().setup(grid))


const ReactionQueueScript := preload("res://scripts/rules/reaction_queue.gd")
const TurnManagerScript := preload("res://scripts/rules/turn_manager.gd")


## 전투용 세계: {"grid", "surfaces", "reactions", "turns"}
func make_world(rows: Array, material: String = "stone") -> Dictionary:
	var g := make_grid(rows, material)
	var w := {"grid": g, "surfaces": make_surfaces(g)}
	own(ReactionQueueScript.new().setup(w))
	own(TurnManagerScript.new().setup(w))
	return w


## 실행기가 테스트마다 부른다. 같은 시드로 시작해 결과가 늘 같다.
func before_each() -> void:
	Dice.set_seed(12345)


func cleanup() -> void:
	Dice.clear_forced()
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	for id: Variant in Sp.instances.keys():
		Sp.end_instance(id)  # 끝날 때 할 일(EventBus 연결 해제 등)을 돌린다
	Sp.instances.clear()
	for n in _owned:
		if is_instance_valid(n):
			n.free()
	_owned.clear()


func assert_true(cond: bool, msg: String = "") -> void:
	if not cond:
		_fail("참이어야 한다", msg)


func assert_false(cond: bool, msg: String = "") -> void:
	if cond:
		_fail("거짓이어야 한다", msg)


func assert_eq(actual: Variant, expected: Variant, msg: String = "") -> void:
	if not _same(actual, expected):
		_fail("기댓값 %s, 실제 %s" % [var_to_str(expected), var_to_str(actual)], msg)


## 소수 비교(확률 등).
func assert_near(actual: float, expected: float, tolerance: float = 0.0001, msg: String = "") -> void:
	if absf(actual - expected) > tolerance:
		_fail("기댓값 %s ± %s, 실제 %s" % [expected, tolerance, actual], msg)


## 오류 목록에 text를 포함한 줄이 있는지.
func assert_any_contains(lines: PackedStringArray, text: String, msg: String = "") -> void:
	for line in lines:
		if line.contains(text):
			return
	_fail("'%s'를 포함한 줄이 없다: %s" % [text, str(lines)], msg)


func _same(a: Variant, b: Variant) -> bool:
	if typeof(a) in [TYPE_INT, TYPE_FLOAT] and typeof(b) in [TYPE_INT, TYPE_FLOAT]:
		return float(a) == float(b)
	return typeof(a) == typeof(b) and a == b


func _fail(what: String, msg: String) -> void:
	failures.append(what if msg == "" else "%s — %s" % [msg, what])


## 예전 추천 빌드 장비(2026-11-30 BG3 시작 장비로 바꾸기 전) — 장비가 아니라 규칙을 시험하는 테스트의 준비물(룰북 예시 전투의 AC 등).
## 게임 데이터(클래스 default_build)는 BG3 시작 장비다(tests/test_equipment_slots.gd).
const LEGACY_GEAR := {
	"barbarian": ["", false, "greataxe", "", "handaxe"], "bard": ["leather_armor", false, "dagger", "", "light_crossbow"],
	"cleric": ["chain_mail", true, "mace", "", "light_crossbow"], "druid": ["leather_armor", true, "quarterstaff", "", "sling"],
	"fighter": ["chain_mail", true, "longsword", "", "javelin"], "monk": ["", false, "quarterstaff", "", "dart"],
	"paladin": ["chain_mail", true, "longsword", "", "javelin"], "ranger": ["studded_leather_armor", false, "shortsword", "scimitar", "longbow"],
	"rogue": ["leather_armor", false, "shortsword", "dagger", "shortbow"], "sorcerer": ["", false, "dagger", "", "light_crossbow"],
	"warlock": ["leather_armor", false, "sickle", "", "light_crossbow"], "wizard": ["", false, "quarterstaff", "", "dagger"],
}


func legacy_spec(class_id: String, level: int = 1) -> Dictionary:
	var spec: Dictionary = preload("res://scripts/rules/character_builder.gd").default_spec(class_id, level)
	if LEGACY_GEAR.has(class_id):
		var g: Array = LEGACY_GEAR[class_id]
		spec["armor"] = g[0]
		spec["shield"] = g[1]
		spec["weapons"] = {"melee": {"main": g[2], "off": g[3]}, "ranged": {"main": g[4]}}
	return spec
