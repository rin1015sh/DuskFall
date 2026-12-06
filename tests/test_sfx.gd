extends "res://tests/test_case.gd"
## 효과음(오토로드 Sfx, data/rules/audio.json): 표의 파일이 다 있는지, 사건 → 소리 키 고르기, 겹침 거르기.
## 헤드리스라 소리는 내지 않고(muted) 친 키만 기록(played)한다.

const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")


func test_every_sound_file_exists() -> void:
	var sounds: Dictionary = Sfx.table.get("sounds", {})
	assert_true(sounds.size() >= 30, "소리 표가 읽혔다")
	for k: String in sounds:
		for f: String in sounds[k]["files"]:
			assert_true(ResourceLoader.exists(Sfx.AUDIO_DIR + f + ".ogg"), "%s: 파일 %s 없음" % [k, f])
	for tbl: String in ["damage", "steps"]:
		for k: String in Sfx.table[tbl]:
			assert_true(Sfx.has_sound(str(Sfx.table[tbl][k])), "%s.%s → 모르는 소리 키" % [tbl, k])


func test_damage_keys() -> void:
	assert_eq(Sfx.damage_key("slashing"), "hit_slash")
	assert_eq(Sfx.damage_key("piercing"), "hit_pierce")
	assert_eq(Sfx.damage_key("fire"), "fire")
	assert_eq(Sfx.damage_key("slashing", true), "hit_crit", "치명타는 무거운 타격 하나")
	assert_eq(Sfx.damage_key("모르는 종류"), "hit_blunt", "모르면 둔탁한 타격")
	for dt: String in ["acid", "bludgeoning", "cold", "fire", "force", "lightning", "necrotic", "piercing", "poison", "psychic", "radiant", "slashing", "thunder"]:
		assert_true(Sfx.table["damage"].has(dt), "피해 종류 %s 소리" % dt)


func test_step_keys_surface_first() -> void:
	assert_eq(Sfx.step_key("grass"), "step_grass")
	assert_eq(Sfx.step_key("wood"), "step_wood")
	assert_eq(Sfx.step_key("grass", "water"), "step_water", "물 표면이 바닥 재질보다 먼저")
	assert_eq(Sfx.step_key("stone", "oil"), "step_stone", "소리 없는 표면은 바닥대로")
	for m: String in RulesDB.ids("material"):
		assert_true(Sfx.table["steps"].has(m), "재질 %s 발걸음" % m)


func test_pickup_keys() -> void:
	assert_eq(Sfx.pickup_key(["gold"]), "coin")
	var rare := ""
	var common := ""
	for kind: String in ["item", "weapon", "armor"]:
		for id: String in RulesDB.ids(kind):
			var r := str(RulesDB.get_entry(kind, id).get("rarity", ""))
			if rare == "" and r == "rare":
				rare = id
			if common == "" and r == "common":
				common = id
	assert_eq(Sfx.pickup_key([common]), "item_pick")
	if rare != "":
		assert_eq(Sfx.pickup_key([common, "gold", rare]), "treasure", "희귀 이상이 하나라도 있으면 보물")


func test_boss_combat_start() -> void:
	var g: Node = own(MonsterFactory.spawn("goblin_warrior"))
	assert_eq(Sfx.combat_start_key([g]), "combat_start")
	var boss_id := ""
	for id: String in RulesDB.ids("monster"):
		if str(RulesDB.get_entry("monster", id).get("xp_category", "")) == "boss":
			boss_id = id
			break
	assert_true(boss_id != "", "보스 몬스터가 있다")
	var b: Node = own(MonsterFactory.spawn(boss_id))
	assert_eq(Sfx.combat_start_key([g, b]), "boss_start")
	b.dead = true
	assert_eq(Sfx.combat_start_key([g, b]), "combat_start", "죽은 보스는 세지 않는다")


func test_dedupe_same_frame() -> void:
	Sfx.played.clear()
	Sfx._last.clear()
	assert_eq(Sfx.play("hit_slash"), "hit_slash")
	assert_eq(Sfx.play("hit_slash"), "", "같은 순간 같은 소리는 한 번(범위 주문 여러 대상)")
	assert_eq(Sfx.play("miss"), "miss", "다른 소리는 겹쳐도 된다")
	assert_eq(Sfx.play("없는 키"), "")
	assert_eq(Sfx.played, ["hit_slash", "miss"])
