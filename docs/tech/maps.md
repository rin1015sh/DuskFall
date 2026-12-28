# 맵 굽기(도형 층) 구현

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- 맵 굽기(2026-11-29): 맵은 글자 지도(rows + legend) 또는 도형 층(size + seed + layers — fill·region·path·river·wall·stamp·flags·light·scatter)으로 쓰고
  scripts/rules/map_shapes.gd가 칸 표(높이·재질·바닥 그림·플래그·표면·빛·층 소품)로 굽는다 — map_loader(규칙)와 map_view(바닥 그림·소품)가 같은 표를 읽는다.
  region edge slope = 비탈 띠 자동(이웃 높이 차 ≤ 1), path grade = 칸마다 1단계 이하로 깎고 채움. 맵 점검 scripts/rules/map_check.gd(데이터 검증 경고 — 걸어서 닿지 않는 곳),
  미리보기 `godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png>`. 시범 맵 forest_ford.
  강 river deep_width = 가운데 깊은 물길(기본 통행 막힘 — 다리·여울 path가 건너는 칸만), region surface·surface_chance(거미줄 덩어리 등).
  강 `height`(2026-12-19)를 주면 물 띠 전체를 그 높이로 고른다(없으면 지형 골짜기를 따라 깎음 — 자연 지형 위에서 물이 계단처럼 보임).
  다리: path `bridge: "wood"` → 칸 표 bridges(곡선)·bridge_cells(규칙상 마른 칸, 그림은 밑에 원래 물) → map_bridges._build_bridges(곡선 판자 그물, ground_at = 판 높이).
  키트 다리 조각(meta walkable)을 쓰면 물 판 위에 그린다. 자연 지형 맵의 빛 층 드리운 그림자는 벽만(땅은 terrain_natural이 부드럽게 굽는다).
  시범 지역 ashbrook_vale(244×140 — 본 지역 160×140 + 층 구역, 전투 5곳 — 자연 지형 길은 tools/maps/ashbrook_pass.py가 BASE 커밋의 JSON을 고쳐 만든다 — 손질은 그 파일에서, 대화 bandit_toll, sim_battle av_* 조우).


- scatter `avoid_floors`(2026-12-19): 이 바닥 그림 칸은 비운다 — 장식이 길(floor_dirt·floor_cobble·ground_hardpan)을 막지 않게. 마을·캠프처럼 바닥 자체가 흙길 그림인 곳은 빈 목록.
- 자연 지형 층 `terrain`(2026-12-19 맵 전면 개편 — scripts/rules/map_terrain.gd): 실수 높이 밭 = base + 잡음 기복(noise amp·scale) + 요소(peak 봉우리·ridge 능선(마루가 오르내림)·plateau 고원(올리기만, soft 작을수록 절벽)·
  flat 터 닦기(올리고 내림, 침식 안 받음 — 마을·밭·건물 터)·valley 골짜기(시작 → 끝 높이로 내려감)·basin 분지), 요소 좌표는 warp칸만큼 잡음으로 흔듦 → 열 침식(erode passes·talus) → 반올림해 0~16.
  paint {ground·steep(아래로 2단계↑ 꺼지는 칸)·scree(2단계↑ 높은 이웃이 있는 발치)·high{above}·low{below}}로 경사·높이별 재질, climb 오르기 지점. 길(path grade)·강(river)은 이 층 뒤에 두면 깎고 메운다.
  시험 tests/test_map_terrain.gd.
- 다층 칸(2026-12-19 맵 전면 개편 C — scripts/rules/floor_links.gd, 결정 기록 rules/changes/3_combat.md·MAP_PIPELINE 5절): 맵 최상위 `world_rect` [x, y, w, h](바깥 본 지역),
  `floors` [{id, rect, kind cave|cellar|interior|upper, name, dark}](같은 격자 안 떼어 둔 칸 구역 — 벽·바위로 둘러 시야·거리·길찾기가 저절로 끊김), `links` [{a, b, kind stairs|ladder|cave|hatch, levels, cost, name, art_a, art_b}].
  MapLoader가 연결 양 끝에 막지 않는 물체 `stair` {to, kind, cost, name, end}를 놓는다(기본 그림 floor_links.DEFAULT_ART — a = 위·바깥: stairs_down·ladder.hatch·manhole.open, b = 아래·안: stairs_up·ladder.wall, 동굴 입구 바깥 끝은 그림 없음).
  wall 층 out(2026-12-20): 1·−1이면 진행 오른쪽·왼쪽에 한 줄 더(두께 2 — 닫힌 고리는 1 = 바깥, 돌기 방향으로 정함). 덧칸은 같은 칸 차례에 붙어 무너진 틈이 두 줄에 같이 나고, 꺾인 자리 바깥 모서리도 채운다. 문 자리(flags remove)는 바깥 줄 칸도 따로 지워야 한다.
  world_builder가 world["floors"]·world["world_rect"]를 담고, 맵 점검(map_check.flood)은 연결을 건너 닿는 칸을 넓힌다(연결 끝이 막혔거나 못 닿으면 경고). 도형 층 scatter는 연결 끝 칸을 비운다.
  쓰기: 탐험 _action_at kind "stair" → 옆 칸까지 걸어가 FloorLinks.use(묶인 파티원 함께), 턴제는 옆이면 미리보기 '… (이동 N칸)'. 시험 tests/test_floor_links.gd.
