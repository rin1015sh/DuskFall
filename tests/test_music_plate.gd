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
				assert_true(RulesDB.has_entry("cutscene", b), at)
			else:
				assert_true(RulesDB.get_entry("dialogue", a).get("nodes", []).any(func(n: Dictionary) -> bool: return n["id"] == b), at)
	var w := {"heard": {"plate_ending": true}}
	assert_true(Plate.due(w, "last_bell:greet").is_empty(), "본 그림은 다시 뜨지 않는다")


func test_plate_files_are_right_size() -> void:
	for p: Dictionary in RulesDB.entries_ro("plate"):
		if ResourceLoader.exists(Plate.file_of(p["id"])):
			assert_eq((load(Plate.file_of(p["id"])) as Texture2D).get_size(), Vector2(640, 480), p["id"])


func test_shake_setting() -> void:
	var fx: Node = own(load("res://scenes/battle/vfx.gd").new())
	var was := Settings.shake
	Settings.shake = 0.0
	fx.shake(0.1)
	assert_eq(fx.shake_offset(), Vector3.ZERO, "끄면 흔들리지 않는다")
	Settings.shake = was
