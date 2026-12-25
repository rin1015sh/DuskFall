extends RefCounted
## 글자 연기(2026-12-25): 성우 대신 글자가 떨고, 튀고, 가라앉는다. talk_text.gd의 표식이 이 효과로 바뀐다.
## 흔들리는 폭은 설정의 '화면 흔들림'을 따른다(0이면 가만히 — 멀미·읽기 어려움).

const Settings := preload("res://scenes/ui/game_settings.gd")


static func install(l: RichTextLabel) -> void:
	for fx: RichTextEffect in [Jolt.new(), Shiver.new(), Sway.new(), Slam.new(), Dying.new()]:
		fx.set("host", weakref(l))
		l.install_effect(fx)


## 거칠게 튄다 — 고함·분노
class Jolt extends RichTextEffect:
	var bbcode := "jolt"
	var host: WeakRef
	func _noise(i: int, step: int) -> Vector2:
		var h := hash(i * 7919 + step * 104729)
		return Vector2(float(h & 1023) / 511.5 - 1.0, float((h >> 10) & 1023) / 511.5 - 1.0)
	func _process_custom_fx(fx: CharFXTransform) -> bool:
		var step := int(fx.elapsed_time * 24.0)
		fx.offset += _noise(fx.range.x, step) * float(fx.env.get("level", 2.0)) * Settings.shake
		return true


## 잘게 떤다 — 두려움·추위
class Shiver extends RichTextEffect:
	var bbcode := "shiver"
	var host: WeakRef
	func _process_custom_fx(fx: CharFXTransform) -> bool:
		var lv := float(fx.env.get("level", 1.0)) * Settings.shake
		fx.offset += Vector2(sin(fx.elapsed_time * 47.0 + fx.range.x * 2.1), cos(fx.elapsed_time * 53.0 + fx.range.x * 1.7) * 0.6) * lv
		return true


## 일렁인다 — 꿈·노래·주문
class Sway extends RichTextEffect:
	var bbcode := "sway"
	var host: WeakRef
	func _process_custom_fx(fx: CharFXTransform) -> bool:
		fx.offset.y += sin(fx.elapsed_time * 2.6 + fx.range.x * 0.45) * float(fx.env.get("level", 2.5)) * Settings.shake
		fx.color.a *= 0.86 + 0.14 * sin(fx.elapsed_time * 1.9 + fx.range.x * 0.3)
		return true


## 위에서 내리꽂힌다 — 선고·결심. 나온 때를 글자마다 기억한다(type_label.gd born)
class Slam extends RichTextEffect:
	var bbcode := "slam"
	var host: WeakRef
	func _process_custom_fx(fx: CharFXTransform) -> bool:
		var l: Object = host.get_ref() if host != null else null
		var age: float = l.age_of(fx.range.x) if l != null and l.has_method("age_of") else 9.0
		var k := clampf(1.0 - age / 0.16, 0.0, 1.0)
		fx.offset.y -= 15.0 * k * k
		fx.color.a *= 1.0 - k * 0.7
		return true


## 뒤로 갈수록 꺼진다 — 숨이 다한 목소리
class Dying extends RichTextEffect:
	var bbcode := "dying"
	var host: WeakRef
	func _process_custom_fx(fx: CharFXTransform) -> bool:
		fx.color.a *= maxf(0.30, 1.0 - 0.05 * float(fx.relative_index))
		fx.offset.y += minf(3.0, 0.12 * float(fx.relative_index)) * Settings.shake
		return true
