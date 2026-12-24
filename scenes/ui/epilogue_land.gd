extends RefCounted
## 에필로그 앞 풍경: 겹겹의 윤곽(먼 언덕 → 가까운 집·탑·사람)을 작은 도트 그림으로 그린다. 색은 epilogue_sky.gdshader가 칠한다.
## 채널: r = 가까움(0~1), g = 등불(창), b = 해를 받는 윗가장자리, a = 있음. 같은 이름·크기면 늘 같은 그림(시드).

const HORIZON := 0.5  # epilogue_sky.gdshader와 같은 값

var im: Image
var w := 0
var h := 0
var hz := 0  # 지평선 줄
var rng := RandomNumberGenerator.new()
var dead := false  # 재가 된 곳: 등불 없음


static func paint(kind: String, size: Vector2i) -> ImageTexture:
	var p := new()
	p.w = size.x
	p.h = size.y
	p.hz = int(size.y * HORIZON)
	p.im = Image.create(p.w, p.h, false, Image.FORMAT_RGBA8)
	p.rng.seed = hash(kind)
	p.call("_" + kind)
	p._rim()
	return ImageTexture.create_from_image(p.im)


# ---------- 붓 ----------

func _r(x: float, y: float, rw: float, rh: float, tone: float) -> void:
	im.fill_rect(Rect2i(int(x), int(y), maxi(1, int(rw)), maxi(1, int(rh))).intersection(Rect2i(0, 0, w, h)), Color(tone, 0, 0, 1))


func _lamp(x: float, y: float, rw := 1, rh := 2) -> void:
	if not dead:
		im.fill_rect(Rect2i(int(x), int(y), rw, rh).intersection(Rect2i(0, 0, w, h)), Color(0.9, 1, 0, 1))


## 언덕: 지평선에서 dy 아래, 높낮이 amp. 돌려줌 = x마다 땅 높이
func _hill(dy: float, amp: float, freq: float, tone: float) -> PackedInt32Array:
	var ph := rng.randf() * TAU
	var out := PackedInt32Array()
	for x in w:
		var y := int(hz + dy + (sin(x * freq + ph) * 0.6 + sin(x * freq * 2.3 + ph * 1.7) * 0.4) * amp)
		out.append(y)
		_r(x, y, 1, h - y, tone)
	return out


## 뾰족 지붕 집(왼쪽 x, 바닥 y)
func _house(x: int, y: int, bw: int, bh: int, tone: float, lit := 0.6) -> void:
	_r(x, y - bh, bw, bh + 6, tone)
	var rise := int(bw * 0.42) + 1
	for i in rise:
		var inset := int(float(i) / rise * bw * 0.5) - 1
		_r(x + inset, y - bh - i, bw - inset * 2, 1, maxf(0.0, tone - 0.06))
	if rng.randf() < 0.5:
		_r(x + bw * 0.7, y - bh - rise + 1, 2, rise, tone)  # 굴뚝
	for wx in range(x + 2, x + bw - 2, 5):
		for wy in range(y - bh + 3, y - 3, 7):
			if rng.randf() < lit:
				_lamp(wx, wy, 2, 3)


## 네모 탑(총안 또는 뾰족 지붕)
func _tower(x: int, y: int, bw: int, bh: int, tone: float, spire := false, lit := 0.5) -> void:
	_r(x, y - bh, bw, bh + 8, tone)
	_r(x - 1, y - bh, bw + 2, 3, tone)
	if spire:
		for i in int(bw * 1.7):
			var hw := bw * 0.5 * (1.0 - i / (bw * 1.7))
			_r(x + bw * 0.5 - hw, y - bh - i, hw * 2.0, 1, tone)
	else:
		for cx in range(x - 1, x + bw + 1, 4):
			_r(cx, y - bh - 3, 2, 3, tone)
	for wy in range(y - bh + 7, y - 6, 11):
		if rng.randf() < lit:
			_lamp(x + bw / 2.0 - 1, wy, 2, 4)


