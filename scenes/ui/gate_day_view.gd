extends CanvasLayer
## 문을 닫은 날 화면(2026-12-27 — 규칙 scripts/rules/gate_day.gd). 지금 맵의 관문 자리에 15년 전 사람들을 세운다: 파티·굳은 사람은 감추고, 살아 움직이는 인형을 놓는다.
## 사람을 누르거나 아래 이름을 누르면 어떤 사람인지 보이고(미리보기), [내보낸다]로 정한다(확정). 턴마다 쇠창살이 한 뼘씩 내려온다.
## 캡처·시험: auto에 사람 id를 넣어 두면 그 차례대로 고른다.

const GateDay := preload("res://scripts/rules/gate_day.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Facing8 := preload("res://scenes/battle/facing8.gd")
const Hud := preload("res://scenes/battle/actor_view.gd").Hud
const GATE := Vector2(41.0, 61.4)   # 문 안쪽
const OUT := Vector2(41.0, 70.2)    # 문 밖
const BARS_TOP := 1.75 + 1.05       # 아치 꼭대기(ruin_props _p_gatehouse)
const WALK := 3.4                   # 초당 칸
const T := {
	"left": {"ko": "문이 닫히기까지 %d", "en": "%d until the gate closes"},
	"cost": {"ko": "%d턴", "en": "%d turn(s)"},
	"send": {"ko": "내보낸다", "en": "Send them out"}, "run": {"ko": "달려간다", "en": "Run to her"},
	"who": {"ko": "누구를 먼저 내보낼까요?", "en": "Who goes first?"},
	"late": {"ko": "이제는 데려올 시간이 없습니다.", "en": "There's no time left to fetch them."},
	"next": {"ko": "계속", "en": "Continue"}, "reach": {"ko": "손을 뻗는다", "en": "Reach out"},
}

signal _tapped
signal finished

var s: BattleScene
var g := {}
var auto: Array = []
var _dolls := {}      # id → {node, rig, at}
var _hidden: Array = []
var _bars: Node3D
var _sel := ""
var _busy := true
var _back := {}
var _black: ColorRect
var _top: Label
var _say: Label
var _row: HFlowContainer
var _go: Button
var _panel: Control
var _title: VBoxContainer


static func open(scene: BattleScene, id: String, picks: Array = []) -> CanvasLayer:
	var v: CanvasLayer = load("res://scenes/ui/gate_day_view.gd").new()
	v.s = scene
	v.g = GateDay.start(id)
	v.auto = picks
	scene.add_child(v)
	return v


func _ready() -> void:
	layer = 58
	name = "gate_day_view"
	_build()
	_run()


func _run() -> void:
	var e := GateDay.entry(g["id"])
	s.cut.playing = true
	if s.explore != null:
		s.explore.stop_all()
	_back = {"zoom": s.cam_zoom, "ui": s.ui.visible, "follow": s.follow}
	await _fade(1.0, 0.6)
	s.ui.visible = false
	s.follow = false
	_stage(e)
	s.cam_target = _pos(Vector2(41.0, 60.6)) + Vector3(0, 0, 2.2)
	s.cam_zoom = 1.0
	await _fade(0.0, 1.2)
	await _show_title(e)
	for line: Dictionary in e["intro"]:
		await _read(UiText.name_of(line))
	while not GateDay.closing(g):
		await _turn()
	await _close_gate(e)
	await _fade(1.0, 0.5)
	await _wait(1.0)
	_unstage()
	s.ui.visible = _back["ui"]
	s.follow = _back["follow"]
	s.cam_zoom = _back["zoom"]
	if s.selected != null and s.views.has(s.selected):
		s.cam_target = s.views[s.selected].position + s.FOLLOW_UP
	GateDay.finish(s.world, g)
	s.cut.playing = false
	await _fade(0.0, 0.8)
	finished.emit()
	queue_free()
	s._refresh()
	s._check_combat()


# ---------- 무대 ----------

func _stage(e: Dictionary) -> void:
	for v: Node3D in s.views.values() + _figures().call("dolls"):
		if v.visible:
			v.visible = false
			_hidden.append(v)
	Hud.off = true
	s.highlights.visible = false
	var mood: Node = s.map_view.get_node_or_null("map_mood")
	if mood != null:
		mood.push({"exposure": 1.04, "tint": [1.16, 0.96, 0.78], "shadow": [0.8, 0.72, 0.92]}, 0.1)
	_add(e["hero"], Vector2i(-1, 0))
	_add(e["order"], Vector2i(-1, -1))
	for p: Dictionary in e["people"]:
		_add(p, Vector2i(0, 1))
	_bars = _portcullis()
	s.map_view.add_child(_bars)
	_lower(0.0)


func _unstage() -> void:
	for d: Dictionary in _dolls.values():
		d["node"].queue_free()
	_dolls.clear()
	_bars.queue_free()
	for v: Variant in _hidden:
		if is_instance_valid(v):
			v.visible = true
	Hud.off = false
	s.highlights.visible = true
	var mood: Node = s.map_view.get_node_or_null("map_mood")
	if mood != null:
		mood.pop(0.1)


func _figures() -> Node:
	return s.map_view.find_child("map_figures", true, false)


func _add(p: Dictionary, face: Vector2i) -> void:
	var f := p.duplicate()
	f["amber"] = false
	f["facing"] = p.get("facing", [face.x, face.y])
	var made: Dictionary = _figures().call("live", f)
	_dolls[str(p["id"])] = {"node": made["node"], "rig": made["rig"], "at": Vector2(float(p["cell"][0]) + 0.5, float(p["cell"][1]) + 0.68)}


## 쇠창살: 아치 폭만 한 살 여섯과 가로대 셋. 위에서 내려온다
func _portcullis() -> Node3D:
	var out := Node3D.new()
	out.position = Vector3(40.5, 2.0 + BARS_TOP, 68.3)
	var m := StandardMaterial3D.new()
	m.albedo_color = Color(0.2, 0.19, 0.2)
	m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	for i in 6:
		_bar(out, m, Vector3(-0.9 + 0.36 * i, -BARS_TOP * 0.5, 0), Vector3(0.09, BARS_TOP, 0.08))
	for h: float in [-0.95, -1.7, -2.45]:
		_bar(out, m, Vector3(0, h, 0.02), Vector3(1.96, 0.08, 0.06))
	return out


func _bar(out: Node3D, m: Material, at: Vector3, size: Vector3) -> void:
	var b := MeshInstance3D.new()
	var box := BoxMesh.new()
	box.size = size
	b.mesh = box
	b.material_override = m
	b.position = at
	out.add_child(b)


## k = 0(올라감) ~ 1(닫힘)
func _lower(k: float, sec := 0.0) -> void:
	var to := Vector3(1.0, 0.06 + 0.94 * k, 1.0)  # 위에 매달린 채 길어진다(통째로 올리면 문루 지붕 위로 비친다)
	if sec <= 0.0:
		_bars.scale = to
	else:
		create_tween().tween_property(_bars, "scale", to, sec).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)


