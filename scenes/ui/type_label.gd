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
var _from := 0  # 지금 줄이 시작하는 글자 번호
var _voice: Node
var _px := 14


## 설정의 글자 크기(보일 때마다 다시 — 게임 도중에 바꿔도 다음 대화부터)
func _size() -> void:
	for k: String in ["normal", "bold", "italics", "bold_italics"]:
		add_theme_font_size_override(k + "_font_size", Settings.reading_px(_px))


func _notification(what: int) -> void:
	if what == NOTIFICATION_VISIBILITY_CHANGED and is_visible_in_tree():
		_size()


func _init(px := 14) -> void:
	_px = px
	_fonts()
	add_theme_font_override("normal_font", load(S.FONT_BODY))
	add_theme_font_override("bold_font", _bold)
	add_theme_font_override("italics_font", _tale)  # 서술 줄은 [i]로 감싼다
	add_theme_font_override("bold_italics_font", _tale_bold)
	_size()
	add_theme_constant_override("line_separation", 5)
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


## 쪽을 튼다. keep = 앞 글을 남기고 그 아래 새 줄로 잇는다(대화창). lead = 줄 앞에 바로 보이는 꾸민 글(끼어든 사람 이름 등)
func play(p: Dictionary, speaker := "", keep := false, lead := "") -> void:
	page = p
	var tale: bool = not p["speech"]
	if keep:
		finish()
		append_text("\n")
	else:
		clear()
		born = []
		clock = 0.0
	if lead != "":
		append_text(lead)
	_from = get_total_character_count()
	append_text("[i]%s[/i]" % p["bb"] if tale else str(p["bb"]))
	born.resize(_from + p["beats"].size())
	for i in range(_from, born.size()):
		born[i] = -1.0
	_debt = 0.0
	_shown = _from
	visible_characters = _from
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
		_debt -= float(page["beats"][_shown - _from])
		born[_shown] = clock
		if _voice != null and str(page["text"][_shown - _from]).strip_edges() != "":
			_voice.tick(_shown)
		_shown += 1
	visible_characters = _shown
	if _shown >= born.size():
		visible_characters = -1
		typing = false
		typed.emit()
