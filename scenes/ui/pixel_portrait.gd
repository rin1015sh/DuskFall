extends RefCounted
## 도트 초상(2026-11-29 — 아트 정리 4): 모습(Cutout.look)으로 40×40도트 흉상을 코드로 그린다.
## 3/4로 살짝 왼쪽을 본 얼굴(눈 흰자·눈동자·눈썹·코 그늘·입), 머리카락 덩어리(짧은·긴·묶은 — 생물 id로 고름)와 결,
## 종족 부위(뾰족 귀·수염·뿔), 투구, 어깨·가슴은 갑옷 색·무늬(사슬 점·가죽 바늘땀) 또는 클래스 색 옷, 바탕은 클래스 색 둥근 빛.
## 빛은 왼쪽 위 하나(맵·인형과 같다), 외곽선은 제 색의 어두운 쪽(sel-out). 모습이 같으면 캐시를 쓴다.
## 외형(appearance.json)을 고른 생물은 머리 모양 parts를 2D로 옮겨 그리고(뒤 덩어리 → 얼굴 → 앞 덩어리), 눈은 눈 모양 시트(assets/ui/creation/eyes.png)를 눈 색으로 칠한다.
## ui_style.portrait_tex가 얼굴 초상(작은 영역)에 쓴다. 소지품 창 전신은 그대로 컷아웃.

const Cutout := preload("res://scripts/rules/cutout.gd")
const W := 40
const H := 40
static var _cache := {}


static func texture_for(c: Node) -> Texture2D:
	var lk: Dictionary = Cutout.look(c)
	var key := "%s|%s" % [str(lk.get("key", "")), _style_seed(c)]
	if _cache.has(key):
		return _cache[key]
	var tex := ImageTexture.create_from_image(paint(lk, _style_seed(c)))
	_cache[key] = tex
	return tex


## 머리 모양 고르는 씨앗(같은 생물은 늘 같은 모양)
static func _style_seed(c: Node) -> int:
	return absi(hash(str(c.get("id") if c.get("id") != null else c.name)))


static func _col(v: Variant, def: String) -> Color:
	var s := str(v) if v != null else ""
	return Color(s) if s.begins_with("#") else Color(def)


## 4단 음영: 밝음·본색·그늘·깊은 그늘(그늘은 차갑게, 밝음은 따뜻하게)
static func _ramp(base: Color, warm_shadow := false) -> Array:
	var hi := base.lerp(Color(1.0, 0.95, 0.82), 0.22).lightened(0.12)
	var sh := base.darkened(0.28).lerp(Color(0.45, 0.2, 0.22) if warm_shadow else Color(0.18, 0.2, 0.32), 0.18)
	var deep := base.darkened(0.52).lerp(Color(0.12, 0.12, 0.22), 0.25)
	return [hi, base, sh, deep]


## 타원 안 점의 음영 단(왼쪽 위 빛) — 0 밝음 … 3 깊은 그늘
static func _band(x: float, y: float, cx: float, cy: float, rx: float, ry: float) -> int:
	var nx := (x - cx) / rx
	var ny := (y - cy) / ry
	var nz := sqrt(maxf(0.0, 1.0 - nx * nx - ny * ny))
	var d := Vector3(nx, ny, nz).dot(Vector3(-0.55, -0.6, 0.58).normalized())
	return 0 if d > 0.7 else (1 if d > 0.18 else (2 if d > -0.3 else 3))


