extends RefCounted
## 높은 꼭대기 뒤의 하늘(2026-12-24 — 해시계탑 꼭대기). 맵 `art.sky`: [{"rect": [x, y, 너비, 높이], "at": 집 왼위 칸, "h": 바닥 높이, "sun": [x, y](판 가운데에서 칸, 위가 +), "sun_r": 반지름, "horizon": 지평선 높이}]
## 위층 화면은 층 둘레를 배경 카메라(pixel_view.set_backdrop — 집이 선 자리의 바깥 그림)로 채운다. 그 카메라만 보는 층에, 집 자리("at" 왼위 칸) 위로
## 화면을 마주 보는 큰 판 하나를 세워 땅 대신 하늘이 보이게 한다. 그 층을 볼 때만 켠다. 규칙과 무관한 그림.

const V := preload("res://scenes/battle/view3d.gd")
const SHADER := preload("res://scenes/battle/sky_stage.gdshader")
const PixelView := preload("res://scenes/battle/pixel_view.gd")
const FRONT := 12.0  # 집·담보다 카메라 쪽(칸)
const SIZE := Vector2(72.0, 48.0)
const NEAR := 6.0

var _sheets: Array = []  # [{"node", "rect": Rect2}]


func _init(mv) -> void:
	for s: Dictionary in mv.map.get("art", {}).get("sky", []):
		var r: Array = s["rect"]
		var at: Array = s.get("at", r)
		var mid := Vector3(float(at[0]) + float(r[2]) * 0.5, float(s.get("h", 0.0)), float(at[1]) + float(r[3]) * 0.5)
		var b := Basis(Vector3.RIGHT, -V.PITCH)
		var q := QuadMesh.new()
		q.size = SIZE
		var m := ShaderMaterial.new()
		m.shader = SHADER
		m.render_priority = 127  # 빛 판(124·125)·외곽선 뒤
		m.set_shader_parameter("size", SIZE)
		var sun: Array = s.get("sun", [0.0, 10.0])
		m.set_shader_parameter("sun_at", Vector2(float(sun[0]), float(sun[1])))
		m.set_shader_parameter("sun_r", float(s.get("sun_r", 5.5)))
		m.set_shader_parameter("horizon", float(s.get("horizon", 4.0)))
		var n := MeshInstance3D.new()
		n.mesh = q
		n.material_override = m
		n.transform = Transform3D(b, mid + b.z * FRONT)
		n.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		n.layers = PixelView.BACK_LAYER
		mv.add_child(n)
		_sheets.append({"node": n, "rect": Rect2(float(r[0]), float(r[1]), float(r[2]), float(r[3])).grow(NEAR)})


## 카메라가 보는 점이 그 층 가까이일 때만 보인다.
func update(target: Vector3) -> void:
	for s: Dictionary in _sheets:
		(s["node"] as Node3D).visible = (s["rect"] as Rect2).has_point(Vector2(target.x, target.z))
