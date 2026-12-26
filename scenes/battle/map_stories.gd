extends Node
## 이야기 흔적(2026-12-22 그래픽 전면 개선 E — 그림만, 규칙과 무관):
## 1) 맵 `art.stories`: [{"scene": SCENES 키, "at": [x, y], "flip": bool, "when": ["깃발", "!깃발"], "note_ko"}] — 있던 일을 말해 주는 작은 묶음.
##    when은 대화 조건과 같은 식(Dialogue.requires_met) — 플레이어가 한 일에 따라 나타나거나 사라진다(깃발이 바뀌면 다시 맞춘다).
## 2) 전투 흔적: 다친 자리의 핏자국·불에 그을린 바닥·쓰러진 자리의 부러진 무기가 그 맵을 떠날 때까지 남는다(저장하지는 않는다).
## 길을 막는 것처럼 보이면 안 되므로 바닥 무늬와 무릎 아래 낮은 것만 쓴다(test_map_stories).

const Kit3D := preload("res://scenes/kit/kit3d.gd")
const V := preload("res://scenes/battle/view3d.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const StillPetals := preload("res://scenes/battle/still_petals.gd")
const MAX_TRACES := 60
const NO_BLOOD := ["undead", "construct", "elemental"]
## [그림, 변형, 동쪽(칸), 남쪽(칸)]
const SCENES := {
	"last_stand": [["blood_pool", "dried", 0.1, 0.2], ["planted_sword", "broken", 0.0, 0.0], ["broken_weapon", "shield", 0.7, 0.35], ["broken_weapon", "helmet", -0.6, 0.4], ["blood_trail", "straight", 1.3, 0.2], ["footprints", "bloody_fade", 2.1, 0.1]],
	"arrow_volley": [["broken_weapon", "arrows", -0.6, -0.4], ["broken_weapon", "arrows", 0.7, 0.3], ["blood_splat", "drops", 0.2, 0.0], ["abandoned_things", "boot", 0.9, -0.5], ["drag_marks", "a", -0.9, 0.7]],
	"family_fled": [["abandoned_things", "bundle", 0.0, 0.0], ["item_cloth", "rag", 0.7, 0.35], ["abandoned_things", "boot", -0.6, 0.45], ["abandoned_things", "bucket", -0.9, -0.3], ["footprints", "dust", 1.5, 0.1], ["footprints", "dust", 2.4, 0.2]],
	"night_watch": [["bedroll", "used", -0.7, 0.0], ["cooking_pot", "cold", 0.5, 0.25], ["ash_pile", "", 0.5, 0.45], ["bottle_shards", "brown", 1.0, -0.2], ["straw_scatter", "a", -0.2, 0.5]],
	"wayside_grave": [["moss_patch", "", 0.0, 0.35], ["planted_sword", "b", 0.0, -0.1], ["offerings", "flowers", -0.45, 0.4], ["candles", "stubs", 0.5, 0.45]],
	"refugee_grave": [["headstone", "leaning", 0.0, -0.45], ["road_patch", "dirt", 0.0, 0.2], ["offerings", "flowers", 0.4, -0.1]],
	"opened_grave": [["open_grave", "b", 0.0, 0.1], ["headstone", "leaning", 0.0, -0.65]],
	"tithe_taken": [["sack", "open", 0.0, 0.0], ["abandoned_things", "coins", 0.55, 0.35], ["papers", "a", -0.7, 0.35], ["papers", "b", -0.3, 0.75], ["drag_marks", "b", 1.4, 0.2]],
	"burnt_out": [["scorch", "blast", 0.0, 0.1], ["debris_wood", "splinters", 0.5, 0.0], ["ash_pile", "", -0.4, 0.3], ["debris_wood", "planks", -0.8, -0.4], ["scorch", "a", 1.3, 0.5]],
	"quiet_prayer": [["offerings", "candles", 0.0, 0.0], ["offerings", "cloth", -0.6, 0.25], ["wax_drips", "", 0.1, 0.4], ["offerings", "flowers", 0.6, 0.2]],
	"dragged_off": [["blood_pool", "dried_b", 0.0, 0.0], ["blood_trail", "curved", 0.9, 0.3], ["drag_marks", "curved", 1.7, 0.5], ["bones", "scatter_a", -0.6, 0.4]],
	"scavenged": [["bones", "ribcage", 0.0, 0.0], ["skull", "side", 0.6, 0.3], ["broken_armor", "pieces", -0.7, 0.3], ["backpack", "opened", -0.2, -0.6]],
	"stopped_dusk": [["abandoned_things", "satchel", 0.0, 0.0], ["footprints", "dust", -0.9, 0.1], ["footprints", "dust", -1.8, 0.0], ["dust", "", 0.5, 0.3]],
	"still_petals": [],
	"fallen_step": [["rubble", "scatter", -0.4, 0.3], ["rubble", "small", 0.0, 0.0], ["rubble", "small_b", 0.8, 0.3], ["rock", "small_a", -0.8, -0.3], ["rock", "small_b", 0.4, -0.4]],
	"sat_together": [["offerings", "flowers", -1.4, 0.6], ["footprints", "dust", -2.2, 1.6], ["footprints", "dust", -2.4, 2.6]],
	"settled_in": [["bedroll", "rolled", -0.7, -0.1], ["cooking_pot", "stew", 0.4, 0.1], ["item_cloth", "folded", -0.1, 0.5], ["sack", "full", 1.0, -0.3]],
}

var view: Node3D
var world: Dictionary
var _made := {}      # 번호 → [Node3D]
var _sig := -1
var _traces: Array[Node3D] = []
var _fresh: Dictionary = {}  # 칸 → 겹친 흔적 수
var _t := 0.0


func setup(v: Node3D, w: Dictionary) -> void:
	view = v
	world = w
	name = "map_stories"
	refresh()
	EventBus.on_damage_taken.connect(_on_damage)
	EventBus.on_hp_zero.connect(_on_down)


func _process(delta: float) -> void:
	_t += delta
	if _t > 1.0:
		_t = 0.0
		refresh()


## 깃발이 달라졌으면 묶음을 다시 맞춘다
func refresh() -> void:
	var sig := hash(world.get("flags", {}))
	if sig == _sig or view == null:
		return
	_sig = sig
	var list: Array = view.art().get("stories", [])
	for i in list.size():
		var want: bool = Dialogue.requires_met(world, list[i].get("when", []))
		if want and not _made.has(i):
			_made[i] = _build(list[i])
		elif not want and _made.has(i):
			for n: Node3D in _made[i]:
				n.queue_free()
			_made.erase(i)


func _build(d: Dictionary) -> Array:
	var out := []
	var at := Vector2(float(d["at"][0]) + 0.5, float(d["at"][1]) + 0.5)
	var flip := bool(d.get("flip", false))
	if d["scene"] == "still_petals":  # 멈춘 꽃잎(그림만 — 규칙이 있는 자리는 표면 slow_time)
		return StillPetals.decor(view, Vector2i(int(d["at"][0]), int(d["at"][1])))
	for it: Array in SCENES[d["scene"]]:
		var n := _place(it[0], it[1], at + Vector2(-float(it[2]) if flip else float(it[2]), float(it[3])), flip)
		if n != null:
			out.append(n)
	return out


func _place(id: String, v: String, p: Vector2, flip: bool) -> Node3D:
	var c := Vector2i(p.floor())
	if not view.grid.in_bounds(c) or view.grid.has_flag(c, "wall") or view.grid.surface_id(c).contains("water"):
		return null
	var n: Node3D = Kit3D.make(view.kit, id, v, {"flip": flip})
	n.position = Vector3(p.x, view.ground_at(p) + (V.LIFT if String(n.get_meta("kit_layer", "")) == "decal" else 0.0), p.y)
	Kit3D.tint(n, view._tint(c))
	view.sorted.add_child(n)
	return n


# ── 전투 흔적 ──────────────────────────────────────
var fx: Node  # vfx.gd(battle_scene이 넣음 — 칼·화살이 닿는 때를 안다)


## 흔적은 그림이 닿을 때 남긴다(판정은 바로 끝난다 — 맞기 전에 피가 먼저 보이던 것, 2026-12-23)
func _when_hit(t: Node, extra: float, f: Callable) -> void:
	if fx == null or not is_instance_valid(fx):
		f.call()
		return
	(func() -> void: fx._later(fx.hold_left(t) + extra, f)).call_deferred()


func _trace(id: String, v: String, c: Vector2i, spread: float) -> void:
	if view == null or not view.grid.in_bounds(c) or int(_fresh.get(c, 0)) >= 2:
		return  # 한 칸에 두 겹까지(붉은 판으로 덮이지 않게)
	_fresh[c] = int(_fresh.get(c, 0)) + 1
	var p := Vector2(c) + Vector2(0.5, 0.5) + Vector2(randf() - 0.5, randf() - 0.5) * spread
	var n := _place(id, v, p, randf() < 0.5)
	if n == null:
		return
	n.set_meta("trace_cell", c)
	_traces.append(n)
	while _traces.size() > MAX_TRACES:
		var old: Node3D = _traces.pop_front()
		if is_instance_valid(old):
			_fresh[old.get_meta("trace_cell")] = int(_fresh.get(old.get_meta("trace_cell"), 1)) - 1
			old.queue_free()


func _on_damage(info: Dictionary) -> void:
	var t: Variant = info.get("target")
	var amount := int(info.get("amount", 0))
	if not (t is Node) or amount < 4 or not world["grid"].has_creature(t):
		return
	var kinds: Dictionary = info.get("result", {}).get("by_type", {})
	var c: Vector2i = world["grid"].cell_of(t)
	if kinds.has("fire"):
		_when_hit(t, 0.0, func() -> void: _trace("scorch", ["a", "b"][randi() % 2], c, 0.4))
	elif (kinds.has("slashing") or kinds.has("piercing") or kinds.has("bludgeoning")) and not str(t.creature_type) in NO_BLOOD:
		_when_hit(t, 0.0, func() -> void: _trace("blood_splat", "c" if amount >= 10 else "drops", c, 0.8))


func _on_down(info: Dictionary) -> void:
	var c: Variant = info.get("creature")
	if not (c is Node) or not world["grid"].has_creature(c) or c.team == "party":
		return
	var cell: Vector2i = world["grid"].cell_of(c)
	match str(c.creature_type):
		"undead":
			_when_hit(c, 0.4, func() -> void: _trace("dust", "", cell, 0.2))
		"humanoid", "giant":
			_when_hit(c, 0.4, func() -> void: _trace("broken_weapon", ["sword", "shield", "axe", "spear"][randi() % 4], cell, 0.9))
