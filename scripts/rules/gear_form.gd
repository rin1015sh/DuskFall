extends RefCounted
## 장비 형태(2026-12-12 — 표현 데이터, 규칙과 무관): 아이템 등급·주제로 모양 부품을 고른다.
## 같은 바탕 무기라도 등급이 오를수록 실루엣이 크게 바뀐다(색·빛만 바꾸지 않는다 — 사용자 요청 2026-12-12):
##   일반 = 바탕 그대로 · 고급 = 부품 1 + 크기 ×1.05 · 희귀 = 부품 2 + ×1.15 · 매우 희귀 = 부품 3 + ×1.3 · 전설 = 부품 5 + ×1.45
## 부품 값은 아이템 이름의 주제(불·서리·그림자·빛·폭풍·자연·죽음·피·물·비전·대지·독 — 없으면 강철)로 고르고,
## 같은 주제·등급끼리도 아이템 id 해시로 갈린다. 손으로 정하려면 cutout_looks item_looks의 look_<id>에 "form": {...}(덮어씀).
## 결과 form 사전은 간이 3D 인형(scenes/battle/doll_weapon.gd·doll_gear.gd)과 도트 아이콘(2단계)이 같이 읽는다.

const RANK := {"common": 0, "uncommon": 1, "rare": 2, "very_rare": 3, "legendary": 4}
const SCALE := [1.0, 1.05, 1.15, 1.3, 1.45]
## 등급별 부품 수(전설은 순서표 끝까지)
const POINTS := [0, 1, 2, 3, 5]

const THEME_WORDS := {
	"fire": ["fire", "flame", "ember", "infernal", "hell", "blaz", "burn", "cinder", "furnace", "brimstone", "scorch", "sear", "forge", "magma", "ash"],
	"frost": ["frost", "ice", "winter", "cold", "rime", "glacier", "snow", "chill"],
	"shadow": ["shadow", "dark", "night", "dusk", "gloom", "shade", "veil", "eventide", "black", "dread", "silent", "stalker", "creeping", "haunt"],
	"radiant": ["radiant", "sun", "dawn", "holy", "light", "devout", "faith", "gallant", "bright", "saint", "majesty", "hero", "oath", "heart"],
	"storm": ["storm", "thunder", "lightning", "zephyr", "wind", "whirl", "tempest", "spark", "gale"],
	"nature": ["verdant", "thorn", "bramble", "wild", "oak", "leaf", "mycel", "growth", "vine", "moss", "ground", "green"],
	"death": ["grave", "death", "bone", "skull", "soul", "spirit", "requiem", "sorrow", "wither", "ruin", "breath", "harvest", "doom"],
	"blood": ["blood", "crimson", "scarlet", "fang", "drinker", "vampir", "lifedrink"],
	"water": ["tide", "sea", "wave", "deep", "water", "acid", "wader"],
	"arcane": ["arcane", "prismatic", "spell", "mind", "weav", "mystic", "moon", "charm", "star", "sight"],
	"earth": ["stone", "titan", "adamant", "iron", "crusher", "bastion", "unyield", "mountain"],
	"poison": ["venom", "poison", "toxic"],
}
## 주제 색(빛줄·보석 — 모양 부품에 덧붙는 색. 색만으로 구별하지 않는다)
## 2026-12-12 채도 낮춤(쨍한 원색 대신 바랜 불씨·녹청·자두색 — 양산형 RPG처럼 보이지 않게)
const THEME_COL := {"fire": "#d88a4a", "frost": "#9cc4dc", "shadow": "#8a72b0", "radiant": "#e0c88a", "storm": "#8eb0d0",
	"nature": "#8ab070", "death": "#b0c8b4", "blood": "#a8443e", "water": "#6aaab4", "arcane": "#a88ad0", "earth": "#c8a46e",
	"poison": "#a0b85a", "steel": "#d8e0ea"}
