# 화면 그리기 — 3D 시점·지형·도트 화면·빛·물·둘레

> 구현 메모(코드 위치·셰이더·캡처 옵션). 2026-12-07 CLAUDE.md에서 옮김 — 이 갈래를 고칠 때 읽고, 바꾸면 여기를 고친다.
> 결정 이유는 결정 기록(규칙 docs/rules/changes.md · 아트 docs/art/ART_DIRECTION.md 4절 · 맵 docs/maps/MAP_PIPELINE.md 5절)에.

- 시점: 3/4 탑뷰, 표현 계층은 3D(scenes/battle/view3d.gd — 1칸 = 1유닛, 높이 1단계 = 1유닛, 직교 카메라가 남쪽 위 51.3°에서 내려다봄, 회전 없음).
  확대 1에서 가로 1칸 = 64px, 높이 1단계 = 40px, 바닥 세로 1칸 ≈ 50px. 벽 2.8유닛(방 남쪽 벽은 0.5로 잘라 냄). 칸 고르기는 카메라 광선(view3d.pick).
- map_view 파일 구성(2026-12-12 나눔): scenes/battle/map_view.gd(class_name MapView3D — build·refresh·ground_at·빛 단계·상태 변수)이 모듈을 하나씩 갖는다 — RefCounted, 상태는 `mv.<변수>`.
  chunk_b = map_chunks.gd(지형 덩어리 그물·칸 데이터 텍스처) · decor_b = map_decor.gd(소품·그림자 얼룩·절벽 장식·사다리·흩뿌림·장식 묶기) · surround_b = map_surround.gd(둘레·숲 지붕·폐허) ·
  light_b = map_light.gd(빛 번짐·그림자 굽기·어둠 텍스처·모서리 어둠) · surf_b = map_surfaces.gd(표면·구름·물 판·물 반사) · bridge_b = map_bridges.gd(다리) · mesh_builder.gd(그물 모으기).
  다른 파일이 부르는 함수(build·refresh·ground_at·chunk_mesh·_light_color·_grade_strength·_build_lighting·_ci 등)와 정적 함수는 map_view에 둔다. 고친 뒤 perf_map 해시(natural·lighting)·노드 수로 전후 비교.
  바닥·벽·절벽은 그물(map_view.gd, terrain.gdshader — 파티원 앞 벽은 체크무늬로 비침(가린 부분은 실루엣 xray.gdshader — 깊이 시험 뒤집기, 고른 캐릭터 금빛·나머지 청록), floor.gdshader — 종류가 다른 바닥 경계를 흔들어 맞물리고 변형 a·b를 얼룩으로 섞음, overlay.gdshader — 물·얼음·진흙 가장자리를 웅덩이처럼), 캐릭터·소품은 세운 판(Sprite3D, 세로 1.6배 — scenes/kit/kit3d.gd), 바닥 무늬는 눕힌 판.
  자연 지형(맵 `art.terrain: "natural"`, terrain_natural.gd): 맵 전체를 칸당 5×5 점의 한 그물로 — 높이 차 1단계 이웃은 부드러운 비탈, 2단계 이상은
  외곽선을 잡음으로 흔들고 그물을 다듬어 둥글고 울퉁불퉁한 가파른 바위 경사(floor.gdshader가 기울기로 바위 그림 `art.cliff_rock` = wall_cave 등을 섞음),
  절벽 위·아래 풀·바위 자동 장식(`art.cliff_decor`), 오르기 지점 절벽 면에 사다리(`art.climb_art`). 비탈은 이어진 칸 높이를 넓게 평균해 곧고 완만하게 그리고,
  캐릭터·소품·하이라이트는 그려진 바닥(map_view.ground_at)에 선다. 규칙 높이는 칸 정수 그대로. 그림자는 서남서 높은 햇빛 하나로(드리운 그림자·면 음영 — terrain_natural.SUN (-0.6, 0.72, 0.3), 2026-12-19 북서에서 바꿈. 지형 그늘·벽 그림자(map_light)·소품 드리운 그림자(kit3d.set_cast_transform)·장식 모두 이 상수를 읽음 — 바꾸면 tools/bake_terrain.gd로 다시 굽기, 소스가 바뀌면 옛 .bin을 먼저 지움).
  유적 지형(맵 `art.terrain: "ruin"`, 2026-12-19 — scenes/battle/terrain_ruin.gd, 유적 실험실 견본 6): 규칙 높이는 블록 지형 그대로(ground_at = 칸 높이, 계단만 비탈), 그림은
  윗면 칸을 3×3으로 나누고 경계점은 경계선(scenes/battle/ruin_contour.gd, 2026-12-22)이 옮긴다: 높이·재질이 갈리는 칸 변의 점을 맵 전체에서 이어 10번 펴고(PASSES) 넓게 줄어든 만큼 7번 거른 값으로 되돌림(BACK) + 2~3칸 물결 0.09, 최대 0.42칸. 쌓은 돌 절벽·계단·맵 가장자리는 고정. 한 번 재고 굳힘(amber 0.4초), 안쪽 점은 칸 둘레에서 이어 받아 틈·겹침 없음. 바위 면 법선도 선을 따라 고르게(꼭짓점마다), 높은 이웃 밑 그늘(정점 색), 다른 재질 이웃 쪽 가장자리는 덩이 모양으로 잘라 섞음(edge_blend — 2026-12-20: 겹 순서 LAYER_RANK가 높은 재질만 사라지고 낮은 이웃은 그대로, 밑깔개 = 맞닿은 이웃 재질(under_key — 늘 풀이던 때는 흙·판석 경계에 초록 띠), 밑깔개는 제 높이·사라지는 겹 +0.004, 잘라 내는 모양 = 1도트 격자 값 잡음 5·2도트(옛 3도트 네모 덩이는 계단처럼 각짐)).
  절벽 종류 `art.ruin_cliff`(줄마다 n·m) — 없으면 박석·판석 윗면이면 쌓은 돌(m), 나머지 쪼개진 바위 기둥(n — 윗면 가장자리 꺾은선을 따라 판 2~3개, 앞뒤 들쭉·깎은 윗 모서리·중간 턱 이끼·풀 턱·담쟁이).
  계단 `art.ruin_stairs` [[x, y, "<"|">"|"^"|"v"(오르는 쪽)]] — 칸 높이 = 높은 쪽, 낮은 이웃까지 돌계단(규칙은 flags climb). 벽 칸은 쌓은 돌 기둥, 맵 밖은 OUT_DROP 4 낮은 낭떠러지, 북쪽 보는 면은 안 그림.
  재질 = 키트 바닥 id → 유적 재질(FLOOR_KEYS, `art.ruin_floor`가 덮어씀), 그림 assets/ruin_tex(make_ruin_textures.py --out). 덩어리마다 재질 키별 그물 "rt_<키>"(map_chunks._build_ruin_chunk), 재질 셰이더 ruin_terrain.gdshader:
  빛 없음, 세계 좌표 삼면 투영(1유닛 = 32도트), 해 음영 = 면 법선·SUN(sun_k 0.45·wrap 0.3·3단·최저 0.6·남쪽 채움 0.12·윗면 top_gain 1.08), 뒷면이 보이면 법선 뒤집기(모서리 깎기로 꺾인 기둥이 검은 판으로 보이던 것), 어둠 dark_tex·층 자르기·거울 버림·캐릭터 비침은 terrain.gdshader와 같다.
  땅이 드리우는 칸 그늘은 끔(map_light — 칸 높이로 재면 칸 모양 계단, 자연 지형처럼 벽만). 물 색 맵 `art.water` {col, deep, k, lift}(overlay water_col·water_deep·water_k — 반사 뒤 물 색으로 덮고, 빛 판 깊이 어둠을 낮은 물만큼 lift로 되돌림). 시범 맵 sunken_ruin(tools/style_lab/ruin/gen_game_map.py가 만든다). tests/test_terrain_ruin.gd.
  유적 소품(3단계, 2026-12-19 — scenes/battle/ruin_props.gd, 그물 조각 공용 scenes/battle/ruin_mesh.gd): 맵 `art.ruin_build` [{kind, …}] 목록을 map_view가 다리 짓기 뒤 쌓는다 — 재질 키별 그물 "ruin_<키>"(재질은 지형과 같은 rt_<키>). 성벽 조각(2026-12-22): turret·merlons·gatehouse(z = 성벽 앞면, 막는 칸은 앞 한 줄) — 세운 그림 판(키트 city_gate)은 3D 담과 각도가 달라 붙이지 않는다. `art.clean_walls` [[x0, y0, x1, y1]] 칸의 벽에는 자동 잔해·덩굴 없음.
  종류 column·arch·recess·statue·rubble·frieze·bridge·altar·stepping·stele·tower·fallen·wall_low·tree·bush·fern·flora·falls(_p_<kind>, y가 없으면 그림 땅 높이 top_h). 나무·덤불(tree·bush)은 그물이 아니라 키트 그림으로(kit_trees → map_decor, 붉은 잎 = tree_russet, 2026-12-22), 고사리는 카메라 보는 판(CAM_UP), 재질 셰이더 uniform gain 1.25(어두운 잎 밝힘), 판 재질(CARD_KEYS — uv_mode 1).
  다리는 갑판 높이를 칸에 남김(땅이 갑판 이상인 칸 → mv._bridge_h, `water` 목록 칸 → _bridge_vis "water" — 캐릭터는 판 위, 밑은 물). 폭포는 불투명 판(water_fall.gdshader — 굵기·빠르기가 다른 물줄기)과 밑의 물보라(ruin_falls.gdshader mist). 하늘로 오르는 물(upfall)은 ruin_falls의 grey.
  그림 높이와 규칙 높이가 다른 칸은 `art.ruin_under` {"x,y": [높이, 재질 키]}(다리 밑 물 등 — top_h·top_key), 물 판 높이·정보 텍스처 높이는 map_view.vis_height(c). 규칙 쪽 막힘(기둥·석상·나무 impassable)과 빛(light_sources)은 맵 데이터가 따로 가진다.
  기존 맵 옮기기(4단계, 2026-12-19): tools/style_lab/ruin/dress_maps.py가 맵 JSON에 art.terrain ruin·art.water·art.ruin_build·막는 칸(art.ruin_block + flags impassable)을 쓴다 — 자리 점검은 tools/map_cells.gd 칸 글자(벽·막힘·물·오르기·물체·소품·생물 자리·맵 데이터가 쓰는 칸이면 멈춤). 잿개울 밖 맵은 대충 준 자리에서 가장 가까운 빈 평지 칸으로 붙인다(Snap — 둘레 1칸이 같은 높이, 길(=) 위는 안 됨, 다시 돌려도 같은 자리).
  옮긴 맵(2026-12-19): ashbrook_vale·ember_road·vartan_march·amber_fields·house_of_evening·camp·hill_path. 자연 지형으로 남은 것은 시험 맵 forest_ford·terrain_presets_demo(자연 지형 테스트·굽기 테스트가 씀).
  키트 소품(어두운 돌)과 섞인 맵은 `art.ruin_prop_gain`(ashbrook 0.72)으로 소품 재질만 복제해 어둡게(mv._mats "rt_p_<키>" — 어둠·비침이 같이 찾음). 바닥 재질 그림은 256도트 = 8칸(재질 tex_units = 그림 폭/32 — 2칸마다 되풀이가 넓은 맵에서 칸 격자로 읽혔다), 바닥·벽 재질 9종(flag·cobble·grass·grass_dry·moss·dirt·rock_top·rock·masonry)은 tools/art/make_env_textures.py가 화면 도트 공간에서 그린다(2026-12-20 그래픽 재정립 B — 규칙 ART_DIRECTION 2절 11: 넓은 덩이 2~3단계·돌 명도 둘·틈 한 단계·풀 둔덕과 날 군집; 돌 질감 올림 — stone_surface가 돌마다 빛·그늘 테·얼룩·닳음·구멍, 판석·쌓은 돌 팔레트 9색(0 틈·1 메운 틈·2~6 명도 계단·7·8 이끼)). 나머지 재질(잎·담쟁이·껍질·새긴 돌 등)은 make_ruin_textures.py.
  실선 걷기(2026-12-20): 다리 홍예 채움·바닥 판석은 틈 없이(ruin_props _p_bridge — 틈으로 물·배경이 곧은 실선), 난간은 틈 없이(틈으로 세로 실선), 홍예 돌·쌓은 돌 틈 1도트 안, 쌓은 돌 뒤판(줄눈) 0.56(옛 0.3 = 검은 실선 — terrain_ruin._masonry). 칸에 맞추지 않는 눕힌 바닥 무늬(Kit3D.FREE_DECALS)는 세로 1/sin P(줄 빠짐 없음), 깔개·가죽·장치 판은 그대로. ruin 마감 대비 1.04·채도 1.0(옛 1.08·1.08 — 재질이 명암을 맡음, 전체 채도 올림은 재질 사이 채도 차를 키웠다).
  입체·원근·이음(2026-12-20, 윗면 경계는 아래 "바닥 경계 · 벽 입체"가 대신함): 쌓은 돌·바위 판은 세계 위치로 나눈 돌 경계(terrain_ruin.wall_courses — 0.5 세계 격자 줄, course_blocks — 칸 경계가 아니라 세계 위치 해시로 끊고 진짜 끊는 곳에만 0.016 틈 → 칸마다 세로 실선 없음), 벽돌은 줄눈 없는 다듬은 돌 재질 ashlar, 바위 판은 끊는 끝에만 세로 모따기. 바위 재질 rock = 해 방향 볼록 바위 덩이(덩이·면 조각별 빛 4단계, 덩이 위·왼 밝은 테, 비 얼룩 세로 줄, 틈 아래 이끼).
  ruin_terrain 셰이더 sun_k 0.78·fill_k 0·shade_min 0.5(옛 0.45·0.12·0.6 — 앞면이 윗면의 0.97로 평평했다 → 0.75). 윗면 경계 사라짐은 네 변 + 대각 네 모서리 fade(TerrainRuin.fade_alpha — 꼭짓점 거리 0·0.5·1, 옛 1/3칸 계단). 풀 끝 늘어짐은 세계 위치 해시 6점 + 밑 그늘 막(rt_shade — map_view CHUNK_MATS shade_veil, 셰이더 아닌 재질이라 rt_ 이름 피함).
  절벽 바위 면 다시(2026-12-20 2차 — 판 상자 + 면 조각 재질이 '대각선 긋고 색만 바꾼 땅따먹기', 같은 날 렉 줄이기 4차에서 그물 → 셰이더): terrain_ruin._rock은 면을 평평한 사각형(_wall_quad)으로만, UV.x = 단 높이 번호(2026-12-22 — 전엔 면 위치 해시라 비스듬한 절벽에서 칸 폭으로 끊김).
  바위 덩이 밭은 ruin_terrain.gdshader rock_relief가 화소마다(uniform relief — make_mat이 rock만 켬): 평면마다 0.62 × 0.5 격자에 덩이 하나(fract 해시 hq로 가운데·반지름·높이), 이웃 덩이 둔덕 h(1 − r⁴)의 최댓값과 기울기 → 법선을 기울여 해 음영 3단이 덩이 모양을 따르고,
  두 덩이가 만나는 골은 relief_ao 0.7 + 0.3 × 높이로 어둡게(금). 세계 위치로 세므로 같은 평면 옆 칸과 이음 없음. 재질 rock은 돌 결만(둥근 홈·혹·짧은 실금·지의류 — 큰 명암은 셰이더).
  그물 덩이(옛 boulder_table·_grid_sm)는 삼각형 22만·짓기 +3초라 뺐다(perf.md 4차).
  계단(_stair): 0.5단마다 디딤판(쌓은 돌 block_top·바위 rock_top, 앞 모서리 빛 테·안쪽 끝 그늘 띠) + 챌판(옆 재질 0.16 어둡게 — 셰이더 해 그늘에 겹치므로) + 제 단 구간만 옆면(옛 단 상자 전부 뒤까지 → 옆면 겹쳐 깜박임). 다리(ruin_props): 홍예 채움은 타원 곡선 따라 한 판(_span_fill 1유닛 16조각)·홍예 고리(_arch_ring), 기둥 물살 테(_pier_foam — 물 높이는 다리 줄 위아래 물 칸에서), 갑판 밑 물 그늘 막(_bridge_shade), 담쟁이는 가까운 기둥 위 홍예 곡선 위까지 + 뒤 그림자 판. 소품마다 발밑 부드러운 접지 그늘(_contact — CONTACT 표).
  도트 맞춤 표본(2026-12-20): 키트 판 셰이더(prop·glow_prop)는 화면 도트(전역 dot_px = pixel_view가 넣는 버퍼 화소/도트) 가운데에서 한 번만 그림을 읽는다(kit_tone.gdshaderinc dot_uv — UV 미분으로 옮김). 눕힌 판(바닥 그림 32줄 → 25도트)의 반 도트가 없어짐(깔개 세로 홀수 띠 24 → 0%).
  키트 소품 색 맞춤(2026-12-20): 서 있는 키트 판은 표준 재질 대신 판 셰이더(Kit3D._add_stand — prop.gdshader, 외곽선 없는 판은 depth_draw_never 짝)를 쓰고, 셰이더가 전역 값 `kit_tone`(scenes/kit/kit_tone.gdshaderinc — 밝기·감마·채도, project.godot [shader_globals])으로 색을 맞춘다.
  값은 screen_look 묶음 `kit_tone`(ruin (1.0, 0.6, 1.05) — 어두운 쪽만 들어 올림, dusk 없음 = 그대로)을 pixel_view가 넣는다. 묶음 그리기(_batch_info)는 재질 meta stand_kind로 같은 판 셰이더에 묶는다. 빛 내는 물건(glow_prop)도 같은 색 맞춤.
  선 빼기(2026-12-20): ruin 화면은 외곽선 끔. 눕힌 판(바닥 그림·드리운 그림자)은 판 셰이더 vertex에서 보는 방향으로 0.45 밀어(flat_push.gdshaderinc — 직교라 화면 자리 그대로) 흔든 유적 땅에 묻히지 않는다. 묶음 셰이더는 `// BATCH_EXPAND` 자리에 조각 표 펼침을 넣는다.
  반복 줄이기: 유적 지형 맵 흩뿌림 배율 기본 0.4(map_decor RUIN_SCATTER — art.scatter_density가 덮어씀), 지형 셰이더 macro_tint는 끔(macro_k 0 — 2026-12-20 그래픽 재정립 C: 재질 큰 덩이가 맡는다, 밝기 곱 겹 줄이기).
  디테일 위계(D): 유적 맵 넓은 걷는 바닥 가운데는 흩뿌림·도형 층 잔풀(map_shapes가 막지 않는 scatter 소품에 "scatter": true, GROUND_DETAIL 목록)을 RUIN_OPEN_K 0.2배 — 벽·높이 차 2칸·막힘·다른 바닥 1칸 안(map_decor._near_feature)은 그대로. 맵 밖 둘레 나무·바위는 Kit3D.flatten(prop.gdshader flat_k 0.6 — 안개 색 haze 쪽으로 명암 폭 줄임, map_surround SURROUND_FLAT).
  도트 격자 투영(2026-12-20 그래픽 재정립 A): 유적 재질은 세계 xz·xy 대신 (x, SCR_V·세계) — SCR_V = 화면 아래 단위 벡터 (0, −cos P, sin P) = (0, −0.625, 0.780625).
  바닥은 1유닛에 24.98줄, 벽은 20줄 = 재질 1도트가 화면 1도트(카메라가 도트 격자에 맞춰 움직임). 전엔 바닥 32도트가 25줄·벽 32도트가 20줄로 줄어 줄이 빠지고 겹쳤다(같은 1도트가 1~3화소).
  edge_blend·macro_tint 덩이도 화면 도트로. 빛 판(pixel_light)은 dot_blk(= 버퍼 화소/그림 도트, pixel_view.sync)마다 도트 첫 화소 깊이로 잼(사물 가장자리처럼 깊이가 크게 다르면 제 화소) —
  몬스터 촘촘한 도트 때문에 버퍼가 도트의 절반이라 빛·그림자가 도트보다 잘게 얼룩지던 것. 눕힌 키트 판(바닥 그림)은 아직 32 → 25줄(남은 일).
  바위 벽(2026-12-20): art.ruin_walls "rock"이면 벽 칸 높이 = 둘레 바닥 + 1.5 + 0.8·min(d−1,3) + 칸 흔들기 0~0.7(d = 열린 칸까지 4방 BFS 거리, 8방 이웃으로 씨앗), 맨 아래 줄은 낮게. 윗면 d≥2 이끼(moss)·아니면 rock_top, 절벽 종류 n(흔들림 받음). terrain_ruin.rock_h — map_surround._vis_top도 같이 씀.
    칸 흔들기는 3칸 크기 값 잡음(_smooth3)을 0.35 단으로 끊음 — 이웃 칸끼리 같은 턱(옛 칸마다 해시는 윗면이 칸 조각 모자이크).
  art.ruin_walls_built(재질 목록): 그 재질 벽은 바위 대신 쌓은 돌(terrain_ruin.is_rock — 거리 BFS도 바위 칸끼리만). 유적 소품 pier(버팀벽 {x,z,h,rot,broken}), tower s(가로 크기).
  물 색 맵은 물·깊은 물이 맞닿은 곳을 물가로 치지 않는다(overlay — 둘째로 센 표면도 물이면 margin을 넓힘; 강 가운데 밝은 테 줄).
  짓기 시간: 1/S 격자점 흔들기 기억(덩어리마다)·칸 미리 계산(_prep — 높이·재질 번호·표시 배열)·둘레 칸이 높이·재질 같으면 흔들지 않음(평지 3×3 칸 = 네모 하나 _uniform9 — 네 꼭짓점 모두 흔들지 않을 때만: 두 대각 꼭짓점만 보면 계단꼴 절벽 곁에서 틈이 나 배경이 비쳤다, 2026-12-20)·더 높은 이웃 없으면 _ao 건너뜀 — ashbrook 244×140 지형 18.8 → 9.2초(헤드리스), 화면 만들기 14.1초 = 자연 지형 미리 굽기와 같음.
  지형 프리셋 도장: 맵 `stamps`(`data/content/terrain_presets.json`, scripts/rules/map_stamps.gd — 높이·재질·오르기 지점·빛·바닥·소품을 한꺼번에, 돌리기·뒤집기·base). 모음 맵 terrain_presets_demo, 시범 맵 hill_path.
  도트 화면(scenes/battle/pixel_view.gd): 1칸 = 32도트(그림 1도트 = 세계 1/32유닛 = 화면 2 × 확대 px). 확대는 단계로 끊는다(ZOOM_STEPS 0.5·1·1.5·2 — 그림 1도트 = 화면 정수 칸, 굵고 얇은 도트가 섞이지 않게).
  3D 세계를 그림 도트 절반 크기 화소의 SubViewport에 그려(몬스터만 촘촘한 도트용) 가장 가까운 점으로 확대, 도트 카메라는 그림 도트 격자에 맞추고 끝수만큼 그림을 밀어 떨림 없음,
  외곽선은 다시 기본 켬(2026-12-19 유적 화풍 — 화면 모습 LOOKS[look].outline, `--pixel_outline=0`이면 끔; 2026-12-14에는 전부 걷었었다).
  투명 단계에 그려지는 판(나무·소품)은 screen_tex에 아직 없어 검정으로 읽힌다 → `line_mul`이 못 읽은 자리는 그 자리 색을 line_dark(ink 0.62)만큼만 누른다(2026-12-24 — 그 전에는 늘 새까만 테).
  옛 외곽선(pixel_outline.gdshader — 2026-12-14 규칙, 같은 날 걷음): 그림 도트 묶음(ss 화소) 단위로 깊이를 이웃 도트와 비교해 정확히 1도트 — 이웃이 0.45유닛↑ 앞이면 이 도트(바깥 테)에 윤곽선,
  위쪽이 수평면 기울기(0.025/도트)·아래쪽이 세운 면 기울기(0.039/도트)인 볼록 모서리에 꺾임선(벽·턱 윗면 앞 — 인형 굴곡엔 안 생김). 선 색 = 화면 색(hint_screen_texture)에서 이쪽·저쪽 색을 섞어 둘 중 어두운 쪽 × line_dark 0.5(꺾임 0.68), 곱하기라 빛 판 뒤에도 빛이 이어짐.
  잔풀·꽃·돌멩이 Kit3D.NO_OUTLINE(반투명 패스), 빛을 내는 물건(불·초·등·수정) Kit3D.GLOWING(glow_prop.gdshader — 불꽃은 그대로, 돌·쇠 몸통은 어둡고 살짝 차갑게)은 깊이를 쓰지 않아 외곽선 없음.
  그림에는 테두리를 굽지 않는다: 키트 그림에 구운 검은 테두리는 변환 때 안쪽 색으로 메우고(pixelize_kit recolor_outline), 몬스터 변환본·인형도 바깥 어두운 테 없음 — 윤곽선은 화면 외곽선 하나).
  바닥·물·자연 지형 바위는 그림을 화면 줄에 맞춰 입힌다(바닥 세로 = z × sin, 바위 = 화면 방향 투영) — 그림 1줄 = 화면 1도트 줄. 키트 그림은 도트 변환본 assets/pixel_kit(tools/pixelize_kit.py — 조각마다 쿠와하라 → 반 크기 → 시트 팔레트 → 외톨이 점 지우기 → 2배 확대, 원본과 같은 크기라
  좌표 그대로, DungeonKit.art_dir로 바꿔 낌). 그림 원본을 고치면 변환을 다시 돌린다. 화면 단계 팔레트+Bayer 디더(pixel_post.gdshader, assets/pixel/palette.png)는 기본 꺼짐.
  원래 카메라는 광선 고르기·화면 투영용으로 남고 본 화면 3D 그리기만 끈다. UI는 원래 해상도. 끄기·조절 `--pixel=<1도트 px, 0 = 끔> --pixel_ss --pixel_art=0(원본 그림) --pixel_palette=1 --pixel_outline=0`.
  어우러짐(도트 화면): 바닥 경계는 덩어리 방식(floor.gdshader — 둘레 3×3 칸의 둥근 영향 + 바닥별 잡음 중 큰 바닥, 1도트 격자에 맞춰 딱 끊고 어두운 쪽 경계에 그늘).
  흩뿌림 장식(map_decor._build_scatter — 새 도트 그림 assets/pixel_decor, tools/make_decor.py가 바닥 색에서 뽑아 그림): 키트 바닥 id별 기본표 SCATTER,
  3칸 얼룩 밀도·덤불 무리, 다른 바닥과 맞닿은 풀 칸은 경계 쪽에 큰 덤불. 맵 `art.scatter`(false = 끔, {바닥 id: [개수, [[id, 무게]...]]})·`art.scatter_density`.
  물·얼음·진흙 표면도 덩어리 방식(overlay.gdshader — 둥근 웅덩이, 물가 밝은 젖은 테·안쪽 깊이 띠).
  다른 표면(2026-11-28, map_view.SURFACE_LOOK → overlay look): 기름·피·산·독·윤활유 = 같은 덩어리 웅덩이에 본색·짙은 가운데·밝은 젖은 테·고정 윤기 줄(산·독 거품, 기름·윤활유 옅은 무지갯빛),
  진흙 = 고인 물·마른 껍질 얼룩, 얼음 = 밝고 불투명한 청백 몸통(키트 그림 40%)·흰 서리 얼룩·흰 금·두꺼운 흰 서리 테 — 물처럼 깊이 어둡게·물결·젖은 테 없음, 반사는 35%만(옅은 윤기, 2026-12-19). 옛 칸마다 소품 도장 대신(도트 화면에서만).
  물 층 나누기(반사 표면 SURFACE_REFLECT — 물·깊은 물·전기 물·얼음, 진흙 없음): ① 물속(깊을수록 어둡고 진하게) ② 반사 — 거울 카메라(pixel_view, 물 높이 거울 아래에서
  올려다봄, 그림 도트 해상도, 곱하기 빛 판까지 입힘, 바닥·윗면은 아래서 안 보여 버림)를 거울 위치로 찾아 줄마다 1~2도트 가로로 흔들림(얼음·전기 물 — 보통 물은 물결 기울기로 비켜 읽는다, 아래 "물"), 빈 곳은 하늘 색(기본 빛 따라 낮 ↔ 밤 — 숲 맵은 둘레 숲이 비친 짙은 청록 잎 얼룩 sky_leafy),
  물가는 둑 그늘로 옅게, 밝게 비친 것(불)은 또렷하게 ③ 그림자 — 드리운 그림자·수관 그늘 아래는 하늘 반사가 줄어 어둡게 ④ 빛 웅덩이 안 물은 퍼지는 빛을 덜 받게 미리 어둡게 ⑤ 물가 젖은 테. 거울 높이 = 가장 많은 반사 칸 바닥 높이(map_view.reflect_h).
  서 있는 키트 판은 바닥 자국만큼 들려 있어(footprint_shift) 물가 소품(REFL_REACH 7칸)은 발을 내린 반사 짝을 거울 전용 층에(원본은 도트 카메라 전용 층).
  층: OUTLINE 19·REFL 18(거울 전용)·WATER 17·MAIN_ONLY 16. 반사 표면이 없는 맵은 거울을 그리지 않는다. `--pixel_reflect=0`이면 끔.
  맵 둘레(map_surround._build_surround, 규칙 밖 그림만): 검은 바탕 대신 갈 수 없지만 이어져 보이는 지형 — 맵 밖 16칸에 맵 바닥과 이어 섞이는 바닥(둘레 바닥 + 얼룩,
  floor.gdshader cell_origin), 경계 바로 바깥 2.6칸은 지형에 맞는 큰 나무·바위로 빽빽하게 막고(남쪽 = 화면 앞은 1칸 띄우고 낮은 바위·덤불), 그 너머는 드문 나무·바위·풀,
  먼 끝만 살짝 어둡게. 지형 SURROUND_BIOMES(_surround_biome): 풀 바닥 40%↑ forest, 어두운 맵 = cave(돌기둥·석순·현무암·수정, 너머 석순·버섯·뼈 — 판석·실내 바닥 40%↑면 dungeon),
  포장 길 40%↑ town(집 벽·울타리·가로수, 너머 통·상자·우물, 밀도 반), 판석·벽돌·실내 바닥 40%↑ dungeon(기둥·석상·잔해, 너머 쓰러진 기둥·뼈), 아니면 rocky.
  둘레 밝기는 맵 기본 빛을 따른다(_amb_k — 어둠은 맵 안보다 조금 밝게). 실내·동굴 블록 벽도 벽면 이끼·뿌리·밑동 잔해(폐허 장식 0.55배, 풀 없이 — 맵 art.wall_decor = false면 끔). 맵 `art.surround`(false = 끔, {biome, floor, patch, wall/low/far, width, density}).
  자연 지형이면 가장자리 벽 칸(경계)은 벽 대신 둘레로 덮는다(규칙상 막힘 그대로). 카메라가 보는 점은 맵 안으로 묶는다(battle_scene._apply_camera).
  폐허 벽(블록 지형 + 둘레 + 돌벽, 맵 `art.ruin`): 벽 높이는 하나(2026-12-14 — map_view.RUIN_H 1.0, map_surround._vis_top; 옛 칸마다 들쭉날쭉·무너진 홈 없앰), 낮은 벽(view3d.is_low_wall)은 가로로 이어진 벽 줄에만, 동서 벽 사이 문은 map_surround.door_fit(벽 높이 넘으면 Kit3D clip_up으로 위를 자르고, 1.25배 안이면 줄임) + 문 칸 위 인방 갓돌(door_gap_top — map_chunks가 얹음, 문을 나중에 놓으면 덩어리를 다시 지어야 보임), 윗면은 갓돌(2026-12-14 다시 그림 — map_surround._ruin_cap: 칸마다 두께 CAP_T 0.2 판석 한 장, 열린 쪽으로 CAP_OV 0.07 내밂, 윗면 assets/pixel_decor/wall_cap.png(tools/make_wall_cap.py — 4×2칸 반복 큰 판석, 돌·이끼 변형),
  남쪽이 보이면 앞 턱 띠 + 그 밑 벽면 그림자 띠 CAP_SHADOW, 밝기 CAP_SHADE [윗면, 턱, 그림자]),
  벽면 덩굴·이끼·뿌리, 밑동 잔해·풀, 윗면 풀(RUIN_DECOR).
  벽 세우는 방식(scenes/battle/wall_styles.gd — 맵 `art.wall_style` 또는 `--wall_style=<mix|a|tall>`, 기본 mix = 북쪽 끝까지 벽이고 앞이 바닥인 바깥 벽 칸은 tall(높이 TALL_H 9, 윗면 어둠,
  벽면은 map_chunks._tall_face가 위로 쌓으며 어둡게), 나머지는 a 갓돌 — map_surround.cell_style·_is_outer, 처음 쓸 때 한 번 계산. 옆 가장자리 벽 줄은 솟지 않음).
  맵 물체(map_surfaces — 문·통·상자·레버)는 칸마다 Kit3D.make, 물체 `art_up`(키트 도트)이면 그만큼 위에 그린다(매단 짐·샹들리에, 2026-12-19).
  물체 드리운 그림자(2026-11-28, Kit3D.make_cast_shadow·cast_shadow.gdshader): 서 있는 소품·캐릭터·몬스터 그림의 실루엣(알파 반↑)을 바닥에 눕혀 발을 축으로 남동쪽(해 반대)으로 그림 키 × CAST_LEN 1.1(해질녘 낮은 해, 2026-11-30) 늘인 푸른 보라 그늘 판
  (render_priority 2 — 바닥 위). 세기 Kit3D.cast_strength = 맵 빛 밝음 0.45·어스름 0.26·어둠 0(map_view), 나무는 수관 그늘이 있어 짧고(CAST_LEN_TREE 0.8) 옅게, 빛 내는 물건·잔풀·꽃·돌멩이는 없음.
  캐릭터는 그림(컷아웃 화면·방향 반전)을 따라 매 프레임 갱신(actor_view._update_cast).
  수관 그늘(map_surround._build_canopy): 나무(tree_*)마다 수관 크기 그늘을 칸당 4화소 그림으로 모아 바닥 셰이더(맵·둘레)에 — 그늘 두 단계, 잎 사이 빛 점이 바람에 흐름.
  맵 안 숲: 맵 안 나무 소품 칸은 통행 막힘(flags impassable — 그림과 규칙을 맞춘다. hill_path 나무 무리).
  빛과 그림자 층(pixel_light.gdshader — 도트 카메라 앞 판 두 장, 화면 깊이로 세계 위치를 되짚어 빛 지도 map_view._build_lighting을 찾음, 그림만·규칙 빛 단계 그대로):
  곱하기 판 = 빛 단계로 색 틀기(밝음 따뜻하게·어스름/어둠 차갑게) + 드리운 그림자(북서쪽 낮은 해 SUN_TAN 0.72, 벽 윗면·높은 땅이 남동쪽으로 최대 6칸, 푸른 보라 shade, 두 단계, 높이 바뀔 때만 계산) + 가장자리 살짝 어둡게,
  더하기 판 = 광원 빛 웅덩이(광원 이름으로 색 LIGHT_COLORS, 매끄럽게 사라짐 — 0.3칸 다섯 점 평균으로 칸 시야선 가장자리 부드럽게, 불은 일렁임, 광원 뺀 기본 빛이 밝은 곳일수록 약하게). `--pixel_light=0`이면 끔.
  빛 개편 1단계(2026-12-12 — 단계 끊기 없앰·면 방향 빛): 그림자·그늘 얼룩·효과 빛·빛 단계 색 틀기도 매끄럽게(빛 단계는 반 칸 둘레 평균).
  면 방향 빛 = 화면 깊이 이웃(덜 차이 나는 쪽, 모서리 화소는 위)으로 노멀을 되짚고, 광원(pixel_view._pick_lamps — LightField.lamps: 칸 가운데, 들고 다니면 땅 + 1.25·놓인 것 + 0.8, 카메라에서 가까운 16개)과 견줘
  바닥 대비 비율로: 곱하기 판은 등진 면을 어둡게(≤ 1), 더하기 판은 보는 면을 밝게(≤ 1.7). 광원 바로 곁(1.3 안)은 방향을 덜 탄다(횃불 든 사람).
  빛 2단계(2026-12-12): 맞닿은 그림자(pixel_light contact_ao — 바닥(노멀 y ≥ 0.9 — 세운 그림은 카메라를 봐 0.78)만, 0.22·0.55유닛 두 고리 16점, 30°↑·0.1유닛↑ 솟은 것만 — 완만한 굴곡은 칸 얼룩이 돼서 뺌, 푸른 보라 shade_ao, ao_k 0.55),
  반사광(바닥 아닌 면이 앞 0.7칸 바닥의 광원 빛을 흙빛 bounce_tint로, 광원을 바로 보는 면은 덜 — bounce_k 0.32), 은은한 번짐(pixel_post bloom — 도트 해상도 세 고리 24점, 밝기 0.86↑만),
  해질녘 팔레트 당김(pixel_post pull — dusk_palette.json 계단 색(강조 뺌)의 Oklab 거리 가중 평균 쪽으로 28%, 밝기는 지킴·불·효과는 그대로 — 딱 맞추지 않아 띠 없음). 끄기 `--light2=0`, 하나씩 `--ao=0 --bounce=0 --bloom=0 --pull=0`.
  칸 어둠(지형 셰이더 dark_tex·소품·인형 색) = scenes/battle/light_field.gd dark_of: 맵 기본 빛 어둠에서 시야선 닿는 광원 거리로 매끄럽게(밝음 반지름 끝 ≈ 0.36, 어스름 끝 → 기본), 규칙 빛 단계 테두리(밝음 ≤ 0.36·어스름 0.3~0.72·어둠 ≥ 0.7). 그림자 칸(shadow 플래그 — 2막 저녁 그림자)은 기본 어둠 0.3(SHADOW_DARK), 꺼진 광원(off)은 건너뜀. 빛 단계 캐시도 여기(map_view는 위임, 그림 어둠만 바뀐 칸 = _dark_changed).
  입체 물건(solid_props)은 `mover.gdshader` dark_tex로 같은 어둠을 받는다(`map_light._init_dark_tex` → `solid_props.set_dark`, 2027-01-02). 지형의 세운 면은 어둠을 FACE_LIFT(0.32)만큼 덜 받아 결이 남고, 걷힌 벽의 단면 색은 `map_buildings.cut_col`(어두운 맵은 두 단 밝게).
  불 그림자·결·발자리(2027-01-02, 기록 art/rework/log/L1_light.md):
  - 빛 지도를 다른 재질도 읽는다: 전역 셰이더 값 lamp_tex·glow·info·box·conf(`lamp_field.gd`가 채움), 읽는 함수는 `lamp_field.gdshaderinc`(cast_of 그림자 축, lamp_lit 곱할 색, lamp_toward 불 쪽).
  - 그림자(`cast_shadow.gdshader`): 발까지의 벡터를 **변환의 셋째 축 x·z**에 담는다. `instance uniform`은 쓰지 않는다(GL Compatibility 한도 4,096 — 넘으면 물건이 깨진다). 겹침은 스텐실로 한 겹.
  - 바닥 결(`ruin_terrain.gdshader` grain_k): 무늬 밝기 차를 불 쪽과 견줌, 다섯 단. 재질 세기 표는 `terrain_ruin.gd` GRAIN.
  - 일렁임: `LampField.flicker_of(id)` — 불꽃만 흔들리고 마법·달빛은 0.
  - 창 빛(`window_light.*`): 남쪽 벽 창(`building_styles`가 panes에 적음)마다 바닥에 더하기 판. 벽에 걸리면 버린다.
  - 발자리(`step_field.*`, 전역 step_tex 24칸): 풀 눕힘 step_lean(prop), 물결 step_ring(overlay). `pixel_view._mask_actors`에서 그리기 직전에 채운다.
  - 든 빛: 걷는 동안 칸을 넘으면 `LightField.bearer_moved` → map_view.refresh. 시야선은 `LightField.Sight`가 기억(칸 데이터가 바뀌면 버림).
  - 끄기 `--relief=0`·`--lamp_cast=0`.
  움직이는 키트 그림(2026-12-29): 불꽃·빛·물·연기만 장마다 다르고 몸체는 같다(tools/steady_frames.py). 몸체가 통째로 다르게 그려진 것은 DungeonKit.STILL이 첫 장만 쓴다 — 빛의 일렁임은 광원 flicker.
  바람(2026-12-22 약하게 되살림): prop.gdshader wind_dots + Kit3D.SWAY(그림 이름 → 세기, INSTANCE_CUSTOM z) — 판 윗부분만 도트 단위로. 끄기 `--wind=0`.
  구운 잎(나무·덤불, 2026-11-30 — 잎 샘플 C, 옛 셰이더 잎 덩어리는 수세미처럼 보여 걷어 냄): 도트 변환(tools/pixelize_kit.py leaf_c, LEAF_C)이
  수관 덩어리를 원본 밝기에서 그대로 읽어(가까운 흐림 + 먼 흐림 차 = 덩이 사이 골) 명암 5면으로 나누고, 면 경계·윤곽만 잎 모양으로, 면 안은 드문 잎 자국만(tools/leaf_paint.py, 2026-12-22 — 둥근 덩이를 새로 얹던 _paint_clumps는 원본 덩어리를 지워 뺌). 잎 색 = 원본 밝은 잎 색조의 5단 계단(leaf_paint.ramp)(어두운 쪽 차갑게·밝은 쪽 따뜻하게, 채도 낮은 눈은 틀지 않음), 열매·꽃은 그대로.

  그림체 방향(2026-11-26): 첨부 참고 화풍처럼 격자가 드러나지 않게 어우러진 깔끔한 도트. 새 그림 추가 허용.
  게임 전체 디렉션(2026-11-30, docs/art/ART_DIRECTION.md 1절 — 새 그림·맵은 먼저 본다): **해질녘 변경** — 늦은 오후~해질녘 빛, 빛은 호박빛·그늘은 푸른 보라(검정 아님),
  전체 채도 약 20% 낮춤, 팔레트 assets/pixel/dusk_palette.json(지형 채도·밝기 예산), 화면 위계(일행·적 → 상호작용·빛 → 지형 → 둘레), 구성 = 여백 + 액자(놀이 공간 트이게·숲은 가장자리).
  **화면 모습(2026-12-19 — scenes/battle/screen_look.gd)**: `--look=ruin`(기본)·`dusk`(옛 해질녘). 한 곳에서 외곽선 여부·해질녘 보정 세기·후처리(pixel_post: 팔레트 끌어당김 pull_palette·pull_k, 딱 맞추기 snap_k — 지금 0, 대비·채도·번짐)·
  빛 판(pixel_light: shade·shade_ao·bounce_tint·warm·dusk·vignette·깊이 어둠 elev_col·elev_pow)·외곽선 색(pixel_outline)을 정한다. pixel_view.setup이 _setup_light2 뒤에 apply_post/light/line.
  유적 모습: 해질녘 보정 0, 참고 그림 팔레트 assets/pixel/ruin_palette.json(88색, Oklab 가까운 색으로 0.42 끌어당김 — 팔레트 배열 96까지), 깊이 어둠은 낮은 곳일수록(빛 판 elev = 맵 art 높이 또는 블록 맵이면 map_light.elev_from_grid — 벽·가림 아닌 바닥의 최저·최고 높이).
  인형(doll.gdshader): 테두리 빛 rim 0.3·중립 색, 전체 밝기 bright 0.76 — 캐릭터가 장면보다 떠 보이지 않게.
  해질녘 보정(pixel_post.gdshader grade — 화면 후처리, 채도 0.78배·어두운 곳 푸른 보라·밝은 곳 호박빛, 채도 높고 밝은 불·효과는 지킴): 맵 `art.time`(기본 dusk 1, "day" 0, 숫자 = 세기) → map_view._grade_strength → lighting.grade → pixel_view, 비교 `--grade=0`.
  캡처: `--shot=<png> --frames=<n>`, 카메라 고정 `--cam=x,y --zoom=<배율>`. 맵 그림은 던전 에셋 키트로 그린다:
  맵 데이터 `art`(wall·wall_top·cliff·floors[범례 글자 → 키트 바닥]·props[키트 물건 at/id/v — 선택 flip·up·scale·dx·dy·alpha(반투명, 2026-12-19: map_decor._make_translucent — 반투명 패스·묶지 않음·Kit3D.tint가 meta alpha를 곱해 지킴, 0.75 미만은 그림자 없음)]). 키트 목록은 `docs/from_dungeon_and_stone/DUNGEON_KIT.md`·`asset_library/`.

