# 프로젝트: SRD 5.2 쿼터뷰 파티 RPG (Godot 4)

BG3류 CRPG. 타일 격자 + 2D 일러스트 3/4 탑뷰(위에서 살짝 비스듬히 내려다보는 시점, 카메라 회전 없음), 실시간 탐험 + 4인 파티 턴제 전투.
규칙은 SRD 5.2.1을 BG3식으로 개편한 룰북을 따른다.

## 규칙의 원천 (가장 중요)

- 모든 게임 규칙은 `docs/rules/rulebook.md`가 정한다. 코드와 룰북이 다르면 룰북이 맞다.
- 수치는 BG3 우선(2026-11-24): BG3와 SRD 5.2가 다르면 BG3. SRD는 BG3에 없는 콘텐츠 수치와 라이선스 근거로만 쓴다.
- 주문 변환표는 `docs/rules/spells_table.md`(데이터에서 생성 — `godot --headless --path . -s res://tools/spells_table.gd`, 손으로 고치지 않는다), 주문 데이터는 `data/content/spells.json`.
- SRD 원문 수치는 `docs/srd/`(SRD 5.2.1 마크다운)에서 확인한다. 기억에 의존하지 않는다.
- 룰북에 없는 규칙이 필요하면 지어내지 말고 사용자에게 묻는다. 결정되면 `docs/rules/changes.md`에 날짜·내용·이유를 남긴다.
- 우선순위: 구체 규칙 > 일반 규칙, 룰북 결정 기록 > SRD 원문, 데이터 > 스크립트.
- 룰북은 길다. 필요한 단계만 찾아 읽는다.
  1 설정 · 2 판정 분류 · 3 전투·행동 경제 · 4 환경·상태이상·범위 · 5 탐험 · 6 캐릭터·주문 변환 · 7 휴식·사망 · 8 구현 사양 · 9 검증·악용 방지

## 자주 쓰는 수치

- 1칸 = 5피트 = 1.5m. 거리 = max(|dx|, |dy|). 대각선 1칸, 벽 모서리 대각선 통과 불가.
- 1턴 = 6초. 1분 = 10턴, 10분 = 100턴, 1시간 이상 = 긴 휴식까지.
- 주문 범위·시야 원뿔은 매끄러운 도형(Area.cov_*): 원 반지름 N + 0.5칸, 원뿔 반각 atan(1/2)(시야는 45°), 칸 덮인 비율 25%↑면 포함(걸친 칸도 그냥 맞고, 시야에서도 보인다 — 보너스 없음), 미만 제외.
  옛 칸 마스크(원 dx² + dy² ≤ N² + N)는 함정·오라 등에 남아 있다. 큰 생물(큼 2×2·거대 3×3)은 점유 칸 중 가장 많이 덮인 칸으로.
- 이니셔티브 = d4 + 민첩(BG3). 사거리 상한 12칸(18m), 무기 먼 사거리 없음, 던지기 사거리는 근력·무게 공식(Physics.throw_range_tiles).
- 높이 1단계 = 5피트. 2단계 이상 높으면 명중 +2, 낮으면 −2.
- 표면 연쇄 상한: 깊이 3, 한 번에 64칸.

## 아키텍처 (룰북 8단계)

- 오토로드: `RulesDB`(JSON 로드·스키마 검사), `Dice`(시드 난수·굴림 로그), `EventBus`(훅 시그널), `Sfx`(효과음 — 표현 계층 scenes/audio/sfx.gd, 표 data/rules/audio.json:
  키 → 파일·사건 → 키, 같은 키 0.06초 안 한 번·높이 ±5%, 버스 SFX·UI·Steps·Ambience. 연출 박자는 vfx._later로, 모든 버튼 딸깍(meta sfx로 바꿈·"" = 끔), 맵 art.ambience, 확인 `--sfx_log`).
- 노드·스크립트: `GridWorld`(칸 데이터만), `TurnManager`, `SurfaceSystem`, `Creature`, `Resolver`(상태 없음), `ReactionQueue`.
- 규칙 엔진은 화면 좌표를 모른다. 표현 계층(`scenes/`)은 판정 결과만 구독한다.
- 큰 맵(2026-11-28): 칸 데이터는 GridWorld set_*·place_object·remove_object로만 바꾼다(바뀐 칸 기록 → `take_changes`). map_view.refresh는 바뀐 칸·빛이 달라진 칸이 든
  지형 덩어리(CHUNK 16칸)만 다시 쌓고 표면·물체 그림도 바뀐 칸만(물체 사전 art를 그 자리에서 고친 것은 매번 대 봄). 빛 단계는 캐시(_light_lv — 달라진 광원 둘레만 다시 잼).
  자연 지형 빠른 길(고요한 칸·해 쪽 상자 그림자 0)은 계산한 것과 똑같아야 한다(tests/test_big_map.gd). 측정 `godot --headless --path . -s res://tools/perf_map.gd -- --base=hill_path --tiles=7x11`.
- 맵 굽기(2026-11-29): 맵은 글자 지도(rows + legend) 또는 도형 층(size + seed + layers — fill·region·path·river·wall·stamp·flags·light·scatter)으로 쓰고
  scripts/rules/map_shapes.gd가 칸 표(높이·재질·바닥 그림·플래그·표면·빛·층 소품)로 굽는다 — map_loader(규칙)와 map_view(바닥 그림·소품)가 같은 표를 읽는다.
  region edge slope = 비탈 띠 자동(이웃 높이 차 ≤ 1), path grade = 칸마다 1단계 이하로 깎고 채움. 맵 점검 scripts/rules/map_check.gd(데이터 검증 경고 — 걸어서 닿지 않는 곳),
  미리보기 `godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png>`. 시범 맵 forest_ford.
  강 river deep_width = 가운데 깊은 물길(기본 통행 막힘 — 다리·여울 path가 건너는 칸만), region surface·surface_chance(거미줄 덩어리 등).
  다리: path `bridge: "wood"` → 칸 표 bridges(곡선)·bridge_cells(규칙상 마른 칸, 그림은 밑에 원래 물) → map_view._build_bridges(곡선 판자 그물, ground_at = 판 높이).
  키트 다리 조각(meta walkable)을 쓰면 물 판 위에 그린다. 자연 지형 맵의 빛 층 드리운 그림자는 벽만(땅은 terrain_natural이 부드럽게 굽는다).
  3단계 시범 지역 ashbrook_vale(160×140, 전투 5곳 — 생성 스크립트 없이 JSON이 원본, 대화 bandit_toll, sim_battle av_* 조우).
  큰 맵 AI: SimpleAI._approach는 GridWorld.reachable_from(같은 걸음 판단, 생물 자리·칸 바뀜 번호로 기억)으로 닿지 않는 목표를 거르고,
  걸음 비용은 Combat.move와 같게(큰 생물 = 덮는 칸 중 가장 비싼 칸). find_path는 막힌 도착 칸이면 바로 빈 결과.