## 등급 옷 색(2026-12-12): 천·가죽 = 짙은 칠보 천 색, 쇠 = 검게 그을린·창백한·푸른 강철 — 주제마다(주제 없으면 이름 해시로 바랜 색 하나)
const CLOTH_TINT := {"fire": "#6e3a2a", "frost": "#3e5468", "shadow": "#3a3046", "radiant": "#8a7650", "storm": "#44526a",
	"nature": "#46562e", "death": "#5a5650", "blood": "#5e2630", "water": "#2e5458", "arcane": "#3c3a68", "earth": "#5e4a30", "poison": "#4c5628"}
const CLOTH_PLAIN := ["#5a3a34", "#3a485a", "#4a5838", "#5e4e3a", "#4a3a58"]
## 등급 날 쇠(2026-12-12): 희귀↑ 주제마다 날 금속이 바뀐다 — 흑요석·운철·푸른 강철·흰 은… (주제 없으면 희귀 = 맑은 은, 매우 희귀↑ = 푸른 강철)
const BLADE_TINT := {"fire": "#6e625c", "frost": "#b4c8d6", "shadow": "#4c4e5a", "radiant": "#d6d0bc", "storm": "#a2b2c6",
	"nature": "#909c86", "death": "#7c8084", "blood": "#6e5658", "water": "#94b0b6", "arcane": "#9290b2", "earth": "#7e776e", "poison": "#8e9c7e"}
const METAL_TINT := {"fire": "#58585e", "frost": "#8ea4b8", "shadow": "#5e636c", "radiant": "#b0b4b8", "storm": "#7e90a6",
	"nature": "#76857a", "death": "#5e636c", "blood": "#58585e", "water": "#7a96a0", "arcane": "#76789a", "earth": "#6e747c", "poison": "#748474"}

## 무리(바탕 모양 → 부품 순서). 순서 앞일수록 실루엣이 크게 바뀌는 부품.
## 갑옷 계열(바탕 갑옷 id → 계열, 2026-12-12): 계열마다 몸통 짜임(scenes/battle/doll_armor.gd STYLE)과 등급 부품 순서가 다르다
const ARMOR_FAMILY := {
	"padded_armor": "robe", "leather_armor": "leather", "studded_leather_armor": "leather", "hide_armor": "hide",
	"chain_shirt": "medium", "scale_mail": "medium", "breastplate": "medium", "half_plate_armor": "medium",
	"ring_mail": "heavy", "chain_mail": "heavy", "splint_armor": "heavy", "plate_armor": "heavy",
}
## 계열별 갑옷 부품 순서(등급이 오를수록 앞에서부터 붙는다)
const ARMOR_ORDER := {
	"robe": ["collar", "pauldron", "chest", "back", "tasset"],
	"leather": ["pauldron", "collar", "back", "chest", "tasset"],
	"hide": ["collar", "back", "pauldron", "chest", "tasset"],
	"medium": ["pauldron", "chest", "collar", "tasset", "back"],
	"heavy": ["pauldron", "chest", "back", "collar", "tasset"],
}
## 등급 테 색: 희귀 청동, 매우 희귀↑ 금(채도 낮춘 — 쨍하지 않게)
const TRIM := ["", "", "#8c6a3c", "#b08a3e", "#b8964a"]
const ORDER := {
	"blade": ["blade", "guard", "adorn", "pommel", "adorn2"],  # 날 먼저 — 두손 칼은 코등이가 손에 가린다
	"axe": ["head", "adorn", "pommel", "adorn2", "spike"],
	"blunt": ["head", "adorn", "pommel", "adorn2", "spike"],
	"pole": ["head", "lugs", "adorn", "pommel", "adorn2"],
	"staff": ["top", "adorn", "pommel", "adorn2", "lugs"],
	"bow": ["tips", "adorn", "riser", "adorn2", "tips2"],
	"crossbow": ["prongs", "adorn", "riser", "adorn2", "tips2"],
	"shield": ["form", "emblem", "rim", "adorn", "adorn2"],
	"armor": ["pauldron", "back", "collar", "chest", "tasset"],
	"head": ["crest", "visor", "crest2", "adorn", "adorn2"],
	"hands": ["cuff", "knuckle", "adorn", "adorn2", "cuff2"],
	"feet": ["knee", "heel", "adorn", "adorn2", "knee2"],
	"cloak": ["cut", "mantle", "clasp", "adorn", "adorn2"],
}

