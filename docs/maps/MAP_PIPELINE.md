# 맵 제작 — 설계 원칙 · 굽는 법 · 점검

> 새 맵은 `/add-map` 스킬로 만든다(이 문서 + 스킬). 층 하나하나의 키는 scripts/rules/map_shapes.gd 머리말이 정본.
> 새 결정은 '결정 기록'에 날짜와 함께 더한다.

## 1. 설계 원칙 (BG3식 지역)

> 자세한 지침과 최종 검증 기준 10개는 [DESIGN_GUIDE.md](DESIGN_GUIDE.md)(사용자 제공 2026-12-18).

- **지역은 크게**: 150칸↑(225m↑) 한 장, 지역끼리는 맵 이동 칸(transitions). 끊김 없는 무한 세계는 하지 않는다(2026-11-28 결정).
- **랜드마크 하나**: 어디서든 보이는 높은 것(ashbrook_vale = 고원 위 무너진 감시탑).
- **높이 3층↑**: 물가·들판·언덕·능선·고원, 움푹 꺼진 땅. 높이 차 1 = 걸어서, 2↑ = 절벽(오르기 지점·뛰어내리기).
- **전투마다 접근로 셋↑**: 정면 / 높은 곳(화살·밀어 떨어뜨리기) / 몰래 뒷길·무너진 틈 / 대화 / 환경(기름통·거미줄·물).
- **막는 지형으로 길을 만든다**: 깊은 물길(다리·여울로만 건넘), 절벽, 숲. 길은 막힘 사이로 난다.
- **소품은 이야기 무리**, 상자·함정·살펴보기·발견 경험치는 걷는 길 밖에도.
- **그림은 격자가 아니다**(ART_DIRECTION 원칙 1): 외곽선은 흔들고(wobble), 길·강은 곡선, 여러 칸 물건은 이어진 한 그림.
- 큰 생물(2×2)이 다닐 곳은 1칸 틈만 남기지 않는다(숲 min_gap 3↑ 또는 길로 연다). 숲 속 전투 자리는 수관이 바닥을 다 가리지 않게 빈터.

## 2. 굽는 법

```
맵 JSON(rows+legend 또는 size+seed+layers) ─ scripts/rules/map_shapes.gd bake ─→ 칸 표
   칸 표 → scripts/rules/map_loader.gd → GridWorld(규칙: 높이·재질·플래그·표면·빛·구역)
   칸 표 → scenes/battle/map_view.gd(그림: 바닥 그림·층 소품) — 같은 표라 그림과 규칙이 어긋나지 않는다
```
- 층은 위에서 아래로 덮는다. 요령: fill → 언덕·고원 region → river → wall → scatter(숲) → path(길이 앞 소품·벽을 치움).
- region edge slope = 바깥으로 run칸마다 1단계(이웃 높이 차 ≤ 1), cliff = 끊김 + climb 오르기 지점.
- path grade = 깎기·채우기 평균으로 칸마다 1단계 이하. surface ""면 마른 길, "water"면 얕은 여울.
  `bridge: "wood"`면 물을 건너는 구간이 다리 — 칸은 규칙상 마른 칸, 그림은 밑에 원래 물 + 곡선을 따라 이어진 판자 그물(칸 표 bridges·bridge_cells).
- river deep_width = 가운데 깊은 물길(통행 막힘). 다리·여울 path만 지나간다.
- 큰 소품(집·천막·망루·수레·바위)은 키트 collide 상자만큼 `flags` impassable. 키트 다리 조각(bridge 소품)은 쓰지 않는다 — path bridge.
- 생물 `patrol`: 순찰 지점 칸 목록(2개↑) — 자유 탐험에서 차례로 걷고 지점마다 1.5초 선다(의심·수색이면 멈춤). 지점 사이가 걸어서 이어지는지 확인(길이 너무 돌아가면 빼기).
- 같은 seed면 같은 맵. 굽기는 해시로 기억(같은 맵 데이터는 한 번만).
- 큰 맵은 생성 스크립트를 쓸 수 있지만 **저장소에 들어가는 JSON이 원본**이다(ashbrook_vale은 스크립트 없이 JSON을 고친다).

