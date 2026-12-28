extends Node
## 훅 시그널 중계(오토로드). 룰북 8단계 '이벤트 훅' 표.
## 데이터의 "hook" 필드는 아래 시그널 이름을 그대로 쓴다.
## 0단계: 시그널 선언만 있다. 인자 모양은 1단계 이후 판정 엔진과 함께 다듬는다.

## 지금 전투의 반응 대기열(ReactionQueue). 기능 스크립트가 반응 설정(매번 묻기·자동·끄기)을 따르려고 쓴다.
## 실시간 탐험 중인가(전투 밖). 탐험 노드가 켜고 전투가 끄고 켠다.
## 실시간에는 반응이 발동하지 않고(5단계), 쓰러지면 사망 내성 없이 안정 상태(7단계 결정 2).
var realtime := false
var reaction_queue: Node = null

## 전투 구역 진입, 적대 행동
signal on_combat_start()
## 라운드 시작(탐험 중에는 6초 틱)
signal on_round_start()
## 라운드 끝(탐험 중에는 6초 틱)
signal on_round_end()
## 생물의 턴 시작
signal on_turn_start(creature: Object)
## 생물의 턴 끝
signal on_turn_end(creature: Object)
## 이동·강제 이동으로 칸에 들어감
signal on_enter_tile(creature: Object, cell: Vector2i)
## 이동·강제 이동으로 칸을 떠남
signal on_leave_tile(creature: Object, cell: Vector2i)
## 공격 굴림 직전
signal on_before_attack_roll(ctx: Dictionary)
## 굴림 뒤 명중 확정 전
signal on_after_attack_roll(ctx: Dictionary)
## 명중 확정
signal on_hit(ctx: Dictionary)
## 빗나감 확정
signal on_miss(ctx: Dictionary)
## 치명타 확정
signal on_crit(ctx: Dictionary)
## 피해 적용 직후
signal on_damage_taken(ctx: Dictionary)
## HP가 0이 될 때
signal on_hp_zero(ctx: Dictionary)
## 생물이 한마디 한다(물러나는 적 등 — 화면 알림 줄). text = {ko, en}
signal on_bark(creature: Object, text: Dictionary)
## 나레이터 글(narration_box.gd): 읽어야 하는 일 — 지름길이 열림 등. title은 비어도 된다
signal on_narrate(text: Dictionary, title: Dictionary)
## 종이 울렸다(bells.gd): {"n", "news": [{ko, en}]}
signal on_bell(ctx: Dictionary)
## 마을 사람이 일감 자리에 닿아 일을 시작한다(daily.gd): {"creature", "act", "sec"}
signal on_chore(ctx: Dictionary)
## 마을 사람들이 말을 주고받는다: cast = 생물들, lines = [{"by", "text"}]
signal on_gossip(cast: Array, lines: Array)
## 동료가 플레이어의 일을 마음에 둔다(deeds.gd — sign 1 좋게, −1 언짢게)
signal on_regard(creature: Object, change: int)
## 회복될 때
signal on_heal(ctx: Dictionary)
## 내성 굴림 전후
signal on_save(ctx: Dictionary)
## 능력 판정 실패 직후
signal on_check_failed(ctx: Dictionary)
## 내성 굴림 실패 직후(기능 훅 — 불굴)
signal on_save_failed(ctx: Dictionary)
## 공격이 빗나간 직후(기능 훅 — 비할 데 없는 기술)
signal on_attack_missed(ctx: Dictionary)
## 시전 시작
signal on_spell_cast(ctx: Dictionary)
## 무기 액션을 썼다(화면 동작 — {creature, key, target}). 공격 굴림이 있는 것은 attack["weapon_action"]도 붙는다
signal on_weapon_action(ctx: Dictionary)
## 몬스터 내성 행동(숨결·지옥불·생명 흡수·거미줄 등 — 공격 굴림 없음)을 쓴다(화면 — 판정 전, {monster, action(데이터), target, origin(범위 시작 칸), cells(범위 칸)})
signal on_monster_action(ctx: Dictionary)
## 아이템을 쓴다(마시기·먹이기·바르기·던지기·뿌리기 — 화면, 비용을 낸 뒤·효과 전, {creature, verb, item(id), target, cell})
signal on_item_use(ctx: Dictionary)
## 클래스 기능을 쓴다(화면 — Features.use: phase start = 스크립트 전(박자만), done = 뒤 {creature, feature(데이터), target, ok})
signal on_feature_use(ctx: Dictionary)
## 상태가 붙음
signal on_condition_applied(creature: Object, condition_id: String)
## 상태가 풀림
signal on_condition_removed(creature: Object, condition_id: String)
## 칸이 피해 유형을 받을 때
signal on_tile_damage_type(cell: Vector2i, damage_type: String)
## 낙하 시작, 피해 굴림 전(changes.md 2026-11-22). ctx["prevented"] = true로 피해를 막는다.
signal on_fall(ctx: Dictionary)
## 숨긴 물체·함정의 반경에 들어갈 때
signal on_detect_radius(creature: Object, target: Object)
## NPC 시야 원뿔 안에서 절도가 일어날 때
signal on_witness(witness: Object, thief: Object)
## 상태를 건 생물이 그 상태의 대상을 맞혔다(상태 hooks.on_hit_by_source — 사냥꾼의 표식)
signal on_hit_by_source(ctx: Dictionary)
## 무기로 맞혔다(공격자 상태 hooks.on_weapon_hit — 속박의 일격)
signal on_weapon_hit(ctx: Dictionary)
## 짧은 휴식
signal on_short_rest()
## 긴 휴식
signal on_long_rest()
## 파티가 새로 얻었다(줍기·전리품·대화·상점·주문 — Interact.gain. 파티 안에서 넘기기·보관함은 아님). 화면은 획득 알림.
signal on_item_gained(creature: Object, item: String, count: int)
## 경험치를 받았다(Progression.award)
signal on_xp_gained(amount: int, why: String)
## 배경 목표를 이룸(goals.gd): 누구의, 목표 이름 {ko, en}, 받은 영감(0 = 가득이라 경험치)
signal on_goal(owner: Object, title: Dictionary, points: int)
## 큰 지도 길잡이 지점을 찾았다(map_reveal.gd — 화면 알림)
signal on_waypoint_found(map_id: String, waypoint_id: String)

