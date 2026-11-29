extends RefCounted
## 도트 초상(2026-11-29 — 아트 정리 4): 모습(Cutout.look)으로 40×40도트 흉상을 코드로 그린다.
## 3/4로 살짝 왼쪽을 본 얼굴(눈 흰자·눈동자·눈썹·코 그늘·입), 머리카락 덩어리(짧은·긴·묶은 — 생물 id로 고름)와 결,
## 종족 부위(뾰족 귀·수염·뿔), 투구, 어깨·가슴은 갑옷 색·무늬(사슬 점·가죽 바늘땀) 또는 클래스 색 옷, 바탕은 클래스 색 둥근 빛.
## 빛은 왼쪽 위 하나(맵·인형과 같다), 외곽선은 제 색의 어두운 쪽(sel-out). 모습이 같으면 캐시를 쓴다.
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
	for e: Array in [[14, 17], [21, 17]]:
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
				img.set_pixel(px, py, Color(0.3, 0.26, 0.24).lightened(0.1 * (4 - i)))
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
