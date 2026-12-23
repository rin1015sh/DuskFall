---
name: add-map
description: 새 맵(구역)을 설계하고 만든다. 지형·높이·빛·표면·전투 구역·함정·자물쇠·숨긴 물건·NPC·동료·전리품 배치까지 포함한다.
---

# 맵 추가

요청: $ARGUMENTS

## 먼저 읽을 것

- `docs/art/INK_STYLE.md`(지금 화풍 — 새 맵은 `art.look: "ink"`, 색·재질·점검).
- `docs/maps/DESIGN_GUIDE.md`(BG3식 전술 맵 지침 — 사용자 제공, 8절 검증 기준으로 설계안을 스스로 점검).
- 룰북 1단계(쿼터뷰 고정, 벽 투명화), 3단계(전투 구역, 이동), 4단계(태그·빛·높이·표면), 5단계(시야 원뿔, 함정·자물쇠, 절도·소유, 낮밤 없음), 7단계(캠프 불가 구역, 보급품 배치), 9단계(예시 전투, 악용 사례).

## 구조

- 맵 한 장 = `data/maps/<id>.json`(스키마 `data/schema/map.schema.json`). 씬 파일은 없다 — 표현 계층(scenes/battle/map_view.gd, 3D)이 데이터를 읽어 그린다.
- **지형은 도형 층으로 그린다(새 맵 기본, 2026-11-29)**: `"schema": "map_v2"`, `"size": [w, h]`, `"seed"`, `"layers"`를 위에서 아래로 덮는다.
  `scripts/rules/map_shapes.gd`가 칸 표로 굽고(규칙·그림이 같은 표) — 층 설명은 그 파일 머리말. 시범 맵 `forest_ford`.
  - `fill`(온 맵 재질·바닥·높이), `region`(다각형 — height·height_mode set|add·wobble 외곽선 흔들기·edge slope(비탈 띠 자동, run칸마다 1단계)|cliff|none·climb 오르기 지점),
    `path`(곡선 띠 — width·grade 기본 켬(칸마다 1단계 이하로 깎고 채움)·벽 지움·surface ""면 마른 길·"water"면 얕은 여울·bridge "wood"면 물 건너는 구간이 곡선 판자 다리), `river`(곡선 물 띠 — width [시작, 끝]·bank 둑 재질·deep_width 가운데 깊은 물길 = 통행 막힘, 다리·여울로만 건넘),
    `wall`(꺾인 선 벽 — breaks 무너진 틈 = 다른 길), `stamp`(지형 프리셋), `flags`·`light`(다각형), `scatter`(소품 흩뿌림 — density·min_gap·block = 나무 칸 막힘).
  - 순서 요령: fill → 언덕·고원 region → river → wall → scatter(숲) → path(길이 앞 소품·벽을 치운다).
  - 맵 테두리는 `wall` 층으로 사각형을 두른다(자연 지형이면 둘레 그림이 덮는다).
  - 큰 소품(집·천막·망루·수레·바위)은 키트 collide 상자만큼 칸을 `flags` impassable로 막는다(그림과 규칙을 맞춤). 다리는 path `bridge: "wood"`(키트 bridge 조각을 칸마다 깔지 않는다 — 격자로 보임).
  - 숲은 scatter block(min_gap 2 = 1칸 틈 — 2×2 생물이 못 지나감). 큰 생물이 다닐 곳은 min_gap 3 이상이나 길로 연다. 숲 속 전투 자리는 수관이 바닥을 다 가리지 않게 빈터를 둔다.
  - 본보기: `ashbrook_vale`(160×140 지역 — 강·다리·통나무·숨은 여울, 고원·움푹 땅·거미 숲, 전투 5곳), `forest_ford`(작은 시범).
