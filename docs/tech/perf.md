# 큰 맵·렉 줄이기

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- 큰 맵(2026-11-28): 칸 데이터는 GridWorld set_*·place_object·remove_object로만 바꾼다(바뀐 칸 기록 → `take_changes`). map_view.refresh는 바뀐 칸·빛이 달라진 칸이 든
  지형 덩어리(CHUNK 16칸)만 다시 쌓고 표면·물체 그림도 바뀐 칸만(물체 사전 art를 그 자리에서 고친 것은 매번 대 봄). 빛 단계는 캐시(_light_lv — 달라진 광원 둘레만 다시 잼).
  자연 지형 빠른 길(고요한 칸·해 쪽 상자 그림자 0)은 계산한 것과 똑같아야 한다(tests/test_big_map.gd). 측정 `godot --headless --path . -s res://tools/perf_map.gd -- --base=hill_path --tiles=7x11`.

  유적 지형(terrain_ruin) 큰 맵(2026-12-19): 깊이 어둠 범위 elev_from_grid는 맵마다 한 번 기억(map_light — 갱신마다 모든 칸을 훑어 ashbrook에서 갱신 38ms였다), 지형 짓기 빠른 길은 render.md 유적 지형 항목.

  큰 맵 AI: SimpleAI._approach는 GridWorld.reachable_from(같은 걸음 판단, 생물 자리·칸 바뀜 번호로 기억)으로 닿지 않는 목표를 거르고,
  걸음 비용은 Combat.move와 같게(큰 생물 = 덮는 칸 중 가장 비싼 칸). find_path는 막힌 도착 칸이면 바로 빈 결과.