- 렉 줄이기(2026-11-29, 측정 `xvfb-run -a godot --path . --rendering-driver opengl3 -s res://tools/frame_profile.gd -- --map=<id>` — 프레임 시간·그리기 호출·노드 수·뷰포트별,
  `--pf_parts=1` 걸음 부분별, `--pf_ui=1`·`--pf_hb=1` UI 조각별 2D 그리기): 시야 원뿔은 대상 칸만(Stealth.cone_fraction = Area.cone_at — 원뿔 전체와 같은 값),
  라운드 끝 표면은 표면 있는 칸만(GridWorld.layer_cells), 단축 막대는 보이는 내용이 같으면 버튼을 다시 만들지 않음(설명 글은 마우스를 올릴 때 TipButton).
  맵 소품이 아닌 움직이지 않는 장식(잔풀·꽃·둘레 나무·바위·드리운 그림자)은 map_view._batch_decor → Kit3D.batch로 16칸 덩어리·재질마다 MultiMesh 하나
  (기본 판 셰이더 prop.gdshader를 그대로 쓰고 판마다 다르던 값은 재질 조각 표 frames를 INSTANCE_CUSTOM 번호로, 반투명이라 먼 것부터 — 서 있는 판은 본 화면 층 + 거울 층(발 들림 뺀 짝) 두 벌).
  거울 카메라는 화면에 보이는 물(map_view.refl_blocks)만 덮는 창으로 좁히고 물이 없으면 끔(pixel_view._refl_fit). 행동 아이콘은 한 번 그림으로 구워 붙임(ActionIcons.bake),
  인형 창은 자세가 바뀔 때만 다시 그림(doll_rig._pose_key — fps 박자·step), 미니맵은 보이는 것이 바뀔 때만.
  2차(2026-12-07): 지형 어둠은 정점 색이 아니라 칸 어둠 그림(map_view._dark_tex — terrain·floor 셰이더가 곱함, 빛만 바뀌면 그물 그대로), 빛 지도는 바뀐 칸·옮긴 광원 네모만(_build_lighting),
  AI 길은 한 번의 다익스트라(GridWorld.path_costs·path_to)·칸별 걸음 기억(_step_v — 바뀐 칸 둘레 3×3 지움), 리허설은 격자 칸 배열을 나눠 쓰고 고칠 때 복사(GridWorld._own·rehearsal_shared),
  초상 줄·파티 카드는 서명이 바뀔 때만, 장식은 장면 밖 받침에서 묶은 뒤 넣음. 측정 `--pf_live=1`(시간에 따라 걷기).
  3차(2026-12-07): 1칸 생물 길찾기 빠른 판(GridWorld._find_path_1 — 일반 판과 같은 길, slow_paths로 비교)·걸음 기억은 로딩 때 한꺼번에(warm_steps),
  잔풀 등 장식은 노드 없이 묶음 재료로(map_view._decor → Kit3D.batch_proto), 자연 지형 계산 기억(terrain_natural cache — 높이·벽·스크립트 해시, user://terrain_cache, 시험은 파일 끔),
  둘레 지형 종류는 만들 때 한 번(_biome_memo), 물 판 어둠도 셰이더 그림, 화면 밖 인형은 안 그림(doll_rig.on_screen).
- 자유 탐험(2026-11-29, changes.md): 화면은 Exploration.live = true로 매 프레임 advance(delta) — walk_to(생물, 칸, 찍은 점, 도착 콜백)는 길만 정하고 시간에 따라 걷는다
  (곡선 = 칸 경계 M → 칸 가운데를 둥글게, 발이 경계를 넘을 때 grid.move_creature, 막히면 서 있는 파티원과 자리 바꿈·1초 넘게 막히면 멈춤). pos_of = 화면이 따를 연속 위치
  (actor_view.free_pos — 전투면 null이라 칸 가운데로 미끄러짐), push_dir = WASD 이어 걷기(끝 0.55칸 전에 다음 칸을 이어 붙임·벽이면 옆으로), take_lead = 고른 묶인 파티원이 앞장,
  묶인 파티원은 리더 발자국 FOLLOW_GAP 1.6칸 간격 대형, 수색 적은 마지막 위치까지 걷고, 맵 생물 patrol(지점 칸 목록)은 순찰. 행동하려 다가가기(_approach)는 걸어간 뒤 도착 콜백에서 다시 실행.
  live = false(테스트·sim)면 move_to처럼 즉시. 캡처 `--walk=x,y`(--goto 뒤에 걷기 시작). tests/test_free_explore.gd.
- 아트 정리(2026-11-29, ART_DIRECTION 4절): 빛 층 그늘 얼룩(pixel_light patch_k — map_view._patch_strength: 바깥 맵 밝음 1·어스름 0.6·작은 맵 반·art.patches),
  꽃은 무리로(_build_scatter 꽃 얼룩), 인형 테두리 빛(doll.gdshader rim·rim_col), 접지 그림자 두 단, 갑옷 위 클래스 색 허리띠, 얼굴 초상 = scenes/ui/pixel_portrait.gd(ui_style.portrait_tex 작은 영역),
  키트 변환 BLADE_LIFT·TREE_LIFT(tools/pixelize_kit.py). tests/test_art_pass.gd.
- 모든 규칙 데이터는 효과 모델로 쓴다: 훅 → 조건 → 대상·범위 → 효과 목록.
  효과 종류는 룰북 8단계 목록 안에서만 쓴다. 새 종류가 필요하면 엔진에 먼저 추가하고 `changes.md`에 기록한다.
- 효과 모델로 표현이 안 되는 것만 데이터에 `"script": "<id>"`를 달고 `res://scripts/rules/effects/<id>.gd`에 구현한다.
- 클래스·종족 기능은 코드에 이름을 적지 않는다(룰북 1단계 클래스 확장 원칙): 엔진은 `has_cap("<능력 태그>")`로 검사하고,
  기능 데이터가 `caps`·`grants`·`choice_kind`·`toggle`·`kind reaction`·`icon/glyph/target/explore`·`ai.when`으로 장치를 고른다(`/add-class` 표).
  소지품 칸은 직접 배치가 기본(meta inv_pos — 끌어 옮기기·자리 바꾸기, character_sheet._layout), 소지품은 캐릭터마다(c.inventory, 캠프 보관함 world.stash — scripts/rules/interact.gd), 장비 칸·마법 물품은 scripts/rules/equipment.gd(명세 equipment → 생성기가 AC·무기·착용 효과).
  준비 주문 교체·주문서 학습·의식은 scripts/rules/spell_prep.gd(클래스 `spellcasting.swap` — 준비형은 out_of_combat로 전투 밖 언제나, 아는 주문형은 레벨 업 때 1개, 준비 수 `prepared` = 표 또는 "level_plus_ability", 화면 scenes/ui/spellbook_window.gd — K).
  추천 빌드는 클래스 `default_build`, AI 주문은 주문 데이터로 분류(scripts/ai/spell_roles.gd), 주문 아이콘은 주문 `icon`.

## 폴더

```text
res://
  data/rules/     conditions.json surfaces.json reactions.json materials.json actions.json weapon_actions.json
                  progression.json(레벨 상한 12·XP·숙련 보너스·멀티클래스 슬롯표 단일 출처) capabilities.json(능력 태그 — 엔진 메커니즘 이름)
  data/content/   spells.json weapons.json armor.json items.json feats.json backgrounds.json species.json shops.json terrain_presets.json
  data/classes/   <class>.json
  data/monsters/  <monster>.json
  data/maps/      <map>.json(글자 지도 또는 도형 층 — scripts/rules/map_shapes.gd)
  data/dialogues/ <dialogue>.json (대화 노드·판정·효과)
  data/schema/    <kind>.schema.json
  scripts/rules/  엔진 코드, effects/ 스크립트 효과
  scenes/         표현(맵 씬, UI, 캐릭터). scenes/kit = 에셋 키트 창구(dungeon_kit.gd)
  assets/         그림·소리·글꼴(던전 앤 스톤에서 옮김). assets/dungeon_kit = 던전 에셋 키트(바닥·벽·소품 583종)
  tests/          헤드리스 테스트
  tools/          검증·변환 도구
  docs/           rules/ 룰북, srd/ 원문
```

## 기록 (작업 시작·끝에 반드시)

- 시작할 때 `docs/ROADMAP.md`(진행 상황·다음 할 일·결정 기다림)를 본다.
- 끝날 때: ROADMAP 표·할 일·결정 기다림을 고치고, `docs/DEVLOG.md` 맨 위에 그날 한 덩이(무엇·왜·확인·남은 것)를 더한다.
- 결정은 갈래별 결정 기록에: 규칙 → `docs/rules/changes.md`, 아트 → `docs/art/ART_DIRECTION.md` 4절, 맵 → `docs/maps/MAP_PIPELINE.md` 5절.
- 그림 다시 굽는 법은 ART_DIRECTION 3절, 맵 굽기·점검은 MAP_PIPELINE 2·3절. 새 도구를 만들면 그 표에 한 줄.
- 원칙: **규칙은 격자, 그림은 격자가 아니다**(ART_DIRECTION 2절 원칙 1) — 칸 모양이 화면에 보이면 고친다.

## 작업 규칙

- 코드·데이터 키·ID는 영어 snake_case. 주석·문서·커밋 메시지는 한국어.
- 화면에 보이는 텍스트는 `{"ko": ..., "en": ...}` 둘 다 둔다.
- 콘텐츠 추가는 스킬로 한다: `/add-item` `/add-spell` `/add-class` `/add-origin` `/add-monster` `/add-surface` `/add-map`.
  점검은 `/rules-check`, 밸런스는 `/balance-check`, 검증은 `/verify`(커밋 직전에 자동 실행).
  자동 점검 테스트(새 콘텐츠 자동 포함): tests/test_class_pipeline.gd(모든 클래스 1~상한 레벨 생성·데이터만으로 만든 클래스), tests/test_content_smoke.gd(포함 주문 전부 시전·쓰는 아이템 전부 사용).
  콘텐츠 현황표: `godot --headless --path . -s res://tools/content_report.gd` → docs/content_status.md(기능별 동작 장치, '설명만'·미구현 표시).
- 규칙 코드를 바꾸면 `tests/`에 테스트를 더한다.
- 한 번에 한 기능. 큰 작업은 계획을 먼저 보여 주고 확인받는다.
- 작업이 끝나면 바꾼 것, 관련 룰북 항목, 남은 일을 짧게 보고한다.

## 라이선스

- SRD 콘텐츠는 `"source": "SRD 5.2.1"`, 자체 콘텐츠는 `"source": "original"`.
- BG3 고유 이름·캐릭터·지명·설명 문구는 쓰지 않는다(규칙 구조만 참고). 금지어는 `tools/banned_names.txt`.
- 크레딧에 SRD 저작자 표시 문장을 그대로 넣는다(`spells.json`의 `attribution`).

## 그래픽·입력 (데이터와 맞물리는 부분)

- 시점: 3/4 탑뷰, 표현 계층은 3D(scenes/battle/view3d.gd — 1칸 = 1유닛, 높이 1단계 = 1유닛, 직교 카메라가 남쪽 위 51.3°에서 내려다봄, 회전 없음).
  확대 1에서 가로 1칸 = 64px, 높이 1단계 = 40px, 바닥 세로 1칸 ≈ 50px. 벽 2.8유닛(방 남쪽 벽은 0.5로 잘라 냄). 칸 고르기는 카메라 광선(view3d.pick).
  바닥·벽·절벽은 그물(map_view.gd, terrain.gdshader — 파티원 앞 벽은 체크무늬로 비침(가린 부분은 실루엣 xray.gdshader — 깊이 시험 뒤집기, 고른 캐릭터 금빛·나머지 청록), floor.gdshader — 종류가 다른 바닥 경계를 흔들어 맞물리고 변형 a·b를 얼룩으로 섞음, overlay.gdshader — 물·얼음·진흙 가장자리를 웅덩이처럼), 캐릭터·소품은 세운 판(Sprite3D, 세로 1.6배 — scenes/kit/kit3d.gd), 바닥 무늬는 눕힌 판.
  자연 지형(맵 `art.terrain: "natural"`, terrain_natural.gd): 맵 전체를 칸당 5×5 점의 한 그물로 — 높이 차 1단계 이웃은 부드러운 비탈, 2단계 이상은
  외곽선을 잡음으로 흔들고 그물을 다듬어 둥글고 울퉁불퉁한 가파른 바위 경사(floor.gdshader가 기울기로 바위 그림 `art.cliff_rock` = wall_cave 등을 섞음),
  절벽 위·아래 풀·바위 자동 장식(`art.cliff_decor`), 오르기 지점 절벽 면에 사다리(`art.climb_art`). 비탈은 이어진 칸 높이를 넓게 평균해 곧고 완만하게 그리고,
  캐릭터·소품·하이라이트는 그려진 바닥(map_view.ground_at)에 선다. 규칙 높이는 칸 정수 그대로. 그림자는 북서쪽 햇빛 하나로(드리운 그림자·면 음영).
  지형 프리셋 도장: 맵 `stamps`(`data/content/terrain_presets.json`, scripts/rules/map_stamps.gd — 높이·재질·오르기 지점·빛·바닥·소품을 한꺼번에, 돌리기·뒤집기·base). 모음 맵 terrain_presets_demo, 시범 맵 hill_path.
  도트 화면(scenes/battle/pixel_view.gd): 1칸 = 32도트(그림 1도트 = 세계 1/32유닛 = 화면 2 × 확대 px). 확대는 단계로 끊는다(ZOOM_STEPS 0.5·1·1.5·2 — 그림 1도트 = 화면 정수 칸, 굵고 얇은 도트가 섞이지 않게).
  3D 세계를 그림 도트 절반 크기 화소의 SubViewport에 그려(몬스터만 촘촘한 도트용) 가장 가까운 점으로 확대, 도트 카메라는 그림 도트 격자에 맞추고 끝수만큼 그림을 밀어 떨림 없음,
  깊이 차이 외곽선(pixel_outline.gdshader — 검은 선 대신 윤곽 안쪽 1도트를 제 색의 어두운 쪽으로 곱하는 sel-out, 화소 단위로 재고 두께만 1도트라 촘촘한 몬스터도 고른 굵기.
  잔풀·꽃·돌멩이 Kit3D.NO_OUTLINE(반투명 패스), 빛을 내는 물건(불·초·등·수정) Kit3D.GLOWING(glow_prop.gdshader — 불꽃은 그대로, 돌·쇠 몸통은 어둡고 살짝 차갑게)은 깊이를 쓰지 않아 외곽선 없음.
  컷아웃 부위·몬스터 변환본은 따로 테두리를 두르지 않는다. 키트 그림에 구운 검은 테두리는 변환 때 그 물체 제 색의 어두운 쪽으로 바꾼다(pixelize_kit recolor_outline — 그림마다 따로, 검정 고정 아님)).
  바닥·물·자연 지형 바위는 그림을 화면 줄에 맞춰 입힌다(바닥 세로 = z × sin, 바위 = 화면 방향 투영) — 그림 1줄 = 화면 1도트 줄. 키트 그림은 도트 변환본 assets/pixel_kit(tools/pixelize_kit.py — 조각마다 쿠와하라 → 반 크기 → 시트 팔레트 → 외톨이 점 지우기 → 2배 확대, 원본과 같은 크기라
  좌표 그대로, DungeonKit.art_dir로 바꿔 낌). 그림 원본을 고치면 변환을 다시 돌린다. 화면 단계 팔레트+Bayer 디더(pixel_post.gdshader, assets/pixel/palette.png)는 기본 꺼짐.
  원래 카메라는 광선 고르기·화면 투영용으로 남고 본 화면 3D 그리기만 끈다. UI는 원래 해상도. 끄기·조절 `--pixel=<1도트 px, 0 = 끔> --pixel_ss --pixel_art=0(원본 그림) --pixel_palette=1 --pixel_outline=0`.
  어우러짐(도트 화면): 바닥 경계는 덩어리 방식(floor.gdshader — 둘레 3×3 칸의 둥근 영향 + 바닥별 잡음 중 큰 바닥, 1도트 격자에 맞춰 딱 끊고 어두운 쪽 경계에 그늘).
  흩뿌림 장식(map_view._build_scatter — 새 도트 그림 assets/pixel_decor, tools/make_decor.py가 바닥 색에서 뽑아 그림): 키트 바닥 id별 기본표 SCATTER,
  3칸 얼룩 밀도·덤불 무리, 다른 바닥과 맞닿은 풀 칸은 경계 쪽에 큰 덤불. 맵 `art.scatter`(false = 끔, {바닥 id: [개수, [[id, 무게]...]]})·`art.scatter_density`.
  물·얼음·진흙 표면도 덩어리 방식(overlay.gdshader — 둥근 웅덩이, 물가 밝은 젖은 테·안쪽 깊이 띠).
  다른 표면(2026-11-28, map_view.SURFACE_LOOK → overlay look): 기름·피·산·독·윤활유 = 같은 덩어리 웅덩이에 본색·짙은 가운데·밝은 젖은 테·고정 윤기 줄(산·독 거품, 기름·윤활유 옅은 무지갯빛),
  진흙 = 고인 물·마른 껍질 얼룩, 얼음 = 키트 그림 + 갈라진 금·서리 테. 옛 칸마다 소품 도장 대신(도트 화면에서만).
  물 층 나누기(반사 표면 SURFACE_REFLECT — 물·깊은 물·전기 물·얼음, 진흙 없음): ① 물속(깊을수록 어둡고 진하게) ② 반사 — 거울 카메라(pixel_view, 물 높이 거울 아래에서
  올려다봄, 그림 도트 해상도, 곱하기 빛 판까지 입힘, 바닥·윗면은 아래서 안 보여 버림)를 거울 위치로 찾아 줄마다 1~2도트 가로로 흔들림(물결 줄무늬, 반짝임 점은 없음 — 2026-11-28 결정), 빈 곳은 하늘 색(기본 빛 따라 낮 ↔ 밤 — 숲 맵은 둘레 숲이 비친 짙은 청록 잎 얼룩 sky_leafy),
  물가는 둑 그늘로 옅게, 밝게 비친 것(불)은 또렷하게 ③ 그림자 — 드리운 그림자·수관 그늘 아래는 하늘 반사가 줄어 어둡게 ④ 빛 웅덩이 안 물은 퍼지는 빛을 덜 받게 미리 어둡게 ⑤ 물가 젖은 테. 거울 높이 = 가장 많은 반사 칸 바닥 높이(map_view.reflect_h).
  서 있는 키트 판은 바닥 자국만큼 들려 있어(footprint_shift) 물가 소품(REFL_REACH 7칸)은 발을 내린 반사 짝을 거울 전용 층에(원본은 도트 카메라 전용 층).
  층: OUTLINE 19·REFL 18(거울 전용)·WATER 17·MAIN_ONLY 16. 반사 표면이 없는 맵은 거울을 그리지 않는다. `--pixel_reflect=0`이면 끔.
  맵 둘레(map_view._build_surround, 규칙 밖 그림만): 검은 바탕 대신 갈 수 없지만 이어져 보이는 지형 — 맵 밖 16칸에 맵 바닥과 이어 섞이는 바닥(둘레 바닥 + 얼룩,
  floor.gdshader cell_origin), 경계 바로 바깥 2.6칸은 지형에 맞는 큰 나무·바위로 빽빽하게 막고(남쪽 = 화면 앞은 1칸 띄우고 낮은 바위·덤불), 그 너머는 드문 나무·바위·풀,
  먼 끝만 살짝 어둡게. 지형 SURROUND_BIOMES(_surround_biome): 풀 바닥 40%↑ forest, 어두운 맵 = cave(돌기둥·석순·현무암·수정, 너머 석순·버섯·뼈 — 판석·실내 바닥 40%↑면 dungeon),
  포장 길 40%↑ town(집 벽·울타리·가로수, 너머 통·상자·우물, 밀도 반), 판석·벽돌·실내 바닥 40%↑ dungeon(기둥·석상·잔해, 너머 쓰러진 기둥·뼈), 아니면 rocky.
  둘레 밝기는 맵 기본 빛을 따른다(_amb_k — 어둠은 맵 안보다 조금 밝게). 실내·동굴 블록 벽도 벽면 이끼·뿌리·밑동 잔해(폐허 장식 0.55배, 풀 없이 — 맵 art.wall_decor = false면 끔). 맵 `art.surround`(false = 끔, {biome, floor, patch, wall/low/far, width, density}).
  자연 지형이면 가장자리 벽 칸(경계)은 벽 대신 둘레로 덮는다(규칙상 막힘 그대로). 카메라가 보는 점은 맵 안으로 묶는다(battle_scene._apply_camera).
  폐허 벽(블록 지형 + 둘레 + 돌벽, 맵 `art.ruin`): 벽 높이를 칸마다 들쭉날쭉(그림만 — map_view._vis_top, 무너진 홈), 윗면은 칸마다 크기·높이가 다른 윗돌 블록 그물(map_view._ruin_cap — 돌마다 윗면 + 카메라에 보이는 앞면, 사이 줄눈, 재질 새 그림 assets/pixel_decor/ruin_stone.png 돌·이끼),
  벽면 덩굴·이끼·뿌리, 밑동 잔해·풀, 윗면 풀(RUIN_DECOR).
  물체 드리운 그림자(2026-11-28, Kit3D.make_cast_shadow·cast_shadow.gdshader): 서 있는 소품·캐릭터·몬스터 그림의 실루엣(알파 반↑)을 바닥에 눕혀 발을 축으로 남동쪽(해 반대)으로 그림 키 × CAST_LEN 1.1(해질녘 낮은 해, 2026-11-30) 늘인 푸른 보라 그늘 판
  (render_priority 2 — 바닥 위). 세기 Kit3D.cast_strength = 맵 빛 밝음 0.45·어스름 0.26·어둠 0(map_view), 나무는 수관 그늘이 있어 짧고(CAST_LEN_TREE 0.8) 옅게, 빛 내는 물건·잔풀·꽃·돌멩이는 없음.
  캐릭터는 그림(컷아웃 화면·방향 반전)을 따라 매 프레임 갱신(actor_view._update_cast).
  수관 그늘(map_view._build_canopy): 나무(tree_*)마다 수관 크기 그늘을 칸당 4화소 그림으로 모아 바닥 셰이더(맵·둘레)에 — 그늘 두 단계, 잎 사이 빛 점이 바람에 흐름.
  맵 안 숲: 맵 안 나무 소품 칸은 통행 막힘(flags impassable — 그림과 규칙을 맞춘다. hill_path 나무 무리).
  빛과 그림자 층(pixel_light.gdshader — 도트 카메라 앞 판 두 장, 화면 깊이로 세계 위치를 되짚어 빛 지도 map_view._build_lighting을 찾음, 그림만·규칙 빛 단계 그대로):
  곱하기 판 = 빛 단계로 색 틀기(밝음 따뜻하게·어스름/어둠 차갑게) + 드리운 그림자(북서쪽 낮은 해 SUN_TAN 0.72, 벽 윗면·높은 땅이 남동쪽으로 최대 6칸, 푸른 보라 shade, 두 단계, 높이 바뀔 때만 계산) + 가장자리 살짝 어둡게,
  더하기 판 = 광원 빛 웅덩이(광원 이름으로 색 LIGHT_COLORS, 3단계로 끊어 도트 경계, 불은 일렁임, 광원 뺀 기본 빛이 밝은 곳일수록 약하게). `--pixel_light=0`이면 끔.
  바람 흔들림 없음(2026-12-01 — 잎·풀·덤불 흔들림을 셰이더·잎 바람 정보째 걷어 냄, 처음부터 다시 만들 예정. 서 있는 판은 움직이지 않고 기본 판 재질 prop.gdshader로 묶인다).
  구운 잎(나무·덤불, 2026-11-30 — 잎 샘플 C, 옛 셰이더 잎 덩어리는 수세미처럼 보여 걷어 냄): 도트 변환(tools/pixelize_kit.py leaf_c, LEAF_C)이
  원본 그림의 큰 명암(흐린 밝기 + 북서쪽 공 음영)은 그대로 두고 수관 안을 작은 잎(3~5도트, 밝은 테·그늘 테 2톤, 3도트 간격, 아래 잎이 앞, 소나무는 바늘잎이 바깥·아래로)으로
  다시 찍는다 — 잎마다 무작위 명암 흔들기 없음. 잎 색 = 조각마다 원본 잎 색 7단 계단(어두운 쪽 차갑게·밝은 쪽 따뜻하게, 채도 낮은 눈은 틀지 않음), 열매·꽃은 그대로.
  도트 효과(2026-11-28, scenes/battle/vfx.gd·pixel_fx.gd): pixelfx(patch-gg, MIT — 사본 tools/pixelfx, 스킬 .claude/skills/pixelfx)로 구운 시트 assets/pixel_fx
  (목록·색 묶음 tools/pixelfx_bake.json, 굽기 `python3 tools/bake_pixelfx.py`, 효과 1화소 = 그림 1도트, 15fps). 3D 세계 그 자리에 카메라를 정면으로 보는 판(깊이 시험 없이 맨 위,
  render_priority 127 — 빛 판 124·125, 외곽선 126 뒤라 제 밝기). 판정 신호로 고른다: 무기 근접 = 피해 종류(베기 slash·찌르기 thrust·둔기 blunt, 몬스터 베기 claw), 원거리 = 화살 arrow
  날아가 맞으면 hit, 치명타 crit; 주문 = spell_look(공격 굴림 = 탄 bolt_ → 맞았을 때만 hit_, 구·정육면체·원기둥·자기 둘레 = area_(4칸↑은 2배), 원뿔·선 = 바닥 판 원뿔·선 모양, 그 밖 = hit_)
  × 피해 꼬리 FAMILY(역장·정신 = arcane), 피해 없는 주문: 회복 heal(on_heal)·heal_area, 보호(방호 학파) shield, 강화 buff, 약화(사령·환혹) hex·그 밖 charm.
  상태 이상 STATUS_FX(머리 위·발밑 고리 — 머리 위는 그림 세로 범위 index span의 아래 줄을 그 생물 머리 꼭대기에), 화살은 방향 32개 1도트 선 그림이 포물선을 따라 기울며(vfx._arrow), 몬스터 쓰러짐 death, 불 표면 ground_fire(이 게임용 새 효과). 빗나감·피해 숫자는 탄이 닿을 때.
  효과는 잠깐 광원(pixel_view.set_dyn_lights → 더하기 판, 최대 8개, 3단계 끊음, 밝은 맵은 은은하게). 몸에 그리는 pixelfx 효과(기본 인형이 같이 그려짐)는 쓰지 않는다.
  범위 효과는 우리 구도로(vfx.area_burst, 2026-11-28): 바닥에 눕힌 판(fx_floor.gdshader — 카메라 각도 타원이 저절로, 반지름 = 규칙 범위 N + 0.5칸, 그림 도트 격자, 원소별 5단 색 계단 FLOOR_STYLE,
  빛무리 없이 단계) — 불 = 찢긴 불 고리가 퍼지고 지나간 자리 얼룩 그을음·불씨 + 고리가 닿는 자리마다 낮은 불꽃, 냉기 = 서리 고리 → 얼룩 서리·군데군데 얼음 금 + 둘레·안쪽에 솟았다 부서지는 얼음 조각,
  회복 = 번지는 빛 고리·안쪽 점선 원·옅은 풀빛 얼룩 + 빛 점, 번개 = 마디마다 꺾이는 1도트 갈래 번개가 번쩍이고 그을린 금 + 가운데 낙뢰, 광휘 = 가는 빛 고리·안쪽 도는 빛살·가운데 빛 웅덩이,
  사령 = 검보라 웅덩이·군데군데 핏줄 금, 독·산성 = 얼룩 웅덩이·부글거리는 거품, 비전·역장 = 그려지며 도는 룬 고리 두 겹 → 충격파, 천둥 = 동심 충격파 세 겹·흙먼지.
  원뿔·선도 같은 바닥 판(shape 1·2 — 규칙 Area.cov_cone·cov_line 그대로: 시전자 칸 가운데에서 조준 칸 쪽으로 길이 N + 0.5칸, 원뿔 반각 atan(1/2)·선 너비 width_tiles, 시작 칸은 빠짐) —
  고리가 시전자에게서 앞으로 퍼지는 물결, 작은 효과도 그 모양 안에, 선 번개·빛줄기는 앞으로 뻗는 한 줄기 심. 피해 없는 원뿔·선(색 분사·공포)은 학파 색.
  선 굵기는 도트 단위(px1 — 범위가 커도 1~2도트). 원 안에 세우는 작은 효과 AREA_PROPS(빛 점 계열 = heal-motes를 원소 색 계단으로 구운 motes_<꼬리>). 바닥에 선 효과는 깊이 시험(앞 벽·나무·캐릭터에 가린다).
  이 게임용 새 효과는 tools/pixelfx/src/fx/duskfall/(캐릭터 키 약 50도트에 맞춤): hit-burst(맞는 자리 원소 터짐 — 꼬리별 모양 spark·shard·bolt·drop·wisp·ray·ring·rune, 치명타 = 금빛 ray 크게),
  swing(무기 자국 slash·thrust·blunt·claw, 강철 색), status-loop(중독 거품·저주 연기·느려짐 서리), heal-motes(회복 — 강화·매혹·원소 빛 점도 색만 바꿔), ice-shard, fire/ground-flames.
  색: tools/pixelfx_bake.json `ramps`(원소·강철·금·피·매혹·수면·연기 5단 색 계단). pixelfx 원본을 쓰는 효과는 굽고 나서 밝기 순서대로 그 색 계단에 끼우고(`ramp` — gradient map) 반투명 빛무리를 뺀다.
  연출 박자(vfx.gd): 컷아웃 근접은 휘두른 팔이 내려오는 순간(SWING_HIT 0.26초), 활은 놓는 순간(SHOT_RELEASE), 주문은 손을 든 순간(CAST_RELEASE)에 효과가 나가고 피해 숫자도 그때.
  몬스터(한 장 그림)는 대상 쪽으로 내딛고(actor_view.nudge) 바로. 판정은 즉시 끝나지만 대상 그림의 피격 동작·쓰러짐·죽음 색과 죽음 효과는 탄·효과가 닿을 때까지 미룬다(vfx._hold → actor_view.hold, 게임 시간으로 셈 — 2026-11-30). 맞으면 대상이 뒤로 밀렸다 돌아오고, 치명타는 짧은 멈칫(hitstop — Engine.time_scale)·화면 흔들림(shake — 카메라 보는 점), 큰 범위(3칸↑)도 흔들림.
  캡처: `--fx=이름,이름 --fx_lead=<프레임>`(기준 생물 옆에 늘어놓기, `area:<꼬리>:<반지름>[:dx:dz]` = 범위 효과), 캡처 중엔 효과 시계를 1/30초씩(vfx.fixed_dt).
  그림체 방향(2026-11-26): 첨부 참고 화풍처럼 격자가 드러나지 않게 어우러진 깔끔한 도트. 새 그림 추가 허용.
  게임 전체 디렉션(2026-11-30, docs/art/ART_DIRECTION.md 1절 — 새 그림·맵은 먼저 본다): **해질녘 변경** — 늦은 오후~해질녘 빛, 빛은 호박빛·그늘은 푸른 보라(검정 아님),
  전체 채도 약 20% 낮춤, 팔레트 assets/pixel/dusk_palette.json(지형 채도·밝기 예산), 화면 위계(일행·적 → 상호작용·빛 → 지형 → 둘레), 구성 = 여백 + 액자(놀이 공간 트이게·숲은 가장자리).
  해질녘 보정(pixel_post.gdshader grade — 화면 후처리, 채도 0.78배·어두운 곳 푸른 보라·밝은 곳 호박빛, 채도 높고 밝은 불·효과는 지킴): 맵 `art.time`(기본 dusk 1, "day" 0, 숫자 = 세기) → map_view._grade_strength → lighting.grade → pixel_view, 비교 `--grade=0`.
  캡처: `--shot=<png> --frames=<n>`, 카메라 고정 `--cam=x,y --zoom=<배율>`. 맵 그림은 던전 에셋 키트로 그린다:
  맵 데이터 `art`(wall·wall_top·cliff·floors[범례 글자 → 키트 바닥]·props[키트 물건 at/id/v]). 키트 목록은 `docs/from_dungeon_and_stone/DUNGEON_KIT.md`·`asset_library/`.
- 캐릭터 그림: 종족이 있는 사람(파티·동료·NPC)은 2D 일러스트 컷아웃 — Skeleton2D 뼈대(scenes/battle/cutout_rig.gd)를 SubViewport로 그려 세운 판에 입힘(actor_view.gd),
  체형 틀·뼈·애니메이션 data/rules/body_templates.json, 종족 모습·재질 색·무기/갑옷 모양 data/rules/cutout_looks.json, 모습 계산 scripts/rules/cutout.gd,
  부위 그림 assets/cutout/<체형>/<부위>.png(없으면 코드로 그린 임시 그림, 규격 docs/art/cutout_spec.md), 초상·소지품 전신은 cutout_portraits.gd(앞모습). 몬스터는 그림(art.image), art.cutout = false면 걷기 시트. 모든 몬스터는 데이터 art.doll로 인형(Cutout.monster_look — 원거리 공격 때 ranged 무기로, 2026-12-05, 초상은 원화): 사람형은 doll_rig(hunch·arms_forward·wings·horns_big·beak·ears_big·snout_len·skin_kind), body가 quad·spider·bird·vortex·worm이면 scenes/battle/beast_rig.gd(동작은 코드). 시트 `doll_sheet --monsters=a,b [--anim=walk,attack]`.
  도트 그림 모드(도트 화면 기본, `--pixel_chars=0`이면 매끈한 그림): 뼈대를 도트 배율(맵 = 그림 1화소가 화면 1도트, 초상 = PORTRAIT_DOT 0.5)로 줄여 그리고(CutoutRig.dot·canvas_px),
  부위마다 3단 음영(왼쪽 위 밝은 테·본색·오른쪽 아래 그늘 테, 밝은 쪽 따뜻하게·그늘 차갑게, 부위 테두리 없음 — 몸 윤곽은 화면 외곽선), 갑옷 무늬·눈은 도트 점. 장비 구조(부위 갈아 끼우기·재질 색·모양·등급 빛)는 그대로.
  간이 3D 인형(2026-11-28, 도트 캐릭터 기본 — `--doll=0`이면 옛 컷아웃): scenes/battle/doll_rig.gd — 단순 도형(머리 공·납작 원기둥 몸통·캡슐 팔다리·손발) + 관절(hips·chest·neck·head·shoulder/elbow/hand·hip/knee/foot _r·_l)을
  캐릭터 전용 창(SubViewport, 자기 세계)에서 위에서 내려다보는 직교 카메라(PITCH 40°)로 창 1화소 = 그림 1도트로 찍어 세운 판에 입힘 — 정수리·어깨 윗면이 보이는 입체, 4방향은 인형을 돌려(반전 없음, 8방향도 그림 추가 없이).
  음영 doll.gdshader(왼쪽 위·살짝 앞 빛 — 맵 키트 그림처럼 단 경계를 부위 자기 좌표의 뭉친 얼룩으로 흔든 붓 자국 덩어리, 채도·밝기를 눌러 맵 색에 맞춤, 재질 kind별 색 계단:
  피부 부드럽게·천 대비 낮게·가죽 결·쇠 대비 크게(어두운 반사 띠·작은 빛점·흠집)·머리카락/나무 결 줄 — 아이템 material로 고름), 겹친 부위 안쪽 선 doll_line.gdshader(깊이 차 sel-out, 바깥 윤곽은 화면 외곽선), 팔·몸 사이 1도트 틈 메우기 doll_fill.gdshader, 인형 창 104×104(동작 중 무기가 잘리지 않게 — 점검 tools/doll_check.py). 치수는 체형 틀 doll(body_templates.json, 단위 = 보통 크기 화면 도트, 약 4.5등신, 팔은 넓적다리 중간까지). 몸은 피부·종족 부위, 그 위에 착용 아이템만 관절에 붙인다(_build_gear — 안 입은 곳은 맨몸):
  갑옷이 없으면 기본 옷(클래스 색 윗옷 — 몸통·반소매·짧은 자락 + 바지, 장화가 없으면 가죽 신). 갑옷 = cutout_looks 아이템 cover 부위(torso·upper_arm·forearm·thigh·shin·pauldron·skirt) 껍데기 + pattern 무늬(chain·scale·studs·quilt·bands, 부위 자기 좌표라 움직여도 붙어 있음) + 허리띠, 갑옷을 입으면 다리는 바지;
  머리 head_look(helmet = 이마까지 반구 + 테 — 머리카락 숨김, headband = 이마 고리), 망토 cloak_look(어깨 깃 + 등 뒤로 퍼짐), 손 hands_look(gloves·gauntlets — 팔뚝 끝까지 쇠·bracers 팔뚝 띠), 발 feet_look(boots — 정강이 아래 + 발),
  아이템 color가 있으면 재질 색 대신(엘프 망토 초록 등). 무기는 오른손(활은 왼손 — 활 동작이 왼팔로 겨눔)에 쥔 각 GRIP(칼끝이 앞으로 살짝 아래 120°, 활·지팡이·창은 팔 따라 곧추섬)으로 쥐고, 휘두를 땐 동작 키 weapon_r·weapon_l이 손목을 꺾어 칼이 팔을 곧게 잇는다(칼·도끼(날은 몸 바깥)·둔기·창·지팡이·활·석궁·총·투석구), 보조 손·방패는 왼손(팔뚝 바깥 둥근 방패).
  무기는 종류 동작 + 아이템 외형(2026-11-28 결정): 무기 종류(cutout_looks items의 look_<바탕 무기>)가 부품 틀 shape·공격 동작 motion(slash·thrust·blunt — actor_view가 이것으로 동작을 고름, 없으면 피해 종류)·기본 외형을 정하고,
  아이템마다 외형(item_looks의 look_<아이템 id> — blade 날·머리 색, trim 코등이·쇠붙이, grip 손잡이·자루, rune 날 빛줄, glow, width, guard cross·wide·bar·cup·none, curve, head)을 바탕 위에 덮어쓴다(Cutout.item_look — shape·motion·material은 잠김).
  장검 → 장검 +1(푸른 날 빛) → 장검 +2(금 코등이)처럼 같은 동작에 아이템만 다른 모습, 새 아이템(미스릴 장검 등)은 item_looks 한 줄로. 크기 WEAPON_K 0.42, 날 너비 3·두께 1.3으로 굵게, 마법 등급 보석(RARITY_GEM). 갑옷·방패 +1·+2도 item_looks color·trim으로.
  두손 쥐기(무기 데이터 two_handed, 또는 versatile인데 보조 손이 빔 — Cutout.item_look two_handed·versatile; 활·석궁·총은 제외): 왼손이 무기 자루 grip2를 쥐게 왼팔을 두 마디 IK(_ik_arm — 팔꿈치는 바깥·아래·뒤로)로 맞추고,
  서 있기·걷기는 idle_2h·walk_2h(팔꿈치를 굽혀 두 손을 배 앞에, 무기 방향 doll_rig._hold_2h — 거의 곧추, 기울기는 화면 평면 안으로만(앞·뒤 모습 = 바깥, 옆모습 = 앞), 도끼 머리는 앞 — 앞·옆·뒤 모두 무기가 보이게; 장대(지팡이·창·미늘창)는 서 있기·걷기에서 오른손 하나로 몸 옆에 곧게 짚고 왼팔은 보통 자세 — doll_rig._pole_carry, 공격은 두 손), 두손 칼은 손잡이가 길다.
  두손 공격은 동작 이름 + _2h(attack_slash_2h = 두 손으로 오른 어깨 위 → 대각선 내려벰, attack_blunt_2h = 머리 위에서 내려찍기, attack_thrust_2h = 장대를 허리 높이로 겨눠 당겼다가 크게 내딛으며 찌름 — 창끝이 늘 앞). 둔기 머리: mace = 쇠뭉치 + 날개 네 장(크게), hammer = 가로 쇠 머리 + 뾰족한 뒤(전쟁망치·대형망치·가벼운 망치), club = 끝이 굵은 나무(곤봉·대곤봉).
  베기는 대각선(오른쪽 위 뒤로 치켜듦 → 왼쪽 아래 앞으로 — 옆모습에서도 칼이 몸 앞을 지나감).
  동작은 키(체형 틀 doll_anims — 보통 체형에만, 다른 체형은 그것을 씀; 관절 → [[초, [x, y, z 회전 도]]], hips_pos = 엉덩이 이동, fps 박자로 끊어 도트 장면처럼, interp step, hold = 끝 자세 유지):
  서 있기(6박 숨쉬기 — 200·200·400ms, 끝 박자에 고개를 살짝 돌림), 걷기(오른발 앞 → 내려앉음 → 지나감 → 올라섬, 좌우 바꿔 반복, 팔은 다리와 엇갈림),
  근접 셋(무기 종류 motion으로 고름, 없으면 피해 종류 vfx.melee_style — 모두 준비 → 맞는 순간 vfx SWING_HIT 0.26에 내딛음 → 따라감 → 복귀): 베기 attack_slash(오른쪽 위 뒤로 치켜듦 → 몸을 틀며 왼쪽 아래 앞으로 비스듬히 내려벰),
  찌르기 attack_thrust(주먹을 허리로 당김 → 크게 내딛으며 곧게 뻗음), 둔기 attack_blunt(두 팔을 머리 위 뒤로 → 웅크리며 내려찍기, 무겁게 오래 멈춤), attack_melee = attack_slash 옛 이름. 활(몸을 비틀고 왼팔 겨눔 → 시위 당김 → 놓는 순간 SHOT_RELEASE 0.5 손이 뒤로 튐), 시전 둘(손을 가슴에 모아 웅크림 → CAST_RELEASE 0.3에 — 범위·회복·강화 cast는 두 팔을 위로 펼치며 발끝으로 솟음, 탄·맞히기·원뿔·선 cast_point는 한 손을 대상 쪽으로 뻗으며 내딛음),
  맞음(뒤로 젖혀 밀림·팔 벌어짐), 피하기 dodge(빗나간 대상이 맞는 순간 옆으로 몸을 빼며 팔을 들어 막음), 점프 jump(웅크림 → 팔을 휘두르며 솟아 다리를 접음 → 웅크려 착지 — 한 번에 2~6칸 옮기면),
  밀치기 shove(두 손을 가슴에 모음 → 내딛으며 밀어냄 — 플레이어 밀치기만, AI 밀치기는 아직), 일어나기 rise(쓰러진 뒤 다시 서면 — 앉음 → 웅크림 → 섬, 누운 방향에서 바라보던 쪽으로 되돎),
  쓰러짐(down — 무릎 꺾임 → 뒤로 넘어져 누운 채, 화면 가로로 눕게 넘어지며 돈다; actor_view는 인형이면 판을 돌리지 않고 이 동작). 확인 시트: `xvfb-run godot --path . --rendering-driver opengl3 res://tools/doll_sheet.tscn -- --out=<png> --species= --anim=idle,walk`.
  몬스터 그림은 도트 변환본 assets/pixel_actors(tools/pixelize_actors.py — 같은 이름의 큰 원화 assets/monsters(에셋팩 반실사)에서, 키 84 × 크기 배율 화소로 축소(몬스터만 지형 도트보다 2배 촘촘 — 2026-11-27 결정; 2배 → 쿠와하라 → 평균), 대비 키우기(평균 밝기 유지), 명암 테(왼쪽 위 밝게·오른쪽 아래 어둡게), 그림별 팔레트, 테두리는 굽지 않음(화면 외곽선이 1도트로) — 그림 1화소 = 지형 도트 절반).
- 캐릭터 생성·외형(2026-12-04): 생성 화면 scenes/ui/character_creation.gd(BG3 배치 — 진행 목록·아이콘 격자·가운데 실제 인형·오른쪽 요약, 상태 creation_model.gd), 게임 시작 때 맵 고르기 뒤 → WorldBuilder leader_spec(같은 클래스 자리, 파티 맨 앞, `--create=0` 끔).
  외형 data/rules/appearance.json(체형 body_m·body_f = 종족마다 성별 하나, 피부 팔레트, 머리 모양 parts, 머리·눈 색, 눈 모양 cell = assets/ui/creation/eyes.png, 수염) → spec.appearance → Cutout.look 덮어쓰기
  (scripts/rules/appearance.gd) → 인형 doll_rig._build_hair·_build_beard(3D 부품), 초상 pixel_portrait._hair_parts(같은 부품 2D). 확인 tools/appearance_sheet.gd·doll_sheet `--hairs=`. tests/test_appearance.gd.
- 체형 틀: 보통(인간·엘프·드로우·하프엘프·하프오크·티플링·아스트란), 작은(하플링·노움), 드워프는 작은 체형 변형. 드래곤본은 보통 체형 임시(전용 틀은 나중), 골리앗은 없다.
- 장비는 `sprite_parts`로 부위를 바꿔 끼우고, 재질·등급은 색 바꾸기 셰이더로 표현한다.
- 화면 UI는 BG3 배치를 참고한다: 하단 단축 막대(scenes/ui/hotbar.gd), 왼쪽 세로 파티 초상, 위 이니셔티브 초상 줄, 오른쪽 위 원형 미니맵, 캐릭터·소지품 창(I — scenes/ui/character_sheet.gd: 위 탭 소지품(파티원 나란히)·캐릭터·주문서, 왼쪽 종족·클래스·능력치·상태·저항·특성, 가운데 장비 칸·방어도·무기별 명중/피해, 오른쪽 검색·정렬(최신·가치·무게·유형)·소지품 칸·무게 막대. 모든 동작은 누르면 나오는 메뉴로도 된다 — iPad).
  색·틀은 scenes/ui/ui_style.gd 하나로(어두운 갈색 바탕, 청동·금 테두리, 둥근 모서리, 채도 낮춘 색, 제목 명조체). 새 화면도 이 스타일을 쓴다.
  BG3식 정리(2026-12-06): 메뉴는 오른쪽 아래 세로 아이콘 칸(scenes/ui/menu_dock.gd — 캐릭터 I·주문 K·일지 J), 미니맵 아래 둥근 아이콘(HP H·턴제 T·강조 G), 탐험 중 상태 글 없음(레벨·경험치·골드·영감은 캐릭터 창).
  텍스트 기록 창 없음(2026-12-06 — 규칙 기록 roll_log 글은 시험·sim용으로 그대로). 결과는 화면 알림(scenes/ui/notify_feed.gd): 오른쪽 = 획득(EventBus.on_item_gained ← Interact.gain — 줍기·전리품·대화·상점·주문, 파티 안 넘기기는 give라 없음)·일지 갱신·저장,
  위 가운데 굵은 글 = 경험치(on_xp_gained, 합침)·레벨 업 가능·레벨 업!, 단축 막대 위 가운데 = 실패 이유(_notify·못 쓰는 행동). 레벨 업은 왼쪽 초상 노란 위 화살표(battle_scene._level_badge) → 레벨 업 창(scenes/ui/level_up_window.gd — 생성 화면 배치: 첫 단계 '레벨 업' = 지금 직업 바로 올리기(큰 인장·얻는 것 칸 — 체력·특성·숙련·슬롯·주문·고를 것), 멀티클래스는 왼쪽 위 + 버튼 → 고르기 창(mc_open, 캡처 `--level_mc`)·하위 직업(인장 아이콘 scenes/ui/crest_icon.gd — 클래스 데이터 subclasses[].glyph, 생성 화면 직업·하위 직업도)·기능 선택·재주·주문(아는 주문형·주문서형만)·확인, 규칙 scripts/rules/level_up_plan.gd → Progression.next_spec extra subclass·choices·learn_cantrips·learn_spells·asi_pick, 캡처 `--xp= --level_win[=클래스] --level_step=`).
  손맛(2026-12-06 검토 P1·P2): 못 쓰는 칸 흔들기 hotbar.shake·상자 S.slot_off/slot_pressed/pill_pressed, 패배 화면 scenes/ui/defeat_screen.gd(캡처 `--defeat_win`), 전환 페이드·지역 이름 scenes/ui/screen_fade.gd(캡처 `--fade=1`),
  Esc = close_top_window, 따라오는 HP 막대 scenes/ui/hp_bar.gd(대상 판 피해 미리보기·☠ 처치 가능 — preview damage), 피해 숫자 vfx._text_fx(튀어 오름·비켜 쌓기), 마지막 적 vfx.finale(멈칫·느린 화면 → 승리 배너 페이드).
  흰 번쩍(actor_view FLASH_WHITE), 상태 이상 이름 글 vfx._cond_text, 고른 행동이 쓸 자원 깜박임(hotbar set_blink), 주사위 누르면 건너뜀(dice_roll.skip), 파티가 못 보는 적 턴은 쉼 0(_party_sees),
  보스 = 데이터 xp_category boss·miniboss(Vfx.is_boss — 등장 카메라·이름 배너 battle_scene._boss_intro, 위 큰 막대 scenes/ui/boss_bar.gd, 처치 finale(boss), 캡처 `--boss=<생물>`),
  죽은 적 그늘색 가라앉힘(actor_view DEAD_SHADE)·쓰러진 아군 사망 내성 점(Hud._death_dots), 마우스 올림 정보 = 칸 옆 상자 하나(칩 + 글, 대상 판은 이름·HP·상태).
  색 표 단일 출처 = ui_style(DAMAGE_COL·SCHOOL_COL·RARITY_COL·school_deep·rarity_deep·SCREEN_*·ACCENT), 이름 = UiText(damage_name·ability_name).
  전투 시작 = 배너(전투 시작!·기습!·기습당했다!) + 우선권 줄(scenes/ui/initiative_intro.gd — 턴 순서 초상·이니셔티브 숫자·기습 딱지, battle_scene._combat_intro). 캡처 `--give= --xp= --notify_err=`.
- 반응 '묻기'(2026-12-05): 엔진이 동기식이라 적 턴을 리허설(scripts/rules/rehearsal.gd — 상태 찍기·연출 끄기·되돌리기)로 미리 돌려 첫 질문을 찾고 팝업(scenes/ui/reaction_prompt.gd)으로 물은 뒤 같은 난수로 다시 돌린다(battle_scene._ai_turn, 시험 `--ask_answer=yes --ask=all`). 몬스터 역할은 데이터 ai.role(scripts/ai/tactics.gd role_score — 난이도 hard면 옛 ai.style도, `--difficulty=hard`).
- 세계 플래그·퀘스트(2026-12-05): 맵 flag_effects(mark·unlock)·퀘스트 일지 data/content/quests.json → scripts/rules/quests.gd(apply_flags는 대화 set_flag·맵 진입·불러오기 뒤), 일지 창 scenes/ui/journal_window.gd(J), 미니맵 금빛 표시.
  주문 쓰는 몬스터(2026-12-05): 몬스터 데이터 spellcasting(at_will·uses 하루 횟수 묶음·cost bonus_action) → monster_factory._spellcasting(innate_pool), AI simple_ai._monster_spells, 시험 sim_battle cult_l3 `--log`.
  주문 즐겨찾기 Actions.favorites(단축 막대 맨 앞, 주문서 ★), 화면 크기 바뀌면 battle_scene._on_viewport_resized. 캡처 `--fav=주문,주문`(--spellbook과), `--resize=WxH --resize_at=<프레임>`.
  연출 캡처: `--do=<행동>@x,y --do_by=<생물> --do_from=x,y --do_at=<프레임> --shots=f1,f2,... --sheet_scale=0.5`(한 장 시트), `--roll=anim`(판정 주사위). 범위 주문 피해 숫자는 고리가 닿을 때(vfx._delay_for).
- 입력은 '미리보기 → 확정' 상태기계 하나로 처리한다. 여러 대상 주문은 BG3식으로 대상을 하나씩 모아 다 차면 시전(Enter·[시전]으로 먼저, Spellcasting.target_plan). 마우스는 올리기 = 미리보기(대상 막대·확률), 클릭 = 실행, 우클릭(끌지 않음)·Esc = 취소, 우클릭 끌기 = 화면 이동. 키(BG3식, 자리 키 physical_keycode — 한글 입력 상태에서도): WASD 탐험 중 고른 캐릭터 직접 걷기, 전투 중엔 내 차례 파티원이 키 한 번에 1칸(두 키 = 대각선, 이동력·기회 공격은 클릭 이동과 같다 — battle_scene._combat_step, 2026-11-30), 방향키 = 화면 이동, 1~0 단축 막대 칸, Space 턴 끝, T 수동 턴제 켜고 끄기(적 없는 턴제 — 적이 알아채면 진짜 전투), Z 점프, V 밀치기, H 모든 HP 보기·G 상호작용 물체 강조(켜고 끄기 — iPad 키보드라 누르고 있는 Shift·Alt를 쓰지 않는다, 미니맵 아래 같은 버튼), I·C 캐릭터, K 주문, J 퀘스트 일지. 터치는 첫 탭 = 미리보기, 같은 곳 두 번째 탭 = 실행, 길게 누르기 = 정보, 드래그 = 화면 이동, 핀치 = 확대.
  칸 고르기: 자연 지형은 그려진 비탈로(View3D.pick_drawn — 정수 높이 기둥으로 고르면 비탈에서 이웃 칸이 잡혀 명령이 씹혔다), 터치 두 번째 탭은 첫 탭 36px 안이면 실행(InputRouter.sticky). 원거리 공격·던지기·주문을 고르면 사거리 테두리(가리지 않는 흰 둥근 네모 — Highlights._range_ring), 벽·지형에 막히면 확률 밑 '가로막힘'(2026-12-06).
  이동·도약·밀치기 경로는 흰 선(걷는 길 = 칸 가운데를 둥글게 이은 곡선, 도약 = 점선 호)이고 도착 칸만 칸으로 칠한다(battle_scene Highlights._path_line — 미리보기 path·path_from·jump, 2026-12-01).
  행동을 고르면 단축 막대 위에 설명 카드(scenes/ui/action_info.gd — 툴팁과 같은 글)가 떠 있다(마우스 올리기 대신). 터치면 자신 대상 행동도 첫 탭 = 고르기·카드, 같은 칸 다시 탭 = 실행. 고른 칸 다시 누르기·× = 취소.
  창·버튼은 터치 → 마우스 흉내로 받고(project.godot), 맵 입력 상태기계는 흉내 낸 마우스를 버린다.

## Godot

- Godot 4.7(GL Compatibility). 실행 파일: `godot` (다르면 여기를 고친다)
- 데이터 검증: `godot --headless --path . -s res://tools/validate_data.gd`
- 테스트: `godot --headless --path . -s res://tests/run_all.gd`