### 맵에 집·공기·이야기 넣기 (2026-12-22, `art` 아래 — 그림만, 규칙 칸은 그대로)

| 키 | 모양 | 뜻 |
| --- | --- | --- |
| `buildings` | `[{"rect": [x0,y0,x1,y1], "style": "mill", "roof": {"type": "ew", "key": "slate", "rise": 0.85, "chimneys": [[x,y]]}, "lit": true}]` | 벽 칸까지 넣은 네모. 양식은 scenes/battle/building_styles.gd, roof가 없으면 지붕 없는 폐가 |
| `air` | `{"motes": [["dust",2]], "density": 1, "haze": 0.1, "mist_col": [..], "mist": [..]}` | 티끌·안개(map_air.gd) |
| `stories` | `[{"scene": "family_fled", "at": [x,y], "flip": true, "when": ["!saved"]}]` | 사건 하나 = 묶음 하나(map_stories.gd SCENES). 걷는 땅에 둔다(tests/test_map_stories.gd) |
| `meadow`·`ground_vary` | `false` | 들풀 무리·넓은 바닥 얼룩 끄기 |
| `crags` | `false` 또는 숫자 | 바위 봉우리 끄기·밀도 배율 |

## 3. 점검 (만들 때마다)

| 무엇 | 명령 |
| --- | --- |
| 위에서 본 미리보기(몇 초) | `godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png> --px=6` (초안 `--file=<json>`) |
| 걸어서 닿는지·2×2 길 | 데이터 검증 `godot --headless --path . -s res://tools/validate_data.gd` (경고) — scripts/rules/map_check.gd |
| 칸 값 찍어 보기 | map_shapes.bake 결과를 작은 스크립트로(다리·여울 칸 확인 등). 높이·벽·막힘·물체·소품 글자표: `godot --headless --path . -s res://tools/map_cells.gd -- --map=<id> --rect=x0,y0,x1,y1`(`--out=<txt>` 맵 전체) |
| 유적 화풍 옮기기(4단계) | `map_cells.gd --out=<txt>` 뒤 `python3 tools/style_lab/ruin/dress_maps.py <id> <txt>` — 유적 지형·물 색·건축 소품·막는 칸(자리 어긋나면 멈춤, 다시 돌려도 같은 결과) |
| 전투 밸런스 | tools/sim_battle.gd 조우에 `party_at`(전투 앞 자리) → `-- --encounter=<id> --runs=20` 장치를 하나라도 쓰면 '장치' 줄(터진 수·바위·무너짐에 맞은 파티/적 — 2026-12-19) |
| 로딩·갱신 시간 | `godot --headless --path . -s res://tools/perf_map.gd -- --base=<맵 id>` (자연 지형 계산 기억은 기본 끔 — `--terrain_cache=1`이면 두 번째 실행부터 기억에서) |
| 프레임 시간·그리기 호출·노드 수 | `xvfb-run -a godot --path . --rendering-driver opengl3 -s res://tools/frame_profile.gd -- --map=<id>` (`--pf_parts=1` 걸음 부분별, `--pf_ui=1` UI 조각별, `--pf_live=1` 시간에 따라 걷기 — 파티 따라오기·순찰 포함) |
| 자연 지형 미리 굽기(첫 로딩 — 2026-12-13) | `godot --headless --path . -s res://tools/bake_terrain.gd [-- --map=<id>]` → data/terrain_cache(맵 높이·벽이나 terrain_natural.gd를 바꾸면 다시 — 낡으면 test_terrain_cache 실패) |
| 게임 화면 연기 시험(나누기·고치기 전후 비교) | `godot --headless --path . -s res://tools/scene_smoke.gd -- --autoplay --seed=7 --fast` — 판정 기록 해시·라운드·HP (몇십 초) |
| 자연 절벽 바위 그림 다시 굽기 | `python3 tools/make_cliff_rock.py` → assets/pixel_decor/cliff_rock.png(cliff_warm·gray·dark) |
| 실제 화면 | `xvfb-run -a godot --path . --rendering-driver opengl3 -- --map=<id> --wind=0 --cam=x,y --zoom=0.75 --shot=<png> --frames=30` |

