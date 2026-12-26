# 표면·재질·원소 반응

## 표면

| 표면 | 층 | 지속 | 특징 |
|---|---|---|---|
| 물 (`water`) | ground | 10턴 | 맵 배치는 영구, 생성된 것은 10턴. |
| 깊은 물 (`deep_water`) | ground | -1턴 | `{"difficult": true, "on_enter_or_turn_start": [{"type": "apply_condition", "id": "wet"}]}` |
| 얼음 (`ice`) | ground | 10턴 | `{"expires_to": "water", "difficult": true, "save": {"ability": "dex", "on_fail": [{"type": "apply_condition", "id": "prone"}], "unless_cap": "sure_footed"}, "on_enter_or_turn_start": [{"type": "apply_condition", "id": "chilled"}]}` |
| 기름 (`oil`) | ground | 10턴 | BG3 기름: 불이 붙는 것 말고는 효과 없음(넘어뜨리는 것은 미끄러운 기름 — 2026-11-24 분리). |
| 화염 (`fire`) | ground | 3턴 | 라운드 끝에 직교 인접 가연성 칸으로 1칸 번진다. 칸의 물체도 1d4 화염 피해(SRD Burning). |
| 산 (`acid`) | ground | 3턴 | `{"on_enter_or_turn_start": [{"type": "apply_condition", "id": "acid", "unless_cap": "acid_walker"}]}` |
| 독 (`poison`) | ground | 3턴 | `{"on_enter_or_turn_start": [{"type": "damage", "dice": "1d4", "damage_type": "poison"}], "coats": "poison"}` |
| 전기 물 (`electrified_water`) | ground | 2턴 | 젖음을 먼저 걸어 번개 피해가 2배가 된다. |
| 피 (`blood`) | ground | -1턴 | `{}` |
| 진흙 (`mud`) | ground | -1턴 | `{"difficult": true}` |
| 거미줄 (`web`) | ground | -1턴 | 지속은 주문을 따른다. 화염을 받으면 타는 거미줄이 된다. |
| 타는 거미줄 (`burning_web`) | ground | 1턴 | SRD Web: 1라운드 뒤 타서 사라지고, 그동안 그 안에서 턴을 시작하면 2d4 화염. |
| 가시 (`thorns`) | ground | -1턴 | 1칸 이동마다 2d4 관통(SRD Spike Growth). |
| 안개 (`fog`) | cloud | -1턴 | BG3 안개: 안에 있으면 실명, 안팎으로 원거리 공격 불가. 악마의 시야는 꿰뚫어 보고 실명이 아니다(B20). |
| 어둠 (`magical_darkness`) | cloud | -1턴 | BG3 어둠: 안에 있으면 실명, 안팎으로 원거리 공격 불가. 암시야로 볼 수 없다. 악마의 시야(see_magical_darkness)는 그 안에서도 보고 실명이 아니다(BG3, 2026-12-05). |
| 증기 (`steam`) | cloud | 3턴 | 지속 3턴(changes.md 2026-11-22). |
| 진눈깨비 (`sleet`) | cloud | -1턴 | Sleet Storm. 얼음 표면·화염 소멸은 주문 효과가 따로 만든다. |
| 악취 구름 (`stinking_cloud`) | cloud | -1턴 | 악취 구름: 들어오거나 안에서 턴을 시작하면 건강 내성(주문 DC), 실패 → 중독 1턴(행동 잃음). 턴마다 한 번. |
| 환영 (`illusory_image`) | cloud | -1턴 | Silent Image·Major Image의 벽·물체 환영: 시야를 가린다(통과할 수 있음). 시전 인스턴스가 끝나면 걷힌다. |
| 휘감는 덩굴 (`vines`) | ground | -1턴 | Entangle: 어려운 지형. 속박 내성은 시전할 때만(원문). 지속은 주문을 따른다. |
| 마름쇠 (`caltrops`) | ground | -1턴 | 들어가면 민첩 내성 DC 15, 실패하면 관통 1 + 속도 0(턴 끝까지). 맵에 남는다(회수 10분은 생략). |
| 쇠구슬 (`ball_bearings`) | ground | -1턴 | 들어가면 민첩 내성 DC 10, 실패하면 넘어짐. 맵에 남는다. |
| 무성한 풀 (`overgrowth`) | ground | -1턴 | 식물 성장: 1칸에 이동 4(BG3 속도 1/4). 지속은 주문을 따른다. |
| 미끄러운 기름 (`grease`) | ground | 10턴 | BG3 미끄러운 기름(주문 Grease): 험지, 민첩 내성 실패 → 넘어짐, 불이 붙는다. |
| 느린 시간 (`slow_time`) | ground | -1턴 | 호박 정원(2026-12-24): 꽃잎이 공중에 멈춘 자리. 어려운 지형(1칸에 이동 2) — 편을 가리지 않는다. 피해·내성 없음. 다른 표면이 덮으면 그것이 끝난 뒤 돌아온다. |

