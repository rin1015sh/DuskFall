extends RefCounted
## 캡처·연출 점검용 실행 인자(--cam·--do·--actor·--place·--shots).
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const V := preload("res://scenes/battle/view3d.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")

var s: BattleScene


func _init(scene: BattleScene) -> void:
	s = scene


## 캡처용: --cam=x,y면 그 칸을 보고 따라가지 않는다(--zoom=배율)
func _apply_cam_arg() -> void:
	if s.args.has("zoom"):
		s.cam_zoom = float(s.args["zoom"])
	if s.args.has("cam"):
		var cp: PackedStringArray = s.args["cam"].split(",")
		var cc := Vector2i(int(cp[0]), int(cp[1]))
		s.follow = false
		s.cam_target = V.pos(cc, s.world["grid"].height(cc))
		s._apply_camera()


## 연출 점검용 행동(2026-12-05): --do=<move|attack|spell:id|monster:행동 id>@x,y [--do_dice=n,n,...] [--do_by=생물 이름] — do_at 프레임에 실행하고
## 판정 기록(굴림 로그)을 출력한다. 연출(타격 효과·피해 숫자·피격 동작)이 판정과 맞는지 --shots로 시간 순서대로 찍어 본다.
func _capture_do() -> void:
	var spec: PackedStringArray = str(s.args["do"]).split("@")
	var xy: PackedStringArray = spec[1].split(",")
	_capture_actor()
	s.selected.reset_turn()
	if s.args.has("do_bow"):  # 시험: --do_bow=<무기 id> 원거리 세트에 쥐여 줌(시작 장비에 활이 없는 캐릭터로 act:ranged_attack 볼 때)
		s.selected.weapon_sets["ranged"] = {"main": str(s.args["do_bow"])}
	for id: String in str(s.args.get("give", "")).split(",", false):  # --give는 처음 고른 캐릭터에게 — 행동하는 캐릭터(--do_by)에게도 하나
		if int(s.selected.inventory.get(id, 0)) <= 0:
			preload("res://scripts/rules/interact.gd").give(s.world, id, 1, s.selected)
	s.mode = spec[0]
	if s.args.has("do_dice"):
		var vals: Array = []
		for v: String in str(s.args["do_dice"]).split(","):
			vals.append(int(v))
		Dice.force(vals)
	var before: int = Dice.roll_log.size()
	var cell := Vector2i(int(xy[0]), int(xy[1]))
	if spec[0].begins_with("omen:"):  # 우두머리의 예고 공격(boss.gd): --do=omen:<몬스터 id>@0,0 — 차례가 될 때까지 턴을 연다. id 뒤에 !를 붙이면 떨어지는 것까지
		_capture_omen(spec[0].trim_prefix("omen:"))
	elif spec[0].begins_with("monster:"):  # 몬스터 행동(숨결 등 — --monster로 놓은 몬스터, --do_by=goblin_a): monster:<행동 id>@대상 칸
		var res: Dictionary = Combat.monster_action(s.world, s.selected, spec[0].trim_prefix("monster:"), s.world["grid"].creature_at(cell))
		print("몬스터 행동: ", res.get("reason", "ok") if not res.get("ok", false) else "ok")
	elif spec[0].begins_with("act:"):  # 행동 키(아이템 — act:throw_item:<id>·act:drink:<id>, --give로 쥐여 줌)
		s.act_ui._act_execute(spec[0].trim_prefix("act:"), cell)
	else:
		if spec[0].begins_with("spell:"):  # 캡처용: 모르는 주문은 가르쳐 주고, 그래도 못 쓰면 까닭을 찍는다(사거리·슬롯 등)
			if not s.selected.spells.has(spec[0].trim_prefix("spell:")):
				s.selected.spells.append(spec[0].trim_prefix("spell:"))
			var why := Spellcasting.can_cast(s.world, s.selected, spec[0].trim_prefix("spell:"), cell)
			if why != "":
				print("주문 못 씀: ", why)
		s.act_ui._execute(cell)
	for r: Dictionary in Dice.roll_log.slice(before):
		print("판정: ", str(r.get("text", r)))


func _capture_omen(id: String) -> void:
	const Boss := preload("res://scripts/rules/boss.gd")
	for m: Node in s.world["grid"].creatures():
		if str(m.get_meta("monster", {}).get("id", "")) == id.trim_suffix("!"):
			for i in 6:
				Boss.turn_start(s.world, m)
				if not Boss.omen_cells(s.world).is_empty():
					break
			if id.ends_with("!"):
				Boss.turn_start(s.world, m)
			print("예고: ", Boss.omen_cells(s.world).keys())


func _capture_actor() -> void:
	if s.args.has("do_by"):
		for o: Node in s.party + s.foes:
			if o.name == s.args["do_by"]:
				s.selected = o
	if s.selected == null:
		s.selected = s.party[0]


