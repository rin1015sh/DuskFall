extends RefCounted
## 원거리 무기 도트 아이콘(2026-12-12 2차 — icon_weapon.gd에서 떼어 냄): 활·석궁(가벼운·손·무거운)·무릿매·채찍·다트·바람총·머스킷·권총.
## 같은 대각선 축(Wp.axis·W — 손잡이 왼쪽 아래 → 끝 오른쪽 위)과 같은 부품 함수를 쓴다. 권총만 옆모습.

const P := preload("res://scenes/ui/icon_paint.gd")
const Wp := preload("res://scenes/ui/icon_weapon.gd")


static func dart(im: Image, look: Dictionary) -> void:
	Wp.axis(0.8)
	Wp.shaft(im, 3.0, 18.0, 0.9, Wp.WOOD.lightened(0.1))
	Wp.blade(im, 17.5, Wp._len - 0.5, Wp.blade_prof("", 1.3), Wp._straight(), Wp._metal(look))
	var fl := Color("#c0ac88")
	for sg: float in [-1.0, 1.0]:
		P.poly(im, Wp.wp([Vector2(1, 0), Vector2(7, 0), Vector2(3, sg * 3.2), Vector2(0, sg * 3.0)]), fl if sg < 0 else fl.darkened(0.25))
	P.bevel(im, Wp.wp([Vector2(15.5, -1.4), Vector2(17.5, -1.4), Vector2(17.5, 1.4), Vector2(15.5, 1.4)]), Wp.IRON, 1.0)


static func blowgun(im: Image, look: Dictionary) -> void:
	Wp.axis(1.0)
	var c := Color("#8a7a4a")
	P.rod(im, Wp.W(1.0, 0), Wp.W(Wp._len - 1.0, 0), 1.5, c)
	var s := 6.0
	while s < Wp._len - 2.0:  # 대나무 마디
		P.line(im, Wp.W(s, -1.2), Wp.W(s, 1.2), c.darkened(0.35))
		s += 6.5
	P.bevel(im, Wp.wp([Vector2(0.5, -1.7), Vector2(2.5, -1.7), Vector2(2.5, 1.7), Vector2(0.5, 1.7)]), Color("#6a4a2e"), 1.0)  # 입대
	# 옆 작은 침(깃 + 바늘)
	P.line(im, Wp.W(9, 5.0), Wp.W(20, 5.0), Color("#a6aeb8"))
	P.poly(im, Wp.wp([Vector2(7, 4), Vector2(10, 5), Vector2(7, 6.2)]), Color("#c0ac88"))


static func bow(im: Image, look: Dictionary, f: Dictionary) -> void:
	var length := float(look.get("length", 40))
	var lng := length >= 58
	Wp.axis(1.0 if lng else 0.88)
	var c := Wp._wood(look)
	var depth := 6.5 if lng else 8.0
	var pts: Array = []
	for i in 15:  # 활대: 축(시위) 위쪽으로 휜 호, 짧은 활은 끝이 되휜다
		var fr := i / 14.0
		var t := -depth * sin(fr * PI)
		if not lng or f.get("tips", "") == "recurve":
			t += 2.2 * pow(absf(fr - 0.5) * 2.0, 6.0)
		pts.append(Wp.W(0.8 + fr * (Wp._len - 1.6), t))
	var limb := {}
	for i in 14:
		var fr := (i + 0.5) / 14.0
		var r := lerpf(1.35, 0.75, absf(fr - 0.5) * 2.0)
		if P.look != "":
			limb.merge(P.rod_cells(pts[i], pts[i + 1], r))  # 한 덩어리로 칠한다(마디마다 그늘지지 않게)
		else:
			P.rod(im, pts[i], pts[i + 1], r, c)
	P._fill(im, limb, c)
	P.line(im, pts[0], pts[14], Color("#d8d0bc", 0.95))  # 시위
	var gc: Vector2 = pts[7]
	P.rod(im, pts[6], pts[8], 1.6, Wp.GRIP)  # 손잡이
	match str(f.get("tips", "")):
		"horned", "blade", "wing":
			var tk := str(f["tips"])
			for e: int in [0, 14]:
				var q: Vector2 = pts[e]
				var out: Vector2 = (q - gc).normalized()
				var col := Wp.BONE.darkened(0.1) if tk == "horned" else (Wp._metal(look) if tk == "blade" else Wp._acc(look))
				P.ridge(im, PackedVector2Array([q + Vector2(-out.y, out.x) * 1.2, q + out * 4.0 - Wp.NN * 1.5, q - Vector2(-out.y, out.x) * 1.2]), q, q + out * 4.0, col)
	if f.get("riser", "") == "gem":
		P.ellipse(im, gc.x, gc.y, 1.6, 1.6, Wp._acc(look), 1.0, true)
		P.glint(im, int(gc.x - 0.5), int(gc.y - 0.5))
	if f.has("adorn"):
		Wp.adorn(im, str(f["adorn"]), Wp._len * 0.5, 2.0, look)


