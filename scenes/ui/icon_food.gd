extends RefCounted
## 음식 도트 아이콘(icon_paint.gd에서 떼어 냄 — 2026-12-12): 이름 낱말 → 틀(병·잔·그릇·빵·파이·치즈·고기·소시지·생선·알·과일·채소·버섯·자루)
## + 낱말 색(포도주 붉은·맥주 호박·우유 흰…). 틀 순서가 우선순위(파이 > 고기 …). 색은 바랜 해질녘 톤.

const P := preload("res://scenes/ui/icon_paint.gd")

## 낱말 → 틀. 앞쪽이 먼저(예: salmon_pie = 파이, fish_head = 생선)
const KINDS := [
	["rations", "sack"], ["supply_pack", "sack"], ["sunmelon_piece", "slice"], ["sunmelon_half", "slice"], ["horseradish", "root"],
	["pale_mint", "herb"], ["milk_bowl", "bowl"],
	["pitcher", "pitcher"], ["carafe", "carafe"], ["mug", "mug"], ["coffee", "cup"], ["tea", "cup"], ["milk_bowl", "bowl"], ["milk", "cup"],
	["ale", "mug"], ["beer", "mug"], ["shandy", "mug"],
	["wine", "bottle"], ["zinfandel", "bottle"], ["rum", "bottle"], ["brandy", "bottle"], ["whiskey", "bottle"], ["sherry", "bottle"],
	["liqueur", "bottle"], ["tonic", "bottle"], ["fizz", "bottle"], ["firewine", "bottle"], ["sup", "bottle"], ["scrangle", "bottle"],
	["fireswill", "bottle"], ["blush", "bottle"], ["hoard_red", "bottle"], ["elven_red", "bottle"],
	["tart", "pie"], ["pie", "pie"], ["pastry", "pie"],
	["soup", "bowl"], ["stew", "bowl"], ["broth", "bowl"], ["porridge", "bowl"], ["gruel", "bowl"], ["bouillabaisse", "bowl"], ["paella", "bowl"],
	["mash", "bowl"], ["rice", "bowl"], ["leftovers", "bowl"], ["eyestalks", "bowl"],
	["frites", "fries"], ["fries", "fries"], ["wedges", "fries"],
	["cheese", "cheese"],
	["sausage", "sausage"], ["salami", "sausage"],
	["egg", "egg"],
	["fish", "fish"], ["salmon", "fish"], ["crab", "crab"], ["shrimp", "bowl"],
	["chicken", "bird"], ["turkey", "bird"], ["cormorant", "bird"], ["bluejay", "bird"], ["hamster", "bird"], ["skewer", "skewer"],
	["ham", "meat"], ["beef", "meat"], ["pork", "meat"], ["steak", "meat"], ["mutton", "meat"], ["ribs", "meat"], ["chevon", "meat"],
	["meat", "meat"], ["pig", "meat"], ["haggis", "meat"], ["pudding", "meat"], ["dinner", "meat"],
	["bread", "bread"], ["bagel", "bagel"], ["baguette", "baguette"], ["bun", "bun"], ["roll", "bun"], ["scone", "bun"], ["biscuit", "cookie"],
	["cookie", "cookie"], ["honeycomb", "honey"],
	["mushroom", "mushroom"], ["cap", "mushroom"], ["fungus", "mushroom"],
	["grapes", "grapes"], ["raspberry", "berries"], ["goodberry", "berries"],
	["sunmelon_piece", "slice"], ["sunmelon_half", "slice"], ["melon", "melon"], ["pumpkin", "melon"], ["squash", "melon"],
	["banana", "banana"], ["carrot", "root"], ["horseradish", "root"], ["turnip", "round_veg"], ["onion", "round_veg"], ["garlic", "round_veg"],
	["potato", "potato"], ["courgette", "long_veg"], ["pepper", "long_veg"], ["cabbage", "leafy"], ["lettuce", "leafy"], ["mint", "herb"],
	["walnut", "nut"], ["apple", "fruit"], ["pear", "pear"], ["orange", "fruit"], ["lemon", "fruit"], ["kiwi", "fruit"], ["tomato", "fruit"],
	["rations", "sack"], ["supply_pack", "sack"],
]

