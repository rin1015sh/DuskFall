extends RefCounted
## 게임 설정(2026-12-20 메인 메뉴): 언어·전체 소리 크기·음악 크기·화면 흔들림·전체 화면을 user://settings.cfg에 남긴다(웹은 브라우저 저장소).
## 실행 인자(--lang 등)가 있으면 인자가 앞선다 — battle_scene._ready가 apply()를 먼저 부르고 인자를 덮어쓴다.

const UiText := preload("res://scenes/ui/ui_text.gd")
const PATH := "user://settings.cfg"

static var lang := "ko"
static var volume := 0.8  # 0~1(전체 버스)
static var music := 0.7   # 0~1(음악 버스)
static var shake := 1.0   # 화면 흔들림 0(끔)·0.5·1
static var text_speed := 0.5  # 글자 나오는 빠르기 0(느림)~1(한꺼번에)
static var voice := 0.6       # 글자 소리 0(끔)~1
static var brightness := 0.5   # 맵 화면 밝기 0(어둡게)·0.5(만든 그대로)·1(밝게)
static var text_size := 0.0    # 읽는 글(대화·편지·일지·자막) 크기 0(보통)·0.5·1(크게)
static var fullscreen := false
static var _loaded := false


static func load_settings() -> void:
	if _loaded:
		return
	_loaded = true
	var cf := ConfigFile.new()
	if cf.load(PATH) != OK:
		return
	lang = str(cf.get_value("game", "lang", lang))
	volume = clampf(float(cf.get_value("game", "volume", volume)), 0.0, 1.0)
	music = clampf(float(cf.get_value("game", "music", music)), 0.0, 1.0)
	shake = clampf(float(cf.get_value("game", "shake", shake)), 0.0, 1.0)
	text_speed = clampf(float(cf.get_value("game", "text_speed", text_speed)), 0.0, 1.0)
	voice = clampf(float(cf.get_value("game", "voice", voice)), 0.0, 1.0)
	brightness = clampf(float(cf.get_value("game", "brightness", brightness)), 0.0, 1.0)
	text_size = clampf(float(cf.get_value("game", "text_size", text_size)), 0.0, 1.0)
	fullscreen = bool(cf.get_value("game", "fullscreen", fullscreen))


static func save_settings() -> void:
	var cf := ConfigFile.new()
	cf.set_value("game", "lang", lang)
	cf.set_value("game", "volume", volume)
	cf.set_value("game", "music", music)
	cf.set_value("game", "shake", shake)
	cf.set_value("game", "text_speed", text_speed)
	cf.set_value("game", "voice", voice)
	cf.set_value("game", "brightness", brightness)
	cf.set_value("game", "text_size", text_size)
	cf.set_value("game", "fullscreen", fullscreen)
	cf.save(PATH)


## 글자 빠르기 배율: 0 → 0.5배, 0.5 → 1배, 1 직전 → 2.7배(1이면 한꺼번에)
static func type_rate() -> float:
	return lerpf(0.5, 1.0, text_speed * 2.0) if text_speed <= 0.5 else lerpf(1.0, 2.7, (text_speed - 0.5) * 2.0)


## 밝기 → 셰이더의 감마(1 = 그대로, 작을수록 어두운 데가 살아난다)
static func gamma() -> float:
	return pow(2.0, (0.5 - brightness) * 1.2)


## 읽는 글의 크기: 보통 1배 · 1.15배 · 1.3배
static func reading_px(px: int) -> int:
	load_settings()
	return roundi(px * (1.0 + 0.3 * text_size))


## 지금 값을 게임에 적용(언어·소리·화면)
static func apply() -> void:
	load_settings()
	UiText.lang = lang
	var master := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(master, linear_to_db(maxf(volume, 0.0001)))
	AudioServer.set_bus_mute(master, volume <= 0.001)
	var mus := AudioServer.get_bus_index("Music")
	if mus >= 0:
		AudioServer.set_bus_volume_db(mus, linear_to_db(maxf(music, 0.0001)))
	if not OS.has_feature("web") and DisplayServer.get_name() != "headless":
		var want := DisplayServer.WINDOW_MODE_FULLSCREEN if fullscreen else DisplayServer.WINDOW_MODE_WINDOWED
		if DisplayServer.window_get_mode() != want and not (want == DisplayServer.WINDOW_MODE_WINDOWED and DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MAXIMIZED):
			DisplayServer.window_set_mode(want)