## 해시계탑: 층마다 조금씩 줄어드는 큰 탑 + 꼭대기 바늘
func _gnomon(x: int, y: int, s: float, tone: float, broken := false) -> void:
	var bw := 34.0 * s
	var yy := float(y)
	for k in (3 if broken else 6):
		var bh := 15.0 * s
		_r(x - bw * 0.5, yy - bh, bw, bh + 1, tone)
		_r(x - bw * 0.5 - 1, yy - bh, bw + 2, 2, maxf(0.0, tone - 0.08))
		for wx in range(int(x - bw * 0.5 + 3), int(x + bw * 0.5 - 3), 6):
			if rng.randf() < 0.55:
				_lamp(wx, yy - bh * 0.62, 2, 4)
		yy -= bh
		bw *= 0.9
	if broken:  # 부러진 윗동
		for i in int(bw):
			_r(x - bw * 0.5 + i, yy - rng.randi_range(0, 7) * s, 1, 8 * s, tone)
	else:
		for i in int(26 * s):
			_r(x - 3 * s * (1.0 - i / (26.0 * s)), yy - i, 6 * s * (1.0 - i / (26.0 * s)) + 1, 1, tone)


func _tree(x: int, y: int, s: float, tone: float) -> void:
	_r(x, y - 9 * s, maxf(1, 2 * s), 10 * s, tone)
	for i in 7:
		var o := Vector2(rng.randf_range(-5, 5), rng.randf_range(-16, -9)) * s
		var r := rng.randf_range(2.5, 4.5) * s
		for yy in range(-int(r), int(r) + 1):
			var hw := sqrt(maxf(0.0, r * r - yy * yy))
			_r(x + o.x - hw, y + o.y + yy, hw * 2.0 + 1, 1, tone)


## 사람 윤곽(키 s×10도트쯤). hat = 모자, cloak = 망토
func _man(x: int, y: int, s: float, tone := 1.0, cloak := false, hat := false) -> void:
	_r(x - 1 * s, y - 10 * s, 2 * s + 1, 2.6 * s, tone)
	_r(x - 1.6 * s, y - 7.4 * s, 3.2 * s + 1, 4 * s, tone)
	if cloak:
		for i in int(7 * s):
			_r(x - (1.6 + i * 0.13 / s) * s, y - 7.4 * s + i, (3.2 + i * 0.26 / s) * s + 1, 1, tone)
	_r(x - 1.4 * s, y - 3.6 * s, 1.2 * s, 3.8 * s, tone)
	_r(x + 0.6 * s, y - 3.6 * s, 1.2 * s, 3.8 * s, tone)
	if hat:
		_r(x - 2.6 * s, y - 10.2 * s, 5.2 * s + 1, 1, tone)
		_r(x - 1.2 * s, y - 12.4 * s, 2.4 * s + 1, 2.4 * s, tone)


func _grass(g: PackedInt32Array, tone: float) -> void:
	for x in w:
		if rng.randf() < 0.45:
			_r(x, g[x] - rng.randi_range(1, 3), 1, 4, tone)


## 윗가장자리(위가 비었거나 더 먼 것)에 해빛 표시
func _rim() -> void:
	for x in w:
		for y in range(1, h):
			var c := im.get_pixel(x, y)
			if c.a < 0.5 or c.g > 0.5:
				continue
			var u := im.get_pixel(x, y - 1)
			if u.a < 0.5 or u.r < c.r - 0.05 and u.g < 0.5:
				c.b = 1.0
				im.set_pixel(x, y, c)


# ---------- 풍경 ----------

func _skyline(dy: float, tone: float, n: int, hmin: int, hmax: int) -> void:
	for i in n:
		var x := int((i + rng.randf_range(-0.3, 0.3)) * w / float(n))
		var bh := rng.randi_range(hmin, hmax)
		if rng.randf() < 0.16:
			_tower(x, hz + int(dy), rng.randi_range(8, 12), bh + 16, tone, rng.randf() < 0.6)
		else:
			_house(x, hz + int(dy), rng.randi_range(16, 30), bh, tone, 0.45)


func _city() -> void:
	_hill(-4, 5, 0.012, 0.1)
	_skyline(2, 0.22, 22, 8, 16)
	_gnomon(int(w * 0.5), hz + 8, 1.15, 0.42)
	_skyline(14, 0.5, 16, 11, 22)
	_skyline(36, 0.76, 11, 14, 26)
	_hill(54, 3, 0.02, 0.95)


