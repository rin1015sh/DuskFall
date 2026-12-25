extends "res://scenes/ui/loot_window.gd"
## 소매치기 창(2026-12-25, 규칙은 scripts/rules/pickpocket.gd): 품에 든 것마다 성공 확률, 위에는 상대 이름과 지금 볼 수 있는 사람들.
## 눌러서 고르고 [훔친다]로 확정한다(미리보기 → 확정). 걸리면 창이 닫히고 추궁이 열린다.

const Pickpocket := preload("res://scripts/rules/pickpocket.gd")

var target: Node
var thief: Node
var picked := ""


func open_target(sc: Node, c: Node, t: Node) -> void:
	scene = sc
	thief = c
	target = t
	picked = ""
	_build()


func contents() -> Dictionary:
	return Pickpocket.pockets(target) if target != null and is_instance_valid(target) else {}


func _build() -> void:
	for ch in get_children():
		ch.queue_free()
	visible = true
	var U: Variant = scene.UiText
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 8)
	add_child(v)
	var head := HBoxContainer.new()
	var t := S.title(U.t("pick_title") % target.label(), 17)
	t.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(t)
	var x := Button.new()
	x.text = "×"
	x.flat = true
	x.pressed.connect(close)
	head.add_child(x)
	v.add_child(head)
	var eyes := Pickpocket.watchers(scene.world, thief, target)
	v.add_child(_line(U.t("pick_nobody") if eyes.is_empty() else U.t("pick_watched") % ", ".join(eyes.slice(0, 3).map(func(o: Node) -> String: return o.label())),
		S.TEXT_DIM if eyes.is_empty() else Color(0.9, 0.42, 0.34)))
	if Pickpocket.distracted(scene.world, thief, target):
		v.add_child(_line(U.t("pick_distracted"), S.GOLD))
	var grid := GridContainer.new()
	grid.columns = COLS
	grid.add_theme_constant_override("h_separation", 4)
	grid.add_theme_constant_override("v_separation", 4)
	v.add_child(grid)
	var rows := Pickpocket.rows(scene.world, thief, target)
	var chosen := {}
	for r: Dictionary in rows:
		var b: Button = _slot(r["item"], int(r["count"]))
		if r["item"] == picked:
			chosen = r
			b.add_theme_stylebox_override("normal", S.slot(S.GOLD))
		var box := VBoxContainer.new()
		box.add_child(b)
		var p := _line("%d%%" % roundi(float(r["chance"]) * 100), S.TEXT_DIM)
		p.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		p.add_theme_font_size_override("font_size", 12)
		box.add_child(p)
		grid.add_child(box)
	if rows.is_empty():
		v.add_child(_line(U.t("loot_empty"), S.TEXT_DIM))
	var go := Button.new()
	go.text = U.t("pick_do") if chosen.is_empty() else U.t("pick_do_dc") % [int(chosen["dc"]), roundi(float(chosen["chance"]) * 100)]
	go.disabled = chosen.is_empty()
	go.pressed.connect(_try)
	v.add_child(go)


func _line(s: String, col: Color) -> Label:
	var l := Label.new()
	l.text = s
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_color_override("font_color", col)
	return l


func _take(item: String) -> void:
	picked = item
	_build()


## 끌어 놓기로는 훔치지 못한다(확정 단추로만)
func take_to(item: String, _who: Node) -> Dictionary:
	_take(item)
	return {}


func _try() -> void:
	var r := Pickpocket.attempt(scene.world, thief, target, picked)
	picked = ""
	if r.get("ok", false) and not r["success"] or r.get("outcome", "") != "" or not is_instance_valid(target) or contents().is_empty():
		close()
	elif visible:
		_build()
	if r.has("note"):
		r["text"] = r["note"]
	taken.emit(r)
