extends RefCounted
## 재료 아이콘(loot_items.json category "material") — icon_paint.gd의 붓(rect·ellipse·poly·rod·glint)만 쓴다. 32×32.
## 재료를 더하면 여기 match에 한 줄. 없으면 자루가 그려진다.


static func _ring(P: GDScript, im: Image, cx: float, cy: float, r: float, c: Color, w := 1.6) -> void:
	for i in 14:
		var a := TAU * i / 14.0
		var b := TAU * (i + 1) / 14.0
		P.rod(im, Vector2(cx + cos(a) * r, cy + sin(a) * r), Vector2(cx + cos(b) * r, cy + sin(b) * r), w, c, true, false)


static func _pts(a: Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for i in range(0, a.size(), 2):
		out.append(Vector2(a[i], a[i + 1]))
	return out


static func _sheet(P: GDScript, im: Image, c: Color, ink: Color) -> void:
	P.poly(im, _pts([8, 5, 23, 4, 25, 12, 23, 17, 25, 26, 18, 25, 12, 28, 7, 25, 9, 17]), c)
	for y in [10, 13, 16, 19]:
		P.line(im, Vector2(11, y), Vector2(21 - (y % 3) * 2, y), ink)


## 그렸으면 true
static func paint(P: GDScript, im: Image, id: String) -> bool:
	var bone := Color("#d8ccb0")
	var gold := Color("#c09848")
	var steel := Color("#98a0a8")
	var paper := Color("#c8b48c")
	match id:
		"wolf_pelt":
			P.poly(im, _pts([10, 3, 15, 6, 20, 3, 22, 9, 28, 10, 25, 15, 25, 22, 28, 28, 21, 26, 16, 30, 11, 26, 4, 28, 7, 22, 7, 15, 4, 10, 9, 9]), Color("#6e665c"))
			P.ellipse(im, 16, 18, 4, 7, Color("#8c8272"), 0.4, false, false)
		"beast_fang":
			P.poly(im, _pts([10, 5, 19, 4, 22, 11, 20, 20, 13, 29, 14, 19, 11, 12]), bone)
			P.rect(im, 9, 4, 11, 4, Color("#7a4a40"))
		"spider_silk":
			P.ellipse(im, 16, 17, 10, 8, Color("#c4c8cc"))
			for k in 4:
				P.line(im, Vector2(8 + k * 4, 11), Vector2(11 + k * 4, 24), Color("#8a90a0"))
			P.line(im, Vector2(24, 21), Vector2(29, 28), Color("#d8dce0"))
		"venom_gland":
			P.ellipse(im, 15, 19, 8, 8, Color("#6f8a3c"), 1.0, true)
			P.rod(im, Vector2(18, 12), Vector2(23, 5), 2.0, Color("#8a4a50"))
			P.ellipse(im, 23, 25, 2, 3, Color("#a8c850"), 1.0, true)
		"wyvern_plume":
			for k in 3:
				P.poly(im, _pts([16, 28, 5 + k * 7, 12, 8 + k * 8, 3, 12 + k * 6, 13]), [Color("#4a5a50"), Color("#6a7a58"), Color("#4a5a50")][k])
		"goblin_trinket":
			P.line(im, Vector2(8, 4), Vector2(16, 14), Color("#7a5a38"), 1.6)
			P.line(im, Vector2(25, 4), Vector2(17, 14), Color("#7a5a38"), 1.6)
			P.ellipse(im, 16, 20, 7, 7, Color("#8a9a6a"))
			P.hole(im, 13, 19, 1.5, 1.8)
			P.hole(im, 19, 19, 1.5, 1.8)
			P.line(im, Vector2(13, 24), Vector2(19, 24), P.INK)
		"soldier_buckle":
			P.rect(im, 2, 12, 28, 8, Color("#6a4a34"))
			P.rect(im, 9, 8, 14, 16, gold, "f", true)
			P.rect(im, 12, 11, 8, 10, Color("#4a3428"))
			P.rect(im, 12, 15, 11, 2, gold, "f", true)
		"knight_signet":
			_ring(P, im, 16, 20, 7, steel)
			P.poly(im, _pts([11, 5, 21, 5, 21, 12, 16, 16, 11, 12]), Color("#8a3a3c"))
			P.glint(im, 13, 7)
		"torn_bounty":
			_sheet(P, im, paper, Color("#5a4030"))
			P.ellipse(im, 16, 12, 4, 4, Color("#7a4038"), 0.3)
		"pawned_ring":
			_ring(P, im, 14, 19, 7, gold)
			P.line(im, Vector2(20, 13), Vector2(24, 9), Color("#8a7048"))
			P.poly(im, _pts([20, 5, 29, 4, 29, 11, 21, 12]), paper)
		"evening_incense":
			for k in 3:
				P.rod(im, Vector2(11 + k * 5, 27), Vector2(9 + k * 7, 10), 1.0, [Color("#6a5080"), Color("#7a5a88"), Color("#6a5080")][k])
			P.ellipse(im, 16, 7, 2, 2, Color("#d88048"), 1.0, true)
			P.rect(im, 9, 22, 14, 3, Color("#a88050"))
		"prayer_tag":
			P.rect(im, 10, 7, 12, 21, Color("#9a7448"))
			P.line(im, Vector2(16, 7), Vector2(20, 1), Color("#a84038"), 1.4)
			P.line(im, Vector2(16, 12), Vector2(16, 24), Color("#4a3020"))
			P.line(im, Vector2(13, 14), Vector2(19, 17), Color("#4a3020"))
			P.line(im, Vector2(13, 20), Vector2(19, 22), Color("#4a3020"))
		"loose_pages":
			P.poly(im, _pts([13, 3, 27, 7, 23, 24, 10, 20]), Color("#b09c78"))
			P.poly(im, _pts([5, 8, 20, 6, 22, 26, 7, 28]), paper)
			for y in [12, 15, 18, 21]:
				P.line(im, Vector2(9, y), Vector2(18, y - 1), Color("#5a4a68"))
		"star_ink":
			P.rect(im, 12, 6, 8, 5, Color("#5a4838"))
			P.poly(im, _pts([9, 11, 23, 11, 26, 27, 6, 27]), Color("#38406a"), Vector3(0, 0, 1), true, true)
			P.glint(im, 13, 17)
			P.glint(im, 19, 22)
		"grave_silver":
			P.ellipse(im, 12, 21, 7, 6, Color("#7c848c"))
			P.ellipse(im, 19, 13, 8, 7, Color("#a0a8ac"), 0.4, true)
			P.line(im, Vector2(19, 9), Vector2(19, 17), Color("#566058"))
			P.line(im, Vector2(16, 12), Vector2(22, 12), Color("#566058"))
		"shroud_scrap":
			P.poly(im, _pts([5, 8, 14, 5, 26, 7, 27, 16, 23, 28, 18, 22, 14, 29, 11, 22, 6, 25]), Color("#a09c94"))
			P.line(im, Vector2(9, 11), Vector2(22, 13), Color("#6a6468"))
			P.line(im, Vector2(9, 16), Vector2(21, 18), Color("#6a6468"))
		"amber_petal":
			P.poly(im, _pts([16, 3, 24, 10, 24, 20, 16, 29, 9, 20, 9, 10]), Color("#cc8a38"), Vector3(0, 0, 1), true, true)
			P.line(im, Vector2(16, 7), Vector2(16, 25), Color("#7e4a22"))
			P.glint(im, 13, 11, true)
		"dusk_shard":
			P.bevel(im, _pts([17, 2, 23, 12, 19, 29, 11, 21, 10, 10]), Color("#54407a"))
			P.glint(im, 15, 10)
		"ember_core":
			P.ellipse(im, 16, 17, 10, 10, Color("#4a3230"))
			P.line(im, Vector2(9, 15), Vector2(16, 19), Color("#f09040"), 2.0)
			P.line(im, Vector2(16, 19), Vector2(22, 12), Color("#f0b050"), 2.0)
			P.line(im, Vector2(16, 19), Vector2(17, 26), Color("#d86030"), 2.0)
		"water_core":
			P.poly(im, _pts([16, 2, 25, 17, 23, 25, 16, 29, 9, 25, 7, 17]), Color("#5890b0"), Vector3(0, 0, 1), true, true)
			P.ellipse(im, 14, 20, 3, 4, Color("#a0cce0"), 0.5, false, false)
		"earth_core":
			P.bevel(im, _pts([8, 9, 18, 4, 27, 12, 26, 23, 16, 28, 5, 21]), Color("#80705c"))
			P.ellipse(im, 16, 17, 3, 3, Color("#d0a060"), 1.0, true, false)
		"construct_plate":
			P.bevel(im, _pts([5, 6, 25, 4, 28, 20, 18, 28, 14, 21, 6, 24]), Color("#8a7c68"))
			for p: Vector2i in [Vector2i(9, 10), Vector2i(22, 8), Vector2i(23, 18)]:
				P.ellipse(im, p.x, p.y, 1.5, 1.5, Color("#c0aa80"))
		"clear_spring":
			for k in 5:
				P.rod(im, Vector2(9, 7 + k * 4), Vector2(23, 9 + k * 4), 1.1, Color("#b4bcc4"), true)
			P.rod(im, Vector2(23, 25), Vector2(28, 28), 1.0, Color("#b4bcc4"))
		"spore_cap":
			P.rect(im, 13, 15, 6, 13, Color("#c8b898"))
			P.poly(im, _pts([3, 17, 6, 8, 16, 3, 26, 8, 29, 17, 16, 20]), Color("#7a5478"))
			for p: Vector2i in [Vector2i(10, 11), Vector2i(17, 8), Vector2i(22, 14)]:
				P.ellipse(im, p.x, p.y, 1.8, 1.4, Color("#d0b8cc"), 0.4, false, false)
		"bone_whistle":
			P.rod(im, Vector2(6, 25), Vector2(24, 8), 3.0, bone)
			P.ellipse(im, 25, 7, 3.4, 3.4, bone)
			for k in 3:
				P.hole(im, 12 + k * 4, 19 - k * 3.7, 1.0, 1.0)
		"bell_chip":
			P.bevel(im, _pts([9, 26, 11, 13, 16, 6, 20, 5, 19, 14, 25, 18, 27, 26]), Color("#7a8a62"))
			P.line(im, Vector2(9, 23), Vector2(26, 23), Color("#c0a058"))
		"noon_glass":
			P.bevel(im, _pts([6, 12, 20, 4, 27, 16, 14, 28]), Color("#e0cc88"))
			P.glint(im, 16, 13, true)
		"star_iron_crumb":
			P.bevel(im, _pts([4, 22, 9, 14, 15, 18, 13, 26, 6, 27]), Color("#5c6480"))
			P.bevel(im, _pts([14, 8, 22, 4, 28, 12, 21, 18, 15, 15]), Color("#707a98"))
			P.bevel(im, _pts([19, 22, 25, 20, 27, 26, 21, 28]), Color("#5c6480"))
			P.glint(im, 21, 9)
		"lost_hour":
			P.rect(im, 8, 3, 16, 4, Color("#8a6844"))
			P.rect(im, 8, 25, 16, 4, Color("#8a6844"))
			P.poly(im, _pts([10, 7, 22, 7, 17, 16, 22, 25, 10, 25, 15, 16]), Color("#8ca4b0"), Vector3(0, 0, 1), true, true)
			P.poly(im, _pts([11, 25, 21, 25, 16, 19]), Color("#d8b060"))
		"gaol_tally":
			P.rect(im, 5, 9, 22, 15, Color("#7a5c40"))
			for k in 4:
				P.line(im, Vector2(9 + k * 4, 12), Vector2(9 + k * 4, 21), Color("#2e2018"))
			P.line(im, Vector2(7, 20), Vector2(23, 13), Color("#2e2018"))
		"sundial_splinter":
			P.bevel(im, _pts([5, 24, 8, 8, 24, 7, 27, 20, 17, 27]), Color("#a89c84"))
			P.poly(im, _pts([13, 20, 21, 10, 19, 21]), gold)
		"vartan_scrip":
			_sheet(P, im, Color("#b8a888"), Color("#4a4048"))
			P.ellipse(im, 19, 22, 3.4, 3.4, Color("#98343a"), 1.0, true)
		_:
			return false
	return true
