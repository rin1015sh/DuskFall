extends RichTextLabel
## 타자 치듯 한 글자씩 나오는 글(대화창·나레이터 상자·자막·에필로그 공용). 쪽 하나(talk_text.gd pages의 항목)를 play로 튼다.
## 서술은 이야기책 글꼴(송명), 말은 본문 글꼴 — 색·이름표와 함께 누구의 글인지 가른다.

signal typed        # 쪽이 다 나왔다
signal shouted      # 고함이 들어 있는 쪽이 시작됐다(창이 튄다)

const S := preload("res://scenes/ui/ui_style.gd")
const TalkFx := preload("res://scenes/ui/talk_fx.gd")
const TalkVoice := preload("res://scenes/audio/talk_voice.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")

static var _bold: FontVariation
static var _tale: FontVariation
static var _tale_bold: FontVariation

var page: Dictionary = {}
var typing := false
var born: Array = []  # 글자마다 나온 시각(초)
var clock := 0.0
var _debt := 0.0
var _shown := 0
var _voice: Node
var size_px := 19


func _init(px := 19) -> void:
	size_px = px
	bbcode_enabled = true
	fit_content = true
	scroll_active = false
	visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING  # 나오는 동안 줄바꿈이 흔들리지 않게
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	TalkFx.install(self)


func _ready() -> void:
	_voice = TalkVoice.new()
	add_child(_voice)


static func _fonts() -> void:
	if _bold != null:
		return
	_bold = FontVariation.new()
	_bold.base_font = load(S.FONT_BODY)
	_bold.variation_embolden = 0.9
	_tale = FontVariation.new()
	_tale.base_font = S.title_font()
	_tale.fallbacks = [load(S.FONT_BODY)]
	_tale_bold = _tale.duplicate()
	_tale_bold.variation_embolden = 0.9


func play(p: Dictionary, speaker := "") -> void:
	_fonts()
	page = p
	var tale: bool = not p["speech"]
	add_theme_font_override("normal_font", _tale if tale else load(S.FONT_BODY))
	add_theme_font_override("bold_font", _tale_bold if tale else _bold)
	for k: String in ["normal_font_size", "bold_font_size"]:
		add_theme_font_size_override(k, size_px + (1 if tale else 0))
	add_theme_constant_override("line_separation", 5)
	clear()
	append_text(p["bb"])
	born = []
	born.resize(p["beats"].size())
	born.fill(-1.0)
	clock = 0.0
	_debt = 0.0
	_shown = 0
	visible_characters = 0
	typing = true
	if _voice != null:
		_voice.who("" if tale else speaker)
	if p.get("shout", false):
		shouted.emit()
	if Settings.text_speed >= 1.0:
		finish()


## 남은 글자를 한꺼번에
func finish() -> void:
	if not typing:
		return
	for i in range(_shown, born.size()):
		born[i] = clock
	_shown = born.size()
	visible_characters = -1
	typing = false
	typed.emit()


func age_of(i: int) -> float:
	return clock - float(born[i]) if i < born.size() and float(born[i]) >= 0.0 else 0.0


func _process(delta: float) -> void:
	clock += delta
	if not typing:
		return
	_debt += minf(delta, 0.1) * Settings.type_rate()
	while _shown < born.size() and _debt > 0.0:
		_debt -= float(page["beats"][_shown])
		born[_shown] = clock
		if _voice != null and str(page["text"][_shown]).strip_edges() != "":
			_voice.tick(_shown)
		_shown += 1
	visible_characters = _shown
	if _shown >= born.size():
		visible_characters = -1
		typing = false
		typed.emit()
