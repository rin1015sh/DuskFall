extends RefCounted
## 재분배 흐름(캠프지기 대화 → 캐릭터 만들기 화면 → Rest.respec, BG3 — 룰북 7단계 100gp).
## 화면에서 고르는 동안 값을 치르지 않는다. 취소하면 아무 일도 없다. 끝나면 레벨 업 창으로 지금 경험치 레벨까지 다시 올린다.

const Rest := preload("res://scripts/rules/rest.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


static func open(host: Node, world: Dictionary, c: Node, on_done: Callable) -> void:
	var layer := CanvasLayer.new()
	layer.layer = 100
	host.add_child(layer)
	var cc: Control = load("res://scenes/ui/character_creation.tscn").instantiate()
	layer.add_child(cc)
	cc.start_respec(c.get_meta("spec", {}))
	var spec: Dictionary = await cc.created
	layer.queue_free()
	if spec.is_empty() or not is_instance_valid(c):
		return
	var r := Rest.respec(world, c, spec)
	if not r["ok"] and host.get("notify") != null:
		host.notify.push("respec", UiText.reason(str(r["reason"])))  # 실패 이유(골드 모자람 등)
	on_done.call()  # 인형은 sync가 외형을 다시 읽는다(actor_view)
