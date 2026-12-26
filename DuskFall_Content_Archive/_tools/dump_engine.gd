extends SceneTree
## 엔진이 실제로 읽어 들인 데이터(집 도면을 편 맵·칸 표·종류별 id 목록)를 JSON으로 뽑는다. 게임 파일은 읽기만 한다.
## godot --headless --path <게임 폴더> -s <이 파일> -- --out=<폴더>
var _done := false

func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	var out := ""
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--out="):
			out = a.substr(6)
	var db := root.get_node("RulesDB")
	var kinds := {}
	for k: String in db._entries:
		kinds[k] = db._entries[k].keys()
	_w(out + "/engine_ids.json", kinds)
	var gen := {}
	for e: Dictionary in db.entries("item"):
		gen[e["id"]] = {"name": e.get("name", {}), "category": e.get("category", e.get("type", "")), "value": e.get("value", e.get("price", 0))}
	_w(out + "/engine_items.json", gen)
	var ML: Variant = load("res://scripts/rules/map_loader.gd")
	var MC: Variant = load("res://scripts/rules/map_check.gd")
	var WB: Variant = load("res://scripts/rules/world_builder.gd")
	for id: String in db.ids("map"):
		var m: Dictionary = db.get_entry("map", id)
		# test_arena는 테스트 코드가 monster_for로 몬스터를 넣어 주는 맵이라 그대로는 지어지지 않는다 — 같은 방법으로 고블린 전사를 넣는다
		var opts := {"monster_for": func(sid: String, mid: String) -> String: return mid if mid != "" or sid in ["fighter", "cleric", "rogue", "wizard"] else "goblin_warrior"} if id == "test_arena" else {}
		var b: Dictionary = WB.build(id, opts)
		var g: Node = b["world"]["grid"]
		var chk: Dictionary = MC.run(g, m)
		var w := 0
		var h := 0
		for c: Vector2i in g.all_cells():
			w = maxi(w, c.x + 1)
			h = maxi(h, c.y + 1)
		var hs: Array = []
		var mv: Array = []
		var rc: Array = []
		var sf := {}
		var zn := {}
		var fl := {}
		for y in h:
			var a := ""
			var bb := ""
			var r := ""
			for x in w:
				var c := Vector2i(x, y)
				var ht: int = g.height(c)
				a += char(clampi(ht, -10, 60) + 48 + 10)
				bb += "#" if g.has_flag(c, "wall") else ("x" if g.has_flag(c, "impassable") else ("o" if g.blocks_movement(c) else "."))
				r += "1" if chk["reached"].has(c) else "0"
				var s: String = g.surface_id(c)
				if s != "":
					if not sf.has(s):
						sf[s] = []
					sf[s].append([x, y])
				for z: String in g.zones(c):
					if not zn.has(z):
						zn[z] = []
					zn[z].append([x, y])
				if g.has_flag(c, "climb"):
					if not fl.has("climb"):
						fl["climb"] = []
					fl["climb"].append([x, y])
			hs.append(a)
			mv.append(bb)
			rc.append(r)
		for k: String in ["layers", "movers", "legend", "flags", "stamps"]:
			m.erase(k)
		var art: Dictionary = m.get("art", {})
		var blds: Array = art.get("buildings", [])
		m["art"] = {"buildings": blds}
		_w("%s/map_%s.json" % [out, id], {"id": id, "w": w, "h": h, "map": m, "height": hs, "block": mv, "reach": rc, "surface": sf, "zone_cells": zn, "climb": fl.get("climb", []),
			"unreached": chk["unreached"].map(func(t: Array) -> Array: return [t[0], [t[1].x, t[1].y]]), "isolated": chk["isolated"], "big_blocked": chk.get("big_blocked", []).map(func(t: Array) -> Array: return [t[0], [t[1].x, t[1].y]]), "examines_n": b["world"]["examines"].size()})
		print("map ", id, " ", w, "x", h)
		for n: Variant in b["nodes"]:
			if is_instance_valid(n):
				n.free()
	quit()
	return true

func _w(p: String, v: Variant) -> void:
	var f := FileAccess.open(p, FileAccess.WRITE)
	f.store_string(JSON.stringify(v))
	f.close()
