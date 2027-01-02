extends RefCounted
## 광원 표를 전역 셰이더 값으로(2027-01-02 — lamp_field.gdshaderinc). 드리운 그림자(cast_shadow)·입체 소품 그늘(prop_shade)·지형 결(ruin_terrain)이 읽는다.
## 값을 넣는 곳은 pixel_view 하나: 빛 지도가 바뀔 때 set_map, 광원을 고르거나 든 사람이 움직일 때 set_lamps.

const MAX := 16  # lamp_field.gdshaderinc의 반복 수와 같다
## 해(달)의 세기: 맵 빛 단계마다. 어두운 맵에는 해가 없다
const SUN_W := {"bright": 1.0, "dim": 0.45, "dark": 0.0}
## 일렁임: 이름 → 정도. 없는 이름은 마법·달빛처럼 거의 고르다
const FLICKER := [["evening_lamp", 0.15], ["last_lamp", 0.15], ["fire", 1.0], ["torch", 1.0], ["brazier", 1.0], ["ember", 1.0], ["camp", 1.0], ["flame", 1.0], ["candle", 0.5], ["lamp", 0.35], ["lantern", 0.35], ["carried", 0.7]]

static var relief := 1.0  # 재질 결 세기(0 = 끔, 비교 --relief=0)
static var casting := true  # 불이 드리우는 그림자(비교 --lamp_cast=0)
static var _img: Image
static var _tex: ImageTexture
static var _conf := Vector4.ZERO


static func flicker_of(id: String) -> float:
	for row: Array in FLICKER:
		if id.contains(String(row[0])):
			return float(row[1])
	return 0.15


static func set_map(d: Dictionary) -> void:
	if d.is_empty():
		RenderingServer.global_shader_parameter_set("lamp_box", Vector4.ZERO)
		return
	var o: Vector2 = d["origin"]
	var s: Vector2 = d["size"]
	RenderingServer.global_shader_parameter_set("lamp_glow", d["glow"])
	RenderingServer.global_shader_parameter_set("lamp_info", d["info"])
	RenderingServer.global_shader_parameter_set("lamp_box", Vector4(o.x, o.y, s.x, s.y))
	_conf = Vector4(_conf.x, float(d.get("sun_w", 1.0)), relief, 0.0)
	RenderingServer.global_shader_parameter_set("lamp_conf", _conf)


## pos·col = pixel_view._pick_lamps가 고른 것(col.w = 일렁임)
static func set_lamps(pos: PackedVector4Array, col: PackedVector4Array, n: int) -> void:
	if _img == null:
		_img = Image.create(MAX, 2, false, Image.FORMAT_RGBAF)
	for i in mini(n, MAX):
		_img.set_pixel(i, 0, Color(pos[i].x, pos[i].y, pos[i].z, pos[i].w))
		_img.set_pixel(i, 1, Color(col[i].x, col[i].y, col[i].z, col[i].w))
	if _tex == null:
		_tex = ImageTexture.create_from_image(_img)
		RenderingServer.global_shader_parameter_set("lamp_tex", _tex)
	else:
		_tex.update(_img)
	_conf.x = float(mini(n, MAX)) if casting else 0.0
	RenderingServer.global_shader_parameter_set("lamp_conf", _conf)
