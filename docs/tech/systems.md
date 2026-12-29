# 규칙 쪽 장치 — 자유 탐험·클래스 확장 장치·반응 묻기·퀘스트·주문 쓰는 몬스터

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- 자유 탐험(2026-11-29, changes.md): 화면은 Exploration.live = true로 매 프레임 advance(delta) — walk_to(생물, 칸, 찍은 점, 도착 콜백)는 길만 정하고 시간에 따라 걷는다
  (곡선 = 칸 경계 M → 칸 가운데를 둥글게, 발이 경계를 넘을 때 grid.move_creature, 막히면 서 있는 파티원과 자리 바꿈·1초 넘게 막히면 멈춤). pos_of = 화면이 따를 연속 위치
  (actor_view.free_pos — 전투면 null이라 칸 가운데로 미끄러짐), push_dir = WASD 이어 걷기(끝 0.55칸 전에 다음 칸을 이어 붙임·벽이면 옆으로), take_lead = 고른 묶인 파티원이 앞장,
  묶인 파티원은 리더 발자국 FOLLOW_GAP 1.6칸 간격 대형, 수색 적은 마지막 위치까지 걷고, 맵 생물 patrol(지점 칸 목록)은 순찰. 행동하려 다가가기(_approach)는 걸어간 뒤 도착 콜백에서 다시 실행.
  live = false(테스트·sim)면 move_to처럼 즉시. 캡처 `--walk=x,y`(--goto 뒤에 걷기 시작). tests/test_free_explore.gd.

- 클래스·종족 기능은 코드에 이름을 적지 않는다(룰북 1단계 클래스 확장 원칙): 엔진은 `has_cap("<능력 태그>")`로 검사하고,
  기능 데이터가 `caps`·`grants`·`choice_kind`·`toggle`·`kind reaction`·`icon/glyph/target/explore`·`ai.when`으로 장치를 고른다(`/add-class` 표).
  소지품 칸은 직접 배치가 기본(meta inv_pos — 끌어 옮기기·자리 바꾸기, character_sheet._layout), 소지품은 캐릭터마다(c.inventory, 캠프 보관함 world.stash — scripts/rules/interact.gd), 장비 칸·마법 물품은 scripts/rules/equipment.gd(명세 equipment → 생성기가 AC·무기·착용 효과).
  준비 주문 교체·주문서 학습·의식은 scripts/rules/spell_prep.gd(클래스 `spellcasting.swap` — 준비형은 out_of_combat로 전투 밖 언제나, 아는 주문형은 레벨 업 때 1개, 준비 수 `prepared` = 표 또는 "level_plus_ability", 화면 scenes/ui/spellbook_window.gd — K).
  추천 빌드는 클래스 `default_build`, AI 주문은 주문 데이터로 분류(scripts/ai/spell_roles.gd), 주문 아이콘은 주문 `icon`.

- 반응 '묻기'(2026-12-05): 엔진이 동기식이라 적 턴을 리허설(scripts/rules/rehearsal.gd — 상태 찍기·연출 끄기·되돌리기)로 미리 돌려 첫 질문을 찾고 팝업(scenes/ui/reaction_prompt.gd)으로 물은 뒤 같은 난수로 다시 돌린다(scene_flow._ai_turn, 시험 `--ask_answer=yes --ask=all`). 몬스터 역할은 데이터 ai.role(scripts/ai/tactics.gd role_score — 난이도 hard면 옛 ai.style도, `--difficulty=hard`) 붙어 있는 적이 있으면(tactics.pinned_by — 떠나면 기회 공격할 적, 이탈했으면 없음) 닿지 않는 목표마다 점수 +OA_WEIGHT(4)×수(지능 4 이하 절반) — 탱커를 두고 시전자에게 가다 기회 공격 맞던 것(감사 P1).
- 세계 플래그·퀘스트(2026-12-05): 맵 flag_effects(mark·unlock·break — break는 2026-12-19, 플래그로 물체를 부숨: SurfaceSystem.break_object라 부서짐 연결도 돎)·퀘스트 일지 data/content/quests.json → scripts/rules/quests.gd(apply_flags는 대화 set_flag·맵 진입·불러오기 뒤), 일지 창 scenes/ui/journal_window.gd(J), 미니맵 금빛 표시.
  이야기 상태(2026-12-15): 대화 requires는 Dialogue.requires_met 하나(`!x` 없어야·`a|b` 하나라도·`a|!b` a가 있거나 b가 없거나·`<이름>_in_party` 그 스폰 id의 동료가 파티에 살아 있음).
  긴 휴식 장면: 대화 데이터 `on_long_rest {requires, priority}` → Rest.rest_dialogue가 조건 맞는 것 중 priority 최대를 world.pending_dialogue로(npc 없음). 한 번만 보이게 하려면 대화가 플래그를 켜고 requires에 `!그 플래그`.
  스폰 `story_id`(+`death_flags`) → 죽으면 flags `dead_<id>`(exploration.record_story_deaths — 탐험 틱마다, 파티 제외). 퀘스트 조건 `not`, `flag`는 대화 태그도 인정. 지정표 docs/story/engine_needs.md.
  동료에게 말 걸기(2026-12-15): 캠프(at_camp)에서 영입 동료를 누르면 CompanionTalk.talk_id — 대화 데이터 `companion_talk {who(스폰 id), requires, priority}` 중 맞는 것 priority 최대.
  화면은 scene_explore._explore_action의 "talk"(dialogue 키), 대기 동료면 Dialogue.options()가 첫 노드에 교대 선택지(SWAP_INDEX → Progression.swap, scene_dialog가 고른 사람 바꿈). 시험 `--recruit=id,id --camp --talk_mate=<id> [--talk_at=프레임]`.
  구역 진입 대화(2026-12-16): 대화 데이터 `on_enter {map, zone, requires, priority, npc, once}`(목록도 됨 — 12-23) → ZoneTalk.on_party_enter(exploration._on_enter_tile, 파티원 걸음마다).
  대화 조건부 시작 노드(2026-12-19): 대화 데이터 `starts [{requires, node}]` → Dialogue.start_node(맞는 첫 항목, 없으면 start) — 장소·단계마다 다른 데서 시작(원장실/쉼터의 세레이).
  파티가 없던 구역에 누가 들어서면(world.zone_talk_inside — 저장 안 함, 맵 첫 걸음은 기준만) 맞는 것 priority 최대를 pending_dialogue로. once면 flags `seen_<id>`. 맵별 후보는 정적 캐시.
  플래그 스폰(2026-12-16): 맵 스폰 `when`(requires 문법) → StorySpawns. WorldBuilder.build(opts.story = StorySpawns.story_of(flags, tags, party) — travel.enter·SaveGame.rebuild)가 맞지 않으면 놓지 않고,
  Quests.apply_flags 첫 줄의 StorySpawns.sync가 그 뒤 놓고 치운다(world.held_spawns — 영입 동료·전투 중 제외). 화면은 _refresh에서 맵에 새로 생긴 생물 모두에 ActorView, 치울 때 StorySpawns.nodes도 같이.
  동료 이탈(2026-12-16): 대화 효과 `leave_party {who(스폰 id, 없으면 대화 상대), stay}` → PartyLeave.leave(명단·explore에서 빼고, 짐 보관함, 맵을 떠나면 world.departed — 화면 teardown이 치움). 시험 `--talk_pick=0,1`(--talk_mate 뒤 선택지 차례로).
  물러나는 적(2026-12-16): 맵 스폰 `retreat` → Retreat(TurnManager._on_hp_zero·_on_damaged에서). 0 HP는 info.prevented로 죽음을 막고 HP 1. turns.leave → check_end. `mercy`면 바로 떠나지 않고 무기를 내린 채(메타 yielding) 자기 차례까지 머문다 — 그 사이 0 HP면 정말 죽고, 남은 부하는 다시 싸운다.
  떠난 인물: world.gone(CARRY·WORLD_KEYS) — StorySpawns.mark_gone(맵 인물 "<맵>:<id>" / 동료 id) → WorldBuilder가 opts.story.gone이면 짓지 않음, StorySpawns.sync도 건너뜀. 한마디 EventBus.on_bark → battle_scene 알림 줄.
  맵 옮기기(2026-12-18): 대화 효과 `travel {to, spawn}` → world.pending_travel(맵 이동 칸과 같은 길 — battle_scene이 탐험 중 대화가 끝나면 옮김). 경계 넘기(border_threshold → amber_fields border_entry).
  전투 결과 플래그(2026-12-16): 대화 효과 `result_flags {flags, on, who}` → BattleResults.mark(생물 메타 result_flags). record_deaths(Exploration.record_story_deaths 틱·TurnManager.end_combat)가 죽은 생물의 것과 story_id 사망 플래그를, on_retreat(Retreat)가 defeat 것을 켠다.
  주문 쓰는 몬스터(2026-12-05): 몬스터 데이터 spellcasting(at_will·uses 하루 횟수 묶음·cost bonus_action) → monster_factory._spellcasting(innate_pool), AI simple_ai._monster_spells, 시험 sim_battle cult_l3 `--log`.

