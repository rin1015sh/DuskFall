extends RefCounted
## 초상 창구: 모습(Cutout.look — 필드 인형과 같은 데이터) + 표정 → 96×112도트 초상. 그림은 portrait/ink.gd가 구운 부품을 겹쳐 그린다.
## 외형·장비가 바뀌면 모습 열쇠(key)가 바뀌어 초상도 다시 그려진다. 여기서는 캐시·작업 스레드·표정 고르기만 한다.
## 표정(mood): 평소 표정은 모습 mood(인물·클래스 데이터) → 없으면 씨앗, 다침·상태는 mood_of(생물)이 정한다.
## 옛 40×40 그림은 pixel_portrait_classic.gd(실행 옵션 `--portrait=classic`이면 몬스터 원화까지 옛것 — ui_style.portrait_tex).

const Cutout := preload("res://scripts/rules/cutout.gd")
const Ink := preload("res://scenes/ui/portrait/ink.gd")
const W := Ink.W
const H := Ink.H
## 표정: 눈 상태(face.py STATES)·눈썹 안/밖(BROWS)·입(MOUTHS)
const MOODS := {
	"calm": {},
	"smile": {"mouth": "smile", "brow_in": -1},
	"grin": {"mouth": "grin", "eyes": "squint", "brow_in": -1},
	"proud": {"mouth": "smirk", "eyes": "half", "brow_in": 1, "brow_out": -1},
	"stern": {"mouth": "flat", "brow_in": 1},
	"angry": {"mouth": "snarl", "brow_in": 2, "brow_out": -1},
	"wary": {"mouth": "flat", "eyes": "side", "brow_in": 1},
	"sad": {"mouth": "frown", "eyes": "half", "brow_in": -2, "brow_out": 1},
	"tired": {"mouth": "flat", "eyes": "half", "brow_in": -1, "brow_out": 1},
	"pain": {"mouth": "clench", "eyes": "wince", "brow_in": 2},
	"fear": {"mouth": "open", "eyes": "wide", "brow_in": -2},
	"surprise": {"mouth": "open", "eyes": "wide", "brow_in": -2, "brow_out": -2},
	"closed": {"eyes": "shut"},
}
const REST := ["calm", "smile", "stern", "proud", "wary", "calm"]
const FOE := ["stern", "angry", "wary", "proud"]  # 적의 평소 표정
const UP := 3  # 화면용 확대: 3배로 키우고 밉맵을 달아 어떤 크기로 줄여도 도트가 고르다(필터 LINEAR_WITH_MIPMAPS)
const CACHE_MAX := 96
static var _cache := {}  # 열쇠 → ImageTexture(다 그리면 그 자리에서 채워진다)
static var _faces := {}
static var _jobs := {}  # 열쇠 → 작업 번호
static var _blank := {}  # 아직 빈 그림(그리는 중)
static var _waiting: Array[Callable] = []  # 스레드 없는 웹: 한 프레임에 한 장씩(한꺼번에 그리면 화면이 멈춰 단추가 안 눌린 것처럼 보인다)
static var threaded := true  # 끄면 그 자리에서 그린다(시트·검사)


static func texture_for(c: Node, mood := "") -> Texture2D:
	var lk: Dictionary = Cutout.look(c)
	var md := mood if mood != "" else mood_of(c)
	if md == "" and not lk.has("mood") and c.has_meta("monster") and str(c.get("team")) != "party":
		md = FOE[_style_seed(c) % FOE.size()]
	return texture(lk, _style_seed(c), md)


## 얼굴이 칸 가운데에 오게 자른 그림. size = 보여 줄 도트 너비·높이(칸 비율에 맞춘다), low = 칸 아래를 가리는 HP 글자만큼 얼굴을 위로(도트)
static func framed(c: Node, size: Vector2, low := 0.0) -> Texture2D:
	var t := texture_for(c)
	var key := [t, size, low]
	if not _faces.has(key):
		_faces[key] = region(t, frame_rect(Cutout.look(c), _style_seed(c), size, low))
	return _faces[key]


