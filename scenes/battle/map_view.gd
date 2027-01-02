class_name MapView3D
extends Node3D
## 3/4 탑뷰 맵 그리기(표현 계층, 3D). GridWorld를 읽어 던전 에셋 키트(assets/dungeon_kit, scenes/kit/dungeon_kit.gd) 그림으로 쌓는다.
## 좌표는 view3d.gd(1칸 = 1유닛, 높이 1단계 = 1유닛).
## - 바닥: 칸마다 높이에 놓인 네모(키트 바닥 4×4 이어지는 그림). 맵 데이터 art.floors(범례 글자 → 키트 바닥)·재질 기본값.
##   floor.gdshader가 칸 데이터 텍스처(_info_tex·_cells_tex)로 칸마다 바닥을 찾아 그린다: 종류가 다른 바닥 경계는 들쭉날쭉 맞물리고
##   (같은 높이끼리만), 같은 바닥의 변형 a·b는 불규칙한 얼룩 경계로 섞인다(변형 b는 2칸 밀어 반복이 덜 보이게).
## - 벽: 칸마다 기둥(윗면 = 키트 벽 윗면 자동 연결 16가지, 남쪽 면 = 키트 벽면). 벽은 둘레에서 가장 높은 바닥 위에 선다(View3D.wall_base).
##   남쪽 칸 윗면이 더 낮으면 그 차이만큼 남쪽 면을 세운다(벽 아래로 더 내려가는 부분·높은 칸은 절벽 면).
## - 높은 칸 가장자리: 둘레보다 높은 바닥 윗면의 테두리에 어두운 턱 띠(보이지 않는 동·서·북 면 대신 경계를 읽히게).
##   카메라는 남쪽에서만 보므로(회전 없음) 동·서·북 면은 보이지 않아 만들지 않는다.
## - 소품: 맵 데이터 art.props(키트 물건 — 서 있는 것은 세운 판, 바닥 무늬는 눕힌 판). 규칙 물체(기름통 등)는 art 키 또는 기본 그림.
## - 표면·구름: 키트 바닥(물·얼음·진흙 — overlay.gdshader가 가장자리를 웅덩이처럼 흔듦)·불꽃 애니메이션·얼룩·안개로 그린다(규칙 상태를 그리기만).
## - 자연 지형(art.terrain = "natural", terrain_natural.gd): 높이 차 1단계 이하 이웃끼리는 부드러운 언덕, 2단계 이상은 바위 절벽
##   (art.cliff_rock = 키트 벽면 바위 그림 wall_<값>: cave·sandstone, 또는 자연 절벽 도트 그림 cliff_warm·cliff_gray·cliff_dark). 절벽 위·아래에 풀·바위를 흩고(art.cliff_decor = false로 끔),
##   오르기 지점(climb) 칸의 보이는 절벽 면에 사다리(art.climb_art = ladder·vines)를 세운다. 규칙 높이는 그대로(칸 가운데 = 규칙 높이).
## - 빛: 규칙의 빛 단계로 정점 색을 어둡게(칸 모서리마다 이웃 평균). 캐릭터를 가리는 앞쪽 벽·절벽은 체크무늬로 비친다.

