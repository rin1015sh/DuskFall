# 효과·연출·소리

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

  도트 효과(2026-11-28, scenes/battle/vfx.gd·pixel_fx.gd): pixelfx(patch-gg, MIT — 사본 tools/pixelfx, 스킬 .claude/skills/pixelfx)로 구운 시트 assets/pixel_fx
  (목록·색 묶음 tools/pixelfx_bake.json, 굽기 `python3 tools/bake_pixelfx.py`, 효과 1화소 = 그림 1도트, 15fps). 3D 세계 그 자리에 카메라를 정면으로 보는 판(깊이 시험 없이 맨 위,
  render_priority 127 — 빛 판 124·125, 외곽선 126 뒤라 제 밝기). 판정 신호로 고른다: 무기 근접 = 피해 종류(베기 slash·찌르기 thrust·둔기 blunt, 몬스터 베기 claw), 원거리 = 화살 arrow
  날아가 맞으면 hit, 치명타 crit; 주문 = spell_look(공격 굴림 = 탄 bolt_ → 맞았을 때만 hit_, 구·정육면체·원기둥·자기 둘레 = area_(4칸↑은 2배), 원뿔·선 = 바닥 판 원뿔·선 모양, 그 밖 = hit_)
  × 피해 꼬리 FAMILY(역장·정신 = arcane), 피해 없는 주문: 회복 heal(on_heal)·heal_area, 그 밖(shield·buff·hex·charm)은 scenes/battle/vfx_spells.gd(2026-12-13) — 효과 종류(순간 이동 = 떠난 자리 연기 + 도착 자리 번쩍, 표면·구름 = 그 표면 색 바닥 고리 SURFACE_FLOOR, 범위 = 학파 색 바닥 고리, 빛 = 광휘)
  > 학파 SCHOOL 8개(번쩍 그림·색·해로운 주문 그림·시전자 발밑 빛 st_glow_*·바닥 꼬리 — 데이터 fx {school, family}로 바꿈, 스키마 spell fx). 캡처 `--do=spell:<id>@x,y --do_by=wizard`(모르는 주문은 캡처가 가르쳐 줌·못 쓰면 까닭 출력). 여러 대상 주문(축복·쌍둥이 등)은 시전 신호 targets의 대상마다 번쩍(0.08초씩 늦게).
  상태 이상 효과는 scenes/battle/vfx_status.gd(2026-12-13): FX 표(상태 → [효과, 머리 위 여부]) + 접두 규칙(disease_·toxin_·rage_·wm_·starry_·mantle_, 원소 접두는 원소 빛, *_ready는 준비 빛) + QUIET(글만) + TINT(몸 색 — 얼어붙음·석화·나무껍질 등, actor_view._state_col).
  모든 상태는 효과·몸 색·QUIET 중 하나(test_status_fx). 고리는 걸린 순간이 탄·병이 닿을 때(_delay_for). 머리 위·발밑 고리(머리 위는 그림 세로 범위 index span의 아래 줄을 그 생물 머리 꼭대기에), 화살은 방향 32개 1도트 선 그림이 포물선을 따라 기울며(vfx._arrow), 몬스터 쓰러짐 death, 불 표면 ground_fire(이 게임용 새 효과). 빗나감·피해 숫자는 탄이 닿을 때.
  떠오르는 글자(2026-12-12, scenes/battle/vfx_words.gd — 글자 고르기·취소선 그리기): 공격 판정은 몸 가운데(TEXT_MID_UP, 머리 위 글자와 따로 쌓음) — 빗나감 흰색·대실패(주사위 1) 빨강·치명타!(크게) 노랑, 머리 위 흰 글자 = 내성 굴림 성공/실패(on_save phase after — 능력치 이름 없이 BG3처럼, 자동 실패는 신호가 없어 안 뜸),
  상태·효과(분노 등 conditions.json 상태 모두, COND_TEXT_SKIP 빼고)가 걸리면 흰 이름, 풀리거나 취소되면 흰 이름 + 0.22초 뒤 왼쪽 → 오른쪽으로 그어지는 취소선(검은 테 줄 + 흰 줄, 다 그으면 살짝 바램 — 죽은 생물은 안 띄움). 아군·적 모두, 안 보이는 생물(안개 속 등 view.visible false) 위에는 글자 없음.
  같은 대상에 동시에 뜨는 글자는 한 줄(TEXT_LINE 25)씩 위로 쌓고 0.08초씩 늦게(긴 글자가 옆으로 겹치던 것). 피해 숫자 색·회복 초록은 그대로.
  효과는 잠깐 광원(pixel_view.set_dyn_lights → 더하기 판, 최대 8개, 3단계 끊음, 밝은 맵은 은은하게). 몸에 그리는 pixelfx 효과(기본 인형이 같이 그려짐)는 쓰지 않는다.
  범위 효과는 우리 구도로(vfx.area_burst, 2026-11-28): 바닥에 눕힌 판(fx_floor.gdshader — 카메라 각도 타원이 저절로, 반지름 = 규칙 범위 N + 0.5칸, 그림 도트 격자, 원소별 5단 색 계단 FLOOR_STYLE,
  빛무리 없이 단계) — 불 = 찢긴 불 고리가 퍼지고 지나간 자리 얼룩 그을음·불씨 + 고리가 닿는 자리마다 낮은 불꽃, 냉기 = 서리 고리 → 얼룩 서리·군데군데 얼음 금 + 둘레·안쪽에 솟았다 부서지는 얼음 조각,
  회복 = 번지는 빛 고리·안쪽 점선 원·옅은 풀빛 얼룩 + 빛 점, 번개 = 마디마다 꺾이는 1도트 갈래 번개가 번쩍이고 그을린 금 + 가운데 낙뢰, 광휘 = 가는 빛 고리·안쪽 도는 빛살·가운데 빛 웅덩이,
  사령 = 검보라 웅덩이·군데군데 핏줄 금, 독·산성 = 얼룩 웅덩이·부글거리는 거품, 비전·역장 = 그려지며 도는 룬 고리 두 겹 → 충격파, 천둥 = 동심 충격파 세 겹·흙먼지.
  원뿔·선도 같은 바닥 판(shape 1·2 — 규칙 Area.cov_cone·cov_line 그대로: 시전자 칸 가운데에서 조준 칸 쪽으로 길이 N + 0.5칸, 원뿔 반각 atan(1/2)·선 너비 width_tiles, 시작 칸은 빠짐) —
  고리가 시전자에게서 앞으로 퍼지는 물결, 작은 효과도 그 모양 안에, 선 번개·빛줄기는 앞으로 뻗는 한 줄기 심. 피해 없는 원뿔·선(색 분사·공포)은 학파 색.
  선 굵기는 도트 단위(px1 — 범위가 커도 1~2도트). 원 안에 세우는 작은 효과 AREA_PROPS(빛 점 계열 = heal-motes를 원소 색 계단으로 구운 motes_<꼬리>). 바닥에 선 효과는 깊이 시험(앞 벽·나무·캐릭터에 가린다).
  이 게임용 새 효과는 tools/pixelfx/src/fx/duskfall/(캐릭터 키 약 50도트에 맞춤): hit-burst(맞는 자리 원소 터짐 — 꼬리별 모양 spark·shard·bolt·drop·wisp·ray·ring·rune, 치명타 = 금빛 ray 크게),
  swing(무기 자국 slash·thrust·blunt·claw, 강철 색), status-loop(중독 거품·저주 연기·느려짐 서리 + 이 게임용 스타일 bind 붙잡힘 띠(원인 무관 — 거미줄·그물·움켜쥠 모두)·vines 덩굴·drips 물방울·glow 발밑 원소 빛 st_glow_*·mark 표적·veil 눈가림·sweat 공포 — st_* 효과), heal-motes(회복 — 강화·매혹·원소 빛 점도 색만 바꿔), ice-shard, fire/ground-flames.
  색: tools/pixelfx_bake.json `ramps`(원소·강철·금·피·매혹·수면·연기 5단 색 계단). pixelfx 원본을 쓰는 효과는 굽고 나서 밝기 순서대로 그 색 계단에 끼우고(`ramp` — gradient map) 반투명 빛무리를 뺀다.
  연출 박자(vfx.gd): 컷아웃 근접은 휘두른 팔이 내려오는 순간(SWING_HIT 0.26초), 활은 놓는 순간(SHOT_RELEASE), 주문은 손을 든 순간(CAST_RELEASE)에 효과가 나가고 피해 숫자도 그때.
  몬스터(한 장 그림)는 대상 쪽으로 내딛고(actor_view.nudge) 바로. 판정은 즉시 끝나지만 대상 그림의 피격 동작·쓰러짐·죽음 색과 죽음 효과는 탄·효과가 닿을 때까지 미룬다(vfx._hold → actor_view.hold, 게임 시간으로 셈 — 2026-11-30). 맞으면 대상이 뒤로 밀렸다 돌아오고, 치명타는 짧은 멈칫(hitstop — Engine.time_scale)·화면 흔들림(shake — 카메라 보는 점), 큰 범위(3칸↑)도 흔들림.
  몬스터 내성 행동(2026-12-13, scenes/battle/vfx_monster.gd — 규칙 combat_monster가 판정 전에 EventBus.on_monster_action {monster, action, target, origin, cells}):
  모양은 데이터로(vfx_monster.look — 새 키 없음) area 원뿔·선 = 숨결(규칙 origin 칸에서 대상 쪽으로 주문과 같은 area_burst), 구 = 대상 칸 둘레 area_burst, area 없이 사거리 2칸 이하 = 휘두르기(claw + hit_), 최대 HP 깎기 = 흡수(hit_ + 대상 → 몬스터 탄), 3칸↑ = 탄(피해 없으면 회색 thunder — 거미줄 그림은 아직).
  몸짓: 짐승 인형 breath(beast_rig — 들이켜 젖혔다 BREATH_RELEASE 0.38초에 목을 뻗어 내뿜음), 사람 인형 cast_point·구 cast·휘두르기 attack_slash·탄 attack_ranged, 한 장 그림은 내딛기. 피해 숫자·피격은 주문처럼 고리가 닿을 때(_pending_area).
  캡처: `--map=test_arena --monster=<id> --do=monster:<행동>@x,y --do_by=goblin_a --do_from=x,y`(고블린 자리를 그 몬스터로 — 큰 몬스터는 자리를 옮겨), 연출 시트는 godot `--fixed-fps 30`으로(효과 시계 1/30초와 게임 시간을 맞춤 — 안 하면 피격·쓰러짐이 효과보다 먼저 찍힌다).
  아이템 동작(2026-12-13, scenes/battle/vfx_items.gd — 규칙이 비용을 낸 뒤·효과 전에 EventBus.on_item_use {creature, verb, item, target, cell}: combat.drink_potion(drink·feed)·consumables.coat·throw_gear·spread_gear·actions throw_potion):
  마시기 = 몸짓 없음(사용자 12-13 — 동작 제거) — DRINK_AT 0.15초에 소리와 회복(vfx._on_heal도 _delay_for — 주문 회복 숫자도 손 든 순간)·강화 buff(병 색), 먹이기 FEED_AT 0.55, 바르기 = 왼손 병을 날에 COAT_AT 0.6에 반짝,
  던지기 = THROW_RELEASE 0.3에 손을 떠나 포물선으로 돌며(vfx_items.toss — 코드로 그린 도트 GLYPHS 병·단검·도끼·망치·통·상자·자루·돌, 90°씩 4장, vfx._step_arrow의 spin) 떨어진 칸에서 깨짐:
  꼬리(피해 종류 > 표면 > 상태 — vfx_items.family)가 바닥 판이 있으면 반경 + 0.5 area_burst(_pending_area — 숫자·불붙음 고리가 닿을 때), 없으면 병 색 튀김(기름·미끄럼·거미줄), 화약·충격탄은 회색 충격파 + 흔들림.
  표면은 병이 떨어질 때 보이게 map_view.held_ms 동안 바뀐 칸 그리기를 미룸(vfx_items._hold_map — 풀 때 refresh + sync_surfaces, 안전장치 실제 5초). 병 색 = 회복 빨강·꼬리 색·표면 액체 색·id로 고른 색.
  던진 무기·물체 공격(공격 정보 thrown·object_art — combat.throw_object art 인자)도 화살 대신 같은 포물선(창·투창은 화살 그림), 인형은 item_throw(10kg↑ 물체는 두 손 item_heave)·던진 무기는 손에서 잠깐 숨김.
  상태 고리 효과(불붙음 등)도 탄·병이 닿을 때(_on_cond_on — _delay_for). 소리 throw·glass_break·drink(audio.json). 캡처: `--combat --give=<아이템> --do=act:<행동 키>@x,y --do_by=fighter --do_from=x,y`.
  클래스 기능(2026-12-13, scenes/battle/vfx_features.gd — Features.use가 EventBus.on_feature_use를 스크립트 전 phase start(박자만: _text_delay = CAST_RELEASE, 둘레면 _pending_area)·뒤 done {ok}로):
  갈래 THEMES(heal·buff·guard·rage·surge·song·sense·shadow·arcane·nature·poof·move·fear·turn·charm·mark·shout·strike·bolt·burst·cone·weapon·sun)는 데이터 fx.theme > 문양 glyph(GLYPH_THEME) — 클래스 이름은 코드에 없음.
  fx.family = 원소 꼬리(빛 색·hit_/bolt_ 그림), fx.area = 자기 둘레 바닥 판 반지름(칸). 갈래마다 인형 동작(cast·cast_point·wa_gather_strength·wa_m_rally·wa_set_stance)과 효과(대상 또는 자신), move는 자리가 1.5칸 넘게 바뀌면 떠난 자리·닿은 자리.
  기능이 공격·주문을 일으켰으면(vfx._on_attack·_on_spell이 _feat covered) 몸짓·맞음 효과는 그 신호에 맡긴다(연타·기 주문 등 겹치지 않게).
  캡처: `--fx=이름,이름 --fx_lead=<프레임>`(기준 생물 옆에 늘어놓기, `area:<꼬리>:<반지름>[:dx:dz]` = 범위 효과), 캡처 중엔 효과 시계를 1/30초씩(vfx.fixed_dt).
  우두머리(2026-12-25, scenes/battle/vfx_boss.gd — EventBus.on_contraption의 omen·omen_land·phase·unward·rewind): 예고 고리 → 떨어질 때 원소 폭발·흔들림, 단계가 바뀌면 바닥 고리와 멈칫. 붉은 칸은 highlights.gd(숨쉬듯 밝아짐). 캡처 `--do=omen:<몬스터>[!]@0,0`.
  맵 장치(2026-12-19, scenes/battle/vfx_contraptions.gd — EventBus.on_contraption): 굴러가는 바위는 판정이 즉시 끝나고 맵이 멈춘 칸에 바위를 다시 그리므로,
  화면은 같은 키트 그림을 출발 칸에서 칸마다 0.09초·0.12유닛 튀며 굴리고(Tween — 실제 시간, 구르는 척: 반 칸마다 좌우 뒤집기·땅에 닿을 때 12% 눌림 — 도트를 돌리면 깨진다), 도착 전까지 멈춘 칸의 진짜 바위(map_surfaces가 meta map_object를 단 물체 그림)를 0.05초마다 가린다.
  지나는 칸마다 흙먼지(hit_thunder 0.55배·흙빛), 생물을 친 칸은 blunt, 멈출 때 흔들림 0.08. 무너짐은 무너진 칸 가운데 area_burst thunder + 칸마다 먼지 + 흔들림(0.06 + 0.05×drop).

