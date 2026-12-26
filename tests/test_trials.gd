extends "res://tests/test_case.gd"
## 「해 없는 시험」(2026-12-26 — trials.gd, 맵 sunless_trial): 움직이는 등불·보이지 않는 다리·네 사람의 무게·거울 속의 나·제단

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Exploration := preload("res://scripts/rules/exploration.gd")
const Trials := preload("res://scripts/rules/trials.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const Plates := preload("res://scripts/rules/plates.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Quests := preload("res://scripts/rules/quests.gd")


func _enter() -> Dictionary:
	var b := WorldBuilder.build("sunless_trial", {})
	var w: Dictionary = b["world"]
	for n: Node in b["nodes"]:
		own(n)
	w["map_id"] = "sunless_trial"
	var ex: Node = own(Exploration.new())
	ex.setup(w, b["party"])
	ex.live = true
	return {"w": w, "ex": ex, "party": b["party"], "g": w["grid"]}


func _at(e: Dictionary, x: int, y: int) -> void:
	e["g"].move_creature(e["ex"].leader, Vector2i(x, y))
	e["ex"].pos.clear()


func test_lamp_light_sends_you_back() -> void:
	var e := _enter()
	var w: Dictionary = e["w"]
	var lead: Node = e["ex"].leader
	var lamp: Dictionary = Trials.find(w, "tl_lamp_b")
	w["trial_clock"] = 0.0
	var at := Vector2i(Trials.lamp_at(w, lamp).round())
	_at(e, at.x, at.y)
	assert_true(Trials.lit(w, lamp, at))
	e["ex"].advance(0.01)
	var back := Vector2i(int(lamp["back"][0]), int(lamp["back"][1]))
	assert_true(e["g"].distance(e["g"].cell_of(lead), back) <= 2, "들머리로")
	for c: Node in e["party"]:
		assert_true(e["g"].distance(e["g"].cell_of(c), back) <= 4, "일행도 함께: " + str(c.name))
	assert_eq(lead.hp, lead.hp_max, "다치지는 않는다")
	# 벽감은 안전하다(등불이 한 바퀴 도는 동안)
	_at(e, 8, 24)
	for i in 300:
		e["ex"].advance(0.1)
	assert_eq(e["g"].cell_of(lead), Vector2i(8, 24), "벽감에는 빛이 닿지 않는다")
	# 투명하면 지나간다
	lead.apply_condition("invisible", 10, lead)
	_at(e, at.x, at.y)
	w["trial_clock"] = 0.0
	e["ex"].advance(0.01)
	assert_eq(e["g"].cell_of(lead), at)
	lead.remove_condition("invisible")
	# 감개를 부수면 꺼진다
	w["surfaces"].break_object(Vector2i(15, 20))
	assert_true(Trials.is_out(w, lamp), "감개가 부서지면 꺼진다")
	e["ex"].advance(0.01)
	assert_eq(e["g"].cell_of(lead), at)


## 때를 맞추면 걸어서 지날 수 있다: 칸 × 시각을 넓혀 가며 들머리에서 빛 조각 옆까지
func test_shadow_walk_can_be_walked() -> void:
	var e := _enter()
	var w: Dictionary = e["w"]
	var g: Node = e["g"]
	var dt := 0.3  # 한 칸 걷는 시간보다 넉넉하게(걸음 4칸/초)
	var lamps := ["tl_lamp_a", "tl_lamp_b", "tl_lamp_c"].map(func(i: String) -> Dictionary: return Trials.find(w, i))
	for c: Node in e["party"]:
		g.remove(c)
	var now := {Vector2i(16, 26): true}
	var won := -1.0
	for k in 400:
		w["trial_clock"] = k * dt
		var nxt := {}
		for c: Vector2i in now:
			for dy in [-1, 0, 1]:
				for dx in [-1, 0, 1]:
					var n: Vector2i = c + Vector2i(dx, dy)
					if nxt.has(n) or (n != c and not g.can_step(c, n)):
						continue
					if lamps.any(func(l: Dictionary) -> bool: return Trials.lit(w, l, n)):
						continue
					nxt[n] = true
		now = nxt
		if now.has(Vector2i(2, 15)):
			won = k * dt
			break
	assert_true(won > 0.0, "빛을 피해 닿을 수 있다")
	assert_true(won > 8.0, "그냥 뛰어서는 못 간다: %.1f초" % won)


func test_unseen_floor() -> void:
	var e := _enter()
	var w: Dictionary = e["w"]
	var lead: Node = e["ex"].leader
	e["ex"].live = false
	var veil: Dictionary = Trials.find(w, "tl")
	var path: Array = veil["path"].map(func(a: Array) -> Vector2i: return Vector2i(int(a[0]), int(a[1])))
	_at(e, path[0].x, path[0].y + 1)
	for c: Vector2i in path:
		assert_eq(e["ex"].move_to(lead, c), 1, str(c))
		assert_eq(e["g"].cell_of(lead), c, "별을 따라 걷는다")
	assert_true(w["flags"].has("veil_tl_%d_%d" % [path[3].x, path[3].y]), "디딘 자리는 남는다")
	# 드러난 길로 되돌아가는 클릭은 길 찾기가 안전한 칸만 고른다
	assert_true(e["ex"].move_to(lead, path[0]) >= path.size() - 1)
	assert_eq(e["g"].cell_of(lead), path[0])
	# 헛디디면 떨어진다
	var hp: int = lead.hp
	e["ex"].move_to(lead, Vector2i(path[0].x + 2, path[0].y))
	assert_true(e["g"].distance(e["g"].cell_of(lead), Vector2i(int(veil["back"][0]), int(veil["back"][1]))) <= 2)
	assert_true(lead.hp < hp and lead.hp >= 1)
	# 물건을 놓아 본다
	var probe := Vector2i(33, 17)
	assert_false(probe in path)
	e["g"].place_object(probe, {"id": "pile", "loot": {"dagger": 1}, "blocks_movement": false, "material": "wood", "hp": 1})
	Plates.update(w)
	assert_true(e["g"].object_at(probe).is_empty(), "허공은 물건을 받지 않는다")
	w["flags"].erase("veil_tl_%d_%d" % [path[5].x, path[5].y])
	e["g"].place_object(path[5], {"id": "pile2", "loot": {"dagger": 1}, "blocks_movement": false, "material": "wood", "hp": 1})
	Plates.update(w)
	assert_true(w["flags"].has("veil_tl_%d_%d" % [path[5].x, path[5].y]), "길이면 드러난다")


func test_weight_of_four_with_people_or_jars() -> void:
	var e := _enter()
	var w: Dictionary = e["w"]
	var g: Node = e["g"]
	w.get_or_add("flags", {})
	var spots: Array = w["plates"].map(Plates.cell_of)
	assert_eq(spots.size(), 4)
	for i in 3:
		g.move_creature(e["party"][i], spots[i])
	Plates.update(w)
	assert_false(w["flags"].has("tl_pressed"), "셋으로는 모자란다")
	g.move_creature(e["party"][0], Vector2i(8, 37))
	g.move_creature(e["party"][3], spots[3])
	Plates.update(w)
	assert_false(w["flags"].has("tl_pressed"), "함께 서야 한다")
	g.place_object(spots[0], {"id": "jar", "material": "stone", "hp": 10, "weight_kg": 14.0, "blocks_movement": true})
	Plates.update(w)
	assert_true(w["flags"].has("tl_pressed"))
	assert_false(g.blocks_movement(Vector2i(8, 33)), "창살이 열린다")


func test_mirror_gives_back_what_you_give() -> void:
	var e := _enter()
	var w: Dictionary = e["w"]
	var lead: Node = e["ex"].leader
	_at(e, 38, 38)
	var d: RefCounted = Dialogue.start(w, "trial_mirror", lead, null)
	assert_false(d.options().any(func(o: Dictionary) -> bool: return str(d.node()["options"][o["index"]].get("goto", "")) == "lay"), "답은 알아내야 보인다")
	d.choose(3, {})
	var me: Node = null
	for c: Node in w["grid"].creatures():
		if c.has_cap("mirrored"):
			me = c
	assert_true(me != null, "거울에서 걸어 나온다")
	assert_eq(me.get_meta("look_of"), lead, "앞장선 사람의 모습")
	assert_eq(me.team, "enemy")
	lead.hp = lead.hp_max
	var r := Resolver.apply_damage(me, [{"amount": 3, "damage_type": "slashing"}], {"attacker": lead})
	assert_eq(lead.hp, lead.hp_max - int(r["total"]), "때린 만큼 다친다")
	w["turns"].round_number = 2
	Trials.round_start(w)
	assert_eq(me.team, "enemy", "방금 때렸다")
	Trials.round_start(w)
	assert_eq(me.team, "neutral", "먼저 그만두는 쪽이 이긴다")
	assert_true(w["flags"].has("tl_mirror_done"))


func test_four_shards_open_the_altar() -> void:
	var e := _enter()
	var w: Dictionary = e["w"]
	w["flags"] = {"tl_mirror_done": true}
	var g: Node = e["g"]
	g.remove_object(Vector2i(8, 33))  # 압력판은 다른 시험에서 본다
	for id: String in ["tl_shard_shadow", "tl_shard_star", "tl_shard_weight", "tl_shard_mirror"]:
		assert_false(w["flags"].has("tl_open"))
		for y in g.size.y:
			for x in g.size.x:
				if str(g.object_at(Vector2i(x, y)).get("id", "")) == id:
					var stand := Vector2i.ZERO
					for q: Vector2i in [Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, -1)]:
						if not g.blocks_movement(Vector2i(x, y) + q) and g.creature_at(Vector2i(x, y) + q) == null:
							stand = Vector2i(x, y) + q
					_at(e, stand.x, stand.y)
					Levers.pull(w, Vector2i(x, y), e["ex"].leader)
	assert_true(w["flags"].has("tl_open"))
	Quests.apply_flags(w)
	assert_false(g.blocks_movement(Vector2i(23, 14)) or g.blocks_movement(Vector2i(24, 14)), "북쪽 문")
	var d: RefCounted = Dialogue.start(w, "trial_end", e["ex"].leader, null)
	d.choose(1, {})
	d.choose(0, {})
	assert_true(w["flags"].has("tl_prize"))
	assert_true(load("res://scripts/rules/interact.gd").count(w, "starsilver_greatsword", e["ex"].leader) == 1)


## 맵 movers의 custom 그물 파일과 함수가 정말 그려지는가(파일이 안 읽히면 화면에서 조용히 사라진다)
func test_every_custom_mover_builds() -> void:
	var seen := {}
	for m: Dictionary in RulesDB.entries("map"):
		for d: Dictionary in m.get("movers", []):
			var key := "%s.%s" % [d.get("file", ""), d.get("fn", "")]
			if str(d["kind"]) != "custom" or seen.has(key):
				continue
			seen[key] = true
			var g: GDScript = load("res://scenes/battle/%s.gd" % str(d["file"]))
			assert_true(g != null and g.can_instantiate(), key)
			if g != null and g.can_instantiate():
				var o: Object = g.new()
				o.call(str(d["fn"]), d)
				assert_false((o.call("commit_all") as Dictionary).is_empty(), key + " 그물이 비었다")
	assert_true(seen.size() > 5)