- 소모품(2026-12-07, BG3 아이템 2단계): 아이템 행동(마시기·먹이기·물약 던지기·특수 화살·바르기)은 actions.gd가 키 "<동사>:<아이템>"만 넘기고 scripts/rules/consumables.gd(item_keys·execute)가 처리.
  마시기 효과 consumables.apply — heal·temp_hp·apply_condition·remove_condition·modify·advantage·grant_action(extra_modifiers, source "item:<id>"), 아이템 duration {turns}/"until_long_rest", exclusive "elixir"(하나만 — clear_group).
  영약용 수정치: modify ability_min(Creature.ability_mod 하한)·crit_range(resolver.crit_threshold_for)·initiative(turn_manager.roll_initiative)·speed_tiles add "base_speed"(가속). 던진 물약도 item을 넘겨 상태·수정치(Physics.throw_potion).
- 장비 착용 효과(2026-12-07, BG3 아이템 3단계 — 키 목록은 equipment.gd 머리 주석): ability_bonus는 character_builder가 최소값 뒤에 더함, modifiers·advantage는 Equipment.apply_to가 extra_modifiers로,
  grants는 기능 grants 고리에 ["item:<칸>", grants]로 섞여 같은 장치(저항·암시야·기술·at_will·훈련·save_advantage_vs·caps), skill_bonus는 skill_bonuses에, spells는 c.spells + 자원 innate_<id>(recharge·uses).
  명중 효과는 scripts/rules/item_riders.gd extra()가 resolver_hit._hit_riders 첫 줄에서 extra_damage로(특수 화살 메타 arrow_hit도 여기) — once_per_turn은 turn["item_rider_used"], only는 atk kind·weapon_id.
  수정치 stat: saving_throw_flat(ability 있으면 그 능력만 — Creature.save_bonus)·spell_attack(Spellcasting.spell_attack_bonus)·crit_range·initiative·weapon_attack(_and_damage). 치명타 면역 cap no_crits_against → crit_threshold 21.
  술(음식 + effects drunk)은 자기만 마신다(feedable은 물약만). 특수 화살 scripts/rules/ammo.gd — 원거리 세트 주무기가 탄약 속성일 때, Combat.attack 앞뒤로 메타 arrow_hit(resolver_hit._hit_riders가 추가 피해로 읽음),
  use.arrow{hit, slaying, area, splash}. 코팅 use.coat{condition, turns} → 보너스 행동, 상태 묶음 coating — 무기 세트마다 하나(params sets = 바른 세트, Consumables.coat_skips로 그 세트 명중만), 상태 정의 on_weapon_hit 훅 + save_dc. 투척병은 기존 use.throw(Combat.throw_gear). tests/test_consumables.gd.
- 저장·불러오기 v2(2026-12-11): scripts/rules/save_game.gd. 칸 quick·auto·slot1~3 = `user://saves/<칸>.json`(웹은 IndexedDB — docs/WEB_EXPORT.md).
  write = snapshot + meta(header: 시각·맵·리더·레벨) → `.tmp`에 쓰고 rename(쓰다 끊겨도 옛 저장이 남음). parse는 world·creatures 키와 판 1·2만 받는다.
  snapshot(world, full)은 세계 키(WORLD_KEYS — Travel.CARRY 전부 + map_states·shop_stock·return_to·at_camp), 맵 밖 동료(cell null), 표면·구름, 광원(맵 광원 켬/끔·들고 다니는 횃불 — 주문 빛은 주문을 다시 걸 때)까지.
  맵 이동의 map_states는 snapshot(world, false)(겹쳐 쌓이지 않게). rebuild(snap)은 저장된 spec으로 파티·동료를 만들고 WorldBuilder.build(map, skip)로 맵을 세운 뒤 restore — 다른 맵에서도 불러온다.
  화면: 저장 창 scenes/ui/save_window.gd(탐험 메뉴 '저장'·'불러오기' — 칸마다 저장·불러오기·파일로 내보내기·지우기, 파일에서 가져오기), 메인 메뉴 scenes/ui/main_menu.gd(이어하기·새 게임·불러오기 — docs/tech/ui.md).
  F5 빠른 저장·F8 빠른 불러오기, 맵 이동·승리 뒤 auto. 불러오기는 scene_flow._load_snap → _teardown_world(맵 이동과 같은 정리 — 빛 지도 판 번호도 되돌림) → rebuild → _setup_world.
  전투 중 저장 불가(save_no_combat), 패배 화면 '마지막 저장으로' = SaveGame.latest(). 캡처·시험 인자: `--load=<칸>`(시작하자마자), `--load_now=<칸> --load_wait=<초>`(맵을 연 뒤). tests/test_save_web.gd.
  이름이 저장의 열쇠다: 세계를 치울 때 _teardown_world가 옛 노드 이름을 비운다(queue_free는 다음 프레임이라 같은 이름이 겹치면 Godot가 "@Node@…"로 바꾼다). 깨진 옛 저장은 save_names.gd.
  놀던 중 생긴 것(2026-12-27): save_extras.gd — 생물 항목의 `made`(world.summons의 소환수·불려 온 적: 몬스터 사본·부른 이), temp_gifts(긴 휴식까지의 감각·기능), unlink(옛 주문 번호 떼기).
  장면 중(대화·컷신·pending_*)에는 scene_flow._in_scene이 저장을 막고 자동 저장은 끝날 때까지 기다린다. 새 주문 스크립트가 물건·생물을 만들면 opts.restore일 때 되풀이하지 않게 한다(goodberry.gd).
  새 생물 메타·세계 값을 더하면 save_game.gd의 CREATURE_METAS·WORLD_KEYS에 넣을지 본다. 콜백을 담는 정적 변수는 event_bus._exit_tree에서 비운다(끌 때 죽는다).
- 상점(2026-12-11): scenes/ui/shop_window.gd(battle_scene에서 떼어 냄). 값은 Shop.entry(무기·갑옷·아이템 표 모두) — 무기·갑옷이 1gp로 팔리던 것 고침. 상인 금화(shop data gold — Shop.merchant_gold, 긴 휴식 Shop.restock). 되사기(판 물건 목록에 남음). 거래 배율은 BG3 공식(2026-12-13 — Shop.price_mod: 설득·난이도·태도 world.shop_attitude, 창 머리에 '가격 ×P'). 마법 물품 진열(2026-12-13 — Shop._refresh_magic: shops.json magic, 파티 레벨 → 열린 등급, world.shop_magic·shop_roll, 긴 휴식 restock이 shop_roll을 올려 다시 고름).

## 큰 지도 기록·길잡이 지점(2026-12-11)

- scripts/rules/map_reveal.gd. 세계 값 explored {맵 id: 칸마다 0/1 바이트 → deflate → base64}(저장 WORLD_KEYS·맵 이동 CARRY), 풀어 둔 바이트는 world["_reveal"](저장 안 함).
- update(world): 파티원 칸이 바뀌면 둘레 RADIUS 8칸(원 마스크) 드러냄 + WAYPOINT_FIND 3칸 안 길잡이 지점을 waypoints_found {맵: [id]}에.
- 길잡이 지점은 맵 데이터 waypoints [{id, cell, name}] — WorldBuilder가 spawn_cells["wp:<id>"]로 넣어 Travel.enter 도착 자리가 된다. map_check가 걸어서 닿는지·서 있을 칸인지 본다.
- blocked_reason: 전투 중 / 적대 생물이 파티를 알아챘거나(awareness) 6칸 안에서 봄 / 쓰러진 파티원 → 키("in_combat"·"enemy_near"·"downed"), 글은 화면이.

## 재분배(캠프지기 — 2026-12-12)