- 아트 정리(2026-11-29, ART_DIRECTION 4절): 빛 층 그늘 얼룩(pixel_light patch_k — map_view._patch_strength: 바깥 맵 밝음 1·어스름 0.6·작은 맵 반·art.patches),
  꽃은 무리로(_build_scatter 꽃 얼룩), 인형 테두리 빛(doll.gdshader rim·rim_col), 접지 그림자 두 단, 갑옷 위 클래스 색 허리띠, 얼굴 초상 = scenes/ui/pixel_portrait.gd(ui_style.portrait_tex 작은 영역),
  키트 변환 BLADE_LIFT·TREE_LIFT(tools/pixelize_kit.py). tests/test_art_pass.gd.

- 높이 읽힘(2026-12-19 맵 전면 개편 — 자연 지형, terrain_natural.relief_params → floor.gdshader, 맵 art.relief {키: 값}로 덮어씀):
  ① 높이 색: 낮은 곳일수록 서늘하고 어둡게(도트 화면은 pixel_light 곱하기 판 `elev` = (가장 낮은 바닥, 가장 높은 바닥, 세기) — 소품·인형까지, 3D 화면은 바닥 셰이더 elev_k). 세기 = 바닥 높이 폭/10(0.3~1).
  ② 마루 턱: 정점 UV.y = 평평한 점 0.4유닛 안에 0.45↑ 꺼지는 이웃(terrain_natural._crest) → 밝고 따뜻한 테(crest_k). UV.x = 다듬은 가파름 — 바위 그림 무게가 법선만 보지 않게(울퉁불퉁한 면의 누운 조각마다 바닥 그림 얼룩이 생겼다).
  ③ 바위 면: 자연 절벽 도트 그림 `art.cliff_rock` = cliff_warm·cliff_gray·cliff_dark(assets/pixel_decor/cliff_rock.png — tools/make_cliff_rock.py, 지층 띠·절리·턱 빛), 옛 키트 벽면(cave·sandstone)은 벽돌 줄눈·얼룩이 그대로 보여 새 맵에는 쓰지 않는다.
  바위 음영은 rock_post 단계로 끊고(흐린 얼룩 대신 면), 남쪽(카메라 쪽)을 보는 면은 채움 빛 FILL_K(해를 등져 늘 검던 절벽 면), 바위 면에는 드리운 그림자·오목 그늘을 덜 겹친다. 층리 금 strata_k.
  절벽 마루에 선 소품은 그늘 판이 허공에 떠 바위 면에 얼룩이 되므로 드리운 그림자·발밑 그림자를 뺀다(map_decor._over_drop). 절벽 장식은 가파른 면 한가운데에 놓지 않는다.
  ④ 가림 걷어 내기(cut_r 1.6, cut_h 0.6): 파티 편 캐릭터보다 남쪽·발보다 0.6 넘게 높은 지형은 캐릭터 몸 둘레 화면 원에서 지운다(가장자리 4×4 베이어 디더). 화면에서 발보다 아래(캐릭터 앞 땅)는 지우지 않는다 — 그 뒤는 땅속이라 빈 구멍. 남은 가림은 실루엣(xray).

