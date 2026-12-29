extends RefCounted
## 우두머리 등장(2026-12-27 — 옛 1.6초 카메라 이동을 짧은 컷신으로). 위아래 띠가 닫히고, 카메라가 다가가 우두머리가 파티를 돌아보며 동작을 하고, 이름과 한 줄이 뜬다.
## 인물은 모두 게임 인형이라 장비가 바뀌어도 지금 모습 그대로다. 한 줄·동작은 data/content/boss_intros.json. 전투는 그대로 흐르고 누르면 바로 끝난다.
## plate가 있고 그림 파일도 있으면 이름이 뜰 때 그 일러스트가 뒤를 덮는다(plate_view.gd).

const V := preload("res://scenes/battle/view3d.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const PlateView := preload("res://scenes/ui/plate_view.gd")
const BAR := 0.1
const ZOOM := 1.5
const LEAD := 0.9     # 전투 시작 배너를 먼저 보인다
const GO := 0.5
const STAY := 1.9

var s: BattleScene
var layer: CanvasLayer
var _back := {}
var _tw: Tween


func _init(scene: BattleScene) -> void:
	s = scene


static func intro_of(c: Node) -> Dictionary:
	return RulesDB.get_entry("boss_intro", str((c.get_meta("monster", {}) as Dictionary).get("id", "")))


func play(b: Node) -> void:
	if layer != null or not s.views.has(b):
		return
	_back = {"zoom": s.cam_zoom, "follow": s.follow}
	s.follow = false
	var d := intro_of(b)
	var cell: Vector2i = s.world["grid"].cell_of(b)
	_build(b, d)
	_tw = s.create_tween()
	_tw.tween_interval(LEAD)
	_tw.tween_callback(func() -> void:
		s.ui.visible = false  # 화면 단추는 띠와 함께 걷힌다
		s.banner.visible = false
		var near := _nearest(b)
		if near != null:
			s.views[b].face_toward(s.world["grid"].cell_of(near)))
	_tw.tween_property(s, "cam_target", V.pos(cell, s.world["grid"].height(cell)) + s.FOLLOW_UP, GO).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_tw.parallel().tween_property(s, "cam_zoom", maxf(1.0 if _big(b) else ZOOM, s.cam_zoom), GO).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	for bar: Control in layer.get_node("bars").get_children():
		_tw.parallel().tween_property(bar, "custom_minimum_size:y", _h() * BAR, GO * 0.8).set_trans(Tween.TRANS_SINE)
	_tw.tween_callback(func() -> void:
		if s.views.has(b) and s.views[b].has_rig():
			var mo := str(d.get("motion", "attack_bite"))
			s.views[b].play_motion({"dragon": "breath"}.get(str((s.views[b]._rig as Node).get("body_kind")), mo))  # 용은 포효
		s.vfx.shake(0.16))
	_tw.tween_property(layer.get_node("name"), "modulate:a", 1.0, 0.25)
	_tw.tween_interval(STAY)
	_tw.tween_callback(done)


func done() -> void:
	if layer == null:
		return
	if _tw != null:
		_tw.kill()
	s.follow = _back["follow"]
	s.ui.visible = true
	var out := s.create_tween().set_parallel(true)
	out.tween_property(s, "cam_zoom", _back["zoom"], 0.4).set_trans(Tween.TRANS_SINE)
	for c: Node in layer.get_children():
		out.tween_property(c, "modulate:a", 0.0, 0.3)
	var gone := layer
	layer = null
	out.chain().tween_callback(gone.queue_free)


## 누르면 바로 끝난다(그 누름은 여기서 먹는다 — 엉뚱한 칸을 찍지 않게)
func input(e: InputEvent) -> bool:
	if layer == null or not (e is InputEventMouseButton or e is InputEventScreenTouch or e is InputEventKey) or not e.is_pressed():
		return false
	done()
	return true


func _big(b: Node) -> bool:
	return str(b.get("size")) in ["huge", "gargantuan"]


func _nearest(b: Node) -> Node:
	var g: Node = s.world["grid"]
	var best: Node = null
	for c: Node in s.party:
		if not c.dead and g.has_creature(c) and (best == null or g.cell_of(c).distance_squared_to(g.cell_of(b)) < g.cell_of(best).distance_squared_to(g.cell_of(b))):
			best = c
	return best


func _h() -> float:
	return s.get_viewport().get_visible_rect().size.y


func _build(b: Node, d: Dictionary) -> void:
	layer = CanvasLayer.new()
	layer.layer = 55
	s.add_child(layer)
	var pic := str(d.get("plate", ""))
	if pic != "" and PlateView.ready_to_show(RulesDB.get_entry("plate", pic)):
		var v := PlateView.new()
		layer.add_child(v)
		v.world = s.world
		v.open.call_deferred(RulesDB.get_entry("plate", pic))
	var bars := Control.new()
	bars.name = "bars"
	bars.set_anchors_preset(Control.PRESET_FULL_RECT)
	bars.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(bars)
	for top: bool in [true, false]:
		var bar := ColorRect.new()
		bar.color = Color(0.02, 0.018, 0.02)
		bar.set_anchors_preset(Control.PRESET_TOP_WIDE if top else Control.PRESET_BOTTOM_WIDE)
		bar.grow_vertical = Control.GROW_DIRECTION_END if top else Control.GROW_DIRECTION_BEGIN
		bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bars.add_child(bar)
	var box := VBoxContainer.new()
	box.name = "name"
	box.anchor_left = 0.5
	box.anchor_right = 0.5
	box.anchor_top = 0.77
	box.anchor_bottom = 0.77
	box.grow_horizontal = Control.GROW_DIRECTION_BOTH
	box.grow_vertical = Control.GROW_DIRECTION_BOTH
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.modulate.a = 0.0
	layer.add_child(box)
	var who := S.title(b.label(), 42)
	box.add_child(who)
	var line := Label.new()
	line.text = UiText.name_of(d["line"]) if d.has("line") else ""
	line.add_theme_font_size_override("font_size", 18)
	line.add_theme_color_override("font_color", S.TEXT)
	box.add_child(line)
	for l: Label in [who, line]:
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_color_override("font_outline_color", Color.BLACK)
		l.add_theme_constant_override("outline_size", 7)
