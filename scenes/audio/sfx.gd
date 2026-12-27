extends Node
## 효과음(표현 계층 — 오토로드 Sfx). 규칙 엔진은 소리를 모른다: vfx·battle_scene·창이 판정 결과를 보고 부른다.
## 표는 data/rules/audio.json(키 → 파일, 사건 → 키). 같은 키는 dedupe_sec 안에 한 번만(범위 주문 여러 대상),
## 높이는 ±pitch_jitter로 흔들어 반복이 덜 거슬리게. 버스 SFX·UI·Steps·Ambience(크기는 표 buses).
## 시험: played(최근 친 키 목록)로 무엇을 골랐는지 본다. muted = true면 소리는 안 내고 기록만.

const AUDIO_DIR := "res://assets/audio/"
const BUS_NAMES := {"sfx": "SFX", "ui": "UI", "steps": "Steps", "ambience": "Ambience", "music": "Music"}
const Music := preload("res://scenes/audio/music.gd")

var table: Dictionary = {}
var muted := false
var log_keys := false  # --sfx_log: 친 키를 출력(연결 확인용)
var played: Array = []  # 시험·캡처용 — 친 키(최근 64개)
var _streams: Dictionary = {}  # 파일 경로 → AudioStream
var _turn: Dictionary = {}  # 키 → 다음에 칠 파일 번호(번갈아)
var _last: Dictionary = {}  # 키 → 마지막으로 친 시각(초)
var _pool: Array = []
var _next := 0
var _amb: AudioStreamPlayer
var _amb_key := ""
var music: Node  # 배경 음악(music.gd)


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS  # 히트스톱(time_scale) 중에도 소리는 이어진다
	table = RulesDB.get_entry("audio", "audio") if RulesDB.has_entry("audio", "audio") else {}
	muted = DisplayServer.get_name() == "headless"
	log_keys = "--sfx_log" in OS.get_cmdline_user_args()
	for k: String in BUS_NAMES:
		var bn: String = BUS_NAMES[k]
		if AudioServer.get_bus_index(bn) < 0:
			AudioServer.add_bus()
			var i := AudioServer.bus_count - 1
			AudioServer.set_bus_name(i, bn)
			AudioServer.set_bus_send(i, "Master")
		AudioServer.set_bus_volume_db(AudioServer.get_bus_index(bn), float(table.get("buses", {}).get(k, 0.0)))
	for i in int(table.get("voices", 12)):
		var p := AudioStreamPlayer.new()
		add_child(p)
		_pool.append(p)
	_amb = AudioStreamPlayer.new()
	_amb.bus = BUS_NAMES["ambience"]
	add_child(_amb)
	music = Music.new()
	add_child(music)
	# 모든 버튼: 누르면 짧은 딸깍(창·단축 막대·메뉴 — 따로 소리를 내는 버튼은 meta sfx = "" 또는 다른 키)
	get_tree().node_added.connect(_on_node_added)


func _on_node_added(n: Node) -> void:
	if n is BaseButton:
		(n as BaseButton).pressed.connect(func() -> void:
			if is_instance_valid(n):
				var k: String = str(n.get_meta("sfx", "ui_click"))
				if k != "":
					play(k))


func has_sound(key: String) -> bool:
	return table.get("sounds", {}).has(key)


## 키 하나를 친다. opts: delay(초 — 그때 친다, 겹침 거르기도 그때), db(더함). 친 키를 돌려준다(없으면 "" — 표에 없거나 방금 친 키).
## 연출과 박자를 맞출 때는 vfx._later(초, ...)로 부른다(효과 시계 — 히트스톱·캡처 고정 시계를 따른다).
func play(key: String, opts: Dictionary = {}) -> String:
	var s: Dictionary = table.get("sounds", {}).get(key, {})
	if s.is_empty():
		return ""
	if float(opts.get("delay", 0.0)) > 0.0:
		var o2 := opts.duplicate()
		o2.erase("delay")
		get_tree().create_timer(float(opts["delay"]), true, false, true).timeout.connect(func() -> void: play(key, o2))
		return key
	var now := Time.get_ticks_msec() / 1000.0
	if now - float(_last.get(key, -10.0)) < float(table.get("dedupe_sec", 0.06)):
		if log_keys:
			print("[sfx-dedupe] %s" % key)
		return ""
	_last[key] = now
	played.append(key)
	if log_keys:
		print("[sfx] %.2f %s" % [now, key])
	if played.size() > 64:
		played.pop_front()
	if muted:
		return key
	var files: Array = s.get("files", [])
	if s.get("sequence", false):
		var t := 0.0
		for f: String in files:
			_emit(f, s, t, opts)
			var st := _stream(f)
			t += st.get_length() * 0.85 if st != null else 0.5
		return key
	var i: int = int(_turn.get(key, 0)) % maxi(files.size(), 1)
	_turn[key] = i + 1
	if not files.is_empty():
		_emit(files[i], s, 0.0, opts)
	return key