## 낱말 → 색(틀 기본 색을 덮는다)
const COLS := [
	["red_apple", "#a83a34"], ["apple", "#9a8a3a"], ["orange", "#c87a34"], ["lemon", "#c8b04a"], ["kiwi", "#7a6a3e"], ["tomato", "#b04434"],
	["pear", "#a8a84a"], ["sweet_potato", "#a8603a"], ["potato", "#a8885a"], ["onion", "#b89a6a"], ["garlic", "#d0c8b0"], ["turnip", "#b898a8"],
	["carrot", "#c06a34"], ["horseradish", "#c8b890"], ["courgette", "#5a7a3a"], ["red_pepper", "#a83a34"], ["cabbage", "#7a9a5a"],
	["lettuce", "#8aaa5a"], ["mint", "#7aa87a"], ["pumpkin", "#c0702e"], ["squash", "#b08a3a"], ["sunmelon", "#c8a84a"], ["banana", "#d0b84a"],
	["purple_grapes", "#5e3e6e"], ["green_grapes", "#8aa04a"], ["raspberry", "#a8364a"], ["goodberry", "#6a7ab0"],
	["blue_cheese", "#c8c4a8"], ["moulded", "#a8a878"], ["cheese", "#d0b060"],
	["glowcap", "#7ab8a0"], ["bluecap", "#5a7ab0"], ["blushcap", "#c07a8a"], ["white_mushroom", "#d8ccb8"], ["mushroom", "#a8845a"],
	["red_wine", "#6e2030"], ["elven_red", "#6e2030"], ["hoard_red", "#6e2030"], ["zinfandel", "#6a2234"], ["white_wine", "#c8b870"],
	["ice_wine", "#c8c890"], ["dessert", "#b0803a"], ["blush", "#b0606a"], ["pink", "#c07a88"], ["rose", "#b06070"], ["sherry", "#9a6a34"],
	["rum", "#8a5a2e"], ["brandy", "#8a5428"], ["whiskey", "#9a6430"], ["liqueur", "#a8803a"], ["tonic", "#6a8a5a"], ["fizz", "#9a6a8a"],
	["firewine", "#a8442e"], ["wine", "#7a2834"],
	["milk", "#e8e0cc"], ["coffee", "#4a3020"], ["tea", "#9a6a34"], ["ale", "#c8903a"], ["beer", "#c8903a"], ["shandy", "#d0b060"],
	["pea", "#8a9a3a"], ["pumpkin_soup", "#c0702e"], ["tomato", "#b04434"], ["onion_soup", "#a8803a"], ["mushroom_soup", "#a08a6a"],
	["seafood", "#c08050"], ["shrimp", "#c87a5a"], ["murky", "#5a5a3a"], ["porridge", "#c8b48a"], ["gruel", "#a8a080"], ["paella", "#c8a040"],
	["rice", "#c8a040"], ["mash", "#d8c8a0"], ["broth", "#a8883a"], ["stew", "#8a5a34"],
	["raw_steak", "#a8444a"], ["suspicious", "#8a5a5a"], ["bloodless", "#c8a0a0"], ["black_pudding", "#3e2a2a"], ["haggis", "#6a4a34"],
	["salmon", "#c87a5a"], ["fish", "#8a9aa8"], ["egg", "#e0d4bc"], ["speckled", "#c8c0a0"], ["owlbear", "#c8b898"],
	["stale", "#a08a5a"], ["sourdough", "#a87a44"], ["white_bread", "#d4b47a"], ["rye", "#7a5a3a"], ["cinnamon", "#a8703a"],
]


## 낱말 맞추기: 밑줄 든 낱말은 그대로 포함, 아니면 id 조각의 머리(steak ≠ tea, bunch ≠ bun은 앞 항목이 먼저)
static func _has(id: String, kw: String) -> bool:
	if kw.contains("_"):
		return id.contains(kw)
	for seg: String in id.split("_"):
		if seg.begins_with(kw):
			return true
	return false


