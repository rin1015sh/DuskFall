# 맵 굽기(도형 층) 구현

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- 맵 굽기(2026-11-29): 맵은 글자 지도(rows + legend) 또는 도형 층(size + seed + layers — fill·region·path·river·wall·stamp·flags·light·scatter)으로 쓰고
  scripts/rules/map_shapes.gd가 칸 표(높이·재질·바닥 그림·플래그·표면·빛·층 소품)로 굽는다 — map_loader(규칙)와 map_view(바닥 그림·소품)가 같은 표를 읽는다.
  region edge slope = 비탈 띠 자동(이웃 높이 차 ≤ 1), path grade = 칸마다 1단계 이하로 깎고 채움. 맵 점검 scripts/rules/map_check.gd(데이터 검증 경고 — 걸어서 닿지 않는 곳),
  미리보기 `godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png>`. 시범 맵 forest_ford.
  강 river deep_width = 가운데 깊은 물길(기본 통행 막힘 — 다리·여울 path가 건너는 칸만), region surface·surface_chance(거미줄 덩어리 등).
  다리: path `bridge: "wood"` → 칸 표 bridges(곡선)·bridge_cells(규칙상 마른 칸, 그림은 밑에 원래 물) → map_bridges._build_bridges(곡선 판자 그물, ground_at = 판 높이).
  키트 다리 조각(meta walkable)을 쓰면 물 판 위에 그린다. 자연 지형 맵의 빛 층 드리운 그림자는 벽만(땅은 terrain_natural이 부드럽게 굽는다).
  3단계 시범 지역 ashbrook_vale(160×140, 전투 5곳 — 생성 스크립트 없이 JSON이 원본, 대화 bandit_toll, sim_battle av_* 조우).


- scatter `avoid_floors`(2026-12-19): 이 바닥 그림 칸은 비운다 — 장식이 길(floor_dirt·floor_cobble·ground_hardpan)을 막지 않게. 마을·캠프처럼 바닥 자체가 흙길 그림인 곳은 빈 목록.