- 대화 효과 `open_respec` → `world["pending_ui"] = {"respec": 말하는 사람}` → `scenes/ui/respec_flow.gd`가 캐릭터 만들기 화면을 `start_respec(옛 명세)`로 연다(CreationModel.load_respec — 이름·종족·혈통·배경·외형, 취소 단추 → created({})).
- 확정하면 `Rest.respec(world, c, spec)`: 검증 → 100gp → 장비(옛 명세 equipment 또는 c.equipment) 유지한 1레벨 명세로 Builder.reapply, HP·자원 가득. 경험치는 파티 공용이라 레벨 업 창으로 다시 올린다. 전투 중·죽은 사람은 실패(이유를 알림으로).
- 대화 선택지 `cost_gold`는 보이기(options)와 고르기(choose) 둘 다에서 말하는 사람 금화로 검사한다. 테스트 test_rest_dialogue·test_travel_shop.


## 문(2026-12-14 — scripts/rules/doors.gd)

- 데이터: 맵 objects에 `"door": {"open", "art_closed", "art_open", "art_locked"}`, 잠그려면 `"lock"`. MapLoader가 물체를 놓은 뒤 Doors.sync_all, 상태를 바꾸면 Doors.sync가 그림(art)·blocks_movement(잠김일 때만)·칸 플래그 blocks_sight(닫힘)를 맞춘다.
- 자동 열기: GridWorld.move_creature가 들어선 칸마다 Doors.on_enter. 길찾기는 잠기지 않은 닫힌 문을 바닥으로 본다.
- 여닫기: Doors.toggle(grid, cell, by) — 옆 칸, 문간 비어야 닫힘. 화면은 scene_explore.toggle_door(탐험·턴제 공용).
- 그림: 키트 doorway(wood·open·iron…)·locked_door(wood_chained·wood_unlocked·iron_barred·iron_unbarred·open). 앞면 그림뿐이라 동서로 뻗은 벽에만 둔다.

## 레버(2026-12-14 — scripts/rules/levers.gd)

- 데이터: 맵 objects에 `"lever": {"on", "art_off", "art_on", "links": [{"door": [x, y]} | {"trap": "<id>"} | {"flag": "<이름>"}, "do"]}`(물체라 hp·ac 필수). MapLoader가 Levers.sync_all(그림).
- Levers.pull(world, cell, by) — 옆 칸, 결과 notes(연결마다 글 — 화면 알림). 화면은 scene_explore.use_device(문·레버 공용, 턴제는 scene_aim preview "device").
- 그림: 키트 lever(left = 꺼짐·right = 켜짐·broken). 벽 레버(wall_lever)·단추(wall_button·floor_button)는 그림만 있고 아직 안 이음.
- 디버그 패널 함정·장치 탭: '레버 놓기 → 레버 칸 → 연결할 문·함정 칸'(빈 칸 = 세계 플래그 debug_lever_N).
- 연결 적용은 scripts/rules/devices.gd apply_links(레버·압력판 공용 — 문 연결은 숨은 통로면 먼저 드러냄).
- 광원 연결(2026-12-18): `{"light": "<광원 id>"}` — 켜짐이면 맵 광원을 켜고 꺼짐이면 끔(src["off"]). 꺼진 광원은 GridWorld.light_at·화면 빛(light_field·map_view)이 건너뛴다. 맵 light_sources `"off": true`면 처음부터 꺼짐.
- 판정 장치(2026-12-23): 레버 `check`·`once`·`verb` — 화면은 Levers.needs_check면 굴림 창을 띄우고 Levers.attempt(world, cell, by, {result}). 전투 중 행동 1회. 연결 `{"vanish": "<몬스터 id>"}`는 켜질 때 가장 가까운 그 적 하나를 Retreat.retreat로 보낸다(amber_fields 가로등).
- 세기 연결(2026-12-16): `{"count", "need", "flag"}` — world.counters[id] = {장치 이름: true}(레버 "lever:x,y"·압력판 "plate:id"), 켜지면 넣고 꺼지면 뺌, need개면 flag를 켜고 Quests.apply_flags. 플래그는 남는다. counters는 맵 상태로 저장.

## 압력판·숨은 통로(2026-12-14 — scripts/rules/plates.gd·secrets.gd·devices.gd)

- 압력판 데이터: 맵 `"plates": [{"id", "cell", "hold", "links", "dc_find"?, "art_up"?, "art_down"?}]` → world["plates"](물체가 아님 — 같은 칸에 상자·무더기가 올라감). 저장 WORLD_KEYS.
- Plates.update(world): 모든 판을 다시 본다 — 눌림 = creature_at(칸, 시체 포함) 또는 Plates.object_kg ≥ PLATE_KG 5(weight_kg > 길 막는 물체 > 무더기 아이템 무게 합).
  부르는 곳: Exploration._on_enter_tile(누가 어느 칸에 들어서든 — 전투 중에도), Interact.drop_on_ground·take_loot, Combat 던지기.
- 숨은 것 지각: Devices.perceive(함정과 같은 3칸·캐릭터마다 1회·지혜(지각)) — Exploration 파티 칸 들어섬에서 Plates.on_party_enter·Secrets.on_party_enter.
- 숨은 통로 데이터: `"secrets": [{"id", "cell", "dc_find", "door"?}]`(칸은 벽 글자) → MapLoader가 Secrets.hide_all(찾기 전 칸 플래그 wall).
  찾으면 Secrets.reveal: wall을 걷고 문 물체(기본 secret_panel.closed/open, 돌 HP 30·AC 17 — door로 덮어씀)를 놓아 Doors.sync. 맵 found: true면 WorldBuilder가, 불러오기 뒤엔 SaveGame.restore가 apply_found(+ Doors.sync_all).
- 그림: map_traps.sync_plates(battle_scene._refresh — 숨은 판 제외, pressure_plate.up/pressed 바닥 데칼).
- 디버그 패널: '압력판 놓기 → 판 칸 → 연결할 칸'(hold, 발견 끄면 숨김 DC 13)·'숨은 통로 만들기 → 벽 칸'(발견 끄면 숨김 DC 12)·'모두 발견 처리'가 판·통로도 드러냄.
- 테스트 공간: 압력판(16,12) → 방 서쪽 숨은 통로(19,12, DC 20), 숨은 압력판(12,13, DC 13·고정·플래그 sandbox_plate), 방 북쪽 숨은 통로(23,10, DC 12).

## 무단 침입(2026-12-18 — scripts/rules/trespass.gd)

- 맵 `private_zones: [{zone, faction, allow, warn, grace}]` → world.private_zones. Exploration이 파티원 걸음마다(구역 진입 대화 뒤)·틱마다 Trespass.check.
- 그 세력의 중립 생물(무력화 아님)이 시야 원뿔로 보면(어스름에서 숨어 있으면 은신 대 수동 지각 — Stealth.sight_of) 처음엔 바크 경고, 경고 뒤 grace틱(기본 2) 지나 다시 보이면 Resolver.provoke(그 세력 전부 적대) → 탐험이 전투를 연다.
- allow(대화 requires 문법 — 예 `leonic_in_party`)가 맞으면 침입 아님. 전투 중·대화 대기 중엔 보지 않음. 상태 world.trespass[구역] = {warned, left}(맵 상태로 저장).
- 같은 영주 밑이라도 장원 보초와 헌납 행렬은 세력을 나눈다(vartan_manor·vartan) — 장원에서 들켜도 헌납 장면은 남는다.

## 조사 조건·스폰 이름(2026-12-18)

- 조사(examines) `requires`: Interact.examine_open(완료 아님 + 대화 requires 맞음)일 때만 강조·살펴보기(scene_explore·highlights 같은 함수).
- 맵 스폰 `name {ko, en}`: 몬스터 데이터 이름을 덮어씀(평민 몬스터로 만든 이야기 인물 — 과부 이다 등).

## 그림자 칸·깨지면 터지는 물체(2026-12-18 — scripts/rules/shadow.gd·burst.gd)

- 칸 플래그 `shadow`(맵 flags 층): 규칙 빛 단계는 그대로. 빛에 묶인 생물(light_bound)은 Shadow.frozen_at — 밝음이고 (그림자 칸이 아니거나 광원 밝음 반경 안)이면 턴 시작에 굳음(TurnManager.begin_turn).
  화면: light_field.dark_of가 그림자 칸 기본 어둠을 SHADOW_DARK(0.3)로 — 광원이 비추면 다시 밝게.
- 물체 `burst {damage, damage_type, radius, save, dc}`: SurfaceSystem.break_object → Burst.explode(원형 마스크 안 생물 내성 성공 절반). 해 조각(amber_fields 구덩이).

## 맵 장치 2 — 쏟기·굴러가는 바위·무너지는 바닥·부서지면 연결(2026-12-19 — scripts/rules/contraptions.gd)

