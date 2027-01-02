extends RefCounted
## 화면 마감 묶음(도트 화면 pixel_view의 후처리·빛 판·외곽선 값). 2026-12-19 유적 화풍(ART_DIRECTION 4절 — 유적 실험실 견본 6).
##  ruin(기본): 해질녘 색 틀기 끔, 팔레트 당김은 해질녘 계단 대신 참고 그림 팔레트(assets/pixel/ruin_palette.json) 쪽으로(밝기 지킴, 불·효과 그대로).
##              도트마다 팔레트 색으로 딱 맞추기(snap)는 지금 그림(키트·인형)이 그 팔레트로 그려지지 않아 색이 죽어 꺼 둠 — 2단계 새 재질부터 켠다.
##              그늘·맞닿은 그림자 = 청회색(보라 아님), 낮은 곳일수록 어둡게(깊이 어둠 — 빛 판 elev), 1도트 진한 외곽선.
##  dusk: 옛 해질녘 화면(비교용 — --look=dusk).

const RUIN_PALETTE := "res://assets/pixel/ruin_palette.json"
const SNAP_MAX := 96

const LOOKS := {
	# 먹선 화풍(2026-12-22 전면 개편 시범 — 맵 art.look "ink"): 짙은 갈색 1도트 윤곽선, 촘촘한 재질(assets/ink_tex), 짧고 옅은 갈녹색 그림자, 팔레트 당김·넓은 얼룩 없음
	"ink": {
		"outline": true,
		"grade": 0.0,
		"tex_dir": "res://assets/ink_tex/",
		"kit_dir": "res://assets/ink_kit",
		"patch_mul": 0.25,
		"air_k": 0.35,
		"sun_k": 1.7,
		"cast_tint": Vector3(0.09, 0.085, 0.05),
		"cast_k": 0.8,
		"cast_len": 0.62,
		"dark_ease": 0.62,
		"kit_tone": Vector4(1.04, 0.74, 1.3, 0.55),
		"post": {"pull_k": 0.0, "snap_k": 0.0, "contrast": 1.06, "saturation": 0.82, "exposure": 1.3, "split_k": 0.15, "bloom_k": 0.25},
		"light": {"shade": Vector3(0.7, 0.72, 0.62), "shade_ao": Vector3(0.5, 0.48, 0.42), "bounce_tint": Vector3(0.78, 0.7, 0.55),
			"warm": Vector3(1.0, 0.99, 0.95), "dusk": Vector3(0.84, 0.89, 1.06), "night": Vector3(0.62, 0.78, 0.82), "vignette": 0.2, "glow_gain": 0.13, "lamp_tint": 0.6,
			"elev_col": Vector3(0.2, 0.18, 0.16), "elev_pow": 0.8, "ao_k": 0.75},
		"line": {"line_dark": 0.62, "crease_dark": 0.8, "line_tint": Vector3(1.06, 0.98, 0.92), "bg_mix": 0.3},  # 2026-12-24 비주얼 개편: 검은 테 → 맞닿은 색을 조금 눌러 겹침만 보이게(0.36이었음)
	},
	"ruin": {
		"outline": false,  # 2026-12-20 사용자: 선 빼기(외곽선이 사물을 붕 띄움 — 명암·발밑 그림자로 구분)
		"grade": 0.0,
		"kit_tone": Vector4(1.0, 0.6, 1.05, 0.0),  # 키트 판 색 맞춤(밝기·감마·채도 — kit_tone.gdshaderinc, 2026-12-20)
		"post": {"pull_k": 0.42, "snap_k": 0.0, "contrast": 1.08, "saturation": 1.04, "exposure": 1.3, "split_k": 0.6, "bloom_k": 0.3},
		"pull_palette": RUIN_PALETTE,
		"light": {"shade": Vector3(0.5, 0.58, 0.62), "shade_ao": Vector3(0.5, 0.56, 0.6), "bounce_tint": Vector3(0.72, 0.74, 0.64),
			"warm": Vector3(1.0, 0.98, 0.94), "dusk": Vector3(0.9, 0.94, 0.98), "vignette": 0.32,
			"elev_col": Vector3(0.32, 0.28, 0.26), "elev_pow": 0.8},  # 2026-12-20 그래픽 재정립 C: 낮은 곳 어둠 줄임(0.5·0.42·0.38 — 숲 바닥이 넓은 검은 판으로 뭉개짐)
		"line": {"line_dark": 0.36, "crease_dark": 0.66, "line_tint": Vector3(0.96, 1.0, 1.03), "bg_mix": 0.25},
	},
	"dusk": {
		"outline": false,
		"grade": -1.0,
		"post": {},
		"light": {},
		"line": {},
	},
}


