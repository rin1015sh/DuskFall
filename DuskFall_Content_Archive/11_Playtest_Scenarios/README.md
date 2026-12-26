# 플레이테스트 계획

시험 510개를 열 갈래로 나누었다. 본편을 처음부터 끝까지 하는 것은 10번이면 되고, 나머지는 `빠른 시작` 명령으로 그 자리에서 바로 본다.

| 갈래 | 시험 수 |
|---|---|
| [본편 전체 진행](01_main_path.md) | 10 |
| [주요 대화 분기](02_dialogue_branches.md) | 64 |
| [퀘스트별 대안 경로](03_quest_alternatives.md) | 48 |
| [인물의 생존과 사망](04_npc_life_death.md) | 46 |
| [적대와 평화](05_hostile_peaceful.md) | 116 |
| [아이템에 따른 분기](06_item_branches.md) | 23 |
| [조건을 채우지 못했을 때](07_unmet_conditions.md) | 37 |
| [퀘스트를 미루거나 건너뛸 때](08_skipped_content.md) | 18 |
| [여러 분기가 겹칠 때](09_combined_branches.md) | 124 |
| [결말](10_endings.md) | 24 |

## 빠른 시작 쓰는 법

- 프로젝트 폴더에서 `빠른 시작` 줄을 그대로 실행한다. 맵, 레벨, 깃발이 채워진 채 시작한다. 실행 인자는 `scenes/battle/battle_scene.gd`가 읽는다.
- `--load=`가 든 명령은 먼저 [saves.zip](saves.zip)을 풀어 안의 파일을 게임 저장 폴더에 넣어야 한다. 말로 푸는 통주행이 각 맵에 처음 닿았을 때의 상태다.
  - Windows: `%APPDATA%\Godot\app_userdata\DuskFall\saves`
  - macOS: `~/Library/Application Support/Godot/app_userdata/DuskFall/saves`
  - Linux: `~/.local/share/godot/app_userdata/DuskFall/saves`
- 게임 안에서는 F5로 저장하고 F8로 불러온다. 전투 중에는 저장할 수 없다.
- F1은 디버그 패널이다. 전투 끝내기, 회복, 아이템 꺼내기, 레벨 올리기를 할 수 있다.
- 깃발을 억지로 켠 상태는 실제 진행과 다를 수 있다. 이상이 보이면 경로 문서대로 가서 한 번 더 확인한다.

## 권하는 차례

1. 12절의 [확실한 오류](../12_Issues_and_Validation/README.md)부터 해당 맵에서 확인한다. 고친 항목은 고친 대로 되는지 본다.
2. 아래 맵별 표를 따라 한 맵 안의 시험을 몰아서 한다. 갈림길 앞에서 F5를 누르고 결과마다 F8로 되돌리면 한 번의 방문으로 끝난다.
3. 통주행은 아래 표의 차례대로 한다. 앞 줄일수록 새로 확인되는 큰 결과가 많다.
4. 서로 배타인 결과는 다른 통주행에 나눠 두었다.

### 통주행