- 장치 연결(devices.apply_link)에 셋: `{"surface", "cell", "radius"}` 쏟기(SurfaceSystem.place_surface — 반응 연쇄 그대로), `{"roll": 물체 id}`, `{"collapse": 무너짐 id}`. 켜질 때만.
- 물체 `on_break: [연결…]` — SurfaceSystem.break_object가 world_ref(WorldBuilder가 넣음)로 Devices.apply_links를 부른다(쐐기 → 바위, 받침 → 무너짐).
- 굴러가는 바위: 물체 `roll {dir, max, damage, damage_type, save, dc}` — 한 칸씩, 벽·통행 불가·오르막·맵 끝에서 멈춤, 내리막은 계속. 막는 물체는 tile_damage로 치고 멈춤(통이면 깨짐).
  지나는 생물 내성: 실패 = 전부 + 넘어짐, 성공 = 절반. 거대 생물에 부딪히면 멈춤. 멈춘 칸에 `roll`을 뗀 채 다시 놓는다.
- 무너지는 바닥: 맵 `collapses [{id, cells, drop, max_kg?, surface?}]` → world["collapses"](저장 WORLD_KEYS). max_kg는 Plates.update가 잴 때마다(생물 weight_kg + 물체 무게 합),
  무너지면 칸 높이 −drop(0 아래 없음)·칸마다 실제로 내려간 만큼 낙하(Physics.fall)·surface. 불러오면 Contraptions.restore가 높이를 다시 내림.
- burst `note`: 터질 때 기록 글(화약통·매단 짐). 물체 `art_up`: 그림을 키트 도트만큼 위에(map_surfaces — 매단 짐·샹들리에).
- 화면 알림: `EventBus.on_contraption` {kind roll, from, to, art, hit_cells} · {kind collapse, cells, drop} — 연출은 scenes/battle/vfx_contraptions.gd(docs/tech/fx.md).
  `Contraptions.roll_path(grid, id)`: 지형·물체만 보고 굴러갈 칸 미리 보기(생물 무시 — AI용).
- AI 환경 해법(scripts/ai/hazards.gd — tactics.pre_turn 3번, 옛 `_explode`를 넓힘): 쏠 물체 = 내용물(반지름 + 1)·burst(반지름)·on_break roll(roll_path)·collapse(그 칸).
  효과 칸에 적이 아닌 생물(자신·아군·중립)이 하나라도 있으면 고르지 않는다. 적 수 기준: 바위·무너짐 1명↑, 나머지 2명↑. 사거리(effective_range)·시야 안의 것만, 적 많은 것 → 가까운 것.
  파티 AI는 원거리 묶음 Combat.attack_object, 몬스터는 가장 긴 원거리·both 행동으로 `CombatMonster.monster_attack_object`(행동 하나, d20 + bonus ≥ 물체 AC, 20 명중·1 빗나감, 첫 피해 주사위 → tile_damage).
  리허설(반응 묻기)은 격자 변수를 찍고 시그널을 끄므로 미리 돌린 사격·연출은 되돌려진다.

## 이야기 물건 쓰기(2026-12-23)

- 대화 효과 `take_item {item, count}`(dialogue.gd): 파티 소지품 → 모자라면 보관함(stash). 선택지는 플래그(`has_…`)로 열고, 조각을 쓴 노드에서 빼낸다. 시험 tests/test_seventh_gate.gd.
- 대화 효과 `pacify {faction}`(2026-12-24): 세력을 적으면 대화 상대가 아닌 그 무리를 중립으로 눕힌다(처치 경험치). 레버 연결 `vanish`의 `note {ko, en}` = 알림 글. 대화 `speaker_figure: "<figures id>"` = 생물이 아닌 사람이 말할 때 카메라·초상을 그 모습으로(scene_dialog `_speaker_figure`). 시험 tests/test_olune_sanctum.gd.

## 빠져나가면 끝나는 전투·대화 뒤 한마디(2026-12-24 — 호박 정원)

- 빠져나가기(scripts/rules/zone_escape.gd): 맵 `escapes [{zone, faction, set, clear}]`. 파티가 걸을 때마다·턴 끝마다 `check` — 살아 있는 파티(쓰러진 이 포함) 모두 구역 밖이면 `end_combat("fled")`, `set`·`clear` 플래그, `Quests.apply_flags`. AI는 `leash`(그 세력은 구역 안 칸에서만 멈춤)·`out_of_leash`(구역 밖 상대는 맨 뒤로)로 구역을 지킨다. 화면은 scene_turns의 `fled` 갈래(배너 → 바로 탐험).
- 깨어나는 석상: 석상은 `figures`, 싸우는 몸은 같은 칸의 조건부 스폰. 둘의 `when`을 `garden_awake`로 갈라 둔다. `apply_flags`는 figures를 먼저 맞춘다(칸이 비어야 스폰이 그 자리에 선다).
- 조건 문법의 맨 앞 `!`는 항목 전체에 걸린다: `!a|b` = 둘 다 없음. 둘째부터의 `!`는 그 이름에만(2026-12-26): `a|!b` = a가 있거나 b가 없거나.
  예) 살려 준 사람은 다음 자리에도 나온다 `spared_x|!dead_x`, 봉기 중에만 비켜 있다 `freed|!uprising`.
- 대화 보상(경험치·금화·물건)은 노드든 선택지든 상대마다 한 번(`got_<대화>_<노드>[_o<번호>]_<상대>`). `take_item`이 든 선택지는 거래라 되풀이된다.
- 대화 효과 `hostile {faction}`: 대화 상대가 생물이 아닐 때(`speaker_figure`) 그 세력을 적으로 돌리고 전투를 연다.
- 대화 `after [{who, requires, text}]`(scripts/rules/after_talk.gd): 대화가 닫힌 뒤 파티에 있는 동료의 한마디. 한 번씩만(`bark_<대화>_<이름>`).
- 이동 칸 `when`(exploration.gd). 시험 tests/test_amber_garden.gd.

## 3막 장치 (2026-12-24 — 칼레단·해시계탑)

- 같은 편(scripts/rules/allies.gd): 맵 `allies [{zone, faction, when}]`. 그 구역 전투가 열릴 때 팀을 `party`로, 끝나면 `neutral`로.
- 레버 연결(devices.gd): `{pacify: <세력>}`·`{dim: <스폰 id>, action}`·`{if: <조건>}`(맞을 때만 이 연결), 레버 `requires`.
- 이어지는 장면(story_next.gd): 대화 `on_flags`. 화면이 쉬는 틈(battle_scene)마다 `check`. 꼭대기 차례 = 이렌 40 → 브루나 30 → 사이라 20 → 마지막 종 10.
- 에필로그(epilogue.gd 고르기 · scenes/ui/epilogue_screen.gd 화면): 데이터 data/content/epilogue.json. 글을 고치면 각본 03_act3.md 7절도 같이. 캡처 `--flags=world_sun_set,… --epilogue=<장 번호>`.
- 전투 구역은 칸의 첫 번째 구역을 쓴다 — 겹치는 대화 구역은 맵 `zones` 목록 뒤에. 도착 스폰 id는 `_entry`로 끝나야 파티로 만들어지지 않는다.
- 시험 tests/test_calledan.gd·test_gnomon.gd·test_epilogue.gd.

## 스테이지 개별화 장치 (2026-12-24)

- 꼭대기 싸움의 변화 arena.gd(도는 바늘 그림자·무너지는 고리 — 규칙 결정 rules/changes 4단계), 장치 contraptions.gd.
- 맵 `floods`(물 높이 바꾸기)는 `mask`·`surface: "none"`(표면 없음 — 밑이 트인 틈)을 받는다. `flag_effects`에 연결(link) 켜고 끄기.

## 중첩·주문 이어 걸기 (2026-12-24 — scripts/rules/stacking.gd · spell_restore.gd · spell_variants.gd)
- `Creature.modifier_entries()`가 `Stacking.strongest()`로 같은 이름(주문 id · 물약 `stack` · 출처 글자)·같은 효과를 하나로 거른다. 목록에는 다 남아 있어 하나가 끝나면 남은 것이 이어진다. `builder`(장비·기능) 항목은 거르지 않는다 — 같은 물건 둘은 `Equipment.active_effects`가 하나로.
- 생물 값을 바로 바꾸는 주문은 `Stacking.add_hp_max·add_sense·set_field`로만 바꾼다(인스턴스 `reverts`). 먼저 건 것이 먼저 끝나면 되돌릴 값을 뒤엣것에 넘긴다. 장비 교체(`Builder.reapply`) 뒤에는 `Stacking.reapply`가 다시 얹는다.
- 저장: `SpellRestore.snapshot/restore` — 다시 시전하지 않고 상태·수정치만 대상 모두에게 다시 건다(회복·피해·시전 훅 없음, 고른 갈래 유지). HP는 저장값. 맵 이동은 `pack/unpack`.
- 주문이 지금 세계의 것인지는 `Spellcasting.in_world`(격자 노드)로 가른다 — 세계 사전을 `==`로 견주지 않는다.
- 갈래: 주문 데이터 `variants{key, options}` → 시전자 `options["variant:<주문>"]` → 시전 opts. 화면은 `scenes/ui/spell_variant_row.gd`.