static func frame_rect(lk: Dictionary, seed: int, size: Vector2, low := 0.0) -> Rect2:
	var mid := Ink.face_center(lk, seed) + Vector2(0, low)
	if Ink.head_shape(lk) == "hat":  # 뾰족 모자는 조금 넓게(모자가 납작하게 잘리지 않게)
		size *= minf(1.2, minf(W / size.x, H / size.y))
		mid.y -= 6.0
	size = size.round()
	return Rect2((mid - size * 0.5).clamp(Vector2.ZERO, Vector2(W, H) - size).round(), size)


## 도트 자리(96×112 기준)로 자른 그림
static func region(t: Texture2D, dots: Rect2) -> AtlasTexture:
	var at := AtlasTexture.new()
	at.atlas = t
	at.region = Rect2(dots.position * UP, dots.size * UP)
	return at


## 모습 → 그림. 처음이면 바탕색만 채워 바로 주고, 작업 스레드가 다 그리면 같은 그림에 채운다(창이 멈추지 않게).
static func texture(lk: Dictionary, seed: int, mood := "") -> ImageTexture:
	var key := "%s|%d|%s" % [str(lk.get("key", JSON.stringify(lk))), seed, mood]
	if _cache.has(key):
		return _cache[key]
	if _cache.size() > CACHE_MAX:
		_cache.clear()
		_faces.clear()
	if not threaded or DisplayServer.get_name() == "headless":
		_cache[key] = ImageTexture.create_from_image(screen_image(paint(lk, seed, mood)))
		return _cache[key]
	var blank := Image.create(W * UP, H * UP, false, Image.FORMAT_RGBA8)
	blank.fill(Ink._m(Ink.hex(lk.get("tunic"), "#6b5a48"), 0.35))
	Ink.prepare()
	blank.generate_mipmaps()
	var tex := ImageTexture.create_from_image(blank)
	_cache[key] = tex
	_blank[tex] = true
	var copy := lk.duplicate(true)
	if not OS.has_feature("threads"):
		_waiting.append(func() -> void:
			tex.set_image(screen_image(paint(copy, seed, mood)))
			_blank.erase(tex))
		var tree := Engine.get_main_loop() as SceneTree
		if not tree.process_frame.is_connected(_paint_next):
			tree.process_frame.connect(_paint_next)
		return tex
	_jobs[key] = WorkerThreadPool.add_task(func() -> void:
		var im := screen_image(paint(copy, seed, mood))
		_ready_image.call_deferred(key, tex, im))
	return tex


## 아직 그리는 중인 그림인가(표정이 바뀔 때 빈 칸이 번쩍이지 않게 — dialog_pages.gd)
static func pending(t: Texture2D) -> bool:
	return _blank.has(t)


static func _paint_next() -> void:
	if not _waiting.is_empty():
		(_waiting.pop_front() as Callable).call()
	if _waiting.is_empty():
		(Engine.get_main_loop() as SceneTree).process_frame.disconnect(_paint_next)


static func _ready_image(key: String, tex: ImageTexture, im: Image) -> void:
	_blank.erase(tex)
	WorkerThreadPool.wait_for_task_completion(_jobs[key])
	_jobs.erase(key)
	tex.set_image(im)


static func screen_image(im: Image) -> Image:
	im.resize(W * UP, H * UP, Image.INTERPOLATE_NEAREST)
	im.generate_mipmaps()
	return im


static func _style_seed(c: Node) -> int:
	return absi(hash(str(c.get("id") if c.get("id") != null else c.name)))


## 지금 상태에서 저절로 나오는 표정("" = 평소)
static func mood_of(c: Node) -> String:
	if not "hp" in c or not "hp_max" in c:
		return ""
	if int(c.hp) <= 0:
		return "closed"
	if c.has_method("has_condition"):
		if c.has_condition("frightened"):
			return "fear"
		for k: String in ["unconscious", "sleep", "sleeping"]:
			if c.has_condition(k):
				return "closed"
	var r := float(c.hp) / maxf(1.0, float(c.hp_max))
	return "pain" if r <= 0.25 else ("tired" if r <= 0.5 else "")


static func paint(lk: Dictionary, seed: int, mood := "") -> Image:
	var md := mood if mood != "" else str(lk.get("mood", REST[seed % REST.size()]))
	return Ink.paint(lk, seed, MOODS.get(md, {}))
