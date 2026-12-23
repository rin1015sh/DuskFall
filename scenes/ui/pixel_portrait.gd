extends RefCounted
## 도트 초상(2026-12-23 전면 개편): 모습(Cutout.look — 필드 인형과 같은 데이터)으로 64×64도트 흉상을 코드로 그린다. 고정 그림이 없어
## 외형·장비를 바꾸면 곧바로 초상도 바뀐다. 갈래: portrait/pcanvas(도화지·명암)·pface(골격·눈·입·표정)·phair(머리카락·수염)·pgear(옷·갑옷·모자).
## 겹 순서: 바탕 → 망토 뒤 → 먼 뿔·뒷머리 → 목 → 옷·갑옷·망토 앞 → 얼굴 → 수염 → 머리카락 → 귀·뿔 → 늘어진 머리 → 머리 장비 → 복면 → 가장자리 빛.
## 표정(mood): pface.MOODS. 평소 표정은 모습 mood(인물·클래스 데이터) → 없으면 씨앗, 다침·상태는 mood_of(생물)이 정한다.
## 옛 40×40 그림은 pixel_portrait_classic.gd(실행 옵션 `--portrait=classic`이면 몬스터 원화까지 옛것 — ui_style.portrait_tex).

const Cutout := preload("res://scripts/rules/cutout.gd")
const C := preload("res://scenes/ui/portrait/pcanvas.gd")
const Face := preload("res://scenes/ui/portrait/pface.gd")
const Hair := preload("res://scenes/ui/portrait/phair.gd")
const Gear := preload("res://scenes/ui/portrait/pgear.gd")
const Beast := preload("res://scenes/ui/portrait/pbeast.gd")
const Monster := preload("res://scenes/ui/portrait/pmonster.gd")  # 사람 얼굴이 아닌 몬스터(필드 인형과 같은 anatomy.skull)
const W := C.N
const H := C.N
const REST := ["calm", "smile", "stern", "proud", "wary", "calm"]
const FOE := ["stern", "angry", "wary", "proud"]  # 적의 평소 표정
const UP := 4  # 화면용 확대: 4배로 키우고 밉맵을 달아 어떤 크기로 줄여도 도트가 고르다(필터 LINEAR_WITH_MIPMAPS)
const FACE := Rect2(7, 5, 42, 46)  # 작은 칸(턴 순서·탭)용 얼굴 자리(도트)
const CACHE_MAX := 160
static var _cache := {}  # 열쇠 → ImageTexture(다 그리면 그 자리에서 채워진다)
static var _faces := {}
static var _jobs := {}  # 열쇠 → 작업 번호
static var threaded := true  # 끄면 그 자리에서 그린다(시트·검사)


static func texture_for(c: Node, mood := "") -> Texture2D:
	var lk: Dictionary = Cutout.look(c)
	var md := mood if mood != "" else mood_of(c)
	if md == "" and not lk.has("mood") and c.has_meta("monster") and str(c.get("team")) != "party":
		md = FOE[_style_seed(c) % FOE.size()]
	return texture(lk, _style_seed(c), md)


## 얼굴만 자른 그림(작은 칸)
static func face_for(c: Node) -> Texture2D:
	var t := texture_for(c)
	if not _faces.has(t):
		_faces[t] = region(t, FACE)
	return _faces[t]


## 도트 자리(64×64 기준)로 자른 그림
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
	blank.fill(C.mul(C._hex(lk.get("tunic"), "#6b5a48"), 0.35))
	blank.generate_mipmaps()
	var tex := ImageTexture.create_from_image(blank)
	_cache[key] = tex
	var copy := lk.duplicate(true)
	_jobs[key] = WorkerThreadPool.add_task(func() -> void:
		var im := screen_image(paint(copy, seed, mood))
		_ready_image.call_deferred(key, tex, im))
	return tex


