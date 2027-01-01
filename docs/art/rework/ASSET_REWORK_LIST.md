# 에셋 리워크 목록 (제안) — 2027-01-01

> 끝난 것: **G1~G6**(2027-01-01, [기록 1](log/M2_ground.md)·[기록 2](log/M2_ground_2.md)), **N2**([기록](log/M3_flowers.md)), **P1**([의자](log/M3_chair.md)·[걸상·탁자·술청](log/M3_tables.md)·[긴 의자·작업대·팔걸이의자·그릇장·통](log/M3_store.md), `counter`만 남음). 나머지는 아직 고치지 않았다. 번호는 [로드맵](VISUAL_REWORK_ROADMAP.md)과 [검수표](VISUAL_QA_CHECKLIST.md)에서 그대로 쓴다.
> P0 = 전체 통일성을 해침, P1 = 화면 완성도를 크게 떨어뜨림, P2 = 개별 품질, P3 = 마무리.
> 파일 이름·경로·시트 칸·발 자리·충돌 상자는 바꾸지 않는다. 시트는 도구로 굽기 때문에 고치는 곳은 대개 `tools/art/*.py`다.

## 1. 먼저 고칠 것 TOP 10

| 차례 | 번호 | 대상 | 이유 |
| --- | --- | --- | --- |
| 1 | G1 | `assets/ink_tex/grass.png`·`grass_dry.png`·`moss.png` | 모든 풀밭 맵의 바탕. 외톨이 12.9~16.0% |
| 2 | G3 | 언덕 단차 선(`pixel_outline.gdshader`) | 값 하나로 넓은 땅이 좋아짐 |
| 3 | G2 | `assets/ink_tex/dirt.png`·`gravel_road.png` | 길이 가장 시끄러움 |
| 4 | P1 | 탁자·의자·걸상·술청 | 실내에서 가장 안 읽힘 |
| 5 | G4 | `moss_patch` | 28곳. 납작한 형광 판 |
| 6 | U1 | 전투 시작 화면의 겹침 | 첫 판단을 가림 |
| 7 | N2 | 꽃·버섯의 반복 | 직접 놓은 꽃만 186곳 |
| 8 | C1 | 어두운 적·로그·워록 | 전투 가독성(따로 승인) |
| 9 | N1 | 활엽수 수관 변형 | 직접 놓은 나무만 222그루 |
| 10 | B1 | 지하의 새까만 허공 | 던전 화면의 큰 면적 |

## 2. 유지할 것

### TOP 10

| 에셋 | 경로 | 왜 |
| --- | --- | --- |
| 나침반 광장과 포석 | `assets/ink_tex/marble.png`·`paver.png`·`sunflag.png`, `calledan` | 큰 무늬 하나로 읽히고 돌마다 다름 |
| 생선비늘 기와·첨탑 | `assets/ink_tex/scale.png`·`verdigris.png`, `building_roofs.gd` | 단마다 그늘, 물매가 분명함 |
| 나무집 | `building_dress.gd`·`building_relief.gd`·`timber.png`·`plaster.png` | 들보·창·장작의 위계가 좋음 |
| 바위 | `ink_kit/nature.webp` `rock` | 세 면이 갈리고 밑동이 땅에 붙음 |
| 소나무·전나무 | `ink_kit/flora.webp` `tree_pine` | 윤곽이 뚜렷함 |
| 통나무·그루터기 | `ink_kit/flora.webp` `log`·`stump` | 나이테와 껍질이 갈림 |
| 그물 가구(책장·침대) | `solid_props.gd`·`furniture_mesh.gd` | 가구를 고칠 때의 본보기 |
| 직업 인형 12종 | `doll_rig.gd`·`doll_outfit.gd` | 윤곽·색·무기 구별 |
| 초상 | `assets/portrait/parts.png`, `pixel_portrait.gd` | 인물 구분과 명암 |
| UI 틀·아이콘 | `ornate_box.gd`·`ui_style.gd`·`assets/icons/` | 분위기와 정보가 함께 있음 |

### 함께 유지

제목 화면(`assets/title/`), 눈(`snow.png` 외톨이 0.5%), 도시·실내 재질 전부, 물 셰이더, 융단, 서고, 가시나무, 사원의 비석과 종, 몬스터의 종류별 윤곽, 대화창, 등급 마름모, 해와 그림자의 방향 값.

## 3. 지면 (M2)