- 층 화면(2026-12-19 다층 칸 — floor_links.gd): 고른 캐릭터(캡처는 --cam 자리)가 층 안이면 카메라를 그 층 rect 안으로 묶고(battle_scene._apply_camera, 밖이면 world_rect),
  층 rect 밖은 그리지 않는다 — 전역 셰이더 값 `view_box`(project.godot [shader_globals], scenes/battle/view_clip.gdshaderinc)를 floor·terrain·overlay·prop·glow_prop·cast_shadow 셰이더가 읽어 조각을 버리고,
  남는 것(인형·효과)은 pixel_light의 view_box가 검게. 층 rect 남쪽 끝의 벽·바위(막힘)뿐인 줄은 잘라 낸다(battle_scene._cut_south — 남쪽 벽을 걷어 낸 단면).
  본 지역 밖(world_rect 밖, 층 rect 빼고)은 둘레 그림이 덮는다(map_surround — _veil·_play = world_rect). 연결을 쓰면 인형은 걷지 않고 그 자리로(actor_view.snap), 카메라도 바로 건너감.

## 건물·들·공기 (2026-12-22 그래픽 전면 개선)

모두 그림만 — 규칙 칸은 바꾸지 않는다.

- 건물(map_buildings.gd·building_styles.gd·building_roofs.gd): 맵 `art.buildings` [{rect, style, …}]를 지붕·창·문틀·굴뚝으로. 양식 6가지는 building_styles.
  파티가 안에 들면 그 지붕을 걷고, 닫혀 있을 때는 벽보다 큰 실내 소품을 감춘다. 지붕은 방 안 어둠이 아니라 바깥 빛을 받는다(pixel_light on_roof). 캡처 `--roofs=open|closed`.
  지붕 `"deck"`(building_shape.gd, 2026-12-24): 배의 널 갑판과 난간, 돛대 자리는 `masts`. 선체·뱃머리는 다각형 도면으로 그린다(본보기 tools/maps/starwreck.py).