밸런스 목표: 단순 AI 시뮬레이션 승률 80%↑(플레이어는 접근로를 고르니 더 잘한다). 같은 AI 기준: 예시 전투 1 100%, hill_path 50%.

## 4. 성능 예산 (2026-11-29, 이 컨테이너 CPU)

- 160×140 지역 로딩 13.3 → 7.1초(2026-12-13 자연 지형 계산 미리 굽기 — 6.1초 → 0.1초). 남은 큰 것: 지형 덩어리·흩뿌림·물 판.
- 프레임마다 그리기 호출 ~570(아이패드 WebGL은 수백이 한계). 장식은 노드로 만들어도 맵 소품이 아니면 _batch_decor가 묶는다 — 새 장식 빌더도 sorted에 Kit3D.make 판(판 Sprite + CastShadow만)으로 넣으면 저절로 묶인다.
- 플레이 중 갱신은 바뀐 칸만: 0.1 / 6 / 40 ms(바뀐 것 없음 / 표면 / 빛).
- 칸 데이터는 GridWorld set_*·place_object·remove_object로만 바꾼다(바뀐 칸 기록 — 직접 고치면 화면이 모른다).

## 5. 결정 기록

| 날짜 | 결정 | 이유 |
| --- | --- | --- |
| 2026-11-28 | 지역 = 큰 맵 한 장 + 맵 이동 칸(무한 세계 아님) | BG3와 같음, 작업량 |
| 2026-11-28 | 큰 맵 먼저 성능 기반(1단계) → 도형 층(2단계) → 시범 지역(3단계) | 측정해 보니 화면 계층이 큰 맵을 못 버팀 |
| 2026-11-29 | 맵 꼴: 도형 층 JSON(PNG 칠하기 아님) | 글로 고칠 수 있고 곡선·흔든 외곽선이 저절로, iPad에서도 편집 |
| 2026-11-29 | region 비탈 자동, path 지형 맞춤 기본 켬 | 사용자 확인 |
| 2026-11-29 | 강 가운데 깊은 물길(통행 막힘) | 얕은 물은 지나갈 수 있어 다리·여울의 의미가 없음 |
| 2026-11-29 | 시범 지역은 따로(--map=ashbrook_vale), 시작 맵은 fallen_watch 유지 | 사용자 확인 |
| 2026-11-29 | 맵 생물 patrol(순찰 지점) 추가 — 자유 탐험 | 몰래 지나가기가 살려면 적이 움직여야 함(사용자 확인) |
| 2026-12-18 | BG3식 전술 맵 지침(DESIGN_GUIDE.md)을 설계 기준으로 — /add-map이 읽는다 | 사용자 제공 |
| 2026-12-18 | 어둑·어둠 빛 층은 넓게 깔지 않는다 — 숨을 자리(마차 밑 등)만 작게 | 어둠 셰이더가 그 칸을 거의 검게 칠해 소품·적이 안 보임(ember_road 마차 터 캡처) |
| 2026-12-19 | 맵마다 상호작용 10~15개(바위·화약·쏟기 레버·매단 짐·무너짐·함정·살펴보기)와 장식 800~2,400개 — 길은 비우고(avoid_floors), 아이템 아이콘(item_*)은 소품으로 쓰지 않음(사람보다 크게 그려짐), 바퀴 자국(cart_ruts)도 뺌(검은 호처럼 보임) | 사용자: 맵이 전체적으로 휑함, BG3처럼 중간중간 상호작용. 측정: 호박 평원 프레임 시간 그대로(336 → 338ms, 소프트웨어 렌더), 그리기 호출 +2.5% |
| 2026-12-19 | 생성기가 없는 옛 맵(잿개울·무너진 망루·언덕 오솔길·캠프)은 커밋된 원본에 꾸미기 스크립트를 한 번 적용(같은 Dresser 공장·점검). 테스트가 보는 지형(언덕 오솔길 비탈)·출구 칸은 비움, 2×2 길 경고가 새로 나면 막은 소품을 옮김 | 사용자 '남은 것' — 옛 맵도 휑함. 무너진 망루 동굴 입구 이정표가 2×2 길을 막아 옮김 |
| 2026-12-19 | 지하는 같은 격자의 벽 속 방(한 단 낮은 높이 2 + 흐림 빛) — 쉼터는 고원(3) 북쪽 언덕(5) 속, 계단 통로 2칸 넓이(2×2 길). 도형 사각형은 칸 가운데가 든 칸만 덮어 끝 줄·칸이 빠지므로 칸을 모두 덮는 rectc(x0..x1 포함)로 | 저녁의 집. 바르탄 지하 창고 선례. 끝 줄이 빠져 언덕(5)이 쉼터 남쪽 줄에 남았고 계단이 막혔다 |
| 2026-12-18 | 꼭 지나야 하는 장면(헌납의 밤)은 지형으로 길을 하나로 — 높이 4 절벽 능선에 동문 협로 하나 | 스토리보드 "동문이 경계로 가는 유일한 길" — 플래그로 막지 않고 땅으로 |
| 2026-12-18 | 2막 그림자 구역은 빛 층이 아니라 칸 플래그 shadow(화면은 조금만 어둡게) | 해질녘 밝음 맵에 어스름을 넓게 깔면 검게 보임 — 사용자 결정 |
| 2026-12-18 | 아직 없는 맵으로 가는 출구는 표지판만 두고 이동 칸은 그 맵이 생길 때 | 검증이 없는 맵 이동을 막음 |
| 2026-12-19 | **맵 전면 개편**: 이야기 맵 8장을 자연 지형 층(terrain — 봉우리·능선·고원·골짜기·터 닦기·침식)으로 다시 짓는다. 높이 0~16, 지형 가림은 걷어 내기, 지하·실내는 엔진 다층 칸, 잿개울 골짜기부터 시범 | 사용자: 맵이 평면적이고 장식만 억지로 채운 느낌 — BG3급 입체 지형(전면 개편 지시문) |
| 2026-12-19 | **다층 칸**: 동굴·지하실·건물 안·위층은 같은 격자의 떼어 둔 칸 구역(`floors` — rect, kind cave·cellar·interior·upper)과 연결(`links` — a·b 끝, kind stairs·ladder·cave·hatch). 본 지역은 `world_rect`, 층 구역은 그 오른쪽(또는 아래)으로 **44칸 넘게** 떼어 둔다(본 지역에서 카메라가 가장 멀리 봐도 안 닿게 — 사이 칸은 벽, 둘레 그림이 덮음). 동굴 벽은 벽 칸 대신 높은 바위 덩이(높이 +6↑, impassable·blocks_sight — 자연 지형이 바위 절벽으로 그림), 지하실·실내는 벽 칸. 층 구역 rect는 둘레 벽·바위까지 넣는다(남쪽 끝 벽·바위 줄은 화면이 저절로 걷어 냄) | 엔진은 칸 하나에 높이 하나 그대로 두고(판정 코드를 안 건드림) 화면만 층마다 잘라 보임. 시험 맵 캡처: 벽 칸 동굴은 검은 판으로만 보였고 바위 덩이는 절벽으로 읽힘 |
| 2026-12-19 | **잿개울 골짜기 시범 개편(D)**: 244×140(본 지역 160×140 = world_rect, x 204↑ = 층 구역). 옛 높이 region을 지우고 자연 지형 층으로 — 북쪽 산줄기 12~15·북동 봉우리 16, 감시탑 대지 10(절벽 3면 + 동쪽 돌무더기 비탈), 고블린 분지 2(서쪽 좁은 협곡 = 몰래 길), 동쪽 고원 7(거미 숲), 남동 바위 봉우리 9(갈지자 오르막), 남쪽 강둑 고지 5(협곡 남벽), 통행소 서쪽 벼랑 7, 고개 양쪽 등성이·바위 봉우리 10~12(한 단 낮은 어깨 바위를 붙여 상자꼴을 깸). 다층 칸 둘 — 거미 굴(동굴, 고원 북동 입구)·농가 지하실(뚜껑문). 강은 river `height`로 물높이를 한 단계에 고름(골짜기 높이를 따라가면 물이 계단처럼 보임), 절벽 그림 cliff_warm | 사용자 시범 맵. 첫 캡처: 물 계단·키트 동굴 절벽 무늬(규칙적 띠)·작은 바위 봉우리가 네모 상자·마당 장식에 섞인 바닥 타일(ground_ash 8×8칸)이 네모 판으로 보임 → 고침. 시야는 높이로 막지 않음(rules/changes/4_environment.md) |
| 2026-12-13 | 자연 지형 계산은 미리 구워 게임에 넣는다(data/terrain_cache — tools/bake_terrain.gd, 높이·벽을 바꾸면 다시) | 첫 로딩 13 → 7초. 사용자가 셋(C#·GDExtension·미리 굽기) 중 고르기를 맡김 — 웹·아이패드 대상이라 C#·GDExtension은 위험 |
| 2026-12-23 | 저녁의 집 정문(82,118) 양옆 빈 칸을 담으로 막음 | 사용자 결정 — 잠긴 문을 옆으로 돌아 들어갈 수 있었음 |

| 2026-12-20 | 나머지 맵 벽 재설계: 모든 맵 ruin_walls rock(도형 맵은 ruin_walls_built stone·wood), 들 담 wall 층 out 1 + dress_maps ENCLOSE(탑·버팀벽·돌무더기), 문 자리 바깥 줄 flags remove. 저녁의 집 담 바깥 좁은 턱은 못 가는 칸이 됨(쓰임 없음) | 사용자: 나머지 맵도. 전후 docs/art/samples/ruin_lab/game_walls_all.png |
| 2026-12-20 | fallen_watch 벽 재설계 시범: art.ruin_walls rock·바위 띠 들쭉날쭉(걸어 닿는 칸은 안 바꿈 — 검증 고립 0)·동굴 바닥 ground_rock·고원 감시초소 터(dress_maps.py fallen()) | 사용자: 1칸 벽 인위적. 전후 docs/art/samples/ruin_lab/game_walls_pilot.png |
| 2026-12-20 | 시험 맵 넷(sandbox·test_arena·forest_ford·terrain_presets_demo)도 art.terrain ruin(dress_maps.py bare — art 몇 줄만). 자연 지형 쓰는 맵이 없어 data/terrain_cache 비움 | 사용자: 남은 맵도 전부 지형 변화. 전후 docs/art/samples/ruin_lab/game_stage4_test_maps.png |
| 2026-12-19 | **유적 화풍 4단계 — 잿개울 골짜기 옮기기**: art.terrain natural → ruin(높이 1단계 차도 낮은 바위 턱 — 계단식 언덕), 물 색 청록, 건축 소품(dress_maps.py): 감시탑 고원 옛 성소 열주(기둥 셋·아치 둘)·비석·붉은 나무, 고블린 분지 무너진 담·부서진 기둥, 농가 동쪽 언덕 무너진 망루, 남동 언덕 비석, 다리 남쪽 길 석상 둘. 막는 칸 27(그림과 규칙 맞춤). 남동 바위 봉우리 선돌은 숲 지붕에 가려 뺌. 자연 지형 굽기(.bin 11.7MB)는 지움 | 사용자 'ㄱㄱ'(4단계 — 잿개울부터). 전후 docs/art/samples/ruin_lab/game_stage4_ashbrook.png |

| 2026-12-19 | **유적 화풍 4단계 — 나머지 이야기 맵 7장**: fallen_watch·camp(칸 지도)·hill_path·ember_road·vartan_march·amber_fields·house_of_evening 모두 유적 지형·청록 물. 건축 소품은 큰 맵 넷에만 조금(dress_maps.py Snap — 대충 준 자리 → 가까운 빈 평지 칸): 바르탄 장원 정문 석상·서쪽 들 망루·길가 기둥·비석·나무, 호박 평원 해 구덩이 둘레 선돌 고리·수도원 앞 석상, 저녁의 집 정문 석상·순례자 들 비석, 언덕길 비석·망루. 작은 맵(망루 던전·캠프·언덕 오솔길)은 지형만. 자연 지형 굽기 5장 지움 | 사용자 'ㄱㄱ'(나머지 맵). 전후 docs/art/samples/ruin_lab/game_stage4_maps.png. 데이터 검증 경고는 전부터 있던 바르탄 셋뿐 |
| 2026-12-20 | **이야기 맵 한 줄로 잇기**: 새 게임 = fallen_watch에서 시작(메인 메뉴), fallen_watch 동쪽 끝(44, 25~27) → ashbrook_vale 남쪽 길목(fallen_watch_entry 79,136)·골짜기 남쪽 끝(78~80, 138) → 감시탑. 이어 ember_road → vartan_march → (border_threshold 대화) → amber_fields → house_of_evening. 캠프 떠나기(spawn return)는 데이터의 to가 아니라 들어오기 전 맵(Travel.target — return_to). 맵 골라 들어가기는 설정 > 개발용으로만 | 사용자: 맵 하나하나 고르는 간이 방식 말고 계획대로 맵 전부를 이어서 진행. tests/test_story_chain.gd가 순서·돌아가는 길·도착 자리를 잡는다 |
| 2026-12-22 | **amber_fields 동쪽 왕도**: 성벽은 남쪽을 보게 가로로 두고 길을 언덕에서 북쪽으로 꺾는다. 이미 만든 맵에 지형을 더할 때 새 층은 맨 뒤에 붙인다 | 고정 카메라라 세로 담은 문이 안 보인다. 층 차례가 흩뿌림·흔들기 난수라 중간에 끼우면 온 맵이 바뀐다 |
| 2026-12-22 | **건물 도면**: 여러 층·여러 방 건물은 맵 `houses`에 층마다 글자 평면도로 쓴다(house_plans.gd가 RulesDB 로드 때 floors·links·art.buildings로 폄). 위층 구역은 본 지역 오른쪽 44칸 밖, 서로 13칸 띄움. 본 지역은 원래 크기로 먼저 구워 칸·난수가 그대로다 | 사용자: 복층·다층·여러 방. 벽 region·연결·소품을 손으로 맞추면 층끼리 어긋난다 |

## 6. 맵 목록

| id | 크기 | 꼴 | 용도 |
| --- | --- | --- | --- |
| fallen_watch | 46×30 | 글자 지도 | 시작 맵·수직 슬라이스 |
| camp | 12×9 | 글자 지도 | 캠프 |
| test_arena | 16×12 | 글자 지도 | 예시 전투 |
| hill_path | 24×16 | 글자 지도 + 도장 | 자연 지형 시범 |
| terrain_presets_demo | 40×26 | 글자 지도 + 도장 | 지형 프리셋 모음 |
| forest_ford | 64×52 | 도형 층 | 도형 층 시범 |
| ashbrook_vale | 244×140 | 도형 층 + 자연 지형 | 1막 잿개울 골짜기(동쪽 고갯길 → ember_road) · 개편 시범 — 높이 0~16, 거미 굴·농가 지하실 층 |
| ember_road | 80×80 | 도형 층 | 1막 언덕길 — 매복 협로·불탄 마차·늑대 굴(황혼낙하 1막 4절), 북동 → vartan_march |
| amber_fields | 160×140 | 도형 층 | 2막 허브 — 경계 안쪽 진입·물방앗간/출장 수도원 거점·재망토 야영지·협곡·떨어진 해 구덩이·고요골·빚 매복·동쪽 그림자 들·동쪽 왕도(등불 길·축제 행렬·점등인 언덕·칼레단 성문 — 12-22 지형) |
| vartan_march | 160×140 | 도형 층 | 1막 경계 앞 바르탄 영지 — 피난민 캠프·출장소·장원(무단 침입)·광산·동문 헌납 집결지·버려진 초소·황혼 경계(1막 5절) |
| house_of_evening | 160×140 | 도형 층 | 2막 저녁의 집 본원 — 순례자 들·정문 비탈·회랑(무단 침입)·예배당·원장실·숙소·굳은 꽃 정원(몰래 길)·지하 쉼터(긴 홀 여섯·저녁 등불·반투명 줄)·하수로(동쪽 끝 → amber_fields)
