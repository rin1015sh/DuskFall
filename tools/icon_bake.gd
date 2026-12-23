extends Node
## 아이템 도트 아이콘 굽기(2026-12-12 — 32×32): 모두 2D 도트(scenes/ui/icon_paint.gd — 장비는 외형 데이터로 icon_weapon·icon_ranged·icon_wear,
## 나머지는 종류 틀)로 그려 한 장 아틀라스 assets/icons/items.png + 색인 items.json으로 굽는다.
## 화면은 ui_style.item_icon이 아틀라스에서 잘라 쓴다(없으면 실행 중 icon_paint, 그래도 없으면 옛 그림).
##   xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/icon_bake.tscn
##   미리보기: -- --only=longsword,plate_armor,... [--cat=food] --preview=<png> [--scale=4] (아틀라스는 그대로, 고른 것만 한 장에)
## 아이템을 더하거나 외형을 바꾸면 다시 굽는다(tests/test_item_icons.gd가 빠진 아이콘을 잡는다).

const Paint := preload("res://scenes/ui/icon_paint.gd")
const OUT_PNG := "res://assets/icons/items.png"
const OUT_JSON := "res://assets/icons/items.json"
const CELL := 32
const COLS := 32


func _ready() -> void:
	_run.call_deferred()


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


## 굽는 아이템 전부(무기·갑옷 바탕 + items.json — 시체처럼 실행 중에 생기는 것은 빼고)
static func all_ids() -> Array:
	var ids: Array = []
	for kind: String in ["weapon", "armor", "item"]:
		for e: Dictionary in RulesDB.entries(kind):
			if str(e.get("icon_path", "")) != "":
				continue  # 시체 = 몬스터 그림 그대로
			if not ids.has(str(e["id"])):
				ids.append(str(e["id"]))
	return ids


func _run() -> void:
	Paint.look = _arg("look", Paint.look)
	var ids: Array = all_ids()
	var only := _arg("only", "")
	if only != "":
		ids = Array(only.split(",", false))
	var cat := _arg("cat", "")
	if cat != "":
		ids = ids.filter(func(i: String) -> bool: return str(RulesDB.get_entry("item", i).get("category", "")) == cat or Paint.slot_of(i) == cat)
	var imgs := {}
	for id: String in ids:
		imgs[id] = Paint.paint_id(id)
	var prev := _arg("preview", "")
	if prev != "":
		_sheet(ids, imgs, prev, int(_arg("scale", "4")))
	else:
		_atlas(ids, imgs)
	get_tree().quit()


func _atlas(ids: Array, imgs: Dictionary) -> void:
	var rows := int(ceil(float(ids.size()) / COLS))
	var at := Image.create(COLS * CELL, rows * CELL, false, Image.FORMAT_RGBA8)
	at.fill(Color(0, 0, 0, 0))
	var index := {}
	for n in ids.size():
		var im: Image = imgs[ids[n]]
		at.blit_rect(im, Rect2i(0, 0, CELL, CELL), Vector2i((n % COLS) * CELL, int(n / COLS) * CELL))
		index[ids[n]] = n
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path("res://assets/icons"))
	at.save_png(OUT_PNG)
	var f := FileAccess.open(OUT_JSON, FileAccess.WRITE)
	f.store_string(JSON.stringify({"cell": CELL, "cols": COLS, "index": index}, "\t", false))
	print("아이콘 %d개 → %s" % [ids.size(), OUT_PNG])


## 미리보기: 어두운 칸 바탕 위에 배율 확대
func _sheet(ids: Array, imgs: Dictionary, path: String, sc: int) -> void:
	var cols := mini(ids.size(), 12)
	var rows := int(ceil(float(ids.size()) / cols))
	var pad := 4
	var cw := CELL + pad
	var sh := Image.create(cols * cw + pad, rows * cw + pad, false, Image.FORMAT_RGBA8)
	sh.fill(Color("#17131a"))
	for n in ids.size():
		var bx := pad + (n % cols) * cw
		var by := pad + int(n / cols) * cw
		sh.fill_rect(Rect2i(bx, by, CELL, CELL), Color("#2a2230"))
		sh.blend_rect(imgs[ids[n]], Rect2i(0, 0, CELL, CELL), Vector2i(bx, by))
	sh.resize(sh.get_width() * sc, sh.get_height() * sc, Image.INTERPOLATE_NEAREST)
	sh.save_png(path)