- 여러 층 건물(building_floors.gd, 2026-12-22 — 도면 `houses`): 층마다 앞벽 묶음(front, up1…)과 roof를 따로 걷는다(1층 = 전부, 2층 = 지붕·위층만 — map_buildings.view). 복층 앞면·난간·디딤·계단·마루 두께도 여기. 
- 안쪽 벽(building_walls.gd, 2026-12-23): 칸막이·뒷벽·옆벽·앞벽 모두 같은 높이(wall_h), 문 위는 인방(문 구멍 2.7). 사람이 있는 방(과 그 방 문)을 가리는 벽은 한 면(갈림 사이 곧은 줄 — `_runs`)씩 점무늬로 사라진다(0.25초), 나가면 돌아온다. 바닥 자취 CUT_H 0.1. 앞벽도 가릴 때만(`front_low`). 마우스는 다른 방에 0.35초 머물면 그 방도 보여 준다. 바뀔 때 `inner` 묶음을 다시 쌓고 바뀐 면만 `ghosts` 그물로 비친다. 벽보다 높은 가구는 fit_scale. 캡처 `--room=x,y` = 그 칸에 누가 있는 것처럼.
  깜빡임 막기(2026-12-29): `hold_zones` — 걷기는 바로, 세우기는 방이 빈 지 `RISE_SEC`(1.6초) 뒤. `moves_of` — 비치던 정도에서 이어 간다. 안에 누가 있으면 마우스 칸은 보지 않는다. 비침·걷힘 점무늬는 `dot_anchor.gdshaderinc dot_cell`(세계에 붙음 — FRAGCOORD를 쓰면 카메라가 움직일 때 끓는다).