func _balcony() -> void:
	_skyline(6, 0.14, 26, 5, 10)
	_skyline(16, 0.3, 20, 7, 14)
	_hill(24, 2, 0.02, 0.42)
	var y := hz + 38
	_r(0, y, w, h, 0.92)
	_r(0, y - 15, w, 3, 0.86)
	for x in range(3, w, 9):
		_r(x, y - 12, 3, 12, 0.86)
	for x: float in [0.06, 0.94]:
		_r(w * x - 7, 0, 14, y, 0.95)
		_r(w * x - 10, y - 5, 20, 5, 0.95)


func _ash() -> void:
	dead = true
	_hill(-3, 5, 0.012, 0.12)
	_skyline(4, 0.26, 18, 5, 11)
	_gnomon(int(w * 0.5), hz + 10, 1.15, 0.45, true)
	for i in 34:  # 무너진 벽 조각
		var x := rng.randi_range(0, w)
		var t := 0.55 + rng.randf() * 0.3
		var bh := rng.randi_range(6, 24)
		for k in rng.randi_range(5, 14):
			_r(x + k, hz + 30 * t + 4 - maxf(2, bh - absf(k - 5) * rng.randf_range(0.6, 2.4)), 1, 40, t)
	_hill(40, 5, 0.03, 0.92)


func _street() -> void:
	_skyline(-2, 0.18, 24, 9, 16)
	_gnomon(int(w * 0.72), hz + 4, 0.8, 0.28)
	for i in 5:
		for side in 2:
			var bw := 30 + i * 7
			var x := i * 34 - 24 if side == 0 else w - i * 34 - bw + 24
			_house(x, hz + 34 - i * 4, bw, 52 - i * 7, 0.86 - i * 0.09, 0.6)
	for i in 46:  # 축제 줄에 매단 작은 등
		var t := i / 45.0
		var y := hz - 30 + int(sin(t * PI * 3.0) * -5.0 + absf(sin(t * PI * 3.0)) * 12.0)
		_r(w * (0.2 + 0.6 * t), y, 2, 1, 0.8)
		if i % 5 == 2:
			_lamp(w * (0.2 + 0.6 * t), y + 1, 2, 3)
	_hill(33, 1, 0.02, 0.93)
	for i in 14:
		_man(int(w * (0.24 + 0.52 * rng.randf())), hz + 38 + rng.randi_range(0, 6), 1.2, 1.0, rng.randf() < 0.5, rng.randf() < 0.3)


func _garden() -> void:
	_hill(-6, 7, 0.014, 0.12)
	_gnomon(int(w * 0.5), hz + 2, 0.7, 0.2)
	var g := _hill(14, 4, 0.02, 0.5)
	for i in 9:
		var x := int((i + 0.5 + rng.randf_range(-0.3, 0.3)) * w / 9.0)
		_tree(x, g[clampi(x, 0, w - 1)] + 2, rng.randf_range(1.3, 2.2), 0.6)
	g = _hill(34, 3, 0.03, 0.9)
	_grass(g, 0.9)
	for i in 11:  # 멈춘 사람들
		var x := int(w * (0.08 + 0.084 * i))
		_man(x, g[x] + 3, 1.7, 0.95, i % 3 == 0)
	for i in 60:  # 떨어진 채 멈춘 꽃잎
		_r(rng.randi_range(0, w), hz + rng.randi_range(-40, 26), 2, 1, 0.45)


func _road() -> void:
	_hill(-2, 9, 0.011, 0.12)
	_gnomon(int(w * 0.5), hz + 3, 0.45, 0.18)
	_hill(10, 7, 0.016, 0.4)
	var g := _hill(30, 6, 0.019, 0.72)
	for i in 5:
		var x := rng.randi_range(0, w - 1)
		_tree(x, g[x] + 2, rng.randf_range(1.4, 2.4), 0.78)
	g = _hill(50, 3, 0.02, 0.95)
	_grass(g, 0.95)
	for i in 5:
		var x := int(w * (0.4 + 0.05 * i))
		_man(x, g[x] + 2, 2.0 if i != 2 else 1.7, 1.0, i % 2 == 0, i == 3)


