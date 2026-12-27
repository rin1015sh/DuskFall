extends RefCounted
## 화면 위 턴 순서 초상 줄(BG3) — battle_scene에서 뗐다(2026-12-12).
## 지금 차례 묶음은 금테·크게, 다음 라운드에 합류할 생물(TurnManager.pending)은 흐리게 뒤에 '다음 라운드'(감사 P3).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ActorView := preload("res://scenes/battle/actor_view.gd")
const HpBar := preload("res://scenes/ui/hp_bar.gd")

const TEXT := {
	"joins_next": {"ko": "다음 라운드 합류", "en": "Joins next round"},
}


static func fill(box: Container, tm: Node) -> void:
	for ch in box.get_children():
		ch.queue_free()
	var cur: Array = tm.current_group()
	for c: Node in tm.order:
		if not c.dead:
			box.add_child(portrait(c, c in cur))
	var waiting: Array = tm.pending().filter(func(c: Node) -> bool: return is_instance_valid(c) and not c.dead)
	if waiting.is_empty():
		return
	var sep := VSeparator.new()
	sep.add_theme_constant_override("separation", 10)
	box.add_child(sep)
	for c: Node in waiting:
		var p := portrait(c, false)
		p.modulate = Color(1, 1, 1, 0.55)  # 아직 순서에 없다
		p.tooltip_text = "%s — %s" % [c.label(), UiText.name_of(TEXT["joins_next"])]
		box.add_child(p)


## 줄이 바뀌었는가 재는 서명(같으면 다시 만들지 않는다 — 렉 줄이기 2026-12-07).
static func sig(tm: Node, tex_sig: Callable) -> String:
	var parts: Array = [ActorView.reveal_hp, UiText.lang]
	var cur: Array = tm.current_group()
	for c: Node in tm.order:
		if c.dead:
			continue
		parts.append([c.get_instance_id(), c in cur, c.team, c.hp, c.hp_max, c.temp_hp if c.get("temp_hp") != null else 0, c.initiative, c.label(), tex_sig.call(S.face_tex(c))])
	for c: Node in tm.pending():
		if is_instance_valid(c) and not c.dead:
			parts.append(["wait", c.get_instance_id(), c.hp, c.label()])
	return var_to_str(parts)


static func portrait(c: Node, current: bool) -> Control:
	var p := PanelContainer.new()
	var sb := S.panel(8, S.GOLD if current else S.BRONZE_DARK, S.BG_DEEP, 2 if current else 1)
	sb.set_content_margin_all(2)
	sb.shadow_size = 6 if current else 2
	if current:
		sb.shadow_color = Color(S.GOLD, 0.35)
	p.add_theme_stylebox_override("panel", sb)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	p.add_child(v)
	var tr := TextureRect.new()
	tr.texture = S.face_tex(c)
	S.crisp(tr)
	var k := 1.18 if current else 1.0
	tr.custom_minimum_size = Vector2(42, 46) * k
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	if c.has_condition("name_taken"):
		tr.modulate = Color(0.5, 0.54, 0.64, 0.55)
	v.add_child(tr)
	var bar := hp_bar(c, S.HP_ALLY if c.team == "party" else S.HP_ENEMY, Vector2(42 * k, 5))
	bar.visible = c.team == "party" or ActorView.reveal_hp  # BG3: 적 HP는 마우스를 올렸을 때만(대상 막대)
	v.add_child(bar)
	p.tooltip_text = "%s  HP %d/%d  (%d)" % [c.label(), c.hp, c.hp_max, c.initiative] if c.team == "party" else "%s  (%d)" % [c.label(), c.initiative]
	return p


## 따라오는 HP 막대(scenes/ui/hp_bar.gd) — 턴 순서 줄·파티 카드 공용.
static func hp_bar(c: Node, col: Color, sz: Vector2) -> Control:
	var bar: Control = HpBar.new()
	bar.creature = c
	bar.color = col
	bar.custom_minimum_size = sz
	bar.size = sz
	return bar
