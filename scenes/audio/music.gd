extends Node
## 배경 음악(2026-12-25, 기획서 6-11 — 틀만. 곡은 사용자가 고른다). Sfx의 자식(Sfx.music).
## 곡 자리는 audio.json `music.cues`(자리 → 곡 파일 이름 assets/audio/music/<이름>.ogg). 파일이 없으면 조용하다.
## 어느 자리인지는 세계를 0.2초마다 보고 정한다: 우두머리 > 전투 > 캠프 > 숨음 > 탐험(맵 art.music이 자리 이름을 바꿀 수 있다 — {"explore": "calledan"}).
## 플레이어 둘이 번갈아 겹쳐 바뀐다: 싸움으로 0.8초, 나머지 2초. 종이 울리면 1초 멎는다. 같은 곡이면 끊지 않는다.
## 웹은 첫 입력 전에는 소리를 못 낸다 — 엔진이 첫 입력 때 저절로 이어 준다(우리는 늘 틀어 둔다).

const BUS := "Music"
const DIR := "res://assets/audio/music/"
const FAST := 0.8
const SLOW := 2.0
const SILENT := -60.0

var scene: Node  # battle_scene(없으면 고정 자리 fixed)
var fixed := ""  # 메뉴·결말
var cue := ""    # 지금 자리(시험이 본다)
var track := ""  # 지금 곡 파일 이름
var _p: Array[AudioStreamPlayer] = []
var _on := 0
var _t := 0.0
var _tw: Tween


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	for i in 2:
		var a := AudioStreamPlayer.new()
		a.bus = BUS
		a.volume_db = SILENT
		add_child(a)
		_p.append(a)
	EventBus.on_bell.connect(func(_c: Dictionary) -> void: _hold())


func table() -> Dictionary:
	return get_parent().table.get("music", {})


func _process(dt: float) -> void:
	_t += dt
	if _t < 0.2:
		return
	_t = 0.0
	sync()


func sync() -> void:
	var want := fixed
	if want == "" and is_instance_valid(scene) and not scene.get("world").is_empty():
		want = cue_for(scene.get("world"), scene.get("selected"))
	if want == cue:
		return
	cue = want
	_play(str(table().get("cues", {}).get(cue, "")), FAST if cue in ["battle", "boss"] else SLOW)


## 이 세계에 어울리는 자리
static func cue_for(world: Dictionary, lead: Object) -> String:
	var over: Dictionary = RulesDB.get_entry("map", str(world.get("map_id", ""))).get("art", {}).get("music", {})
	var key := "explore"
	if world.get("turns") != null and world["turns"].in_combat:
		key = "battle"
		for c: Object in world["turns"].order:
			if c.team == "enemy" and not c.dead and str(c.get_meta("monster", {}).get("xp_category", "")) == "boss":
				key = "boss"
	elif world.get("at_camp", false):
		key = "camp"
	elif is_instance_valid(lead) and lead.sneaking:
		key = "stealth"
	return str(over.get(key, key))


func _play(file: String, sec: float) -> void:
	if file == track:
		return
	track = file
	var path := DIR + file + ".ogg"
	var st: AudioStream = load(path) if file != "" and ResourceLoader.exists(path) else null
	if get_parent().muted:
		return
	if _tw != null:
		_tw.kill()
	_tw = create_tween().set_parallel(true)
	var old := _p[_on]
	_on = 1 - _on
	var nw := _p[_on]
	nw.stop()
	if st != null:
		if st is AudioStreamOggVorbis:
			(st as AudioStreamOggVorbis).loop = true
		nw.stream = st
		nw.volume_db = SILENT
		nw.play()
		_tw.tween_property(nw, "volume_db", float(table().get("db", 0.0)), sec)
	_tw.tween_property(old, "volume_db", SILENT, sec)
	_tw.chain().tween_callback(old.stop)


## 종소리 동안 1초 멎는다
func _hold() -> void:
	if get_parent().muted:
		return
	_p[_on].stream_paused = true
	await get_tree().create_timer(1.0, true, false, true).timeout
	_p[_on].stream_paused = false