## 난이도·조우 보탬(2026-12-24 — 계획과 측정 docs/DIFFICULTY.md)

- `data/rules/difficulty.json` 세 단계를 `scripts/rules/difficulty.gd`가 읽는다. 적 몬스터 데이터의 **사본**(meta "monster")을 고치므로 살펴보기·명중 확률·AI가 같은 수를 본다.
  사본에 "difficulty" 표시가 남아 두 번 걸리지 않는다. 저장한 적은 늘어난 최대 HP를 이미 갖고 있어 HP는 기본값일 때만 건다.
- `data/content/encounters.json`(맵·전투 구역마다 하나): `waves` 증원, `elite` 정예 배율, `spoils` 전리품. 엔진은 `scripts/rules/encounters.gd`. 예고 글이 가리키는 이는 `caller`(스폰 id) — `on_wave`에 생물로 실려 가고 town_life.gd가 그 머리 위에 "증원을 부른다"를 띄운다.
  증원은 `EventBus.on_wave`(sign 예고 / text 등장)로 화면에 알린다. 한 번 온 것은 `world.waves_done`에 남고 저장된다.
- 우두머리 전설적 행동: 몬스터 데이터 `legendary {count, actions}`, `scripts/rules/legendary.gd`가 TurnManager.end_turn에서 부른다.
- AI 몰아치기·쓰러진 상대 노리기: `scripts/ai/tactics.gd` focus_bonus·finish_target — 값은 난이도 표.
- 성장 곡선: `data/rules/pacing.json`(맵마다 경험치 배율·최소 레벨)을 `scripts/rules/pacing.gd`가 읽는다. 배율은 Progression.award 한 곳에서만 곱하고(디버그 제외), 최소 레벨은 Travel.enter가 처음 들어설 때 채운다.
- 사격 자리: 걸어서 닿지 않는 상대에게는 `scripts/ai/shoot_spot.gd`가 쏠 수 있는 칸을 고른다.

## 월드 확장 장치·도구 (2026-12-24 — docs/content_expansion/DESIGN.md)
- 버티기 `scripts/rules/hold_out.gd`: 맵 `holds` [{zone, rounds, faction?, when?, set, sign, text}]. TurnManager가 전투 시작·라운드 시작·끝에 부른다.
- 증원의 `party`(2~4): 파티에서 살아 있는 사람이 이 수보다 적으면 예고도 증원도 없다. 동료가 먼저 거절하는 골짜기 조우에 쓴다(2026-12-26).
- 증원으로 오는 도움: 조우 `waves`에 `links`(장치 연결)를 쓰면 적 대신 그 연결이 켜진다. 난이도와 무관하고 `when`으로 앞서 한 일을 읽는다(예: act3_echoes_encounters.json — 종골의 종·별빛 닻줄이 꼭대기에서 해의 칼을 무디게 함). 시험 tests/test_starwreck.gd.
- 차례 맞추기 `scripts/rules/sequences.gd`: 장치 연결 `{"sequence", "step", "of", "flag", "wrong"}`. 어디까지 눌렀는지는 world["counters"]에 저장.
- `devices.gd`의 깃발 연결은 깃발이 바뀔 때만 `Quests.apply_flags`를 부른다(물 → 인물 → 자물쇠 차례. 잠긴 칸에는 인물이 설 수 없어 물이 먼저).
- 지역 데이터는 `data/content/regions/<지역>_<items|quests|encounters|shops>.json`. `tools/maps/<지역>.py`(맵)·`<지역>_story.py`(콘텐츠)로 다시 굽는다(이미 있는 대화·몬스터는 건드리지 않는다 — 그 둘은 JSON이 원본). 글틀은 `content.py`, 맵 틀은 `region.py`.
- 시험 틀 `tests/region_case.gd`(대화를 실제 선택지로 걷기·저장 왕복), 공통 점검 `tests/test_region_content.gd`(닿는 자리·켜는 곳 없는 깃발·얻는 곳 없는 물건·끝이 둘 이상인 퀘스트). 새 지역은 `REGIONS`에 이름만 더한다.
- 시뮬 조우는 `tools/sim_regions.json`(`flags` = 켜 둘 깃발).
- 지역 깃발 목록은 `python3 tools/maps/region_flags.py` → docs/story/flags_regions.md(생성물), 지역마다 얻는 경험치 어림은 `python3 tools/region_xp.py`.

## 마법 물품 효과 (2026-12-25 — scripts/rules/item_traits.gd · item_fx.gd · gear_actions.gd)
- 아이템 `equip`의 `while` = 조건이 맞을 때만 듣는 수정치, `procs` = 사건(공격·내성·턴 시작·이동·상태 걸림 …)에 하는 일, `reduce` = 받는 피해 줄이기, `strikes` = 무기 명중에 더하는 피해, `light` = 빛, `actions` = 장비가 주는 행동.
  사건은 `ItemTraits.fire(사건, 생물, …)` 한 곳으로 들어오고, 하는 일은 `item_fx.gd`가 종류마다 하나씩 갖는다. 적이 아닌 상대의 사건은 세지 않는다(FOE_EVENTS).
- 장비 행동은 `data/rules/weapon_actions.json`의 `wa_g_*`(`"kind": "gear"`는 gear_actions.gd가, 나머지는 무기 액션 그대로). 동작은 있는 것을 같이 쓴다 — `tools/skill_motions.py` GEAR_SAME.
- 카드 글: 자동(scenes/ui/gear_text.gd) + 아이템 `equip.text` 줄.
- 빛나는 장비의 광원(`gear_<이름>`)은 갈아입기·맵 들어가기·불러오기에서 `sync_lights`가 다시 센다.

## 되풀이하는 싸움·빼앗긴 이름 (2026-12-27 — 결정 rules/changes/3_combat.md)

- 되풀이 `scripts/rules/time_loop.gd`: 조우 데이터 `loop`(붙든 이·라운드·포격·글). `rehearsal.gd`의 `take`로 전투를 연 순간을 찍고 `restore(…, live = true)`로 되감는다(굴림 기록·화면 연결은 남긴다).
  기록은 `world["loop"]["tape"]`(객체)에 둔다. **정적 변수에 두지 않는다** — 신호 연결이 들어 있어 끌 때 엔진이 죽는다.
  화면: `on_contraption` kind `rewind`(vfx_boss.gd — 번쩍임, `actor_view.stand_now`), 기억 칸은 highlights.gd, 라운드 글은 `TimeLoop.label`.
- 이름 `scripts/rules/name_theft.gd`: 몬스터 내성 행동에 `"steals_name": true`. 물음은 `data/content/true_names.json`(id = 동료 id, 새 동료를 넣으면 한 줄 더한다 — 시험이 확인).
  행동 `speak_name`은 빼앗긴 사람이 있을 때만 막대 맨 앞에 뜬다. 막대의 빠른 열쇠(hotbar.gd `_quick_key`)에 `stolen_names`가 들어 있다.
  이름을 화면에 쓸 때는 `Creature.label()`을 쓴다(상태 `name_taken`이면 "———").
- 리허설은 세계를 가리키는 변수(`world`·`world_ref`)를 찍지 않는다 — 찍으면 되돌린 뒤 규칙 노드가 복사본을 본다.

