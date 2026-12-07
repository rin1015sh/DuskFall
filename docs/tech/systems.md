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

- 반응 '묻기'(2026-12-05): 엔진이 동기식이라 적 턴을 리허설(scripts/rules/rehearsal.gd — 상태 찍기·연출 끄기·되돌리기)로 미리 돌려 첫 질문을 찾고 팝업(scenes/ui/reaction_prompt.gd)으로 물은 뒤 같은 난수로 다시 돌린다(battle_scene._ai_turn, 시험 `--ask_answer=yes --ask=all`). 몬스터 역할은 데이터 ai.role(scripts/ai/tactics.gd role_score — 난이도 hard면 옛 ai.style도, `--difficulty=hard`).
- 세계 플래그·퀘스트(2026-12-05): 맵 flag_effects(mark·unlock)·퀘스트 일지 data/content/quests.json → scripts/rules/quests.gd(apply_flags는 대화 set_flag·맵 진입·불러오기 뒤), 일지 창 scenes/ui/journal_window.gd(J), 미니맵 금빛 표시.
  주문 쓰는 몬스터(2026-12-05): 몬스터 데이터 spellcasting(at_will·uses 하루 횟수 묶음·cost bonus_action) → monster_factory._spellcasting(innate_pool), AI simple_ai._monster_spells, 시험 sim_battle cult_l3 `--log`.

- 소모품(2026-12-07, BG3 아이템 2단계): 아이템 행동(마시기·먹이기·물약 던지기·특수 화살·바르기)은 actions.gd가 키 "<동사>:<아이템>"만 넘기고 scripts/rules/consumables.gd(item_keys·execute)가 처리.
  마시기 효과 consumables.apply — heal·temp_hp·apply_condition·remove_condition·modify·advantage·grant_action(extra_modifiers, source "item:<id>"), 아이템 duration {turns}/"until_long_rest", exclusive "elixir"(하나만 — clear_group).
  영약용 수정치: modify ability_min(Creature.ability_mod 하한)·crit_range(resolver.crit_threshold_for)·initiative(turn_manager.roll_initiative)·speed_tiles add "base_speed"(가속). 던진 물약도 item을 넘겨 상태·수정치(Physics.throw_potion).
- 장비 착용 효과(2026-12-07, BG3 아이템 3단계 — 키 목록은 equipment.gd 머리 주석): ability_bonus는 character_builder가 최소값 뒤에 더함, modifiers·advantage는 Equipment.apply_to가 extra_modifiers로,
  grants는 기능 grants 고리에 ["item:<칸>", grants]로 섞여 같은 장치(저항·암시야·기술·at_will·훈련·save_advantage_vs·caps), skill_bonus는 skill_bonuses에, spells는 c.spells + 자원 innate_<id>(recharge·uses).
  명중 효과는 scripts/rules/item_riders.gd extra()가 resolver._hit_riders 첫 줄에서 extra_damage로(특수 화살 메타 arrow_hit도 여기) — once_per_turn은 turn["item_rider_used"], only는 atk kind·weapon_id.
  수정치 stat: saving_throw_flat(ability 있으면 그 능력만 — Creature.save_bonus)·spell_attack(Spellcasting.spell_attack_bonus)·crit_range·initiative·weapon_attack(_and_damage). 치명타 면역 cap no_crits_against → crit_threshold 21.
  술(음식 + effects drunk)은 자기만 마신다(feedable은 물약만). 특수 화살 scripts/rules/ammo.gd — 원거리 세트 주무기가 탄약 속성일 때, Combat.attack 앞뒤로 메타 arrow_hit(resolver._hit_riders가 추가 피해로 읽음),
  use.arrow{hit, slaying, area, splash}. 코팅 use.coat{condition, turns} → 보너스 행동, 상태 묶음 coating(하나만), 상태 정의 on_weapon_hit 훅 + save_dc. 투척병은 기존 use.throw(Combat.throw_gear). tests/test_consumables.gd.
