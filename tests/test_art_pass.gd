extends "res://tests/test_case.gd"
## 아트 정리(2026-11-29): 도트 초상 화가(scenes/ui/pixel_portrait.gd) — 같은 모습이면 같은 그림, 종족 부위·수염·투구가 그림에 나온다.

const P := preload("res://scenes/ui/pixel_portrait.gd")


func _look(extra: Dictionary = {}) -> Dictionary:
	var lk := {"skin": "#c99a7a", "hair": "#4a3222", "tunic": "#6b2e48", "extras": [], "armor": {}, "helmet": false}
	lk.merge(extra, true)
	return lk


func _diff(a: Image, b: Image, r: Rect2i) -> int:
	var n := 0
	for y in range(r.position.y, r.end.y):
		for x in range(r.position.x, r.end.x):
			if a.get_pixel(x, y) != b.get_pixel(x, y):
				n += 1
	return n


func test_portrait_is_deterministic_and_opaque() -> void:
	var a: Image = P.paint(_look(), 3)
	var b: Image = P.paint(_look(), 3)
	assert_eq(a.get_size(), Vector2i(144, 168))
	assert_eq(a.get_data(), b.get_data(), "같은 모습·씨앗이면 같은 그림")
	assert_true(a.get_pixel(0, 0).a > 0.99, "바탕까지 칠한다(옷 색 빛)")
	# 눈 흰자(밝고 채도 낮은 점)가 눈 높이에 있다
	var white := 0
	for y in range(62, 78):
		for x in range(42, 92):
			var c := a.get_pixel(x, y)
			if c.get_luminance() > 0.68 and c.s < 0.2:
				white += 1
	assert_true(white >= 4, "눈 흰자 %d" % white)


func test_portrait_extras_show() -> void:
	var plain: Image = P.paint(_look(), 0)
	assert_true(_diff(P.paint(_look({"extras": ["beard"]}), 0), plain, Rect2i(44, 86, 56, 30)) > 600, "수염이 턱을 덮는다")
	assert_true(_diff(P.paint(_look({"extras": ["ears_pointed"]}), 0), plain, Rect2i(100, 40, 30, 46)) > 200, "뾰족 귀")
	var helm: Image = P.paint(_look({"helmet": true}), 0)
	var c := helm.get_pixel(84, 28)
	assert_true(absf(c.r - c.b) < 0.14, "투구는 쇠 색(머리카락 대신) %s" % c)


## 초상은 필드 인형과 같은 모습 데이터를 읽는다: 모자·두건·투구·흉터·망토·표정·눈·머리 모양이 하나씩 바뀌면 초상도 바뀐다
func test_portrait_follows_every_customization() -> void:
	var base: Image = P.paint(_look(), 0)
	for e: Dictionary in [
		{"head_look": {"shape": "hood", "color": "#3e4a34"}}, {"head_look": {"shape": "hat", "color": "#283c74"}}, {"head_look": {"shape": "cavalier"}},
		{"head_look": {"shape": "circlet"}}, {"head_look": {"shape": "headband"}}, {"head_look": {"shape": "mask"}}, {"head_look": {"shape": "greathelm"}},
		{"cloak_look": {"color": "#8a2e22"}}, {"face_marks": [{"x": 0.5, "y": 0.0, "rows": ["R"], "color": "#8a4038"}]},
		{"eye_style": "eye_fierce"}, {"eye_color": "#40a0ff"}, {"skin": "#6a4a3a"}, {"hair": "#d8642a"}, {"mood": "angry"}, {"mood": "smile"},
		{"body_mul": {"hip": 1.1}}, {"template": "dwarf"}, {"template": "small"}, {"armor": {"id": "x", "material": "steel", "cover": ["torso"]}},
		{"outfit": {"parts": ["tabard"], "accent": "#c9a24a"}}, {"extras": ["tusks"]}, {"extras": ["horns"]}, {"extras": ["snout"]}]:
		assert_true(_diff(P.paint(_look(e), 0), base, Rect2i(0, 0, 144, 168)) > 5, "초상에 나타나야 함: %s" % [e])


