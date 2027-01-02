class_name PixelView
extends Node
## 도트 화면(표현 계층만): 3D 세계를 작은 SubViewport에 그린 뒤 가장 가까운 점으로 확대해 띄운다.
## - 저해상도: 화면(캔버스 단위)의 1/scale_px 크기 격자. 에셋 그림을 바꾸지 않고 화면 전체를 도트처럼 보이게 한다.
##   ss(초표본)배 크게 그린 뒤 ss×ss를 평균해 한 도트로(64px 그림을 작게 줄일 때 점이 튀지 않게).
## - 카메라 픽셀 맞춤: 도트 카메라를 저해상도 1칸 단위로 맞춰 움직이고, 남은 끝수만큼 화면 그림을 밀어
##   카메라를 옮겨도 바닥·벽 도트가 떨리지 않는다(직교·회전 없음이라 오른쪽·위 두 축만 맞추면 된다).
## - 외곽선: 깊이 차이로 1도트 선(pixel_outline.gdshader — 서 있는 판은 불투명 사전 패스라 깊이를 쓴다).
## - 색 줄이기·Bayer 디더링: pixel_post.gdshader. 팔레트 assets/pixel/palette.png(가로 1줄, 최대 128색)는 게임 화면·에셋에서
##   뽑은 색(k-평균) + 어두운 회색 단계 + 강조 색상환(주문·표시용)으로 만들었다. 디더 무늬는 세계에 붙어 미끄러지지 않는다.
## 원래 카메라(battle_scene.camera)는 그대로 두고 광선 고르기·화면 투영(HP 막대 등)에 쓴다. 본 화면의 3D 그리기만 끈다.
## UI(CanvasLayer)는 원래 해상도 그대로.

const OUTLINE_LAYER := 1 << 19  # 외곽선 판의 그림 층(도트 카메라만 본다)
const REFL_LAYER := 1 << 18  # 거울 카메라만 보는 그림 층(거울 카메라의 빛 판, 물가 소품의 반사 짝)
const WATER_LAYER := 1 << 17  # 물 표면 그물(거울 카메라는 보지 않는다 — map_view)
const MAIN_ONLY_LAYER := 1 << 16  # 도트 카메라만 보는 그림(물가 소품 원본 — 거울 카메라는 발을 바닥에 내린 짝을 본다)
const BACK_LAYER := 1 << 15  # 배경 카메라의 빛 판(그 카메라만 — view_clip.gdshaderinc도 이 비트로 배경 카메라를 알아본다)
const MAIN_MASK := 0xFFFFF & ~REFL_LAYER & ~BACK_LAYER
const BACK_MASK := 0xFFFFF & ~REFL_LAYER & ~OUTLINE_LAYER
const REFL_MASK := 0xFFFFF & ~OUTLINE_LAYER & ~WATER_LAYER & ~MAIN_ONLY_LAYER & ~BACK_LAYER
const LampField := preload("res://scenes/battle/lamp_field.gd")
const StepField := preload("res://scenes/battle/step_field.gd")
const Seat := preload("res://scenes/battle/dot_seat.gd")
const V_T := 64.0  # 확대 1에서 세계 1유닛 = 64px(view3d.T)
const ART_DOT := 1.0 / 32.0  # 그림 1도트 = 세계 1/32유닛(키트 64px 그림의 2×2화소)
const DOTS_PX := 2.0  # 확대 1에서 그림 1도트 = 캔버스 2px
## 도트 화면 확대 단계: 그림 1도트가 화면 정수 칸(1·2·3·4px)이 되게 끊는다(굵고 얇은 도트가 섞이지 않게)
const ZOOM_STEPS := [0.5, 1.0, 1.5, 2.0]


## 연속 확대 → 가장 가까운 단계(로그 거리)
## 1도트가 실제 화면에서 정수 px가 되는 확대(2027-01-02): 창이 1280×720의 정수 배가 아니면(아이패드 1.84배) 도트가 3px·4px로 섞였다.
## stretch = 캔버스 1px이 실제 몇 px인가. 딱 가운데면 기본 확대(1) 쪽으로.
static func even_zoom(z: float, stretch: float) -> float:
	var d := DOTS_PX * z * maxf(stretch, 0.01)
	var n := roundf(d - 0.01) if z > 1.0 else roundf(d + 0.01)
	return maxf(n, 1.0) / d * z


## 캔버스 1px = 실제 화면 몇 px(창 크기 / 1280×720 늘림)
static func screen_scale(v: Viewport) -> float:
	return maxf(v.get_screen_transform().get_scale().y, 0.01) if v != null else 1.0


static func snap_zoom(z: float) -> float:
	var best: float = ZOOM_STEPS[0]
	for s: float in ZOOM_STEPS:
		if absf(log(z / s)) < absf(log(z / best)):
			best = s
	return best