## 우두머리 장치 (2026-12-25 — scripts/rules/boss.gd, 결정 rules/changes/3_combat.md)
- 몬스터 데이터 `phases`(HP 비율마다 한 번 바뀜)·`omens`(예고 공격)·`legendary.move`. 쓸 수 있는 키는 boss.gd 머리말과 monster.schema.json.
- TurnManager가 부른다: `_begin_group` → `Boss.update`(단계·수호막·끊김), `begin_turn` → `Boss.turn_start`(떨어짐 → 새 예고). 상태는 `world["boss"]`(저장됨).
- 말을 못 하는 괴물의 예고는 `"narrated": true` — 말풍선 대신 이름 없는 서술로 나온다.
- 예고 칸은 `Arena.refresh`가 grid 메타 "warned"에 합쳐 AI가 피하고(`Boss.step_out` — 턴 끝에 비킴), 화면은 highlights.gd가 붉게 칠한다. 연출은 scenes/battle/vfx_boss.gd(on_contraption omen·omen_land·phase·unward).
- AI: 수호막 두른 적은 뒤로 미룸(tactics.gd), 스스로 쓰는 순간이동(`Boss.blink_spell`), 여러 대상 제압 주문 `ai.role: "mass"`.
- 보기: `--map=test_arena --monster=<id> --combat --do=omen:<id>@0,0`(id 뒤 `!` = 떨어지는 것까지). 시험 tests/test_boss.gd. 난이도는 `tools/sim_battle.gd`의 그 조우로 잰다(사람 모형도 붉은 칸을 비킨다).

## 살아 있는 세계 (2026-12-25 — 결정 rules/changes/2·3·5)

- **말 걸기는 모두에게(2026-12-27)**: 잡담은 `tools/story/smalltalk/*.py`에 쓰고 `python3 tools/story/small_talk.py`로 `data/dialogues/st_*.json`과 맵의 `dialogue`에 넣는다. 잡담 대화는 `small: true` — 들켰을 때 싸움 대신 열리지 않는다(`exploration._talker_of`).
  맵 `figures`도 `dialogue`를 가질 수 있다(산 사람). 굳은 사람은 `data/content/figure_looks.json`의 한 줄이 나온다(`figures.gd look_of`). tests/test_small_talk.gd가 새 맵까지 점검한다.
- **대화 조건** `talk_tokens.gd`: `class: species: item: regard: fond: kin: wanted:` 같은 말머리. 자리에 붙은 말(시체·짐승)은 `talk_spots.gd` — 대화 데이터 `on_spot`.
- **호감도** `favor.gd`: `world["favor"]`(−100~100). 들어오는 길 셋 — 대화 선택지 `marks`·`favor`(Favor.hear, 같은 말은 `favor_said`로 한 번), 사건(Deeds.mark → deeds.json `size`·`favor`), 대화 효과 `favor {who, add}`. 바뀌면 `EventBus.on_regard(동료, 바뀐 점수)`. 조건 토큰 `favor:tis_40`.
  따지기·떠나기는 대화 `favor_<동료>` 하나에 세 노드(`starts`로 고름), `StoryNext.check`가 이야기 장면이 없을 때 연다. 깃발 `favor_<동료>_1~3`, 떠나면 `<동료>_walked_out`. 옛 저장은 장부에서 옮긴다(from_ledger).
  선택지 표식은 표 `tools/story/data/option_marks.txt` → `python3 tools/story/option_marks.py`(`--check`로 표와 데이터 견주기). patch.py로 선택지를 갈아 끼웠으면 다시 돌린다. 동료별 끝 점수는 `sim_story.gd`의 '호감도' 줄.
- **사건 장부** `deeds.gd`(동료의 표식 여덟·공동체의 마음·상대의 기억) · **법** `law.gd`(추궁·벌금·수배) · **소매치기** `pickpocket.gd`. 데이터 regard·crimes·communities·deeds·pockets.
- **목격** `witness.gd`(2026-12-26): 탐험 중 적대 행동 → Actions.execute가 strike()를 불러 전투·들키지 않음을 가른다. 중립은 Resolver.provoke가 맞은 이만 돌리고 `world["struck"]`에 적는다(무리째는 turn_hostile). 메타 `slain`(몰래 죽은 시체)·`body_found`·`inquest`(살피는 이웃)·`strike_wait`(6초 한 번). 시체를 본 이웃의 추궁은 law.gd + 대화 law_body(crimes.json의 dialogue·lasting).
- **전리품** `loot.gd` + loot_tables(묶음 `bag`, 줄의 `pick`)·loot_items, **상점** `shop.gd`(신뢰·선물·되사기·마법 진열).
- **상점 선반** shops.json `shelf: [{bag, count, level}]`(2026-12-28): `Shop.open_shelves` — loot_tables의 묶음에서 골라 마법 진열과 함께 종마다 바뀐다.
- **배경 목표** `goals.gd`(2026-12-28): 일어난 일은 `Goals.notice(world, 종류, 값들)`로 알리고, 맞는 목표는 backgrounds.json `goal_info.when`이 정한다. 이루면 `EventBus.on_goal`(notify_feed.gd). 화면 `scenes/ui/goal_rows.gd`.
- **소환수의 수명·일어나는 시체** `summon_life.gd`(2026-12-28): 생물 메타 `summon_turns`(제 턴 끝마다 −1, 없으면 긴 휴식까지). 죽은 뒤 Resolver._hp_zero가 `after_death`를 부르고, 반응 기능 데이터의 `trigger`(`enemy_dies_nearby`·`cursed_slain`)·`range_tiles`·`resource`로 누가 일으키는지 고른다. 시체를 쓰면 `use_up`(기록 → 지닌 것은 바닥 → 맵에서 빼고 `mark_gone`). 슬롯 없이 주문을 쓰는 기능은 `script: ki_spell` + `spell`.
- **변신 그림** `cutout.gd art_of`(2026-12-28): 메타 `beast_form`이면 그 몬스터의 인형·초상. `actor_view.gd _reshape`가 사람·짐승 뼈대를 통째로 갈아 끼운다.
- **주문이 여는 선택지**: `requires`에 `charmed`·`suggested`·`disguised`·`ancient_text`·`truth`. 표 `tools/story/data/spell_options.json` → `python3 tools/story/spell_options.py`. 판정은 `TalkTokens.tag_on`.
- **던지기** `throwing.gd`(행동 키 `throw:<x>_<y>`) · **비살상** `nonlethal.gd`(`options.nonlethal`, 메타 `spared`, 깃발 `spared_<이름>`).
- **종** `bells.gd` + bells.json: `quests.apply_flags`가 맨 먼저 부른다. 깃발 `bell_<n>`이 켜지면 스폰 `when`·빛 대본·대화 조건이 저절로 따라온다. 새 종 뒤 변화는 새 코드 없이 데이터에 `bell_<n>`만 쓴다.
- **일감표** `daily.gd` + chores.json·gossips.json: 탐험 틱에서 0.2초마다. 화면은 `scenes/battle/town_life.gd`(동작 `chore_*`는 `tools/base_motions.py`). 캡처 `--daily=1`.
- **출처 점검** `python3 tools/item_sources.py`: 마법 물품이 어디서 나오는지, 출처 없는 것·unique 표시 빠진 것. 전투 시뮬 `sim_battle.gd --brand=<힘,…>`은 낙인의 힘을 준 파티.
- **덧붙이기 도구** `tools/story/patch.py` + `tools/story/patches/*.py`: 생성기가 만든 대화·맵에 더할 것은 모두 여기에 쓴다(여러 번 돌려도 같다). 맵을 다시 구웠으면 이것을 다시 돌린다(끝에서 `map_text.py`까지 돈다).
- **글의 원본(2026-12-25부터)**: 대화·일지는 `data/`의 JSON이 원본이다. `content.py`·`os_data.py`·`talk_lines.py`는 이미 있는 대화를 덮어쓰지 않는다. 조사 성공·실패 글만은 맵을 다시 구우면 사라지므로 `tools/story/map_text.json`이 원본이고 `map_text.py`가 맵에 얹는다(`--check`).
- **글 고치는 도구** `tools/story/revise.py`: `--dump <대화>`로 읽고, `{대화: {"노드"·"노드#선택지"·"노드~says"·"노드@덧붙는 줄"·"after*번째": [ko, en]}}`로 고친다. 글자만 바뀌고 구조와 줄 모양은 그대로다(`노드#선택지>`·`노드#선택지!`는 아래 대답을 새로 끼운다). `"data/….json"` 키면 컷신·에필로그·몬스터 등의 글도 JSON 경로로 고친다.
- **고른 말에 대한 대답(2026-12-25)**: 선택지의 `reply`(goto·성공)·`fail_reply`(판정 실패)가 있으면 도착한 노드의 글 대신 그것을 보여 준다(`Dialogue.answer`). 노드의 효과·선택지는 그대로다. 여러 선택지가 한 노드로 모일 때 쓴다.
- 글 점검: `tools/story/check_voice.py`(표기·말높이·똑같은 글·긴 글, `--stats`), 시험 tests/test_story_text.gd.
- **낙인** `brand.gd`(힘·물듦·거래, 데이터 brand_powers.json) · **이름의 책** `names_book.gd`(+ name_lines.json) · **따라가는 퀘스트** `quest_track.gd`.
- **동료** 잡담 `banter.gd` + banters.json(화면은 on_gossip → town_life.gd) · 약속 `vows.gd` + vows.json(turn_manager가 전투 시작에 부른다) · 갈등은 대화 데이터 `companion_talk`(w9_clash.py의 `clash()` 하나로 한 쌍). 대화 노드 `says`(조건이 맞는 첫 글을 text 대신), 조건 `most:<동료>_<표식>`. 깃발 `wait_*`는 긴 휴식에 지워진다.
- **연금술** `alchemy.gd` + recipes.json(id = 만들어지는 아이템), 창은 `scenes/ui/craft_window.gd`(소지품 창 [재료 섞기], 캡처 `--sheet=1 --craft=1`).
- 사당의 싸움(2026-12-26): 맵 `zone_rewards`에 `when`(이 조건이 맞을 때만 정리를 본다)·`set`(정리하면 켤 깃발). 대화 효과 `hostile`의 `faction`이 말 상대의 세력과 다르면 그 세력만 덤빈다. 맵 `allies`로 함께 싸운 영입 대상(companion)은 쓰러져도 싸움 뒤 1 HP로 일어난다(allies.gd).

