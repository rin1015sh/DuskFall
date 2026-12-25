extends RefCounted
## 장비 디자인(2026-12-25 — 표현 데이터, 규칙과 무관): 아이템마다 손으로 정한 모양·재질·색 한 줄(data/rules/gear_designs.json).
## 인형(scenes/battle/gear_*.gd)과 아이콘(그 모형을 찍은 사진 — tools/icon_bake)이 같이 읽는다. 디자인 원칙은 docs/art/GEAR_DESIGN.md.
##   parts  부품 이름·크기(무기 blade·guard·pommel·head·top·limb… / 갑옷 cut·shoulder·collar… )
##   colors 색 이름(팔레트 pal_<이름>) 또는 #hex — blade·c2·trim·trim2·grip·gem·glow·cloth…
## 줄이 없는 아이템(새로 더한 것)은 바탕 디자인 위에 이름 주제(gear_form.theme_of)·등급으로 자동으로 고른다(auto).

const GearForm := preload("res://scripts/rules/gear_form.gd")

## 자동 디자인: 주제 → 색(날·둘째 색·쇠붙이·손잡이·보석)
const THEME_LOOK := {
	"fire": ["black", "ember", "copper", "dark", "ember"], "frost": ["frost", "white", "silver", "navy", "ice"],
	"shadow": ["ink", "dusk", "black", "black", "violet"], "radiant": ["bright", "cream", "brass", "pale", "amber"],
	"storm": ["blued", "white", "silver", "navy", "spark"], "nature": ["verdigris", "green", "bronze", "moss", "green"],
	"death": ["dull", "ghost", "iron", "grey", "ghost"], "blood": ["garnet", "rose", "black", "blackred", "ruby"],
	"water": ["verdigris", "white", "bronze", "teal", "aqua"], "arcane": ["blued", "violet", "silver", "plum", "violet"],
	"earth": ["stone", "bright", "copper", "hide", "amber"], "poison": ["verdigris", "venom", "iron", "dark", "venom"],
	"steel": ["steel", "blued", "silver", "navy", "blue"],
}
const COLOR_KEYS := ["blade", "c2", "trim", "grip", "gem"]
const FINISH := {"fire": 5, "frost": 7, "shadow": 7, "radiant": 6, "storm": 9, "nature": 2, "death": 7, "blood": 6, "water": 7, "arcane": 3, "earth": 4, "poison": 7, "steel": 2}
## 자동 부품: 부품 → 고를 수 있는 이름(아이템 id 해시로 하나). 전설 전용 부품은 넣지 않는다
const AUTO := {
	"blade": ["taper", "leaf", "broad", "clip", "executioner", "yatagan", "flamberge", "petal", "scalpel"],
	"guard": ["down", "crescent", "leaves", "knuckle", "horns", "shell", "ring", "lotus"],
	"pommel": ["gem", "ring", "disc", "moon", "bird", "cube"],
	"axe": ["bearded", "crescent", "broad", "notched", "tomb", "wingbit", "hammer_back"],
	"mace": ["flanged", "crown", "star", "block", "sunburst"], "flail": ["star", "block", "crown", "skull"],
	"hammer": ["beak", "gavel", "wrecker", "coffin", "sun"], "club": ["banded", "root", "spiked"],
	"spear": ["leaf", "feathered", "flame", "talon", "arrow"], "glaive": ["glaive", "glaive_wide", "glaive_hook"],
	"halberd": ["halberd", "halberd_beard", "halberd_will"], "trident": ["trident", "tide_trident"],
	"top": ["claw_orb", "crystal", "fork", "moon", "crook", "tear"],
	"limb": ["recurve", "horn", "angular", "wing", "branch"], "prod": ["steel", "double", "claw", "horned"],
	"form": ["heater", "kite", "hex", "notched", "leaf"], "field": ["pale", "halves", "quarter", "inset", "chief"],
	"emblem": ["star", "eye", "moon", "spike", "boss"],
	"shoulder": ["cap", "lames", "dome", "asym", "square", "scale"], "shoulder_light": ["roll", "mantle", "capelet", "flap", "none"],
	"collar": ["gorget", "stand", "bevor", "high"], "collar_light": ["stand", "high", "cowl", "scarf", "lapel"],
	"skirt": ["tassets", "fauld", "tabard+fauld", "split"], "skirt_light": ["split", "tails", "coat", "strips", "mid+over"],
	"chest": ["star", "moon", "eye", "none", "buckles"], "belt": ["wide", "plaque", "chain", "sash"],
	"helmet": ["sallet", "barbute", "burgonet", "spangen", "kettle", "bascinet"], "hood": ["hood", "cowl"], "circlet": ["circlet", "diadem", "crown"],
	"deco_head": ["star", "moon", "gem", "eye", "rivets", "runes"], "gloves": ["glove", "long", "fingerless"], "deco_hands": ["gem", "eye", "studs", "straps", "runes", "seal", "star"],
	"boots": ["boots", "tall", "ankle"], "deco_feet": ["cuff", "buckles", "laces", "gem", "runes", "toe", "plates"], "deco_cloak": ["clasp", "collar+clasp", "emblem_star+clasp", "mantle"],
	"band": ["plain", "wide", "twist", "double", "split", "bead", "hammered", "knot", "links"], "cord": ["chain", "cord", "ribbon", "beads", "double", "torc"],
	"setting": ["claw", "bezel", "sun", "lozenge", "square", "none"],
}
const MOTIF := {"fire": "flame", "frost": "shard", "shadow": "moon", "radiant": "star", "storm": "bolt", "nature": "leaf", "death": "skull", "blood": "drop", "water": "wave", "arcane": "eye",
	"earth": "cut", "poison": "coil", "steel": "round"}