| 항목 | G1 풀 바탕 | G2 흙길 |
| --- | --- | --- |
| 에셋명 | `grass.png` `grass_dry.png` `moss.png` | `dirt.png` `gravel_road.png` |
| 경로 | `assets/ink_tex/`, 굽기 `tools/art/make_ink_textures.py` | 같음 |
| 현재 용도 | 들·숲·언덕의 바닥. `ruin_terrain.gdshader`·`floor.gdshader` | 길·마당·진입로 |
| 현재 상태 | 네 단 밝기가 한 점씩 섞임. 외톨이 16.0·16.0·12.9% | 비슷한 얼룩이 전면에 고름 |
| 문제 원인 | A. 잔 잡음 0.047 > 중간 0.021 | A. 얼룩 하나의 크기와 어둡기가 한 가지 |
| 개선 방향 | 걷는 자리는 두 단 위주, 잎 끝은 다발로 묶음. 색은 그대로 | 얼룩을 한 단 밝게, 크기 셋, 가운데는 비우고 가장자리에 모음 |
| 작업 유형 | 수정 | 수정 |
| 우선순위 | **P0** | **P0** |
| 영향 범위 | 풀밭을 쓰는 모든 맵 | 길이 있는 모든 맵 |
| 완료 조건 | 재질 외톨이 8% 이하, 밝기 편차 0.05 이하, 비어 보이지 않음 | 배율 1·2에서 같은 얼룩이 눈에 띄지 않음 |

| 항목 | G3 단차 선·검은 골 | G4 이끼 판 |
| --- | --- | --- |
| 에셋명 | `pixel_outline.gdshader`, `soft_bank.gd` | `moss_patch`(a·b·c·d·dry) |
| 경로 | `scenes/battle/` | `assets/ink_kit/nature.webp`, 굽기 `make_ink_wild.py` |
| 현재 용도 | 사물 외곽선, 지형의 오목 그늘 | 맵 8곳의 소품 28개 + 이야기 흔적 |
| 현재 상태 | 1도트 검은 선이 길과 풀밭을 가름. 선을 꺼도 골이 남음 | 둘레보다 밝고 노란 타원 |
| 문제 원인 | D. 둘 다 한 단 흙둔덕(`soft_bank.gd`). 해를 등진 비탈의 음영과 깊이 끊김(2027-01-01 확인) | A. 한 색에 가까운 판, 끊긴 가장자리 |
| 개선 방향 | 걸을 수 있는 단차의 선을 빼고 풀잎으로. 골 밝기 하한을 올림 | 풀색 안으로, 가장자리를 흩어 풀에 섞음 |
| 작업 유형 | 수정 | 교체(같은 칸에) |
| 우선순위 | **P0** | P1 |
| 영향 범위 | 모든 맵의 외곽선 → 절벽·건물 선이 남는지 확인 | `map_stories.gd`, `amber_fields`·`ashbrook_vale`·`greyear_warren`·`hill_path`·`old_observatory`·`vartan_march`·`vartan_swallowed`·`test_arena` |
| 완료 조건 | 길을 가로지르는 선 0. 벼랑 선은 그대로 | 배율 1에서 타원 윤곽이 안 보임 |

| 항목 | G5 물가 거품 | G6 들풀 밀도 |
| --- | --- | --- |
| 에셋명 | `water_*.gdshader`, `soft_bank.gd` | `ink_meadow.png`, `map_meadow.gd`, `map_decor.gd` |
| 경로 | `scenes/battle/` | `assets/ink_kit/`, `scenes/battle/` |
| 현재 용도 | 물과 땅의 경계 | 풀 다발·잔꽃 흩뿌림 |
| 현재 상태 | 흰 줄 굵기와 밝기가 고름 | 길 가장자리와 들 한가운데의 밀도가 같음 |
| 문제 원인 | D | E |
| 개선 방향 | 끊고, 굵기 1~2도트, 한 단 어둡게 | 길·싸움터 가운데는 줄이고 나무 밑·벽 밑은 그대로 |
| 작업 유형 | 수정 | 수정 |
| 우선순위 | P2 | P1 |
| 영향 범위 | 물이 있는 맵 | 바깥 맵 전부. 그리기 호출은 줄어드는 쪽 |
| 완료 조건 | 물과 땅은 여전히 구분됨 | starwreck 외톨이 10% 이하 |

## 4. 자연물과 소품 (M3)

| 항목 | N1 활엽수 수관 | N2 꽃·버섯 |
| --- | --- | --- |
| 에셋명 | `tree_broadleaf` a·fruit·autumn, `tree_giant` hollow | `flowers`, `mushroom` |
| 경로 | `assets/ink_kit/flora.webp`, 굽기 `ink_broad.py` | `flora.webp`·`nature.webp` |
| 현재 용도 | 숲·마을 나무 | 들·굴 장식 |
| 현재 상태 | 수관 겹침 0.78~0.87, 줄기가 같은 쪽으로 기움 | 크기와 모양이 몇 가지뿐, 버섯이 사람 허리~어깨 |
| 문제 원인 | A + E | A + E |
| 개선 방향 | 치우친 수관, 드러난 가지, 높은 가지. 뒤집기 규칙 | 작은 것·홑것 추가, 무리 크기 섞기 |
| 작업 유형 | 수정 | 수정 |
| 우선순위 | P1 | P1 |
| 영향 범위 | 나무 222그루와 흩뿌림. 충돌 상자 유지 | 꽃 186, 버섯 58 |
| 완료 조건 | 겹침 0.75 이하, 한 화면 같은 그림 3회 이하 | 한 화면 같은 그림 3회 이하 |