func _emit(file: String, s: Dictionary, delay: float, opts: Dictionary) -> void:
	var st := _stream(file)
	if st == null:
		return
	if delay > 0.0:
		get_tree().create_timer(delay, true, false, true).timeout.connect(func() -> void: _emit(file, s, 0.0, opts))
		return
	var p: AudioStreamPlayer = _pool[_next]
	_next = (_next + 1) % _pool.size()
	p.stream = st
	p.bus = BUS_NAMES.get(str(s.get("bus", "sfx")), "SFX")
	p.volume_db = float(s.get("db", 0.0)) + float(opts.get("db", 0.0))
	var j := float(table.get("pitch_jitter", 0.05))
	p.pitch_scale = 1.0 + randf_range(-j, j)
	p.play()


func _stream(file: String) -> AudioStream:
	if not _streams.has(file):
		var path := AUDIO_DIR + file + ".ogg"
		_streams[file] = load(path) if ResourceLoader.exists(path) else null
	return _streams[file]


# ---------- 사건 → 키 (시험이 직접 부른다) ----------

## 피해 종류 → 타격음 키. 치명타는 무거운 타격 하나.
func damage_key(dtype: String, crit: bool = false) -> String:
	if crit:
		return "hit_crit"
	return str(table.get("damage", {}).get(dtype, "hit_blunt"))


## 칸 → 발걸음 키(표면이 먼저 — 물·진흙·얼음, 아니면 바닥 재질).
func step_key(material: String, surface: String = "") -> String:
	var st: Dictionary = table.get("steps", {})
	if surface != "" and st.has(surface):
		return st[surface]
	return str(st.get(material, "step_dirt"))


## 주운 것 → 키: 금화 = 동전, 희귀 이상 = 보물, 아니면 가벼운 줍기.
func pickup_key(items: Array) -> String:
	var best := "item_pick"
	for id: String in items:
		if id == "gold":
			best = "coin" if best == "item_pick" else best
			continue
		var e: Dictionary = {}
		for kind: String in ["item", "weapon", "armor"]:
			if RulesDB.has_entry(kind, id):
				e = RulesDB.get_entry(kind, id)
				break
		if str(e.get("rarity", "")) in table.get("treasure_rarity", []):
			best = "treasure"
	return best


## 전투에 보스(xp_category boss)가 있으면 보스 등장 소리.
func combat_start_key(foes: Array) -> String:
	for f: Variant in foes:
		if is_instance_valid(f) and f.has_meta("monster") and not f.dead:
			var m: Dictionary = f.get_meta("monster")
			if str(m.get("xp_category", "")) == "boss":
				return "boss_start"
	return "combat_start"


## 맵 환경음(맵 art.ambience = 소리 키, 없으면 끔).
func set_ambience(key: String) -> void:
	if key == _amb_key:
		return
	_amb_key = key
	_amb.stop()
	var s: Dictionary = table.get("sounds", {}).get(key, {})
	if s.is_empty() or muted:
		return
	var st := _stream(str(s["files"][0]))
	if st == null:
		return
	if st is AudioStreamOggVorbis:
		(st as AudioStreamOggVorbis).loop = true
	_amb.stream = st
	_amb.volume_db = float(s.get("db", 0.0))
	_amb.play()


## 온 소리를 죽였다가 되살린다(컷신 "hush" — 호박 평원으로 넘어오는 순간). UI 소리는 그대로.
func hush(on: bool) -> void:
	if last_silence:
		return  # 일곱째 종 뒤에는 컷신이 끝나도 소리가 돌아오지 않는다
	for k: String in ["sfx", "steps", "ambience", "music"]:
		AudioServer.set_bus_mute(AudioServer.get_bus_index(BUS_NAMES[k]), on)


## 일곱째 종의 침묵(2026-12-27): 마지막 종의 여운이 가시면 모든 소리(단추 소리까지)가 끊긴다. 밤이 온 결말에서만 풀벌레 한 마리로 돌아온다(epilogue_screen).
## 해를 붙든 결말은 끝까지 조용하다.
var last_silence := false
var _quiet_no := 0  # 여운을 기다리는 동안 판이 바뀌면 없던 일로


func fall_silent(after: float = 0.0) -> void:
	_quiet_no += 1
	var no := _quiet_no
	if after > 0.0:
		await get_tree().create_timer(after, true, false, true).timeout
		if no != _quiet_no:
			return
	last_silence = true
	_mute_all(true)


## 침묵을 거둔다. insects = 첫 풀벌레가 울고, 이어서 밤 들판이 운다
func end_silence(insects: bool = false) -> void:
	_quiet_no += 1
	if not last_silence:
		return
	last_silence = false
	_mute_all(false)
	if not insects:
		return
	set_ambience("")
	play("first_cricket")
	var no := _quiet_no
	await get_tree().create_timer(6.2, true, false, true).timeout
	if no == _quiet_no:
		set_ambience("amb_insects")


func _mute_all(on: bool) -> void:
	for k: String in BUS_NAMES:
		AudioServer.set_bus_mute(AudioServer.get_bus_index(BUS_NAMES[k]), on)
