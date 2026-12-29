extends "res://tests/test_case.gd"
## 음악 자리(music.gd)·장면 일러스트 자리(plate_view.gd)·화면 흔들림 설정(2026-12-25, 기획서 6-11·8-5)

const Music := preload("res://scenes/audio/music.gd")
const Plate := preload("res://scenes/ui/plate_view.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")


func test_cue_follows_the_world() -> void:
	var w := make_world(["....", "...."])
	var c := make_creature({"name": "hero", "team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	assert_eq(Music.cue_for(w, c), "explore")
	c.sneaking = true
	assert_eq(Music.cue_for(w, c), "stealth")
	w["at_camp"] = true
	assert_eq(Music.cue_for(w, c), "camp")
	var foe := make_creature({"name": "foe", "team": "enemy"})
	w["grid"].place(foe, Vector2i(2, 0))
	w["turns"].order = [c, foe]
	w["turns"].in_combat = true
	assert_eq(Music.cue_for(w, c), "battle")
	foe.set_meta("monster", {"xp_category": "boss"})
	assert_eq(Music.cue_for(w, c), "boss")
	w["turns"].in_combat = false
	w["at_camp"] = false
	c.sneaking = false
	w["map_id"] = "calledan"
	assert_eq(Music.cue_for(w, c), "calledan", "맵이 자리를 바꾼다")


func test_every_map_cue_exists() -> void:
	var cues: Dictionary = RulesDB.get_entry("audio", "audio")["music"]["cues"]
	for m: Dictionary in RulesDB.entries_ro("map"):
		for k: String in m.get("art", {}).get("music", {}):
			assert_true(cues.has(k) and cues.has(m["art"]["music"][k]), "%s: %s" % [m["id"], k])


func test_plate_seats_exist() -> void:
	for p: Dictionary in RulesDB.entries_ro("plate"):
		for at: String in p["at"]:
			var a := at.get_slice(":", 0)
			var b := at.get_slice(":", 1)
			if a == "cutscene":
				var steps: Array = RulesDB.get_entry("cutscene", b).get("steps", [])
				assert_true(steps.any(func(st: Dictionary) -> bool: return st.get("plate", "") == p["id"]), at)
			else:
				assert_true(RulesDB.get_entry("dialogue", a).get("nodes", []).any(func(n: Dictionary) -> bool: return n["id"] == b), at)
	var w := {"heard": {"plate_ending": true}}
	assert_true(Plate.due(w, "last_bell:greet").is_empty(), "본 그림은 다시 뜨지 않는다")


func test_plate_files_are_right_size() -> void:
	for p: Dictionary in RulesDB.entries_ro("plate"):
		if ResourceLoader.exists(Plate.file_of(p["id"])):
			assert_eq((load(Plate.file_of(p["id"])) as Texture2D).get_size(), Plate.SIZE, p["id"])


## 인형 자리: 대화창에 가리지 않고, 있는 동작만. 떠다니는 것·걷는 자리도 있는 이름만
func test_plate_cast_and_air() -> void:
	var anims: Dictionary = preload("res://scripts/rules/cutout.gd").template("medium")["doll_anims"]
	for p: Dictionary in RulesDB.entries_ro("plate"):
		if p.has("air"):
			assert_true(preload("res://scenes/ui/plate_air.gd").has_kind(p["air"]), p["id"])
		for at: String in p.get("off", []):
			assert_true(RulesDB.has_entry("dialogue", at.get_slice(":", 0)), at)
		var alt: Dictionary = p.get("stand_in", {})  # 원화가 오기 전에 쓰는 배경과 인형
		for k: String in ["image", "front"]:
			if alt.has(k):
				assert_eq((load(alt[k]) as Texture2D).get_size(), Plate.SIZE, alt[k])
		for c: Dictionary in p.get("cast", []) + alt.get("cast", []):
			assert_false(Plate.TALK.has_point(Vector2(c["at"][0], c["at"][1])), "%s: 대화창이 %s를 가린다" % [p["id"], c["who"]])
			assert_true(Rect2(Vector2.ZERO, Plate.SIZE).has_point(Vector2(c["at"][0], c["at"][1])), p["id"])
			assert_true(anims.has(c.get("anim", "idle")), p["id"])
	for d: Dictionary in RulesDB.entries_ro("cutscene"):
		for st: Dictionary in d["steps"]:
			if st.get("plate", "") != "":
				assert_true("cutscene:" + str(d["id"]) in RulesDB.get_entry("plate", st["plate"]).get("at", []), "%s → %s" % [d["id"], st["plate"]])


## 그림 위에 서는 사람: 주인공·차례·이름. 죽었거나 없으면 빈자리
func test_plate_actor() -> void:
	var a := make_creature({"team": "party"})
	var b := make_creature({"team": "party"})
	b.set_meta("story_id", "torvan")
	var w := {"party": [a, b]}
	assert_eq(Plate.actor(w, "leader"), a)
	assert_eq(Plate.actor(w, "party1"), b)
	assert_eq(Plate.actor(w, "torvan"), b)
	assert_eq(Plate.actor(w, "party2"), null)
	assert_eq(Plate.actor(w, "isern"), null)
	b.dead = true
	assert_eq(Plate.actor(w, "party1"), null)


## 우두머리마다 등장 한 줄과 있는 동작(scene_boss.gd)
func test_every_boss_has_an_intro() -> void:
	var anims: Dictionary = preload("res://scripts/rules/cutout.gd").template("medium")["doll_anims"]
	for m: Dictionary in RulesDB.entries_ro("monster"):
		if str(m.get("xp_category", "")) in ["boss", "miniboss"]:
			assert_true(RulesDB.has_entry("boss_intro", m["id"]), m["id"])
	for d: Dictionary in RulesDB.entries_ro("boss_intro"):
		assert_true(RulesDB.has_entry("monster", d["id"]), d["id"])
		assert_true(anims.has(d["motion"]) or d["motion"] == "attack_bite", "%s: %s" % [d["id"], d["motion"]])


func test_shake_setting() -> void:
	var fx: Node = own(load("res://scenes/battle/vfx.gd").new())
	var was := Settings.shake
	Settings.shake = 0.0
	fx.shake(0.1)
	assert_eq(fx.shake_offset(), Vector3.ZERO, "끄면 흔들리지 않는다")
	Settings.shake = was