## 도트 화면 켜기(0이면 끔). 확대 1에서 그림 1도트 = 캔버스 scale_px(=2)px — 실제 크기는 확대 단계를 따른다(sync).
var scale_px := 2
## 초표본 배수(1 = 저해상도에 바로 그림)
var ss := 1
## 팔레트로 색 줄이기
var palette := false
## 디더 세기(밝기 흔들림 폭, Oklab L)
var dither := 0.06
const PALETTE_PATH := "res://assets/pixel/palette.png"
const PAL_MAX := 128
## 외곽선 켜기
var outline := true  # 2026-12-19 유적 화풍(견본 6) — 1도트 진한 외곽선 다시 켬(2026-12-14 걷음을 뒤집음, ART_DIRECTION 4절)
## 화면 마감 묶음(screen_look.gd — "ruin" 기본, "dusk" 옛 해질녘 비교용)
var look := "ruin"
const ScreenLook := preload("res://scenes/battle/screen_look.gd")
## 화면에 씌우는 빛과 그림자(pixel_light.gdshader — 곱하기 판 + 더하기 판, 빛 지도는 map_view._build_lighting)
var lighting := true
var _light_mats: Array[ShaderMaterial] = []
## 물 반사(거울 카메라): 물 높이 거울 아래에서 올려다본 세계를 그림 도트 해상도로 그려 물 셰이더(overlay.gdshader)가 찾는다.
## 곱하기 빛 판을 거울 카메라에도 붙여 비친 세계에도 빛 색과 그림자가 입혀진다. 반사 표면이 없는 맵은 그리지 않는다.
var reflection := true
var rvp: SubViewport
var rcam: Camera3D
var _refl_on := false
## 건물 위층(house_plans.gd): 위층 밑·둘레에 깔 본 지역 그림(배경 카메라 = 도트 카메라를 층 구역 → 집 자리로 옮긴 것). 위층에 있을 때만 그린다.
var bvp: SubViewport
var bcam: Camera3D
var _back := Vector2i.ZERO  # 층 구역 − 집 자리(칸). 0이면 끔
var _back_mats: Array[ShaderMaterial] = []
var _refl_h := 0.0
var _water_mats: Array[ShaderMaterial] = []

var source: Camera3D
var vp: SubViewport
var cam: Camera3D
var rect: TextureRect
## 후처리 창(렉 줄이기 6차 2026-12-26): 도트 화면 크기 그대로 한 번 — 전에는 본 화면 그림(rect)에 붙어 기기 원해상도(아이패드 약 4~5배 화소)로 같은 계산을 되풀이했다
var pvp: SubViewport
var post_rect: TextureRect
var layer: CanvasLayer
var _post: ShaderMaterial
## 해질녘 보정 세기 강제(--grade, 음수 = 맵 art.time을 따름)
var grade_override := -1.0
var _line: ShaderMaterial
var line_view: MeshInstance3D  # 외곽선 판(마감이 켜고 끈다)
var outline_fixed := false  # --pixel_outline으로 정해 둠
var _lo := Vector2i.ZERO


## 다른 화면(에필로그)이 다 덮은 동안 세계를 그리지 않는다. 되돌리는 길은 없다 — 그 화면이 끝나면 장면을 새로 연다.
func pause() -> void:
	_refl_on = false
	for v: SubViewport in [vp, bvp, rvp, pvp]:
		if v != null:
			v.render_target_update_mode = SubViewport.UPDATE_DISABLED


func setup(main_camera: Camera3D) -> void:
	source = main_camera
	if scale_px <= 0:
		return
	var main_vp := get_viewport()
	vp = SubViewport.new()
	vp.world_3d = main_vp.find_world_3d()
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.screen_space_aa = Viewport.SCREEN_SPACE_AA_DISABLED
	vp.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	pvp = SubViewport.new()
	pvp.disable_3d = true
	pvp.gui_disable_input = true
	pvp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(pvp)
	pvp.add_child(vp)  # 자식 화면이 먼저 그려져 같은 프레임 그림을 후처리한다
	cam = Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.near = source.near
	cam.far = source.far
	vp.add_child(cam)
	cam.make_current()
	_add_outline()
	if lighting:
		_add_lighting()
	if reflection:
		_add_reflection()
	if lighting:
		_add_backdrop()
	cam.cull_mask = MAIN_MASK
	layer = CanvasLayer.new()
	layer.layer = -1  # 세계 그림은 맨 뒤(HP 막대 0층, UI 위층)
	add_child(layer)
	rect = TextureRect.new()
	rect.texture = pvp.get_texture()
	rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	rect.stretch_mode = TextureRect.STRETCH_SCALE
	rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_post = ShaderMaterial.new()
	_post.shader = preload("res://scenes/battle/pixel_post.gdshader")
	post_rect = TextureRect.new()
	post_rect.texture = vp.get_texture()
	post_rect.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	post_rect.stretch_mode = TextureRect.STRETCH_SCALE
	post_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	post_rect.material = _post
	pvp.add_child(post_rect)
	_post.set_shader_parameter("dither", dither)
	if palette:
		_load_palette()
	_setup_light2()
	set_look(look)
	layer.add_child(rect)
	main_vp.disable_3d = true  # 본 화면은 3D를 다시 그리지 않는다(도트 화면이 대신)
	sync()


