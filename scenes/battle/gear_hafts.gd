extends RefCounted
## 자루 무기 모형(2026-12-25): 도끼·철퇴·도리깨·망치·곤봉·창 머리와 지팡이 끝. 값 이름은 gear_designs.json의 head·top.
## +y = 머리 쪽, 날은 -x(오른손 바깥). k = 머리 크기 배수. y = 머리 가운데 높이.

const Kit := preload("res://scenes/battle/gear_kit.gd")

## 도끼날: [등 쪽 윤곽(자루에 붙는 선), 날 윤곽]. 아래 → 위, x는 자루에서 바깥(+)으로 잰다(그릴 때 -x로 뒤집음)
const AXE := {
	"bit": [[0.4, -1.3, 0.4, 0, 0.4, 1.3], [4.6, -3.0, 5.3, 0, 4.8, 2.8]],
	"bearded": [[0.4, -1.0, 0.4, 0.4, 0.4, 1.6], [4.4, -5.0, 5.4, -0.6, 4.6, 2.4]],
	"crescent": [[0.6, -0.9, 1.0, 0, 0.6, 0.9], [2.2, -5.6, 5.6, -2.6, 6.0, 0, 5.6, 2.6, 2.2, 5.6]],
	"broad": [[0.4, -1.8, 0.4, 0, 0.4, 1.8], [5.0, -4.4, 5.6, 0, 5.0, 4.4]],
	"notched": [[0.4, -1.4, 0.4, -0.4, 0.4, 0.4, 0.4, 1.4], [4.4, -4.4, 5.6, -1.0, 3.6, 0.2, 5.2, 3.6]],
	"fan": [[0.4, -0.7, 0.4, 0, 0.4, 0.7], [3.4, -4.6, 5.0, 0, 4.4, 3.4]],
	"tomb": [[0.4, -2.2, 0.4, 0, 0.4, 2.2], [4.6, -3.2, 4.9, 0, 3.4, 3.8]],
	"wingbit": [[0.4, -1.2, 0.4, 0, 0.4, 1.4], [3.0, -4.2, 5.2, -0.8, 6.2, 5.0]],
}


static func _node(g: Node3D, yaw: float) -> Node3D:
	var n := Node3D.new()
	n.rotation_degrees.y = yaw
	g.add_child(n)
	return n


static func bit(r: Node3D, g: Node3D, kind: String, y: float, k: float, m: Dictionary, side := -1.0) -> void:
	var e: Array = AXE.get(kind, AXE["bit"])
	var outl: Array = e[1]
	var n := outl.size() / 2
	var a := PackedVector2Array()
	var b := PackedVector2Array()
	var inn := Kit.pts(e[0])
	for i in n:
		var t := float(i) / (n - 1) * (inn.size() - 1)
		var i0 := mini(int(t), inn.size() - 2)
		var p: Vector2 = inn[i0].lerp(inn[i0 + 1], t - i0) * k
		a.append(Vector2(p.x * side, y + p.y))
		b.append(Vector2(float(outl[i * 2]) * k * side, y + float(outl[i * 2 + 1]) * k))
	Kit.ribbon(r, g, a, b, m["blade"], 1.4, 0.0, true)


