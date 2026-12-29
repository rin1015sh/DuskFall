extends SceneTree
## 소품끼리 서로 파고든 자리 찾기(2026-12-29): 모든 맵의 소품·물체를 실제로 놓이는 자리(prop_order.plan 뒤)에 두고, 몸통이 겹치는 쌍을 센다(--feet = 발밑끼리만).
##   godot --headless --path . -s res://tools/prop_overlap.gd [-- --map=<id>] [--list] [--feet]

const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const Stamps := preload("res://scripts/rules/map_stamps.gd")
const DIR := "res://data/maps"


class Host:
	var grid: Node
	var kit: RefCounted
	var map: Dictionary


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	var want := ""
	var list := false
	var feet := false
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--map="):
			want = a.trim_prefix("--map=")
		feet = feet or a == "--feet"
		list = list or a == "--list"
	# 오토로드가 뜬 뒤에 불러온다(-s 도구에서는 미리 불러오면 RulesDB를 못 찾는다)
	var WorldBuilder: GDScript = load("res://scripts/rules/world_builder.gd")
	var order: GDScript = load("res://scenes/battle/prop_order.gd")
	var total := 0
	var kinds := {}
	for f: String in DirAccess.get_files_at(DIR):
		var id := f.get_basename()
		if not f.ends_with(".json") or want != "" and id != want or id in ["sandbox", "test_arena", "terrain_presets_demo"]:
			continue
		var b: Dictionary = WorldBuilder.build(id, {})
		var h := Host.new()
		h.grid = b["world"]["grid"]
		h.kit = DungeonKit.open()
		h.map = root.get_node("RulesDB").get_entry("map", id)
		var props: Array = (h.map.get("art", {}) as Dictionary).get("props", []) + Stamps.props(h.map)
		var by: Dictionary = order.plan(h, props)
		var bad: Array = order.clashes(h, props, by) if feet else order.heaps(h, props, by)
		total += bad.size()
		print("%s: 소품 %d, 겹침 %d" % [id, props.size(), bad.size()])
		for q: Dictionary in bad:
			var k := "%s × %s" % [q["a"], q["b"]]
			kinds[k] = int(kinds.get(k, 0)) + 1
			if list:
				print("   %s %s  %.2f%s" % [k, q["cell"], q["k"], " (흩뿌림)" if q["scatter"] else ""])
		for n: Node in b.get("nodes", []):
			n.free()
	var ks := kinds.keys()
	ks.sort_custom(func(x: String, y: String) -> bool: return kinds[x] > kinds[y])
	print("모두 %d — " % total, ", ".join(ks.slice(0, 40).map(func(k: String) -> String: return "%s %d" % [k, kinds[k]])))
	quit(0)