## 화면 마감 바꾸기(맵마다 — art.look, scene_flow._setup_world): 다른 마감에만 있던 값은 셰이더 기본값으로 되돌린다
func set_look(id: String) -> void:
	look = id
	var lk := ScreenLook.get_look(id)
	for part: Array in [["post", [_post]], ["light", _light_mats + _back_mats], ["line", [_line]]]:
		for other: Dictionary in ScreenLook.LOOKS.values():
			for k: String in other[part[0]]:
				for m: ShaderMaterial in part[1]:
					m.set_shader_parameter(k, null)
	ScreenLook.apply_static(lk)
	ScreenLook.apply_post(_post, lk)
	ScreenLook.apply_light(_light_mats, lk)
	ScreenLook.apply_light(_back_mats, lk)
	ScreenLook.apply_line(_line, lk)
	RenderingServer.global_shader_parameter_set("kit_tone", lk.get("kit_tone", Vector4(1, 1, 1, 0)))  # 키트 판 색 맞춤(kit_tone.gdshaderinc)
	if float(lk["grade"]) >= 0.0 and grade_override < 0.0:
		grade_override = float(lk["grade"])
	line_view.visible = outline if outline_fixed else bool(lk["outline"])


## 카메라 자세를 1도트(step 유닛) 격자에 맞춘다: 카메라 오른쪽·위 축 성분만 반올림(앞뒤 깊이는 그대로).
## → {xform: 맞춘 자세, da·db: 옮긴 거리(오른쪽·위, 유닛), ia·ib: 격자 번호}
static func snap(xf: Transform3D, step: float) -> Dictionary:
	var r := xf.basis.x
	var up := xf.basis.y
	var a := xf.origin.dot(r)
	var b := xf.origin.dot(up)
	var ia := roundf(a / step)
	var ib := roundf(b / step)
	var da := ia * step - a
	var db := ib * step - b
	return {"xform": Transform3D(xf.basis, xf.origin + r * da + up * db), "da": da, "db": db, "ia": int(ia), "ib": int(ib)}


## 팔레트 그림(가로 한 줄) → 셰이더 색 배열(sRGB·Oklab)
func _load_palette() -> void:
	var tex: Texture2D = load(PALETTE_PATH)
	if tex == null:
		return
	var img := tex.get_image()
	if img.is_compressed():
		img.decompress()
	var n := mini(img.get_width(), PAL_MAX)
	var rgb := PackedVector3Array()
	var lab := PackedVector3Array()
	for x in n:
		var c := img.get_pixel(x, 0)
		rgb.append(Vector3(c.r, c.g, c.b))
		lab.append(oklab(c))
	rgb.resize(PAL_MAX)
	lab.resize(PAL_MAX)
	_post.set_shader_parameter("pal_rgb", rgb)
	_post.set_shader_parameter("pal_lab", lab)
	_post.set_shader_parameter("pal_count", n)


## sRGB 색 → Oklab(L, a, b). 셰이더의 oklab()과 같은 식.
static func oklab(c: Color) -> Vector3:
	var l := Vector3(_lin(c.r), _lin(c.g), _lin(c.b))
	var m := Vector3(
		l.dot(Vector3(0.4122214708, 0.5363325363, 0.0514459929)),
		l.dot(Vector3(0.2119034982, 0.6806995451, 0.1073969566)),
		l.dot(Vector3(0.0883024619, 0.2817188376, 0.6299787005)))
	m = Vector3(pow(m.x, 1.0 / 3.0), pow(m.y, 1.0 / 3.0), pow(m.z, 1.0 / 3.0))
	return Vector3(
		m.dot(Vector3(0.2104542553, 0.7936177850, -0.0040720468)),
		m.dot(Vector3(1.9779984951, -2.4285922050, 0.4505937099)),
		m.dot(Vector3(0.0259040371, 0.7827717662, -0.8086757660)))


static func _lin(v: float) -> float:
	return v / 12.92 if v <= 0.04045 else pow((v + 0.055) / 1.055, 2.4)


## 외곽선 판: 도트 카메라 앞에 붙인 화면 가득 판(정점 셰이더가 화면을 덮는다)
func _add_outline() -> void:
	var mi := MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = Vector2(2, 2)
	mi.mesh = q
	_line = ShaderMaterial.new()
	_line.shader = preload("res://scenes/battle/pixel_outline.gdshader")
	_line.render_priority = 126  # 빛 판 다음(도트 효과 127은 그 뒤 — 빛·외곽선 위에 제 밝기로)
	mi.material_override = _line
	mi.layers = OUTLINE_LAYER
	mi.extra_cull_margin = 16384.0
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mi.position = Vector3(0, 0, -2)
	cam.add_child(mi)
	line_view = mi


