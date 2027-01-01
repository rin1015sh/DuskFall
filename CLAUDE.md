# 프로젝트: SRD 5.2 쿼터뷰 파티 RPG (Godot 4)

BG3류 CRPG. 타일 격자 + 2D 일러스트 3/4 탑뷰(위에서 살짝 비스듬히 내려다보는 시점, 카메라 회전 없음), 실시간 탐험 + 4인 파티 턴제 전투.
규칙은 SRD 5.2.1을 BG3식으로 개편한 룰북을 따른다.

> 이 파일은 **목차**다. 매 세션 통째로 읽히므로 짧게 둔다 — 구현 세부는 `docs/tech/`, 날짜별 작업은 DEVLOG, 결정은 결정 기록에 쓰고 여기에는 쓰지 않는다.
> 폴더별 CLAUDE.md(`scenes/battle/`, `scenes/ui/`, `scripts/rules/`)는 그 폴더 파일을 다룰 때 따로 읽힌다.

## 규칙의 원천 (가장 중요)

- 모든 게임 규칙은 `docs/rules/rulebook.md`가 정한다. 코드와 룰북이 다르면 룰북이 맞다.
- 수치는 BG3 우선(2026-11-24): BG3와 SRD 5.2가 다르면 BG3. SRD는 BG3에 없는 콘텐츠 수치와 라이선스 근거로만 쓴다.
- 주문 변환표는 `docs/rules/spells_table.md`(데이터에서 생성 — `godot --headless --path . -s res://tools/spells_table.gd`, 손으로 고치지 않는다), 주문 데이터는 `data/content/spells.json`.
- SRD 원문 수치는 `docs/srd/`(SRD 5.2.1 마크다운)에서 확인한다. 기억에 의존하지 않는다.
- 룰북에 없는 규칙이 필요하면 지어내지 말고 사용자에게 묻는다. 결정되면 `docs/rules/changes/`(단계별 파일 — 안내 `docs/rules/changes.md`)에 날짜·내용·이유를 남긴다.
- 우선순위: 구체 규칙 > 일반 규칙, 룰북 결정 기록 > SRD 원문, 데이터 > 스크립트.
- 룰북은 길다(160KB). 통째로 읽지 말고 `grep -n '^## \|^### ' docs/rules/rulebook.md`로 줄 번호를 찾아 그 단계만 읽는다.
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

- 오토로드: `RulesDB`(JSON 로드·스키마 검사), `Dice`(시드 난수·굴림 로그), `EventBus`(훅 시그널), `Sfx`(효과음 — 표현 계층, docs/tech/fx.md), `TermInspect`(살펴보기 T — 설명 글 용어 풀이, docs/tech/ui.md), `TouchScroll`(단추 위 터치 끌기 스크롤 — docs/tech/ui.md).
- 노드·스크립트: `GridWorld`(칸 데이터만), `TurnManager`, `SurfaceSystem`, `Creature`, `Resolver`(상태 없음), `ReactionQueue`.
- 규칙 엔진은 화면 좌표를 모른다. 표현 계층(`scenes/`)은 판정 결과만 구독한다.
- 칸 데이터는 GridWorld set_*·place_object·remove_object로만 바꾼다(바뀐 칸 기록 → `take_changes` — 화면이 바뀐 칸만 다시 그림).
- 모든 규칙 데이터는 효과 모델로 쓴다: 훅 → 조건 → 대상·범위 → 효과 목록.
  효과 종류는 룰북 8단계 목록 안에서만 쓴다. 새 종류가 필요하면 엔진에 먼저 추가하고 결정 기록에 남긴다.
- 효과 모델로 표현이 안 되는 것만 데이터에 `"script": "<id>"`를 달고 `res://scripts/rules/effects/<id>.gd`에 구현한다.
- 클래스·종족 기능은 코드에 이름을 적지 않는다(룰북 1단계 클래스 확장 원칙): 엔진은 `has_cap("<능력 태그>")`로 검사하고,
  기능 데이터가 `caps`·`grants`·`choice_kind`·`toggle`·`kind reaction`·`icon/glyph/target/explore`·`ai.when`으로 장치를 고른다(`/add-class` 표).

### 갈래별 구현 문서 (그 갈래를 고칠 때만 읽는다)