- 안쪽 벽면 꾸미기(building_inner.gd): 양식별 징두리·벽지·기둥·돌림·창·벽걸이·촛대. 벽 그물의 일부라 벽과 같이 사라진다. 키 큰 소품·물체 칸(busy) 앞에는 걸지 않는다. 도면에서 건 소품은 meta `hung`으로 같이 숨긴다.
- 동굴 구역(map_cave.gd, 2026-12-23): 맵 `art.caves [[x, y, w, h]...]`(먹선 맵만) → 바닥 재질 `cave`, 흩뿌림·들풀·벽 덩굴 끔, 벽 밑에 낮은 석순·버섯·뿌리(걷는 칸이라 낮은 것만), 네 쪽이 트인 벽 칸에 큰 석순. 어둠은 screen_look `dark_ease`(light_field.dark_of 끝에서 0.4 넘는 어둠을 덜어 냄 — 그림만).
- 사물의 위아래·앞뒤(prop_order.gd, 2026-12-23): `plan` = 뭉친 소품 비키기·상 위에 올리기(맵을 지을 때 한 번, 자연물·담은 제외), `sync` = 벽 뒤로 절반 넘게 가린 가구 감추기·사라진 벽의 문은 밑동만(벽·지붕이 바뀔 때만), `hang` = `art_up` 물체의 줄과 바닥 그늘. 크기는 assets/dungeon_kit/solid_rects.json(그림자 뺀 몸통) — 키트 그림을 바꾸면 `python3 tools/art/make_solid_rects.py`.
  겹침 정리(2026-12-29): `_settle` — plan 뒤에도 몸통이 42% 넘게 겹치면 흩뿌린 것은 뺀다(`DROP`), 직접 놓은 것은 더 멀리 비킨다. 점검 `tools/prop_overlap.gd`.
