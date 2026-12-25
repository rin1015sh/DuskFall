extends Node
## 글자가 나올 때 나는 짧은 소리(2026-12-25 — 성우가 없는 대신). 소리 파일 없이 그 자리에서 만든 40ms 음 하나를 사람마다 다른 높이로 친다.
## 나레이터는 낮고 여린 펜 소리. 크기는 설정 '글자 소리'(0이면 끔).

const Settings := preload("res://scenes/ui/game_settings.gd")
const RATE := 22050
const EVERY := 2  # 몇 글자마다

static var _tone: AudioStreamWAV
static var _pen: AudioStreamWAV

var _pitch := 1.0
var _tale := true
var _player: AudioStreamPlayer


func _ready() -> void:
	_player = AudioStreamPlayer.new()
	_player.bus = "UI" if AudioServer.get_bus_index("UI") >= 0 else "Master"
	add_child(_player)
	if _tone == null:
		_tone = _make(0.045, func(t: float) -> float: return 0.7 * (absf(fmod(t * 300.0, 1.0) * 4.0 - 2.0) - 1.0) + 0.2 * sin(TAU * 600.0 * t))
		var rng := RandomNumberGenerator.new()
		rng.seed = 7
		_pen = _make(0.022, func(_t: float) -> float: return rng.randf_range(-0.6, 0.6))


static func _make(sec: float, f: Callable) -> AudioStreamWAV:
	var n := int(sec * RATE)
	var data := PackedByteArray()
	data.resize(n * 2)
	for i in n:
		var k := float(i) / n
		data.encode_s16(i * 2, int(clampf(f.call(float(i) / RATE) * minf(1.0, k * 12.0) * pow(1.0 - k, 2.0), -1.0, 1.0) * 20000.0))
	var w := AudioStreamWAV.new()
	w.format = AudioStreamWAV.FORMAT_16_BITS
	w.mix_rate = RATE
	w.data = data
	return w


## 이름이 같으면 늘 같은 높이. "" = 나레이터
func who(speaker: String) -> void:
	_tale = speaker == ""
	_pitch = 0.72 + float(absi(hash(speaker)) % 100) / 100.0 * 0.75


func tick(i: int) -> void:
	if i % EVERY != 0 or _player == null or Settings.voice <= 0.01 or DisplayServer.get_name() == "headless":
		return
	_player.stream = _pen if _tale else _tone
	_player.pitch_scale = (0.9 if _tale else _pitch) * randf_range(0.95, 1.06)
	_player.volume_db = linear_to_db(Settings.voice) - (17.0 if _tale else 15.0)
	_player.play()
