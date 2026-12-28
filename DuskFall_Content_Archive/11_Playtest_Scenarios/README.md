# 플레이테스트 계획

시험 770개를 열 갈래로 나누었다. 본편을 처음부터 끝까지 하는 것은 10번이면 되고, 나머지는 `빠른 시작` 명령으로 그 자리에서 바로 본다.

| 갈래 | 시험 수 |
|---|---|
| [본편 전체 진행](01_main_path.md) | 10 |
| [주요 대화 분기](02_dialogue_branches.md) | 64 |
| [퀘스트별 대안 경로](03_quest_alternatives.md) | 69 |
| [인물의 생존과 사망](04_npc_life_death.md) | 82 |
| [적대와 평화](05_hostile_peaceful.md) | 156 |
| [아이템에 따른 분기](06_item_branches.md) | 93 |
| [조건을 채우지 못했을 때](07_unmet_conditions.md) | 50 |
| [퀘스트를 미루거나 건너뛸 때](08_skipped_content.md) | 18 |
| [여러 분기가 겹칠 때](09_combined_branches.md) | 196 |
| [결말](10_endings.md) | 32 |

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
| seat | 왕의 자리에 앉는다 | [경로](routes/seat.md) | 24 | 773 | `act1_refugees_saved`, `act3_alone`, `act3_player_caught_sun`, `anchors_left`, `ashcloak_truce`, `bruna_goddess_released`, `gate_open`, `goblins_resettled`, `house_kept_freed`, `isern_took_heir`, `mark_spread_1`, `mark_spread_2`, `mark_spread_3`, `player_kept_endings`, `seventh_anchor_cut`, `square_passed`, `vesperon_heard_out`, `world_sun_set` |
| x_rite | 의식을 고쳐 쓴다 | [경로](routes/x_rite.md) | 24 | 755 | `act3_rite_rewritten`, `act3_with_house`, `anchors_given`, `bruna_mantle_taken`, `goblins_sold`, `house_protected`, `isern_reversed_calc`, `mark_refused_1`, `mark_refused_2`, `mark_refused_3`, `seventh_anchor_kept` |
| x_erase | 해를 쥐고 끝을 지운다 | [경로](routes/x_erase.md) | 40 | 656 | `ashcloak_fled`, `goblins_slain`, `house_seized`, `olune_given_to_king`, `player_erased_endings`, `vesperon_defied`, `world_endless` |
| leave | 동료가 떠난다 | [경로](routes/leave.md) | 27 | 474 | `act1_refugees_given`, `act3_gnomon_shattered`, `isern_fled_with_maren`, `olune_released` |
| x_walk | 탑을 떠난다 | [경로](routes/x_walk.md) | 24 | 737 | `act3_with_ashcloak`, `bruna_voice_embraced`, `goblins_scattered` |
| alt | 브루나·티스·레오닉과 | [경로](routes/alt.md) | 27 | 742 | `act3_sun_set_free` |
| black | 오드릭을 협박한다 | [경로](routes/black.md) | 26 | 740 | `act1_odric_blackmailed` |
| king | 왕의 편에 선다 | [경로](routes/king.md) | 24 | 773 | `act3_vesperon_caught_sun` |
| min | 꼭 지나야 하는 곳만, 말로 | [경로](routes/min.md) | 7 | 64 | 최소 길 확인 |
| side | 여섯 지역을 말로 | [경로](routes/side.md) | 34 | 486 | 최소 길 확인 |

큰 갈림길의 결과 가운데 어떤 통주행에서도 나오지 않은 것: `ashcloak_slain`, `vesperon_bargained`. 이것들은 02 문서의 빠른 시작으로 본다.

### 맵별로 몰아서 하기