func _pos(p: Vector2) -> Vector3:
	return Vector3(p.x, s.map_view.ground_at(p), p.y)


func _walk(id: String, to: Vector2, anim := "walk", speed := WALK) -> void:
	var d: Dictionary = _dolls[id]
	var from: Vector2 = d["at"]
	var dir := to - from
	if dir.length() < 0.05:
		return
	d["rig"].set_facing(Facing8.from_dir(Vector2i(roundi(dir.normalized().x * 1.3), roundi(dir.normalized().y * 1.3))))
	d["rig"].play(anim)
	d["at"] = to
	var tw := create_tween()
	tw.tween_method(func(k: float) -> void: d["node"].position = _pos(from.lerp(to, k)), 0.0, 1.0, dir.length() / speed)
	await tw.finished
	d["rig"].play("idle")


func _look_to(id: String, at: Vector2) -> void:
	var v := (at - (_dolls[id]["at"] as Vector2)).normalized()
	_dolls[id]["rig"].set_facing(Facing8.from_dir(Vector2i(roundi(v.x * 1.3), roundi(v.y * 1.3))))


# ---------- 한 턴 ----------

func _turn() -> void:
	var kid: Dictionary = GateDay.entry(g["id"])["child"]
	if GateDay.child_seen(g) and not _dolls.has("child"):
		_add(kid, Vector2i(0, 1))
		_walk("child", Vector2(40.6, 56.2), "run", 2.2)
	_sel = ""
	_busy = false
	_paint()
	if not auto.is_empty():
		await _wait(0.6)
		_select(str(auto.pop_front()))
		await _wait(0.8)
		_confirm()
	while not _busy:
		await _tapped
		if not is_inside_tree():
			return
	var id := _sel
	var who: Dictionary = _entry(id)
	_panel.visible = false
	_go.visible = false
	if id == "child":
		_walk("hero", Vector2(41.4, 59.4))
		await _wait(0.5)
		await _walk("order", Vector2(42.3, 59.9))
	else:
		var at: Vector2 = _dolls[id]["at"]
		await _walk("hero", at + Vector2(0.8, 0.1), "run", 6.0)
		_look_to("hero", at)
		_dolls["hero"]["rig"].play("cast_point")
		await _wait(0.3)
		_walk("hero", Vector2(42.4, 61.0), "walk", WALK + 0.6)
		await _walk(id, GATE, "run" if int(who["cost"]) == 1 else "walk", 5.0 if int(who["cost"]) == 1 else 2.6)
	Sfx.play("unlock")
	_lower(1.0 - float(g["left"]) / float(GateDay.entry(g["id"])["turns"]), 0.5)
	s.vfx.shake(0.08)
	if id != "child":
		_leave(id)
	await _read(UiText.name_of(who["go"]))
	if id == "child":
		await _walk("hero", Vector2(42.4, 61.0))