## 반응(원인 × 대상)

| id | 원인 | 대상 | 결과 |
|---|---|---|---|
| `water_fire` | "damage:fire" | "surface:water" | {"remove_surface": true, "create_cloud": "steam"} |
| `water_cold` | "damage:cold" | "surface:water" | {"replace_surface": "ice", "turns": 2} |
| `water_lightning` | "damage:lightning" | "surface:water" | {"replace_surface": "electrified_water"} |
| `ice_fire` | "damage:fire" | "surface:ice" | {"replace_surface": "water"} |
| `oil_fire` | "damage:fire" | "surface:oil" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `blood_fire` | "damage:fire" | "surface:blood" | {"block": true} |
| `blood_cold` | "damage:cold" | "surface:blood" | {"replace_surface": "ice", "turns": 2} |
| `ewater_fire` | "damage:fire" | "surface:electrified_water" | {"remove_surface": true, "create_cloud": "steam"} |
| `ewater_cold` | "damage:cold" | "surface:electrified_water" | {"replace_surface": "ice", "turns": 2} |
| `fire_cold` | "damage:cold" | "surface:fire" | {"remove_surface": true} |
| `fire_water` | "water" | "surface:fire" | {"remove_surface": true, "create_cloud": "steam"} |
| `web_fire` | "damage:fire" | "surface:web" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `flammable_fire` | "damage:fire" | "material:flammable" | {"create_surface": "fire"} |
| `oil_onto_fire` | "surface:oil" | "surface:fire" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `water_onto_fire` | "surface:water" | "surface:fire" | {"remove_surface": true, "create_cloud": "steam"} |
| `web_onto_fire` | "surface:web" | "surface:fire" | {"keep": true} |
| `fire_onto_oil` | "surface:fire" | "surface:oil" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `fire_onto_water` | "surface:fire" | "surface:water" | {"remove_surface": true, "create_cloud": "steam"} |
| `fire_onto_ewater` | "surface:fire" | "surface:electrified_water" | {"remove_surface": true, "create_cloud": "steam"} |
| `fire_onto_ice` | "surface:fire" | "surface:ice" | {"replace_surface": "water"} |
| `fire_onto_web` | "surface:fire" | "surface:web" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `fire_onto_blood` | "surface:fire" | "surface:blood" | {"block": true} |
| `grease_fire` | "damage:fire" | "surface:grease" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `grease_onto_fire` | "surface:grease" | "surface:fire" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |
| `fire_onto_grease` | "surface:fire" | "surface:grease" | {"replace_surface": "fire", "creatures": [{"type": "apply_condition", "id": "burning"}]} |

## 재질

| 재질 | 타는가 | 깨지는가 | 물체 AC |
|---|---|---|---|
| 돌 (`stone`) | 아니오 | 아니오 | 17 |
| 흙 (`earth`) | 아니오 | 아니오 | — |
| 금속 (`metal`) | 아니오 | 아니오 | 19 |
| 나무 (`wood`) | 예 | 아니오 | 15 |
| 풀 (`grass`) | 예 | 아니오 | — |
| 덤불 (`brush`) | 예 | 아니오 | — |
| 천 (`cloth`) | 예 | 아니오 | 11 |
| 유리 (`glass`) | 아니오 | 예 | 13 |
| 탄 땅 (`burnt_ground`) | 아니오 | 아니오 | — |