| 갈래 | 문서 | 내용 |
| --- | --- | --- |
| 화면 그리기 | `docs/tech/render.md` | 3D 시점·지형 그물·자연 지형·도트 화면·외곽선·어우러짐·표면·물 반사·둘레·폐허·그림자·빛 층·구운 잎·해질녘 보정·캡처 |
| 효과·소리 | `docs/tech/fx.md` | pixelfx 효과·범위 효과·연출 박자·Sfx 표 |
| 캐릭터 그림 | `docs/tech/doll.md` | 간이 3D 인형·장비 겉모습·무기 동작·두손 쥐기·동작 키·몬스터 그림·캐릭터 생성 외형·체형 틀 |
| UI·입력 | `docs/tech/ui.md` | BG3식 화면 배치·알림·레벨 업 창·손맛·미리보기 → 확정 상태기계·키·터치·칸 고르기 |
| 큰 맵·성능 | `docs/tech/perf.md` | 바뀐 칸만 다시 그리기·큰 맵 AI·렉 줄이기 1~3차·측정 도구 |
| 맵 굽기 | `docs/tech/maps.md` · `docs/maps/MAP_PIPELINE.md` | 글자 지도·도형 층·강·다리·맵 점검·미리보기 |
| 규칙 쪽 장치 | `docs/tech/systems.md` | 자유 탐험 걷기·소지품·장비·주문 준비·반응 묻기·퀘스트·주문 쓰는 몬스터 |
| **지금 화풍(먹선)** | `docs/art/INK_STYLE.md` | 그림을 새로 만들거나 고칠 때 먼저 — 규칙 10·색표·만드는 차례·점검, 맵 `art.look: "ink"` |
| 시각 리워크(제안·승인 기다림) | `docs/art/rework/` | 진단·가이드·에셋 목록·로드맵·검수표. 승인 전 정본은 INK_STYLE |
| 장비 디자인 | `docs/art/GEAR_DESIGN.md` | 등급별 만듦새·부품·디자인 데이터 한 줄·아이콘 굽기(장비를 새로 만들 때) |
| 일러스트·컷신 | `docs/art/ILLUST_PLAN.md` | 장면 목록·구도·프롬프트·장비가 바뀌는 문제·변환법 |
| 아트 원칙 | `docs/art/ART_DIRECTION.md` | 해질녘 디렉션(1절)·원칙(2절)·굽기(3절)·결정(4절) |

## 그래픽 요점 (자세히는 docs/tech/render.md)

- 표현 계층은 3D(scenes/battle/view3d.gd — 1칸 = 1유닛, 높이 1단계 = 1유닛, 직교 카메라가 남쪽 위 51.3°에서 내려다봄, 회전 없음). 칸 고르기는 카메라 광선(view3d.pick).
- 도트 화면(pixel_view.gd): 1칸 = 32도트, 확대는 단계(0.5·1·1.5·2). 맵 그림은 던전 에셋 키트(도트 변환본 assets/pixel_kit), 캐릭터는 간이 3D 인형(doll_rig), 몬스터도 데이터 art.doll 인형.
- 원칙: **규칙은 격자, 그림은 격자가 아니다**(ART_DIRECTION 2절 원칙 1) — 칸 모양이 화면에 보이면 고친다. 그림체 = 먹선 화풍(docs/art/INK_STYLE.md — 새 그림·맵은 모두 이 기준, 캐릭터 인형은 건드리지 않는다).
- 화면 UI는 BG3 배치를 따르고 색·틀은 scenes/ui/ui_style.gd 하나로. 화면에 보이는 텍스트는 `{"ko": ..., "en": ...}`.
- 입력은 '미리보기 → 확정' 상태기계 하나. iPad 대상이라 누르고 있는 Shift·Alt를 쓰지 않고, 모든 동작은 누르는 메뉴로도 된다.
- 캡처: `--shot=<png> --frames=<n>`, 카메라 `--cam=x,y --zoom=<배율>`(다른 캡처 옵션은 각 tech 문서).

## 폴더

```text
res://
  data/rules/     conditions.json surfaces.json reactions.json materials.json actions.json weapon_actions.json
                  progression.json(레벨 상한 12·XP·숙련 보너스·멀티클래스 슬롯표 단일 출처) capabilities.json(능력 태그 — 엔진 메커니즘 이름)
  data/content/   spells.json weapons.json armor.json items.json feats.json backgrounds.json species.json shops.json terrain_presets.json quests.json
  data/classes/   <class>.json
  data/monsters/  <monster>.json
  data/maps/      <map>.json(글자 지도 또는 도형 층 — scripts/rules/map_shapes.gd)
  data/dialogues/ <dialogue>.json (대화 노드·판정·효과)
  data/schema/    <kind>.schema.json
  scripts/rules/  엔진 코드, effects/ 스크립트 효과 · scripts/ai/ AI
  scenes/         표현(battle/ 맵·인형·효과, ui/ 창, kit/ 에셋 키트 창구, audio/)
  assets/         그림·소리·글꼴. assets/dungeon_kit = 던전 에셋 키트(바닥·벽·소품 583종)
  tests/          헤드리스 테스트
  tools/          검증·변환 도구
  docs/           ROADMAP·DEVLOG·BUGS, rules/ 룰북·결정 기록, srd/ 원문, tech/ 구현 메모, art/ maps/ 갈래 문서, archive/ 지난 기록
```

