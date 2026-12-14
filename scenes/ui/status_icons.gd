extends RefCounted
## 파티 초상 옆 상태 아이콘(감사 P1 — BG3: 상태 이름·남은 턴 풀이, 집중 표시).
## entries()는 그림 없이 목록만 만든다(테스트용), column()이 아이콘 줄을 만든다.

const UiText := preload("res://scenes/ui/ui_text.gd")

## 상태 → 아이콘: 상태 데이터 icon(assets/statuses/<icon>.webp — 2026-12-14 상태마다 하나, BG3식). 없으면 debuff.
const FALLBACK_ICON := "debuff"
const CONCENTRATION_ICON := "seal"
const MAX_ICONS := 5

const TEXT := {
	"turns_left": {"ko": "%d턴 남음", "en": "%d turns left"},
	"until_removed": {"ko": "풀릴 때까지", "en": "Until removed"},
	"concentrating": {"ko": "집중: %s", "en": "Concentrating: %s"},
}


static func _t(key: String) -> String:
	return TEXT[key].get(UiText.lang, TEXT[key]["en"])


static func _turns(n: int) -> String:
	return _t("turns_left") % n if n > 0 else _t("until_removed")


## [{id, icon, tip}] — 집중이 맨 앞(BG3처럼 눈에 띄게), 그다음 상태들.
static func entries(c: Node) -> Array:
	var out: Array = []
	if not c.concentration.is_empty():
		var sid := str(c.concentration.get("id", ""))
		var sp: Dictionary = RulesDB.get_entry("spell", sid)
		var nm: String = UiText.name_of(sp["name"]) if sp.has("name") else sid
		out.append({"id": "concentration", "icon": CONCENTRATION_ICON,
			"tip": "%s\n%s" % [_t("concentrating") % nm, _turns(int(c.concentration.get("turns_left", -1)))]})
	for inst: Dictionary in c.conditions:
		if out.size() >= MAX_ICONS:
			break
		var id := str(inst["id"])
		var def: Dictionary = RulesDB.get_entry("condition", id)
		var nm: String = UiText.name_of(def["name"]) if def.has("name") else id
		out.append({"id": id, "icon": str(def.get("icon", FALLBACK_ICON)), "tip": "%s\n%s" % [nm, _turns(int(inst.get("turns_left", -1)))]})
	return out


## 상태 아이콘 그림(없으면 null) — 대상 막대·캐릭터 창 상태 줄도 같은 그림(BG3식).
static func texture(condition_id: String) -> Texture2D:
	var ic := str(RulesDB.get_entry("condition", condition_id).get("icon", FALLBACK_ICON))
	var path := "res://assets/statuses/%s.webp" % ic
	return load(path) if ResourceLoader.exists(path) else null


## 아이콘 하나(TextureRect, size 정사각). 그림이 없으면 null.
static func icon_rect(condition_id: String, size: float, mat: Material = null) -> TextureRect:
	var tex := texture(condition_id)
	if tex == null:
		return null
	var r := TextureRect.new()
	r.texture = tex
	r.custom_minimum_size = Vector2(size, size)
	r.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	r.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if mat != null:
		r.material = mat
	return r


## 화면이 다시 그릴지 가를 서명.
static func sig(c: Node) -> Array:
	return entries(c).map(func(e: Dictionary) -> String: return e["tip"])


static func column(c: Node, icon_material: Material) -> VBoxContainer:
	var icons := VBoxContainer.new()
	icons.add_theme_constant_override("separation", 2)
	for e: Dictionary in entries(c):
		var path := "res://assets/statuses/%s.webp" % e["icon"]
		if not ResourceLoader.exists(path):
			continue
		var ic := TextureRect.new()
		ic.texture = load(path)
		ic.custom_minimum_size = Vector2(18, 18)
		ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		ic.material = icon_material
		ic.tooltip_text = e["tip"]
		icons.add_child(ic)
	return icons
