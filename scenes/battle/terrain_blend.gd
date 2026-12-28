extends RefCounted
## 바닥 재질이 바뀌는 자리(유적 지형, 2026-12-24 — 사용자: 타일 경계선이 너무 잘 보인다). terrain_ruin이 부른다.
## - 풀 무리(풀·마른 풀·이끼): 서로 겹치지 않는다. 맵 전체 마른 정도 그림(meadow)을 읽어 셰이더가 풀잎마다 어느 풀인지 고른다(두세 칸에 걸쳐 섞임).
## - 그 밖: 순서(RANK)가 높은 쪽이 낮은 쪽 위에 얹힌다. 꼭짓점 알파 = 경계에서의 거리(제 칸 안 0~1칸, 이웃 칸 쪽으로 −1/3칸까지 넘침) — enc().
##   흙·모래·바위는 셰이더 잡음 문턱으로 성기게 끊고, 돌바닥(STONES)은 돌 가운데의 거리(거리 그림 mask)로 **돌을 통째로** 남기거나 뺀다.

const FAMILY: Array[String] = ["grass", "grass_dry", "moss"]
const STONES := {"cobble": 0, "flag": 1, "paver": 2}  # 거리 그림 색 채널
const RANK := {"floorboard": -1, "grass": 0, "grass_dry": 0, "moss": 0, "sand": 1, "cave": 2, "caveroof": 2.5, "furrow": 3, "dirt": 4, "gravel_road": 5, "ice": 5.5, "rock_top": 6, "snow": 6.5,
	"cobble": 7, "flag": 8, "paver": 9, "mosaic": 10}  # 마루는 밖 흙이 문지방을 넘어 들어온다
const NEAR: Array[Vector2i] = [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1), Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1)]
const OUT := 1.0 / 3.0  # 이웃 칸으로 넘치는 폭(칸)
const N := 4            # 거리 그림 한 칸의 점 수

var t: RefCounted  # terrain_ruin
var _img: Image
var mask: ImageTexture
var meadow: ImageTexture
var _dirty := false


func _init(terrain: RefCounted) -> void:
	t = terrain


static func rank(k: String) -> float:
	return float(RANK.get(k, 4))


## 그릴 재질: 풀 무리는 한 재질로 모은다(셰이더가 자리마다 고른다)
static func mat_key(k: String) -> String:
	return "grass" if k in FAMILY else k


static func enc(dist: float) -> float:
	return clampf((dist + OUT) / (1.0 + OUT), 0.0, 1.0)


## 격자점(1/s칸)에서 표시된 이웃(NEAR 차례)까지의 걸음 수
static func steps(near: Array, i: int, j: int, s: int) -> int:
	var d := 99
	if near[0]: d = mini(d, i)
	if near[1]: d = mini(d, s - i)
	if near[2]: d = mini(d, j)
	if near[3]: d = mini(d, s - j)
	if near[4]: d = mini(d, maxi(i, j))
	if near[5]: d = mini(d, maxi(s - i, j))
	if near[6]: d = mini(d, maxi(i, s - j))
	if near[7]: d = mini(d, maxi(s - i, s - j))
	return d


## 칸 c의 둘레: {"own": 낮은 이웃 표 또는 [], "under": {재질: 수}, "over": {높은 재질: 이웃 표}}
func edges(c: Vector2i, key: String, hc: float) -> Dictionary:
	var own := []
	var under := {}
	var over := {}
	var r := rank(key)
	for i in 8:
		var n := c + NEAR[i]
		if not t.grid.in_bounds(n):
			continue
		var k: String = t.top_key(n)
		var rn := rank(k)
		if rn == r or not is_equal_approx(t.floor_h(n), hc) or t.is_stair(n) or (t.mv.bld_b != null and t.mv.bld_b.owns(n)):
			continue
		if rn < r:
			if own.is_empty():
				own = [false, false, false, false, false, false, false, false]
			own[i] = true
			under[k] = int(under.get(k, 0)) + 1
		elif not k in FAMILY:  # 풀은 마루 위로 넘어오지 않는다
			if not over.has(k):
				over[k] = [false, false, false, false, false, false, false, false]
			over[k][i] = true
	return {"own": own if not key in FAMILY else [], "under": under, "over": over}