## 부품 값: 부품 → 주제 → 고를 수 있는 값(해시로 하나). "_" = 주제 표에 없을 때.
const PARTS := {
	"guard": {"fire": ["horns"], "frost": ["crystal"], "shadow": ["bat"], "radiant": ["wings"], "storm": ["crescent"],
		"nature": ["thorn"], "death": ["skull"], "blood": ["bat", "horns"], "water": ["crescent"], "arcane": ["ring"],
		"earth": ["wide"], "poison": ["thorn"], "_": ["wide", "crescent", "wings", "horns"]},
	"blade": {"fire": ["flame"], "frost": ["crystal"], "shadow": ["hooked", "serrated"], "radiant": ["broad", "leaf"],
		"storm": ["forked", "flame"], "nature": ["leaf", "serrated"], "death": ["serrated", "hooked"], "blood": ["serrated", "hooked"],
		"water": ["flame", "leaf"], "arcane": ["crystal", "forked"], "earth": ["cleaver", "broad"], "poison": ["serrated", "hooked"],
		"_": ["broad", "leaf", "serrated", "cleaver"]},
	"pommel": {"fire": ["spike"], "frost": ["gem"], "shadow": ["claw"], "radiant": ["gem"], "storm": ["ring"], "nature": ["gem"],
		"death": ["skull"], "blood": ["spike"], "arcane": ["gem"], "earth": ["spike"], "_": ["ring", "spike", "gem"]},
	"adorn": {"fire": ["spines", "fins"], "frost": ["shards"], "shadow": ["fins", "chain"], "radiant": ["halo", "orbs"],
		"storm": ["orbs", "shards"], "nature": ["thorns"], "death": ["chain", "spines"], "blood": ["spines", "chain"],
		"water": ["fins", "orbs"], "arcane": ["orbs", "halo"], "earth": ["spines"], "poison": ["thorns"], "_": ["fins", "chain", "spines"]},
	"adorn2": {"fire": ["orbs"], "frost": ["halo"], "shadow": ["orbs"], "radiant": ["shards"], "storm": ["halo"], "nature": ["orbs"],
		"death": ["orbs"], "blood": ["orbs"], "water": ["halo"], "arcane": ["shards"], "earth": ["halo"], "poison": ["orbs"], "_": ["halo", "orbs"]},
	"spike": {"_": ["spike"]},
	# 도끼 머리
	"head_axe": {"fire": ["crescent"], "radiant": ["winged"], "shadow": ["bearded"], "death": ["bearded"], "blood": ["bearded"],
		"storm": ["crescent"], "frost": ["winged"], "earth": ["double"], "_": ["crescent", "bearded", "winged", "double"]},
	# 둔기 머리(철퇴·도리깨)
	"head_mace": {"fire": ["star"], "radiant": ["crown", "star"], "death": ["skull"], "shadow": ["spiked"], "blood": ["spiked"],
		"frost": ["star"], "arcane": ["crown"], "earth": ["crown"], "_": ["crown", "spiked", "star", "skull"]},
	# 망치 머리
	"head_hammer": {"fire": ["anvil"], "radiant": ["winged_h"], "storm": ["winged_h"], "earth": ["anvil"], "shadow": ["beak"],
		"death": ["beak"], "_": ["anvil", "winged_h", "beak"]},
	"head_club": {"_": ["studded", "root"]},
	# 창 머리(잎·가시·원뿔 바탕만 바뀐다 — 미늘창·언월도·삼지창은 바탕 머리 그대로, 대신 lugs)
	"head_pole": {"fire": ["flame"], "frost": ["crystal"], "shadow": ["crescent"], "radiant": ["winged"], "storm": ["forked"],
		"arcane": ["crescent"], "water": ["forked"], "nature": ["winged"], "_": ["winged", "forked", "crescent", "flame"]},
	"lugs": {"_": ["wings"]},
	"top": {"fire": ["sun"], "frost": ["crystal"], "shadow": ["moon"], "radiant": ["sun"], "storm": ["orb_cage"], "nature": ["antlers"],
		"death": ["skull"], "blood": ["skull"], "arcane": ["orb_cage", "crystal"], "water": ["crook"], "earth": ["crystal"],
		"_": ["crook", "orb_cage", "crystal", "moon"]},
	"tips": {"radiant": ["wing"], "fire": ["horned"], "shadow": ["blade"], "death": ["blade"], "nature": ["recurve"],
		"storm": ["wing"], "_": ["recurve", "horned", "blade", "wing"]},
	"tips2": {"_": ["spikes"]},
	"riser": {"_": ["gem"]},
	"prongs": {"_": ["blades"]},
	# 방패
	"form": {"radiant": ["heater"], "earth": ["tower"], "death": ["spiked"], "shadow": ["kite"], "_": ["kite", "heater", "tower", "spiked"]},
	"emblem": {"radiant": ["sun"], "death": ["skull"], "fire": ["horns"], "arcane": ["star"], "nature": ["tree"], "shadow": ["eye"],
		"_": ["sun", "star", "horns", "eye"]},
	"rim": {"_": ["spikes"]},
	# 갑옷
	"pauldron": {"fire": ["spiked"], "frost": ["layered"], "shadow": ["winged"], "radiant": ["winged", "round_big"], "death": ["spiked"],
		"blood": ["spiked"], "earth": ["round_big"], "nature": ["layered"], "_": ["layered", "round_big", "spiked", "winged"]},
	"back": {"fire": ["spines"], "radiant": ["wings"], "shadow": ["wings"], "death": ["spines"], "blood": ["spines"], "nature": ["cape"],
		"earth": ["banner"], "_": ["cape", "banner", "spines"]},
	"collar": {"frost": ["fur"], "nature": ["fur"], "_": ["high", "fur"]},
	"chest": {"radiant": ["emblem"], "death": ["ribs"], "_": ["ridge", "emblem"]},
	"tasset": {"_": ["plates", "tabard"]},
	# 머리
	"crest": {"fire": ["horns"], "shadow": ["horns", "wings"], "radiant": ["wings", "crown"], "death": ["spikes"], "nature": ["antlers"],
		"storm": ["fin"], "arcane": ["crown"], "blood": ["horns"], "_": ["plume", "horns", "fin", "wings"]},
	"crest2": {"_": ["plume"]},
	"visor": {"_": ["visor"]},
	# 손·발·망토
	"cuff": {"_": ["flared"]},
	"cuff2": {"_": ["flared"]},
	"knuckle": {"shadow": ["claws"], "blood": ["claws"], "death": ["claws"], "_": ["spikes"]},
	"knee": {"_": ["guard"]},
	"knee2": {"_": ["guard"]},
	"heel": {"radiant": ["wings"], "storm": ["wings"], "_": ["spurs", "wings"]},
	"cut": {"shadow": ["tattered"], "death": ["tattered"], "_": ["long", "tattered"]},
	"mantle": {"frost": ["fur"], "nature": ["fur"], "_": ["mantle", "fur"]},
	"clasp": {"_": ["gem"]},
}

