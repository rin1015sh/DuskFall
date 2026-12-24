extends RefCounted
## 숨은 통로(2026-12-14 사용자 결정 — BG3식, 결정 기록 'docs/rules/changes/5_exploration.md'):
##   숨은 통로 = world["secrets"]의 항목 {"id", "cell", "dc_find", "found", "door": {문 물체 — doors.gd}}.
##   찾기 전에는 그 칸이 벽이다(칸 플래그 wall — 이동·시야 막힘, 화면도 벽). 함정처럼 자동 지각(3칸 안, 캐릭터마다 1회)으로 찾으면
##   벽 플래그를 걷고 문 물체를 놓는다 — 그 뒤로는 문과 똑같이 옆 칸에서 행동 없이 여닫음(닫힌 문은 시야 막힘).
##   레버·압력판의 문 연결(devices.gd)은 찾지 않아도 드러내고 연다. 저장·불러오기·맵 이동 뒤엔 apply_found가 찾은 것을 다시 드러낸다.

const Devices := preload("res://scripts/rules/devices.gd")
const Doors := preload("res://scripts/rules/doors.gd")
const DEFAULT_DOOR := {"id": "secret_door", "material": "stone", "hp": 30, "ac": 17,
	"door": {"open": false, "art_closed": "secret_panel.closed", "art_open": "secret_panel.open"}}


static func cell_of(s: Dictionary) -> Vector2i:
	return Vector2i(int(s["cell"][0]), int(s["cell"][1]))


## 맵을 읽을 때(MapLoader): 숨은 칸을 벽으로
static func hide_all(grid: Node, secrets: Array) -> void:
	for s: Dictionary in secrets:
		if not s.get("found", false):
			grid.set_flag(cell_of(s), "wall", true)


## 찾았다: 벽을 걷고 문을 놓는다(이미 드러났으면 그대로)
static func reveal(world: Dictionary, s: Dictionary) -> void:
	var grid: Node = world["grid"]
	var c := cell_of(s)
	s["found"] = true
	grid.set_flag(c, "wall", false)
	if Doors.is_door(grid.object_at(c)):
		Doors.sync(grid, c)  # 이미 드러남(불러온 저장의 문 상태 그대로)
		return
	var door: Dictionary = DEFAULT_DOOR.duplicate(true)
	if s.get("door") is Dictionary:  # true = 기본 문(해시계탑 하인 계단 — 찾는 순간 스크립트가 멈췄다, 2026-12-24)
		door.merge(s["door"].duplicate(true), true)
		door["door"] = DEFAULT_DOOR["door"].merged(s["door"].get("door", {}), true)
	grid.place_object(c, door)
	Doors.sync(grid, c)


## 칸 c가 숨은 통로면 드러낸다(장치 연결)
static func reveal_at(world: Dictionary, c: Vector2i) -> void:
	for s: Dictionary in world.get("secrets", []):
		if cell_of(s) == c:
			reveal(world, s)


## 저장을 불러온 뒤·맵 이동 뒤: 찾은 통로를 다시 드러낸다(맵은 JSON에서 새로 지어 벽으로 돌아가 있다)
static func apply_found(world: Dictionary) -> void:
	for s: Dictionary in world.get("secrets", []):
		if s.get("found", false):
			reveal(world, s)


## 파티원 c가 칸에 들어섰다: 숨은 통로 자동 지각 — 찾으면 바로 드러난다
static func on_party_enter(world: Dictionary, c: Node) -> void:
	for s: Dictionary in world.get("secrets", []):
		if Devices.perceive(world, c, s, "숨은 통로"):
			reveal(world, s)