static func axe_head(r: Node3D, g: Node3D, kind: String, y: float, k: float, m: Dictionary) -> void:
	var t: Material = m["trim"]
	Kit.rod(r, g, y - 1.8 * k, y + 1.8 * k, 1.35, 1.35, t, 0.0, 6)  # 자루 구멍 쇠
	match kind:
		"double":
			bit(r, g, "crescent", y, k * 0.82, m)
			bit(r, g, "crescent", y, k * 0.82, m, 1.0)
			Kit.spike(r, g, Vector3(0, y + 1.6 * k, 0), Vector3.UP, 0.8, 2.6 * k, t)
		"double_uneven":  # 큰 날과 작은 날
			bit(r, g, "broad", y, k, m)
			bit(r, g, "fan", y, k * 0.62, m, 1.0)
		"pick_back":  # 도끼날 + 뒤 송곳
			bit(r, g, "bit", y, k, m)
			Kit.plate(r, g, Kit.pts([0.6, y + 1.2 * k, 3.4 * k, y + 0.7 * k, 5.4 * k, y - 1.6 * k, 2.8 * k, y - 0.5 * k, 0.6, y - 0.9 * k]), t, 1.4)
		"hammer_back":
			bit(r, g, "bearded", y, k, m)
			Kit.box(r, g, Vector3(3.0 * k, 2.6 * k, 2.6 * k), t, Vector3(2.0 * k, y, 0))
			Kit.box(r, g, Vector3(0.9 * k, 3.2 * k, 3.2 * k), m["trim2"], Vector3(3.6 * k, y, 0))
		"furnace":  # 가운데가 달아오른 화덕 도끼 — 틈 사이로 불빛
			bit(r, g, "broad", y, k, m)
			for i in 3:
				Kit.box(r, g, Vector3(2.4 * k, 0.6, 1.7), m["glow"], Vector3(-2.0 * k, y + (i - 1) * 1.5 * k, 0))
			Kit.box(r, g, Vector3(2.6 * k, 4.0 * k, 2.4), t, Vector3(1.4 * k, y, 0))
			Kit.rod(r, g, y + 1.8 * k, y + 4.0 * k, 0.8, 1.1, t, 1.6 * k, 6)
		"skull_bit":  # 해골이 문 날
			bit(r, g, "tomb", y, k * 1.05, m)
			Kit.skull(r, g, Vector3(0.6 * k, y + 0.4, 0), 1.9 * k, m["bone"], m["hole"])
		"spirit":  # 날이 셋으로 갈라진 깃
			for i in 3:
				Kit.plate(r, g, Kit.pts([-0.6, y + (i - 1) * 1.8 * k - 0.6, -5.8 * k + i * 0.5, y + (i - 1) * 2.8 * k + 0.4, -4.4 * k, y + (i - 1) * 2.4 * k + 1.7, -0.6, y + (i - 1) * 1.8 * k + 0.8]), m["blade"], 1.2)
			Kit.ball(r, g, 1.4 * k, m["glow"], Vector3(0.4, y, 0))
		"shield_bit":  # 넓고 둥근 방패 같은 날
			Kit.plate(r, g, Kit.pts([0.4, y - 3.6 * k, -2.4 * k, y - 4.2 * k, -5.2 * k, y - 2.6 * k, -6.0 * k, y, -5.2 * k, y + 2.6 * k, -2.4 * k, y + 4.2 * k, 0.4, y + 3.6 * k]), m["blade"], 1.5, 0.0, 0.7)
			Kit.ring(r, g, Vector3(-2.7 * k, y, 0.4), 1.7 * k, 0.8, t)
			Kit.ball(r, g, 0.9 * k, m["gem"], Vector3(-2.7 * k, y, 0), Vector3(1, 1, 1.1))
		"pick":  # 곡괭이
			Kit.plate(r, g, Kit.pts([1.2, y + 1.3, -2.5 * k, y + 1.1, -6.6 * k, y - 1.8 * k, -2.6 * k, y - 0.7, 1.2, y - 1.0]), m["blade"], 1.6)
			Kit.box(r, g, Vector3(2.6 * k, 2.2, 2.2), t, Vector3(2.2, y, 0))
		"spring_pick":  # 용수철 감긴 곡괭이
			axe_head(r, g, "pick", y, k, m)
			for i in 4:
				Kit.ring(r, g, Vector3(0, y - 3.0 - i * 1.1, 0), 1.4, 0.55, m["trim2"], Vector3(12, 0, 0))
		"cruel":  # 톱니 난 도끼
			bit(r, g, "notched", y, k, m)
			for i in 3:
				Kit.spike(r, g, Vector3(0.8, y + (i - 1) * 1.6 * k, 0), Vector3(1, 0.35, 0), 0.6, 2.6 * k, t)
		_:
			bit(r, g, kind, y, k, m)
			Kit.box(r, g, Vector3(1.4 * k, 2.2 * k, 2.0), t, Vector3(1.3 * k, y, 0))