func _gate() -> void:
	_hill(-4, 8, 0.013, 0.12)
	_hill(8, 5, 0.02, 0.34)
	var y := hz + 38
	_r(0, y - 46, w, 60, 0.66)
	for x in range(0, w, 9):
		_r(x, y - 51, 5, 6, 0.66)
	for sx: int in [int(w * 0.5) - 58, int(w * 0.5) + 30]:
		_tower(sx, y, 28, 92, 0.8, false, 0.9)
	var gx := int(w * 0.5)  # 열린 문: 홍예 너머로 하늘이 보인다
	for i in 40:
		var hw := 20.0 if i < 24 else 20.0 * sqrt(maxf(0.0, 1.0 - pow((i - 24) / 16.0, 2)))
		im.fill_rect(Rect2i(int(gx - hw), y - i, int(hw * 2), 1), Color(0, 0, 0, 0))
	_r(gx - 20, y - 6, 40, 8, 0.42)
	var g := _hill(42, 1.5, 0.02, 0.95)
	for i in 8:
		var x := int(w * 0.5 + (i - 3.5) * 13 + rng.randi_range(-3, 3))
		_man(x, g[clampi(x, 0, w - 1)] + 3, 1.5, 1.0, i % 3 == 1, i % 4 == 2)


func _graves() -> void:
	_hill(-4, 8, 0.013, 0.14)
	var g := _hill(12, 5, 0.017, 0.46)
	var cx := int(w * 0.72)
	_tower(cx, g[cx] + 3, 18, 48, 0.56, true, 0.3)
	_house(cx - 44, g[cx] + 5, 50, 22, 0.58, 0.5)
	g = _hill(34, 4, 0.02, 0.86)
	for i in 30:
		var x := int((i + rng.randf_range(0.1, 0.9)) * w / 30.0)
		var y := g[clampi(x, 0, w - 1)] + 2
		_r(x, y - 9, 5, 11, 0.8)
		_r(x + 1, y - 10, 3, 1, 0.8)
	_grass(g, 0.86)
	_tree(int(w * 0.16), g[int(w * 0.16)] + 3, 3.4, 0.92)
	_man(int(w * 0.46), g[int(w * 0.46)] + 6, 2.2, 1.0, true)


func _rows() -> void:
	_r(0, 0, w, h, 0.5)
	for i in 5:  # 높은 창 너머로 하늘
		var x := int(w * (0.1 + 0.2 * i))
		for k in 120:
			var hw := 16.0 if k < 100 else 16.0 * sqrt(maxf(0.0, 1.0 - pow((k - 100) / 20.0, 2)))
			im.fill_rect(Rect2i(int(x - hw), hz + 14 - k, int(hw * 2), 1).intersection(Rect2i(0, 0, w, h)), Color(0, 0, 0, 0))
		_r(x - 1, hz - 110, 2, 126, 0.55)
		_r(x - 16, hz - 40, 32, 2, 0.55)
	_r(0, hz + 14, w, h, 0.62)
	for row in 3:
		for i in 15 - row * 3:
			var x := int((i + 0.5) * w / (15.0 - row * 3))
			_man(x, hz + 22 + row * 13, 1.5 + row * 0.55, 0.74 + row * 0.12, i % 2 == 0)


func _village() -> void:
	_hill(-4, 9, 0.012, 0.12)
	var g := _hill(10, 6, 0.018, 0.38)
	for i in 6:
		var x := rng.randi_range(0, w - 1)
		_tree(x, g[x] + 2, rng.randf_range(1.2, 2.0), 0.44)
	for i in 9:
		_house(int(w * (0.06 + 0.1 * i)) + rng.randi_range(-6, 6), hz + 26 + rng.randi_range(-3, 3), rng.randi_range(26, 38), rng.randi_range(13, 19), 0.7, 0.85)
	g = _hill(32, 2, 0.02, 0.92)
	_grass(g, 0.92)
	for i in 6:
		var x := int(w * (0.3 + 0.07 * i))
		_man(x, g[x] + 3, 1.6 if i % 2 else 1.2, 1.0, i == 2, i == 4)