const CLIFF_ROCK_TEX := "res://assets/pixel_decor/cliff_rock.png"
const CLIFF_ROCKS: Array[String] = ["cliff_warm", "cliff_gray", "cliff_dark"]
const V := preload("res://scenes/battle/view3d.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const LampField := preload("res://scenes/battle/lamp_field.gd")
const TERRAIN_SHADER := preload("res://scenes/battle/terrain.gdshader")
const OVERLAY_SHADER := preload("res://scenes/battle/overlay.gdshader")
const FLOOR_SHADER := preload("res://scenes/battle/floor.gdshader")
const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const RUIN_SHADER := preload("res://scenes/battle/ruin_terrain.gdshader")
const VoidSky := preload("res://scenes/battle/void_sky.gd")
const SetPieces := preload("res://scenes/battle/city_pieces.gd")
const RuinCrags := preload("res://scenes/battle/ruin_crags.gd")
const MapShapes := preload("res://scripts/rules/map_shapes.gd")

## 흩뿌림 장식(도트 화면 — assets/pixel_decor, tools/make_decor.py): 키트 바닥 id → [칸당 개수, [[장식 id, 무게], ...]].
## 다른 바닥과 맞닿은 칸은 SCATTER_EDGE개를 더해 경계 쪽으로 붙인다(풀이 길 위로 넘어온 느낌). 맵 art.scatter = false면 끔,
## art.scatter_density = 배율, art.scatter = {바닥 id: [개수, [[id, 무게]...]]}로 바닥별 덮어쓰기.
const SCATTER := {
	"ground_meadow": [1.3, [["tuft", 6], ["flowers", 2], ["pebble", 0.4], ["leaf", 0.6]]],
	"ground_grass": [1.0, [["tuft", 6], ["flowers", 0.8], ["pebble", 0.5], ["leaf", 0.6]]],
	"ground_thicket": [1.4, [["tuft", 7], ["leaf", 1.5]]],
	"floor_dirt": [0.25, [["pebble", 3], ["leaf", 1], ["tuft", 0.6]]],
	"ground_hardpan": [0.2, [["pebble", 3], ["tuft", 1]]],
	"ground_rock": [0.25, [["pebble", 3], ["tuft", 1]]],
	"ground_mud": [0.1, [["pebble", 1], ["leaf", 1]]],
	"floor_cobble": [0.15, [["tuft", 2], ["pebble", 1]]],
}
const SCATTER_EDGE := 1.2
## 맵 둘레(도트 화면, 규칙 밖 그림만): 갈 수 없지만 이어져 보이는 지형. 맵 밖 SURROUND_W칸에 맵 바닥과 이어지는 바닥(둘레 바닥 + 얼룩),
## 경계 바로 바깥 SURROUND_BAND칸은 지형에 맞는 큰 나무·바위로 빽빽하게 막고(남쪽 = 화면 앞은 낮은 바위·덤불), 그 너머는 드문 나무·바위·풀.
## 아주 먼 곳만 살짝 어둡게(검은 바탕으로 사라지지 않는다). 지형 = 풀 바닥 40%↑ 숲, 아니면 바위 땅.
## 맵 art.surround: false = 끔, {biome, floor, patch, wall/low/far: [[id, 무게, [변형]]...], width, density}로 덮어쓰기.
const SURROUND_W := 16
const SURROUND_BAND := 2.6
## [id, 무게, 쓸 변형(null = 전부)] — 계절이 다른 변형(눈·단풍·마른 것)은 뺀다
const SURROUND_BIOMES := {
	"forest": {"floor": "", "patch": "floor_dirt",
		"wall": [["tree_broadleaf", 5, ["a", "b", "c"]], ["tree_pine", 3, ["a", "b"]], ["tree_giant", 0.8, ["a", "b"]], ["boulder_mossy", 1.5, ["a", "b"]]],
		"low": [["bush", 4, ["a", "b", "wide"]], ["boulder_mossy", 2, ["a", "b"]], ["stump", 0.8, ["mossy", "a"]], ["log", 0.8, ["mossy", "a"]]],
		"far": [["tree_broadleaf", 4, ["a", "b", "c", "young"]], ["tree_pine", 2, ["a", "b", "young"]], ["bush", 3, ["a", "b", "wide"]], ["boulder_mossy", 0.7, ["a", "b"]], ["stump", 0.4, ["mossy"]]]},
	"rocky": {"floor": "ground_rock", "patch": "ground_hardpan",
		"wall": [["column_natural", 3, ["a", "b"]], ["boulder_mossy", 4, ["a", "b"]], ["tree_pine", 0.8, ["a", "b"]]],
		"low": [["boulder_mossy", 3, ["a", "b"]], ["rubble", 2, null], ["rock", 2, null]],
		"far": [["boulder_mossy", 2, ["a", "b"]], ["rock", 3, null], ["rubble", 2, null], ["tree_pine", 0.8, ["a", "b"]]]},
	# 동굴(어두운 맵, 바위·맨땅 바닥): 돌기둥·석순·수정으로 막고, 너머는 석순·버섯·뼈
	"cave": {"floor": "ground_rock", "patch": "ground_hardpan",
		"wall": [["column_natural", 3, ["a", "b"]], ["stalagmite", 4, ["tall", "cluster", "cluster_b"]], ["rock_basalt", 1.5, ["columns_a", "columns_b", "spire"]], ["rock_crystal", 0.6, ["a", "b", "dim"]]],
		"low": [["stalagmite", 3, ["small", "broken"]], ["rock", 3, null], ["rubble", 2, ["small", "scatter"]], ["mushroom", 1, ["cluster_a", "cluster_b", "pale"]]],
		"far": [["stalagmite", 3, null], ["rock", 2, null], ["crystal", 0.5, ["blue_small", "violet_small"]], ["mushroom", 1, null], ["bones", 0.5, ["scatter_a", "scatter_b"]]]},
	# 던전(판석·벽돌 바닥): 무너진 기둥·석상·잔해로 막고, 너머는 쓰러진 기둥·잔해·뼈·부서진 통
	"dungeon": {"floor": "floor_flag", "patch": "floor_cracked",
		"wall": [["pillar", 3, ["intact", "cracked", "mossy"]], ["statue", 1, ["headless", "broken", "ruined"]], ["rubble", 3, ["large_b", "brick_large"]], ["column_natural", 1, ["a"]]],
		"low": [["rubble", 4, ["small", "small_b", "brick", "scatter"]], ["bones", 1.5, ["scatter_a", "pile", "ribcage"]], ["barrel", 1, ["broken", "toppled"]], ["crate", 1, ["broken"]]],
		"far": [["pillar", 2, ["broken", "stump", "fallen"]], ["rubble", 3, null], ["bones", 1, null], ["statue", 0.4, ["ruined"]]]},
	# 마을(포장 길): 집 벽·울타리·가로수로 막고, 너머는 통·상자·수레·우물·가로등
	"town": {"floor": "street_setts", "patch": "street_gravel",
		"wall": [["house_wall_stone", 2, ["plain", "plain_b", "window", "worn"]], ["wood_fence", 3, ["rail", "picket"]], ["street_tree", 2, ["ring", "trimmed"]]],
		"low": [["barrel", 3, ["intact", "stack"]], ["crate", 3, ["intact", "stack"]], ["wood_fence", 2, ["rail", "broken"]], ["cart", 1, ["sacks", "hay", "empty"]]],
		"far": [["street_tree", 2, ["ring", "trimmed"]], ["well", 0.3, ["plain"]], ["barrel", 1, null], ["crate", 1, null]], "density": 0.5},
}
const DECOR_KIT := "res://assets/pixel_decor/kit.json"

const MATERIAL_FLOORS := {"stone": "floor_flag", "earth": "floor_dirt", "grass": "ground_grass", "brush": "ground_thicket",
	"wood": "room_wood", "burnt_ground": "ground_ash", "metal": "floor_brick", "glass": "floor_flag", "cloth": "floor_old"}
## 표면 → 그림: ["tile", 키트 바닥] 또는 ["prop", 키트 id, 변형]
const SURFACE_ART := {
	"water": ["tile", "ground_water"], "deep_water": ["tile", "ground_water"], "ice": ["tile", "ground_ice"],
	"mud": ["tile", "ground_mud"], "electrified_water": ["tile", "ground_water"], "blood": ["tile", "ground_mud"],
	"oil": ["tile", "ground_mud"], "acid": ["tile", "ground_mud"], "poison": ["tile", "ground_mud"], "grease": ["tile", "ground_mud"],
	"fire": ["prop", "flame", "medium"], "burning_web": ["prop", "flame", "small"], "web": ["prop", "cobweb", "floor"],
	"thorns": ["prop", "weeds", "dead_bush"]}
## 표면 그림 방식(overlay.gdshader look): [방식(1 액체·2 진흙·3 얼음), 본색, 장식(0 없음·1 거품·2 기름 무지개)] — 도트 화면에서만
const SURFACE_LOOK := {"oil": [1, Color("#1e1a16"), 2], "grease": [1, Color("#4a4030"), 2], "blood": [1, Color("#5a1218"), 0],
	"acid": [1, Color("#3e5a16"), 1], "poison": [1, Color("#2e4a1e"), 1], "mud": [2, Color("#4a3624"), 0], "ice": [3, Color.WHITE, 0]}
## 표면 반사 세기(overlay.gdshader 반사 층 — 도트 화면 거울 카메라 pixel_view가 비친 세계를 그린다). 진흙은 비치지 않는다.
const SURFACE_REFLECT := {"water": 0.5, "deep_water": 0.6, "electrified_water": 0.45, "ice": 0.3}
const MapDecor := preload("res://scenes/battle/map_decor.gd")
const MapSurround := preload("res://scenes/battle/map_surround.gd")
const MapLight := preload("res://scenes/battle/map_light.gd")
const MapSurfaces := preload("res://scenes/battle/map_surfaces.gd")
const MapChunks := preload("res://scenes/battle/map_chunks.gd")
const MapBuildings := preload("res://scenes/battle/map_buildings.gd")
const MapAir := preload("res://scenes/battle/map_air.gd")
const MapBridges := preload("res://scenes/battle/map_bridges.gd")
var decor_b := MapDecor.new(self)  # 소품·그림자 얼룩·절벽 장식·사다리·흩뿌림 장식 쌓기와 장식 묶기.
var surround_b := MapSurround.new(self)  # 맵 둘레(바깥 자연)·숲 지붕·폐허 장식.
var light_b := MapLight.new(self)  # 빛 번짐·그림자 굽기·어둠 텍스처·칸 모서리 어둠.
var surf_b := MapSurfaces.new(self)  # 표면·구름 그리기, 물 판 덩어리, 물 반사.
var chunk_b := MapChunks.new(self)  # 지형 덩어리 그물(바닥·벽·절벽·턱 띠)과 칸 데이터 텍스처.
var air_b: RefCounted  # 공기(티끌·불씨·연기 — build 끝에서)
var bld_b: RefCounted  # 건물 층(art.buildings — 유적 지형 맵만, build에서 만든다)
var bridge_b := MapBridges.new(self)  # 길 곡선을 따라 이어진 다리 판자 그물.
## 물을 나눈 표면 그림 층 소식: 반사 표면이 있는지·거울 높이(가장 많은 반사 칸의 바닥 높이) — battle_scene이 pixel_view로 넘긴다
var reflect_on := false
var reflect_h := 0.0
var reflect_version := 0
## 물가 소품 반사 짝 만들기(도트 화면 물 반사가 켜졌을 때 — battle_scene이 정한다)
static var reflect_doubles := true
var _refl_key := ""
var _sky_leafy := -1.0
var _refl_nodes: Array[Node3D] = []
## 폐허 갓돌 벽 높이 배율(벽 높이 × — 2026-12-14 한 높이로: 칸마다 다르면 이어진 벽에 단차가 보임, 사용자 지적)
const RUIN_H := 1.0

## 그림 도트 밀도(칸당 도트, 0 = 도트 아님). 도트 화면이 켜지면 battle_scene이 정한다(assets/pixel_kit = 32).
## 바닥 경계를 이 격자에 맞추고, 흩뿌림 장식 크기도 도트에 맞춘다.
static var art_dots := 0.0
## 높이 색(자연 지형 — h_lo, h_hi, 세기): 도트 화면 빛 판이 낮은 곳을 서늘하고 어둡게(terrain_natural.relief_params)
var _elev := Vector3.ZERO

var grid: Node
var map: Dictionary = {}
var kit: RefCounted
var sorted: Node3D
## 지형 그물은 덩어리(CHUNK × CHUNK칸)마다 따로: 바뀐 칸이 든 덩어리만 다시 쌓고, 화면 밖 덩어리는 카메라가 그리지 않는다(큰 맵).
## 덩어리 → {"floor"(바닥)·"top"(벽 윗면)·"face"(벽면)·"rim"(턱 띠)·"ruin"(벽 갓돌 — map_surround._ruin_cap, 재질 assets/pixel_decor/wall_cap.png)·"water"(표면 판): MeshInstance3D}
const CHUNK := 16
var _chunks := {}
## 자연 지형(없으면 블록 지형)
var natural: RefCounted
var ruin_t: RefCounted  # 유적 지형(art.terrain = "ruin", terrain_ruin.gd) — 규칙 높이는 블록 지형과 같고 그림만 바뀐다
## 맵 칸 표(scripts/rules/map_shapes.gd — 규칙 쪽과 같은 굽기): 칸 바닥 그림·층이 만든 소품
var _table := {}
## 다리: 칸 → 그 밑에 그릴 원래 표면(물), 칸 → 판 높이(캐릭터·하이라이트가 그 위에 선다)
var _bridge_vis := {}
var _bridge_h := {}
## 칸 빛 단계(규칙 light_at)와 그 어둠(V.DARK_ALPHA) — 바뀐 칸만 다시 잰다(_update_light)
var _light_lv := PackedByteArray()
var _dark := PackedFloat32Array()
## 광원 모습("x,y,밝음,어스름" → 개수): 달라진 광원 둘레만 빛을 다시 잰다(들고 다니는 횃불)
var _src_snap := {}
var _sight: RefCounted  # 광원 시야선 기억(LightField.Sight)
var _dark_changed := {}  # 그림 어둠이 달라진 칸(빛 단계는 그대로여도 — LightField.update_light)
## 처음 refresh는 전부 쌓는다
var held_ms := 0  # 이 시각(ms)까지 바뀐 칸 그리기를 미룸 — vfx_items: 던진 병이 떨어질 때 표면이 보이게(바뀐 칸은 grid에 쌓임)
var _full := true
## 높이(벽 포함)가 바뀔 때마다 +1(드리운 그림자 다시 계산)
var _height_rev := 0
## 칸 데이터 그림(셰이더용 — 바뀐 칸만 고쳐 올린다)
var _info_img: Image
var _cells_img: Image
var _surf_img: Image
## 칸 데이터 텍스처(셰이더용): 높이·바닥 있음 / 바닥 조각 / 표면 조각
var _info_tex: ImageTexture
var _cells_tex: ImageTexture
var _surf_tex: ImageTexture
var _mats := {}  # 이름 → ShaderMaterial
## 서 있는 큰 소품(나무·천막 등): 캐릭터를 가리면 반투명. 칸 묶음별로 나눠 캐릭터 둘레만 본다(큰 맵).
var _tall_props: Array[Node3D] = []
const TALL_BUCKET := 8.0
var _tall_buckets := {}
var _tall_faded := {}
## 둘레가 켜진 자연 지형 맵: 맵 가장자리 벽 칸(규칙상 경계)은 벽으로 그리지 않고 둘레 바닥·숲으로 덮는다
var _veil := {}
## 폐허 벽(바깥 맵의 블록 지형): 벽 높이를 칸마다 들쭉날쭉(그림만), 윗면 밝게, 덩굴·잔해 장식
var _ruin := false
## 둘레 거리를 재는 놀이 영역(가장자리 벽을 덮으면 그 안쪽)
var _play := Rect2()
## 소품 → 칸(빛 단계 색)
var _prop_cells := {}
## 칸 → 그 칸 소품들(빛이 바뀐 칸만 색을 다시 입힌다)
var _props_at := {}
## 표면·구름·물체 그림: 칸 → [노드] (바뀐 칸만 다시 만든다)
var _surf_nodes := {}
## 물체 그림 표시(칸 → art) — 규칙 쪽이 물체 사전을 그 자리에서 고치기도 해서(상자 열림) 매번 대 본다
var _obj_sig := {}
## 표면 그림 묶음(최대 8종 — overlay 셰이더 배열), 판 표면이 깔리는 칸(표면 칸 + 둘레 — 칸 → 겹친 수), 반사 칸 → 바닥 높이
var _palette: Array[String] = []
var _water_n := {}
var _refl_cells := {}
## 반사 칸 묶음(REFL_BLOCK칸 네모마다 [Rect2 xz, 최저 높이, 최고 높이]) — 거울 카메라가 화면에 보이는 물만 그리게(pixel_view)
var refl_blocks: Array = []
const REFL_BLOCK := 8
var _refl_hs := {}


## 단계별 시간 재기(tools/perf_map.gd): 켜면 이름 → 누적 ms
static var profile_on := false
static var profile: Dictionary = {}
var _prof_t := 0


func _prof(name: String) -> void:
	if not profile_on:
		return
	var now := Time.get_ticks_usec()
	if name != "":
		profile[name] = float(profile.get(name, 0.0)) + float(now - _prof_t) / 1000.0
	_prof_t = now


func build(g: Node, sorted_layer: Node3D, map_data: Dictionary = {}) -> void:
	grid = g
	grid.take_changes()  # 맵을 채우며 쌓인 기록은 버린다(처음엔 전부 쌓는다)
	map = map_data
	_biome_memo = ""
	# 드리운 그림자: 해가 있는 맵(밝음·어스름)만, 도트 화면에서
	Kit3D.Solid.on = art_dots > 0.0 and String(art().get("look", "")) == "ink"
	Kit3D.Solid.theme = String(art().get("wear", ""))
	# 어두운 맵에도 판은 둔다 — 불이 비출 때만 보인다(lamp_field.gdshaderinc, 2027-01-02)
	Kit3D.cast_strength = 0.0 if art_dots <= 0.0 else 0.45
	sorted = sorted_layer
	kit = DungeonKit.open()
	kit.add_more()
	kit.tileset()
	_table = MapShapes.bake(map) if not map.is_empty() else {}
	_make_mat("floors", FLOOR_SHADER, false)
	_make_mat("wall_tops", TERRAIN_SHADER, true)
	_make_mat("wall_faces", TERRAIN_SHADER, true)
	_make_mat("floors", OVERLAY_SHADER, false, "floors_overlay")
	# 자연 암벽: 키트 벽면 중 바위 그림(wall_cave 등 — cliff_drop은 아래로 꺼지는 낭떠러지라 검다)
	var rock_f: Array = kit.info("wall_%s" % String(art().get("cliff_rock", "cave"))).get("variants", {}).get("clean", {"frames": [[0, 0, 256, 160]]})["frames"][0]
	if String(art().get("terrain", "block")) == "natural":
		_prof("")
		natural = TerrainNatural.new(grid)
		_prof("natural_mesh")
		var fm: ShaderMaterial = _mats["floors"]
		fm.set_shader_parameter("rock_on", true)
		var cr := String(art().get("cliff_rock", "cave"))
		if CLIFF_ROCKS.has(cr):
			# 자연 절벽 도트 그림(tools/make_cliff_rock.py — 지층·절리, 2026-12-19)
			fm.set_shader_parameter("rock_tex", load(CLIFF_ROCK_TEX))
			fm.set_shader_parameter("rock_frame", Vector4(256.0 * CLIFF_ROCKS.find(cr), 0.0, 256.0, 160.0))
			fm.set_shader_parameter("rock_atlas", Vector2(768.0, 160.0))
		else:
			fm.set_shader_parameter("rock_tex", kit._sheet("wall_faces"))
			fm.set_shader_parameter("rock_frame", Vector4(float(rock_f[0]), float(rock_f[1]), float(rock_f[2]), float(rock_f[3])))
			fm.set_shader_parameter("rock_atlas", _sheet_size("wall_faces"))
		var rel: Dictionary = natural.relief_params(art())
		_elev = Vector3(rel["h_lo"], rel["h_hi"], rel["elev_k"])
		if art_dots > 0.0:
			rel["elev_k"] = 0.0  # 도트 화면은 빛 판(pixel_light)이 소품·인형까지 한꺼번에 — 바닥만 두 번 먹지 않게
		for k: String in rel:
			fm.set_shader_parameter(k, rel[k])
	elif String(art().get("terrain", "block")) == "ruin":
		ruin_t = TerrainRuin.new(self)
		for k: String in TerrainRuin.mat_keys():
			_mats["rt_" + k] = TerrainRuin.make_mat(k, RUIN_SHADER, art().get("skin", {}))
			if art().get("limewash", {}).has(k):
				var lw: Array = art()["limewash"][k]
				_mats["rt_" + k].set_shader_parameter("limewash", Vector4(lw[0], lw[1], lw[2], lw[3]))
		if not (art().get("buildings", []) as Array).is_empty() or not (art().get("decks", []) as Array).is_empty():
			bld_b = MapBuildings.new(self)
		_mats["shade_veil"] = TerrainRuin.make_veil()  # 드리운 그늘 띠(풀 턱 밑 등 — rt_ 이름이 아니라 어둠 재질 목록에 안 들어감)
	var rim_mat := StandardMaterial3D.new()
	rim_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	rim_mat.vertex_color_use_as_albedo = true
	rim_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	rim_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	rim_mat.render_priority = 1
	_mats["rim"] = rim_mat
	light_b._init_light()
	light_b._init_dark_tex()
	_prof("")
	# 장식·소품은 화면 밖 받침(_stage — 장면 나무에 없음)에 만들고, 묶을 것은 묶은 뒤 남은 것만 진짜 층으로 옮긴다
	# (수만 개 판을 장면에 넣었다 빼면 그리기 서버 인스턴스를 만들고 지우느라 로딩이 길다 — 렉 줄이기 2026-12-07)
	var real_sorted := sorted
	var stage := Node3D.new()
	sorted = stage
	decor_b._build_props()
	bridge_b._build_bridges()
	if ruin_t != null:
		if bld_b != null:
			bld_b.build(self)
		TerrainRuin.Ramparts.new(self).build(self)
		RuinCrags.new(self).build(self)  # 바위 봉우리·물레
		VoidSky.build(self)
		SetPieces.new(self).build(self)  # 유적 건축(art.ruin_build — 다리 칸 판 높이도 여기서)
	decor_b._batch_decor(real_sorted)
	for n: Node in stage.get_children():
		stage.remove_child(n)
		real_sorted.add_child(n)
	sorted = real_sorted
	stage.free()
	refresh()
	air_b = MapAir.new(self)


## 움직이지 않는 장식(잔풀·꽃·돌멩이·둘레 나무·바위·벽 이끼 등 — 맵 소품이 아닌 것)을 덩어리마다 한 번에 그리게 묶는다(Kit3D.batch — 렉 줄이기, 그림은 같다).
## 맵 소품(빛 따라 다시 물들이는 것)은 낱개로 둔다.
static var batch_decor := true


func _make_mat(sheet: String, shader: Shader, cutaway: bool, key: String = "") -> void:
	var mat := ShaderMaterial.new()
	mat.shader = shader
	mat.set_shader_parameter("tex", kit._sheet(sheet))
	if cutaway:
		mat.set_shader_parameter("cutaway", true)
	if shader == OVERLAY_SHADER:
		mat.render_priority = 1
	_mats[key if key != "" else sheet] = mat


static var wall_style := "mix"  # 벽 세우는 방식(wall_styles.gd — --wall_style: mix·a·tall)
const CHUNK_MATS := {"floor": "floors", "top": "wall_tops", "face": "wall_faces", "rim": "rim", "ruin": "ruin_tops", "water": "floors_overlay", "rt_shade": "shade_veil"}


## 덩어리 ch의 그물 칸(종류 kind) — 없으면 만든다. 재질은 맵 전체가 같은 것을 나눠 쓴다.
func _chunk_mi(ch: Vector2i, kind: String) -> MeshInstance3D:
	var d: Dictionary = _chunks.get(ch, {})
	if not d.has(kind):
		var mi := MeshInstance3D.new()
		mi.material_override = _mats[CHUNK_MATS.get(kind, kind)]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if kind == "water":
			mi.layers = PixelView.WATER_LAYER  # 물 전용 층(도트 카메라는 보고 거울 카메라는 안 본다 — 층은 한 비트라도 겹치면 보인다)
		add_child(mi)
		d[kind] = mi
		_chunks[ch] = d
	return d[kind]


## 덩어리 그물(테스트·도구용): 없으면 빈 그물
func chunk_mesh(kind: String, ch := Vector2i.ZERO) -> ArrayMesh:
	var mi: MeshInstance3D = (_chunks.get(ch, {}) as Dictionary).get(kind, null)
	return mi.mesh as ArrayMesh if mi != null and mi.mesh != null else ArrayMesh.new()


func _chunk_rect(ch: Vector2i) -> Rect2i:
	var o := ch * CHUNK
	return Rect2i(o, Vector2i(mini(CHUNK, grid.size.x - o.x), mini(CHUNK, grid.size.y - o.y)))


## 칸들(+ 둘레 halo칸)이 든 덩어리 묶음
func _chunks_of(cells: Dictionary, halo: int) -> Dictionary:
	var out := {}
	for c: Vector2i in cells:
		for dy in range(-halo, halo + 1):
			for dx in range(-halo, halo + 1):
				var n: Vector2i = c + Vector2i(dx, dy)
				if grid.in_bounds(n):
					out[Vector2i(n.x / CHUNK, n.y / CHUNK)] = true
	return out


func _all_chunks() -> Dictionary:
	var out := {}
	for y in range(0, grid.size.y, CHUNK):
		for x in range(0, grid.size.x, CHUNK):
			out[Vector2i(x / CHUNK, y / CHUNK)] = true
	return out


func art() -> Dictionary:
	return map.get("art", {})


func _floor_id(c: Vector2i) -> String:
	var mat: String = grid.material(c)
	if mat == "burnt_ground":
		return "ground_ash"
	if not _table.is_empty() and c.x < int(_table["w"]) and c.y < int(_table["h"]):
		var f: String = _table["floor"][c.y * int(_table["w"]) + c.x]
		if f != "":
			return f
	return MATERIAL_FLOORS.get(mat, "floor_flag")


func _sheet_size(sheet: String) -> Vector2:
	var t: Texture2D = kit._sheet(sheet)
	return t.get_size() if t != null else Vector2.ONE


static var _blob_tex: Texture2D


## 땅의 기울기(칸 평면 점) — 그려진 바닥에서 잰 법선
func ground_normal(p: Vector2) -> Vector3:
	var e := 0.2
	var dx := (ground_at(p + Vector2(e, 0)) - ground_at(p - Vector2(e, 0))) / (2.0 * e)
	var dz := (ground_at(p + Vector2(0, e)) - ground_at(p - Vector2(0, e))) / (2.0 * e)
	return Vector3(-dx, 1.0, -dz).normalized()


## 움직이지 않는 장식 하나(잔풀·꽃·돌멩이 등 — 렉 줄이기 3차 2026-12-07): 묶음 그리기가 켜져 있고 묶을 수 있는 판이면
## 노드 없이 묶음 재료만 모은다(_vdecor → _batch_decor가 노드로 만든 것과 같은 묶음으로). 아니면 예전처럼 노드를 만든다.
## decal_lift = 눕힌 판이면 V.LIFT만큼 올림, lay = 비탈에 눕힘(_lay_on_ground).
var _vdecor: Array = []
var plant_mask := {}  # 식물 판 자리 그림(plant_ground.gd — 외곽선을 옅게)


## 둘레 지형: 풀 바닥이 40% 넘으면 숲, 아니면 바위 땅
## 둘레 지형 고르기: 풀 40%↑ 숲, 어두운 맵 = 동굴(판석·실내 바닥 40%↑면 던전), 포장 길 40%↑ 마을, 실내 바닥 40%↑ 던전, 나머지 바위 땅
var _biome_memo := ""  # 맵을 만들 때 한 번 정한다(둘레 그림이 그때 정해진다 — 빛이 바뀔 때마다 맵 전체를 세지 않게, 렉 줄이기 3차)


## 키트 바닥 id → 변형 a·b 묶음 첫 조각(칸 데이터 RGBA)
func _floor_ab(id: String) -> Vector4i:
	var ta: Dictionary = kit.tile_of("%s.%s" % [id, kit._variant_name(id, "a")])
	var tb: Dictionary = kit.tile_of("%s.%s" % [id, kit._variant_name(id, "b")])
	var a: Vector2i = ta.get("base", Vector2i.ZERO)
	var b: Vector2i = tb.get("base", a)
	return Vector4i(a.x, a.y, b.x, b.y)


## 화면에 씌우는 빛과 그림자의 빛 지도(pixel_light.gdshader가 화면 깊이로 세계 위치를 되짚어 찾는다). 그림만 — 규칙 빛 단계는 그대로.
## glow(RGBA8): 광원 빛 = 색 × 세기(가장자리로 갈수록 약하게, 광원에서 시야선이 닿는 칸만), info(RGB8): 빛 단계·드리운 그림자·광원 뺀 기본 빛.
## 드리운 그림자: 해(TerrainNatural.SUN 방향, 높이각 tan = SUN_TAN) — 해 쪽으로 거슬러 올라가며 더 높은 칸(벽 윗면·높은 땅)이 해를 가리면 그늘.
## 맵 밖(둘레)은 맵 기본 빛 단계, 그림자 없음. 갱신은 칸 빛·높이가 바뀔 때(refresh의 지형 키).
const LIGHT_RES := 4
const SUN_TAN := 0.72  # 해질녘 낮은 해(2026-11-30 — 0.9에서 낮춤, 그림자가 더 길게)
const LIGHT_COLORS := [["fire", Color(1.0, 0.6, 0.26)], ["torch", Color(1.0, 0.62, 0.28)], ["brazier", Color(1.0, 0.58, 0.24)],
	["ember", Color(1.0, 0.5, 0.22)], ["camp", Color(1.0, 0.62, 0.3)], ["den_glow", Color(0.3, 0.46, 0.37)], ["sewer", Color(0.46, 0.58, 0.36)], ["glow", Color(0.55, 0.78, 1.0)], ["moon", Color(0.7, 0.8, 1.0)],
	["flame", Color(1.0, 0.6, 0.3)], ["evening_lamp", Color(1.0, 0.95, 0.8)], ["last_lamp", Color(1.0, 0.9, 0.62)],  # 이야기의 등불은 불꽃보다 희고 맑다
	["lamp", Color(1.0, 0.75, 0.43)], ["lantern", Color(1.0, 0.76, 0.44)], ["candle", Color(1.0, 0.74, 0.42)],
	["light", Color(1.0, 0.85, 0.6)], ["carried", Color(1.0, 0.74, 0.4)]]  # 등불·횃불 = 호박색 #e8a84a(2027-01-02 — 옅으면 푸른 돌 위에서 초록이 됐다)
var lighting: Dictionary = {}


## 해질녘 보정 세기(pixel_post grade — ART_DIRECTION 1.3): 맵 art.time — "dusk"(기본) 1, "day" 0(옛 맑은 낮), 숫자면 그 세기.
func _grade_strength() -> float:
	var t: Variant = art().get("time", "dusk")
	if t is float or t is int:
		return float(t)
	return 0.0 if String(t) == "day" else 1.0


## 화면 명암 덩어리(빛 층 그늘 얼룩) 세기: 해가 드는 바깥 맵만(밝음 1·어스름 0.6), 실내·동굴·어둠은 끔. 맵 art.patches(숫자·false)로 바꾼다.
func _patch_strength() -> float:
	var o: Variant = art().get("patches", null)
	if o is bool:
		return 1.0 if o else 0.0
	if o is float or o is int:
		return float(o)
	if not (surround_b._surround_biome() in ["forest", "rocky", "town"]):
		return 0.0
	var k: float = {"bright": 1.0, "dim": 0.6}.get(String(map.get("light", "bright")), 0.0)
	return k * (0.5 if mini(grid.size.x, grid.size.y) < 60 else 1.0)  # 작은 맵(전투장)은 덩어리가 화면을 다 덮지 않게 반만
var lighting_version := 0


func _light_color(id: String) -> Color:
	for row: Array in LIGHT_COLORS:
		if id.contains(String(row[0])):
			return row[1]
	return Color(1.0, 0.78, 0.48)


## 빛 지도(빛 단계·기본 빛 info, 광원 빛 glow). 렉 줄이기(2026-12-07): 그림을 들고 있다가 바뀐 곳만 고친다 —
##   info는 빛 단계가 바뀐 칸(lit)만, glow는 광원마다 기여(반지름 네모 안 화소)를 기억해 두고 옮긴·생긴·없어진 광원의 네모만 다시 더한다.
##   벽·높이가 바뀌면(시야선이 달라짐 — los_changed) 기억을 버리고 처음부터.
var _l_key := ""
var _l_info: Image
var _l_glow: Image
var _l_info_tex: ImageTexture
var _l_glow_tex: ImageTexture
var _l_srcs := {}  # 광원 열쇠 → {"lo": Vector2i, "size": Vector2i, "px": PackedColorArray}


func _build_lighting(lit: Dictionary = {}, los_changed := true) -> void:
	# (빛 단계는 _light_lv 캐시 — refresh가 바뀐 칸만 다시 잰다)
	var w := SURROUND_W if not _play.size.is_zero_approx() else 2
	var org := Vector2(-w, -w)
	var cells := Vector2i(grid.size.x + 2 * w, grid.size.y + 2 * w)
	var iw := cells.x * LIGHT_RES
	var ih := cells.y * LIGHT_RES
	var base := 1.0
	match String(map.get("light", "bright")):
		"dark":
			base = 0.0
		"dim":
			base = 0.5
	var key := "%d,%d,%s" % [iw, ih, base]
	var fresh := los_changed or key != _l_key or _l_info == null
	_l_key = key
	# 빛 단계·광원 뺀 기본 빛: 칸 단위로 통째로 칠한다
	if fresh:
		_l_info = Image.create(iw, ih, false, Image.FORMAT_RGB8)
		_l_info.fill(Color(base, 0, base))
		for c: Vector2i in grid.all_cells():
			_info_cell(c, org)
	else:
		for c: Vector2i in lit:
			_info_cell(c, org)
	# 광원 빛: 광원 반지름 안 화소만, 광원에서 시야선이 닿는 칸만
	var now := {}
	for src: Dictionary in grid.light_sources:
		if src.get("off", false):
			continue
		var sc: Vector2i = grid.cell_of(src["creature"]) if src.get("creature") != null and is_instance_valid(src["creature"]) else src.get("cell", Vector2i(-99, -99))
		if not grid.in_bounds(sc):
			continue
		var k0 := "%d,%d,%d,%d,%s" % [sc.x, sc.y, int(src.get("bright", 0)), int(src.get("dim", 0)), String(src.get("id", ""))]
		var k := k0
		var n := 1
		while now.has(k):
			n += 1
			k = "%s#%d" % [k0, n]
		now[k] = [src, sc]
	if fresh:
		_l_srcs.clear()
	var dirty: Array[Rect2i] = []
	for k: String in _l_srcs.keys():
		if not now.has(k):
			dirty.append(Rect2i(_l_srcs[k]["lo"], _l_srcs[k]["size"]))
			_l_srcs.erase(k)
	for k: String in now:
		if not _l_srcs.has(k):
			_l_srcs[k] = light_b._glow_of(now[k][0], now[k][1], org, iw, ih)
			dirty.append(Rect2i(_l_srcs[k]["lo"], _l_srcs[k]["size"]))
	if fresh:
		_l_glow = Image.create(iw, ih, false, Image.FORMAT_RGB8)
		dirty.clear()
		if not _l_srcs.is_empty():
			dirty.append(Rect2i(0, 0, iw, ih))
	for r: Rect2i in dirty:
		light_b._glow_rect(r)
	if fresh or _l_info_tex == null:
		_l_info_tex = ImageTexture.create_from_image(_l_info)
		_l_glow_tex = ImageTexture.create_from_image(_l_glow)
	else:
		if not lit.is_empty():
			_l_info_tex.update(_l_info)
		if not dirty.is_empty():
			_l_glow_tex.update(_l_glow)
	# 드리운 그림자: 높이(벽 포함)가 바뀔 때만
	var hkey := "%d%s" % [_height_rev, str(_ruin)]
	if hkey != _shadow_key or _shadow_tex == null:
		_shadow_key = hkey
		_shadow_tex = ImageTexture.create_from_image(light_b._build_shadows(org, iw, ih))
	light_b.update_skip_maps(cells, base, lit, fresh, not dirty.is_empty())
	lighting = {"flat": light_b.flat_tex, "dim": light_b.dim_tex, "glow": _l_glow_tex, "info": _l_info_tex, "shadow": _shadow_tex, "origin": org, "size": Vector2(cells)}
	lighting["patch"] = _patch_strength()
	lighting.merge(MapAir.light_params(map))
	lighting["roof_lv"] = base
	lighting["sun_w"] = LampField.SUN_W.get(String(map.get("light", "bright")), 0.0)
	lighting["grade"] = _grade_strength()
	lighting.merge({"plants": plant_mask, "banks": light_b.banks, "mist": (art().get("void", {}) as Dictionary).get("mist", [])}, true)
	lighting["elev"] = _elev if _elev.z > 0.0 else light_b.elev_from_grid()  # 블록 지형도 낮은 곳 어둡게(유적 화풍)
	lighting_version += 1
	# 물 그림 층(그림자·빛 반짝임)도 같은 빛 지도를 본다
	var om: ShaderMaterial = _mats.get("floors_overlay")
	if om != null:
		om.set_shader_parameter("light_on", true)
		om.set_shader_parameter("glow_tex", lighting["glow"])
		om.set_shader_parameter("linfo_tex", lighting["info"])
		om.set_shader_parameter("shadow_tex", _shadow_tex)
		om.set_shader_parameter("l_origin", org)
		om.set_shader_parameter("l_size", Vector2(cells))


var _shadow_key := ""
var _shadow_tex: Texture2D


func _info_cell(c: Vector2i, org: Vector2) -> void:
	var o := (c - Vector2i(org)) * LIGHT_RES
	var col := Color(float(_light_lv[_ci(c)]) * 0.5, bld_b.roof_code(c) if bld_b != null else 0.0, float(grid.base_light(c)) * 0.5)
	_l_info.fill_rect(Rect2i(o, Vector2i(LIGHT_RES, LIGHT_RES)), col)
	if bld_b != null and not bld_b.shaped(c).is_empty():  # 둥글거나 비스듬한 집의 벽 칸: 벽 안쪽 조각은 방으로(칸 계단이 안 보이게)
		for k in LIGHT_RES * LIGHT_RES:
			var q := Vector2i(k % LIGHT_RES, k / LIGHT_RES)
			_l_info.set_pixelv(o + q, Color(col.r, bld_b.roof_code(c, Vector2(c) + (Vector2(q) + Vector2(0.5, 0.5)) / LIGHT_RES), col.b))


## 수관 그늘: 나무(키트 id tree_*)마다 수관 크기 둥근 그늘을 칸당 CANOPY_RES 화소 그림에 모아 바닥 셰이더(맵·둘레)에 준다.
## 그늘 가운데 = 줄기에서 햇빛 반대쪽(남동)으로 조금. 크기 = 그림 폭.
const CANOPY_RES := 4
var _surround_mat: ShaderMaterial


## 놀이 영역 경계에서 바깥으로의 거리(칸)
static func _out_dist(pt: Vector2, play: Rect2) -> float:
	var dx := maxf(maxf(play.position.x - pt.x, pt.x - play.end.x), 0.0)
	var dy := maxf(maxf(play.position.y - pt.y, pt.y - play.end.y), 0.0)
	return sqrt(dx * dx + dy * dy)


## 둘레 밝기: 가까운 곳은 그대로, 둘레 끝 쪽(마지막 6칸)만 0.55까지 살짝 어둡게(먼 숲·바위의 깊이감)
## 맵 기본 빛(밝음·어스름·어둠)의 밝기 — 맵 밖 둘레도 맵 안과 같이 어둡게
func _amb_k() -> float:
	var lv: int = {"dark": 0, "dim": 1}.get(String(map.get("light", "bright")), 2)
	return 1.0 - float(V.DARK_ALPHA[lv]) * 0.72  # 맵 안 어둠보다 조금 밝게(돌기둥 윤곽이 보이게)


static func _surround_fade(pt: Vector2, play: Rect2, w: int) -> float:
	return 1.0 - 0.45 * smoothstep(float(w) - 6.0, float(w), _out_dist(pt, play))


static func _pick_row(rows: Array, r: float) -> Array:
	var total := 0.0
	for e: Array in rows:
		total += float(e[1])
	var acc := 0.0
	for e: Array in rows:
		acc += float(e[1]) / total
		if r < acc:
			return e
	return rows[-1]


static func _pick_weighted(rows: Array, r: float) -> String:
	var total := 0.0
	for e: Array in rows:
		total += float(e[1])
	var acc := 0.0
	for e: Array in rows:
		acc += float(e[1]) / total
		if r < acc:
			return String(e[0])
	return String(rows[-1][0])


func _rand(c: Vector2i, d: Vector2i, salt: int) -> float:
	return float(posmod(hash([c, d, salt]), 10007)) / 10007.0


## 바닥 높이(칸 평면 점). 자연 지형은 언덕 면, 블록 지형은 칸 윗면.
func ground_at(p: Vector2) -> float:
	var c := Vector2i(floori(p.x), floori(p.y))
	var g: float
	if natural != null:
		g = natural.ground_at(p)
	elif ruin_t != null:
		g = ruin_t.ground_at(p)
	else:
		g = V.cell_top(grid, c) if grid.in_bounds(c) else 0.0
	if _bridge_h.has(c):
		return maxf(g, float(_bridge_h[c]))  # 다리 칸은 판 위에 선다
	return g


## 그림 칸 높이(유적 지형의 높은 다리 칸은 다리 밑 땅 — art.ruin_under), 블록 지형은 규칙 높이
func vis_height(c: Vector2i) -> float:
	return ruin_t.top_h(c) if ruin_t != null else float(grid.height(c))


## 땅 높이(다리 판 무시 — 물 판·반사 높이)
func _terrain_at(p: Vector2) -> float:
	if natural != null:
		return natural.ground_at(p)
	if ruin_t != null:
		return ruin_t.top_h(Vector2i(floori(p.x), floori(p.y)))
	var c := Vector2i(floori(p.x), floori(p.y))
	return V.cell_top(grid, c) if grid.in_bounds(c) else 0.0


## 소품 발 위치. 옛 2D 배치(칸 가운데 + 아래로 0.3칸 + dx·dy px)를 바닥 위 위치로 옮긴다.
## 벽 칸의 소품(횃불·이끼·거미줄 등)은 벽 남쪽 면 바로 앞에 붙인다(dy px만큼 화면 위아래).
func _prop_pos(cell: Vector2i, dx: float, dy: float) -> Vector3:
	var x := cell.x + 0.5 + dx / V.T
	if grid.in_bounds(cell) and grid.has_flag(cell, "wall"):
		var south := cell + Vector2i.DOWN
		var base: float = maxf(V.wall_base(grid, cell), float(grid.height(south)) if grid.in_bounds(south) and not grid.has_flag(south, "wall") else 0.0)
		# 옛 2D: 발이 벽면 아래 끝에서 (0.2칸 − dy)px 위
		return Vector3(x, base + maxf(0.0, (V.T * 0.2 - dy) / V.STEP_PX), cell.y + (1.16 if ruin_t != null and not (bld_b != null and bld_b.owns(cell)) else 1.02))  # 쌓은 돌은 면에서 0.13까지 나온다 — 그 앞에 건다
	var z := cell.y + 0.8 + dy / V.T
	return Vector3(x, ground_at(Vector2(x, z)) if natural != null or ruin_t != null else (float(grid.height(cell)) if grid.in_bounds(cell) else 0.0), z)


## 칸 데이터가 바뀌면(표면·재질·빛·높이·물체) 다시 그린다 — 바뀐 칸(GridWorld.take_changes)과 빛이 달라진 칸이 든 덩어리만.
func refresh() -> void:
	if held_ms > Time.get_ticks_msec(): return
	_prof("")
	var ch: Dictionary = grid.take_changes()
	var full := _full
	_full = false
	var lit := light_b._update_light(ch)  # 빛 단계가 달라진 칸
	light_b._update_dark_tex(_dark_changed)  # 지형 어둠은 셰이더 그림으로 — 빛만 바뀐 칸은 그물을 다시 쌓지 않는다
	_prof("light")
	var dirty := {}  # 지형을 다시 쌓을 칸
	var tex_cells := {}  # 셰이더 칸 데이터(높이·바닥)를 고칠 칸
	var height_changed := false
	var los_changed := false  # 벽·높이·플래그(문 등) — 광원 시야선이 달라질 수 있다
	for c: Vector2i in ch:
		var bits: int = ch[c]
		if bits & (Change.HEIGHT | Change.FLAG):
			los_changed = true
		if bits & (Change.HEIGHT | Change.MATERIAL | Change.FLAG):
			dirty[c] = true
			tex_cells[c] = true
		var wall_flip: bool = bits & Change.FLAG and grid.has_flag(c, "wall") != _was_wall(c)
		if bits & Change.HEIGHT or wall_flip:
			height_changed = true
	if height_changed:
		_height_rev += 1
		if natural != null:
			natural = TerrainNatural.new(grid)  # 높이가 바뀌었다(빛만 바뀌면 그물을 다시 만들지 않는다)
	if los_changed and bld_b != null:
		bld_b.walls_opened(ch)
	var chunks: Dictionary = _all_chunks() if full or (height_changed and natural != null) else _chunks_of(dirty, 1)
	for k: Vector2i in chunks:
		chunk_b._build_chunk(k)
	if full:
		chunk_b._build_cell_textures()
	elif not tex_cells.is_empty():
		chunk_b._update_cell_textures(tex_cells)
	_prof("terrain")
	var info_cells := lit.duplicate()  # 빛 지도 info(빛 단계·기본 빛)를 고칠 칸 — 기본 빛만 바뀐 칸도
	for c: Vector2i in ch:
		if int(ch[c]) & Change.LIGHT and grid.in_bounds(c):
			info_cells[c] = true
	if art_dots > 0.0 and (full or not info_cells.is_empty() or height_changed or _sources_moved or los_changed):
		_build_lighting(info_cells, full or los_changed)
		_prof("lighting")
	surf_b._refresh_surfaces(ch, lit, full)
	_prof("surfaces")

	for c: Vector2i in (_props_at if full else _dark_changed):
		for n: Node3D in _props_at.get(c, []):
			if is_instance_valid(n):
				Kit3D.tint(n, _tint(c))
	_prof("prop_tint")


const Change := preload("res://scripts/rules/grid_world.gd").Change
const LightField := preload("res://scenes/battle/light_field.gd")
## 벽 칸 기록(벽 플래그가 바뀌었는지 — 높이처럼 지형 모양을 바꾼다)
var _walls := PackedByteArray()
var _sources_moved := false


func _was_wall(c: Vector2i) -> bool:
	var i: int = c.y * grid.size.x + c.x
	var now: bool = grid.has_flag(c, "wall")
	var was := _walls[i] == 1
	_walls[i] = 1 if now else 0
	return was


func _ci(c: Vector2i) -> int:
	return c.y * grid.size.x + c.x


## 칸 빛 색(V.light_tint와 같다 — 빛 단계 캐시로)
func _tint(c: Vector2i) -> Color:
	var k: float = 1.0 - _dark[c.y * grid.size.x + c.x] if grid.in_bounds(c) else 1.0
	return Color(k, k, k)


## 칸 어둠(V.DARK_ALPHA[빛 단계]) — 맵 밖은 0
func _dk(c: Vector2i) -> float:
	if _in_chunk:
		return 0.0  # 지형 그물에는 어둠을 굽지 않는다(셰이더가 _dark_tex로 — 렉 줄이기 2026-12-07)
	return _dark[c.y * grid.size.x + c.x]


## 칸 어둠 그림(칸당 1화소 = 1 − 어둠): 지형 셰이더(floor·terrain)가 곱한다. 빛이 바뀌면 그 칸 화소만 고친다.
var _dark_img: Image
var _dark_tex: ImageTexture
var _in_chunk := false


static func _obj_art(obj: Dictionary) -> String:
	return String(obj.get("art", "barrel.intact"))


# ---------- 다리(칸 격자가 아니라 길 곡선을 따라 이어진 판자 그물) ----------

static var _plank_tex: ImageTexture


## 판자 무늬(1칸 = 32도트, 위아래로 판자가 쌓임 — 진행 방향과 직각). 판자마다 밝기·이음매 자리를 조금씩 다르게.
static func plank_texture() -> ImageTexture:
	if _plank_tex != null:
		return _plank_tex
	var img := Image.create(32, 32, false, Image.FORMAT_RGB8)
	var tones := [Color("#6b4a31"), Color("#5c3f2a"), Color("#74533a"), Color("#523826"), Color("#66472f"), Color("#5f412b")]
	var gap := Color("#24170e")
	var y := 0
	var k := 0
	while y < 32:
		var hgt := 5 if k % 3 != 2 else 6
		var base: Color = tones[k % tones.size()]
		var joint := (k * 13 + 7) % 32
		for yy in range(y, mini(y + hgt, 32)):
			for x in 32:
				var col := base
				if yy == y + hgt - 1 or yy == 31:
					col = gap
				elif yy == y:
					col = base.lightened(0.12)
				elif x == joint:
					col = gap
				elif posmod(x * 7 + yy * 3 + k * 5, 11) == 0:
					col = base.darkened(0.18)  # 나뭇결
				img.set_pixel(x, yy, col)
		y += hgt
		k += 1
	_plank_tex = ImageTexture.create_from_image(img)
	return _plank_tex


var _bridge_mi: MeshInstance3D


## 곡선 k번 점의 왼쪽 직각 방향(단위)
static func _bridge_normal(pts: PackedVector2Array, k: int) -> Vector2:
	var a := pts[maxi(k - 1, 0)]
	var b := pts[mini(k + 1, pts.size() - 1)]
	var d := (b - a).normalized()
	return Vector2(-d.y, d.x)


## 캐릭터를 가리는 앞쪽 벽·절벽은 셰이더가 비춘다(발 위치·크기 배율 목록). 큰 소품은 반투명.
## actors: [[발 위치 Vector3, 크기 배율 float], ...]
func update_occlusion(actors: Array) -> void:
	var arr := PackedVector4Array()
	for a: Array in actors.slice(0, 24):
		var p: Vector3 = a[0]
		arr.append(Vector4(p.x, p.y, p.z, float(a[1])))
	var count := arr.size()
	arr.resize(24)
	for key: String in ["wall_tops", "wall_faces", "floors", "ruin_tops", "rt_rock", "rt_masonry", "rt_block_top", "rt_carved", "rt_p_masonry", "rt_p_carved"]:
		if not _mats.has(key):
			continue
		var mat: ShaderMaterial = _mats[key]
		mat.set_shader_parameter("actors", arr)
		mat.set_shader_parameter("actor_count", count)
	# 살펴볼 큰 소품: 캐릭터 둘레 칸 묶음(TALL_BUCKET칸)의 것 + 아직 흐린 것(다른 것은 불투명 그대로라 할 일이 없다)
	if _tall_buckets.is_empty() and not _tall_props.is_empty():
		for p in _tall_props:
			if is_instance_valid(p):
				var bk := Vector2i(floori(p.position.x / TALL_BUCKET), floori(p.position.z / TALL_BUCKET))
				if not _tall_buckets.has(bk):
					_tall_buckets[bk] = []
				_tall_buckets[bk].append(p)
	var cand := _tall_faded.duplicate()
	for a: Array in actors:
		var ap: Vector3 = a[0]
		for bx in range(floori((ap.x - 1.2) / TALL_BUCKET), floori((ap.x + 1.2) / TALL_BUCKET) + 1):
			for bz in range(floori((ap.z + 0.1) / TALL_BUCKET), floori((ap.z + 3.0) / TALL_BUCKET) + 1):
				for p: Node3D in _tall_buckets.get(Vector2i(bx, bz), []):
					cand[p] = true
	for p: Node3D in cand:
		if not is_instance_valid(p):
			_tall_faded.erase(p)
			continue
		var hide := false
		for a: Array in actors:
			var ap: Vector3 = a[0]
			if p.position.z > ap.z + 0.1 and p.position.z - ap.z < 3.0 and absf(p.position.x - ap.x) < 1.2:
				hide = true
				break
		var s: Variant = p.get_meta("sprite") if p.has_meta("sprite") else null
		if s is SpriteBase3D:
			var sp := s as SpriteBase3D
			var target := 0.35 if hide else 1.0
			sp.modulate.a = lerpf(sp.modulate.a, target, 0.25)
			sp.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED if sp.modulate.a < 0.99 else SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
			if sp.modulate.a < 1.0:
				_tall_faded[p] = true
			else:
				_tall_faded.erase(p)