# ---------- 둔기 ----------

static func blunt_head(r: Node3D, g: Node3D, kind: String, y: float, k: float, m: Dictionary) -> void:
	var t: Material = m["trim"]
	var b: Material = m["blade"]
	match kind:
		"flanged":  # 세운 날 여섯
			_flanges(r, g, 6, Kit.pts([0.5, y - 2.4 * k, 1.6 * k, y - 1.8 * k, 3.0 * k, y + 0.2 * k, 2.2 * k, y + 2.0 * k, 0.5, y + 2.8 * k]), b, 0.9)
			Kit.ball(r, g, 0.8 * k, t, Vector3(0, y + 2.9 * k, 0))
		"ball":
			Kit.ball(r, g, 2.5 * k, b, Vector3(0, y, 0))
			Kit.ring(r, g, Vector3(0, y, 0), 2.4 * k, 0.8, t, Vector3.ZERO)
			Kit.ball(r, g, 0.8, t, Vector3(0, y + 2.6 * k, 0))
		"crown":  # 왕관 꼴로 벌어진 머리
			Kit.rod(r, g, y - 2.0 * k, y + 1.2 * k, 1.2, 2.5 * k, b, 0.0, 8)
			for i in 6:
				var a := TAU * i / 6.0
				Kit.spike(r, g, Vector3(cos(a) * 2.1 * k, y + 1.0 * k, sin(a) * 2.1 * k), Vector3(cos(a) * 0.3, 1, sin(a) * 0.3), 0.75, 2.4 * k, t)
			Kit.gem(r, g, 1.2 * k, m["gem"], Vector3(0, y + 2.0 * k, 0))
		"star":  # 가시 공
			Kit.ball(r, g, 2.1 * k, b, Vector3(0, y, 0))
			for d: Vector3 in _dirs():
				Kit.spike(r, g, Vector3(0, y, 0) + d * 1.8 * k, d, 0.65 * k, 2.3 * k, t)
		"sunburst":  # 해: 평평한 원판 둘레에 햇살
			Kit.rod(r, _tilt(g, y), -0.8, 0.8, 2.0 * k, 2.0 * k, b, 0.0, 14)
			for i in 8:
				var a2 := TAU * i / 8.0
				Kit.plate(r, g, Kit.moved(_rot(Kit.pts([-0.9 * k, 0, 0.9 * k, 0, 0, 2.9 * k if i % 2 == 0 else 1.7 * k]), a2), Vector2(0, y) + Vector2(0, 1.8 * k).rotated(a2)), t, 1.0)
			for z: float in [-0.9, 0.9]:
				Kit.ball(r, g, 1.1 * k, m["gem"], Vector3(0, y, z), Vector3(1, 1, 0.4))
		"censer":  # 향로: 구멍 뚫린 등롱
			Kit.rod(r, g, y - 2.6 * k, y - 1.2 * k, 1.0, 2.3 * k, b, 0.0, 6)
			Kit.ball(r, g, 1.7 * k, m["glow"], Vector3(0, y + 0.1, 0))
			for i in 6:
				var a3 := TAU * i / 6.0
				Kit.box(r, g, Vector3(0.75, 3.0 * k, 0.75), b, Vector3(cos(a3) * 2.1 * k, y + 0.1, sin(a3) * 2.1 * k))
			Kit.rod(r, g, y + 1.4 * k, y + 3.6 * k, 2.5 * k, 0.5, b, 0.0, 6)
			Kit.ring(r, g, Vector3(0, y + 4.0 * k, 0), 0.7, 0.45, t)
		"skull":
			Kit.skull(r, g, Vector3(0, y + 0.6 * k, 0), 2.5 * k, m["bone"], m["hole"])
			Kit.rod(r, g, y - 2.8 * k, y - 1.6 * k, 1.0, 1.7 * k, t)
		"scourge":  # 세 갈래 채찍 끝에 가시 추
			for i in 3:
				var x := (i - 1) * 2.2 * k
				var e := Vector3(-2.2 * k + x, y + 2.8 * k - absf(i - 1.0) * 0.8 * k, (i - 1) * 0.6)
				Kit.chain(r, g, Vector3(0, y - 1.8 * k, 0), e, 4, t)
				Kit.ball(r, g, 1.0 * k, b, e)
				Kit.spike(r, g, e, Vector3(-0.4 + (i - 1) * 0.7, 1, 0), 0.5, 1.9 * k, b)
		"faelamp":  # 요정불: 덩굴이 감싼 빛 방울
			Kit.ball(r, g, 1.9 * k, m["glow"], Vector3(0, y + 0.4, 0))
			for i in 4:
				var n := _node(g, 45.0 + 90.0 * i)
				Kit.bend(r, n, [[0.4, y - 2.8 * k, 0.6], [2.2 * k, y - 0.8 * k, 0.55], [2.0 * k, y + 1.4 * k, 0.45], [0.5, y + 3.2 * k, 0.2]], b)
		"brazier":  # 불타는 화로
			Kit.rod(r, g, y - 2.0 * k, y + 0.6 * k, 1.1, 2.6 * k, b, 0.0, 8)
			Kit.ring(r, g, Vector3(0, y + 0.6 * k, 0), 2.5 * k, 0.9, t, Vector3.ZERO)
			for i in 5:
				var a4 := TAU * i / 5.0
				Kit.spike(r, g, Vector3(cos(a4) * 1.3 * k, y + 0.4 * k, sin(a4) * 1.3 * k), Vector3(cos(a4) * 0.25, 1, sin(a4) * 0.25), 0.95 * k, (3.4 if i % 2 == 0 else 2.4) * k, m["glow"])
		"block":  # 네모난 통쇠(아다만틴)
			Kit.box(r, g, Vector3(4.0 * k, 4.6 * k, 4.0 * k), b, Vector3(0, y, 0))
			for s: float in [-1.0, 1.0]:
				Kit.box(r, g, Vector3(4.6 * k, 0.8, 4.6 * k), t, Vector3(0, y + s * 1.9 * k, 0))
		"poison":  # 독주머니가 부푼 꽃봉오리
			for i in 5:
				var n2 := _node(g, 72.0 * i)
				Kit.plate(r, n2, Kit.pts([0.3, y - 2.6 * k, 2.4 * k, y - 0.8 * k, 2.2 * k, y + 1.0 * k, 3.2 * k, y + 2.8 * k, 1.2 * k, y + 1.8 * k, 0.3, y + 1.0 * k]), b, 0.9)
			Kit.ball(r, g, 1.5 * k, m["glow"], Vector3(0, y + 0.8 * k, 0))
		"dice":  # 도박꾼: 모난 주사위
			var n3 := _node(g, 45.0)
			Kit.box(r, n3, Vector3(3.7 * k, 3.7 * k, 3.7 * k), b, Vector3(0, y, 0))
			for z: float in [-1.0, 1.0]:
				for p: Vector2 in [Vector2(-1.0, 1.0), Vector2(0, 0), Vector2(1.0, -1.0)]:
					Kit.ball(r, n3, 0.5 * k, m["dark"], Vector3(p.x * k, y + p.y * k, z * 1.85 * k))
					Kit.ball(r, n3, 0.5 * k, m["dark"], Vector3(z * 1.85 * k, y + p.y * k, p.x * k))
			for s: float in [-1.0, 1.0]:
				Kit.spike(r, g, Vector3(s * 2.2 * k, y, 0), Vector3(s, 0, 0), 0.7, 1.8, t)
		"scepter":  # 지휘봉: 매 날개
			Kit.ball(r, g, 1.6 * k, b, Vector3(0, y, 0))
			Kit.pair(r, g, Kit.pts([0.4, y - 1.4 * k, 2.2 * k, y - 0.6 * k, 4.0 * k, y + 2.6 * k, 2.6 * k, y + 1.6 * k, 2.2 * k, y + 2.8 * k, 1.2 * k, y + 1.4 * k, 0.4, y + 1.4 * k]), t, 1.1)
			for d2: Vector3 in [Vector3.UP, Vector3(0, 0, 1), Vector3(0, 0, -1)]:
				Kit.spike(r, g, Vector3(0, y, 0) + d2 * 1.3 * k, d2, 0.6, 2.2 * k, t)
		_:
			blunt_head(r, g, "flanged", y, k, m)


