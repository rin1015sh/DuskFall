extends Control
## 설명 카드 오른쪽 위의 큰 스킬 그림(2026-12-28 사용자 '우상단에 스킬 아이콘 살짝 블러 — 무슨 스킬인지 바로'):
## 스킬 그림판(ActionIcons) 한 칸을 살짝 흐리게, 왼쪽 아래로 스러지게, 검은 바탕은 비치게(더하기 섞기) 그린다.
## 자리만 조금 차지하고 그림은 칸 밖으로 크게 넘친다(글 뒤).

const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const SHADER := """
shader_type canvas_item;
render_mode blend_add;
uniform vec4 cell;  // 그림판 안 칸(0..1)
uniform float spread = 1.5;
void fragment() {
	vec2 at = (UV - cell.xy) / cell.zw;
	vec4 sum = vec4(0.0);
	float n = 0.0;
	for (int x = -2; x <= 2; x++) {
		for (int y = -2; y <= 2; y++) {
			float w = exp(-float(x * x + y * y) * 0.28);
			vec2 uv = clamp(UV + vec2(float(x), float(y)) * spread * TEXTURE_PIXEL_SIZE, cell.xy + cell.zw * 0.06, cell.xy + cell.zw * 0.94);
			sum += textureLod(TEXTURE, uv, 0.0) * w;
			n += w;
		}
	}
	sum /= n;
	vec2 d = (at - vec2(0.5)) * 2.0;
	float edge = 1.0 - smoothstep(0.62, 1.0, max(abs(d.x), abs(d.y)));
	float fade = smoothstep(-0.25, 0.55, at.x + (1.0 - at.y) * 0.5);
	COLOR = vec4(sum.rgb * COLOR.rgb, sum.a * edge * fade * COLOR.a);
}
"""
static var _shader: Shader

var key := "":
	set(v):
		if v != key:
			key = v
			_apply()
var big := 116.0
var _tex: AtlasTexture


static func make(k: String, size_px := 116.0) -> Control:
	var g: Control = load("res://scenes/ui/skill_ghost.gd").new()
	g.big = size_px
	g.key = k
	return g


func _init() -> void:
	custom_minimum_size = Vector2(78, 46)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	show_behind_parent = true
	texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR


func _apply() -> void:
	visible = key != ""
	if key == "":
		return
	_tex = ActionIcons.texture_of(key)
	if _shader == null:
		_shader = Shader.new()
		_shader.code = SHADER
	var m := ShaderMaterial.new()
	m.shader = _shader
	var s: Vector2 = _tex.atlas.get_size()
	m.set_shader_parameter("cell", Vector4(_tex.region.position.x / s.x, _tex.region.position.y / s.y, _tex.region.size.x / s.x, _tex.region.size.y / s.y))
	material = m
	queue_redraw()


func _draw() -> void:
	if _tex == null:
		return
	var tint := Color(1, 1, 1, 0.92)
	if ActionIcons.cell_of(key) < 0:
		tint = Color(ActionIcons.color_of(key), 0.85)
	draw_texture_rect_region(_tex.atlas, Rect2(Vector2(size.x - big + 8, -14), Vector2(big, big)), _tex.region, tint)