static func _ready_image(key: String, tex: ImageTexture, im: Image) -> void:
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
	var cv := C.new()
	if str(lk.get("body", "")) in Cutout.BEAST_BODIES:
		Beast.beast(cv, lk)
		_finish(cv, C._hex(lk.get("skin"), "#6b5a48"))
		return cv.image()
	var f := Face.shape_of(lk)
	var skin := C._hex(lk.get("skin"), "#c99a7a")
	var hair := C._hex(lk.get("hair"), "#4a3222")
	var extras: Array = lk.get("extras", [])
	var outfit: Array = (lk.get("outfit", {}) as Dictionary).get("parts", [])
	var hl: Dictionary = lk.get("head_look", {}) if lk.get("head_look") is Dictionary else {}
	var hs := str(hl.get("shape", "helmet" if bool(lk.get("helmet", false)) else ""))
	var md := mood if mood != "" else str(lk.get("mood", REST[seed % REST.size()]))
	var m: Dictionary = Face.MOODS.get(md, Face.MOODS["calm"])
	# 자세: 종족 틀·표정마다 고개가 조금 다르다
	var small: bool = str(lk.get("template", "")) == "small"
	var oy := 27.5 + (3.5 if hs == "hat" else (2.0 if hs in ["cavalier", "helmet", "greathelm", "hood"] else 0.0)) + (2.0 if small else 0.0) + (3.0 if "horns" in extras or "horns_big" in extras else 0.0)
	cv.pose(Vector2(32.5, oy), 17.0 + (seed / 7) % 5 + float(m.get("yaw", 0)) + (20.0 if "snout" in extras else (8.0 if "beak" in extras else 0.0)), float(m.get("tilt", 0)))
	var parts: Array = lk.get("hair_parts", _default_hair(seed, extras))
	var beard: Array = lk.get("beard_parts", [{"part": "jaw"}, {"part": "chin", "len": 0.8}, {"part": "mustache", "style": "thick"}] if "beard" in extras else [])
	var has_hair := hair.a > 0.01 and not bool(lk.get("bare", false))
	var under := hs in Gear.COVERS
	if "ribs" in extras:
		Beast.skull(cv, lk)
		Gear.head(cv, lk, f)
		_finish(cv, C._hex(lk.get("tunic"), "#6b5a48"))
		return cv.image()
	var mk := Monster.skull(lk)
	if mk != "":
		Monster.pose(cv, mk)
		Gear.cloak(cv, lk, true)
		Gear.neck(cv, lk, f, skin)
		Gear.body(cv, lk, skin)
		Gear.cloak(cv, lk, false)
		Monster.head(cv, lk, mk)
		if hs != "":
			Gear.head(cv, lk, f)
		_finish(cv, C._hex(lk.get("tunic"), "#6b5a48"))
		return cv.image()
	var muzzle := "snout" in extras or "beak" in extras
	Gear.cloak(cv, lk, true)
	if not muzzle:
		Face.horns(cv, lk, true)
	if has_hair and hs != "hood":
		Hair.back(cv, f, parts, hair, under)
	Gear.neck(cv, lk, f, skin)
	Gear.body(cv, lk, skin)
	Gear.cloak(cv, lk, false)
	if "beak" in extras:
		Beast.beak_head(cv, lk, 13.5)
	elif muzzle:
		Beast.muzzle_head(cv, lk, 11.4, clampf(0.45 + float(lk.get("snout_len", 1.0)) * 0.36, 0.5, 1.15))
	else:
		Face.paint(cv, lk, f, m, skin, hair, hs == "greathelm")
	if has_hair and not muzzle:
		Hair.beard(cv, f, beard, hair, skin, 1 + int((Face.MOUTHS[str(m.get("mouth", "calm"))] as Dictionary).get("teeth", 0)) + int((Face.MOUTHS[str(m.get("mouth", "calm"))] as Dictionary).get("gape", 0)))
		Hair.front(cv, f, parts, hair, skin, under, -10.5 if hs in Gear.HATS else -99.0)
	if not muzzle:
		Face.horns(cv, lk, false)
	if has_hair and hs != "hood" and not muzzle:
		Hair.drapes(cv, f, parts, hair)
	if hs != "greathelm" and hs != "hood" and not muzzle:
		Face.ears_over(cv, lk, f, skin)
	Gear.head(cv, lk, f)
	if has_hair and hs == "hood" and not muzzle and not "scarf" in outfit:
		Hair.hood_locks(cv, f, parts, hair)
	if "scarf" in outfit:
		Gear.scarf(cv, lk, f)
	_finish(cv, C._hex(lk.get("tunic"), "#6b5a48"))
	return cv.image()


## 외형을 고르지 않은 사람(구경거리·사람형 몬스터)의 머리 모양
static func _default_hair(seed: int, extras: Array) -> Array:
	var opts := [
		[{"part": "crown", "fringe": 0.42}, {"part": "bangs", "style": "short"}],
		[{"part": "crown"}, {"part": "spikes", "n": 7, "len": 0.6, "front": 4}],
		[{"part": "crown", "fringe": 0.1}, {"part": "tail", "at": "back", "len": 1.4}],
		[{"part": "crown", "fringe": 0.0}, {"part": "tuft", "len": 0.6}],
	]
	return opts[seed % (opts.size() if not "beard" in extras else 2)]


## 바탕(옷 색을 짙게 누른 둥근 빛) + 그늘 쪽 가장자리 찬 빛
static func _finish(cv: C, tunic: Color) -> void:
	# 윤곽 둘레가 어두운 인물(검은 머리·두건)은 바탕을 밝혀 실루엣이 서게 한다
	var lum := 0.0
	var cnt := 0
	for y in range(4, 44):
		for x in range(1, C.N - 1):
			var i := y * C.N + x
			if cv.solid[i] == 1 and (cv.solid[i + 1] == 0 or cv.solid[i - 1] == 0):
				lum += cv.px[i].get_luminance()
				cnt += 1
	lum /= maxi(cnt, 1)
	var bg := Color(0.5, 0.5, 0.54).lerp(tunic, 0.4)
	bg = C.mul(bg, (0.31 if lum < 0.24 else (0.25 if lum < 0.36 else 0.19)) / maxf(bg.get_luminance(), 0.05))
	var edge: Array = []
	for y in range(0, C.N):
		for x in range(0, C.N):
			var i := y * C.N + x
			if cv.solid[i] == 1:
				if x < C.N - 1 and cv.solid[i + 1] == 0 and y < C.N - 4:
					edge.append(i)
				continue
			var r := Vector2(x - 20, y - 20).length() / 46.0
			var k := 1.36 if r < 0.32 else (1.2 if r < 0.5 else (1.05 if r < 0.7 else (0.9 if r < 0.9 else 0.76)))
			cv.px[i] = C.mul(bg, k)
	for i: int in edge:
		cv.px[i] = cv.px[i].lerp(Color(0.6, 0.66, 0.82), 0.2)