## 감옥에서 시작 (2026-12-26)

- 새 게임은 `WorldBuilder` 옵션 `solo` — 주인공 자리 말고 기본 파티 자리를 비운다.
- 빼앗긴 짐 `scripts/rules/confiscate.gd`: 맵 `confiscate: "<물체 id>"`면 파티의 장비·소지품을 그 상자에 넣고(`seized`에 입었던 칸), 꺼내면 주인이 저절로 다시 입는다.
- 잠깐 함께하는 사람: 대화 효과 `leave_party`에 `"again": true` — 이 맵에서만 사라진 것으로 적어 다른 맵에서 다시 만난다. 제 장비는 그대로 갖고 간다.
- 대화 효과 `hurt {dice}`: 말하는 사람이 다친다. HP 1 밑으로는 내려가지 않는다.

## 먼저 거절하는 동료 (2026-12-26)

- **합류 전 장부** `deeds.gd`: 만난 사람(regard.json `met` 깃발이 켜지고 `<id>_recruited`·`dead_<id>`가 없는 이)도 하는 일을 본다. 12칸 안이거나, 공동체의 마음이 바뀐 일(deeds.json `standing`)이면 소문으로 듣는다. 대화 효과 `regard`에 `who`를 적으면 그 사람만(직접 말해 준 일).
- 대화·스폰 조건 `warm:<id>`(마음 2 이상)·`cool:<id>`(0 미만). `fond:`·`sour:`(±3)는 그대로.
- **볼일을 보러 옮겨 가기** 맵 스폰 `posts [{cell, when, facing, dialogue}]`(`story_spawns.gd`): 조건이 맞는 마지막 자리로 간다. 보는 앞에서 사라지지 않게 파티가 두 자리에서 모두 8칸 넘게 떨어졌을 때 옮긴다(깃발이 바뀔 때와 걸을 때 본다). 불러오면 자리와 대화를 조건으로 다시 정한다.
- **없어진 맵의 저장** `save_migrate.gd` `GONE`: 그 맵에 서 있던 저장은 새 맵에서 열리고, 다녀온 저장은 흔적만 지운다. 맵을 또 뺄 일이 있으면 한 줄.

## 감방 튜토리얼의 장치 (2026-12-26 — 결정 rules/changes/2·4·7)
- 맵은 `tools/maps/tithe_cells.py`가 만든다. 방 차례 = 배우는 차례. 도면의 빈칸 + 층 `rock: true` = 파지 않은 바위(다락으로 그리지 않는다).
- **판정 거들기** `check_help.gd`: `check.adv`/`dis` `[{requires, why}]`(대화·레버). 판정에 붙는 점수 목록·확률·굴리기 전 도움은 `check_parts.gd`(of·helpers·aid — 카드 합 = ability_check의 bonus, 시험 test_check_parts). ability_check 결과의 `dice_added`(도움 주사위 눈들)·`inspired`(바드의 격려)로 창이 셈을 되짚는다.
- **내려앉는 천장** `cave_in.gd`: 맵 `cave_ins`. 상태 `world["cave_in"]`(저장). 달아나기는 `escapes`(zone_escape.gd)와 짝.
- **침상 방** 맵 `bunks`(Rest.bunk) · **쓰러지는 이웃** 스폰 `downs` · 봉기는 `allies`에 깃발 `tc_revolt`.
- **배움 카드** `tutor.gd`: `when.did`(roll·save·steal·short_rest·long_rest·favor)는 그 일을 처음 한 뒤에 뜬다. 감방에서는 카드를 끌 수 없다.
- 조는 간수: 중립 + `private_zones`(한 번 고함 → 적대). 열쇠는 `pockets.json`의 `tc_gaoler`.

## 내기 놀이와 작은 퀘스트 (2026-12-26 — 결정 rules/changes/5)
- **놀이** `table_games.gd`(판은 사전 하나, 화면 없이 시험), 창 `scenes/ui/table_window.gd`, 상대 `data/content/tables.json`(스키마 table). 상태 `world["tables"]`(저장·맵 이동에 따라감, 긴 휴식에 `new_day`).
- 여는 길: 대화 데이터 `table: <id>`면 '한 판 둘래?'가 저절로 붙고(Dialogue.TABLE_INDEX), 노드 효과 `play_table`로도 연다 → `world["pending_ui"]`. 캠프 동료는 `camp_<이름>`.
- 판돈 `stakes[{gold, prize, flag, requires}]`. 물건을 따면 `flag`가 켜져 퀘스트로 이어진다.
- **작은 퀘스트** 대화는 `data/dialogues/sq_*`, 자리는 `tools/maps/small_quests.py`(네 맵, 다시 돌려도 같다). 깃발 머리말: wn(빨간 문)·bt(장화)·bx·rw(상자)·dn(품삯)·lc(마지막 잔). 시험 tests/test_small_quests.gd.

## 동료와의 밤 (2026-12-26 — 결정 rules/changes/5)
- `bonds.gd`: 곁에 있는 동료(`present`), 연인(`in_love`), 긴 휴식 장면의 상대(`seats`). 깃발 `spark_`·`love_`·`true_`·`ended_`<동료>. 대화 조건 `here:`·`love:<동료>|any|two`, 효과 `love_only`.
- 긴 휴식 장면 `on_long_rest`에 `who`를 적으면 그 동료가 상대가 되고, 같은 priority면 호감도가 높은 사람부터(rest.gd).
- 글: `bond_<동료>_1~3`, `bond_two`, `night_tithe`·`night_border`·`night_anchor`, `camp_last_night`의 `<동료>_love`, 캠프 대화의 `close`, 에필로그 단 `love_<동료>`. 시험 tests/test_bonds.gd.

## 시험의 방 (2026-12-26 — trials.gd, 맵 `trials`)

- `{"kind": "lamp", id, path, cps, r, start, back, out: [깃발], text}`: 시각 `world.trial_clock`에서 자리를 셈한다(상태 없음 — 저장은 시각 하나). `out` 깃발이 하나라도 서면 꺼진다. 턴제에서는 라운드마다 6초씩 흐른다.
- `{"kind": "veil", id, cells, path, back, dice, out, text}`: 디딘 칸은 깃발 `veil_<id>_<x>_<y>`. 길 찾기는 아직 드러나지 않은 칸에 큰 벌점을 주어 저절로 드러난 길로만 간다.
- 그림: `map_movers`의 `follow: 등불 id`, 그물은 `scenes/battle/trial_mesh.gd`. 새 custom 그물은 test_trials의 `test_every_custom_mover_builds`가 모두 한 번 만들어 본다(읽히지 않는 그물 파일은 화면에서 조용히 사라진다).
- 맵 `sunless_trial`(올루네 사원 납골당 아래), 도구 `tools/maps/sunless_trial.py`. 시험 tests/test_trials.gd — 등불 복도를 실제 걸음으로 지날 수 있는지도 잰다.

## 작은 퀘스트 둘째 묶음의 장치 (2026-12-26)