## 거울 카메라: 물 높이에 대고 도트 카메라를 뒤집은 자리(아래)에서 위로 올려다본다(회전만 — 그림은 위아래가 뒤집혀 담기고
## 물 셰이더가 거울 위치를 이 카메라 행렬로 찾으니 따로 뒤집지 않는다). 빈 곳은 투명 → 물 셰이더가 하늘 색.
func _add_reflection() -> void:
	rvp = SubViewport.new()
	rvp.world_3d = vp.world_3d
	rvp.transparent_bg = true
	rvp.render_target_update_mode = SubViewport.UPDATE_DISABLED
	rvp.msaa_3d = Viewport.MSAA_DISABLED
	rvp.size = Vector2i(4, 4)
	vp.add_child(rvp)  # 도트 화면보다 먼저 그린다
	rcam = Camera3D.new()
	rcam.projection = Camera3D.PROJECTION_ORTHOGONAL
	rcam.cull_mask = REFL_MASK
	rvp.add_child(rcam)
	rcam.make_current()
	# 곱하기 판만(색 틀기·그림자) — 더하기 판은 알파까지 더해 투명 바탕(하늘 자리)을 메운다. 광원 빛은 물 셰이더의 빛 반짝임 층이 맡는다.
	for i in mini(_light_mats.size(), 1):
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		q.size = Vector2(2, 2)
		mi.mesh = q
		mi.material_override = _light_mats[i]
		mi.layers = REFL_LAYER
		mi.extra_cull_margin = 16384.0
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.position = Vector3(0, 0, -2.1 - i * 0.01)
		rcam.add_child(mi)


## 배경 카메라: 도트 화면(vp)의 자식 — 자식 화면이 먼저 그려져 같은 프레임 그림을 쓴다
func _add_backdrop() -> void:
	bvp = SubViewport.new()
	bvp.world_3d = vp.world_3d
	bvp.render_target_update_mode = SubViewport.UPDATE_DISABLED
	bvp.msaa_3d = Viewport.MSAA_DISABLED
	bvp.size = Vector2i(4, 4)
	vp.add_child(bvp)
	bcam = Camera3D.new()
	bcam.projection = Camera3D.PROJECTION_ORTHOGONAL
	bcam.cull_mask = BACK_MASK
	bvp.add_child(bcam)
	bcam.make_current()
	for i in 2:
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		q.size = Vector2(2, 2)
		mi.mesh = q
		var m := _light_mats[i].duplicate() as ShaderMaterial
		mi.material_override = m
		mi.layers = BACK_LAYER
		mi.extra_cull_margin = 16384.0
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.position = Vector3(0, 0, -2.1 - i * 0.01)
		bcam.add_child(mi)
		_back_mats.append(m)


## 위층 화면: off = 층 구역 − 집 자리(칸). ZERO면 끔
func set_backdrop(off: Vector2i) -> void:
	if off == _back or bvp == null:
		return
	_back = off
	var on := off != Vector2i.ZERO
	bvp.render_target_update_mode = SubViewport.UPDATE_ALWAYS if on else SubViewport.UPDATE_DISABLED
	for m in _light_mats:
		m.set_shader_parameter("back_on", on)
		m.set_shader_parameter("back_tex", bvp.get_texture() if on else null)


## 물 반사 켜기: on(반사 표면 있음)·거울 높이 h·물 셰이더 재질들(map_view의 floors_overlay)
func set_reflection(on: bool, h: float, mats: Array, blocks: Array = []) -> void:
	_refl_on = on and rvp != null
	_refl_h = h
	_refl_blocks = blocks
	_water_mats.clear()
	for m: Variant in mats:
		if m is ShaderMaterial:
			_water_mats.append(m)
			(m as ShaderMaterial).set_shader_parameter("refl_on", _refl_on)
			if rvp != null:
				(m as ShaderMaterial).set_shader_parameter("refl_tex", rvp.get_texture())
	if rvp != null:
		rvp.render_target_update_mode = SubViewport.UPDATE_ALWAYS if _refl_on else SubViewport.UPDATE_DISABLED


var _refl_blocks: Array = []
## 거울 그림 크기를 이 도트 배수로 올려 잡는다(화면을 움직일 때마다 그림 버퍼를 새로 만들지 않게)
const REFL_QUANT := 16