static func paint(lk: Dictionary, seed: int) -> Image:
	var img := Image.create(W, H, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	var skin := _col(lk.get("skin"), "#c99a7a")
	var hair := _col(lk.get("hair"), "#4a3222")
	var tunic := _col(lk.get("tunic"), "#6b5a48")
	var extras: Array = lk.get("extras", [])
	var armor: Dictionary = lk.get("armor", {}) if lk.get("armor") is Dictionary else {}
	var helmet := bool(lk.get("helmet", false))
	var sk := _ramp(skin, true)
	var hr := _ramp(hair)
	var style := seed % 3  # 0 짧은 · 1 긴 · 2 묶은
	if "beard" in extras:
		style = 0
	# ---- 바탕: 클래스 색 둥근 빛(3단 도트) ----
	var bg := tunic.darkened(0.55)
	for y in H:
		for x in W:
			var r := Vector2(x - 17, y - 14).length() / 26.0
			var c := bg.lightened(0.16) if r < 0.45 else (bg.lightened(0.07) if r < 0.75 else bg)
			if r >= 0.45 and r < 0.75 and (x + y) % 2 == 0 and r > 0.7:
				c = bg
			img.set_pixel(x, y, c)
	var body := {}  # 그린 몸 화소(외곽선용)
	# ---- 어깨·가슴 ----
	var a_col := _col(armor.get("color"), tunic.to_html()) if not armor.is_empty() else tunic
	var ar := _ramp(a_col)
	var pat := str(armor.get("pattern", ""))
	var mat := str(armor.get("material", ""))
	for y in range(29, H):
		var half := 9.0 + (y - 29) * 1.15
		for x in W:
			var dx := x - 19.5
			if absf(dx) > half:
				continue
			var b := 1
			var nx := dx / half
			if nx < -0.55 and y < 34:
				b = 0
			elif nx > 0.35:
				b = 2 if nx < 0.8 else 3
			var c: Color = ar[b]
			if pat == "chain" and (x + (y % 2)) % 2 == 0:
				c = c.darkened(0.18)  # 사슬 고리
			elif mat.contains("leather") and y % 3 == 0 and absi(int(dx)) % 4 == 1:
				c = c.darkened(0.25)  # 바늘땀
			img.set_pixel(x, y, c)
			body[Vector2i(x, y)] = true
	# 옷깃: 클래스 색 V(갑옷 위에도 안쪽 옷이 보인다)
	var tr := _ramp(tunic)
	for y in range(29, 35):
		for x in range(17 + (y - 29) / 2, 23 - (y - 29) / 2):
			img.set_pixel(x, y, tr[1] if x < 20 else tr[2])
	# ---- 목 ----
	for y in range(25, 31):
		for x in range(16, 23):
			img.set_pixel(x, y, sk[2] if x > 19 or y > 28 else sk[1])
			body[Vector2i(x, y)] = true
	var parts: Array = lk.get("hair_parts", []) if lk.has("hair_parts") else []
	var custom := lk.has("hair_parts")
	if custom:
		style = -1
		if hair.a > 0.01:
			_hair_parts(img, body, parts, hr, hair, skin, true, helmet)
	# ---- 머리 뒤(긴·묶은 머리) ----
	if style == 1 and not helmet:
		for y in range(12, 32):
			for x in range(9, 30):
				if Vector2((x - 19.5) / 10.5, (y - 18.0) / 12.5).length() <= 1.0 and (x < 13 or x > 26 or y < 14):
					img.set_pixel(x, y, hr[_band(x, y, 19.5, 16, 10.5, 13)])
					body[Vector2i(x, y)] = true
	if style == 2 and not helmet:
		for y in range(5, 11):
			for x in range(22, 29):
				if Vector2(x - 25.5, y - 8.0).length() <= 3.4:
					img.set_pixel(x, y, hr[_band(x, y, 25.5, 8, 3.4, 3.4)])
					body[Vector2i(x, y)] = true
	# ---- 얼굴(3/4 왼쪽: 가운데를 왼쪽으로 1도트) ----
	var fcx := 19.0
	var fcy := 17.5
	for y in range(7, 28):
		for x in range(9, 30):
			var nx := (x + 0.5 - fcx) / 8.2
			var ny := (y + 0.5 - fcy) / 9.6
			var jaw := ny > 0.35 and absf(nx) > 1.0 - (ny - 0.35) * 0.9  # 턱으로 갈수록 좁게
			if nx * nx + ny * ny <= 1.0 and not jaw:
				img.set_pixel(x, y, sk[_band(x + 0.5, y + 0.5, fcx - 1.0, fcy - 1.0, 8.2, 9.6)])
				body[Vector2i(x, y)] = true
	# 눈: 흰자·눈동자(바라보는 쪽 왼쪽), 눈썹
	var iris := hair.darkened(0.45).lerp(Color(0.25, 0.32, 0.45), 0.4)
	if lk.has("eye_color"):
		iris = _col(lk["eye_color"], "#5a3a22")
	var eye_rows: Array = [] if not lk.has("eye_cell") else [[13, 14, false], [21, 14, true]]
	for er: Array in eye_rows:
		_eye(img, int(lk["eye_cell"]), er[0], er[1], er[2], iris, hr, sk)
	for e: Array in ([] if lk.has("eye_cell") else [[14, 17], [21, 17]]):
		var ex: int = e[0]
		var ey: int = e[1]
		img.set_pixel(ex, ey, Color(0.92, 0.9, 0.86))
		img.set_pixel(ex + 1, ey, iris)
		img.set_pixel(ex + 2, ey, Color(0.82, 0.8, 0.78) if ex > 18 else sk[2])
		img.set_pixel(ex, ey + 1, sk[2])  # 눈 밑 그늘
		img.set_pixel(ex + 1, ey + 1, sk[2])
		for bx in range(ex - 1, ex + 3):
			img.set_pixel(bx, ey - 2, hr[3] if bx > ex - 1 else hr[2])  # 눈썹
	# 코: 빛 반대쪽 그늘 + 콧날 밝음
	img.set_pixel(18, 18, sk[0])
	img.set_pixel(18, 19, sk[0])
	img.set_pixel(19, 20, sk[2])
	img.set_pixel(18, 21, sk[3])
	img.set_pixel(19, 21, sk[2])
	# 입
	var lip := skin.darkened(0.32).lerp(Color(0.6, 0.25, 0.25), 0.35)
	for x in range(16, 21):
		img.set_pixel(x, 23, lip if x < 20 else sk[2])
	# 수염(드워프 등)
	if "beard" in extras:
		for y in range(21, 31):
			for x in range(11, 28):
				var nx := (x + 0.5 - 19.0) / 8.5
				var ny := (y + 0.5 - 21.0) / 10.0
				if nx * nx + ny * ny <= 1.0 and not (y == 23 and x >= 16 and x <= 20):
					var b := _band(x + 0.5, y + 0.5, 18.0, 22.0, 8.5, 9.0)
					if (x + y * 3) % 5 == 0:
						b = mini(b + 1, 3)  # 수염 결
					img.set_pixel(x, y, hr[b])
					body[Vector2i(x, y)] = true
	if lk.has("beard_parts"):
		_beard_parts(img, body, lk["beard_parts"], hr, skin)
	# ---- 머리카락 / 투구 ----
	if helmet:
		var hm := _ramp(Color(0.62, 0.64, 0.68))
		for y in range(5, 17):
			for x in range(9, 30):
				if Vector2((x + 0.5 - 19.5) / 10.3, (y + 0.5 - 15.0) / 10.0).length() <= 1.0:
					img.set_pixel(x, y, hm[_band(x + 0.5, y + 0.5, 18.5, 13.0, 10.3, 10.0)])
					body[Vector2i(x, y)] = true
		for x in range(9, 30):
			img.set_pixel(x, 15, hm[2])  # 투구 테
	elif custom and hair.a > 0.01:
		_hair_parts(img, body, parts, hr, hair, skin, false, helmet)
	else:
		for y in range(5, 18):
			for x in range(8, 31):
				var nx := (x + 0.5 - 19.5) / 10.6
				var ny := (y + 0.5 - 13.5) / 8.6
				if nx * nx + ny * ny > 1.0:
					continue
				# 이마 선: 가운데는 높게, 옆은 귀 위까지 내려옴(앞머리 몇 가닥)
				var fringe := 11.5 + absf(nx) * 4.5 + (1.0 if (x * 7) % 5 == 0 else 0.0)
				if y > fringe and absf(nx) < 0.78:
					continue
				var b := _band(x + 0.5, y + 0.5, 18.0, 11.0, 10.6, 8.6)
				if (x * 3 + y) % 7 == 0 and b > 0:
					b -= 1  # 결 밝은 줄
				img.set_pixel(x, y, hr[b])
				body[Vector2i(x, y)] = true
		if style == 1:
			for y in range(14, 30):
				for x in [8, 9, 10, 28, 29, 30]:
					if y < 22 + (x % 3) * 3:
						img.set_pixel(x, y, hr[1 if x < 15 else 2])
						body[Vector2i(x, y)] = true
	# 귀(보이는 오른쪽): 머리카락 위로 — 뾰족 귀면 위로 길게 솟는다
	if "ears_pointed" in extras:
		for i in 6:
			for w in range(0, 3 - i / 2):
				var px := 27 + i / 2 + w
				var py := 16 - i
				img.set_pixel(px, py, sk[2] if w > 0 else sk[1])
				body[Vector2i(px, py)] = true
	else:
		for y in range(16, 20):
			img.set_pixel(27, y, sk[2])
			body[Vector2i(27, y)] = true
	if "horns" in extras:
		for i in 5:
			for side: int in [-1, 1]:
				var px := 19 + side * (6 + i / 2)
				var py := 6 - i
				img.set_pixel(px, py, _col(lk.get("horn_color"), "#4d423d").lightened(0.1 * (4 - i)))
				body[Vector2i(px, py)] = true
	# ---- 외곽선: 바탕과 맞닿은 몸 화소를 제 색의 어두운 쪽으로 ----
	var edge: Array = []
	for p: Vector2i in body:
		for d: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var q := p + d
			if q.x >= 0 and q.y >= 0 and q.x < W and q.y < H and not body.has(q):
				edge.append(p)
				break
	for p: Vector2i in edge:
		if p.y >= H - 1:
			continue
		var c := img.get_pixelv(p)
		img.set_pixelv(p, c.darkened(0.45).lerp(Color(0.1, 0.08, 0.14), 0.2))
	return img


# ---------- 외형: 머리 모양 parts(appearance.json — 인형 _build_hair와 같은 부품을 2D 3/4 왼쪽 얼굴에 옮김) ----------

static var _eye_sheet: Image


## 타원 덩어리(왼쪽 위 빛 음영) — 그린 화소는 몸(외곽선용)에 넣는다. clip(x, y) → false면 건너뜀
static func _blob(img: Image, body: Dictionary, cx: float, cy: float, rx: float, ry: float, ramp: Array, clip: Callable = Callable()) -> void:
	for y in range(maxi(0, int(cy - ry - 1)), mini(H, int(cy + ry + 2))):
		for x in range(maxi(0, int(cx - rx - 1)), mini(W, int(cx + rx + 2))):
			var nx := (x + 0.5 - cx) / rx
			var ny := (y + 0.5 - cy) / ry
			if nx * nx + ny * ny > 1.0:
				continue
			if clip.is_valid() and not clip.call(x, y):
				continue
			var b := _band(x + 0.5, y + 0.5, cx - rx * 0.15, cy - ry * 0.2, rx, ry)
			if (x * 3 + y) % 7 == 0 and b > 0:
				b -= 1  # 결 밝은 줄
			img.set_pixel(x, y, ramp[b])
			body[Vector2i(x, y)] = true


## 늘어진 가닥(꼬리·땋은 머리): 시작점에서 끝점까지 작아지는 공 사슬
static func _strand(img: Image, body: Dictionary, a: Vector2, b: Vector2, r: float, ramp: Array, braid: bool) -> void:
	var n := maxi(2, int(a.distance_to(b) / (1.6 if braid else 2.0)))
	for i in n + 1:
		var t := float(i) / float(n)
		var p := a.lerp(b, t) + Vector2((0.8 if i % 2 == 0 else -0.8) if braid else 0.0, 0)
		var rr := r * (1.0 - t * 0.35)
		_blob(img, body, p.x, p.y, rr, rr * 1.1, ramp)
		if braid and i % 2 == 1:
			img.set_pixel(clampi(int(p.x), 0, W - 1), clampi(int(p.y), 0, H - 1), ramp[3])  # 땋은 마디 그늘


static func _hair_parts(img: Image, body: Dictionary, parts: Array, hr: Array, hair: Color, skin: Color, behind: bool, helmet: bool) -> void:
	var tie := _ramp(hair.darkened(0.45))
	for part: Dictionary in parts:
		var kind := str(part.get("part", ""))
		var ln := float(part.get("len", 1.0))
		var at := str(part.get("at", "back"))
		if helmet and not kind in ["long", "side_locks", "drape", "tail", "braid"]:
			continue
		if behind:
			match kind:
				"long":
					var bottom := minf(12.0 + ln * 8.0, H - 1.0)
					var wavy := bool(part.get("wavy", false))
					_blob(img, body, 19.5, (6.0 + bottom) * 0.5, 11.2 if not wavy else 12.0, (bottom - 6.0) * 0.5, hr,
						func(x: int, y: int) -> bool: return not (absf(x - 19.5) < 6.5 and y > 27) and not (absf(x - 19.5) < 7.6 and y > 19))  # 턱 모서리 뒤는 비움(머리색이 비치면 턱수염처럼 보인다)
				"tail", "braid":
					var br := kind == "braid"
					if at == "back":
						_strand(img, body, Vector2(28.5, 12), Vector2(30.5, minf(13.0 + ln * 7.0, H - 2.0)), 2.2 if br else 3.0, hr, br)
						_blob(img, body, 28.0, 11.0, 1.4, 1.4, tie)
					elif at == "sides":
						for sx: float in [-1.0, 1.0]:
							var x0 := 19.5 + sx * 10.5
							_strand(img, body, Vector2(x0, 12), Vector2(x0 + sx * 1.0, minf(14.0 + ln * 7.0, H - 2.0)), 1.9 if br else 2.6, hr, br)
				"bun":
					if at == "back":
						_blob(img, body, 29.0, 10.0, 3.6, 3.6, hr)
					elif at == "back_high":
						_blob(img, body, 27.5, 4.5, 3.8, 3.4, hr)  # 정수리 너머 높은 쪽머리
				"puff":
					_blob(img, body, 20.0, 12.5, 14.0, 12.0, hr)
		else:
			match kind:
				"crown":
					var thin := bool(part.get("thin", false))
					var ramp := _ramp(hair.lerp(skin, 0.55)) if thin else hr
					var fr := float(part.get("fringe", 0.3))
					var fr_y := 11.5 + (fr - 0.3) * 8.0 - (3.0 if thin else 0.0)
					for y in range(4, 18):
						for x in range(8, 31):
							var nx := (x + 0.5 - 19.5) / (10.2 if thin else 10.6)
							var ny := (y + 0.5 - 13.5) / (8.2 if thin else 8.6)
							if nx * nx + ny * ny > 1.0:
								continue
							var fringe := fr_y + absf(nx) * 4.5 + (1.0 if (x * 7) % 5 == 0 and not thin else 0.0)
							if y > fringe and absf(nx) < (0.86 if thin else 0.78):
								continue
							var b := _band(x + 0.5, y + 0.5, 18.0, 11.0, 10.6, 8.6)
							if (x * 3 + y) % 7 == 0 and b > 0 and not thin:
								b -= 1
							img.set_pixel(x, y, ramp[b])
							body[Vector2i(x, y)] = true
				"bangs":
					var bst := str(part.get("style", "straight"))
					for y in range(8, 15):
						for x in range(11, 28):
							var jag := 13.0 + float((x * 5) % 3) * 0.7
							match bst:
								"short": jag -= 2.0
								"side": jag = 9.0 + (27.0 - x) * 0.32 + float((x * 5) % 3) * 0.5  # 한쪽으로 쓸어 넘김
								"part": jag = 10.0 + absf(x - 19.5) * 0.5 if absf(x - 19.5) > 1.2 else 7.0  # 가운데 가르마
							if y <= jag:
								img.set_pixel(x, y, hr[_band(x + 0.5, y + 0.5, 18.0, 9.0, 9.0, 6.0)])
								body[Vector2i(x, y)] = true
				"side_locks":
					var bottom2 := minf(13.0 + ln * 7.5, H - 1.0)
					for x0: float in [9.5, 28.5]:
						_blob(img, body, x0, (11.0 + bottom2) * 0.5, 1.9, (bottom2 - 11.0) * 0.5, hr)
				"drape":
					# 얼굴 옆에서 어깨 앞으로 늘어진 다발
					var bottom3 := minf(16.0 + ln * 8.0, H - 1.0)
					for sx: float in [-1.0, 1.0]:
						var steps := int(bottom3 - 13.0)
						for i in steps:
							var t := float(i) / float(maxi(steps - 1, 1))
							var wv := sin(t * PI * 3.0) * 0.9 if bool(part.get("wavy", false)) else 0.0
							_blob(img, body, 19.5 + sx * (11.0 + t * 1.2 + wv), 13.0 + i, 1.6, 1.0, hr)  # 얼굴(턱선) 밖 — 안으로 들면 수염처럼 보인다
				"tuft":
					_blob(img, body, 21.0, 6.5, 8.5, 3.6, hr)
				"spikes":
					var n := int(part.get("n", 7))
					for i in n:
						var x := 10.0 + float(i) * 19.0 / float(maxi(n - 1, 1))
						var h := 2.0 + (i % 2) * 1.5 + ln * 2.0
						var top := 6.0 + absf(x - 19.5) * 0.35 - h
						for yy in range(int(top), int(top + h) + 1):
							var w := (yy - top) / h * 1.6
							for xx in range(int(x - w), int(x + w) + 1):
								if xx >= 0 and xx < W and yy >= 0:
									img.set_pixel(xx, yy, hr[0 if xx < x else 1])
									body[Vector2i(xx, yy)] = true
				"ridge":
					for y in range(maxi(0, int(5.0 - ln * 4.0)), 12):
						for x in range(17, 23):
							if y < 5 and (x + y) % 3 == 0:
								continue
							img.set_pixel(x, y, hr[0 if x < 19 else (1 if x < 21 else 2)])
							body[Vector2i(x, y)] = true
				"curls":
					var n2 := int(part.get("n", 8))
					for i in n2 + 2:
						var a := PI * (1.05 + float(i) / float(n2 + 1) * 0.9)
						var cx := 19.5 + cos(a) * 10.5
						var cy := 13.0 + sin(a) * 8.5
						_blob(img, body, cx, cy, 2.6, 2.6, hr)
					for cy2: float in [15.0, 18.0]:
						_blob(img, body, 9.0, cy2, 2.2, 2.2, hr)
						_blob(img, body, 30.0, cy2, 2.2, 2.2, hr)
				"puff":
					var fr2 := 10.5
					for y in range(1, 18):
						for x in range(6, 34):
							var nx2 := (x + 0.5 - 20.0) / 13.0
							if y > fr2 + absf(nx2) * 6.0 and absf(nx2) < 0.62:
								continue
							if Vector2((x + 0.5 - 20.0) / 14.0, (y + 0.5 - 12.5) / 12.0).length() <= 1.0:
								var b2 := _band(x + 0.5, y + 0.5, 17.0, 9.0, 14.0, 12.0)
								if (x * 5 + y * 3) % 6 == 0:
									b2 = mini(b2 + 1, 3)  # 곱슬 결
								img.set_pixel(x, y, hr[b2])
								body[Vector2i(x, y)] = true
				"tail", "braid":
					if at == "shoulder":
						_strand(img, body, Vector2(28.0, 15), Vector2(27.0, minf(18.0 + ln * 6.5, H - 2.0)), 2.2, hr, kind == "braid")
					elif at == "front_sides":
						for sx: float in [-1.0, 1.0]:
							_strand(img, body, Vector2(19.5 + sx * 9.5, 15), Vector2(19.5 + sx * 9.0, minf(17.0 + ln * 6.5, H - 2.0)), 1.9, hr, kind == "braid")
					if at == "top":
						_blob(img, body, 22.0, 3.5, 3.0, 2.6, hr)
						_strand(img, body, Vector2(25, 5), Vector2(30.5, minf(8.0 + ln * 6.0, H - 2.0)), 2.6, hr, kind == "braid")
				"bun":
					var r := 7.0 * float(part.get("r", 0.5))
					if at == "top":
						_blob(img, body, 20.0, 3.5, r, r * 0.9, hr)
					elif at == "sides":
						_blob(img, body, 10.0, 6.0, r, r, hr)
						_blob(img, body, 29.0, 6.0, r, r, hr)


static func _beard_parts(img: Image, body: Dictionary, parts: Array, hr: Array, skin: Color) -> void:
	for part: Dictionary in parts:
		var ln := float(part.get("len", 1.0))
		match str(part.get("part", "")):
			"jaw":
				var thin := bool(part.get("thin", false))
				for y in range(19, 28):
					for x in range(11, 28):
						var nx := (x + 0.5 - 19.0) / 8.2
						var ny := (y + 0.5 - 17.5) / 9.6
						if nx * nx + ny * ny > 1.0 or (y == 23 and x >= 16 and x <= 20):
							continue
						if y < 21 and absf(nx) < 0.7:
							continue  # 볼 위는 비움
						if thin:
							if (x + y) % 2 == 0:
								img.set_pixel(x, y, img.get_pixel(x, y).lerp(hr[2], 0.45))
						else:
							img.set_pixel(x, y, hr[_band(x + 0.5, y + 0.5, 18.0, 21.0, 8.0, 7.0)])
							body[Vector2i(x, y)] = true
			"chin":
				_blob(img, body, 18.5, 25.0 + ln * 2.5, 4.4, 2.2 + ln * 2.8, hr, func(x: int, y: int) -> bool: return not (y == 23 and x >= 16 and x <= 20))
			"chin_braid":
				var bxs: Array = [18.5] if int(part.get("n", 1)) < 2 else [16.0, 21.0]
				for bx: float in bxs:
					_strand(img, body, Vector2(bx, 28), Vector2(bx, minf(28.0 + ln * 5.0, H - 1.0)), 1.6, hr, true)
			"fork":
				for fx: float in [16.0, 21.0]:
					_blob(img, body, fx, 25.5 + ln * 2.5, 2.2, 2.0 + ln * 2.6, hr, func(x: int, y: int) -> bool: return not (y == 23 and x >= 16 and x <= 20))
			"mustache":
				var st := str(part.get("style", "thick"))
				var x0 := 15 if st != "thin" else 16
				var x1 := 21 if st != "thin" else 20
				for x in range(x0, x1 + 1):
					img.set_pixel(x, 22, hr[1 if x < 19 else 2])
					if st == "walrus" or (st == "thick" and x > x0 and x < x1):
						img.set_pixel(x, 23, hr[2 if x < 19 else 3])
				if st == "walrus":
					img.set_pixel(x0, 24, hr[2])
					img.set_pixel(x1, 24, hr[3])
				if st == "handlebar":
					img.set_pixel(x0 - 1, 21, hr[1])
					img.set_pixel(x1 + 1, 21, hr[2])
					img.set_pixel(x0 - 1, 20, hr[0])
					img.set_pixel(x1 + 1, 20, hr[1])
			"soul_patch":
				for y in range(25, 27):
					img.set_pixel(18, y, hr[1])
					img.set_pixel(19, y, hr[2])
			"chin_strap":
				for y in range(17, 30):
					for x in range(10, 29):
						var nx := (x + 0.5 - 19.0) / 8.2
						var ny := (y + 0.5 - 17.5) / 9.6
						var r := nx * nx + ny * ny
						if r <= 1.0 and r > 0.72 and y > 18:
							img.set_pixel(x, y, hr[_band(x + 0.5, y + 0.5, 18.0, 21.0, 8.0, 7.0)])
							body[Vector2i(x, y)] = true
			"sideburns":
				for y in range(15, 15 + int(5.0 * ln)):
					for x: int in [10, 11, 27]:
						img.set_pixel(x, y, hr[1 if x < 19 else 2])
			"chops":
				for cx: float in [12.5, 25.5]:
					_blob(img, body, cx, 21.5, 2.4, 3.6, hr)


## 눈 한쪽(눈 모양 시트 칸 → 색 칠하기). flip = 화면 오른쪽 눈(좌우 뒤집음)
static func _eye(img: Image, cell: int, ox: int, oy: int, flip: bool, iris: Color, hr: Array, sk: Array) -> void:
	if _eye_sheet == null:
		var tex: Texture2D = load("res://assets/ui/creation/eyes.png") if ResourceLoader.exists("res://assets/ui/creation/eyes.png") else null
		_eye_sheet = tex.get_image() if tex != null else Image.create(40, 6, false, Image.FORMAT_RGBA8)
		_eye_sheet.convert(Image.FORMAT_RGBA8)
	var lash: Color = (hr[3] as Color).darkened(0.5).lerp(Color(0.08, 0.06, 0.1), 0.5)
	for y in 6:
		for x in 5:
			var k := _eye_sheet.get_pixel(cell * 5 + x, y)
			if k.a < 0.5:
				continue
			var c := k
			var r8 := k.r8
			var g8 := k.g8
			var b8 := k.b8
			if r8 == 255 and g8 == 0 and b8 == 0:
				c = hr[3]
			elif r8 == 0 and g8 == 0 and b8 == 0:
				c = lash
			elif r8 == 255 and g8 == 255 and b8 == 255:
				c = Color(0.92, 0.9, 0.86)
			elif r8 == 0 and g8 == 0 and b8 == 255:
				c = iris
			elif r8 == 0 and g8 == 0 and b8 == 128:
				c = iris.darkened(0.5)
			elif r8 == 0 and g8 == 255 and b8 == 255:
				c = iris.lightened(0.45)
			elif r8 == 255 and g8 == 0 and b8 == 255:
				c = sk[2]
			var px := ox + (4 - x if flip else x)
			img.set_pixel(px, oy + y, c)