## 바탕 모양(cutout_looks shape) → 무리
const GROUP := {"sword": "blade", "dagger": "blade", "axe": "axe", "mace": "blunt", "hammer": "blunt", "club": "blunt",
	"spear": "pole", "staff": "staff", "bow": "bow", "crossbow": "crossbow", "gun": "crossbow", "sling": "",
	"shield": "shield", "whip": ""}

## 머리·손·발·망토 아이템에 바탕 모양이 없으면(마법 장비 대부분) 이름 낱말로 바탕을 만든다
const HEAD_WORDS := [["greathelm", "greathelm"], ["helm", "helmet"], ["hood", "hood"], ["cowl", "hood"], ["hat", "hat"],
	["diadem", "circlet"], ["circlet", "circlet"], ["crown", "circlet"], ["mask", "mask"], ["headband", "headband"], ["cap", "helmet"]]
const HANDS_WORDS := [["gauntlet", "gauntlets"], ["wraps", "wraps"], ["bracer", "bracers"], ["hands", "wraps"]]
const FEET_WORDS := [["greaves", "greaves"], ["slipper", "shoes"], ["shoes", "shoes"], ["striders", "boots"]]


## 이름 낱말 → [부품, 값] (예: horned_helm → crest horns)
const NAME_HINTS := [["horn", "crest", "horns"], ["wing", "crest", "wings"], ["crown", "crest", "crown"], ["diadem", "crest", "crown"],
	["antler", "crest", "antlers"], ["spine", "crest", "spikes"], ["spike", "crest", "spikes"], ["feather", "crest", "plume"],
	["thorn", "adorn", "thorns"], ["skull", "guard", "skull"], ["moon", "top", "moon"], ["sun", "top", "sun"]]