func _mill() -> void:
	_hill(-4, 9, 0.012, 0.12)
	var g := _hill(14, 5, 0.018, 0.42)
	_tree(int(w * 0.2), g[int(w * 0.2)] + 2, 2.6, 0.5)
	var bx := int(w * 0.46)
	_house(bx, hz + 34, 66, 44, 0.78, 0.9)
	_house(bx + 58, hz + 34, 44, 24, 0.74, 0.9)
	var c := Vector2(bx - 6, hz + 12)  # 물레바퀴
	for a in 220:
		var v := Vector2.from_angle(a / 220.0 * TAU)
		_r(c.x + v.x * 23, c.y + v.y * 23, 3, 3, 0.92)
	for a in 8:
		var v := Vector2.from_angle((a + 0.3) / 8.0 * TAU)
		for k in 23:
			_r(c.x + v.x * k, c.y + v.y * k, 2, 2, 0.92)
		_r(c.x + v.x * 25 - 2, c.y + v.y * 25 - 2, 5, 5, 0.92)
	g = _hill(36, 1, 0.03, 0.95)
	for i in 5:
		var x := int(w * (0.66 + 0.05 * i))
		_man(x, g[x] + 3, 1.6, 1.0, i % 2 == 0, i == 3)


func _brewery() -> void:
	_hill(-4, 9, 0.012, 0.12)
	_hill(14, 5, 0.018, 0.4)
	var bx := int(w * 0.36)
	_house(bx, hz + 36, 104, 42, 0.8, 0.95)
	_tower(bx + 96, hz + 36, 20, 66, 0.76, true, 0.7)
	_r(bx - 16, hz + 2, 18, 2, 0.86)  # 매단 간판
	_r(bx - 15, hz + 4, 12, 9, 0.86)
	var g := _hill(38, 1, 0.03, 0.95)
	for i in 7:  # 술통
		var x := int(w * 0.68) + i * 11 - (i / 4) * 38
		var y := g[clampi(x, 0, w - 1)] + 2 - (i / 4) * 10
		_r(x, y - 10, 10, 11, 0.98)
		_r(x + 1, y - 11, 8, 13, 0.98)
	_man(int(w * 0.3), g[int(w * 0.3)] + 3, 1.9, 1.0, true)


func _estate() -> void:
	_hill(-4, 9, 0.012, 0.12)
	var g := _hill(12, 5, 0.016, 0.42)
	for i in 12:
		var x := int(w * i / 11.0)
		_tree(x, g[clampi(x, 0, w - 1)] + 2, rng.randf_range(1.4, 2.2), 0.5)
	var bx := int(w * 0.3)
	_r(bx, hz - 12, w * 0.4, 52, 0.74)
	for i in 5:
		_house(bx + int(i * w * 0.08), hz - 10, int(w * 0.08), 4, 0.7, 0.0)
	for wx in range(bx + 6, bx + int(w * 0.4) - 6, 11):
		for wy: int in [hz - 4, hz + 12]:
			if rng.randf() < 0.75:
				_lamp(wx, wy, 3, 6)
	_tower(bx - 12, hz + 34, 18, 72, 0.8, true)
	_tower(bx + int(w * 0.4) - 6, hz + 34, 18, 72, 0.8, true)
	g = _hill(35, 2, 0.02, 0.94)
	_grass(g, 0.94)
	for i in 6:
		var x := int(w * (0.36 + 0.055 * i))
		_man(x, g[x] + 4, 1.7, 1.0, i % 2 == 1, i == 1)


func _hills() -> void:
	_hill(-4, 10, 0.01, 0.12)
	_gnomon(int(w * 0.8), hz + 2, 0.5, 0.2)
	_hill(12, 8, 0.014, 0.38)
	_hill(28, 7, 0.013, 0.64)
	var g := PackedInt32Array()
	for x in w:  # 가까운 둔덕 하나
		var y := int(hz + 50 - 26 * exp(-pow((x - w * 0.5) / (w * 0.17), 2)))
		g.append(y)
		_r(x, y, 1, h - y, 0.94)
	_grass(g, 0.94)
	_man(int(w * 0.5), g[int(w * 0.5)] + 2, 2.8, 1.0, true)


func _sea() -> void:
	_r(0, hz, w, h, 0.2)
	for i in 130:  # 물결
		var y := hz + int(pow(rng.randf(), 1.6) * 60)
		_r(rng.randi_range(0, w), y, 6 + (y - hz) / 3, 1, 0.34)
	for x in w:
		var t := clampf((x - w * 0.55) / (w * 0.45), 0.0, 1.0)
		_r(x, hz + 60 - t * 40 + sin(x * 0.11) * 2.0, 1, h, 0.9)
	_house(int(w * 0.84), hz + 24, 34, 16, 0.84, 0.9)
	for i in 2:
		var x := int(w * 0.7) + i * 9
		_man(x, hz + 47 - i * 2, 2.0, 1.0, i == 0, i == 1)