## 석궁(위에서 본 모습): 개머리 축 + 가로 활(활대) + V자 시위 + 화살(볼트). 손 석궁 = 작고 권총 손잡이, 무거운 석궁 = 쇠 활·감개
static func crossbow(im: Image, look: Dictionary, f: Dictionary) -> void:
	var length := float(look.get("length", 40))
	var hand := length <= 26
	var heavy := length >= 58
	Wp.axis(0.84 if hand else 1.0)
	var c := Wp._wood(look)
	var ps := Wp._len - (6.5 if not hand else 5.5)  # 활대 자리
	var span := 10.5 if heavy else (9.5 if not hand else 7.5)
	var prod := Color("#a6aeb8") if heavy else c.lightened(0.12)
	var tips: Array = []
	var ns := ps - (9.0 if not hand else 6.5)
	var nut := Wp.W(ns, 0)
	# 시위(활대 뒤로 V) — 개머리 밑에 깔린다
	for sg: float in [-1.0, 1.0]:
		tips.append(Wp.W(ps - 3.0, sg * span))
	# 개머리(뒤가 굵고 넓다) + 위 홈
	P.bevel(im, Wp.wp([Vector2(0.5, -3.2), Vector2(8, -2.2), Vector2(ps + 3.0, -1.4), Vector2(ps + 3.0, 1.4), Vector2(8, 2.2), Vector2(0.5, 3.2)]), c, 1.3, false, false)
	P.line(im, Wp.W(5, 0), Wp.W(ps + 2.5, 0), c.darkened(0.45))
	if hand:  # 권총 손잡이
		P.rod(im, Wp.W(5, 2.0), Wp.W(2.0, 7.5), 1.7, Wp.GRIP)
	# 활대: 앞이 볼록한 두꺼운 호(판 — 위·왼쪽 변이 밝다)
	var fr: Array = []
	var bk: Array = []
	for i in 13:
		var tt := lerpf(-1.0, 1.0, i / 12.0)
		var th := lerpf(1.7, 0.9, absf(tt))
		var sb := ps - 3.0 * tt * tt
		fr.append(Vector2(sb + th, span * tt))
		bk.push_front(Vector2(sb - th, span * tt))
	P.bevel(im, Wp.wp(fr + bk), prod, 1.1, true)
	for q: Vector2 in tips:
		P.line(im, q, nut, Color("#e0d8c4"))
	P.bevel(im, Wp.wp([Vector2(ps - 1.5, -1.9), Vector2(ps + 1.5, -1.9), Vector2(ps + 1.5, 1.9), Vector2(ps - 1.5, 1.9)]), Wp._trim(look), 1.0)
	# 볼트(깃 + 촉)
	P.line(im, nut, Wp.W(ps + 3.0, 0), Color("#a08050"))
	P.poly(im, Wp.wp([Vector2(ns, -1.6), Vector2(ns + 2.5, 0), Vector2(ns, 1.6)]), Color("#c8b48a"))
	P.ridge(im, Wp.wp([Vector2(ps + 2.5, -1.3), Vector2(ps + 2.5, 1.3), Vector2(ps + 5.5, 0)]), Wp.W(ps + 2.5, 0), Wp.W(ps + 5.5, 0), Color("#b8c0c8"))
	P.line(im, Wp.W(10, 2.4), Wp.W(8, 4.8), Wp.IRON, 1.0)  # 방아쇠
	if heavy:  # 감개(뒤)·등자(앞)
		P.rod(im, Wp.W(2.0, -5.0), Wp.W(2.0, 5.0), 1.0, Wp.IRON, true)
		for sg: float in [-1.0, 1.0]:
			P.ellipse(im, Wp.W(2.0, sg * 5.5).x, Wp.W(2.0, sg * 5.5).y, 1.2, 1.2, Wp.IRON.lightened(0.1), 1.0, true)
	if f.get("prongs", "") == "blades":
		for q: Vector2 in tips:
			P.ridge(im, PackedVector2Array([q - Wp.U * 1.4, q + Wp.U * 4.0, q + Wp.U * 0.5 + Wp.NN * 1.2]), q, q + Wp.U * 4.0, Wp._metal(look))
	if f.get("riser", "") == "gem" or int(f.get("rank", 0)) >= 3:
		var g := Wp.W(ps - 4.5, 0)
		P.ellipse(im, g.x, g.y, 1.5, 1.5, Wp._acc(look), 1.0, true)
		P.glint(im, int(g.x - 0.5), int(g.y - 0.5))
	if f.has("adorn"):
		Wp.adorn(im, str(f["adorn"]), 6.0, 2.6, look)