`flora.webp`에 빈칸이 모자라면 기존 변형 이름을 늘리는 대신 수관만 다시 그린다.

| 항목 | P1 탁자·의자·술청 | P2 상점·살림 |
| --- | --- | --- |
| 에셋명 | `stool` `chair` `table` `tavern_table` `round_table` `long_table` `inn_bar` `counter` | `shop_counter` `goods_shelf` `gear_table` `dresser` `crate` `cart` `market_stall` |
| 경로 | `ink_kit/furniture.webp`·`inn.webp`·`interior.webp` | `shop.webp`·`furniture.webp`·`city_life.webp` |
| 현재 용도 | 여관·집·궁·야영지 등 29개 맵 | 시장·상점·집 |
| 현재 상태 | 결이 형태를 가림. 윗면과 옆면이 안 갈림 | 밝기 0.25 미만이 상점 45%, 가구 35% |
| 문제 원인 | A. 옛 시트를 다시 칠함 | 같음 |
| 개선 방향 | **이미 있는 그물 장치를 넓힌다**: `solid_props.gd` TABLE에 더하고 `furniture_mesh.gd`에서 모양을 만듦 | 자주 보는 것부터 그물로, 나머지는 면을 다시 그림 |
| 작업 유형 | 교체(그림 시트는 지우지 않음) | 수정 |
| 우선순위 | **P0** | P1 |
| 영향 범위 | 앉는 동작 `idle_life.gd`, 겹침 `prop_order.gd`, 렌더 부하 | 상점 창 열기·부수기 |
| 완료 조건 | 배율 1 흑백에서 이름을 맞힘. 앉는 자리·막힘이 같음 | 같음 |

| 항목 | P3 새까만 구멍·무덤 | P4 작은 것의 검은 테 |
| --- | --- | --- |
| 에셋명 | starwreck의 내려가는 구멍, `open_grave`, `tent` 입구 | 돌무더기·버섯·자갈 |
| 경로 | `temple.webp`·`structure.webp`. 구멍의 정확한 에셋 id는 M3 시작 때 확인 | `pixel_outline.gdshader` |
| 현재 용도 | 입구, 묘지 53곳 | 들 장식 |
| 현재 상태 | 새까만 네모, 흙더미가 직선 | 선이 물건보다 굵음 |
| 문제 원인 | A | D |
| 개선 방향 | 안쪽 벽 한 단, 둥근 흙 가장자리 | 식물과 같은 옅은 선 |
| 작업 유형 | 수정 | 수정 |
| 우선순위 | P2 | P2 |
| 영향 범위 | `olune_sanctum`(무덤 53곳 전부)·`starwreck`·천막을 쓰는 맵 | 모든 들 |
| 완료 조건 | 완전한 검정 면 없음 | 8도트 미만 물건의 선이 옅음 |

## 5. 캐릭터와 몬스터 (M4 — 따로 승인)

| 항목 | C1 묻히는 인물 | C2 몬스터 재질 | C3 도트 밀도 | C4 시민 반복 |
| --- | --- | --- | --- | --- |
| 에셋명 | 고블린·산적, 로그·워록 | 용·골렘·짐승 | 몬스터 인형 전체 | 칼레단 시민 |
| 경로 | `data/monsters/*.json` `art.doll`, `doll_outfit.gd` | `dragon_body.gd`·`beast_body.gd` | `actor_view.gd`·`doll_rig.gd` `dot` | `town_life.gd`, `data/maps/calledan.json` |
| 현재 용도 | 전투·탐험 | 전투 | 전투 | 마을 |
| 현재 상태 | 색차 0.06~0.12 | 매끈한 면만 | 반 도트. 1080p에서 1px·2px 섞임 | 주황 망토가 여럿 |
| 문제 원인 | A + E | A | B + C | E |
| 개선 방향 | M2 뒤에 다시 재고, 모자라면 넓은 면 하나 밝힘 | 등·어깨에 2도트 무늬 | 1도트·반 도트 시안을 나란히 | 옷 색 배정 섞기 |
| 작업 유형 | 수정 | 수정 | 유지(시안만) | 수정 |
| 우선순위 | P1 | P2 | P2 | P3 |
| 영향 범위 | 초상·아이콘과 색 일치 | 인형 묶음 그리기 | 모든 몬스터 | 마을 |
| 완료 조건 | 네 바닥에서 색차 0.12 이상 | 흑백에서 비늘·털 구분 | 사용자가 고름 | 한 화면 같은 옷 2명 이하 |