func _leave(id: String) -> void:
	await _walk(id, OUT, "run", 5.5)
	if not _dolls.has(id):
		return
	await _walk(id, OUT + Vector2(0, 5), "run", 5.5)
	if _dolls.has(id):
		_dolls[id]["node"].queue_free()
		_dolls.erase(id)


func _close_gate(e: Dictionary) -> void:
	if not _dolls.has("child"):
		_add(e["child"], Vector2i(0, 1))
	var big: Dictionary = {"id": "elder", "cell": [41, 54], "size": 0.86, "look": {"skin": "#d8a880", "hair": "#2e241c", "hair_style": "hair_long", "tunic": "#4a6a5a", "weapon": ""}}
	_dolls["child"]["at"] = Vector2(40.2, 54.6)
	_dolls["child"]["node"].position = _pos(Vector2(40.2, 54.6))
	_add(big, Vector2i(0, 1))
	_dolls["elder"]["at"] = Vector2(41.1, 54.8)
	_top.text = UiText.name_of(T["left"]) % 1
	_walk("hero", Vector2(42.3, 61.2))
	_walk("child", Vector2(40.4, 59.2), "run", 3.2)
	_walk("elder", Vector2(41.2, 59.6), "run", 3.2)
	await _read(UiText.name_of(e["end"][0]))
	_lower(0.72, 0.6)
	Sfx.play("unlock")
	_leave("elder")
	await _read(UiText.name_of(e["end"][1]))
	_look_to("child", GATE)
	_dolls["child"]["rig"].play("cast_point")
	await _read(UiText.name_of(e["end"][2]), "reach")
	_look_to("hero", _dolls["child"]["at"])
	_dolls["hero"]["rig"].play("cast_point")
	await _wait(0.35)
	_lower(1.0, 0.16)
	await _wait(0.17)
	Sfx.play("thunder")
	s.vfx.shake(0.4)
	_top.text = ""


# ---------- 화면 ----------

func _entry(id: String) -> Dictionary:
	var e := GateDay.entry(g["id"])
	if id == "child":
		return e["child"]
	for p: Dictionary in e["people"]:
		if str(p["id"]) == id:
			return p
	return {}


func _paint() -> void:
	_panel.visible = true
	_top.text = UiText.name_of(T["left"]) % int(g["left"])
	for c: Node in _row.get_children():
		c.queue_free()
	var list := GateDay.choices(g)
	if GateDay.can_try(g):
		list.append({"id": "child", "cost": 1, "ok": true, "person": GateDay.entry(g["id"])["child"]})
	for c: Dictionary in list:
		var b := Button.new()
		b.text = "%s  %s" % [UiText.name_of(c["person"]["name"]), "●".repeat(int(c["cost"]))]
		b.custom_minimum_size = Vector2(0, 44)
		b.focus_mode = Control.FOCUS_NONE
		b.modulate.a = 1.0 if c["ok"] else 0.45
		if c["id"] == _sel:
			b.add_theme_color_override("font_color", S.GOLD)
		b.pressed.connect(_select.bind(c["id"]))
		_row.add_child(b)
	var ok := false
	for c: Dictionary in list:
		ok = ok or (c["id"] == _sel and c["ok"])
	if _sel == "":
		_say.text = UiText.name_of(T["who"])
	else:
		_say.text = UiText.name_of(_entry(_sel)["see"]) + ("" if ok else "\n" + UiText.name_of(T["late"]))
	_go.text = UiText.name_of(T["run" if _sel == "child" else "send"])
	_go.visible = _sel != ""
	_go.disabled = not ok
	for id: String in _dolls:
		var on: bool = id == _sel
		_dolls[id]["node"].scale = Vector3.ONE * (1.08 if on else 1.0)