## 맵 장치가 움직였다(contraptions.gd — 화면 연출만): {kind "roll", from, to, art, hit_cells} · {kind "collapse", cells, drop}
signal on_contraption(ctx: Dictionary)
## 증원(encounters.gd — 화면 알림): {kind "sign" 예고 | "text" 나타남, text {ko, en}, round}
signal on_wave(ctx: Dictionary)


## 훅 이름 목록(데이터 검증에서 쓴다).
func hook_names() -> PackedStringArray:
	return PackedStringArray([
		"on_combat_start",
		"on_round_start",
		"on_round_end",
		"on_turn_start",
		"on_turn_end",
		"on_enter_tile",
		"on_leave_tile",
		"on_before_attack_roll",
		"on_after_attack_roll",
		"on_hit",
		"on_miss",
		"on_crit",
		"on_damage_taken",
		"on_hp_zero",
		"on_heal",
		"on_save",
		"on_check_failed",
		"on_save_failed",
		"on_attack_missed",
		"on_spell_cast",
		"on_condition_applied",
		"on_condition_removed",
		"on_tile_damage_type",
		"on_fall",
		"on_detect_radius",
		"on_witness",
		"on_short_rest",
		"on_long_rest",
		# 상태 훅(resolver._hit_riders — 신호 없이 명중 처리 중에 데이터를 읽는다)
		"on_hit_by_source",  # 이 상태를 건 생물이 지닌 생물을 공격으로 맞힐 때(사냥꾼의 표식)
		"on_weapon_hit",  # 이 상태를 지닌 생물이 무기로 맞힐 때(속박의 일격)
	])


## 끌 때(2026-12-27): 걸린 채 남은 지속 주문을 비운다. 정적 변수(Spellcasting.instances)가 세계·콜백을 문 채로 끝나면
## 엔진이 스크립트를 먼저 치운 뒤 그 콜백을 지우다가 메모리 오류로 죽는다("corrupted size vs. prev_size in fastbins").
func _exit_tree() -> void:
	load("res://scripts/rules/spellcasting.gd").instances = {}