| 경로 | 성격 | 고를 말 | 전투 | 대화 | 이 경로에서 처음 확인하는 큰 결과 |
|---|---|---|---|---|---|
| seat | 왕의 자리에 앉는다 | [경로](routes/seat.md) | 23 | 466 | `act1_refugees_saved`, `act3_alone`, `act3_player_caught_sun`, `anchors_left`, `ashcloak_truce`, `bruna_goddess_released`, `gate_open`, `goblins_resettled`, `house_kept_freed`, `isern_took_heir`, `mark_spread_1`, `mark_spread_2`, `mark_spread_3`, `player_kept_endings`, `seventh_anchor_cut`, `square_passed`, `vesperon_heard_out`, `world_sun_set` |
| x_rite | 의식을 고쳐 쓴다 | [경로](routes/x_rite.md) | 23 | 454 | `act3_rite_rewritten`, `act3_with_house`, `anchors_given`, `bruna_mantle_taken`, `goblins_sold`, `house_protected`, `isern_reversed_calc`, `mark_refused_1`, `mark_refused_2`, `mark_refused_3`, `seventh_anchor_kept` |
| x_erase | 해를 쥐고 끝을 지운다 | [경로](routes/x_erase.md) | 37 | 407 | `ashcloak_fled`, `goblins_slain`, `house_seized`, `olune_given_to_king`, `player_erased_endings`, `vesperon_defied`, `world_endless` |
| leave | 동료가 떠난다 | [경로](routes/leave.md) | 26 | 259 | `act1_refugees_given`, `act3_gnomon_shattered`, `isern_fled_with_maren`, `olune_released` |
| x_walk | 탑을 떠난다 | [경로](routes/x_walk.md) | 23 | 444 | `act3_with_ashcloak`, `bruna_voice_embraced`, `goblins_scattered` |
| alt | 브루나·티스·레오닉과 | [경로](routes/alt.md) | 25 | 455 | `act3_sun_set_free` |
| black | 오드릭을 협박한다 | [경로](routes/black.md) | 25 | 453 | `act1_odric_blackmailed` |
| king | 왕의 편에 선다 | [경로](routes/king.md) | 23 | 466 | `act3_vesperon_caught_sun` |
| min | 꼭 지나야 하는 곳만, 말로 | [경로](routes/min.md) | 7 | 62 | 최소 길 확인 |
| side | 여섯 지역을 말로 | [경로](routes/side.md) | 24 | 294 | 최소 길 확인 |

큰 갈림길의 결과 가운데 어떤 통주행에서도 나오지 않은 것: `ashcloak_slain`, `vesperon_bargained`. 이것들은 02 문서의 빠른 시작으로 본다.

### 맵별로 몰아서 하기