static func color(v: String) -> Color:
	if v.begins_with("#"):
		return Color(v)
	return Color(str(RulesDB.get_entry("gear_design", "pal_" + v).get("color", "#ff00ff")))


static func row(id: String) -> Dictionary:
	return RulesDB.get_entry("gear_design", id)


## 아이템 디자인 한 벌: 바탕 줄 → 아이템 줄(없으면 자동)을 덮어쓴 납작한 사전(부품 + "c" 색 사전)
static func of(item_id: String, base_id: String, entry: Dictionary, look: Dictionary) -> Dictionary:
	var b := row(base_id)
	var fresh := b.is_empty()
	if fresh:  # 새로 더한 머리·손·발·망토: 바탕 모양 줄(WORN)
		var w := worn(str(entry.get("slot", "")), look)
		b = {"parts": w, "colors": w.get("c", {})}
	var out := (b.get("parts", {}) as Dictionary).duplicate()
	var c := (b.get("colors", {}) as Dictionary).duplicate()
	if item_id != base_id or fresh:
		var own := row(item_id)
		var rk := GearForm.rank_of(str(entry.get("rarity", "common")))
		if own.is_empty() and rk > 0:
			own = auto(item_id, entry, look, rk)
		for k: String in own.get("parts", {}):
			out[k] = own["parts"][k]
		for k: String in own.get("colors", {}):
			c[k] = own["colors"][k]
	out["c"] = c
	return out


## 옷·투구·장갑·신·망토의 바탕 모양(모양 이름 → 부품): 디자인 줄 없는 차림(몬스터·클래스 복장)과 새 아이템의 밑그림
const WORN := {
	"helmet": {"base": "half", "mk": "metal"}, "greathelm": {"base": "great", "mk": "metal"}, "hood": {"base": "hood", "mk": "cloth", "tk": "cloth"},
	"hat": {"base": "wizard", "mk": "cloth"}, "cavalier": {"base": "cavalier", "mk": "cloth"}, "circlet": {"base": "circlet", "mk": "metal", "deco": "gem"},
	"crown": {"base": "crown", "mk": "metal"}, "headband": {"base": "band", "mk": "cloth", "tk": "cloth"}, "mask": {"base": "mask", "mk": "metal"},
	"gloves": {"base": "glove"}, "bracers": {"base": "bracer"}, "wraps": {"base": "wraps", "mk": "cloth"}, "gauntlets": {"base": "gauntlet", "mk": "metal"},
	"boots": {"base": "boots", "tk": "leather"}, "shoes": {"base": "shoes", "tk": "leather"}, "greaves": {"base": "greaves", "mk": "metal"},
	"cloak": {"base": "mid", "mk": "cloth", "tk": "cloth"},
}
const WORN_COLOR := {"head": "#8a8e96", "hands": "#4a3424", "feet": "#3a2a1e", "cloak": "#3e2f4a"}
const CREST := {"horns": "bull", "wings": "wing_sides", "fin": "comb", "spikes": "thorn_comb", "antlers": "antlers", "plume": "tail"}
## 바탕 모양 → 초상(ink.gd)·머리카락 덮기가 쓰는 모양 이름
const HEAD_SHAPE := {"cap": "helmet", "skull": "headband", "scholar": "cavalier", "great": "greathelm", "hood": "hood", "cowl": "hood", "wizard": "hat", "straw": "cavalier",
	"cavalier": "cavalier", "mushroom": "cavalier", "band": "headband", "circlet": "circlet", "diadem": "crown", "crown": "crown", "bonecrown": "crown", "flamecrown": "crown",
	"mask": "mask", "halfmask": "mask", "breather": "mask"}


