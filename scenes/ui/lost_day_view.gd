extends CanvasLayer
## 팔아 버린 하루의 화면(2026-12-27 — 규칙 scripts/rules/lost_day.gd): 눈을 감는다 → 아무것도 없다 → 눈을 뜬다. 건너뛴 하루는 보여 주지 않는다.

const LostDay := preload("res://scripts/rules/lost_day.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const LINES := [{"ko": "벨로: 「열까지 세세요.」", "en": "Vello: \"Count to ten.\""}, {"ko": "하나. 둘.", "en": "One. Two."}, {"ko": "……", "en": "......"}, {"ko": "열.", "en": "Ten."}]

var s: BattleScene


static func open(scene: BattleScene) -> CanvasLayer:
	var v: CanvasLayer = load("res://scenes/ui/lost_day_view.gd").new()
	v.s = scene
	scene.add_child(v)
	return v


func _ready() -> void:
	layer = 58
	name = "lost_day_view"
	var black := ColorRect.new()
	black.color = Color(0.02, 0.018, 0.02)
	black.set_anchors_preset(Control.PRESET_FULL_RECT)
	black.modulate.a = 0.0
	add_child(black)
	var text := S.title("", 26)
	text.set_anchors_preset(Control.PRESET_FULL_RECT)
	text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(text)
	s.cut.playing = true
	if s.explore != null:
		s.explore.stop_all()
	Sfx.hush(true)
	await _to(black, 1.0, 0.9)
	for i in LINES.size():
		text.text = UiText.name_of(LINES[i])
		await _to(text, 1.0, 0.35)
		await get_tree().create_timer(1.6 if i == 2 else 0.8).timeout
		if i < LINES.size() - 1:
			await _to(text, 0.0, 0.25)
	LostDay.pass_day(s.world)
	LostDay.wake(s.world)
	s.follow = true
	s._refresh()
	if s.selected != null:
		var c := Vector2(s.world["grid"].cell_of(s.selected)) + Vector2(0.5, 0.5)
		s.cam_target = Vector3(c.x, s.map_view.ground_at(c), c.y) + s.FOLLOW_UP
	Sfx.hush(false)
	s.cut.playing = false
	_to(text, 0.0, 0.5)
	await _to(black, 0.0, 1.4)
	queue_free()
	s._refresh()
	s._check_combat()


func _to(n: CanvasItem, a: float, sec: float) -> void:
	if a > 0.0:
		n.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(n, "modulate:a", a, sec)
	await tw.finished