## 시험: --state=상태,상태 [--do_at=프레임] 규칙 상태를 실제로 건다(파티 순서대로 하나씩 — 상태 자세 확인용, 2026-12-23).
func _capture_state() -> void:
	var ids := str(s.args["state"]).split(",", false)
	for i in mini(ids.size(), s.party.size()):
		s.party[i].apply_condition(ids[i], 10)
	s._refresh()


func _capture_place() -> void:
	_capture_actor()
	var fp: PackedStringArray = str(s.args["do_from"]).split(",")
	s.world["grid"].move_creature(s.selected, Vector2i(int(fp[0]), int(fp[1])))
	if s.views.has(s.selected):
		s.views[s.selected].sync()
	if s.args.has("do_foe"):  # 시험: --do_foe=<이름>@x,y 맞을 쪽도 옮긴다(몬스터 행동 볼 때)
		var fe: PackedStringArray = str(s.args["do_foe"]).split("@")
		var fc: PackedStringArray = fe[1].split(",")
		for o: Node in s.party + s.foes:
			if o.name == fe[0]:
				s.world["grid"].move_creature(o, Vector2i(int(fc[0]), int(fc[1])))
				s.views[o].sync()


func _save_sheet(path: String) -> void:
	var w := 0
	var h := 0
	var k := float(s.args.get("sheet_scale", "0.5"))
	var imgs: Array = []
	for im: Image in s._shot_frames:
		var c := im.duplicate()
		c.resize(int(im.get_width() * k), int(im.get_height() * k), Image.INTERPOLATE_BILINEAR)
		imgs.append(c)
		w += c.get_width()
		h = maxi(h, c.get_height())
	var sheet := Image.create(w, h, false, imgs[0].get_format())
	var x := 0
	for c: Image in imgs:
		sheet.blit_rect(c, Rect2i(Vector2i.ZERO, c.get_size()), Vector2i(x, 0))
		x += c.get_width()
	sheet.save_png(path)


## 시험: --recruit=id,id 맵의 그 인물을 영입한 채로 시작(동료 대화 확인용 — 2026-12-15).
func _capture_recruit() -> void:
	for id: String in str(s.args["recruit"]).split(",", false):
		for c: Node in s.world["grid"].creatures():
			if str(c.name) == id:
				preload("res://scripts/rules/progression.gd").recruit(s.world, c)


## 시험: --roll=before|adv|win|fail|nat20|nat1|anim [--roll_line=<고른 말>] 판정 창. adv = 유리 + 곁에서 걸어 줄 도움, anim = 구르는 연출(--fixed-fps 30 --shots=…, 유리는 --roll_adv).
func _capture_roll(kind: String) -> void:
	var c: Node = s.selected
	var help := {}
	if kind == "adv" or s.args.has("roll_adv"):
		help = {"advantage": ["-"], "why": [{"good": true, "text": {"ko": "곁에서 봐 둔 버릇", "en": "You know the tell"}}]}
	if kind == "adv":
		for o: Node in s.world["party"]:
			o.spells.append_array(["guidance", "enhance_ability"])
	s.dialog_ui._visible_roll(c, "dex", "sleight_of_hand", 15, str(s.args.get("roll_line", "")), func(_r: Dictionary) -> void: pass, help)
	var force: Dictionary = {"win": [14, 9], "fail": [3, 2], "nat20": [20, 6], "nat1": [1, 1], "anim": [17, 5]}
	if not force.has(kind):
		return
	Dice.force(force[kind])
	s.world["inspiration"] = 1
	s.roll_panel.roll()


## 시험: --talk_mate=<동료 id> [--talk_at=프레임] [--talk_pick=0,1] 그 동료를 누른 것처럼(캠프에서 동료 대화 — --camp와 함께), 선택지를 차례로 고름.
func _capture_talk() -> void:
	for c: Node in s.world.get("party", []) + s.world.get("roster", []):
		if str(c.name) == str(s.args["talk_mate"]):
			var cell: Vector2i = s.world["grid"].cell_of(c)
			var a: Dictionary = s.explore_ui._explore_action(cell)
			print("talk_mate: ", a.get("kind", ""), " ", a.get("dialogue", ""))
			s.explore_ui._explore_execute(cell)
			for k: String in str(s.args.get("talk_pick", "")).split(",", false):  # --talk_pick=0,1 보이는 선택지를 차례로 고름
				if s.dlg != null and not s.dlg.finished:
					s.dialog_ui._finish_choice(s.dlg.options()[int(k)]["index"], {})
			print("talk_mate after: party=", s.world["party"].map(func(c: Node) -> String: return str(c.name)), " selected=", s.selected.name)

