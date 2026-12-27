extends Node
## 사람들의 일상 동작(2026-12-27, 표현만): 일감표(chores)가 없는 중립 인물도 제자리에서 제 할 일을 한다 — 마시고, 나르고, 칼을 휘두르고, 존다.
##   누가 무엇을: data/content/idle_sets.json(위에서부터 처음 맞는 묶음). 사람마다 그중 PICK가지를 이름으로 골라 제 몫으로 가진다(볼 때마다 같은 사람).
##   화면에 보이는 가까운 사람만, 한 번에 MOST명까지 — 인형 창은 움직일 때만 다시 그려지므로 웹 부담이 된다.
## 전투·대화·컷신 중, 걷는 중, 넘어짐·기절 같은 상태에서는 멈춘다. 규칙(자리·시야·시간)은 바뀌지 않는다.

const Tools := preload("res://scenes/battle/doll_tools.gd")
const Motion := preload("res://scenes/battle/actor_motion.gd")
const PICK := 4
const MOST := 7
const NEAR := 20.0
const TICK := 0.4
const DO_SEC := Vector2(5.0, 11.0)
const REST_SEC := Vector2(2.0, 8.0)

var s: BattleScene
var _left := {}  # 생물 → 남은 초(양수 = 하는 중, 음수 = 쉬는 중)
var _acts := {}  # 생물 → 제 몫 동작들
var _last := {}
var _t := 0.0


func _init(scene: BattleScene) -> void:
	s = scene
	name = "idle_life"


## 이 사람의 동작들. 결과는 이름과 자리로 정해져 다시 와도 같다
static func acts_of(who: String, monster: String, salt := "") -> Array:
	for g: Dictionary in RulesDB.entries_ro("idle_set"):
		var ids: Array = g.get("who", [])
		var mons: Array = g.get("monsters", [])
		if not (ids.is_empty() and mons.is_empty()) and not monster in mons and not ids.any(func(p: String) -> bool: return who.match(p)):
			continue
		var pool: Array = (g["acts"] as Array).duplicate()
		var rng := RandomNumberGenerator.new()
		rng.seed = hash(who + salt)
		var out: Array = []
		while not pool.is_empty() and out.size() < PICK:
			out.append(pool.pop_at(rng.randi() % pool.size()))
		return out
	return []


func _process(delta: float) -> void:
	var quiet: bool = not s.exploring or s.dlg != null or s.cut.playing
	for c: Variant in _left.keys():
		if not is_instance_valid(c) or not s.views.has(c):
			_left.erase(c)
			_acts.erase(c)
			_last.erase(c)
			continue
		if float(_left[c]) <= 0.0:
			_left[c] = minf(float(_left[c]) + delta, 0.0)
			continue
		_left[c] = float(_left[c]) - delta
		var rig: Node = s.views[c]._rig
		var own: bool = rig != null and str(rig.anim) == "chore_" + str(_last[c])
		if quiet or not own or float(_left[c]) <= 0.0:  # 끝났거나 걷기·피격이 끊었다
			_stop(c, own)
	_t -= delta
	if _t > 0.0 or quiet:
		return
	_t = TICK
	_start_some()


func _stop(c: Object, own: bool) -> void:
	var v: Node3D = s.views[c]
	if v._rig != null:
		Tools.clear(v._rig)
	if own:
		v.play_motion("idle")
	_left[c] = -randf_range(REST_SEC.x, REST_SEC.y)


func _start_some() -> void:
	var busy := 0
	for c: Variant in _left:
		busy += 1 if float(_left[c]) > 0.0 else 0
	if s.explore.leader == null or not s.views.has(s.explore.leader):
		return
	var at: Vector3 = s.views[s.explore.leader].global_position
	for c: Node in s.views:
		if busy >= MOST:
			return
		if not _free(c, at):
			continue
		if not _acts.has(c):
			var mon: Dictionary = c.get_meta("monster", {})
			_acts[c] = acts_of(str(c.name), str(mon.get("id", "")), str(s.world["map_id"]))
			_left[c] = 0.0 if s.args.has("life") else -randf_range(0.0, REST_SEC.y)  # --life=1(캡처): 바로 시작 · 다 같이 시작하지 않게
			continue
		if (_acts[c] as Array).is_empty() or float(_left[c]) < 0.0:
			continue
		if begin(c, str(_acts[c][randi() % _acts[c].size()]), randf_range(DO_SEC.x, DO_SEC.y)):
			busy += 1


## 이 사람에게 동작 하나를 시킨다(캡처·시험도 쓴다)
func begin(c: Node, act: String, sec: float) -> bool:
	var v: Node3D = s.views[c]
	if not v._has_anim("chore_" + act):
		return false
	v.play_motion("chore_" + act)
	Tools.show(v._rig, act)
	_last[c] = act
	_left[c] = sec
	return true


func _free(c: Node, at: Vector3) -> bool:
	if c.team != "neutral" or c.dead or c.has_meta("patrol") or c.has_meta("chore_i"):  # 일감표가 있는 사람은 town_life가
		return false
	var v: Node3D = s.views[c]
	return v.visible and v._rig != null and v._rig.get("j") is Dictionary and str(v._rig.anim) == "idle" and v._rig.get("on_screen") \
		and v.global_position.distance_to(at) < NEAR and not s.explore.walks.has(c) and Motion.state_pose(c) == ""