## 거울 카메라를 화면에 보이는 물(반사 칸 묶음)만 덮게 좁힌다 — 물 셰이더는 거울 카메라 행렬로 찾으니 그림은 같고,
## 물 밖 소품은 그리지 않는다(렉 줄이기 2026-11-29). 도트 격자는 화면 전체 거울과 같은 자리(가운데 기준 1도트 단위).
## 돌려줌: {} = 화면에 물 없음(거울 끔) | {size, cam_size, xform}. blocks가 비면 화면 전체.
func _refl_fit(base: Transform3D, rs: Vector2i, cam_h: float) -> Dictionary:
	var dpu := float(rs.y) / cam_h  # 1유닛 = 거울 몇 도트
	var hw := float(rs.x) / dpu * 0.5
	var hh := cam_h * 0.5
	var lo := Vector2(-hw, -hh)
	var hi := Vector2(hw, hh)
	if not _refl_blocks.is_empty():
		var bx := base.basis.x
		var by := base.basis.y
		var any := false
		var mn := Vector2(INF, INF)
		var mx := Vector2(-INF, -INF)
		for b: Array in _refl_blocks:
			var r: Rect2 = b[0]
			for y: float in [2.0 * _refl_h - float(b[1]), 2.0 * _refl_h - float(b[2])]:  # 물 셰이더가 찾는 자리 = 물 높이를 거울에 뒤집은 점
				for cx: float in [r.position.x, r.end.x]:
					for cz: float in [r.position.y, r.end.y]:
						var v := Vector3(cx, y, cz) - base.origin
						var q := Vector2(v.dot(bx), v.dot(by))
						mn = mn.min(q)
						mx = mx.max(q)
			any = true
		if not any:
			return {}
		mn -= Vector2(0.5, 0.5)  # 물결 흔들림 여유
		mx += Vector2(0.5, 0.5)
		lo = lo.max(mn)
		hi = hi.min(mx)
		if hi.x <= lo.x or hi.y <= lo.y:
			return {}
	var x0 := floorf(lo.x * dpu)
	var y0 := floorf(lo.y * dpu)
	var nx := int(ceilf(hi.x * dpu) - x0)
	var ny := int(ceilf(hi.y * dpu) - y0)
	nx = mini(nx + posmod(-nx, REFL_QUANT), rs.x + REFL_QUANT)
	ny = mini(ny + posmod(-ny, REFL_QUANT), rs.y + REFL_QUANT)
	var c := Vector2(x0 + nx * 0.5, y0 + ny * 0.5) / dpu
	return {"size": Vector2i(maxi(nx, 1), maxi(ny, 1)), "cam_size": float(ny) / dpu,
		"xform": Transform3D(base.basis, base.origin + base.basis.x * c.x + base.basis.y * c.y)}


## 도트 카메라 자세를 높이 h 거울에 뒤집은 자세(위치는 거울상, 보는 방향은 위로 — 오른손 좌표 그대로)
static func mirror_xform(xf: Transform3D, h: float) -> Transform3D:
	var x := xf.basis.x
	var z := Vector3(xf.basis.z.x, -xf.basis.z.y, xf.basis.z.z)
	var y := z.cross(x)
	var o := Vector3(xf.origin.x, 2.0 * h - xf.origin.y, xf.origin.z)
	return Transform3D(Basis(x, y, z), o)


## 빛 판 두 장: 곱하기(색 틀기·그림자·가장자리) → 더하기(광원 빛 웅덩이). 외곽선(127)보다 먼저.
func _add_lighting() -> void:
	var sh: Shader = preload("res://scenes/battle/pixel_light.gdshader")
	var add_sh := Shader.new()
	add_sh.code = sh.code.replace("blend_mul", "blend_add").replace("const int mode = 0;", "const int mode = 1;")
	for i in 2:
		var mi := MeshInstance3D.new()
		var q := QuadMesh.new()
		q.size = Vector2(2, 2)
		mi.mesh = q
		var m := ShaderMaterial.new()
		m.shader = sh if i == 0 else add_sh
		m.render_priority = 124 + i
		mi.material_override = m
		mi.layers = OUTLINE_LAYER
		mi.extra_cull_margin = 16384.0
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.position = Vector3(0, 0, -2.1 - i * 0.01)
		cam.add_child(mi)
		_light_mats.append(m)


## 효과 광원(vfx.gd — 터지는 주문·불꽃이 잠깐 둘레를 물들인다): [[세계 위치, 반지름(칸), 색, 세기], ...] 최대 8개. 더하기 판에 더한다.
func set_dyn_lights(lights: Array) -> void:
	if _light_mats.size() < 2:
		return
	var pos := PackedVector4Array()
	var col := PackedVector4Array()
	for l: Array in lights:
		var p: Vector3 = l[0]
		var c: Color = l[2]
		pos.append(Vector4(p.x, p.z, float(l[1]), float(l[3])))
		col.append(Vector4(c.r, c.g, c.b, 0.0))
	var n := pos.size()
	pos.resize(8)
	col.resize(8)
	for m: ShaderMaterial in [_light_mats[1]] + _back_mats.slice(1):
		m.set_shader_parameter("dyn_pos", pos)
		m.set_shader_parameter("dyn_col", col)
		m.set_shader_parameter("dyn_n", n)