static func worn(slot: String, look: Dictionary) -> Dictionary:
	var shape := str(look.get("shape", {"head": "helmet", "hands": "gloves", "feet": "boots", "cloak": "cloak"}.get(slot, "")))
	var out: Dictionary = (WORN.get(shape, {}) as Dictionary).duplicate()
	if out.is_empty():
		return {}
	var dflt: String = WORN_COLOR.get(slot, "#808080")
	if look.has("material"):
		dflt = str(RulesDB.get_entry("cutout_look", str(look["material"])).get("color", dflt))
	var main := Color(str(look.get("color", dflt)))
	var form: Dictionary = look.get("form", {})
	var c2 := str(form.get("accent", "#" + main.lightened(0.25).to_html(false)))
	out["c"] = {"main": "#" + main.to_html(false), "c2": c2, "trim": "#" + main.darkened(0.35).to_html(false), "gem": c2}
	if form.has("crest"):
		out["deco"] = "feather" if shape in ["hat", "cavalier"] else str(CREST.get(str(form["crest"]), ""))
	if str(form.get("cut", "")) == "long":
		out["base"] = "long"
	if str(form.get("mantle", "")) in ["mantle", "fur"]:
		out["deco"] = str(form["mantle"])
	return out


## 갑옷이 없을 때 입는 옷: 짧은 윗옷 · 로브(클래스 복장 robe) · 맨 윗몸(자락만)
static func clothes(armor: Dictionary, look: Dictionary) -> Dictionary:
	var main := Color(str(armor.get("color", look.get("tunic", "#6b5a48"))))
	var hx := func(v: Color) -> String: return "#" + v.to_html(false)
	var d := {"mk": "cloth", "tk": "cloth", "body": "soft", "skirt": "short", "arm": "short", "collar": "stand", "chest": "placket", "belt": "leather",
		"c": {"main": hx.call(main), "c2": hx.call(main.darkened(0.3)), "trim": hx.call(main.darkened(0.32)), "trim2": "dull", "under": hx.call(main.darkened(0.45).lerp(Color("#454048"), 0.7))}}
	if armor.has("cover") and not "torso" in armor["cover"]:
		d.merge({"body": "bare", "arm": "bare", "collar": "none", "chest": "none", "skirt": "short", "belt": "none"}, true)
	elif str((armor.get("form", {}) as Dictionary).get("family", "")) == "robe":
		d.merge({"skirt": "long+panel", "arm": "bell", "belt": "sash"}, true)
	return d


## 디자인 몸통 → 초상 그림 b_<이름>(없으면 재질 무늬: 판금·사슬·비늘·가죽…)
const PORTRAIT_BODY := {"wrap": "wrap", "soft": "gown", "coat": "coat", "doublet": "coat", "lamellar": "lamellar", "brig": "brig", "vest": "vest", "harness": "harness", "bark": "bark", "ribs": "ribs", "box": "box"}
## 목걸이 줄·상징 → 초상 그림 cord_·pend_
const PORTRAIT_CORD := {"chain": "chain", "double": "chain", "beads": "beads", "teeth": "beads", "torc": "torc"}
const PORTRAIT_PEND := {"eye": "eye", "heart": "heart", "leaf": "leaf", "shard": "shard", "bolt": "bolt", "book": "square", "lock": "square", "scroll": "square", "bell": "bell", "mask": "mask", "ghost": "mask", "drop": "drop",
	"flame": "drop", "feather": "leaf", "hand": "hand", "fist": "hand", "horn": "drop", "wing": "leaf", "cut": "shard", "prism": "shard", "star": "star", "compass": "star"}


