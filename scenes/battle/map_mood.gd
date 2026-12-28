extends Node
## 빛 대본(그림만): 구역·층·깃발마다 화면 밝기와 색이 천천히 바뀐다(2026-12-23 깃발 하늘 → 2026-12-24 스테이지 개별화에서 구역·색까지).
## 맵 `art.moods` [{"when": 조건, "rect": [x, y, 너비, 높이] 또는 "zone": 구역, "exposure": 밝기 배율, "tint": [r, g, b] 밝은 쪽, "shadow": [r, g, b] 어두운 쪽, "sat": 채도 배율, "sfx", "sec"}]
##   집 도면의 층은 "mood": {...}로 쓴다(house_plans가 그 층 네모를 붙인다). 자리가 없는 항목이 바탕, 자리가 있는 항목이 그 위에 덮인다(적은 값만). 같은 종류에서는 뒤의 것이 이긴다.
## 컷신은 push(값)로 잠깐 덮고 pop()으로 돌려준다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ScreenLook := preload("res://scenes/battle/screen_look.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")
const SEC := 2.5
const AREA_SEC := 1.4

var view: Node3D
var world: Dictionary
var pixel: Variant
var instant := false  # 캡처: 바로 그 빛으로
var focus: Callable = Callable()  # → 지금 보는 칸(Vector2i)
var _base := 1.0
var _gamma := 1.0
var _sat := 1.0
var _now := {"exposure": 1.0, "tint": Vector3.ONE, "shadow": Vector3.ONE, "sat": 1.0}
var _picks := [-1, -1]
var _over: Dictionary = {}
var _tw: Tween
var _t := 0.0


func setup(v: Node3D, w: Dictionary, px: Variant) -> void:
	view = v
	world = w
	pixel = px
	name = "map_mood"
	if px != null:
		var p: Dictionary = ScreenLook.get_look(str(px.look)).get("post", {})
		_base = float(p.get("exposure", 1.0))
		_sat = float(p.get("saturation", 1.12))
	refresh(true)
	_brightness()


func _process(delta: float) -> void:
	_t += delta
	if _t > 0.2:
		_t = 0.0
		_brightness()
		refresh(false)


## 설정의 화면 밝기(움직이는 동안에도 바로)
func _brightness() -> void:
	if pixel != null and pixel._post != null and not is_equal_approx(_gamma, Settings.gamma()):
		_gamma = Settings.gamma()
		(pixel._post as ShaderMaterial).set_shader_parameter("user_gamma", _gamma)


func _cell() -> Vector2i:
	if focus.is_valid():
		return focus.call()
	var p: Variant = world.get("active")
	if p == null or not is_instance_valid(p):
		p = (world.get("party", [null]) as Array).front() if not (world.get("party", []) as Array).is_empty() else null
	return world["grid"].cell_of(p) if p != null and world["grid"].has_creature(p) else Vector2i(-1, -1)


func refresh(first: bool) -> void:
	if view == null:
		return
	var list: Array = view.art().get("moods", [])
	if list.is_empty() and _picks == [-1, -1]:
		return
	var c := _cell()
	var picks := [-1, -1]
	for i in list.size():
		var m: Dictionary = list[i]
		var area := m.has("rect") or m.has("zone")
		if m.has("rect") and not Rect2i(int(m["rect"][0]), int(m["rect"][1]), int(m["rect"][2]), int(m["rect"][3])).has_point(c):
			continue
		if m.has("zone") and not (world["grid"].in_bounds(c) and str(m["zone"]) in world["grid"].zones(c)):
			continue
		if Dialogue.requires_met(world, m.get("when", [])):
			picks[1 if area else 0] = i
	if picks == _picks and not first:
		return
	var sec := SEC if picks[0] != _picks[0] else AREA_SEC
	for k in 2:
		if picks[k] != _picks[k] and picks[k] >= 0 and not first:
			var m: Dictionary = list[picks[k]]
			sec = float(m.get("sec", sec))
			if m.has("sfx"):
				Sfx.play(str(m["sfx"]))
	_picks = picks
	if _over.is_empty():
		_go(_want(), 0.0 if first or instant else sec)


func _want() -> Dictionary:
	var list: Array = view.art().get("moods", [])
	var out := {"exposure": 1.0, "tint": Vector3.ONE, "shadow": Vector3.ONE, "sat": 1.0}
	for k in 2:
		if _picks[k] >= 0:
			_lay(out, list[_picks[k]])
	return out


static func _lay(out: Dictionary, m: Dictionary) -> void:
	for k: String in ["exposure", "sat"]:
		if m.has(k):
			out[k] = float(m[k])
	for k: String in ["tint", "shadow"]:
		if m.has(k):
			out[k] = Vector3(float(m[k][0]), float(m[k][1]), float(m[k][2]))


## 컷신이 덮는 값(적은 값만 바뀐다)
func push(m: Dictionary, sec: float) -> void:
	_over = _want() if _over.is_empty() else _over
	_lay(_over, m)
	_go(_over, sec)


func pop(sec: float) -> void:
	if not _over.is_empty():
		_over = {}
		_go(_want(), sec)


func _go(to: Dictionary, sec: float) -> void:
	if _tw != null:
		_tw.kill()
	if sec <= 0.0 or not is_inside_tree():
		_apply(to)
		return
	var from := _now.duplicate()
	_tw = create_tween()
	_tw.tween_method(func(t: float) -> void:
		var v := {}
		for k: String in to:
			v[k] = lerp(from[k], to[k], t)
		_apply(v), 0.0, 1.0, sec).set_trans(Tween.TRANS_SINE)


func _apply(v: Dictionary) -> void:
	_now = v
	if pixel == null or pixel._post == null:
		return
	var p: ShaderMaterial = pixel._post
	p.set_shader_parameter("exposure", _base * float(v["exposure"]))
	p.set_shader_parameter("saturation", _sat * float(v["sat"]))
	p.set_shader_parameter("tint_hi", v["tint"])
	p.set_shader_parameter("tint_lo", v["shadow"])