## 무릿매: 손가락 고리 → 두 줄 → 가죽 주머니 + 돌
static func sling(im: Image, _look: Dictionary) -> void:
	var cord := Color("#a08660")
	var leather := Color("#6e4a2e")
	P.ellipse(im, 7, 6, 2.6, 2.6, cord, 1.0)
	P.hole(im, 7, 6, 1.2, 1.2)
	for k: float in [-1.0, 1.0]:
		var prev := Vector2(8.5, 8)
		for i in range(1, 9):
			var tt := i / 8.0
			var q := Vector2(8.5, 8).lerp(Vector2(19 + k * 3.5, 19 - k * 3.5), tt) + Vector2(-k, k) * sin(tt * PI) * 1.8
			P.line(im, prev, q, cord.darkened(0.15 if k > 0 else 0.0))
			prev = q
	P.ellipse(im, 21, 21, 6.0, 4.6, leather, 0.9)
	P.ellipse(im, 21, 20, 3.4, 3.4, Color("#8c8a86"), 1.0, true)
	P.glint(im, 20, 18)
	P.line(im, Vector2(25, 25), Vector2(28, 29), cord)  # 늘어진 끈 끝


## 채찍: 손잡이(대각선 아래) + 둥글게 감긴 가죽 끈
static func whip(im: Image, _look: Dictionary) -> void:
	Wp.axis(1.0)
	var lash := Color("#6e4a2e")
	var ctr := Vector2(19, 12)
	var prev := Wp.W(12.0, 0)
	for i in 46:
		var a := PI * 0.75 + i * 0.25
		var rr := 9.0 - i * 0.12
		var q := ctr + Vector2(cos(a) * rr, sin(a) * rr * 0.75)
		P.rod(im, prev, q, lerpf(1.3, 0.55, i / 45.0), lash)
		prev = q
	P.line(im, prev, prev + Vector2(2, -1), Color("#c0ac88"))  # 끝 술
	Wp.grip(im, 1.5, 11.0, 1.4, Color("#3e2a1e"))
	P.bevel(im, Wp.wp([Vector2(10.5, -1.6), Vector2(12.5, -1.6), Vector2(12.5, 1.6), Vector2(10.5, 1.6)]), Wp.IRON, 1.0)
	Wp.pommel(im, 1.2, "", {"color": "#7c766e"})


## 머스킷: 대각선 — 나무 개머리 + 긴 쇠 총열 + 격발 장치
static func musket(im: Image, look: Dictionary) -> void:
	Wp.axis(1.0)
	var m := Wp._metal(look)
	P.poly(im, Wp.wp([Vector2(0.5, -1.5), Vector2(11, -1.2), Vector2(Wp._len - 6, -0.6), Vector2(Wp._len - 6, 1.8), Vector2(11, 2.2), Vector2(6, 4.2), Vector2(0.5, 4.4)]), Wp.WOOD, P.FACE)
	P.line(im, Wp.W(1, -1.1), Wp.W(Wp._len - 7, -0.3), P.ramp(Wp.WOOD)[3])
	P.rod(im, Wp.W(9, -0.6), Wp.W(Wp._len - 0.3, -0.6), 0.95, m, true)
	for s: float in [16.0, 24.0, Wp._len - 6.5]:
		P.line(im, Wp.W(s, -1.6), Wp.W(s, 1.8), Wp.IRON.lightened(0.1))
	P.bevel(im, Wp.wp([Vector2(9.5, -2.6), Vector2(13.5, -2.6), Vector2(13.5, -0.8), Vector2(9.5, -0.8)]), Wp.IRON, 1.0)  # 격발판
	P.line(im, Wp.W(10.5, -2.6), Wp.W(9.0, -4.2), Wp.IRON.darkened(0.2))  # 공이
	P.ellipse(im, Wp.W(10.5, 3.2).x, Wp.W(10.5, 3.2).y, 1.4, 1.4, Wp.IRON, 1.0, true)  # 방아쇠울
	P.hole(im, Wp.W(10.5, 3.2).x, Wp.W(10.5, 3.2).y, 0.6, 0.6)


## 권총: 옆모습(총구 오른쪽) — 쇠 총열 + 나무 몸통 + 아래로 휜 손잡이
static func pistol(im: Image, look: Dictionary) -> void:
	var m := Wp._metal(look)
	P.rect(im, 10, 9, 19, 3, m, "h", true)
	P.poly(im, PackedVector2Array([Vector2(8, 11), Vector2(24, 11), Vector2(24, 14), Vector2(13, 14)]), Wp.WOOD)
	for i in 8:  # 손잡이
		var tt := i / 7.0
		P.ellipse(im, lerpf(11.5, 6.0, tt), lerpf(14.0, 25.0, tt), 2.6, 2.0, Wp.WOOD.darkened(0.05 * (i % 2)), 1.0, false, false)
	P.ellipse(im, 6, 26, 2.8, 2.2, Wp.IRON, 1.0, true)  # 손잡이 끝 쇠
	P.bevel(im, PackedVector2Array([Vector2(10, 8), Vector2(14, 8), Vector2(14, 11), Vector2(10, 11)]), Wp.IRON, 1.0)
	P.line(im, Vector2(11, 8), Vector2(9, 5), Wp.IRON.darkened(0.15))  # 공이
	P.ellipse(im, 15, 16, 2.0, 1.8, Wp.IRON, 1.0, true)
	P.hole(im, 15, 16, 0.9, 0.8)
	P.line(im, Vector2(11, 10), Vector2(28, 10), P.ramp(m)[4])
	P.rect(im, 27, 9, 2, 3, Wp.IRON, "h", true)
