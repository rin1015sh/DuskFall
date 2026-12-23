extends RefCounted
## 아이콘 명암 — 새 캐릭터(시안 05, scenes/battle/doll.gdshader)와 같은 규칙(2026-12-23 시안, 아직 게임에는 안 씀: icon_paint.look == ""):
## 7단(빛점·밝음·반밝음·제 색·중간 그늘·그늘·깊은 그늘), 그늘은 차가운 남색, 밝은 쪽은 제 색을 지킨 채 조금만 따뜻하게(하얗게 뜨지 않는다).
## 쇠(채도 낮은 색)는 하늘·지평선 띠. 검은 테두리 대신: "clean" = 없음, "soft" = 빛 반대쪽(오른쪽·아래)에만 제 색의 깊은 그늘 한 줄.

const COOL := Color(0.16, 0.18, 0.3)
const WARM := Color(1.0, 0.9, 0.7)
const LIGHT := Vector3(-0.55, -0.68, 0.48)


static func mul(c: Color, k: float) -> Color:
	return Color(minf(c.r * k, 1.0), minf(c.g * k, 1.0), minf(c.b * k, 1.0), c.a)


static func is_metal(c: Color) -> bool:
	return c.s < 0.2 and c.v > 0.36


## 5단 색(깊은 그늘 → 빛점) — 그리기 코드가 r[0]~r[4]로 바로 쓰는 표
static func ramp(c: Color) -> Array:
	if is_metal(c):
		return [mul(c, 0.36).lerp(COOL, 0.35), mul(c, 0.6).lerp(COOL, 0.14), mul(c, 0.84),
			mul(c, 1.16).lerp(Color(0.86, 0.9, 1.0), 0.16), mul(c, 1.35).lerp(Color(1.0, 0.97, 0.9), 0.5)]
	return [mul(c, 0.42).lerp(COOL, 0.28), mul(c, 0.64).lerp(COOL, 0.18), c, mul(c, 1.26).lerp(WARM, 0.12), mul(c, 1.45).lerp(WARM, 0.26)]


static func tone(n: Vector3, c: Color, spec: bool) -> Color:
	var r := ramp(c)
	var nn := n.normalized()
	var d := nn.dot(LIGHT.normalized())
	if is_metal(c):
		# 위를 향한 면 = 하늘, 옆·아래 = 짙은 지평선
		var t := d - nn.y * 0.28
		if t > 1.04 and spec:
			return r[4]
		if t > 0.72:
			return r[3]
		if t > 0.36:
			return r[2]
		if t > 0.02:
			return r[1]
		return r[0]
	if d > 0.93:
		return r[4] if spec else r[3]
	if d > 0.76:
		return r[3]
	if d > 0.58:
		return (r[2] as Color).lerp(r[3], 0.5)
	if d > 0.24:
		return r[2]
	if d > -0.02:
		return (r[2] as Color).lerp(r[1], 0.5)
	return r[1] if d > -0.36 else r[0]


## 도형 둘레: 빛 반대쪽만 한 단 짙게, 빛 쪽은 한 단 밝게(테를 두르지 않는다)
static func edge(col: Color, o: Vector2i, c: Color) -> Color:
	var r := ramp(c)
	if o.x > 0 or o.y > 0:
		return (r[1] as Color).lerp(r[0], 0.45)
	return col.lerp(r[3], 0.45)


static func outline(im: Image, look: String) -> void:
	if look != "soft":
		return
	var src := im.duplicate() as Image
	for y in im.get_height():
		for x in im.get_width():
			if src.get_pixel(x, y).a > 0.5:
				continue
			for o: Vector2i in [Vector2i(-1, 0), Vector2i(0, -1)]:
				var q := Vector2i(x, y) + o
				if q.x >= 0 and q.y >= 0 and src.get_pixelv(q).a > 0.5:
					im.set_pixel(x, y, Color(mul(src.get_pixelv(q), 0.42).lerp(COOL, 0.2), 1.0))
					break