- 오토로드: `RulesDB`(JSON 로드·스키마 검사), `Dice`(시드 난수·굴림 로그), `EventBus`(훅 시그널), `Sfx`(효과음 — 표현 계층 scenes/audio/sfx.gd, 표 data/rules/audio.json:
  키 → 파일·사건 → 키, 같은 키 0.06초 안 한 번·높이 ±5%, 버스 SFX·UI·Steps·Ambience. 연출 박자는 vfx._later로, 모든 버튼 딸깍(meta sfx로 바꿈·"" = 끔), 맵 art.ambience, 확인 `--sfx_log`).
- **음악**(2026-12-25 — `Sfx.music`, scenes/audio/music.gd): 틀만 있고 곡은 아직 없다(없으면 조용하다). audio.json `music.cues`에 자리(menu·explore·camp·stealth·battle·boss·border·calledan·ending)마다 파일 하나를 적고 `assets/music/`에 넣으면 된다.
  고르는 차례 우두머리 > 전투 > 캠프 > 은신 > 탐험, 맵 `art.music {자리: 다른 자리}`로 바꾼다. 교차 재생 0.8초(전투)·2초, 종이 울리면 1초 멈춘다. 크기는 설정의 음악 막대.
- 화면 흔들림은 설정값(`GameSettings.shake`)을 곱한다 — 새 흔들림도 `vfx.shake()`로만.