- 재질 그림(ink_tex·ruin_tex)은 **무손실**로 가져온다(compress/mode=0). `_id.png`는 돌마다의 값이라 손실이면 경계의 돌이 조각난다(시험 test_steady_props).
  벽이 걷힌 칸(숨은 문)이 있으면 그 집만 다시 쌓는다(walls_opened — map_view.refresh). 여러 층 집은 뒤쪽(가려지는 줄)에 파티가 있어도 지붕을 걷는다.
  위층 화면: pixel_view.set_backdrop — 배경 카메라(bvp, 층 1<<15)가 층 구역 − 집 자리만큼 옮겨 본 지역을 그리고, 빛 판이 층 구역(view_box) 밖에 back_k(0.72)로 깐다. 위층에 있을 때만 그린다. view_clip은 배경 카메라에서 자르지 않는다.
  계단 그림이 기댄 벽을 눌러도 계단 칸이 잡힌다(stair_at). 둘레 숲·해 그림자는 본 지역(world_rect)만 본다.
- 들(map_meadow.gd): 바닥 장식(scatter)의 풀·꽃·자갈을 clump·bloom·stones로 바꿔 무리(GROUPS)마다 심는다. 끄기 맵 `art.meadow: false`.
  넓은 풀·흙·바위 바닥의 큰 얼룩은 terrain_ruin._varied(좁은 길은 그대로), 끄기 `art.ground_vary: false`.
- 바위 봉우리(ruin_crags.gd): 바위로 그리는 벽(art.ruin_walls "rock") 칸 안에만 spire·slab·tor. 맵 `art.crags`(false 또는 밀도 배율). 32칸 덩어리로 나눠 화면 밖은 안 그림.
  같은 파일이 `ruin_build`의 waterwheel(멈춘 물레)도 만든다.
- 공기(map_air.gd): 맵 `art.air` — 안개 색·짙기, 티끌(dust·pollen·leaf·ash·amber·firefly), 불씨, 굴뚝 연기. `smokes` [[x, y, [r, g, b, 진하기], 굵기]…] = 맵이 정한 색 연기 기둥(숯가마 — 색이 단서일 때). 안개는 매끄럽게(단계로 끊으면 물 위에 경계선이 생긴다).
- 광원 색: map_view.LIGHT_COLORS(소품 이름 → 색).
- 이야기 흔적(map_stories.gd): 맵 `art.stories` [{scene, at, when}] — SCENES 묶음, when은 대화 requires와 같은 깃발 식(1초마다 확인).
  전투 흔적(핏자국·그을음·부러진 무기)은 한 칸 두 겹·모두 60개까지, 그 맵을 떠나면 사라진다(저장 안 함).
- 시험: tests/test_map_buildings.gd·test_map_stories.gd.
- 지붕 물매(building_roofs._slope): 재질 UV = 화면 세로 도트(SCR) — 처져도 1:1이라 기와 줄이 늘어나지 않는다. 물매는 TIER 1.5칸 단, 단 끝 lip 두께·그늘. 굴뚝 그림자 _drop.
  지붕 있는 집의 벽은 처마 높이(eave_y)까지만(_top_of).
- 윗면 테: ruin_mesh._coping(낮아지는 변마다 빛 테 + 안쪽 그늘 줄) — 쌓은 벽(terrain_ruin._wall_top)과 건물 자른 면이 같이 쓴다. 절벽 윗 모서리는 _rim.
- 동서 절벽(_wall_quad): 아래를 높이 × 0.24(0.3칸까지) 벌린다. 곧으면 옆면이 안 보여 땅이 어긋난 것처럼 보인다.
- 섞이는 바닥(_top_quads): 밑깔개·띄우기는 사라지는 1/3칸 조각에만 — 칸 전체를 띄우면 이웃과의 틈으로 가로 실금이 비친다.
- 지붕에는 그늘 얼룩(pixel_light patch)을 얹지 않고, 드리운 그림자 가장자리는 0.36~0.64로 좁다.

## 바닥 경계 · 벽 입체 (2026-12-24)

- 바닥 경계(terrain_blend.gd — 유적 지형 모두): 꼭짓점 알파 = 경계에서의 거리(`enc`, 제 칸 안 0~1칸, 이웃 칸 쪽 −1/3칸까지 넘침). `RANK`가 높은 재질이 낮은 재질 위에 얹히고, 낮은 칸은 넘쳐 온 재질을 한 겹 더 그린다(`_top_quads` part 3).
  - 풀 무리(`FAMILY` 풀·마른 풀·이끼)는 경계선도 겹도 없다. 맵 전체 `meadow` 그림(R 마른 풀·G 이끼·B 풀 무리)을 ruin_terrain `meadow_on`이 읽어 풀잎마다 재질을 고르고, 섞이는 자리는 평균색을 서로 당긴다.
  - 돌바닥(`STONES` cobble·flag·paver)은 `stone_cut`: `assets/ink_tex/<키>_id.png`(R 돌 난수, GB 돌 가운데까지 도트, A 이음 거리 — make_ink_textures `stone_ids`)로 돌 가운데를 구하고, 거리 그림 `mask`(칸당 4점)가 `stone_keep`보다 작으면 그 돌을 통째로 버린다. 돌 무늬를 고치면 번호 그림도 같이 구워야 한다(도구 전체 실행). 번호 그림은 무손실 가져오기(compress 0).
  - 흙·자갈·모래는 `tuft_edge`(풀잎 기둥 잡음), 바위 바닥은 덩이 잡음으로 끊는다.
- 돌바닥 턱 갓돌(`_curb`)은 북쪽 변에도. 맵 남쪽 끝 바위 벽 줄은 풀.
- 맵 둘레: 먹선 맵은 floor.gdshader `ink_on`이 맵 안과 같은 재질 두 장(바탕·얼룩)을 같은 화면 투영으로 깐다(map_surround `_ink_floor`).
- 드리운 그늘 변: pixel_light가 shadow_tex를 물결로 비켜 읽는다(줄어들기만 — 벽 윗면에 번지지 않게). 물결은 높이도 쓴다 — 서 있는 판(나무)은 z가 한 줄이라 안 그러면 세로 직선이 된다.
- 바깥벽(building_relief.gd): 옆면이 안 보이는 카메라라 ① 윗면 ② 왼쪽 밝은 모 ③ 오른쪽 어두운 모 ④ 벽 그림자로 깊이를 낸다. 앞으로 1칸 나온 것은 벽을 1.25칸 아래까지 가리므로 밑 그림자는 그만큼 길게(`cast_down`). 그림자는 벽 재질을 어둡게 한 판이라 앞벽이 걷힐 때 같이 사라진다(veil 쓰지 않음). 양식: `stone`(벽기둥·버팀벽·돌림띠)·`frame`(회벽)·`posts`(널집).
- 나무 앉히기(plant_ground.gd — map_decor가 둘레까지 놓은 뒤, 묶기 전에 한 번): ① `mask` 식물 판 자리 그림(칸당 8화소, 판 폭 × 한 줄 — 선 판은 z가 일정) → 외곽선 셰이더가 앞선 도트를 세계 x·z로 되짚어 식물이면 `plant_k` 0.74로만 누른다 ② `_foot` 밑동 앞 낮은 풀(풀 종류를 따름). `PLANTS`에 없는 키트 id는 보통 선.
- 나무 되풀이(2027-01-02): `plant_ground.unlike`가 10칸 안에서 가장 덜 선 그림 × 좌우를 고른다(바로 곁은 다른 그림). 고를 그림은 SWAP, kit.json에 없는 이름(autumn_b·snowy_b…)은 `dungeon_kit.add_more`가 먹선 화풍에서만 얹는 덤 시트 flora_more(tools/art/ink_more.py). 들꽃은 `map_meadow._fresh`가 화면(20×14칸) 단위로 같은 일을 한다.
- 수관 그늘(map_surround._build_canopy): 유적 지형 재질(rt_*)에도 넣는다. 그림 R = 세기, G = 나무가 선 땅 높이 × 8(그보다 0.9 넘게 높은 벽 윗면에는 지지 않음).
- 돌담(wall_relief.gd): 높이 1.4 이상 남쪽 면에 갓과 다섯 칸마다 버팀 기둥. 소품·`ruin_build` 조각 옆은 비운다.

## 멈춘 정원 (2026-12-24 — 호박 정원)

- 멈춘 꽃잎(still_petals.gd): 표면 `slow_time` 칸에 옅은 호박빛 + 공중에 멎은 꽃잎 + 땅 그림자. 움직이지 않으므로 그물 하나로 굽는다. 그림만 필요하면 이야기 흔적 `still_petals`(`art.stories`, `when` 가능).
- 굳은 물결: `art.water.still: [x, y]` = 물결 가운데. overlay `water_still`이 흐름을 멈추고 둥근 물결을 그린다.
- 티끌 종류 `petal`(map_air), 유적 조각 `seat`(돌 의자)·`pergola`(덩굴 시렁, ruin_props). 문 기둥처럼 벽 칸에 걸치는 조각은 `y`를 적는다 — 안 적으면 벽 윗면에 선다.
- 석상으로 쓰는 인형: `look.carved: true` = 밑옷·기본 신까지 돌 빛(doll_gear). 다른 인형에는 영향 없음.