- 글자 지도(옛 꼴, 작은 실내 맵에 여전히 편함): `rows` + `legend`(글자 → material·height·surface·flags), `art.floors`(글자 → 키트 바닥). 도형 층과 같이 쓰면 글자 지도가 맨 아래층.
- 들어가는 건물은 도면 `houses`로(층마다 글자 평면도 → 벽·방·복층·계단·위층·지붕, docs/tech/maps.md "건물 도면"). 벽 region과 links를 손으로 맞추지 않는다.
- 규칙 데이터(둘 다 같음): `light`·`light_rects`·`light_sources`, `flags`·`flag_rects`(difficult·impassable·climb·no_camp), `zones`(전투 구역 — rect 또는 points 다각형)·`zone_rewards`(구역 정리 = BG3 퀘스트 단계 종류 `step`)·`area_level`(BG3 구역 레벨 — 처치·퀘스트 경험치)·`discoveries`(장소 발견 경험치 — 구역·크기 small/medium/big·이름), `objects`(물체·상자·자물쇠), `traps`, `examines`, `spawns`(파티·몬스터·동료·대화), `transitions`.
- 그림: `art` — terrain(natural = 자연 지형)·wall·wall_top·cliff·cliff_rock·climb_art, 소품 `props`(키트 물건 at/id/v — 층 scatter가 만든 소품과 함께). 키트 목록은 `docs/from_dungeon_and_stone/DUNGEON_KIT.md`.
- 언덕·절벽 지형: `art.terrain: "natural"`이면 높이 차 1단계 = 부드러운 비탈, 2단계 이상 = 바위 절벽(`art.cliff_rock`, 자동 장식 `art.cliff_decor`, 사다리 `art.climb_art`).
- 지형 프리셋 도장: `stamps` 또는 층 `stamp` — `data/content/terrain_presets.json`의 프리셋(낮은 턱·둔덕·능선·비탈길·고원·절벽 띠·동굴 절벽·바위 노두·전망 바위). 모음 미리보기 맵 `terrain_presets_demo`.
- **미리보기(몇 초)**: `godot --headless --path . -s res://tools/map_preview.gd -- --map=<id> --out=<png> --px=8` (초안은 `--file=<json>`) —
  높이 음영·절벽 선·오르기 지점·구역·생물 자리·닿지 않는 바닥 빗금, 닿지 않는 곳 목록. 레이아웃은 이것으로 돌리고 실제 화면 캡처는 마지막에.
- 실제 화면 캡처: `godot --path . res://scenes/battle/battle_scene.tscn -- --map=<id> --cam=x,y --zoom=0.6 --shot=<png> --frames=40`(화면이 필요하면 xvfb-run).

## 설계 점검표

- 지역 맵(BG3식): 멀리서 보이는 랜드마크 하나, 전투 구역마다 접근로 셋 이상(정면·높은 곳·몰래 뒷길이나 무너진 틈), 높이 3층 이상, 맵 이동 칸·숨긴 곳이 걷는 길 밖에도.
- 전투 구역마다: 높이 차 1곳 이상, 환경 상호작용 1개 이상(물·기름·마른 풀·기름통 등), 은신 경로가 되는 어두운 길, 큰 생물이 지나갈 2칸 통로 여부.
- 판정에 실패해도 진행이 막히지 않는 대체 경로(2단계).
- 함정은 발견 뒤 발동 범위가 보이게, 해제 말고 다른 해법(던져서 발동, 점프, 파괴)도 가능하게.
- 보급품은 구역마다 긴 휴식 1~2회분. 캠프 불가 구역을 정한다.
- 고정 카메라에서 가림 문제가 없는지(카메라 쪽 벽 높이).
- 숨긴 물건·함정은 수동 지각 반경 3칸 안에 길이 지나가는지.

## 순서

1. 맵 개요(목적, 동선, 전투 구역, 핵심 상호작용)를 글과 간단한 칸 그림(텍스트)으로 보여 주고 확인받는다.
2. 씬과 데이터를 만든다(그림은 임시 타일로 시작).
3. 자연 지형(art.terrain natural) 맵은 높이·벽을 바꿀 때마다 지형 계산을 다시 굽는다: `godot --headless --path . -s res://tools/bake_terrain.gd -- --map=<id>`(낡으면 tests/test_terrain_cache.gd 실패).
   검증: 미리보기 도구 + 데이터 검증(시작 자리에서 걸어서 닿지 않는 생물 자리·이동 칸·구역, 2×2 생물 길 없는 구역을 경고), 적대 생물이 모두 전투 구역 안, 빛 레이어 계산.
4. 전투 구역마다 `/balance-check`(큰 지역 맵은 tools/sim_battle.gd 조우에 `party_at`으로 전투 앞 자리를 준다 — 맵 시작 자리는 멀다).
5. `/verify`.