| 맵 | 시험 |
|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | QA-024, QA-025, LD-078, HP-138, HP-139, HP-140, IT-029, IT-030, UC-045, UC-046 |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | DB-006, DB-007, DB-008, DB-009, QA-001, QA-003, QA-009, QA-010, QA-012, QA-013, QA-014, QA-015, QA-033, QA-034, LD-010, LD-018, HP-013, HP-014, HP-015, HP-016, HP-017, HP-018, HP-024, HP-025, HP-026, HP-027, HP-028, HP-029, HP-030, HP-068, HP-069, HP-070, HP-071, HP-072, HP-073, HP-074, HP-075, HP-076, HP-077, HP-078, HP-079, HP-122, HP-123, HP-124, HP-125, HP-126, HP-127, HP-128, HP-146, HP-147, HP-148, HP-149, IT-007, IT-008, IT-009, IT-026, IT-027, IT-035, IT-036, IT-038, IT-039, IT-040, IT-041, IT-042, IT-043, IT-044, UC-004, UC-005, MX-129, MX-130, MX-131, MX-132, MX-133 |
| [언덕길](../02_World_and_Maps/ember_road.md) | DB-010, DB-011, DB-012, HP-007, HP-008, HP-009, HP-019, HP-020, HP-021, HP-022, HP-023, IT-002, UC-013, UC-014, MX-174 |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | DB-001, DB-002, DB-003, DB-004, DB-005, QA-007, QA-008, QA-011, QA-016, QA-017, QA-040, HP-141, HP-142, HP-143, HP-144, HP-145, IT-001, IT-006, IT-011, IT-059, IT-060, IT-061, IT-062, IT-063, IT-064, IT-065, IT-066, IT-067, IT-068, IT-069, IT-070, IT-071, IT-072, IT-073, UC-047, UC-048, MX-191, MX-192, MX-193, MX-194, MX-195, MX-196 |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | QA-019, QA-021, QA-039, LD-003, LD-007, LD-011, LD-012, LD-024, LD-057, LD-061, LD-069, HP-010, HP-011, HP-012, HP-050, HP-051, HP-052, HP-053, HP-105, HP-106, UC-001, UC-002, MX-117, MX-118, MX-119, MX-120, MX-121, MX-122, MX-123, MX-124, MX-125, MX-126, MX-127, MX-128 |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | DB-013, DB-014, DB-015, DB-016, DB-017, DB-018, QA-006, HP-001, HP-002, HP-003, HP-004, HP-005, HP-006, HP-092, HP-093, HP-094, UC-024, UC-025, SK-007, MX-178, MX-179 |
| [옛 천문관](../02_World_and_Maps/old_observatory.md) | HP-120, HP-121, UC-035, UC-036, SK-008 |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | DB-019, DB-020, QA-018, QA-020, IT-031, IT-032, UC-039, UC-040, SK-009, MX-190 |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | DB-021, DB-022, DB-023, DB-024, DB-025, UC-037, UC-038, SK-010 |
| [호박 정원](../02_World_and_Maps/amber_garden.md) | DB-026, DB-027, DB-028, DB-029, DB-030, LD-029, LD-030, LD-031, LD-032, LD-033, LD-034, HP-060, HP-061, HP-062, UC-003, SK-011 |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | DB-037, DB-038, DB-039, DB-040, DB-041, DB-042, DB-043, DB-044, QA-005, QA-023, QA-028, QA-031, QA-032, QA-035, QA-037, QA-059, QA-060, QA-061, LD-006, LD-035, LD-038, LD-039, LD-040, LD-041, LD-042, LD-043, LD-045, LD-068, LD-071, LD-074, LD-076, LD-077, LD-079, HP-063, HP-064, HP-065, HP-066, HP-067, IT-003, IT-050, IT-058, UC-006, UC-007, MX-134, MX-135, MX-136, MX-137, MX-138, MX-139, MX-140, MX-141, MX-142, MX-143, MX-144, MX-145, MX-146, MX-147, MX-148 |
| [해시계탑](../02_World_and_Maps/gnomon.md) | DB-045, DB-046, DB-047, DB-048, DB-049, DB-050, DB-051, DB-052, DB-053, DB-054, DB-055, DB-056, DB-057, DB-058, DB-059, DB-060, DB-061, DB-062, DB-063, DB-064, QA-002, QA-004, QA-022, QA-026, QA-027, QA-029, QA-030, HP-031, HP-032, HP-089, HP-090, HP-091, HP-129, HP-130, HP-153, HP-154, HP-155, HP-156, UC-019, UC-020 |
| [종골](../02_World_and_Maps/drowned_bells.md) | QA-043, QA-045, QA-046, QA-047, LD-017, LD-036, LD-067, LD-073, HP-045, HP-046, HP-047, HP-048, HP-049, UC-011, UC-012, SK-012, MX-171, MX-172, MX-173 |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | QA-065, QA-066, QA-067, LD-009, LD-025, LD-026, LD-059, LD-060, LD-080, HP-107, HP-108, HP-109, HP-110, UC-033, UC-034, SK-016, MX-185, MX-186, MX-187, MX-188, MX-189 |
| [하루장터](../02_World_and_Maps/lent_market.md) | QA-036, QA-041, QA-055, QA-056, QA-057, QA-058, LD-002, LD-008, LD-058, LD-082, HP-103, HP-104, IT-012, IT-013, IT-014, IT-015, IT-016, IT-017, IT-018, IT-019, IT-020, IT-021, IT-022, IT-023, IT-024, IT-025, IT-034, IT-037, IT-045, IT-046, IT-047, IT-049, IT-051, IT-052, IT-053, IT-054, IT-055, IT-056, IT-057, IT-078, IT-079, IT-080, UC-026, UC-027, SK-014, MX-180, MX-181 |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | QA-052, QA-053, LD-072, HP-086, HP-087, HP-088, UC-021, UC-022, SK-013, MX-176, MX-177 |
| [별배 무덤](../02_World_and_Maps/starwreck.md) | QA-042, QA-068, QA-069, LD-001, LD-056, LD-070, LD-081, HP-131, HP-132, HP-133, HP-134, HP-135, HP-136, HP-137, IT-074, IT-075, IT-076, IT-077, IT-091, IT-092, IT-093, UC-041, UC-042, SK-017 |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | LD-037, LD-044, HP-097, HP-098, HP-099, HP-100, HP-101, HP-102, IT-081, IT-082, IT-083, IT-084, IT-085, IT-086, IT-087, IT-088, IT-089, IT-090, UC-028, UC-029, SK-015, MX-182, MX-183 |
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | UC-049, UC-050, SK-018 |
| [숲속 캠프](../02_World_and_Maps/camp.md) | DB-031, DB-032, DB-033, DB-034, DB-035, DB-036, HP-095, HP-096, IT-048, UC-008, MX-149, MX-150 |

## 미리 돌려 본 결과

대화 시험 220개를 엔진에서 먼저 돌렸다. 0개는 적힌 길대로 열리고 깃발이 켜졌다. 전투가 걸린 시험은 전투가 시작되는 데까지만 보았다.