## 표정: 다치면 지친·아픈 얼굴, 쓰러지면 눈을 감는다. 모든 몬스터가 같은 화가로 그려진다
func test_portrait_moods_and_monsters() -> void:
	var c: Node = own(CreatureScript.new())
	c.hp_max = 20
	c.hp = 20
	assert_eq(P.mood_of(c), "")
	c.hp = 9
	assert_eq(P.mood_of(c), "tired")
	c.hp = 4
	assert_eq(P.mood_of(c), "pain")
	c.hp = 0
	assert_eq(P.mood_of(c), "closed")
	var blank: Image = P.Ink.new().image({}, "skin")
	for m: Dictionary in RulesDB.entries("monster"):
		if not (m.get("art", {}) as Dictionary).has("doll"):
			continue
		var n: Node = own(Node.new())
		n.set_meta("monster", m)
		n.set_meta("art", m["art"])
		var im: Image = P.paint(P.Cutout.monster_look(n), 1)
		assert_true(_diff(im, blank, Rect2i(36, 40, 72, 84)) > 5000, "몬스터 초상 %s" % m["id"])


## 먹선 초상(2026-12-24): 데이터에 있는 모든 머리·수염·눈 이름에 구운 부품이 있고, 수염은 귀까지 올라가지 않는다
func test_portrait_parts_cover_the_data() -> void:
	var App := preload("res://scripts/rules/appearance.gd")
	for e: Dictionary in App.list("eye_"):
		for st: String in ["open", "half", "wide", "squint", "side", "shut", "wince"]:
			assert_true(P.Ink.has_part("%s_%s" % [e["id"], st]), "눈 부품 %s %s" % [e["id"], st])
	for e: Dictionary in App.list("hair_"):
		if str(e["id"]) != "hair_none":
			assert_true(P.Ink.has_part(str(e["id"]) + "_front"), "머리 부품 %s" % e["id"])
	for e: Dictionary in App.list("beard_"):
		if str(e["id"]) != "beard_none":
			assert_true(P.Ink.has_part(str(e["id"]) + "_0") or P.Ink.has_part(str(e["id"]) + "_up_0"), "수염 부품 %s" % e["id"])
	for m: String in P.MOODS:
		var d: Dictionary = P.MOODS[m]
		assert_true(P.Ink.has_part("brow_%d_%d_m0" % [int(d.get("brow_in", 0)), int(d.get("brow_out", 0))]), "눈썹 %s" % m)
		assert_true(P.Ink.has_part("mouth_%s_f" % d.get("mouth", "calm")), "입 %s" % m)
	# 귀 옆 볼(귓불 높이까지)은 수염이 있어도 맨살 그대로
	for id: String in ["beard_full", "beard_braided", "beard_long", "beard_forked", "beard_sage"]:
		var a: Image = P.paint(_look({"beard": id, "hair_style": "hair_none"}), 0, "calm")
		var b: Image = P.paint(_look({"beard": "beard_none", "hair_style": "hair_none"}), 0, "calm")
		assert_eq(_diff(a, b, Rect2i(80, 60, 34, 20)), 0, "%s 귀 둘레" % id)


## 남녀는 얼굴 윤곽이 다르고(턱 쪽), 입은 바깥 윤곽에서 떨어져 있다(붙으면 튀어나와 보인다)
func test_portrait_face_shapes() -> void:
	for b: String in ["", "e", "s", "d", "o"]:
		var at := {}
		for x: String in ["m", "f"]:
			var q: RefCounted = P.Ink.new()
			q.lay("head_" + b + x)
			var chin := int(P.Ink._chin.get(b + x, 0))
			var y := 104 + chin
			var row: Array = range(P.W).filter(func(i: int) -> bool: return q.buf[y * P.W + i] > 0)
			at[x] = row.size()
			var my := 96 + roundi(chin * 0.4)
			var face: Array = range(P.W).filter(func(i: int) -> bool: return q.buf[my * P.W + i] > 0)
			var r: RefCounted = P.Ink.new()
			r.lay("mouth_calm_" + ("f" if x == "f" else ("b" if b == "o" else "m")), roundi(chin * 0.4))
			var lips: Array = range(P.W).filter(func(i: int) -> bool: return r.buf[my * P.W + i] > 0)
			assert_true(int(lips[0]) - int(face[0]) >= (2 if b == "o" else 4), "%s%s 입이 윤곽에서 떨어져 있다 %d %d" % [b, x, lips[0], face[0]])
		assert_true(int(at["m"]) >= int(at["f"]) + 4, "%s 남자 턱이 더 넓다 %d %d" % [b, at["m"], at["f"]])