## 빛 지도를 넣는다(map_view.lighting — {glow, info, shadow, origin, size}). 빈 사전이면 끈다.
## mv(map_view)를 주면 광원 위치도 넣어 면 방향(노멀)으로 비춘다(2026-12-12 — LightField.lamps).
## 층 구역 밖 가리기(floor_links.gd): 칸 구역 r 밖을 검게. 빈 구역이면 끔.
var _view_box := Vector4(0, 0, -1, -1)


func set_view_box(r: Rect2) -> void:
	var b := Vector4(r.position.x, r.position.y, r.end.x, r.end.y) if r.size.x > 0 else Vector4(0, 0, -1, -1)
	if b == _view_box:
		return
	_view_box = b
	for m in _light_mats:
		m.set_shader_parameter("view_box", b)


func set_lighting(d: Dictionary, mv: Node = null) -> void:
	if mv != null:
		_lamps = LightField.lamps(mv.grid, mv.ground_at, mv._light_color)
		_lamp_t = 0
		_pick_lamps()
	LampField.set_map(d)
	for m in _light_mats + _back_mats:
		m.set_shader_parameter("on", not d.is_empty())
		if not d.is_empty():
			m.set_shader_parameter("glow_tex", d["glow"])
			m.set_shader_parameter("info_tex", d["info"])
			m.set_shader_parameter("shadow_tex", d["shadow"])
			m.set_shader_parameter("flat_tex", d.get("flat"))
			m.set_shader_parameter("dim_tex", d.get("dim"))
			m.set_shader_parameter("l_origin", d["origin"])
			m.set_shader_parameter("l_size", d["size"])
			m.set_shader_parameter("patch_k", float(d.get("patch", 0.0)) * float(ScreenLook.get_look(look).get("patch_mul", 1.0)))
			m.set_shader_parameter("elev", d.get("elev", Vector3.ZERO))
			m.set_shader_parameter("mist", d.get("mist", Vector4.ZERO))
			m.set_shader_parameter("mist_col", d.get("mist_col", Vector3(0.62, 0.72, 0.76)))
			m.set_shader_parameter("roof_lv", float(d.get("roof_lv", 1.0)))
			m.set_shader_parameter("haze", float(d.get("haze", 0.0)) * float(ScreenLook.get_look(look).get("air_k", 1.0)))
	if _line != null:
		var pm: Dictionary = d.get("plants", {})
		_line.set_shader_parameter("plant_on", not pm.is_empty())
		if not pm.is_empty():
			_line.set_shader_parameter("plant_tex", pm["tex"])
			_line.set_shader_parameter("plant_origin", pm["origin"])
			_line.set_shader_parameter("plant_size", pm["size"])
		var my: Array = d.get("mist", [])
		_line.set_shader_parameter("mist_y", Vector2(my[0], my[1]) if my.size() > 1 else Vector2(-9999.0, -9999.0))
		var bm: Dictionary = d.get("banks", {})
		_line.set_shader_parameter("bank_on", not bm.is_empty())
		if not bm.is_empty():
			_line.set_shader_parameter("bank_tex", bm["tex"])
			_line.set_shader_parameter("bank_size", bm["size"])
	if not d.is_empty() and _post != null:
		_post.set_shader_parameter("grade", grade_override if grade_override >= 0.0 else float(d.get("grade", 0.0)))


## 빛 2단계(2026-12-12): 맞닿은 그림자·반사광(빛 판)·은은한 번짐·해질녘 팔레트 당김(후처리). --light2=0이면 끔(비교용).
const DUSK_PALETTE := "res://assets/pixel/dusk_palette.json"


func _setup_light2() -> void:
	var ua := OS.get_cmdline_user_args()
	var off := "--light2=0" in ua
	LampField.relief = 0.0 if "--relief=0" in ua else 1.0
	LampField.casting = not "--lamp_cast=0" in ua
	# 하나씩 끄기(비교): --relief=0(재질 결) --lamp_cast=0(불 그림자) --ao=0 --bounce=0 --bloom=0 --pull=0
	for m in _light_mats + _back_mats:
		for k: String in ["ao", "bounce"]:
			if off or ("--%s=0" % k) in ua:
				m.set_shader_parameter(k + "_k", 0.0)
	for k: String in ["bloom", "pull"]:
		if off or ("--%s=0" % k) in ua:
			_post.set_shader_parameter(k + "_k", 0.0)
	if off:
		return
	var f := FileAccess.open(DUSK_PALETTE, FileAccess.READ)
	if f == null:
		return
	var data: Variant = JSON.parse_string(f.get_as_text())
	if not data is Dictionary:
		return
	var rgb := PackedVector3Array()
	var lab := PackedVector3Array()
	for ramp: String in data.get("ramps", {}):
		if ramp == "accent":
			continue  # 강조색은 지형으로 당기지 않는다
		for hex: String in data["ramps"][ramp].get("colors", []):
			var c := Color(hex)
			rgb.append(Vector3(c.r, c.g, c.b))
			lab.append(oklab(c))
	var n := mini(rgb.size(), 96)
	rgb.resize(96)
	lab.resize(96)
	_post.set_shader_parameter("dusk_rgb", rgb)
	_post.set_shader_parameter("dusk_lab", lab)
	_post.set_shader_parameter("dusk_n", n)


