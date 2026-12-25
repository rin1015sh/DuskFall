extends RefCounted
## 장비 등급·주제·바탕 모양(표현 데이터, 규칙과 무관): 이름 낱말로 주제(불·서리·그림자…)와 머리·손·발·망토의 바탕 모양을 정한다.
## 실제 모양·재질·색은 아이템마다 손으로 정한 디자인(gear_design.gd — data/rules/gear_designs.json). 2026-12-25 전에는 여기서
## 등급마다 크기 배율과 떠 있는 장식을 붙였으나 모두 뺐다(docs/art/GEAR_DESIGN.md).

const RANK := {"common": 0, "uncommon": 1, "rare": 2, "very_rare": 3, "legendary": 4}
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
## 갑옷 계열(바탕 갑옷 id → 계열): 초상·소리가 갑옷 종류를 묻는 이름
const ARMOR_FAMILY := {
	"padded_armor": "robe", "leather_armor": "leather", "studded_leather_armor": "leather", "hide_armor": "hide",
	"chain_shirt": "medium", "scale_mail": "medium", "breastplate": "medium", "half_plate_armor": "medium",
	"ring_mail": "heavy", "chain_mail": "heavy", "splint_armor": "heavy", "plate_armor": "heavy",
}
## 머리·손·발·망토 아이템에 바탕 모양이 없으면(마법 장비 대부분) 이름 낱말로 바탕을 만든다
const HEAD_WORDS := [["greathelm", "greathelm"], ["helm", "helmet"], ["hood", "hood"], ["cowl", "hood"], ["hat", "hat"],
	["diadem", "circlet"], ["circlet", "circlet"], ["crown", "circlet"], ["mask", "mask"], ["headband", "headband"], ["cap", "helmet"]]
const HANDS_WORDS := [["gauntlet", "gauntlets"], ["wraps", "wraps"], ["bracer", "bracers"], ["hands", "wraps"]]
const FEET_WORDS := [["greaves", "greaves"], ["slipper", "shoes"], ["shoes", "shoes"], ["striders", "boots"]]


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


## 등급·주제·계열(모양 부품은 gear_design.gd가 정한다)
static func form_for(item_id: String, look: Dictionary, entry: Dictionary) -> Dictionary:
	var nm: Variant = entry.get("name", {})
	var theme := theme_of(item_id, str(nm.get("en", "")) if nm is Dictionary else "")
	var out := {"rank": rank_of(str(entry.get("rarity", "common"))), "theme": theme, "accent": THEME_COL[theme]}
	var base := str(look.get("id", "")).trim_prefix("look_")
	if look.has("cover") and ARMOR_FAMILY.has(base):
		out["base"] = base
		out["family"] = ARMOR_FAMILY[base]
	return out