## 목걸이 모습(초상·인형): 줄·상징·색. 없으면 {}
static func amulet_look(item_id: String) -> Dictionary:
	if item_id == "" or not RulesDB.has_entry("item", item_id):
		return {}
	var e := RulesDB.get_entry("item", item_id)
	var d := of(item_id, "amulet", e, {"shape": "amulet"})
	var c: Dictionary = d.get("c", {})
	var main := color(str(c.get("main", "silver")))
	var cord := str(d.get("cord", "chain"))
	return {"item": item_id, "form": {"cord": str(PORTRAIT_CORD.get(cord, "cord")), "pend": str(PORTRAIT_PEND.get(str(d.get("motif", "")), "round")),
		"main": "#" + (main if PORTRAIT_CORD.has(cord) else color(str(c.get("c2", c.get("main", "leather"))))).to_html(false),
		"gem": "#" + color(str(c.get("glow", c.get("gem", c.get("trim", "silver"))))).to_html(false)}}


## 초상(scenes/ui/portrait/ink.gd)이 아는 이름으로 옮긴 형태: 어깨·깃·투구 장식·테 색
static func portrait_form(slot: String, d: Dictionary) -> Dictionary:
	var out := {}
	var c: Dictionary = d.get("c", {})
	if c.has("trim"):
		out["trim"] = "#" + color(str(c["trim"])).to_html(false)
	if slot == "armor":
		out["body"] = str(PORTRAIT_BODY.get(str(d.get("body", "")), ""))
		out["pauldron"] = str({"dome": "round_big", "lames": "layered", "scale": "layered", "fold": "winged", "spur": "spiked", "fur": "none"}.get(str(d.get("shoulder", "none")), str(d.get("shoulder", "none"))))
		out["collar"] = "fur" if str(d.get("shoulder", "")) == "fur" else str({"quilt": "stand"}.get(str(d.get("collar", "")), str(d.get("collar", ""))))
		out["chest"] = str({"open_eye": "eye", "fist": "hand", "leaves": "leaf", "double_buttons": "buttons", "veins": "cracks", "medal": "sun", "lining": "bib"}.get(str(d.get("chest", "")), str(d.get("chest", ""))))
		for k: String in ["c2", "gem", "glow", "bone"]:
			if c.has(k):
				out["gem" if k == "glow" else k] = "#" + color(str(c[k])).to_html(false)
		if out["body"] == "ribs" or out["pauldron"] == "skull":
			out["bone"] = "#" + color(str(c.get("bone", "bone"))).to_html(false)
	elif slot == "head":
		var deco := str(d.get("deco", "")).split("+", false)
		for e: String in deco:
			var cr := str({"bull": "horns", "ram": "horns", "brow_horns": "horns", "antlers": "horns", "wing_sides": "wings", "tail": "plume", "feather": "plume", "brush": "plume",
				"feathers": "plume", "comb": "fin", "fan": "fin", "thorn_comb": "spikes", "rays": "spikes"}.get(e, ""))
			if cr != "":
				out["crest"] = cr
			if e in ["visor", "visor_full", "nose", "cheeks", "snout"]:
				out["visor"] = "nose"
		if str(d.get("base", "")) in ["barbute", "sallet", "bascinet", "burgonet"]:
			out["visor"] = "nose"
		if c.has("c2"):
			out["accent"] = "#" + color(str(c["gem" if c.has("gem") else "c2"])).to_html(false)
	return out