## 도리깨: 자루 끝 고리 → 사슬 → 추. ball = 추 모양
static func flail(r: Node3D, g: Node3D, ball: String, y: float, k: float, m: Dictionary) -> void:
	Kit.ring(r, g, Vector3(0, y + 0.6, 0), 0.8, 0.6, m["trim"])
	var e := Vector3(-3.4 * k, y + 3.2 * k, 0)
	Kit.chain(r, g, Vector3(-0.2, y + 0.9, 0), e + Vector3(1.4, -1.2, 0) * k, 3, m["trim2"])
	var n := Node3D.new()
	n.position = e
	g.add_child(n)
	blunt_head(r, n, ball, 0.0, k * 0.8, m)


static func hammer_head(r: Node3D, g: Node3D, kind: String, y: float, k: float, m: Dictionary) -> void:
	var t: Material = m["trim"]
	var b: Material = m["blade"]
	match kind:
		"beak":  # 까마귀 부리 망치
			Kit.box(r, g, Vector3(3.0 * k, 2.6 * k, 2.6 * k), b, Vector3(-2.0 * k, y, 0))
			Kit.box(r, g, Vector3(1.0 * k, 3.4 * k, 3.4 * k), t, Vector3(-3.7 * k, y, 0))
			Kit.plate(r, g, Kit.pts([0.2, y + 1.4 * k, 2.8 * k, y + 1.2 * k, 5.6 * k, y - 1.8 * k, 2.6 * k, y - 0.7 * k, 0.2, y - 1.2 * k]), b, 1.6)
			Kit.spike(r, g, Vector3(0, y + 1.2 * k, 0), Vector3.UP, 0.7, 2.6 * k, t)
		"anvil":  # 모루
			Kit.plate(r, g, Kit.pts([-4.2 * k, y + 2.0 * k, 5.8 * k, y + 2.0 * k, 3.0 * k, y + 0.5 * k, 1.8 * k, y - 0.6 * k, 2.8 * k, y - 2.2 * k, -2.8 * k, y - 2.2 * k, -1.8 * k, y - 0.6 * k, -4.2 * k, y + 0.4 * k]), b, 3.6 * k, 0.0, 0.3)
			Kit.box(r, g, Vector3(8.4 * k, 0.7, 4.0 * k), t, Vector3(0, y + 2.1 * k, 0))
		"stone":  # 돌덩이를 끈으로 묶음
			Kit.plate(r, g, Kit.pts([-4.4 * k, y - 1.4 * k, -4.0 * k, y + 1.6 * k, -1.6 * k, y + 2.6 * k, 2.2 * k, y + 2.3 * k, 4.2 * k, y + 0.8 * k, 3.6 * k, y - 1.9 * k, 0.8 * k, y - 2.5 * k, -2.4 * k, y - 2.3 * k]), b, 4.2 * k, 0.0, 0.7)
			for s: float in [-1.0, 1.0]:
				Kit.box(r, g, Vector3(0.9, 5.4 * k, 4.8 * k), t, Vector3(s * 0.9 * k, y, 0), Vector3(0, 0, s * 24.0))
		"thunder":  # 번개 갈래가 뻗은 망치
			Kit.box(r, g, Vector3(6.4 * k, 3.0 * k, 3.0 * k), b, Vector3(0, y, 0))
			for s: float in [-1.0, 1.0]:
				Kit.box(r, g, Vector3(1.1 * k, 3.9 * k, 3.9 * k), t, Vector3(s * 3.2 * k, y, 0))
			Kit.plate(r, g, Kit.pts([-0.9, y + 1.4 * k, 0.4, y + 2.6 * k, -0.4, y + 2.8 * k, 1.2, y + 5.2 * k, 0.5, y + 3.4 * k, 1.3, y + 3.1 * k, 0.7, y + 1.4 * k]), m["glow"], 1.0)
		"sun":  # 앞면이 해인 망치
			Kit.box(r, g, Vector3(4.6 * k, 2.6 * k, 2.6 * k), b, Vector3(0.6 * k, y, 0))
			var n := Node3D.new()
			n.position = Vector3(-2.6 * k, y, 0)
			n.rotation_degrees.z = 90
			g.add_child(n)
			Kit.rod(r, n, -0.6, 0.8, 2.3 * k, 2.3 * k, t, 0.0, 12)
			for i in 6:
				var a := TAU * i / 6.0
				Kit.spike(r, n, Vector3(cos(a) * 1.9 * k, 0.2, sin(a) * 1.9 * k), Vector3(cos(a), 0.15, sin(a)), 0.6, 1.8 * k, t)
		"jester":  # 어릿광대: 줄무늬 북 + 방울
			for i in 4:
				Kit.box(r, g, Vector3(1.9 * k, 3.4 * k, 3.4 * k), m["cloth"] if i % 2 == 0 else b, Vector3((i - 1.5) * 1.9 * k, y, 0))
			for s: float in [-1.0, 1.0]:
				Kit.box(r, g, Vector3(0.7, 4.0 * k, 4.0 * k), t, Vector3(s * 4.0 * k, y, 0))
				Kit.ball(r, g, 0.8, m["gem"], Vector3(s * 2.8 * k, y - 2.6 * k, 0))
			Kit.ball(r, g, 0.9, m["gem"], Vector3(0, y + 2.6 * k, 0))
		"gavel":  # 판결봉: 둥근 통 + 테 셋
			var n2 := Node3D.new()
			n2.position = Vector3(0, y, 0)
			n2.rotation_degrees.z = 90
			g.add_child(n2)
			Kit.rod(r, n2, -3.8 * k, 3.8 * k, 1.9 * k, 1.9 * k, b, 0.0, 10)
			for x: float in [-3.4, 0.0, 3.4]:
				Kit.rod(r, n2, x * k - 0.6, x * k + 0.6, 2.4 * k, 2.4 * k, t, 0.0, 10)
		"coffin":  # 만가: 관 모양 머리
			Kit.plate(r, g, Kit.pts([-5.0 * k, y - 0.9 * k, -5.0 * k, y + 0.9 * k, 2.0 * k, y + 2.1 * k, 4.6 * k, y + 1.1 * k, 4.6 * k, y - 1.1 * k, 2.0 * k, y - 2.1 * k]), b, 3.4 * k, 0.0, 0.35)
			for z: float in [-1.0, 1.0]:
				Kit.box(r, g, Vector3(4.6 * k, 0.6, 0.5), t, Vector3(0, y, z * 1.8 * k))
				Kit.box(r, g, Vector3(0.6, 2.4 * k, 0.5), t, Vector3(1.4 * k, y, z * 1.8 * k))
		"wrecker":  # 넓적한 쇠메 + 쇠못
			Kit.box(r, g, Vector3(5.6 * k, 3.6 * k, 3.4 * k), b, Vector3(0, y, 0))
			for s: float in [-1.0, 1.0]:
				for yy: float in [-1.0, 1.0]:
					Kit.spike(r, g, Vector3(s * 2.7 * k, y + yy * 1.0 * k, 0), Vector3(s, 0, 0), 0.7 * k, 1.6 * k, t)
		"ram":  # 숫양 머리(뿔이 말림)
			Kit.box(r, g, Vector3(6.8 * k, 3.0 * k, 3.2 * k), b, Vector3(0, y, 0))
			for z: float in [-1.0, 1.0]:
				Kit.bend(r, g, [[0.6 * k, y + 1.6 * k, 1.0 * k], [3.0 * k, y + 2.4 * k, 0.9 * k], [4.4 * k, y + 0.6 * k, 0.75 * k], [3.4 * k, y - 1.6 * k, 0.6 * k], [1.8 * k, y - 1.2 * k, 0.4 * k]], t, z * 1.9 * k)
		"cracked":  # 금 간 틈으로 빛이 새는 머리
			for s: float in [-1.0, 1.0]:
				Kit.box(r, g, Vector3(3.2 * k, 3.6 * k, 3.4 * k), b, Vector3(s * 2.2 * k, y + s * 0.3 * k, 0), Vector3(0, 0, s * 5.0))
			Kit.box(r, g, Vector3(2.2 * k, 2.4 * k, 2.4 * k), m["glow"], Vector3(0, y, 0))
		"small":
			Kit.box(r, g, Vector3(4.4 * k, 2.2 * k, 2.2 * k), b, Vector3(-0.4 * k, y, 0))
			Kit.box(r, g, Vector3(0.9 * k, 2.8 * k, 2.8 * k), t, Vector3(-2.6 * k, y, 0))
		_:  # 기본 망치: 앞 네모 머리 + 뒤 뾰족
			Kit.box(r, g, Vector3(4.6 * k, 2.9 * k, 2.9 * k), b, Vector3(-1.4 * k, y, 0))
			Kit.box(r, g, Vector3(0.9 * k, 3.5 * k, 3.5 * k), t, Vector3(-3.7 * k, y, 0))
			Kit.plate(r, g, Kit.pts([0.6 * k, y + 1.3 * k, 4.2 * k, y, 0.6 * k, y - 1.3 * k]), b, 2.0 * k)