## 광원이 많으면(큰 맵) 카메라에서 가까운 LAMP_MAX개만 빛 판에 넣는다
const LAMP_MAX := 16
const LightField := preload("res://scenes/battle/light_field.gd")
var _lamps: Array = []
var _lamp_t := 0


func _pick_lamps() -> void:
	if _light_mats.is_empty():
		return
	var list := _lamps
	if list.size() > LAMP_MAX and source != null:
		var f := source.global_position
		var fwd := -source.global_transform.basis.z
		if absf(fwd.y) > 0.01:
			f += fwd * (-f.y / fwd.y)  # 카메라가 보는 땅 자리
		var fc := Vector2(f.x, f.z)
		list = list.duplicate()
		list.sort_custom(func(a: Array, b: Array) -> bool:
			return Vector2(a[0].x, a[0].z).distance_squared_to(fc) < Vector2(b[0].x, b[0].z).distance_squared_to(fc))
		list = list.slice(0, LAMP_MAX)
	var pos := PackedVector4Array()
	var col := PackedVector4Array()
	for l: Array in list:
		pos.append(l[0])
		var c: Color = l[1]
		col.append(Vector4(c.r, c.g, c.b, float(l[2])))
	var n := pos.size()
	pos.resize(LAMP_MAX)
	col.resize(LAMP_MAX)
	for m in _light_mats + _back_mats:
		m.set_shader_parameter("lamp_pos", pos)
		m.set_shader_parameter("lamp_col", col)
		m.set_shader_parameter("lamp_n", n)
	LampField.set_lamps(pos, col, n)


## 든 횃불은 사람과 함께 매끄럽게(빛 지도는 칸이 바뀔 때만 고친다)
func _carry_lamps() -> void:
	var moved := false
	for l: Array in _lamps:
		var v: Variant = _actors.get(l[3]) if l[3] != null and is_instance_valid(l[3]) else null
		if v == null or not is_instance_valid(v):
			continue
		var at: Vector3 = (v as Node3D).global_position
		var was: Vector4 = l[0]
		if Vector2(at.x - was.x, at.z - was.z).length_squared() > 0.0002:
			l[0] = Vector4(at.x, at.y + LightField.HELD_H, at.z, was.w)
			moved = true
	if moved:
		_pick_lamps()


var _actors := {}  # 생물 → actor_view(actor_mask.gd)
var _actors_at := Vector3.ZERO


## 캐릭터 자리(외곽선·빛 판이 캐릭터를 따로 다룬다 — actor_mask.gd). sync 뒤에 부른다.
## 실제 셈은 그리기 직전에 — 캐릭터는 이 뒤에 움직여서, 여기서 재면 걷는 동안 한 프레임 전 자리라 '캐릭터가 아닌 것'이 된다
## (2026-12-24: 걷는 캐릭터에만 외곽선이 생기고 앞사람 몸에 뒷사람 실루엣이 비쳤다)
func set_actors(views: Dictionary, center: Vector3) -> void:
	_actors = views
	_actors_at = center
	if not RenderingServer.frame_pre_draw.is_connected(_mask_actors):
		RenderingServer.frame_pre_draw.connect(_mask_actors)


func _mask_actors() -> void:
	if vp != null and source != null and is_inside_tree():
		var stills := get_tree().get_nodes_in_group(Seat.STILL)
		_carry_lamps()
		StepField.update(_actors, _actors_at, get_process_delta_time())
		Seat.apply(_actors, stills, cam, ART_DOT)
		preload("res://scenes/battle/actor_mask.gd").apply(_light_mats.slice(1) + [_line], _actors, _actors_at, cam, stills)