# ── 돌바닥 거리 그림 ───────────────────────────────
func _ensure() -> void:
	if _img != null:
		return
	var g: Vector2i = t.grid.size
	_img = Image.create(g.x * N, g.y * N, false, Image.FORMAT_RGB8)
	for c: Vector2i in t.grid.all_cells():
		var ch := int(STONES.get(t.top_key(c), -1))
		if ch >= 0:
			_img.fill_rect(Rect2i(c * N, Vector2i(N, N)), [Color(1, 0, 0), Color(0, 1, 0), Color(0, 0, 1)][ch])
	mask = ImageTexture.create_from_image(_img)
	for k: String in STONES:
		var m: ShaderMaterial = t.mv._mats.get("rt_%s_blend" % k)
		if m != null:
			m.set_shader_parameter("mask", mask)
			m.set_shader_parameter("map_size", Vector2(g))
			m.set_shader_parameter("mask_ch", Vector3(1, 0, 0) if k == "cobble" else (Vector3(0, 1, 0) if k == "flag" else Vector3(0, 0, 1)))


## 경계 조각(1/3칸 네모)의 거리를 그림에 찍는다: p = 네 꼭짓점 자리, a = 네 알파(왼위부터 시계 방향)
func stamp(key: String, p: Array, a: Array) -> void:
	if not STONES.has(key):
		return
	_ensure()
	var ch: int = STONES[key]
	for v: float in [0.25, 0.75]:
		for u: float in [0.25, 0.75]:
			var at: Vector3 = (p[0] as Vector3).lerp(p[1], u).lerp((p[3] as Vector3).lerp(p[2], u), v)
			var x := clampi(int(at.x * N), 0, _img.get_width() - 1)
			var y := clampi(int(at.z * N), 0, _img.get_height() - 1)
			var q := _img.get_pixel(x, y)
			q[ch] = lerpf(lerpf(a[0], a[1], u), lerpf(a[3], a[2], u), v)
			_img.set_pixel(x, y, q)
	if not _dirty:
		_dirty = true
		_sync.call_deferred()


func _sync() -> void:
	_dirty = false
	mask.update(_img)


# ── 풀 무리 ────────────────────────────────────────
## 칸마다 (마른 풀, 이끼, 풀 무리인가) — 반으로 줄여 부드럽게. 셰이더가 셋째로 나눠 풀 아닌 칸이 섞이지 않게 한다.
func setup_meadow(mats: Dictionary) -> void:
	var m: ShaderMaterial = mats.get("rt_grass")
	if m == null or meadow != null:
		return
	var g: Vector2i = t.grid.size
	var im := Image.create(g.x, g.y, false, Image.FORMAT_RGB8)
	for c: Vector2i in t.grid.all_cells():
		var k: String = t.top_key(c)
		if k in FAMILY:
			im.set_pixelv(c, Color(1.0 if k == "grass_dry" else 0.0, 1.0 if k == "moss" else 0.0, 1.0))
	im.resize(maxi(1, g.x / 2), maxi(1, g.y / 2), Image.INTERPOLATE_BILINEAR)
	meadow = ImageTexture.create_from_image(im)
	var dry: Texture2D = mats["rt_grass_dry"].get_shader_parameter("tex")
	var moss: Texture2D = mats["rt_moss"].get_shader_parameter("tex")
	var mg := mean(m.get_shader_parameter("tex"))
	for q: Array in [["meadow", meadow], ["tex_dry", dry], ["tex_moss", moss], ["map_size", Vector2(g)], ["to_dry", ratio(mean(dry), mg)], ["to_moss", ratio(mean(moss), mg)], ["meadow_on", true]]:
		m.set_shader_parameter(q[0], q[1])


static func ratio(a: Color, b: Color) -> Vector3:
	return Vector3(a.r / maxf(b.r, 0.01), a.g / maxf(b.g, 0.01), a.b / maxf(b.b, 0.01))


static func mean(tex: Texture2D) -> Color:
	var im := tex.get_image()
	if im.is_compressed():
		im.decompress()
	var s := Vector3.ZERO
	var n := 0
	for y in range(3, im.get_height(), 13):
		for x in range(2, im.get_width(), 13):
			var c := im.get_pixel(x, y).srgb_to_linear()
			s += Vector3(c.r, c.g, c.b)
			n += 1
	s /= float(maxi(n, 1))
	return Color(s.x, s.y, s.z)
