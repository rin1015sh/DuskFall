extends SceneTree
## 자연 지형 계산 미리 굽기(2026-12-13 — 첫 로딩 줄이기, ROADMAP 결정 '미리 굽기').
## art.terrain = "natural"인 맵마다 terrain_natural 계산 결과를 res://data/terrain_cache/<열쇠>.bin(zstd)에 쓰고
## index.txt(소스 해시·맵 → 열쇠)을 남긴다. 게임은 같은 열쇠면 계산 없이 읽는다(내보내기 include_filter에 포함).
## terrain_natural.gd나 자연 지형 맵의 높이·벽을 바꾸면 다시 굽는다 — 낡으면 tests/test_terrain_cache.gd가 실패한다.
## 실행: godot --headless --path . -s res://tools/bake_terrain.gd [-- --map=<id>]

const OUT := "res://data/terrain_cache"


func _init() -> void:
	await process_frame
	var TN: GDScript = load("res://scenes/battle/terrain_natural.gd")
	var WB: GDScript = load("res://scripts/rules/world_builder.gd")
	var db: Node = root.get_node("RulesDB")
	var only := ""
	for a: String in OS.get_cmdline_user_args():
		if a.begins_with("--map="):
			only = a.substr(6)
	var ids: Array = natural_maps(db)
	DirAccess.make_dir_recursive_absolute(OUT)
	var index := {"src_md5": TN.src_md5(), "maps": {}}
	var old: Variant = JSON.parse_string(FileAccess.get_file_as_string(OUT + "/index.txt")) if FileAccess.file_exists(OUT + "/index.txt") else null
	if old is Dictionary and String(old.get("src_md5", "")) == TN.src_md5():
		if only != "":
			index["maps"] = old.get("maps", {})
	else:
		# 소스가 바뀌면(해 방향 등) 열쇠는 같아도 내용이 달라진다 — 옛 굽기를 읽어 오지 않게 먼저 지운다(2026-12-19)
		for fn: String in DirAccess.get_files_at(OUT):
			if fn.ends_with(".bin"):
				DirAccess.remove_absolute(OUT + "/" + fn)
	TN.cache_on = true
	TN.disk_cache = true
	TN.bake_dir = ProjectSettings.globalize_path(OUT)
	for id: String in ids:
		if only != "" and id != only:
			continue
		var b: Dictionary = WB.build(id)
		var g: Node = b["world"]["grid"]
		var t0 := Time.get_ticks_msec()
		var key: String = TN.key_for(g)
		TN._mem.clear()
		TN._mem_order.clear()
		var nat: RefCounted = TN.new(g)
		var path := "%s/%s.bin" % [OUT, key]
		if nat.from_cache and not FileAccess.file_exists(path):
			push_error("기억에서 꺼냈지만 굽기 파일이 없다: " + id)
		index["maps"][id] = key
		print("%-24s %s  %d ms  %d KB%s" % [id, key, Time.get_ticks_msec() - t0, FileAccess.get_file_as_bytes(path).size() / 1024, " (이미 구움)" if nat.from_cache else ""])
		for n: Variant in [b["world"].get("grid"), b["world"].get("surfaces")]:
			if n is Node:
				(n as Node).free()
		for c: Variant in b.get("party", []) + b.get("foes", []):
			if c is Node and is_instance_valid(c):
				(c as Node).free()
	# 쓰지 않는 .bin 지우기
	var keep := {}
	for k: String in index["maps"].values():
		keep[k + ".bin"] = true
	for fn: String in DirAccess.get_files_at(OUT):
		if fn.ends_with(".bin") and not keep.has(fn):
			DirAccess.remove_absolute(OUT + "/" + fn)
			print("지움 ", fn)
	var f := FileAccess.open(OUT + "/index.txt", FileAccess.WRITE)
	f.store_string(JSON.stringify(index, "  ", true) + "\n")
	f.close()
	quit()


static func natural_maps(db: Node) -> Array:
	var out: Array = []
	for id: String in db.ids("map"):
		var m: Dictionary = db.get_entry("map", id)
		if String(m.get("art", {}).get("terrain", m.get("terrain", ""))) == "natural":
			out.append(id)
	out.sort()
	return out
