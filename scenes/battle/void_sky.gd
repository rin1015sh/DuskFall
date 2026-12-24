extends RefCounted
## 허공에 뜬 맵(2026-12-24 스테이지 개별화): 바닥 그림이 "void"인 칸은 땅을 그리지 않고 발밑에 하늘을 깐다.
## 맵 `art.void`: {"hi", "mid", "lo": 색, "drift": 구름 빠르기, "sun": [x, y, 반지름]}. 규칙(못 지나감)은 칸 플래그 impassable이 정한다.

const SHADER := preload("res://scenes/battle/void_sky.gdshader")
const DEPTH := 12.0
const FLOOR := "void"


## 허공 칸 {칸: true}
static func cells(table: Dictionary) -> Dictionary:
	var out := {}
	var fl: PackedStringArray = table.get("floor", PackedStringArray())
	var w := int(table.get("w", 1))
	for i in fl.size():
		if fl[i] == FLOOR:
			out[Vector2i(i % w, i / w)] = true
	return out


static func build(mv: Node3D) -> void:
	var cfg: Dictionary = mv.art().get("void", {})
	if cfg.is_empty():
		return
	var r: Rect2 = Rect2(Vector2.ZERO, Vector2(mv.grid.size)).grow(60.0)
	var q := PlaneMesh.new()
	q.size = r.size
	var m := ShaderMaterial.new()
	m.shader = SHADER
	m.render_priority = 126
	for k: String in ["hi", "mid", "lo"]:
		if cfg.has(k):
			m.set_shader_parameter(k, Color.html(str(cfg[k])))
	m.set_shader_parameter("drift", float(cfg.get("drift", 0.0)))
	if cfg.has("sun"):
		var s: Array = cfg["sun"]
		m.set_shader_parameter("sun", Vector2(float(s[0]), float(s[1])))
		m.set_shader_parameter("sun_r", float(s[2]))
	var n := MeshInstance3D.new()
	n.name = "void_sky"
	n.mesh = q
	n.material_override = m
	n.position = Vector3(r.get_center().x, -DEPTH, r.get_center().y)
	n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mv.add_child(n)
