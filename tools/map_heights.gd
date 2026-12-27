extends SceneTree
## 구운 칸 표를 JSON 한 줄로 — 맵 생성기(tools/maps/crag.py)가 옛 높이를 읽어 그 위에 지형을 다시 깎을 때 쓴다.
## 실행: godot --headless --path . -s res://tools/map_heights.gd -- --file=<맵 json> --out=<json>
## 결과: {w, h, height[], floor[], material[], block[](1 막힘·2 벽), surface{칸 번호: 표면}, climb[칸 번호]}


func _initialize() -> void:
	process_frame.connect(_run, CONNECT_ONE_SHOT)


func _run() -> void:
	var args := {}
	for a: String in OS.get_cmdline_user_args():
		var p := a.trim_prefix("--").split("=", true, 1)
		args[p[0]] = p[1] if p.size() > 1 else ""
	var map: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(args["file"]))
	var t: Dictionary = load("res://scripts/rules/map_shapes.gd").bake(map)
	var block := []
	var climb := []
	block.resize(int(t["w"]) * int(t["h"]))
	block.fill(0)
	for i: int in t["flags"]:
		var f: Variant = t["flags"][i]
		block[i] = 2 if f.has("wall") else (1 if f.has("impassable") else 0)
		if f.has("climb"):
			climb.append(i)
	var out := FileAccess.open(args["out"], FileAccess.WRITE)
	out.store_string(JSON.stringify({"w": t["w"], "h": t["h"], "height": Array(t["height"]), "floor": Array(t["floor"]), "material": Array(t["material"]), "block": block, "surface": t["surface"], "climb": climb}))
	quit()