- 건물 도면(2026-12-22 — scripts/rules/house_plans.gd 머리말): 맵 `houses` [{id, at 왼위 벽 칸, base 바닥 높이, style, material, roof, storeys:[층], cellar}]. 층 = {rows, level 다음 층까지 높이, wall_h 그림 벽 높이(1층 4·위층 3.4 안팎, 3.2보다 낮으면 책장·벽난로가 벽 위로 나온다 — 여러 층 집은 level도 같이), name, heights, props [[id, 변형, x, y, "flip"?, "walk"?]], objects·examines·light_sources·spawns(도면 안 칸)}.
- 도면 집의 `zone`(2026-12-23): 위층·지하 구역 전체를 그 구역에 넣는다(1층은 맵 `zones`가 맡음) — 무단 침입 집이면 꼭 적는다. 한 단짜리 단(제단)은 `heights`로 +1, 옆으로 난 복층은 난간이 저절로 붙는다.
- 도면 층의 `zones: [{id, rect}]`(2026-12-23): 방 하나를 구역으로(전투·진입 대화). 글자 `B` = 책장(막고 시야도 끊음 — 그림은 props bookshelf_tall). 레버 연결에 `storey: k`를 주면 cell이 그 층 도면 안 칸. 지붕 `dome: [x, z, 반지름, 몸통 높이]`(building_dome.gd). 본보기 old_observatory.
- 멈춘 사람 `figures`(2026-12-23 — scripts/rules/figures.gd 칸 막기, scenes/battle/map_figures.gd 그림): 맵 또는 도면 층에 [{id, cell, look(art.doll 꼴), facing, size, pose [동작, 시각], amber(기본 참 — 모습의 색을 호박빛으로 당김), beam(하늘로 가는 빛줄기, look 없이도 됨), solid, when}]. 플래그가 바뀌면 Quests.apply_flags가 칸을, 화면이 그림을 다시 맞춘다. 인형은 한 번만 그린다(UPDATE_ONCE).
- 도면 층 `flags: [{rect, flags}]`(방 안 그림자 칸 등), 지붕 `type: "flat"`(성가퀴 옥상), 겉모양 `keep`(성탑), ruin_build gatehouse `"open": true`(열린 문). 스폰 `look`: 몬스터 인형 겉모습만 덮기(`scale` = 아이 키).
- 맵 `art.moods [{when, exposure, sfx}]`: 조건이 맞으면 화면 밝기를 천천히 바꾸고 소리 한 번(닻을 끊은 뒤 하늘). 본보기 seventh_gate.
- 지붕 `belfry: [창 수, 창 높이]`(2026-12-24, building_belfry.gd): 꼭대기 층 앞벽에 아치 틈과 기운 종. 연결 `name_b` = b 끝에서 보일 이름. 다리·복도 앞면의 아치는 ruin_build recess·arch를 벽면보다 0.16칸 앞에(z = 벽 줄 + 0.16 — 더 붙이면 돌 면에 파묻혀 검은 조각만 보인다). 맵 가장자리로 나가는 길은 벽 대신 flags impassable로 막아야 트여 보인다. 본보기 olune_sanctum.
- 도면의 숨은 방(2026-12-23): 층에 `secrets`(칸은 rows에서 `#`)와 `hidden: [{"by": 문 칸, "rect": [x, y, 너비, 높이]}]` — 찾기 전에는 벽 높이 판으로 덮고 소품을 감춘다. 북쪽이 벽인 칸의 그림·선반·옷걸이(WALL_HUNG)는 벽면에 걸린다.
  글자: `#` 벽 · `.` 바닥 · `d` 방문 · `1` 복층으로 오르는 디딤 · `2` 복층(+2) · `U` 위층 계단 ↔ 다음 층의 `N`. 계단이 복층에 있으면 `"heights": {"U": 2}`. 모든 층은 같은 크기.
  집 터에 있던 art.props·칸 flags는 도면이 대신하고(원본 데이터는 남아 있음) 물체·인물·조사는 그대로 둔다 — 벽·가구와 겹치지 않는지 확인. 가구는 칸막이 바로 북쪽 칸에 두면 가려진다.
  점검: tests/test_house_plans.gd가 도면 있는 모든 맵의 방 도달·줄 길이를 자동으로 본다.

