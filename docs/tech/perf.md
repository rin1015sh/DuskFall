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