## 6. 건축과 지형 (M5)

| 항목 | B1 지하 허공 | B2 절벽 면 | B3 벽 반복 | B4 바닥 이음 |
| --- | --- | --- | --- | --- |
| 에셋명 | `surround_void.gd`·`void_sky.gd` | `strata.png`·`rock.png`·`ruin_crags.gd` | 총안·기둥·첨탑 | 대리석과 판석의 경계 |
| 경로 | `scenes/battle/` | `assets/ink_tex/`·`scenes/battle/` | `ramparts.gd`·`wall_styles.gd`·`building_roofs.gd` | `terrain_blend.gd` |
| 현재 용도 | 맵 밖 | 벼랑 | 성벽·던전 | 칼레단·올루네 |
| 현재 상태 | 새까만 직사각형, 붉은 네모 | 비늘 같은 조각 | 같은 간격 | 곧은 선과 계단 모양 |
| 문제 원인 | D + E | A + D | E | E |
| 개선 방향 | `caveroof` 재질로 가장자리 2~3칸 | 세로 금과 큰 단, 윗면 테 | 6칸마다 하나 다르게 | 돌을 통째로 엇물림 |
| 작업 유형 | 수정 | 수정 | 수정 | 수정 |
| 우선순위 | P1 | P1 | P2 | P3 |
| 영향 범위 | 지하 맵, 안개 가림 | 벼랑이 있는 맵 | 성벽 맵 | 도시 |
| 완료 조건 | 완전히 어두운 화소(가장 밝은 값 16 미만)가 감방 51% → 30%, 서고 28% → 15% 이하 | 윗면·옆면 밝기 차 0.15 이상 | 같은 조각 이어 6회 이하 | 직선 경계 없음 |

B1의 지금 값은 `tithe_cells` 51%, `name_library` 28%, `sunless_trial` 16%다. 앞이 안 보이는 것이 뜻인 안개(아직 안 가 본 곳)는 그대로 둔다.

## 7. 빛과 화면 (M6)

| 항목 | L1 비정수 배율 | L2 하늘 면 | L3 실내 빛 |
| --- | --- | --- | --- |
| 에셋명 | `pixel_view.gd` | `sky_stage.gdshader`·`void_sky.gdshader` | 여관·집의 빛 데이터 |
| 경로 | `scenes/battle/` | `scenes/battle/` | `data/maps/*.json`, `map_light.gd` |
| 현재 용도 | 모든 화면 | 벼랑 밖 | 실내 |
| 현재 상태 | 2360×1640에서 3px·4px 섞임 | 매끈한 번짐과 수직 끊김 | 고른 갈색 |
| 문제 원인 | C | D | D |
| 개선 방향 | 확대 방식 두 가지 비교 | 4~6단 띠와 점무늬 | 웅덩이 두셋, 구석은 어둡게 |
| 작업 유형 | 수정 | 수정 | 수정 |
| 우선순위 | P1 | P2 | P2 |
| 영향 범위 | 칸 고르기·성능 | 하늘 맵 | 은신·어둠 규칙(칸 밝기는 그대로) |
| 완료 조건 | 도트 크기 한 값, 누른 칸이 정확함 | 끊긴 자리 없음 | 규칙상 밝기 불변 |

## 8. UI (M7)

| 항목 | U1 전투 시작 | U2 체력 막대 | U3 글자·선 | U4 알림·표시 |
| --- | --- | --- | --- | --- |
| 에셋명 | `notify_feed.gd`·`initiative_intro.gd`·`turn_order_bar.gd` | `hp_bar.gd` | `ui_style.gd`·`hotbar.gd`·소지품 빈 칸 | `notify_feed.gd`·`highlights.gd:312` |
| 경로 | `scenes/ui/` | `scenes/ui/` | `scenes/ui/` | `scenes/ui/`·`scenes/battle/` |
| 현재 용도 | 전투 들머리 | 머리 위 | 핫바·창 | 탐험 |
| 현재 상태 | 가운데 넷이 겹침 | 서로·얼굴을 덮음 | 2.8:1, 붉은 선이 먼저 보임 | 창 위 알림, 노란 네모 |
| 문제 원인 | E | E | A | E |
| 개선 방향 | 차례대로 | 비켜 쌓기 | 글자 밝게, 선은 청동색 | 창 밖으로, 작은 표식 |
| 작업 유형 | 수정 | 수정 | 수정 | 수정 |
| 우선순위 | P1 | P1 | P2 | P1 |
| 영향 범위 | 전투 시작 박자 | 전투 | 모든 창 | 살펴보기 |
| 완료 조건 | 가운데에 한 번에 하나 | 4명이 붙어도 넷이 보임 | 빈 칸 3:1, 본문 4.5:1 | 터치로 찾을 수 있음 |