- **깨지는 물건** `scripts/rules/fragile.gd`: 아이템 `"fragile": {"into": "<남는 아이템>"}`(빈 글이면 남지 않음). 도약(combat·exploration)과 낙하(physics.fall)가 `jolt(생물)`를 부른다. 걷기·던져 놓기는 괜찮다.
- **개수 조건**: 대화 `requires`의 `item:<id>*N` — 파티가 N개 이상 지닐 때(talk_tokens.gd).
- **값을 치르는 선택지**: `cost_gold`는 살 수 있는지만 본다. 같은 선택지나 다음 노드에 `{"type": "gold", "add": -N}`을 꼭 둔다(tests/test_small_quests_b.gd가 지킨다). 되살리기·다시 배우기는 창에서 낸다.
- 맵 자리는 `tools/maps/small_quests.py`(march·cats·wreck·bells). 구역과 물체의 id가 같으면 도구가 앞의 것을 지우므로 다르게 짓는다.

- **물 차고 빠지기(floods) 보탬(2026-12-26)**: `keep` = 차지 않는 칸(징검다리), `dry: ["!깃발"]` = 거꾸로(깃발이 켜지면 찬다). 물이 차는 칸에 서 있던 생물은 가까운 마른 칸으로 옮긴다(`_push_out`). 레버 `why {ko,en}` = `requires`가 모자랄 때 보여 줄 까닭.

- **막힌 길이 깃발로 이어지기(2026-12-26)**: `floods`에 `surface: "none"`을 쓰면 물 없이 칸만 막힌다(거인의 돌계단 — 무너진 세 단). 막힌 까닭은 `art.stories`의 `fallen_step`처럼 같은 깃발로 보인다.

- **부르는 싸움(2026-12-26, 기억의 투기장)**: 대화가 `ma_call_<장>`을 켜면 그 스폰(`when`)이 나타나고, `story_id`의 `dead_<id>`가 서면 끝난다. 기록관의 `when`에 `dead_x|!ma_call_x`를 장마다 달아 싸우는 동안 사라지고 한 번에 한 장만 부른다. 이긴 장 수는 `flag_effects`의 `count` 연결로 센다.
- **밟을 수 있는 바닥 바꾸기**: `floods`의 `walk: true` = 표면(얼음·화염)만 깔고 길은 막지 않는다.

- **걷는 행렬(2026-12-27, scripts/rules/march.gd)**: 맵 `marches [{zone, faction, path, per_round, set, lamp_flag, rise?, sign, blocked, arrive, text, lost}]`. 전투가 시작되면 faction이 `marching` 메타를 달고 순서에서 빠진다. TurnManager가 전투 시작·차례 끝·라운드 시작·전투 끝에 부른다. 상태는 `world["march"]`(전투 중 저장이 없어 저장하지 않는다). 닿은 수는 깃발 `<lamp_flag>_1..n`. 사람 손의 등은 몬스터 `art.doll.tool`(scenes/battle/held_tools.gd), 서 있는 인물은 `figures[].tool`.
- **멈춘 줄(2026-12-27, scripts/rules/volleys.gd)**: 맵 `volleys [{id, rect, dir, kind, dice, damage_type, save, dc, surface?, text}]` + 장치 연결 `{"volley": id}`. 쓴 줄은 `world["counters"]["volley_<id>"]`. 그림은 scenes/battle/volley_view.gd, 등 옆에 섰을 때의 줄 표시는 highlights.gd. 등은 줄 밖에 둔다(시험이 본다). 시뮬 `--lamps`.
- **문을 닫은 날(2026-12-27, scripts/rules/gate_day.gd)**: 대화 효과 `{"type": "gate_day", "gate_day": id}` → `pending_ui.gate_day` → scenes/ui/gate_day_view.gd. 사람·비용·글은 data/content/gate_days.json. 지금 맵 위에서 돌리되 파티·굳은 사람을 감추고 `map_figures.live()`로 움직이는 인형을 세운다. 결과 깃발 `gate_day_done`·`gate_day_tried`·`gd_out_<id>`. 끝나면 `after` 대화가 열린다. 사람·대화는 tools/story/patches/w12_gate_day.py.
- **팔아 버린 하루(2026-12-27, scripts/rules/lost_day.gd)**: 대화 효과 `lost_day` → `pending_ui.lost_day` → scenes/ui/lost_day_view.gd(검은 화면) → `pass_day`(시간만 감)·`wake`(맵별 자리로 옮김) → on_flags 대화 `sd_wake`. 인물·벽·일지는 tools/story/patches/w13_sold_day.py, 깃발 `sd_*`.

## 지역별 캠프와 들이기·쉬게 하기 (2026-12-28)
- `Travel.camp_of(맵)` = 맵 데이터 `camp_map`(없으면 camp). 캠프 맵은 `"camp": true`. 쉬는 동료는 `camp_spots`의 제 칸에 선다(travel.enter).
- scripts/rules/camp_party.gd: 캠프에서 `companion_talk` 대화의 첫 노드에 선택지를 덧붙인다. 빈자리면 들이기, 꽉 찼으면 남을 동료 고르기, 파티 동료면 쉬게 하기. 내가 만든 캐릭터는 고를 수 없다. 대답은 dialogues/camp_party.json의 `join_<이름>`·`rest_<이름>`. 새 동료를 만들면 두 노드를 더한다(시험이 잡는다).
- 옛 캠프(12×9)에서 저장한 파일은 save_migrate `_old_camp`가 불가로 옮긴다.

## 몬스터 데이터 묶음과 비어 있던 능력 (2026-12-28 — 결정 rules/changes/3·5)

- 새 100마리는 `python3 tools/monsters/srd_table.py`가 표 하나에서 `data/monsters/*.json`을 쓴다. 그 표에 있는 몬스터는 JSON을 손으로 고치지 않는다.
- 행동·몸에 붙는 새 키: `auras`(둘레에서 차례를 시작하면), `death_burst`(죽을 때), `when_hurt`(다쳤을 때 갈라짐 등), `retaliate`(때린 이에게), `swallow_release`(삼킨 이를 뱉는 피해), `traits.stopped_by`(재생을 멈추는 피해 종류), `familiar`(사역마). 처리는 `monster_traits.gd`·`monster_tricks.gd`·`combat_monster.gd`.
- 재생: `turn_manager.check_end`는 `regen_down`인 적을 아직 산 것으로 친다. `regen_blocked`(불·산)면 그 자리에서 끝난다.
- 구역 정리: `world.zones_hot`(적이 선 적 있는 구역)에 있어야 `check_zone_rewards`가 정리로 친다.
- 합류: `progression.recruit`가 `story_spawns.stand_again`을 불러 깃발 때문에 치워진 동료를 제자리에 세운다. 합류 대화를 더하면 tests/test_story_spawns.gd가 저절로 본다.
- 일지 따라가기(`quest_track.gd`): 단계의 깃발을 켜는 곳을 대화(on_enter·on_flags·posts)·캠프·컷신·구역·버티기·물러남까지 거슬러 찾는다. 새 퀘스트 단계에 자리가 없으면 tests/test_quest_track.gd가 막는다.

## 적의 가방과 쏘는 이 (2026-12-28 — 결정 rules/changes/3)
- 데이터 `pack: [{item, chance, min, max}]`(몬스터) → `loot.gd roll`이 맵에 놓을 때 이름 시드로 굴려 소지품에 넣는다(전리품 표와 시드가 따로). `MonsterFactory.spawn`만으로는 비어 있다.
- `scripts/ai/satchel.gd`: 턴 시작에 `open`(가속 물약 → 독 → 투척병), 원거리 공격 직전에 `shoot`(특수 화살 — `Ammo.shoot_as_monster`). 새 소모품은 `use.throw`·`use.coat`·`use.arrow`만 있으면 저절로 쓴다. 치유 물약은 `tactics.gd _drink`.
- `ai.role: "archer"` + `scripts/ai/archer.gd keep_away`: 쏜 뒤 남은 이동력으로 물러난다(시야·사거리 유지, 붙잡혔으면 안 움직임).
- `kin`: 갈라진 잡몹의 원본 id — 세력 기본값. 이름을 적는 목록(pockets·idle_sets·loot_tables)에는 새 id도 함께 적는다.

## 창살 너머 대화·선 자리 (talk_reach.gd, 2026-12-29)
- 창살 = 그림 소품 `bars`(막지만 시야는 끊지 않음). `spot()`이 말 걸 칸을 고르고, 대화가 열릴 때 `note()`가 `world.talk_from`에 선 자리를 적는다.
- 대화 데이터: 노드 `says [{requires, text}]`와 선택지 `requires`에 `across:bars`·`room:<id>`. 방은 맵 `talk_rooms [{id, rect}]`(전투 구역 zones와 따로).
- 문으로 드나드는 방·순서를 바꿔 갈 수 있는 자리의 대사는 플레이어가 한 일을 단정하지 않는다. 단정해야 하면 `says`로 가른다.