## 시전 준비·원소별 탄·타격 (2026-12-23, scenes/battle/vfx_cast.gd)
- 흐름: 손끝 기운(fx_charge) + 발밑 마법진(fx_circle, 원소별 문양) → 손에서 탄 출발(`from_hand`) → 꼬리 도트(`trail`, 날아온 만큼만) → 맞은 자리 얼룩(`mark`, 반 칸).
- 마법진 크기 `circle_of(주문 레벨)`: 소마법 없음 / 1~2 / 3~5 / 6+. **모두 한 칸 안팎** — 범위 표시로 오해하지 않게. 실제 범위는 지금까지처럼 area_·바닥 고리가 맡는다.
- 탄 그림은 원소마다 모양이 다르다: 비전 = 파편, 광휘 = 창, 사령 = 도깨비불, 산성 = 덩이, 독 = 구름(bolt.js). 산성을 빌려 쓰던 독은 제 그림.
- 무게 `weight`: 두손 도끼·망치·철퇴·곤봉은 흙먼지 + 흔들림 0.035. 인형 몬스터는 큰 연기(death) 대신 쓰러진 뒤 먼지.
- 핏자국·그을음·떨어진 무기(map_stories)는 판정 순간이 아니라 맞는 순간에 남는다(`_when_hit`).
- 캡처: `--do_lead=<프레임>`(옮긴 뒤 기다림, 기본 20) · `--do_foe=<이름>@x,y`(맞을 쪽 옮김) · `--do_bow=<무기 id>`(원거리 세트에 쥐여 줌, `--do=act:ranged_attack@x,y`) · `--state=상태,상태`(파티에게 실제 상태).
- 효과 자리(2026-12-24): 몸에 붙는 효과·판정 글자·탄은 `vfx._body`·`_pos`(떠 있는 높이 포함), 땅에 깔리는 효과는 `_foot`. 손 빛은 `actor_motion.hand_at`(높이 포함). 무기 궤적(doll_trail)은 캐릭터 판 바로 앞에서 깊이 시험을 받는다 — 앞에 선 사람·벽이 가린다.

## 늦는 그림자 · 마지막 침묵 (2026-12-27)
- `scenes/battle/late_shadow.gd`: actor_view가 놓은 드리운 그림자(`_cast`)를 프레임 끝에 옮긴다(지난 자리만큼 뒤로, 야영에서는 돌아섬). 재질은 그림마다 나눠 쓰므로 주인공 것만 복제해 짙게 한다.
- `Sfx.fall_silent(초)` / `Sfx.end_silence(풀벌레)`: 모든 버스를 끈다. 침묵 중에는 컷신의 `hush(false)`가 소리를 되살리지 못한다. 일곱째 종 뒤의 저장·맵 이동도 침묵으로 시작한다(town_life). 결말 하늘(`epilogue_screen.SKIES`)의 `wake` = 풀벌레가 우는 초, 없으면 끝까지 침묵.
- 소리 다시 만들기: `python3 tools/audio/make_insects.py`(numpy·ffmpeg).

## 막음 (2027-01-02)

- `vfx_guard.gd`: 갑옷 몫 3 이상이나 방패 2가 없었으면 맞았을 굴림이면 피하기 대신 막는다(인형 동작 `guard`, 소리 `block`, 작은 불티, 반 걸음 밀림). 판정 결과를 읽기만 한다.