## 디자인 줄이 없는 마법 장비: 주제 색 + 해시로 고른 부품. 고급은 부품 하나, 희귀↑는 모두
static func auto(item_id: String, entry: Dictionary, look: Dictionary, rk: int) -> Dictionary:
	var nm: Variant = entry.get("name", {})
	var th := GearForm.theme_of(item_id, str(nm.get("en", "")) if nm is Dictionary else "")
	var h := absi(hash(item_id))
	var parts := {}
	var keys: Array = []
	match str(look.get("shape", "")):
		"sword", "dagger":
			keys = ["guard", "blade", "pommel"]
		"axe":
			keys = [["head", "axe"], "pommel"]
		"mace":
			keys = [["ball", "flail"] if str(look.get("head", "")) == "flail" else ["head", "mace"], "pommel"]
		"hammer":
			keys = [["head", "hammer"], "pommel"]
		"club":
			keys = [["head", "club"]]
		"spear":
			var hd := str(look.get("head", "leaf"))
			keys = [["head", hd if AUTO.has(hd) else "spear"], "pommel"]
		"staff":
			keys = ["top"]
		"bow":
			keys = ["limb"]
		"crossbow":
			keys = ["prod"]
		"shield":
			keys = ["form", "emblem", "field"]
		"ring":
			keys = ["band", "setting"]
			parts["motif"] = MOTIF[th]
		"amulet":
			keys = ["setting", "cord"]
			parts["motif"] = MOTIF[th]
		"helmet", "hood", "circlet", "gloves", "boots":
			var sh := str(look["shape"])
			keys = [["deco", "deco_" + str(entry.get("slot", "head"))], ["base", sh]]
		"greathelm", "hat", "cavalier", "mask", "headband", "bracers", "wraps", "gauntlets", "shoes", "greaves", "cloak":
			keys = [["deco", "deco_" + str(entry.get("slot", "head"))]]
		_:
			if look.has("cover"):  # 갑옷
				var lt := "_light" if str(look.get("material", "")) in ["mat_cloth", "mat_leather", "mat_hide"] else ""
				keys = [["shoulder", "shoulder" + lt], ["collar", "collar" + lt], ["skirt", "skirt" + lt], "chest", "belt"]
	for i in keys.size():
		if i > 0 and rk < 2:
			break
		var part: String = keys[i] if keys[i] is String else keys[i][0]
		var opts: Array = AUTO[keys[i] if keys[i] is String else keys[i][1]]
		parts[part] = opts[(h >> (i * 4)) % opts.size()]
	var worn_slot: bool = str(entry.get("slot", "weapon")) != "weapon"
	if not worn_slot and str(look.get("shape", "")) != "shield":
		parts["finish"] = FINISH[th] if rk >= 2 else 2
	var colors := {}
	for i in COLOR_KEYS.size():
		colors[COLOR_KEYS[i]] = THEME_LOOK[th][i]
	if worn_slot and str(look.get("shape", "")) != "shield":  # 옷감·쇠 이름이 다르다: main·c2·trim·under
		var metal: bool = str(look.get("material", "")) in ["mat_steel", "mat_plate", "mat_mail"] or str(look.get("shape", "")) in ["ring", "amulet"]
		colors["main"] = THEME_LOOK[th][0 if metal else 3]
		colors["under"] = "dark"
	return {"parts": parts, "colors": colors}


## 디자인 없이 모양만 온 무기(몬스터 인형 art.doll 등): 바탕 종류의 디자인 + 적힌 색
const SHAPE_BASE := {"sword": "longsword", "dagger": "dagger", "axe": "battleaxe", "hammer": "warhammer", "mace": "mace", "club": "club",
	"spear": "spear", "staff": "quarterstaff", "bow": "shortbow", "crossbow": "light_crossbow", "shield": "shield"}


static func from_look(w: Dictionary) -> Dictionary:
	var b := row(str(SHAPE_BASE.get(str(w.get("shape", "")), "")))
	var out := (b.get("parts", {}) as Dictionary).duplicate()
	var c := (b.get("colors", {}) as Dictionary).duplicate()
	for k: String in ["blade", "trim", "grip"]:
		if w.has(k):
			c[k] = str(w[k])
	if str(w.get("rune", w.get("glow", ""))) != "":
		c["glow"] = str(w.get("rune", w.get("glow", "")))
		c["gem"] = c["glow"]
	if w.has("color") and str(w.get("shape", "")) == "shield":
		c["blade"] = str(w["color"])
	if w.has("guard"):
		out["guard"] = str(w["guard"]) if str(w["guard"]) != "wide" else "cross"
	if float(w.get("curve", 0.0)) != 0.0:
		out["curve"] = float(w["curve"])
	if w.has("head"):
		var hd := str(w["head"])
		if hd == "flail":
			out["ball"] = "ball"
		else:
			out["head"] = str({"single": "bit", "maul": "plain", "hammer": "plain", "spiked": "star", "cone": "spike"}.get(hd, hd))
	out["c"] = c
	return out