| 맵 | 시험 |
|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | QA-024, QA-025, LD-042, IT-005, IT-006, UC-032, UC-033 |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | DB-006, DB-007, DB-008, DB-009, QA-001, QA-003, QA-009, QA-010, QA-012, QA-013, QA-014, QA-015, LD-008, HP-013, HP-014, HP-015, HP-016, HP-017, HP-018, HP-024, HP-025, HP-026, HP-027, HP-028, HP-029, HP-030, HP-050, HP-051, HP-052, HP-053, HP-054, HP-055, HP-056, HP-057, HP-058, HP-059, HP-060, HP-061, HP-088, HP-089, HP-090, HP-091, HP-092, HP-093, HP-094, HP-109, HP-110, HP-111, HP-112, IT-002, IT-003, IT-004, UC-004, UC-005, MX-082, MX-083 |
| [언덕길](../02_World_and_Maps/ember_road.md) | DB-010, DB-011, DB-012, HP-007, HP-008, HP-009, HP-019, HP-020, HP-021, HP-022, HP-023, UC-011, UC-012, MX-104 |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | DB-001, DB-002, DB-003, DB-004, DB-005, QA-007, QA-008, QA-011, QA-016, QA-017, HP-104, HP-105, HP-106, HP-107, HP-108, UC-034, UC-035, MX-119, MX-120, MX-121, MX-122, MX-123, MX-124 |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | QA-019, QA-021, LD-003, LD-006, LD-007, LD-009, LD-030, LD-033, LD-036, HP-010, HP-011, HP-012, HP-038, HP-039, HP-040, HP-041, HP-080, HP-081, UC-001, UC-002, MX-072, MX-073, MX-074, MX-075, MX-076, MX-077, MX-078, MX-079, MX-080, MX-081 |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | DB-013, DB-014, DB-015, DB-016, DB-017, DB-018, QA-006, HP-001, HP-002, HP-003, HP-004, HP-005, HP-006, HP-068, HP-069, HP-070, UC-017, UC-018, SK-007, MX-107, MX-108 |
| [옛 천문관](../02_World_and_Maps/old_observatory.md) | HP-086, HP-087, UC-025, SK-008 |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | DB-019, DB-020, QA-018, QA-020, IT-007, IT-008, UC-028, UC-029, SK-009, MX-118 |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | DB-021, DB-022, DB-023, DB-024, DB-025, UC-026, UC-027, SK-010 |
| [호박 정원](../02_World_and_Maps/amber_garden.md) | DB-026, DB-027, DB-028, DB-029, DB-030, LD-012, LD-013, LD-014, LD-015, LD-016, LD-017, HP-042, HP-043, HP-044, UC-003, SK-011 |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | DB-037, DB-038, DB-039, DB-040, DB-041, DB-042, DB-043, DB-044, QA-005, QA-023, QA-028, QA-031, QA-032, QA-041, QA-042, QA-043, LD-004, LD-018, LD-021, LD-022, LD-023, LD-024, LD-025, LD-026, LD-028, LD-035, LD-037, LD-040, LD-041, LD-043, HP-045, HP-046, HP-047, HP-048, HP-049, IT-001, UC-006, UC-007, MX-084, MX-085, MX-086, MX-087, MX-088, MX-089, MX-090, MX-091, MX-092, MX-093, MX-094, MX-095, MX-096, MX-097, MX-098 |
| [해시계탑](../02_World_and_Maps/gnomon.md) | DB-045, DB-046, DB-047, DB-048, DB-049, DB-050, DB-051, DB-052, DB-053, DB-054, DB-055, DB-056, DB-057, DB-058, DB-059, DB-060, DB-061, DB-062, DB-063, DB-064, QA-002, QA-004, QA-022, QA-026, QA-027, QA-029, QA-030, HP-031, HP-032, HP-065, HP-066, HP-067, HP-095, HP-096, HP-113, HP-114, HP-115, HP-116, UC-013, UC-014 |
| [종골](../02_World_and_Maps/drowned_bells.md) | QA-033, QA-034, QA-035, LD-019, LD-034, LD-039, HP-033, HP-034, HP-035, HP-036, HP-037, UC-009, UC-010, SK-012, MX-101, MX-102, MX-103 |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | QA-044, QA-045, QA-046, LD-005, LD-010, LD-011, LD-031, LD-032, LD-044, HP-082, HP-083, HP-084, HP-085, UC-023, UC-024, SK-016, MX-113, MX-114, MX-115, MX-116, MX-117 |
| [하루장터](../02_World_and_Maps/lent_market.md) | QA-038, QA-039, QA-040, LD-002, LD-046, HP-078, HP-079, IT-009, IT-010, IT-011, UC-019, UC-020, SK-014, MX-109, MX-110 |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | QA-036, QA-037, LD-038, HP-062, HP-063, HP-064, UC-015, UC-016, SK-013, MX-105, MX-106 |
| [별배 무덤](../02_World_and_Maps/starwreck.md) | QA-047, QA-048, LD-001, LD-029, LD-045, HP-097, HP-098, HP-099, HP-100, HP-101, HP-102, HP-103, IT-022, IT-023, UC-030, UC-031, SK-017 |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | LD-020, LD-027, HP-072, HP-073, HP-074, HP-075, HP-076, HP-077, IT-012, IT-013, IT-014, IT-015, IT-016, IT-017, IT-018, IT-019, IT-020, IT-021, UC-021, UC-022, SK-015, MX-111, MX-112 |
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | UC-036, UC-037, SK-018 |
| [캠프](../02_World_and_Maps/camp.md) | DB-031, DB-032, DB-033, DB-034, DB-035, DB-036, HP-071, UC-008, MX-099, MX-100 |

## 미리 돌려 본 결과

대화 시험 180개를 엔진에서 먼저 돌렸다. 178개는 적힌 길대로 열리고 깃발이 켜졌다. 전투가 걸린 시험은 전투가 시작되는 데까지만 보았다.