static func i_first(order: Array) -> String:
	return str(order[0]) if not order.is_empty() else ""


static func rank_of(rarity: String) -> int:
	return int(RANK.get(rarity, 0))


static func theme_of(item_id: String, name_en: String = "") -> String:
	var s := (item_id + " " + name_en).to_lower()
	for th: String in THEME_WORDS:
		for w: String in THEME_WORDS[th]:
			if s.contains(w):
				return th
	return "steel"


## 머리·손·발·망토 바탕 모양(바탕 look이 없을 때)
static func synth_base(entry: Dictionary) -> Dictionary:
	var slot := str(entry.get("slot", ""))
	var id := str(entry.get("id", "")).to_lower()
	var mat := str(entry.get("material", ""))
	var metal := mat == "metal"
	match slot:
		"head":
			var shape := "helmet" if metal else "hood"
			for p: Array in HEAD_WORDS:
				if id.contains(str(p[0])):
					shape = str(p[1])
					break
			var m := "mat_steel" if shape in ["helmet", "greathelm"] else ("mat_gold" if shape == "circlet" else "mat_cloth")
			if shape == "mask":
				m = "mat_gold" if metal else "mat_leather"
			return {"shape": shape, "material": m}
		"hands":
			var hs := "gauntlets" if metal else "gloves"
			for p: Array in HANDS_WORDS:
				if id.contains(str(p[0])):
					hs = str(p[1])
					break
			return {"shape": hs, "material": "mat_steel" if hs == "gauntlets" else ("mat_cloth" if hs == "wraps" else "mat_leather")}
		"feet":
			var fs := "greaves" if metal else "boots"
			for p: Array in FEET_WORDS:
				if id.contains(str(p[0])):
					fs = str(p[1])
					break
			return {"shape": fs, "material": "mat_steel" if fs == "greaves" else "mat_leather"}
		"cloak":
			return {"shape": "cloak", "material": "mat_cloth"}
	return {}


## 무리 이름(look shape → 무리, 갑옷·머리·손·발·망토는 슬롯)
static func group_of(look: Dictionary, slot: String) -> String:
	var shape := str(look.get("shape", ""))
	if GROUP.has(shape):
		return str(GROUP[shape])
	if slot in ["armor", "head", "hands", "feet", "cloak"]:
		return slot
	if look.has("cover"):
		return "armor"
	return ""


static func _pick(part: String, theme: String, seed: int) -> String:
	var tbl: Dictionary = PARTS.get(part, {})
	var opts: Array = tbl.get(theme, tbl.get("_", []))
	if opts.is_empty():
		return ""
	return str(opts[absi(seed) % opts.size()])