## 원래 카메라를 따라 도트 카메라를 맞춘다(매 프레임).
func sync() -> void:
	if vp == null or source == null:
		return
	_lamp_t += 1
	if _lamps.size() > LAMP_MAX and _lamp_t % 30 == 0:
		_pick_lamps()
	var screen := get_viewport().get_visible_rect().size
	var u := source.size / screen.y  # 캔버스 1px = 세계 몇 유닛
	# 그림 1도트(지형 그림 2×2화소 = 세계 1/32유닛) = 화면 2 × 확대 px. 화면 버퍼 1화소 = 1도트(2027-01-02 — 전에는 반 도트까지 그려 가장자리·하늘·고리가 반 도트씩 어긋났다). 최소 캔버스 1px.
	var zoom := 1.0 / (V_T * u)
	var st := screen_scale(get_viewport())
	var bpx := maxf(roundf(zoom * DOTS_PX * st), 1.0) / st  # 버퍼 1화소 = 캔버스 몇 px(실제 화면에서는 꼭 정수 px)
	var blk := int(round(DOTS_PX * zoom / bpx))  # 그림 1도트 = 버퍼 몇 화소(늘 1. 그 아래로 줄이면 1화소에 여러 도트)
	blk = maxi(blk, 1)
	var lo := Vector2i(int(ceil(screen.x / bpx)) + 2 * blk, int(ceil(screen.y / bpx)) + 2 * blk)
	lo += Vector2i(posmod(-lo.x, 2 * blk), posmod(-lo.y, 2 * blk))  # 그림 도트 2개 배수: 가운데가 도트 경계에
	if lo != _lo:
		_lo = lo
		vp.size = lo * ss
		pvp.size = lo
		post_rect.size = Vector2(lo)
	var step := ART_DOT  # 카메라는 그림 도트(세계 1/32유닛) 격자에 맞춘다 — 확대와 상관없이 지형 도트가 늘 같은 자리
	var sn := snap(source.transform, step)
	var da: float = sn["da"]
	var db: float = sn["db"]
	var ia: int = sn["ia"]
	var ib: int = sn["ib"]
	cam.transform = sn["xform"]
	cam.size = lo.y * step / blk
	for m in _light_mats + _back_mats:
		m.set_shader_parameter("px_unit", float(lo.y * ss) / cam.size)
		m.set_shader_parameter("dot_blk", blk * ss)  # 깊이 그림 화소 / 세계 1유닛(맞닿은 그림자 반지름)
	RenderingServer.global_shader_parameter_set("dot_px", float(blk * ss))  # 키트 판 도트 맞춤 표본(kit_tone.gdshaderinc dot_uv)
	if is_inside_tree():
		preload("res://scenes/kit/solid_props.gd").set_dot(blk * ss, get_tree())
	cam.near = source.near
	cam.far = source.far
	if _back != Vector2i.ZERO:
		if bvp.size != vp.size:
			bvp.size = vp.size
		var bx := source.transform
		bx.origin -= Vector3(_back.x, 0, _back.y)
		bcam.transform = snap(bx, step)["xform"]
		bcam.size = cam.size
		bcam.near = cam.near
		bcam.far = cam.far
	var full := Vector2(lo) * bpx
	rect.size = (full * st).round()
	# 실제 화소에 딱 놓는다: 도트 경계가 화소 가운데에 걸리면 어떤 줄은 한 px 넓고 어떤 줄은 좁아진다(2027-01-02)
	# (그림 판은 자리를 캔버스 px로 반올림하니 층의 변환으로 놓는다)
	var sv := get_viewport().get_screen_transform().get_scale().max(Vector2(0.01, 0.01))  # 가로·세로가 아주 조금 다를 수 있다(889.5줄 → 889줄)
	layer.transform = Transform2D(0.0, Vector2.ONE / sv, 0.0, ((screen / 2.0 - full / 2.0 + Vector2(da, -db) / u) * sv).round() / sv)
	_post.set_shader_parameter("lo_size", Vector2(lo))
	_post.set_shader_parameter("ss", ss)
	# 디더 무늬를 세계에 붙인다: 화면 왼쪽 위 화소의 세계 화소 번호(아래가 +y)
	_post.set_shader_parameter("origin_px", Vector2i(ia * blk - lo.x / 2, -ib * blk - lo.y / 2))
	if _refl_on:
		# 거울 그림은 그림 도트 해상도(버퍼의 1/blk) — 물결로 흔들리니 충분하다
		var rs := Vector2i(maxi(lo.x / blk, 1), maxi(lo.y / blk, 1))
		var base := mirror_xform(cam.transform if _back == Vector2i.ZERO else bcam.transform, _refl_h)
		var fit := _refl_fit(base, rs, cam.size)
		rvp.render_target_update_mode = SubViewport.UPDATE_DISABLED if fit.is_empty() else SubViewport.UPDATE_ALWAYS
		if fit.is_empty():
			_sync_tail(blk)
			return
		if rvp.size != fit["size"]:
			rvp.size = fit["size"]
		rcam.transform = fit["xform"]
		rcam.size = fit["cam_size"]
		rcam.near = cam.near
		rcam.far = cam.far
		var vpm := Projection(rcam.get_camera_projection()) * Projection(rcam.transform.affine_inverse())
		for m in _water_mats:
			m.set_shader_parameter("refl_mat", vpm)
			m.set_shader_parameter("refl_h", _refl_h)
	_sync_tail(blk)


func _sync_tail(blk: int) -> void:
	if _line != null:
		_line.set_shader_parameter("ss", float(ss * blk))  # 외곽선 두께 = 그림 1도트
		_line.set_shader_parameter("depth_range", cam.far - cam.near)