## 꼭대기 하늘·들어갈 수 없는 집·에필로그 (2026-12-24)

- 하늘 판(sky_stage.gd): `art.sky [{rect: 층 구역, at: 집 왼위 칸, h: 바닥 높이, sun, sun_r, horizon}]`. 위층 화면 둘레를 채우는 배경 카메라(pixel_view.set_backdrop)만 보는 판이라 그 층에 섰을 때만 보인다. 빛 판 뒤에 그려 어두워지지 않는다.
- 들어갈 수 없는 집: `art.buildings`의 `closed: true` — 지붕이 열리지 않고 안을 짓지 않는다(도시를 채우는 집).
- 집은 8층까지(map_buildings GROUPS up1~up7).
- 에필로그 그림: 하늘 epilogue_sky.gdshader(해 높이·밤·재·표식) + 앞 풍경 epilogue_land.gd(윤곽 15종, 코드로 그림). 새 풍경은 `_이름()` 함수와 스키마 `land` 목록에 더한다. 하늘은 도트 크기 화면에 그려 키우고, 다 덮으면 뒤의 맵 그리기를 멈춘다(pixel_view.pause).

## 먹선 화풍 (2026-12-23 — 맵 `art.look: "ink"`, 지금은 모든 맵. 새 맵도 꼭 넣는다 — tests/test_web_floor.gd가 검사)
- 바닥 거미줄(web_floor.gd): 표면 `web` 칸 전체를 그물 하나(MapView 자식 `web_floor`)로 덮고 무늬는 세계 자리로 이어진다. 이웃이 빈 변은 정점 알파로 성기게. 거미줄 칸이 바뀔 때만 다시 짠다(map_surfaces → sync).

- 마감 묶음 screen_look.gd LOOKS "ink". 맵을 옮길 때 scene_flow._setup_world → pixel_view.set_look(id)가 갈아 끼운다(다른 마감이 바꾼 셰이더 값은 되돌린 뒤). 그림을 만들기 전에 정할 값은 apply_static.
  명령줄 `--look=ruin`이면 맵의 look을 안 따른다(전후 비교 캡처).
- `tex_dir`(assets/ink_tex — 없는 재질은 ruin_tex), `kit_dir`(assets/ink_kit — DungeonKit._sheet가 먼저 찾음, 없는 시트는 pixel_kit), `sun_k`(해 높이 배율 — 벽 그림자 길이), `patch_mul`(그늘 얼룩), `air_k`(뿌연 공기), `cast_*`(소품 그림자 색·진하기·길이), `kit_tone`.
- 남북 용마루 지붕은 먹선일 때 조각이 세로로 서고 단이 박공 선을 따른다(building_roofs._slope).
- 건물 덧붙이 building_dress.gd: 처마 무늬·장작·담쟁이, 반쯤 연 두 짝 문. 재질 폴더가 바뀐 맵만(on()). 규칙 칸은 그대로.
- 들풀: map_meadow가 `kit_dir`의 meadow_kit.json(ink_meadow.png)을 쓴다. 꽃(bloom·flowers)과 버섯은 이름마다 변형 여섯(`_0`~`_5`, `_shape`가 자리로 고름 — 손으로 놓은 것은 `ALT`). 풀 칸이 풀 아닌 바닥과 맞닿은 변에 낮은 풀 술(_fringe), 땅 경계는 ruin_terrain `tuft_edge`(세로 풀잎 모양 자르기 + 안쪽 그늘).
- 물: 아래 "물 (2026-12-27)". 얼음은 그대로.
- 인형(doll_rig·doll.gdshader)은 마감이 건드리지 않는다(사용자 결정).
- 캐릭터 가리기(2026-12-23, actor_mask.gd·actor_mask.gdshaderinc): 보이는 캐릭터 판 자리(x·z·반너비·발 높이, 최대 32)를 매 프레임 화면 셰이더에 넘긴다. 깊이로 되짚은 자리가 그 판 위면 캐릭터 도트 —
  외곽선은 건너뛰고, 더하는 빛 판은 `actor_glow` 0.38배(바닥·벽·소품은 그대로). 빛 세기를 바꾸려면 pixel_light.gdshader의 `actor_glow`만.
- **캐릭터 판의 앞뒤(2026-12-24, scenes/battle/actor_plane.gd)** — 겹침·순서는 여기서만 정한다:
  - 그림 한 장을 발 금에서 나눠 'ㄴ' 모양으로: 위 = 세운 판(`sprite`), 아래 = 땅에 나란한 판(`_low`, 시선을 따라 옮겨 화면 그림은 그대로). 남쪽으로 내디딘 발·큰 짐승 앞발·누운 몸이 바닥에 묻히지 않는다.
    땅 법선은 `tame`으로 완만하게 자른다(턱을 넘는 순간 판이 몇 칸으로 늘어남). 물 반사 거울은 세운 판만 본다.
  - 카메라 쪽 당김 `pull`: 선 몸 4도트 · 누운 몸 3도트(밟고 선 사람이 앞) · 치는 중 +0.1유닛 · 같은 줄 얼룩 막는 순번 벌림 `TIE`. 자세가 바뀌면(`stance`) 판을 다시 놓는다.
  - 비치는 몸(투명·주검)은 깊이를 안 써서 render_priority 3 — 물 판·바닥 무늬(1)·그림자·고리(2)보다 뒤에 그린다.
  - actor_mask는 두 판(`actor_box`·`actor_low`)을 `RenderingServer.frame_pre_draw`에서 잰다 — _process에서 재면 걷는 캐릭터는 한 프레임 전 자리라 어긋난다.
  - 실루엣(xray)은 도트마다 가린 것의 자리를 되짚어 다른 캐릭터면 비추지 않는다.
  - `project.godot`의 `driver/depth_prepass/disable_for_vendors=""`: 엔진 기본은 PowerVR·Mali·Adreno·Apple에서 깊이 먼저 그리기를 끈다 — 그러면 핏자국·고리·바닥 무늬가 캐릭터 위로 올라온다. 지우지 말 것.
    다시 보기: `disable_for_vendors="llvmpipe"`로 두고 xvfb 캡처.

## 스테이지 개별화 그림 (2026-12-24)

- **살아 있는 배경** `scenes/battle/map_movers.gd` — 맵 `movers`(종류·값은 파일 머리말). 그물은 `mover_meshes.gd`, 셰이더는 mover(꼭짓점 색 그대로)·mover_glow(더하는 빛).
  카메라 둘레 것만 초당 12번 움직인다. `when` 조건, `facade` 집 바깥벽에 걸린 것, `streak` 빛 결 세기, `turn_when`·`slide` 조건에 따라 도는·미는 것. 컷신은 `tell(id, 값)`.
- **맵마다 하나뿐인 큰 볼거리**: mover `custom` {file, fn} → `mover_meshes.gd`를 상속한 그물 파일의 함수. 색은 화면에서 한 단 밝게 나오니 어둡게 적는다.
  goddess_mesh(올루네 여신) · observatory_mesh(천문관 돔) · gate_mesh(관문 쇠사슬·매달린 집) · march_mesh(온실·빛의 벽) · field_mesh(밀 파도·뒤집힌 배·떨어진 해·새 떼) · ember_mesh(숯나무·벼랑 마차·재 더미) · vale_mesh(다리 위 통행소·갈비뼈 집·뼈 줄).
- **큰 조각** set_pieces.gd·city_pieces.gd(ruin_build 종류 — 도시·벼랑의 `hanger` 매달린 집 등), deck_view·deck_pieces(발판: tone·legs, `roof_of` 집 지붕 위 발판은 그 집이 열리면 비킨다), 우물 뚫린 바닥 `well` span·gaps.
- **하늘·물안개** void_sky(절벽 끝 아래 하늘), 폭포·안개.
- **낭떠러지(2026-12-27)**: `art.void` `cliff`(벼랑 깊이 — 하늘 판 12보다 깊으면 끝이 하늘에 묻힌다)·`deep`(밑동 색)·`mist`(높이 목록). 맵 가장자리가 허공이면 둘레 땅·바위 봉우리도 비우고 만나는 남쪽 변에 암벽을 세운다(surround_void.gd).
  천연 돌다리 rock_arch.gd: `x0 x1 z0 z1 deck` + `legs`(받침 x)·`foot`·`ends`(두 끝 두께). 동서로만 놓는다. 두 끝은 땅과 1칸쯤 겹쳐 놓는다(땅이 위).
- **땅 빛깔**(맵 art): `limewash` {재질: [r, g, b, 덮는 정도]} 재질 물들이기, `meadow_look` "wheat"(금빛 이삭)·"ash"(탄 땅 — 풀이 드물다), `surface_tint` {표면: [r, g, b]} 표면 빛깔(얼음 규칙을 쓰는 녹은 유리 흙), `surround` {biome, wall·low·far·floor}로 둘레 나무까지 바꾼다.
- **구역 빛 대본** `art.moods` [{zone | rect | when, exposure, tint, shadow}] — 서 있는 자리의 빛으로 천천히 옮겨 간다. 티끌 종류 `ember`(떠오르는 불씨).

## 인물 돋보이기 (2026-12-25)

- `actor_focus`: 캐릭터 한 칸쯤 안쪽 배경의 튀는 밝은 점만 이웃 평균으로 가라앉힌다. `actor_lift`: 어두운 자리에서 인형만 조금 올린다. 인물 외곽선은 없다(기존 결정).
- 큰 볼거리 march_mesh의 `curtain`은 `flip`이면 너머가 서쪽이다(먹힌 바르탄).

- **눈·얼음 땅(2026-12-26)**: 바닥 `ground_snow`·`ground_ice`는 먹선 재질 snow·ice(tools/art/make_ink_textures.py)로 칠한다. 어우러짐 순서는 얼음 5.5 < 눈 6.5(눈이 얼음 위로 번진다). `art.wall_cover: "snow"` = 바위 벽 윗면을 그 재질로 덮는다(눈 덮인 숲 둘레). 그림 사람(figures) `ice: true` = 얼음 속 푸른 사람. **`amber`는 기본이 참이라 멈추지 않은 사람 그림에는 `amber: false`를 적는다.**

## 성벽 (2026-12-27)

