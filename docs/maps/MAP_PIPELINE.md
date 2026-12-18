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

## 3. 점검 (만들 때마다)

| 무엇 | 명령 |
| --- | --- |
| 위에서 본 미리보기(몇 초) | `godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png> --px=6` (초안 `--file=<json>`) |
| 걸어서 닿는지·2×2 길 | 데이터 검증 `godot --headless --path . -s res://tools/validate_data.gd` (경고) — scripts/rules/map_check.gd |
| 칸 값 찍어 보기 | map_shapes.bake 결과를 작은 스크립트로(다리·여울 칸 확인 등) |
| 전투 밸런스 | tools/sim_battle.gd 조우에 `party_at`(전투 앞 자리) → `-- --encounter=<id> --runs=20` |
| 로딩·갱신 시간 | `godot --headless --path . -s res://tools/perf_map.gd -- --base=<맵 id>` (자연 지형 계산 기억은 기본 끔 — `--terrain_cache=1`이면 두 번째 실행부터 기억에서) |
| 프레임 시간·그리기 호출·노드 수 | `xvfb-run -a godot --path . --rendering-driver opengl3 -s res://tools/frame_profile.gd -- --map=<id>` (`--pf_parts=1` 걸음 부분별, `--pf_ui=1` UI 조각별, `--pf_live=1` 시간에 따라 걷기 — 파티 따라오기·순찰 포함) |
| 자연 지형 미리 굽기(첫 로딩 — 2026-12-13) | `godot --headless --path . -s res://tools/bake_terrain.gd [-- --map=<id>]` → data/terrain_cache(맵 높이·벽이나 terrain_natural.gd를 바꾸면 다시 — 낡으면 test_terrain_cache 실패) |
| 게임 화면 연기 시험(나누기·고치기 전후 비교) | `godot --headless --path . -s res://tools/scene_smoke.gd -- --autoplay --seed=7 --fast` — 판정 기록 해시·라운드·HP (몇십 초) |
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
| 2026-12-18 | 꼭 지나야 하는 장면(헌납의 밤)은 지형으로 길을 하나로 — 높이 4 절벽 능선에 동문 협로 하나 | 스토리보드 "동문이 경계로 가는 유일한 길" — 플래그로 막지 않고 땅으로 |
| 2026-12-13 | 자연 지형 계산은 미리 구워 게임에 넣는다(data/terrain_cache — tools/bake_terrain.gd, 높이·벽을 바꾸면 다시) | 첫 로딩 13 → 7초. 사용자가 셋(C#·GDExtension·미리 굽기) 중 고르기를 맡김 — 웹·아이패드 대상이라 C#·GDExtension은 위험 |

## 6. 맵 목록

| id | 크기 | 꼴 | 용도 |
| --- | --- | --- | --- |
| fallen_watch | 46×30 | 글자 지도 | 시작 맵·수직 슬라이스 |
| camp | 12×9 | 글자 지도 | 캠프 |
| test_arena | 16×12 | 글자 지도 | 예시 전투 |
| hill_path | 24×16 | 글자 지도 + 도장 | 자연 지형 시범 |
| terrain_presets_demo | 40×26 | 글자 지도 + 도장 | 지형 프리셋 모음 |
| forest_ford | 64×52 | 도형 층 | 도형 층 시범 |
| ashbrook_vale | 160×140 | 도형 층 | 3단계 시범 지역 · 1막 잿개울 골짜기(동쪽 고갯길 → ember_road) |
| ember_road | 80×80 | 도형 층 | 1막 언덕길 — 매복 협로·불탄 마차·늑대 굴(황혼낙하 1막 4절), 북동 → vartan_march |
| vartan_march | 160×140 | 도형 층 | 1막 경계 앞 바르탄 영지 — 피난민 캠프·출장소·장원(무단 침입)·광산·동문 헌납 집결지·버려진 초소·황혼 경계(1막 5절) |