static func _kind(id: String) -> String:
	for k: Array in KINDS:
		if _has(id, str(k[0])):
			return str(k[1])
	return "sack"


static func _col(id: String, def: String) -> Color:
	for k: Array in COLS:
		if _has(id, str(k[0])):
			return Color(str(k[1]))
	return Color(def)


static func paint(im: Image, e: Dictionary) -> void:
	var id := str(e.get("id", ""))
	var seed := P.h(id)
	match _kind(id):
		"bottle":
			var glass: Color = [Color("#3e5a44"), Color("#5a3e34"), Color("#3e4a5a")][seed % 3]
			var liq := _col(id, "#7a2834")
			P.rect(im, 13, 3, 6, 9, glass, "v", true)
			P.poly(im, PackedVector2Array([Vector2(10, 14), Vector2(13, 10), Vector2(19, 10), Vector2(22, 14)]), glass)
			P.rect(im, 10, 14, 12, 16, glass, "v", true)
			P.rect(im, 11, 18, 10, 7, Color("#d4c49c"), "f")  # 꼬리표
			P.rect(im, 13, 20, 6, 3, liq, "f", false, false)
			P.rect(im, 13, 1, 6, 3, Color("#8a6a4a"), "h")
		"mug":
			var liq := _col(id, "#c8903a")
			P.rect(im, 7, 10, 15, 19, Color("#7a5a3a"), "v")
			for x: int in [9, 14, 19]:
				P.line(im, Vector2(x, 11), Vector2(x, 27), Color("#5a4028"))
			P.rect(im, 7, 13, 15, 2, Color("#8a8e96"), "h", true)
			P.rect(im, 7, 24, 15, 2, Color("#8a8e96"), "h", true)
			P.ellipse(im, 25, 19, 4, 6, Color("#6a4a2e"), 1.0)
			P.ellipse(im, 25, 19, 1.8, 3.5, Color(0, 0, 0, 0), 1.0, false, false)
			_clear_ellipse(im, 25, 19, 1.8, 3.5)
			P.ellipse(im, 14.5, 9, 8, 3, Color("#ece4d0") if not id.contains("coffee") else liq, 0.5)  # 거품
		"pitcher", "carafe":
			var liq := _col(id, "#c8903a")
			var glass := Color(0.62, 0.7, 0.76) if id.contains("carafe") else Color("#8a6a4a")
			P.ellipse(im, 16, 21, 9, 9, glass, 1.0, true)
			P.rect(im, 12, 5, 8, 9, glass, "v")
			if id.contains("carafe"):
				P.ellipse(im, 16, 22.5, 7.5, 6.5, liq, 1.0, true, false)
			P.poly(im, PackedVector2Array([Vector2(11, 5), Vector2(8, 3), Vector2(12, 7)]), glass)
		"cup":
			var liq := _col(id, "#9a6a34")
			P.ellipse(im, 16, 27, 10, 3, Color("#d8d0c0"), 0.5)  # 받침
			P.poly(im, PackedVector2Array([Vector2(8, 13), Vector2(24, 13), Vector2(21, 26), Vector2(11, 26)]), Color("#d8d0c0"), Vector3(-0.3, -0.2, 1))
			P.ellipse(im, 16, 13, 8, 2.5, liq, 0.4, false, false)
			P.ellipse(im, 25, 18, 3, 4, Color("#c8c0b0"), 1.0)
			_clear_ellipse(im, 25, 18, 1.4, 2.2)
		"bowl":
			var soup := _col(id, "#8a5a34")
			var bowl := Color("#7a5a3a") if seed % 2 == 0 else Color("#8a8478")
			P.poly(im, PackedVector2Array([Vector2(3, 15), Vector2(29, 15), Vector2(24, 27), Vector2(8, 27)]), bowl, Vector3(-0.2, 0.3, 1))
			P.ellipse(im, 16, 15, 13, 4.5, bowl.lightened(0.1), 0.3)
			P.ellipse(im, 16, 15.5, 11, 3.2, soup, 0.6, false, false)
			for i in 3:  # 건더기
				P.px(im, 10 + i * 5, 15 + (i % 2), soup.lightened(0.3))
			P.rect(im, 12, 27, 8, 2, bowl.darkened(0.2), "h")
			if id.contains("stew") or id.contains("soup"):
				P.rod(im, Vector2(21, 14), Vector2(27, 4), 1.0, Color("#9a8a70"))  # 숟가락
		"fries":
			P.poly(im, PackedVector2Array([Vector2(8, 14), Vector2(24, 14), Vector2(22, 29), Vector2(10, 29)]), Color("#a8443e"))
			for i in 6:
				P.rect(im, 9 + i * 2 + (i % 2), 5 + (i * 3) % 6, 2, 11, Color("#d8b050"), "v", false)
		"pie":
			var fill := _col(id, "#8a3a40") if id.contains("berry") or id.contains("treacle") else Color("#c8963a")
			if id.contains("treacle"):
				fill = Color("#a8703a")
			P.ellipse(im, 16, 20, 13, 7, Color("#c8964a"), 0.5)
			P.ellipse(im, 16, 18, 11, 5, fill, 0.6)
			for i in 3:
				P.line(im, Vector2(7 + i * 6, 14), Vector2(13 + i * 6, 22), Color("#d8b070"))
			P.rect(im, 4, 20, 24, 4, Color("#b8843e"), "h")
			if id.contains("spoiled"):
				P.ellipse(im, 12, 17, 3, 2, Color("#7a8a5a"), 0.4)
		"cheese":
			var c := _col(id, "#d0b060")
			if id.contains("wheel"):
				P.rect(im, 3, 14, 26, 10, c.darkened(0.12), "h")
				P.ellipse(im, 16, 14, 13, 5, c, 0.3)
				P.ellipse(im, 16, 24, 13, 4, c.darkened(0.25), 0.3)
			else:
				P.poly(im, PackedVector2Array([Vector2(4, 24), Vector2(28, 24), Vector2(28, 14), Vector2(10, 9)]), c, Vector3(-0.2, -0.3, 1))
				P.poly(im, PackedVector2Array([Vector2(4, 24), Vector2(28, 24), Vector2(28, 28), Vector2(4, 28)]), c.darkened(0.2))
			for p: Vector2i in [Vector2i(12, 17), Vector2i(20, 19), Vector2i(17, 14)]:
				P.px(im, p.x, p.y, c.darkened(0.45))
			if id.contains("blue") or id.contains("mould"):
				for p: Vector2i in [Vector2i(14, 19), Vector2i(22, 16), Vector2i(9, 21)]:
					P.px(im, p.x, p.y, Color("#4a6a7a"))
		"sausage":
			var c := _col(id, "#8a3e30")
			var links := 3 if id.contains("links") or id.contains("rope") else 1
			if links == 1:
				P.rod(im, Vector2(6, 24), Vector2(26, 8), 4.0, c, true)
				P.ellipse(im, 26, 8, 2.5, 2.5, c.lightened(0.25), 0.5)
			else:
				for i in 3:
					P.rod(im, Vector2(4 + i * 9, 26 - i * 4), Vector2(11 + i * 9, 20 - i * 4), 3.0, c, true)
		"egg":
			var c := _col(id, "#e0d4bc")
			var big := id.contains("owlbear")
			P.ellipse(im, 16, 18, 8.5 if big else 6.5, 11 if big else 8.5, c, 1.0, true)
			if id.contains("speckled") or big:
				for p: Vector2i in [Vector2i(13, 14), Vector2i(18, 18), Vector2i(15, 22), Vector2i(19, 13)]:
					P.px(im, p.x, p.y, c.darkened(0.4))
		"fish":
			var c := _col(id, "#8a9aa8")
			var head := not id.contains("headless") and not id.contains("fillet")
			if id.contains("fillet"):
				P.poly(im, PackedVector2Array([Vector2(4, 20), Vector2(14, 13), Vector2(28, 15), Vector2(24, 23), Vector2(8, 24)]), Color("#d8906a"))
				for i in 3:
					P.line(im, Vector2(10 + i * 5, 16), Vector2(13 + i * 5, 23), Color("#e8b89a"))
			elif id.contains("fish_head"):
				P.ellipse(im, 15, 17, 9, 8, c, 1.0, true)
				P.px(im, 11, 14, Color("#1a1418"))
				P.poly(im, PackedVector2Array([Vector2(22, 12), Vector2(28, 17), Vector2(22, 22)]), Color("#b86a6a"))
			else:
				P.ellipse(im, 15, 17, 11, 5.5, c, 1.0, true)
				P.poly(im, PackedVector2Array([Vector2(24, 17), Vector2(30, 11), Vector2(30, 23)]), c.darkened(0.15))
				P.poly(im, PackedVector2Array([Vector2(11, 12), Vector2(17, 9), Vector2(19, 12)]), c.darkened(0.2))
				if head:
					P.px(im, 8, 16, Color("#1a1418"))
					P.line(im, Vector2(10, 14), Vector2(10, 20), c.darkened(0.35))
		"crab":
			var c := Color("#b8543e")
			P.ellipse(im, 16, 20, 9, 6, c, 1.0, true)
			for s: float in [-1.0, 1.0]:
				P.ellipse(im, 16 + s * 10, 11, 4, 3.5, c, 1.0, true)
				P.line(im, Vector2(16 + s * 6, 17), Vector2(16 + s * 9, 13), c.darkened(0.3), 2.0)
				for i in 3:
					P.line(im, Vector2(16 + s * 7, 21 + i * 2), Vector2(16 + s * 13, 24 + i * 2), c.darkened(0.3))
		"bird":
			var c := Color("#b8743a") if not id.contains("raw") else Color("#d8b0a0")
			P.ellipse(im, 15, 19, 11, 8, c, 1.0, true)
			for s: float in [-1.0, 1.0]:
				P.rod(im, Vector2(15 + s * 6, 21), Vector2(15 + s * 11, 27), 2.5, c.darkened(0.1))
				P.ellipse(im, 15 + s * 12, 28, 2, 2, Color("#e8dcc4"), 1.0)
			P.ellipse(im, 6, 27, 4, 1.5, Color("#5a7a3a"), 0.4)
		"skewer":
			P.line(im, Vector2(3, 29), Vector2(29, 3), Color("#a08a5a"))
			for i in 3:
				P.ellipse(im, 10 + i * 6, 22 - i * 6, 3.5, 3.5, Color("#8a5a3a"), 1.0, true)
		"meat":
			var c := _col(id, "#9a5a3e")
			if id.contains("raw"):
				c = Color("#a8444a")
			if id.contains("head"):
				P.ellipse(im, 16, 17, 11, 10, Color("#d8a0a0"), 1.0, true)
				P.ellipse(im, 16, 21, 5, 3.5, Color("#c08080"), 1.0)
				P.px(im, 14, 21, Color("#5a3030"))
				P.px(im, 18, 21, Color("#5a3030"))
				P.px(im, 11, 14, Color("#1a1418"))
				P.px(im, 21, 14, Color("#1a1418"))
			elif id.contains("leg") or id.contains("joint") or id.contains("mutton") or id.contains("shoulder"):
				P.ellipse(im, 13, 19, 10, 8, c, 1.0, true)
				P.rod(im, Vector2(20, 14), Vector2(28, 5), 2.0, Color("#e8dcc4"))
				P.ellipse(im, 28.5, 4.5, 2.5, 2.5, Color("#e8dcc4"), 1.0)
			elif id.contains("ribs"):
				P.rect(im, 4, 12, 24, 12, c, "h")
				for i in 4:
					P.rod(im, Vector2(7 + i * 6, 10), Vector2(7 + i * 6, 26), 1.0, Color("#e8dcc4"))
			else:  # 덩어리 고기(햄·로스트·스테이크)
				P.ellipse(im, 16, 18, 12, 9, c, 1.0, true)
				P.ellipse(im, 13, 16, 6, 4, c.lightened(0.18), 0.5)
				P.line(im, Vector2(6, 20), Vector2(26, 20), c.lightened(0.35))
		"bread", "baguette", "bagel", "bun", "cookie", "honey":
			var c := _col(id, "#c08a44")
			match _kind(id):
				"baguette":
					P.rod(im, Vector2(5, 26), Vector2(27, 6), 4.0, c, true)
					for i in 4:
						P.line(im, Vector2(9 + i * 5, 19 - i * 4), Vector2(12 + i * 5, 23 - i * 4), c.lightened(0.3))
				"bagel":
					P.ellipse(im, 16, 17, 11, 9, c, 1.0, true)
					_clear_ellipse(im, 16, 17, 3.5, 3)
					for p: Vector2i in [Vector2i(10, 12), Vector2i(21, 13), Vector2i(12, 22), Vector2i(22, 21)]:
						P.px(im, p.x, p.y, Color("#e8dcc4"))
				"bun":
					P.ellipse(im, 16, 19, 11, 8, c, 1.0, true)
					if id.contains("cinnamon"):
						P.ellipse(im, 16, 18, 6, 4, c.darkened(0.25), 0.5)
						P.ellipse(im, 16, 18, 3, 2, c.lightened(0.2), 0.5)
					elif id.contains("sunflower"):
						for i in 5:
							P.px(im, 11 + i * 2, 14 + (i % 2), Color("#3e3426"))
				"cookie":
					for p: Vector2 in [Vector2(11, 20), Vector2(20, 16), Vector2(18, 25)]:
						P.ellipse(im, p.x, p.y, 7, 5, c, 0.6, true)
						P.px(im, int(p.x) - 1, int(p.y) - 1, Color("#4a3020"))
				"honey":
					for y in 3:
						for x in 3:
							var hx := 8 + x * 7 + (y % 2) * 3
							P.ellipse(im, hx, 10 + y * 6, 3.6, 3.2, Color("#c8963a"), 0.6, true)
							P.px(im, hx, 10 + y * 6, Color("#a8702e"))
				_:
					P.ellipse(im, 16, 19, 13, 9, c, 1.0, true)
					for i in 3:
						P.line(im, Vector2(9 + i * 6, 14), Vector2(12 + i * 6, 20), c.lightened(0.3))
		"mushroom":
			var c := _col(id, "#a8845a")
			P.rect(im, 13, 15, 6, 13, Color("#d8ccb4"), "v")
			P.ellipse(im, 16, 14, 11, 7, c, 1.0, true)
			P.rect(im, 5, 14, 22, 2, c.darkened(0.3), "h")
			if id.contains("glow"):
				for p: Vector2i in [Vector2i(12, 10), Vector2i(18, 9), Vector2i(21, 12)]:
					P.px(im, p.x, p.y, Color("#d8f0d0"))
		"grapes", "berries":
			var c := _col(id, "#5e3e6e")
			var n := 9 if _kind(id) == "grapes" else 6
			for i in n:
				var row := int(i / 3)
				P.ellipse(im, 10 + (i % 3) * 6 + row * 2, 12 + row * 5, 3.5, 3.5, c, 1.0, true)
			P.line(im, Vector2(16, 9), Vector2(18, 3), Color("#6a5a3a"), 2.0)
			P.ellipse(im, 22, 5, 4, 2.5, Color("#5a7a3a"), 0.5)
		"melon", "slice":
			var c := _col(id, "#c8a84a")
			if _kind(id) == "slice":
				P.poly(im, PackedVector2Array([Vector2(3, 12), Vector2(29, 12), Vector2(16, 28)]), Color("#e0b870"))
				P.rect(im, 3, 10, 26, 3, Color("#6a8a3a"), "h")
				for i in 3:
					P.px(im, 10 + i * 6, 16, Color("#3e3426"))
			else:
				P.ellipse(im, 16, 18, 13, 11, c, 1.0, true)
				for x: int in [9, 16, 23]:
					P.line(im, Vector2(x, 8), Vector2(x, 28), c.darkened(0.25))
				P.rect(im, 15, 4, 3, 5, Color("#6a5a3a"), "v")
		"banana":
			var c := _col(id, "#d0b84a")
			for i in 3:
				var o := float(i) * 3.0
				P.rod(im, Vector2(6, 10 + o), Vector2(16, 24 + o * 0.5), 2.5, c, true)
				P.rod(im, Vector2(16, 24 + o * 0.5), Vector2(27, 16 + o), 2.5, c, true)
			P.rect(im, 4, 7, 4, 4, Color("#6a5a3a"), "f")
		"root":
			var c := _col(id, "#c06a34")
			P.poly(im, PackedVector2Array([Vector2(8, 6), Vector2(16, 8), Vector2(25, 28)]), c, Vector3(-0.3, -0.2, 1))
			for i in 3:
				P.line(im, Vector2(9 + i * 2, 7), Vector2(5 + i * 4, 1), Color("#5a8a3a"), 2.0)
		"round_veg", "potato", "nut":
			var c := _col(id, "#b89a6a")
			var k := _kind(id)
			P.ellipse(im, 16, 19, 10 if k != "nut" else 8, 9 if k == "round_veg" else 7, c, 1.0, true)
			if k == "round_veg":
				P.poly(im, PackedVector2Array([Vector2(14, 11), Vector2(16, 3), Vector2(18, 11)]), Color("#7a9a5a") if not id.contains("garlic") else c)
			elif k == "potato":
				for p: Vector2i in [Vector2i(12, 17), Vector2i(19, 21), Vector2i(16, 15)]:
					P.px(im, p.x, p.y, c.darkened(0.4))
			else:
				P.line(im, Vector2(16, 12), Vector2(16, 26), c.darkened(0.4))
		"long_veg":
			var c := _col(id, "#5a7a3a")
			P.rod(im, Vector2(6, 25), Vector2(24, 9), 4.5, c, true)
			P.rect(im, 24, 4, 3, 6, Color("#6a7a3a"), "v")
		"leafy", "herb":
			var c := _col(id, "#7a9a5a")
			for i in 5:
				var a := float(i) / 5.0 * TAU
				P.ellipse(im, 16 + cos(a) * 5.0, 18 + sin(a) * 4.0, 7, 6, c.darkened(0.1 * (i % 2)), 1.0, true)
			P.ellipse(im, 16, 18, 6, 5, c.lightened(0.15), 1.0, true)
		"fruit", "pear":
			var c := _col(id, "#a83a34")
			if _kind(id) == "pear":
				P.ellipse(im, 16, 22, 9, 8, c, 1.0, true)
				P.ellipse(im, 16, 13, 5.5, 6, c, 1.0, true)
			else:
				P.ellipse(im, 16, 19, 10, 9.5, c, 1.0, true)
			P.line(im, Vector2(16, 10), Vector2(17, 5), Color("#5a4028"), 1.0)
			if not id.contains("orange") and not id.contains("lemon") and not id.contains("tomato"):
				P.ellipse(im, 21, 6, 3.5, 2, Color("#5a8a3a"), 0.4)
			if id.contains("half_eaten"):
				_clear_ellipse(im, 25, 19, 5, 6)
		_:
			sack(im, Color("#7a6248") if not id.contains("heavy") else Color("#6a5238"))


static func _clear_ellipse(im: Image, cx: float, cy: float, rx: float, ry: float) -> void:
	for y in P.N:
		for x in P.N:
			var u := (x + 0.5 - cx) / rx
			var v := (y + 0.5 - cy) / ry
			if u * u + v * v <= 1.0:
				im.set_pixel(x, y, Color(0, 0, 0, 0))


## 자루(보급품·이름 없는 것): 묶은 주둥이 + 끈
static func sack(im: Image, c: Color) -> void:
	P.ellipse(im, 16, 21, 12.5, 8.5, c, 0.75, true)
	P.poly(im, PackedVector2Array([Vector2(12, 14), Vector2(20, 14), Vector2(25, 5), Vector2(21, 7), Vector2(18, 4), Vector2(15, 7), Vector2(11, 4), Vector2(7, 6)]), c.darkened(0.05))
	P.rect(im, 11, 12, 10, 2, Color("#4a3624"), "h")
	P.line(im, Vector2(20, 13), Vector2(24, 18), Color("#4a3624"))
	for x: int in [10, 16, 22]:  # 자루 주름
		P.line(im, Vector2(x, 17), Vector2(x + 1, 26), c.darkened(0.3))