- **성벽**: 맵 층 `"type": "rampart"`(points·h·towers·stairs·plain). 칸은 `scripts/rules/rampart_cells.gd`, 그림은 `scenes/battle/ramparts.gd` — 성가퀴·걷는 길·총안·둥근 탑/네모 탑(지붕 선택)·계단. 어느 각도로든 돈다.
- 집 위를 지나는 발판(decks)은 `roof_of`에 밑의 집 id를 모두 적는다 — 그 집에 들어가면 비켜 준다.

## 물 (2026-12-27)

물·깊은 물만(전기 물·얼음·진흙·기름은 옛 방식). 세 파일이 차례로 일한다.

- `water_field.gd`(물 칸이 바뀔 때만 셈 — 골짜기 1,038칸 43ms): 칸마다 수심·흐름·트임, 그리고 가장 가까운 바위·폭포. 수심 = 물가까지 거리 + 깊은 물 칸 + 옆 땅 높이(벼랑 밑은 깊고 모래톱은 얕다) + 굽이. 흐름은 길쭉한 물에만 있고 높은 쪽 → 낮은 쪽, 못은 0.
  거리는 여덟 쪽으로 잰다 — 네 쪽이면 가로 강이 비스듬히 흐른다(시험 test_water_field).
- `water_surface.gdshaderinc`: 크기·방향·빠르기가 다른 물결 높이 → 기울기 → 면 다섯 단. 바닥 자갈·수초·빛 그물은 얕은 곳에만, 기울기만큼 비켜 보인다.
- `overlay.gdshader`의 `sea` 갈래: 수심 색 다섯 단, 반사, 해를 보는 마루의 하이라이트, 물가 거품, 바위 앞 거품과 뒤쪽 결.
- 자리는 모두 도트로 끊고 시간은 초당 8박자. 새 무늬도 이 둘을 지킨다.
- 바위: `art.props`의 rock·boulder·stump 등이 물 칸에 있으면 물이 저절로 갈라진다(ROCKS 목록). 반지름은 변형 이름으로(_rock_r).
- 맵 값: `art.water` {col, deep, k, lift, wind(바람 세기), still}. 폭포 색도 여기서 받는다.
- 폭포 판의 `bot`은 물 높이에 맞춘다 — 떠 있으면 물과 끊겨 보인다. 폭포는 반투명으로 그리지 않는다(뒤 벽 외곽선이 물 위로 지나간다).
- 돔(building_dome.gd·observatory_mesh.gd): 틈과 골을 검게 칠하지 않는다. 도트 화면에서 금 간 것처럼 보인다.

## 스테이지마다 다른 얼굴 (2026-12-28)
- 그물 파일은 이어받는다: ruin_mesh → mover_meshes → grand_mesh(시계·왕의 방) → furniture_mesh(세간) → arch_mesh(첨탑·거인·기중기) → stage_mesh(서고·하수로) → ship_mesh(별배) → monument_mesh(기마상·경계문·깃발). earth_mesh(계단·나무 밑동·굴 구멍)는 furniture_mesh에서 갈라진다.
- 맵 `movers`의 `{"kind": "grand", "fn": <함수>, "cell": [x, y](소수 가능), "y", "facade"}`가 monument_mesh의 함수를 부른다. 움직이지 않는 큰 구조물도 여기 둔다. 규칙 칸(막힘)은 맵 `flags`로 따로.
- 입체 소품 scenes/kit/solid_props.gd: TABLE의 소품 id는 키트 그림 대신 그물로 선다. 꼴은 자리 난수·맵 `art.wear`·데이터 opts(size·style·col). `alpha`는 색이 바랜다(mover.gdshader `fade` — 점묘 구멍은 2027-01-02에 없앴다). 벽을 걷어 볼 때 문은 같은 opts에 `stub`을 붙여 밑동만 세운다(prop_order._stub).
- 문 방향·틈은 map_surfaces.solid_fit이 양옆 벽(굴 바위 포함)을 보고 정한다.
- 땅: surround_apron(맵 밖 이음 땅), soft_bank(한 단 차이의 풀·흙·눈 — 법선은 TILT만큼만 눕혀 검은 골을 막고, `crest_mask`가 마루 자리 그림을 만들어 map_light.banks → lighting["banks"] → pixel_outline `bank_tex`로 넘겨 선을 긋지 않는다), round_wall(`art.round_walls` [{oval, y1}] — 휜 돌단), hanging_rock(허공을 보는 남쪽 변의 바위 덩이), roof_floor(지붕 위 길).
- 흙더미 외곽은 느린 물결 셋으로 흔든다. 빠른 물결 하나면 별 모양이 된다.
- 밤·지하의 등불 가장자리는 night_x로 넓게 푼다. 밝기 점검은 지도 그림에서 세 색 모두 205를 넘는 점의 비율(1% 아래).
- 입체 의자(2027-01-01): `seat_mesh.gd`(solid_props TABLE `chair`, opts `style` slat·spindle·panel, `cushion`). 깔개 위에 서는 낮은 가구는 카메라 쪽으로 `PULL` 0.55 당긴다(눕힌 판 밀기 0.45보다 앞). 바닥 그늘은 재질 키 `shade`(prop_shade.gdshader, `_shade(점들)`).
- 입체 걸상·탁자·술청(2027-01-01): `table_mesh.gd`. 키 큰 가구는 `_near(y)`로 다리만 당긴다(통째로 당기면 앞에 선 사람을 가린다). 크기는 solid_rects.json과 8도트 안. 재질 키 `food`(먹선 없음 — `_food = true`로 그린 것)·`flame`.
- 입체 소품의 도트 맞춤·먹선(2027-01-01): `solid_props.snapped_shader`가 셰이더의 `// SNAP_V`·`// SNAP_F` 표식에 `dot_snap.gdshaderinc`를 붙이고, `_node`가 벌 수만큼 겹친 MultiMesh로 그린다(몸통 4, 먹선 4방향×4). 1도트 = 1화소면 1/4만(`set_dot` — pixel_view.sync). 먹선은 깊이를 남기지 않아(투명 단계, 우선순위 3) 화면 외곽선과 겹쳐 한 줄이 된다. `INK_BACK`보다 얕은 주름에는 선이 없다. 소품의 가는 줄은 1도트(1/32칸)보다 넓게 만든다. 맵 movers·배는 예전처럼 부풀린 껍질이다.
- 큰 구조물의 도트 맞춤(2027-01-02): `map_movers`·`deck_view`가 `Solid.big(그물, 키, mats, 먹선, 재질, 안 움직임)`으로 노드를 만든다. 지형 재질은 사본 `rt_snap_<키>`(어둠·수관 그늘이 "rt_"로 찾음). 안 움직이는 것의 먹선은 카메라 쪽 면과 열린 가장자리의 면만(`facing`), 납작한 바닥 무늬는 먹선 없음, 삼각형이 아주 많은 것은 `map_movers.PLAIN`. 바닥 무늬의 줄눈은 `SEAM`보다 가늘면 점선으로 끊긴다. 배치 난수는 `reseed(칸)`. 칸 표시(highlights)는 바닥 + LIFT×4 — 바닥 무늬는 그보다 낮게.
- 도트 버퍼(2027-01-02, pixel_view.gd): 3D 버퍼 1화소 = 1도트, 정수배로 키워 보인다. `even_zoom`이 1도트를 화면 정수 화소로 맞춘다. 인물 그림은 `dot_seat.gd`가 그리기 직전에 도트 자리로 옮긴다(체형·칸 자리는 그대로). 굳은 행인도 actor_mask에 들어 둘레 선이 없다.
- 발밑 그림자(2027-01-02): 키트 그림에는 그림자가 구워져 있다. 드리운 그림자가 있는 맵(밝음·어스름)은 `prop.gdshader shade_cut`이 구운 것을 버린다(겹치면 회색 고리). 몸이 비치는 판은 `Kit3D.CUT_SKIP`.
- 구운 그늘을 뺀 판의 드리운 그림자는 `CAST_ALONE`(1.5)배. 한 겹뿐이라 그대로 두면 옅다.
- 둥글거나 비스듬한 집(2027-01-02): 벽 밑 그늘은 칸이 아니라 집 둘레에서 잰다(`building_shape.foot_dark`, `terrain_ruin._ao`). 벽이 지나는 칸은 `map_buildings.roof_code(칸, 점)`으로 조각마다 방 안팎을 가른다. 빛 판의 지붕 높이는 `texelFetch`로 읽는다 — 보간하면 벽에 세로 줄이 생긴다. 값에 0.5가 더해져 있으면 방.
- 실내 빛(2027-01-02): `room_shade`가 방 구석을 어둡게 한다. 그림만이고 규칙 밝기와 무관하다.
- 허공 변(2027-01-02, ruin_contour `brink`): 허공 칸은 재질 키가 포장과 같아 경계로 안 잡히던 것을 벼랑 경계로 편다. 벽·건물·계단 칸만 곧게 둔다.
- 집 그림자(2027-01-02, map_light `outs`): 둥글거나 비스듬한 집은 칸이 아니라 둘레(`outline`) 안일 때만 해를 가린다. 둘레 밖으로 남은 벽 칸(`yard`)도 땅처럼 그늘을 잰다.
- 둘레 땅 덩어리(2027-01-02, surround_apron `CHUNK` 16칸): 재질·덩어리마다 그물 하나, 화면 밖은 안 그린다.
- 안 찍히는 면 빼기(2027-01-02, `solid_props.facing(mesh, body)`): 합친 소품의 등진 면과 카메라와 나란한 면을 뺀다. 몸통은 물에 비치는 밑면을 남긴다. 도는 물건에는 쓰지 않는다.
- 벼랑 옆면(2027-01-02, ruin_terrain `side_knee`): 이 밝기를 넘는 만큼을 0.28배로 눌러 윗면보다 어둡게(무릎 0.5), 바위 윗면(rock_top)은 gain 1.1. 잘린 돌 둘레는 1도트 줄눈(stone_cut).
- 입체 살림 가구(2027-01-01): `store_mesh.gd`(table_mesh를 이음). 키 큰 가구는 `_low_top`을 제 키로 — 도중에 꺾이면 문짝 장식이 묻힌다. 재질 `m`의 옆면은 `_tri`가 왼쪽 ×1.14·오른쪽 ×0.8. 점검 `tools/check_props.sh`(새 id는 그 묶음에도).
- 맞닿은 그림자(`pixel_light.gdshader` contact_ao): `AO_MIN` 2.0 — 한두 방향만 가린 약한 값은 버린다. 낮추면 사물 윤곽이 바닥에 옅게 복사된다.