## 해질녘 보정(ART_DIRECTION 1.3): 맵 art.time — 기본 dusk 1, day 0, 숫자는 그 세기. 후처리 셰이더에 보정이 있다.
func test_dusk_grade_strength() -> void:
	var MapView := preload("res://scenes/battle/map_view.gd")
	var mv: Node = MapView.new()
	mv.map = {}
	assert_eq(mv._grade_strength(), 1.0, "기본은 해질녘")
	mv.map = {"art": {"time": "day"}}
	assert_eq(mv._grade_strength(), 0.0, "맑은 낮은 끔")
	mv.map = {"art": {"time": 0.5}}
	assert_eq(mv._grade_strength(), 0.5)
	mv.free()
	var sh: Shader = load("res://scenes/battle/pixel_post.gdshader")
	assert_true(sh.code.contains("uniform float grade") and sh.code.contains("g_shadow") and sh.code.contains("g_light"), "후처리 해질녘 보정")
	var pal: Variant = JSON.parse_string(FileAccess.get_file_as_string("res://assets/pixel/dusk_palette.json"))
	assert_eq(String(pal["tint"]["light"]), "#f2c977", "보정 빛 색 = 팔레트 tint.light")
	assert_eq(String(pal["tint"]["shadow"]), "#3d3b52", "보정 그늘 색 = 팔레트 tint.shadow")


## 해질녘 그림자(ART_DIRECTION 5절 2): 낮은 해 — 물체 그림자가 길고(나무는 조금 짧게), 그림자 색은 검정이 아니라 푸른 보라.
func test_dusk_shadows() -> void:
	var K3 := preload("res://scenes/kit/kit3d.gd")
	var MapView := preload("res://scenes/battle/map_view.gd")
	assert_true(K3.CAST_LEN >= 1.0 and K3.CAST_LEN_TREE < K3.CAST_LEN, "그림자 길이 %f·나무 %f" % [K3.CAST_LEN, K3.CAST_LEN_TREE])
	assert_true(MapView.SUN_TAN < 0.9, "해가 낮다")
	var code: String = (load("res://scenes/kit/cast_shadow.gdshader") as Shader).code
	var i := code.find("uniform vec3 tint = vec3(")
	assert_true(i >= 0, "그림자 색 uniform")
	var nums := code.substr(i + 25, code.find(")", i) - i - 25).split(",")
	var t := Vector3(float(nums[0]), float(nums[1]), float(nums[2]))
	assert_true(t.z > t.x and t.z > t.y, "그림자 색은 푸른 쪽 %s" % t)


## 아이템 아이콘(BG3식 정사각형 클로즈업): 초점 — 칼은 손잡이, 도끼·창은 머리, 갑옷은 위, 결과는 정사각형.
func test_item_icon_square_closeup() -> void:
	var S := preload("res://scenes/ui/ui_style.gd")
	assert_eq(S.icon_focus("ark_sword"), "hilt")
	assert_eq(S.icon_focus("idium_spear"), "head")
	assert_eq(S.icon_focus("ark_chainmail"), "top")
	assert_eq(S.icon_focus("antidote"), "mid")
	var sword := S.icon_square(Rect2i(20, 0, 40, 240), "hilt")
	assert_eq(sword.size.x, sword.size.y, "정사각형")
	assert_true(sword.position.y > 120, "칼은 아래쪽(손잡이) %s" % sword)
	var spear := S.icon_square(Rect2i(20, 0, 40, 320), "head")
	assert_eq(spear.position.y, 0, "창은 머리(위)")
	for item: String in ["longsword", "chain_mail", "potion_of_healing"]:
		var t: Texture2D = S.item_icon(item)
		assert_true(t != null and t.get_width() == t.get_height(), "%s 아이콘 정사각형" % item)


## 주문 슬롯 표시(BG3 — 로마 숫자 + 회색 칸 안에 파란 네모 두 줄): 레벨마다 최대 슬롯 수만큼 네모, 슬롯이 없으면 숨김.
func test_spell_slot_pips() -> void:
	var Hotbar := preload("res://scenes/ui/hotbar.gd")
	var p: Control = Hotbar.SpellSlotPips.new()
	p.set_slots([[1, 3, 4], [2, 1, 3]])
	assert_true(p.visible)
	assert_eq(p.groups.size(), 2)
	var w := p.custom_minimum_size.x
	assert_true(w >= 2 * p.NUM_W + p.box_w(4) + p.box_w(3), "로마 숫자 둘 + 회색 칸 둘 폭 %f" % w)
	assert_eq(p.cols(4), 2, "4개는 2열 2줄")
	assert_eq(p.cols(3), 2, "3개는 2열(위 2·아래 1)")
	assert_eq(p.cols(1), 1)
	assert_eq(p.ROMAN[3], "III")
	p.set_slots([])
	assert_false(p.visible, "슬롯 없으면 숨김")
	p.free()