static func get_look(name: String) -> Dictionary:
	return LOOKS.get(name, LOOKS["ruin"])


## 그림을 만들기 전에 정해 두는 값(재질 폴더·드리운 그림자 색) — pixel_view.setup 전에 battle_scene이 부른다
static func apply_static(look: Dictionary) -> void:
	preload("res://scenes/battle/terrain_ruin.gd").tex_dir = String(look.get("tex_dir", ""))
	preload("res://scenes/kit/dungeon_kit.gd").look_dir = String(look.get("kit_dir", ""))
	preload("res://scenes/battle/map_light.gd").sun_k = float(look.get("sun_k", 1.0))
	var k3 := preload("res://scenes/kit/kit3d.gd")
	k3.cast_tint = look.get("cast_tint", k3.CAST_TINT)
	k3.cast_k = float(look.get("cast_k", 1.0))
	preload("res://scenes/battle/light_field.gd").dark_ease = float(look.get("dark_ease", 0.0))
	k3.cast_len_k = float(look.get("cast_len", 1.0))


static func apply_post(post: ShaderMaterial, look: Dictionary) -> void:
	for k: String in look["post"]:
		post.set_shader_parameter(k, look["post"][k])
	if float(look["post"].get("snap_k", 0.0)) > 0.0:
		_load_snap(post)
	if look.has("pull_palette"):
		var pal := _read(look["pull_palette"])
		post.set_shader_parameter("dusk_rgb", pal[0])
		post.set_shader_parameter("dusk_lab", pal[1])
		post.set_shader_parameter("dusk_n", pal[2])


static func apply_light(mats: Array, look: Dictionary) -> void:
	for m: ShaderMaterial in mats:
		for k: String in look["light"]:
			m.set_shader_parameter(k, look["light"][k])


static func apply_line(line: ShaderMaterial, look: Dictionary) -> void:
	if line == null:
		return
	for k: String in look["line"]:
		line.set_shader_parameter(k, look["line"][k])


static func _load_snap(post: ShaderMaterial) -> void:
	var pal := _read(RUIN_PALETTE)
	post.set_shader_parameter("snap_rgb", pal[0])
	post.set_shader_parameter("snap_lab", pal[1])
	post.set_shader_parameter("snap_n", pal[2])


## 팔레트 JSON({"colors": [...]}) → [sRGB 배열, Oklab 배열, 개수] (배열은 SNAP_MAX 칸)
static func _read(path: String) -> Array:
	var rgb := PackedVector3Array()
	var lab := PackedVector3Array()
	var f := FileAccess.open(path, FileAccess.READ)
	var data: Variant = JSON.parse_string(f.get_as_text()) if f != null else null
	if data is Dictionary:
		for hex: String in data.get("colors", []):
			var c := Color(hex)
			rgb.append(Vector3(c.r, c.g, c.b))
			lab.append(PixelView.oklab(c))
	var n := mini(rgb.size(), SNAP_MAX)
	rgb.resize(SNAP_MAX)
	lab.resize(SNAP_MAX)
	return [rgb, lab, n]