## 형태 한 벌. look = 바탕 모양(item_look 중간값), entry = 아이템 데이터. 돌려줌 {"rank", "theme", "scale", 부품...}
static func form_for(item_id: String, look: Dictionary, entry: Dictionary) -> Dictionary:
	var rk := rank_of(str(entry.get("rarity", "common")))
	var theme := theme_of(item_id, str(entry.get("name", {}).get("en", "")) if entry.get("name") is Dictionary else "")
	var out := {"rank": rk, "theme": theme, "scale": SCALE[rk], "accent": THEME_COL[theme]}
	if TRIM[rk] != "":
		out["trim"] = TRIM[rk]
	var grp := group_of(look, str(entry.get("slot", "")))
	var base := str(look.get("id", "")).trim_prefix("look_")
	if grp == "armor" and ARMOR_FAMILY.has(base):
		out["base"] = base
		out["family"] = ARMOR_FAMILY[base]
	if grp == "armor" and rk > 0:
		var mat := str(look.get("material", ""))
		if mat in ["mat_cloth", "mat_leather", "mat_hide"]:
			var tc := Color(str(CLOTH_TINT.get(theme, CLOTH_PLAIN[absi(hash(item_id)) % CLOTH_PLAIN.size()])))
			out["tint"] = (tc if mat == "mat_cloth" else tc.lerp(Color("#6e4a2e"), 0.5)).to_html(false)
		elif rk >= 3 and METAL_TINT.has(theme):
			out["tint"] = str(METAL_TINT[theme])
	if grp in ["blade", "axe", "blunt", "pole"] and rk >= 2:
		out["blade_tint"] = str(BLADE_TINT.get(theme, "#c4ccd4" if rk == 2 else "#9eacbc"))
	if grp == "" or rk == 0:
		return out
	var order: Array = ARMOR_ORDER.get(str(out.get("family", "")), ORDER.get(grp, []))
	var shape := str(look.get("shape", ""))
	var h := hash(item_id)
	for i in mini(POINTS[rk], order.size()):
		var part := str(order[i])
		var tbl := part
		if part == "head":
			match grp:
				"axe":
					tbl = "head_axe"
				"blunt":
					tbl = "head_" + ("hammer" if shape == "hammer" else ("club" if shape == "club" else "mace"))
				"pole":
					if str(look.get("head", "leaf")) not in ["leaf", "spike", "cone"]:
						tbl = "lugs"  # 미늘창·언월도·삼지창은 바탕 머리 그대로 — 머리 아래 날개
						part = "lugs"
					else:
						tbl = "head_pole"
		var v := _pick(tbl, theme, h >> (i * 3))
		if v != "":
			out[part] = v
	# 이름이 부품을 말하면 그것 먼저(뿔 투구 = 뿔, 가시 뼈 투구 = 가시 …) — 등급이 부품을 하나 이상 줄 때
	if rk > 0:
		var nm := (item_id + " " + str(entry.get("name", {}).get("en", "") if entry.get("name") is Dictionary else "")).to_lower()
		for hint: Array in NAME_HINTS:
			if nm.contains(str(hint[0])) and (out.has(str(hint[1])) or i_first(order) == str(hint[1])):
				out[str(hint[1])] = str(hint[2])
	# 모자·두건·가면에는 투구 장식 대신 어울리는 것: 모자 = 깃털, 두건 = 뿔·사슴뿔·가시만(나머지는 뿔), 얼굴 가리개는 투구만
	if grp == "head":
		var hs := str(look.get("shape", ""))
		if hs == "hat":
			for k: String in ["crest", "crest2"]:
				if out.has(k):
					out[k] = "plume"
		elif hs in ["hood", "mask", "circlet", "headband"]:
			for k: String in ["crest", "crest2"]:
				if out.has(k) and out[k] not in ["horns", "antlers", "spikes"]:
					out[k] = "crown" if hs == "circlet" else "horns"
	# 가벼운 갑옷(천·가죽)은 어깨 = 망토 어깨(mantle)·짧은 망토, 무늬 판 대신 천 자락
	if grp == "armor" and str(look.get("material", "")) in ["mat_cloth", "mat_leather", "mat_hide"]:
		if out.get("pauldron", "") in ["round_big", "layered"]:
			out["pauldron"] = "mantle"
		if out.get("tasset", "") == "plates":
			out["tasset"] = "tabard"
	return out
