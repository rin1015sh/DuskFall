extends "res://scenes/battle/doll_rig.gd"
## 캐릭터 시안용 인형(tools/char_lab — 2026-12-23): 게임 인형(doll_rig)을 그대로 물려받아 관절·동작·장비를 같이 쓰고,
## 비율(look.body_mul)·음영(lab.gdshader)·안쪽 선/닿은 그늘(lab_post.gdshader)·덧붙인 옷 부품(parts.gd)만 바꾼다. 게임은 이 파일을 쓰지 않는다.

const LAB := preload("res://tools/char_lab/lab.gdshader")
const POST := preload("res://tools/char_lab/lab_post.gdshader")
const Parts := preload("res://tools/char_lab/parts.gd")

var mode := 0  # 0 = 지금 게임 음영
var line := 0.0
var contact := 0.0


func _mat(c: Color, pattern: int = 0, kind: int = K.SKIN) -> ShaderMaterial:
	var m := super._mat(c, pattern, kind)
	if mode > 0 and m.shader != LAB:
		m.shader = LAB
		m.set_shader_parameter("mode", mode)
	return m


func _build_gear() -> void:
	super._build_gear()
	Parts.build(self, look.get("lab_parts", []))


func _build() -> void:
	super._build()
	if line <= 0.0 and contact <= 0.0:
		return
	var q := QuadMesh.new()
	q.size = Vector2(2, 2)
	var mi := MeshInstance3D.new()
	mi.mesh = q
	var m := ShaderMaterial.new()
	m.shader = POST
	m.set_shader_parameter("depth_range", cam.far - cam.near)
	m.set_shader_parameter("line", line)
	m.set_shader_parameter("contact", contact)
	m.set_shader_parameter("px", maxi(1, int(roundf(_k()))))
	m.render_priority = 100
	mi.material_override = m
	mi.extra_cull_margin = 16384.0
	mi.position = Vector3(0, 0, -2)
	cam.add_child(mi)