- 렉 줄이기(2026-11-29, 측정 `xvfb-run -a godot --path . --rendering-driver opengl3 -s res://tools/frame_profile.gd -- --map=<id>` — 프레임 시간·그리기 호출·노드 수·뷰포트별,
  `--pf_parts=1` 걸음 부분별, `--pf_ui=1`·`--pf_hb=1` UI 조각별 2D 그리기): 시야 원뿔은 대상 칸만(Stealth.cone_fraction = Area.cone_at — 원뿔 전체와 같은 값),
  라운드 끝 표면은 표면 있는 칸만(GridWorld.layer_cells), 단축 막대는 보이는 내용이 같으면 버튼을 다시 만들지 않음(설명 글은 마우스를 올릴 때 TipButton).
  맵 소품이 아닌 움직이지 않는 장식(잔풀·꽃·둘레 나무·바위·드리운 그림자)은 map_decor._batch_decor → Kit3D.batch로 16칸 덩어리·재질마다 MultiMesh 하나
  (기본 판 셰이더 prop.gdshader를 그대로 쓰고 판마다 다르던 값은 재질 조각 표 frames를 INSTANCE_CUSTOM 번호로, 반투명이라 먼 것부터 — 서 있는 판은 본 화면 층 + 거울 층(발 들림 뺀 짝) 두 벌).
  거울 카메라는 화면에 보이는 물(map_view.refl_blocks)만 덮는 창으로 좁히고 물이 없으면 끔(pixel_view._refl_fit). 행동 아이콘은 한 번 그림으로 구워 붙임(ActionIcons.bake),
  인형 창은 자세가 바뀔 때만 다시 그림(doll_rig._pose_key — fps 박자·step), 미니맵은 보이는 것이 바뀔 때만.
  2차(2026-12-07): 지형 어둠은 정점 색이 아니라 칸 어둠 그림(map_view._dark_tex — terrain·floor 셰이더가 곱함, 빛만 바뀌면 그물 그대로), 빛 지도는 바뀐 칸·옮긴 광원 네모만(_build_lighting),
  AI 길은 한 번의 다익스트라(GridWorld.path_costs·path_to)·칸별 걸음 기억(_step_v — 바뀐 칸 둘레 3×3 지움), 리허설은 격자 칸 배열을 나눠 쓰고 고칠 때 복사(GridWorld._own·rehearsal_shared),
  초상 줄·파티 카드는 서명이 바뀔 때만, 장식은 장면 밖 받침에서 묶은 뒤 넣음. 측정 `--pf_live=1`(시간에 따라 걷기).
  3차(2026-12-07): 1칸 생물 길찾기 빠른 판(GridWorld._find_path_1 — 일반 판과 같은 길, slow_paths로 비교)·걸음 기억은 로딩 때 한꺼번에(warm_steps),
  잔풀 등 장식은 노드 없이 묶음 재료로(map_decor._decor → Kit3D.batch_proto), 자연 지형 계산 기억(terrain_natural cache — 열쇠 = 높이·벽, 파일에 스크립트 해시. 찾는 순서 메모리 → res://data/terrain_cache 미리 구운 것(tools/bake_terrain.gd, 2026-12-13 — 내보내기 include_filter) → user://terrain_cache, 시험은 user:// 파일만 끔),
  둘레 지형 종류는 만들 때 한 번(_biome_memo), 물 판 어둠도 셰이더 그림, 화면 밖 인형은 안 그림(doll_rig.on_screen).

  4차(2026-12-20 — 사용자 '렉 걸릴 일 없이'): 측정은 `--create=0`을 꼭 붙인다(없으면 캐릭터 생성 화면을 잰다). 소프트웨어 렌더러라 GPU 밀리초는 못 믿음 — CPU·스크립트 시간·그리기 호출·삼각형 수로 본다.
  ① 절벽 바위 둔덕은 그물이 아니라 셰이더(ruin_terrain.gdshader rock_relief — 면은 평평한 사각형 하나씩(terrain_ruin._rock → ruin_mesh._quad_uv, UV.x = 면 번호), 0.62 × 0.5 격자 덩이 둔덕·기울기를 화소마다 셈, 재질 uniform relief는 rock만):
  sunken_ruin 삼각형 33만(거울 포함 약 60만) → 10.3만, ashbrook 짓기 시간 20.4 → 17.9초(기준 17.5). 삼각형 셈 도구 `tools/mesh_census.gd -- --map=<id> --create=0 [--mc_top=N]`(재질 키별).
  ② 인형 겉모습 기억: ActorView.look_key(장비·무기 묶음·종족·클래스·외형·방패 해시)가 같으면 Cutout.look·apply_look을 부르지 않음(전 걸음마다 생물 50 × 3밀리초).
  ③ 같은 상태 sync 건너뛰기: ActorView._sync_key(칸·방향·체력·상태·선택·고도·빛·겉모습)가 같고 움직임·깜박임·쓰러짐·들썩임이 없으면 최대 8번 건너뜀. 자유 탐험 목표 위치 기억(_free_target), 멈춘 인형은 판 자리·땅 표시 기울이기 안 함(_free_idle).
  ④ 단축 막대 빠른 키(hotbar._quick_key — 체력·자원·상태·소지품·장비·칸·배치 판·라운드)가 같으면 Actions.list_for(행동 가능 검사)를 4번까지 건너뜀.
  ⑤ fps 없는 동작의 인형 자세 키를 박자로(doll_rig._pose_key — 서 있기 8·나머지 15박자, 전에는 프레임마다 달라 화면 안 인형 창을 매 프레임 다시 그림).
  vartan_march(생물 50) 걸음 부분별: views.sync 5.8 → 0.24밀리초, 단축 막대 3.3 → 0.87, _refresh 합 10.5 → 2.8, actor_view._process(50개) 1.6 → 0.2.
  맵 3개 _process 평균 0.9~1.9밀리초. 남은 큰 덩이: 자유 탐험 6초 틱(explore.tick → 모든 생물 begin_turn 3.5~4.4밀리초 — 규칙 코드), 칸을 옮긴 걸음의 단축 막대 전체 검사 3.3밀리초, UI 2D 그리기 약 1,000번(단축 막대 칸 영역 469 — 칸마다 틀·아이콘·글자 그림이 번갈아 묶음이 끊김).
  화면 전환(2026-12-20): 메뉴·캐릭터 생성 뒤 맵을 짓기 전에 ScreenFade.loading_layer로 덮고 두 프레임 그린 뒤 짓는다(맵 짓기 약 1.2초·첫 프레임 약 2초가 멈춘 생성 화면으로 보이던 것). 장면 페이드 cover_now가 이어받는다.
  5차(2026-12-20 — 사용자 '남은 것도 이어서'): ① 탐험 6초 틱을 나눠 돎(TurnManager.tick_start·tick_step·tick_pending, Exploration.tick_begin·tick_finish — battle_scene이 프레임마다 생물 TICK_STEP 8마리,
  tick()은 그대로 한 번에·결과 같음(시험), 나눠 도는 중 전투가 시작되면 남은 것 버림, 한 번에 부르는 tick()은 남은 것부터 끝냄). 생물 50의 begin_turn 3.5밀리초가 한 프레임에 몰리던 것 → 프레임마다 약 0.6밀리초.
  ② RulesDB.entries·ids 기억(정렬한 목록을 종류마다 — 전에는 부를 때마다 정렬·복사. reload·표 바꿔 끼우기·항목 수 변화면 새로, 돌려주는 배열은 복사본, 읽기만 하는 길은 entries_ro),
  Actions.defs 기억·list_for가 행동마다 defs()를 새로 만들던 것·def_of 기능 찾기 표(_feature_index): list_for 1.29 → 0.15밀리초, 단축 막대 서명 1.6 → 0.55, 걸음 뒤 단축 막대 3.6 → 1.0, 걸음 뒤 _refresh 4.8 → 2.1.
  ③ GridWorld.has_creature(74곳 — creatures().has()가 부를 때마다 배열을 만들고 처음부터 찾음), 턴 시작 생물 수² 고리 덜기(extra_modifiers 빈 것 건너뜀, 엘크 검사 풀어 씀).
  ④ UI 그리기 호출: 장식 틀(ornate_box)을 틀 하나 = 삼각형 목록 하나로(batch_begin·batch_flush — 선은 맞댄 띠 + 1px 흐림), 칸·막대 틀은 사각형만, 비용 점은 그림 한 장(hotbar CostDot.dot_tex).
  UI 2D 그리기 1,002 → 284, 화면 전체 그리기 호출 sunken 1,420 → 700·ashbrook 1,193 → 620·vartan 1,088 → 510(같은 그림 — 전후 캡처 비교). 남은 것: 단축 막대 칸마다 아이콘·글자 그림이 번갈아(칸 영역 120), 인형 창 하나 약 70(자세 바뀔 때만 — 6차에서 3번으로).
  6차(2026-12-26 — 사용자 '렉이 너무 걸린다'): 화면 그림은 그대로 두고 화소마다·부품마다 겹치던 계산을 뺐다.
  ① 후처리(pixel_post)를 기기 해상도가 아니라 도트 해상도에서(pixel_view `pvp` 창 → `rect`는 확대만). 아이패드에서 화소 수가 4~5배였다.
  ② 빛 판(pixel_light)·지형(ruin_terrain)은 고른 칸을 건너뛴다 — 칸 표 `flat_tex`·`dim_tex`(map_light.update_skip_maps), `dark_flat`(map_light), `canopy_near`(map_surround).
  표는 흰 칸 = 건너뜀. 빛·어둠에 새 항목을 더하면 이 표에도 반영해야 한다(tests/test_light_skip.gd가 표와 실제 빛을 견준다). 빛 판 `mode`는 상수로 치환해 판마다 셰이더 하나.
  ③ 외곽선 판이 보는 캐릭터는 화면에 걸리는 것만(actor_mask._on_screen), 몸 가운데는 카메라 좌표로 미리 돌려 넘긴다(`actor_mid`).
  ④ 인형 묶어 그리기(doll_batch.gd): 장비 개편 뒤 인형 하나가 그리기 90~130번이던 것 → 3번(몸 그물 하나 + 닿은 그늘 판·구멍 메우기 판). 움직이는 마디 자리만 행렬 배열로 넘긴다.
  맵 위 캐릭터(actor_view → `_rig.merged`)만이고 초상·인형 창은 부품 그대로. 자세 코드가 `j`·활 마디·얼굴 도트·옷자락 말고 다른 노드를 움직이면 묶은 그물이 따라오지 않는다(tests/test_doll_batch.gd).
  대가: 인형을 만들 때(맵 불러오기·장비 바꿈) 한 번 약 4밀리초 더.
  측정(소프트웨어 렌더러 2048×1536, 프레임 중앙값 / 그리기 호출 평균): ashbrook 362 → 233밀리초 / 511 → 221, tithe 226 → 135 / 154 → 87, sunken 367 → 261 / 733 → 545, vartan 343 → 212 / 997 → 574.
  남은 것: 드리운 그림자·맵 소품이 낱개 Sprite3D(vartan 약 400번), 지형 셰이더가 남은 세계 그리기의 약 절반, 걸음 뒤 _refresh·단축 막대.

## 맵 불러오는 시간(2026-12-28 측정 — 아직 줄이지 않음)

이 컨테이너 CPU·소프트웨어 렌더러에서 맵 하나를 여는 데 20초 안팎(실기기는 재지 않았다). 재는 법은 `MapView.profile_on = true` 뒤 `profile`.

| 단계(밀리초) | 잿개울 골짜기 | 칼레단 |
| --- | --- | --- |
| 규칙 쪽(world_builder.build) | 1,700 | 1,900 |
| 소품·잔디·둘레·나무갓(_build_props) | 6,600 | 6,200 |
| 묶음 그리기(_batch_decor) | 900 | 2,100 |
| 땅 그물(refresh → _build_chunk) | 6,800 | 3,900 |
| 빛 지도 | 560 | 990 |

한 곳에 몰려 있지 않아 한 줄로 고칠 수 없다. 줄인다면: 시작 칸에서 먼 땅 덩어리와 둘레를 첫 화면 뒤 프레임마다 나눠 쌓기(물·빛·길찾기 그림이 덩어리를 기다리는지 먼저 확인).
- 시점별 삼각형(2027-01-02): `frame_profile.gd`는 `--cam`을 따르지 않고 늘 시작 자리를 잰다. 다른 자리를 재려면 `visual_shots.gd`의 `--cams`로 옮긴 뒤 `RENDER_TOTAL_PRIMITIVES_IN_FRAME`을 읽는다(겹친 벌까지 센다). 값은 [통합 검수](../art/rework/log/M8_final.md).

- 든 횃불로 걷기(2027-01-02): 칸을 넘을 때마다 빛 지도를 고친다. camp_cave에서 한 칸 25 → 12ms(시야선 기억 `LightField.Sight`). 든 빛이 없으면 비용 없음.
