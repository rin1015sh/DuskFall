extends Control
## 일러스트 위에 떠다니는 것(plate_view.gd air — 표현만). 그림 도트 한 알 단위로 움직인다. 값은 KINDS 한 줄.

## n 개수 · v 초당 움직임(도트) · sway 좌우 흔들림 · px 알 크기 · col 색들 · blink 반짝임 · still 멈춰 떠 있음
const KINDS := {
	"motes": {"n": 34, "v": Vector2(3, -4), "sway": 5.0, "px": 1, "col": ["#ffe0a0", "#ffc860"], "blink": true},
	"petals": {"n": 26, "v": Vector2(0, 0), "sway": 1.6, "px": 2, "col": ["#e8b080", "#d88a78", "#f0d0a0"], "blink": false},
	"ash": {"n": 46, "v": Vector2(-7, 14), "sway": 7.0, "px": 1, "col": ["#b8b0a8", "#8a8480", "#d8d0c8"], "blink": false},
	"ember": {"n": 38, "v": Vector2(8, -26), "sway": 9.0, "px": 1, "col": ["#ffb040", "#ff7a28", "#ffe090"], "blink": true},
	"snow": {"n": 60, "v": Vector2(-6, 22), "sway": 8.0, "px": 1, "col": ["#e8f0f8", "#b8c8e0"], "blink": false},
	"rain": {"n": 70, "v": Vector2(-40, 330), "sway": 0.0, "px": 1, "len": 6, "col": ["#8a9ab8", "#6a7a98"], "blink": false},
	"bubbles": {"n": 24, "v": Vector2(0, -20), "sway": 6.0, "px": 2, "col": ["#9ad0d8", "#5aa0b0"], "blink": false},
	"stars": {"n": 40, "v": Vector2(0, 0), "sway": 0.0, "px": 1, "col": ["#fff4d0", "#c8d8ff"], "blink": true},
}

var kind := "motes"
var _t := 0.0


static func has_kind(k: String) -> bool:
	return KINDS.has(k)


func _process(delta: float) -> void:
	_t += delta
	queue_redraw()


func _draw() -> void:
	var k: Dictionary = KINDS[kind]
	var span := size + Vector2(20, 20)
	for i in int(k["n"]):
		var r := Vector2(fposmod(i * 0.7548777, 1.0), fposmod(i * 0.5698403, 1.0))  # 고르게 흩은 자리
		var pace := 0.6 + 0.8 * fposmod(i * 0.381966, 1.0)
		var p := r * span + Vector2(k["v"]) * pace * _t
		p.x += sin(_t * (0.5 + pace) + i * 2.4) * float(k["sway"])
		p = Vector2(fposmod(p.x, span.x), fposmod(p.y, span.y)) - Vector2(10, 10)
		var c := Color(str(k["col"][i % k["col"].size()]))
		if k["blink"]:
			c.a = 0.35 + 0.65 * absf(sin(_t * (0.7 + pace) + i * 1.7))
		draw_rect(Rect2(p.round(), Vector2(int(k["px"]), int(k.get("len", k["px"])))), c)
