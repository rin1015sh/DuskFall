extends RefCounted
## 초상 얼굴 단순화 정도(2026-12-24 시안 비교 — tools/portrait_sheet.gd --style=<이름>). 기본 "" = 지금 게임 그림 그대로.
##   tones 살갗 7단을 합치는 표 · soft 제 색 쪽으로 누르는 정도(0~1) · plain 얼굴 굴곡 대신 달걀꼴 하나로 명암(0~1) · socket 눈구멍 그늘 · blush 볼 붉은 기
##   nose full/soft/tip/dot · mouth full/soft/line · eye full/clean/big/doll · shape 얼굴 틀 덮어쓰기(더하기) · hair 머리카락 7단을 합치는 표

const C := preload("res://scenes/ui/portrait/pcanvas.gd")
const LIST := {
	"": {},
	"soft": {"lift": 0.05, "tones": [1, 2, 2, 3, 3, 4, 5], "soft": 0.3, "plain": 0.55, "socket": 0.4, "blush": 0.06, "nose": "soft", "mouth": "soft", "eye": "clean"},
	"cel3": {"lift": 0.1, "tones": [2, 2, 2, 3, 3, 3, 4], "plain": 1.0, "socket": 0.0, "blush": 0.0, "nose": "tip", "mouth": "line", "eye": "clean", "hair": [1, 1, 2, 3, 3, 5, 5]},
	"flat": {"lift": 0.22, "tones": [2, 2, 3, 3, 3, 3, 3], "soft": 0.25, "plain": 1.0, "socket": 0.0, "blush": 0.0, "nose": "dot", "mouth": "line", "eye": "clean", "hair": [2, 2, 2, 3, 3, 4, 4]},
	"round": {"lift": 0.16, "tones": [2, 2, 2, 3, 3, 3, 4], "soft": 0.2, "plain": 1.0, "socket": 0.0, "blush": 0.16, "nose": "dot", "mouth": "line", "eye": "big", "hair": [1, 1, 2, 3, 3, 5, 5],
		"shape": {"chin_y": -1.6, "jaw_y": -0.6, "jaw_w": 0.8, "chin": 0.8, "eye_y": 1.2, "head_w": 0.4}},
	"doll": {"lift": 0.12, "tones": [2, 2, 2, 3, 3, 4, 4], "plain": 1.0, "socket": 0.0, "blush": 0.0, "nose": "dot", "mouth": "line", "eye": "doll", "hair": [1, 1, 2, 3, 3, 4, 5]},
}
static var cur := {}  # 지금 쓰는 시안(비면 원래 그림)


static func tone(r: Array, key: String) -> Array:
	if not cur.has(key):
		return r
	var t: Array = cur[key]
	var out: Array = []
	for i in 7:
		out.append((r[int(t[i])] as Color).lerp(r[3], float(cur.get("soft", 0.0)) if key == "tones" else 0.0))
	return out


## lift 얼굴 전체를 밝은 쪽으로 미는 값
## 달걀꼴 머리 하나의 법선(굴곡 없는 큰 면)
static func egg(cv: C, f: Dictionary, x: int, y: int) -> Vector3:
	var c := cv.at(Vector3(0, 1.0, 1.0))
	var nx := clampf((x + 0.5 - c.x) / (float(f["head_w"]) + 1.0), -1.0, 1.0)
	var ny := clampf((y + 0.5 - c.y) / 17.5, -1.0, 1.0)
	return Vector3(nx, ny * 0.5, sqrt(maxf(0.02, 1.0 - nx * nx - ny * ny * 0.25))).normalized()


static func nose(cv: C, f: Dictionary, r: Array, skin: Color) -> void:
	var k: float = f["nose"]
	var tip := cv.at(Vector3(0, 5.2, 14.2 + 0.6 * k))
	var x := roundi(tip.x)
	var y := int(tip.y)
	var big := int(k > 1.2)
	var dk := C.mul(skin, 0.72).lerp(Color(0.5, 0.17, 0.17), 0.14)
	match str(cur["nose"]):
		"soft":  # 콧날 옆 옅은 그늘 + 코끝 빛 + 코 밑 그늘
			for i in range(-4, 1):
				cv.put(x + 2, y + i, r[2])
			cv.put(x, y - 1, r[4])
			cv.put(x, y, r[4])
			for i in range(0, 3 + big):
				cv.put(x + i, y + 1, dk)
		"tip":  # 코끝 옆면 그늘 한 덩이 + 밑줄
			for i in range(-2, 1):
				cv.put(x + 2 + big, y + i, r[2])
			for i in range(0, 3 + big):
				cv.put(x + i, y + 1, dk)
		"dot":  # 코 밑 두 점
			for i in range(0, 2 + big):
				cv.put(x + 1 + i, y + 1, dk)


static func mouth(cv: C, m: Dictionary, skin: Color, fem: bool) -> void:
	var ys: Array = m["y"]
	var c := cv.at(Vector3(0, 10.2, 12.0))
	var x0 := int(round(c.x)) - ys.size() / 2
	var y := int(round(c.y))
	var line := C.mul(skin, 0.5).lerp(Color(0.4, 0.1, 0.12), 0.35)
	var lip := skin.lerp(Color(0.72, 0.26, 0.27), 0.4 if fem else 0.16)
	var gape := int(m.get("gape", 0))
	var teeth := int(m.get("teeth", 0))
	for i in ys.size():
		var inner := i > 0 and i < ys.size() - 1
		var yy := y + int(ys[i])
		cv.put(x0 + i, yy, line)
		if not inner:
			continue
		for k in range(1, gape + 1):
			cv.put(x0 + i, yy + k, Color(0.28, 0.08, 0.1))
		for k in range(1, teeth + 1):
			cv.put(x0 + i, yy + k, Color(0.93, 0.89, 0.8))
		if teeth > 0:
			cv.put(x0 + i, yy + teeth + 1, line)
		elif gape == 0 and (fem or str(cur["mouth"]) == "soft"):
			cv.put(x0 + i, yy + 1, lip)


## 필드 인형과 같은 눈: 속눈썹 한 줄 + 눈 색 두 칸 + 흰자 한 칸
static func doll_eye(cv: C, x0: int, y: int, sgn: int, near: bool, rows: int, iris: Color, lash: Color, white: Color) -> void:
	var w := 5 if near else 4
	for u in w:
		cv.put(x0 + sgn * (u + 1), y - 1, lash)
	for i in rows:
		for u in w - 1:
			var on := u < 2 if near else u >= w - 3
			cv.put(x0 + sgn * (u + 1), y + i, (C.mul(iris, 0.55) if i == 0 else iris) if on else white)