func _select(id: String) -> void:
	if _busy:
		return
	_sel = id
	Sfx.play("ui_click")
	_paint()


func _confirm() -> void:
	if _busy or not GateDay.pick(g, _sel):
		return
	_busy = true
	Sfx.play("ui_confirm")
	_tapped.emit()


## 맵을 누르면 가장 가까운 사람을 고른다
func _on_map(e: InputEvent) -> void:
	if not (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
		return
	if _busy:
		_tapped.emit()
		return
	var best := ""
	var d := 60.0
	for id: String in _dolls:
		if _entry(id).is_empty() or (id == "child" and not GateDay.can_try(g)):
			continue
		var p := s.camera.unproject_position(_dolls[id]["node"].global_position + Vector3(0, 0.8, 0))
		if p.distance_to(e.position) < d:
			d = p.distance_to(e.position)
			best = id
	if best != "":
		_select(best)


func _read(text: String, button := "next") -> void:
	_busy = true
	_panel.visible = true
	for c: Node in _row.get_children():
		c.queue_free()
	_say.text = text
	_go.text = UiText.name_of(T[button])
	_go.disabled = false
	_go.visible = true
	if s.args.has("shot") or not auto.is_empty():
		await _wait(1.2)
	else:
		await _tapped
	_go.visible = false
	_panel.visible = false


func _press() -> void:
	if _busy:
		_tapped.emit()
	else:
		_confirm()


func _show_title(e: Dictionary) -> void:
	(_title.get_child(0) as Label).text = UiText.name_of(e["title"])
	(_title.get_child(1) as Label).text = UiText.name_of(e["sub"])
	var tw := create_tween()
	tw.tween_property(_title, "modulate:a", 1.0, 0.6)
	tw.tween_interval(1.6)
	tw.tween_property(_title, "modulate:a", 0.0, 0.6)
	await tw.finished


func _wait(sec: float) -> void:
	await get_tree().create_timer(sec).timeout


func _fade(a: float, sec: float) -> void:
	var tw := create_tween()
	tw.tween_property(_black, "modulate:a", a, sec)
	await tw.finished


func _build() -> void:
	var catch := Control.new()
	catch.set_anchors_preset(Control.PRESET_FULL_RECT)
	catch.mouse_filter = Control.MOUSE_FILTER_STOP
	catch.gui_input.connect(_on_map)
	add_child(catch)
	_title = VBoxContainer.new()
	_title.set_anchors_preset(Control.PRESET_CENTER)
	_title.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_title.modulate.a = 0.0
	add_child(_title)
	for px: int in [44, 19]:
		var l := S.title("", px)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_color_override("font_outline_color", Color.BLACK)
		l.add_theme_constant_override("outline_size", 8)
		_title.add_child(l)
	_top = S.title("", 24)
	_top.set_anchors_preset(Control.PRESET_CENTER_TOP)
	_top.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_top.offset_top = 18
	_top.add_theme_color_override("font_outline_color", Color.BLACK)
	_top.add_theme_constant_override("outline_size", 7)
	add_child(_top)
	_panel = PanelContainer.new()
	_panel.add_theme_stylebox_override("panel", S.panel(16, S.BRONZE, S.BG_DEEP, 2))
	_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	_panel.grow_horizontal = Control.GROW_DIRECTION_BOTH
	_panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_panel.offset_bottom = -18
	_panel.custom_minimum_size = Vector2(minf(980.0, get_viewport().get_visible_rect().size.x - 40.0), 0)
	_panel.visible = false
	add_child(_panel)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	_panel.add_child(box)
	_say = Label.new()
	_say.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_say.add_theme_font_size_override("font_size", 20)
	_say.add_theme_color_override("font_color", S.TEXT)
	_say.custom_minimum_size = Vector2(0, 54)
	box.add_child(_say)
	_row = HFlowContainer.new()
	_row.add_theme_constant_override("h_separation", 8)
	_row.add_theme_constant_override("v_separation", 8)
	box.add_child(_row)
	_go = Button.new()
	_go.custom_minimum_size = Vector2(170, 48)
	_go.size_flags_horizontal = Control.SIZE_SHRINK_END
	_go.focus_mode = Control.FOCUS_NONE
	_go.pressed.connect(_press)
	box.add_child(_go)
	_black = ColorRect.new()
	_black.color = Color(0.02, 0.018, 0.02)
	_black.set_anchors_preset(Control.PRESET_FULL_RECT)
	_black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_black.modulate.a = 0.0
	add_child(_black)