### 통째로 읽지 않는 문서 (grep으로 찾는다)

`docs/rules/rulebook.md`(단계만), `docs/rules/spells_table.md`·`docs/content_status.md`(생성물), `docs/srd/`,
`docs/from_dungeon_and_stone/`(에셋 목록 — CITY_LIBRARY·ASSET_CATALOG 등), `docs/archive/`(지난 기록).

## 기록 (작업 시작·끝에 반드시)

- 시작할 때 `docs/ROADMAP.md`(진행 상황·다음 할 일·결정 기다림)를 본다.
- 끝날 때 `/wrap-up` 스킬대로: ROADMAP 고치기, `docs/DEVLOG.md` 맨 위에 한 덩이, 결정 기록, 구현이 바뀐 갈래의 `docs/tech/` 문서.
- 결정은 갈래별 결정 기록에: 규칙 → `docs/rules/changes/<단계>.md`, 아트 → `docs/art/ART_DIRECTION.md` 4절, 맵 → `docs/maps/MAP_PIPELINE.md` 5절.
- 그림 다시 굽는 법은 ART_DIRECTION 3절, 맵 굽기·점검은 MAP_PIPELINE 2·3절. 새 도구를 만들면 그 표에 한 줄.
- **CLAUDE.md에는 작업 기록·구현 세부를 덧붙이지 않는다.** 새 갈래가 생기면 위 갈래 표에 한 줄만.

## 작업 규칙

- 코드·데이터 키·ID는 영어 snake_case. 주석·문서·커밋 메시지는 한국어.
- 화면에 보이는 텍스트는 `{"ko": ..., "en": ...}` 둘 다 둔다.
- **파일 크기(2026-12-07)**: .gd 파일은 800줄을 넘으면 나눌 곳을 찾고, 1,200줄을 넘기지 않는다.
  이미 넘은 파일은 `tools/file_size_baseline.json`의 줄 수보다 커지면 안 된다(줄이면 기준도 낮춘다 — `--update`).
  검사 `python3 tools/check_file_size.py`(/verify에 포함). 큰 파일에 기능을 더할 때는 새 파일로 떼어 낸다.
- 콘텐츠 추가는 스킬로 한다: `/add-item` `/add-spell` `/add-class` `/add-origin` `/add-monster` `/add-surface` `/add-map`.
  점검은 `/rules-check`, 밸런스는 `/balance-check`, 검증은 `/verify`(커밋 직전에 자동 실행), 마무리 기록은 `/wrap-up`.
  자동 점검 테스트(새 콘텐츠 자동 포함): tests/test_class_pipeline.gd(모든 클래스 1~상한 레벨 생성·데이터만으로 만든 클래스), tests/test_content_smoke.gd(포함 주문 전부 시전·쓰는 아이템 전부 사용).
  콘텐츠 현황표: `godot --headless --path . -s res://tools/content_report.gd` → docs/content_status.md(기능별 동작 장치, '설명만'·미구현 표시).
- 규칙 코드를 바꾸면 `tests/`에 테스트를 더한다.
- 한 번에 한 기능. 큰 작업은 계획을 먼저 보여 주고 확인받는다.
- 작업이 끝나면 바꾼 것, 관련 룰북 항목, 남은 일을 짧게 보고한다.

## 라이선스

- SRD 콘텐츠는 `"source": "SRD 5.2.1"`, 자체 콘텐츠는 `"source": "original"`.
- BG3 고유 이름·캐릭터·지명·설명 문구는 쓰지 않는다(규칙 구조만 참고). 금지어는 `tools/banned_names.txt`.
- 크레딧에 SRD 저작자 표시 문장을 그대로 넣는다(`spells.json`의 `attribution`).

## Godot

- Godot 4.7(GL Compatibility). 실행 파일: `godot` (다르면 여기를 고친다)
- 데이터 검증: `godot --headless --path . -s res://tools/validate_data.gd`
- 테스트: `godot --headless --path . -s res://tests/run_all.gd`
- 화면 캡처는 `xvfb-run -a godot --path . --rendering-driver opengl3 ...`