static func club(r: Node3D, g: Node3D, kind: String, y0: float, y1: float, k: float, m: Dictionary) -> void:
	var w: Material = m["wood"]
	Kit.rod(r, g, y0, lerpf(y0, y1, 0.5), 0.85, 1.2 * k, w, 0.0, 7)
	match kind:
		"root":  # 뿌리째 뽑은 나무
			Kit.rod(r, g, lerpf(y0, y1, 0.48), y1 - 1.0, 1.2 * k, 2.4 * k, w, 0.0, 7)
			for d: Vector3 in [Vector3(-1, 0.7, 0.2), Vector3(0.9, 0.9, -0.3), Vector3(0.1, 0.8, 1), Vector3(-0.3, 1, -0.9), Vector3(0.2, 1, 0.1)]:
				Kit.spike(r, g, Vector3(0, y1 - 2.0, 0) + d * 0.8 * k, d, 0.95 * k, 3.6 * k, w)
		"heart":  # 속살이 붉은 심재 + 새순
			Kit.rod(r, g, lerpf(y0, y1, 0.48), y1, 1.2 * k, 2.3 * k, w, 0.0, 7)
			Kit.ball(r, g, 1.9 * k, m["gem"], Vector3(0, y1, 0), Vector3(1, 0.5, 1))
			Kit.plate(r, g, Kit.pts([-1.6 * k, y1 - 3.0, -4.0 * k, y1 - 2.0, -4.4 * k, y1 + 0.4, -2.6 * k, y1 - 0.8]), m["cloth"], 0.7)
		"spiked":  # 쇠못 박은 몽둥이
			Kit.rod(r, g, lerpf(y0, y1, 0.48), y1, 1.2 * k, 2.2 * k, w, 0.0, 7)
			for i in 9:
				var a := i * 2.4
				Kit.spike(r, g, Vector3(cos(a) * 1.5 * k, lerpf(y0, y1, 0.66 + i * 0.035), sin(a) * 1.5 * k), Vector3(cos(a), 0.15, sin(a)), 0.5, 2.0 * k, m["trim"])
		"banded":  # 쇠띠 두른 대곤봉
			Kit.rod(r, g, lerpf(y0, y1, 0.48), y1, 1.2 * k, 2.5 * k, w, 0.0, 8)
			for t: float in [0.66, 0.82, 0.97]:
				var rr := lerpf(1.2, 2.5, (t - 0.48) / 0.52) * k + 0.35
				Kit.rod(r, g, lerpf(y0, y1, t) - 0.7, lerpf(y0, y1, t) + 0.7, rr, rr, m["trim"], 0.0, 8)
		"tankard":  # 술집 다리미: 부러진 탁자 다리 + 술통 테
			Kit.box(r, g, Vector3(3.4 * k, (y1 - y0) * 0.36, 3.4 * k), w, Vector3(0, lerpf(y0, y1, 0.66), 0))
			Kit.rod(r, g, lerpf(y0, y1, 0.84), y1, 2.4 * k, 1.5 * k, w, 0.0, 8)
			Kit.box(r, g, Vector3(4.0 * k, 0.8, 4.0 * k), m["trim"], Vector3(0, lerpf(y0, y1, 0.52), 0))
			Kit.box(r, g, Vector3(4.0 * k, 0.8, 4.0 * k), m["trim"], Vector3(0, lerpf(y0, y1, 0.8), 0))
		"giant":  # 거인 손가락뼈
			Kit.rod(r, g, lerpf(y0, y1, 0.3), y1 - 1.6 * k, 1.0 * k, 1.5 * k, m["bone"], 0.0, 7)
			for s: float in [-1.0, 1.0]:
				Kit.ball(r, g, 1.8 * k, m["bone"], Vector3(s * 1.3 * k, y1 - 1.0 * k, 0))
			for i in 2:
				Kit.rod(r, g, lerpf(y0, y1, 0.36 + i * 0.1), lerpf(y0, y1, 0.41 + i * 0.1), 1.7 * k, 1.7 * k, m["grip"], 0.0, 7)
		_:
			Kit.rod(r, g, lerpf(y0, y1, 0.48), y1, 1.2 * k, 2.1 * k, w, 0.0, 7)
			Kit.ball(r, g, 2.1 * k, w, Vector3(0, y1, 0), Vector3(1, 0.45, 1))
			Kit.ball(r, g, 0.9 * k, m["dark"], Vector3(-1.5 * k, lerpf(y0, y1, 0.74), 0.5))


static func _flanges(r: Node3D, g: Node3D, n: int, p: PackedVector2Array, mt: Material, th: float) -> void:
	for i in n:
		Kit.plate(r, _node(g, 360.0 * i / n), p, mt, th, 0.0, 0.3)


static func _tilt(g: Node3D, y: float) -> Node3D:
	var n := Node3D.new()
	n.position = Vector3(0, y, 0)
	n.rotation_degrees.x = 90
	g.add_child(n)
	return n


static func _rot(p: PackedVector2Array, a: float) -> PackedVector2Array:
	var out := PackedVector2Array()
	for v: Vector2 in p:
		out.append(v.rotated(a))
	return out


static func _dirs() -> Array:
	var s := 0.7071
	return [Vector3.UP, Vector3.LEFT, Vector3.RIGHT, Vector3.BACK, Vector3.FORWARD, Vector3(-s, s, 0), Vector3(s, s, 0), Vector3(-s, -s, 0), Vector3(s, -s, 0), Vector3(0, s, s), Vector3(0, -s, s)]