- 스테이지 개별화 도구(2026-12-24 — tools/maps/): 맵 JSON을 직접 고치고, 다시 돌려도 결과가 같다. 공용 `base.py`(물체·조사·컷신 짧은 꼴, `zones_of` 집 위층·지하 자리 계산, `cave` 본 지역 밖에 굴 한 채). 맵별 파일은 MAP_PIPELINE 3절 표.
  연결은 a = 위(내려가는 뚜껑), b = 아래(올라가는 사다리). `bar` {flag, end: 막힌 쪽, text} = 반대쪽에서만 푸는 빗장. 그림은 `art_a`·`art_b`.
  층이 갈라진 땅을 깊이 파려면 fill부터 높이를 통째로 올린다(언덕길 +2 — 가장 낮은 높이가 0이라서).

- **깎기 틀 crag.py(2026-12-27)**: `s=Sculpt(d)` → `keep`(싸움터·건물 — 옛 높이 그대로)·`keep_way`(옛 길) → `raise_`(산, `bare=True`면 소품도 걷음)·`lower`·`fissure`(허공 틈, `necks` = 건널 땅)·`way`(높이가 적힌 길)·`bridge`(돌다리) → `d['layers'].append(s.layer(이름))` → `report(옛, 새, 시작 칸)`이 새로 막힌 지점·구역 높이 달라짐을 적는다.
  산 가장자리는 굽이치게 점을 여럿 준다(네 점이면 자로 그은 벽이 된다). 떨어질 수 있는 낙차는 8단까지(test_high_pass가 다섯 맵을 잰다). 맵 이음 칸 양쪽 높이도 거기서 잰다.
- **낭떠러지와 자연 지형 길(2026-12-27 — 본보기 tools/maps/ember_pass.py)**: 파이썬이 여러모꼴·굽은 줄·잡음으로 칸을 정해 `mask` 층 하나로 굽는다(줄마다 글자, 높이·바닥이 범례).
  허공 = 바닥 `"void"` + `impassable`. 돌다리 = 허공 칸에 높이만 준 칸(바닥 `"void"`, 막힘 없음) + `art.ruin_build` `rock_arch`. 다리 밑이 걷는 땅이면 `art.ruin_under`에 밑 높이를 적고, 밑으로 지나가는 길은 `links`(kind cave)로 잇는다 — 한 칸에 높이가 하나뿐이라서.
  path `"ease": n` = 길 높이를 앞뒤 n칸 평균으로 고른다(비탈 경계 위의 길이 바둑판처럼 들쭉날쭉하던 것).
  층 `"salt": n` = 흔들림·흩기 씨앗(안 적으면 층 차례). 옛 맵에 층을 끼울 때 옛 층마다 제 차례를 적어 두면 바위턱·나무 자리가 그대로다.
  싸움터를 지나는 길에는 `ease`를 쓰지 않는다(바닥이 한 단 낮아져 턱 위의 적이 2단 위가 되면 명중 +2를 받는다).
  못 오르는 산봉우리 = `wall` 칸(재질 earth — stone·wood는 쌓은 돌로 그려진다).
  맵을 고쳐 땅이 없어지면 옛 저장의 일행은 가까운 땅에 선다(save_extras.standable).

- **맵 점검이 여는 문(2026-12-26)**: 깃발·열쇠에 더해 지레 `links`의 `door`가 여는 잠긴 문도 '이야기로 열리는 문'으로 보고 안쪽을 잰다(map_check.gd `_open_story_doors`).
- 집 층의 옷(2026-12-28): `houses[].style`(cottage·manor·abbey·keep·shed…)과 층의 `surfaces`(벽·바닥 재질)·`style`로 같은 집도 다르게. `roof: none`·`deck: none`이면 지붕·난간 없이(수레·짐칸). 지붕 `cross`는 집 안쪽 칸에만 둔다(밖이면 지붕만 뜬다).
- 바닥 `cave_roof` = 지하의 빈 곳(검은 굴 지붕). 이 칸에는 자동 장식을 두지 않는다. 지하만 있는 맵은 `art.surround: false`.
- `art.void {hi, mid, lo, drift, sun}` + 바닥 `void` = 허공. 둘레는 `round_walls`의 타원과 같은 모양의 mask로 자르면 가장자리가 둥글다(memory_arena).
