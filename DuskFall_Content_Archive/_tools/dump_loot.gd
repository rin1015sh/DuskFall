extends SceneTree
## 스폰마다 실제로 지니게 되는 것(시드가 맵·스폰 이름으로 정해져 있어 매번 같다)과 전투 수치를 엔진에서 뽑는다. 게임 파일은 읽기만 한다.
## godot --headless --path <게임 폴더> -s <이 파일> -- --out=<파일>
var _done := false

func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	var path := ""
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			path = a.substr(6)
	var db := root.get_node("RulesDB")
	var WB: Variant = load("res://scripts/rules/world_builder.gd")
	var PP: Variant = load("res://scripts/rules/pickpocket.gd")
	var MF: Variant = load("res://scripts/rules/monster_factory.gd")
	var Loot: Variant = load("res://scripts/rules/loot.gd")
	var out := {}
	for id: String in db.ids("map"):
		if id == "test_arena":
			continue
		var b: Dictionary = WB.build(id, {})
		var w: Dictionary = b["world"]
		var cs := {}
		for c: Node in w["grid"].creatures():
			cs[str(c.name)] = c
		for s: String in w["held_spawns"]:
			cs[s] = w["held_spawns"][s]["c"]
		var rec := {}
		for s: String in cs:
			var c: Node = cs[s]
			if not c.has_meta("monster"):
				continue
			var pick := {}
			if c.team == "neutral" and c.creature_type == "humanoid" and not PP.entry_for(c).is_empty():
				pick = PP.pockets(c)
			rec[s] = {"inv": c.inventory.duplicate(), "pocket": not pick.is_empty(), "hp": c.hp, "ac": c.ac()}
		var waves := {}
		for e: Dictionary in db.entries("encounter"):
			if str(e["map"]) != id:
				continue
			var i := 0
			for wv: Dictionary in e.get("waves", []):
				var j := 0
				for f: Dictionary in wv.get("foes", []):
					var m: Node = MF.spawn(str(f["monster"]), "enemy")
					m.name = _wave_name(e, i, j)
					Loot.roll(id, m)
					waves[str(m.name)] = {"encounter": e["id"], "monster": f["monster"], "inv": m.inventory.duplicate()}
					j += 1
				i += 1
		out[id] = {"spawns": rec, "waves": waves}
	var fa := FileAccess.open(path, FileAccess.WRITE)
	fa.store_string(JSON.stringify(out, "", true))
	fa.close()
	print("끝 ", out.size())
	return true

func _wave_name(e: Dictionary, i: int, j: int) -> String:
	return "%s_w%d_%d" % [e["id"], i, j]
