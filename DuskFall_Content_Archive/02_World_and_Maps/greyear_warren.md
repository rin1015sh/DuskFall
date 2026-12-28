# 회색귀 옛 굴 (greyear_warren)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Old Greyear Warren |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 330×40칸(층·굴 자리 포함, 바깥 52×40) |
| 권장 레벨 | 7(진행표 레벨 7, 경험치 배율 0.7) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/greyear_warren.json` |
| 기획 메모(원본 note_ko) | 월드 확장 R2(지상 52×40 + 굴 다섯) — 버섯 숲 들머리(4) → 큰 입구 → 버섯밭 계단(warren, 6→2로 내려감, 전투) → 우물방(쉼터, 니브의 동생) → 새끼방(굳은 새끼들·뿌리 마디 셋) → 어미버섯 굴(우두머리). 갈래 길: 무너진 숨구멍 밧줄 → 숨구멍 갱도(독 홀씨 함정 길, 도전), 바위로 막힌 지름길(그루샥이 밀거나 운동 18) |

## 배치도

![회색귀 옛 굴 배치도](images/greyear_warren.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [50, 20] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `greyear_warren_entry` | 조건 없음(항상) | `data/maps/greyear_warren.json:261` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 회색귀 옛 굴로 | 조건 없음(항상) |

## 안의 장소

### 안개 드는 빈터

`gw_green_dragon` · 구역 · `data/maps/greyear_warren.json:11`

- 적: 젊은 녹룡 ×1
- 살펴볼 것: 줄지어 놓인 투구들(생존 DC 10), 굶어 쓰러진 자리(의학 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`gw_green_dragon_chest`)
- 사건: 조우 `gw_green_dragon`

### 버섯밭 계단

`warren` · 층·지하·굴 · 어두움 · `data/maps/greyear_warren.json:12`

- 적: 버섯 걸음이 ×3; 홀씨 피리꾼 ×1; 굴에 돌아온 망령 ×4 ((`goblins_slain` 또는 `goblins_scattered`))
- 물체·장치: 터지는 물체 3개(`gas_a`, `gas_b`, `gas_c`); 상자·담긴 물건(잠김) 1개(`terrace_chest`); 상자·담긴 물건 1개(`terrace_crate`)
- 드나드는 길: 옛 굴로 들어가기; 우물방으로
- 사건: 조우 `gw_warren`

### 우물방

`well_room` · 층·지하·굴 · 이동 지점 우물방 · `data/maps/greyear_warren.json:13`

- 사람: [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) (`goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`)); [잠든 채 걷는 핍](../03_NPC_Database/pib.md) (`gw_kids_moved` 그리고 꺼짐(`dead_pib`))
- 살펴볼 것: 벽의 손톱 글씨(조사 DC 10), 우물가의 늙은 고블린(통찰 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`well_box`)
- 드나드는 길: 지름길로 들어가기; 우물방으로; 우물방 천장 틈으로 내려가기; 새끼방으로

### 숨구멍 갱도

`vent_gallery` · 층·지하·굴 · 어두움 · `data/maps/greyear_warren.json:14`

- 물체·장치: 상자·담긴 물건(잠김) 1개(`gallery_chest`)
- 함정: `puff_a`, `puff_b`, `puff_c`, `puff_d`, `puff_e`
- 드나드는 길: 무너진 숨구멍으로 내려가기; 우물방 천장 틈으로 내려가기

### 새끼방

`nursery` · 층·지하·굴 · 어두움 · `data/maps/greyear_warren.json:15`

- 사람: [잠든 채 걷는 핍](../03_NPC_Database/pib.md) (꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`))
- 살펴볼 것: 닳지 않은 새끼들(자연 DC 13)
- 물체·장치: 장치 3개(`root_knot_a`, `root_knot_b`, `root_knot_c`)
- 드나드는 길: 새끼방으로; 뿌리 굴을 따라가기

### 어미버섯 굴

`mother_cap` · 층·지하·굴 · 어두움 · `data/maps/greyear_warren.json:16`

- 사람: [어미버섯](../03_NPC_Database/mother_cap.md) (꺼짐(`gw_mother_asleep`))
- 적: 버섯 걸음이 ×2 (꺼짐(`gw_mother_asleep`) 그리고 꺼짐(`gw_mother_spared`))
- 물체·장치: 장치 2개(`mother_root_a`, `mother_root_b`); 터지는 물체 3개(`gas_d`, `gas_e`, `gas_f`)
- 드나드는 길: 뿌리 굴을 따라가기
- 사건: 대화 [gw_mother](../04_Dialogue_Database/gw_mother.md); 조우 `gw_mother`

### 버섯 숲

`cap_forest` · 구역 · `data/maps/greyear_warren.json:17`

- 사람: [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) (`goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`))
- 적: 젊은 녹룡 ×1; 버섯 걸음이 ×2; 홀씨 피리꾼 ×1
- 살펴볼 것: 줄지어 놓인 투구들(생존 DC 10), 뼈로 만든 이정표(역사 DC 9), 굶어 쓰러진 자리(의학 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`gw_green_dragon_chest`); 장치 1개(`shortcut_lever`); 상자·담긴 물건 1개(`wood_crate`)
- 드나드는 길: 옛 굴로 들어가기

### (이름 없는 구역 vent_sink)

`vent_sink` · 구역 · `data/maps/greyear_warren.json:18`

- 살펴볼 것: 숨 쉬는 구멍(생존 DC 12)
- 드나드는 길: 무너진 숨구멍으로 내려가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) | 버섯 숲 | 34,18 | greyears | `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`) | [gw_grushak](../04_Dialogue_Database/gw_grushak.md) | `29` |
| [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) | 우물방 | 170,12 | greyears | `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) | [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) | `42` |
| [잠든 채 걷는 핍](../03_NPC_Database/pib.md) | 새끼방 | 262,14 | greyears | 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) | [gw_pib](../04_Dialogue_Database/gw_pib.md) | `55` |
| [잠든 채 걷는 핍](../03_NPC_Database/pib.md) | 우물방 | 163,11 | greyears | `gw_kids_moved` 그리고 꺼짐(`dead_pib`) | [gw_pib_after](../04_Dialogue_Database/gw_pib_after.md) | `68` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `kid_0` | — | 새끼방 | 261,7 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_0` | — | 우물방 | 160,8 | `gw_kids_moved` |
| `kid_1` | — | 새끼방 | 264,6 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_1` | — | 우물방 | 162,8 | `gw_kids_moved` |
| `kid_2` | — | 새끼방 | 267,6 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_2` | — | 우물방 | 164,8 | `gw_kids_moved` |
| `kid_3` | — | 새끼방 | 268,10 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_3` | — | 우물방 | 166,8 | `gw_kids_moved` |
| `kid_4` | — | 새끼방 | 266,10 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_4` | — | 우물방 | 160,17 | `gw_kids_moved` |
| `kid_5` | — | 새끼방 | 261,12 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_5` | — | 우물방 | 162,17 | `gw_kids_moved` |
| `kid_6` | — | 새끼방 | 268,14 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_6` | — | 우물방 | 164,17 | `gw_kids_moved` |
| `kid_7` | — | 새끼방 | 259,11 | 꺼짐(`gw_kids_moved`) |
| `kid_safe_7` | — | 우물방 | 166,17 | `gw_kids_moved` |
| `brother` | 우물가의 늙은 고블린 | 우물방 | 167,10 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 안개 드는 빈터 | 젊은 녹룡 (`young_green_dragon`) | 1 | 항상 | — | `21` |
| 버섯 숲 | 버섯 걸음이 (`cap_walker`) | 2 | 항상 | — | `80` |
| 버섯 숲 | 홀씨 피리꾼 (`spore_piper`) | 1 | 항상 | — | `82` |
| 버섯밭 계단 | 버섯 걸음이 (`cap_walker`) | 3 | 항상 | — | `83` |
| 버섯밭 계단 | 홀씨 피리꾼 (`spore_piper`) | 1 | 항상 | — | `85` |
| 버섯밭 계단 | 굴에 돌아온 망령 (`warren_shade`) | 4 | (`goblins_slain` 또는 `goblins_scattered`) | — | `87` |
| 어미버섯 굴 | [어미버섯](../03_NPC_Database/mother_cap.md) (`mother_cap`) | 1 | 꺼짐(`gw_mother_asleep`) | — | `16` |
| 어미버섯 굴 | 버섯 걸음이 (`cap_walker`) | 2 | 꺼짐(`gw_mother_asleep`) 그리고 꺼짐(`gw_mother_spared`) | — | `102` |

### 조우 덧붙임(증원·정예·전리품)

**gw_mother** 구역 「어미버섯 굴」 `data/content/regions/greyear_warren_encounters.json:5`

- 2라운드 증원(난이도 normal 이상, `mother_cap`가 살아 있으면): 버섯 걸음이 ×1 — 예고 「벽의 버섯 하나가 뿌리를 뽑고 있습니다. 어미버섯을 쓰러뜨리지 않으면 곧 걸어 나옵니다」 → 「버섯 걸음이가 일어섭니다」

**gw_warren** 구역 「버섯밭 계단」 `data/content/regions/greyear_warren_encounters.json:6`

- 3라운드 증원(난이도 hard 이상): 버섯 걸음이 ×1 — 예고 「아래 단의 버섯들이 이쪽으로 돌아섭니다」 → 「버섯 걸음이가 단을 올라옵니다」

**gw_green_dragon** 구역 「안개 드는 빈터」 `data/content/regions/wild_encounters.json:29`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 안개 드는 빈터(`gw_green_dragon`), 버섯밭 계단(`warren`), 어미버섯 굴(`mother_cap`), 버섯 숲(`cap_forest`)

## 살펴보기

**줄지어 놓인 투구들** `gw_green_dragon_sign` — 생존 DC 10 · 칸 22,27 · 안개 드는 빈터 · `data/maps/greyear_warren.json:477`

- 성공: 투구 아홉 개가 크기 순서대로 놓여 있습니다. 하나같이 깨끗합니다. 안쪽만 푸르게 삭았습니다.
- 실패: 누가 투구를 모아 두었습니다. 코를 찌르는 냄새에 눈물이 나서 오래 볼 수 없습니다.

**뼈로 만든 이정표** `warren_sign` — 역사 DC 9 · 칸 44,19 · 버섯 숲 · `data/maps/greyear_warren.json:479`

- 성공: 고블린의 이정표인데 귀 하나, 버섯 하나, 이빨 셋이 달려 있습니다. 「우리 굴. 밥 있음. 물지 마.」라는 뜻이고, 이빨 셋은 농담이라는 표시입니다. 아래에는 누가 나중에 「돌아온다.」라고 덧새겼습니다.
- 실패: 뼈를 엮어 만든 이정표에 귀와 버섯과 이빨이 달려 있습니다. 들어오라는 말일까요, 오지 말라는 말일까요?

**숨 쉬는 구멍** `vent_hole` — 생존 DC 12 · 칸 14,23 · (이름 없는 구역 `vent_sink`) · `data/maps/greyear_warren.json:494`

- 성공: 구멍이 숨을 들이쉬고, 멈추었다가, 누런 홀씨를 내쉽니다. 마른 땅만 밟으면 지나갈 수 있겠지만, 불은 켜지 않는 편이 낫겠습니다. — 켜지는 태그 [`gw_vent_rhythm`](../10_World_State_and_Flags/flags_ghij.md#gw_vent_rhythm)
- 실패: 구멍이 누런 홀씨를 뿜다가 멎습니다. 당신은 언제 다시 뿜을지 재 보려다 놓칩니다. 홀씨는 젖은 땅에만 내려앉네요.

**굶어 쓰러진 자리** `starved_camp` — 의학 DC 11 · 칸 24,27 · 안개 드는 빈터 · 조건 (`goblins_scattered` 또는 `goblins_slain`) · `data/maps/greyear_warren.json:510`

- 성공: 작은 몸 셋이 서로 기대어 있습니다. 굴 입구까지 스무 걸음을 남기고 발이 먼저 굳는 바람에, 집에 다 와서 들어가지 못한 겁니다. 주머니마다 든 회색 귀 부적은 무너진 초소의 고블린들이 차고 있던 것과 같습니다. — 켜지는 태그 [`gw_starved`](../10_World_State_and_Flags/flags_ghij.md#gw_starved)
- 실패: 작은 몸 셋이 잠든 것처럼 모여 있는데, 불을 피운 자리는 없습니다. 굴 입구가 여기서 빤히 보입니다.

**벽의 손톱 글씨** `niv_claw` — 조사 DC 10 · 칸 161,14 · 우물방 · `data/maps/greyear_warren.json:527`

- 성공: 니브가 손톱으로 쓴 글씨입니다. 「돌아온다. 다정하게 저주하러.」 그 옆에는 이 굴이 아니라 네모난 탑과 물길이 그려져 있는데, 바로 [b]칼레단 하수로[/b]입니다. 할매는 젊어서 왕도까지 훔치러 다닌 모양이군요. — 켜지는 태그 [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map), [`gw_claw_read`](../10_World_State_and_Flags/flags_ghij.md#gw_claw_read)
- 실패: 손톱으로 쓴 글과 그림이 있습니다. 글은 고블린 말이라 당신은 반도 알아보지 못합니다. 그림은 네모난 탑 밑으로 난 물길인데, 베껴 둘 만합니다. — 켜지는 태그 [`greyear_tunnel_map`](../10_World_State_and_Flags/flags_ghij.md#greyear_tunnel_map)

**우물가의 늙은 고블린** `frozen_brother` — 통찰 DC 12 · 칸 168,10 · 우물방 · `data/maps/greyear_warren.json:549`

- 성공: 늙은 고블린이 두레박을 끌어 올리다 굳었는데, 눈썹이 니브와 똑 닮았습니다. 다른 굳은 이들은 손끝부터 바스라지는데, 이 노인은 손톱 하나 상하지 않았습니다. 발등에 감긴 실 같은 뿌리가 새끼방 쪽으로 이어집니다. — 켜지는 태그 [`gw_brother_seen`](../10_World_State_and_Flags/flags_ghij.md#gw_brother_seen)
- 실패: 늙은 고블린이 물을 긷다 굳었는데, 어디선가 본 눈썹입니다. 당신의 발밑에서 실뿌리 같은 것이 밟힙니다.

**닳지 않은 새끼들** `unworn_kids` — 자연 DC 13 · 칸 264,11 · 새끼방 · `data/maps/greyear_warren.json:565`

- 성공: 술래잡기를 하다 멈춘 새끼 여덟이, 열다섯 해가 지났는데 솜털까지 그대로입니다. 발목마다 버섯 뿌리가 감겨 있고, [wave]그 뿌리가 숨을 쉽니다.[/wave] 무엇인가 이 애들의 꿈을 먹고 있습니다. 먹는 동안은 닳지 않습니다. — 켜지는 태그 [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids)
- 실패: 새끼 여덟이 놀다가 그대로 굳었는데, 귀 끝 하나 상하지 않았습니다. 당신이 발목에 감긴 버섯 뿌리를 떼려 하자 뿌리가 먼저 움찔합니다. — 켜지는 태그 [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids)

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `gw_green_dragon_chest` | 상자·담긴 물건(잠김) | 안개 드는 빈터 | 29,25 | 잠김 DC 15<br>안에 든 것: [광휘 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_radiant_resistance) ×1, [글레이브](../07_Item_and_Equipment_Database/basic_weapons_armor.md#glaive) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×240, [주문 두루마리: 악취 구름](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_stinking_cloud) ×1<br>내구 12 · AC 15 | `266` |
| `shortcut_lever` | 장치 | 버섯 숲 | 26,32 | 쓸 수 있는 조건: 꺼짐(`gw_shortcut_open`)<br>판정 운동 DC 17<br>작동 → 깃발 `gw_shortcut_open` 켬 · note {"en": "The boulder rolls away down the slope. Cold air breathes out of the dark", "ko": "바위가 비탈 아래로 굴러떨어집니다. 굴 안에서 찬 바람이 불어 나옵니다"}<br>내구 30 · AC 19 | `269` |
| `root_knot_a` | 장치 | 새끼방 | 260,10 | 판정 운동 DC 13<br>작동 → 깃발 `gw_roots_cut` 켬(gw_knots 3.0개를 모두 하면)<br>내구 30 · AC 19 | `288` |
| `root_knot_b` | 장치 | 새끼방 | 265,13 | 판정 운동 DC 13<br>작동 → 깃발 `gw_roots_cut` 켬(gw_knots 3.0개를 모두 하면)<br>내구 30 · AC 19 | `306` |
| `root_knot_c` | 장치 | 새끼방 | 270,8 | 판정 운동 DC 13<br>작동 → 깃발 `gw_roots_cut` 켬(gw_knots 3.0개를 모두 하면)<br>내구 30 · AC 19 | `324` |
| `mother_root_a` | 장치 | 어미버섯 굴 | 299,14 | 판정 운동 DC 14<br>작동 → action cap_slam · dim mother_cap · note {"en": "The Mother Cap staggers", "ko": "어미버섯이 휘청입니다"}<br>내구 30 · AC 19 | `342` |
| `mother_root_b` | 장치 | 어미버섯 굴 | 319,16 | 판정 운동 DC 14<br>작동 → action cap_slam · dim mother_cap · note {"en": "The Mother Cap staggers", "ko": "어미버섯이 휘청입니다"}<br>내구 30 · AC 19 | `360` |
| `gas_a` | 터지는 물체 | 버섯밭 계단 | 120,11 | 부서지면 반경 2칸 4d6 fire(DC 14) — 가스가 찬 버섯이 터진다<br>내구 6 · AC 10 | `378` |
| `gas_b` | 터지는 물체 | 버섯밭 계단 | 133,14 | 부서지면 반경 2칸 4d6 fire(DC 14) — 가스가 찬 버섯이 터진다<br>내구 6 · AC 10 | `388` |
| `gas_c` | 터지는 물체 | 버섯밭 계단 | 125,26 | 부서지면 반경 2칸 4d6 fire(DC 14) — 가스가 찬 버섯이 터진다<br>내구 6 · AC 10 | `398` |
| `gas_d` | 터지는 물체 | 어미버섯 굴 | 303,21 | 부서지면 반경 2칸 4d6 fire(DC 14) — 가스가 찬 버섯이 터진다<br>내구 6 · AC 10 | `408` |
| `gas_e` | 터지는 물체 | 어미버섯 굴 | 316,22 | 부서지면 반경 2칸 4d6 fire(DC 14) — 가스가 찬 버섯이 터진다<br>내구 6 · AC 10 | `418` |
| `gas_f` | 터지는 물체 | 어미버섯 굴 | 315,11 | 부서지면 반경 2칸 4d6 fire(DC 14) — 가스가 찬 버섯이 터진다<br>내구 6 · AC 10 | `428` |
| `terrace_chest` | 상자·담긴 물건(잠김) | 버섯밭 계단 | 136,4 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2, [홀씨 병](../07_Item_and_Equipment_Database/item_gear.md#spore_flask) ×2<br>정해진 전리품: [가시덤불 시미터](../07_Item_and_Equipment_Database/magic_weapons.md#briar_scimitar)<br>내구 12 · AC 15 | `439` |
| `terrace_crate` | 상자·담긴 물건 | 버섯밭 계단 | 104,31 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 8 · AC 15 | `449` |
| `gallery_chest` | 상자·담긴 물건(잠김) | 숨구멍 갱도 | 236,7 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [홀씨 병](../07_Item_and_Equipment_Database/item_gear.md#spore_flask) ×2, [홀씨 방독면](../07_Item_and_Equipment_Database/magic_accessories.md#spore_mask) ×1<br>정해진 전리품: [가시껍질 방패](../07_Item_and_Equipment_Database/magic_armor.md#thornbark_shield)<br>내구 12 · AC 15 | `452` |
| `well_box` | 상자·담긴 물건(잠김) | 우물방 | 173,16 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×75, [회색 귀 부적](../07_Item_and_Equipment_Database/magic_accessories.md#greyear_charm) ×1<br>내구 12 · AC 15 | `464` |
| `wood_crate` | 상자·담긴 물건 | 버섯 숲 | 41,16 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×22, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `474` |

그 밖에 부술 수 있기만 한 물체 1개(목록은 maps.json).

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 옛 굴로 들어가기 | 버섯 숲으로 나가기 | 굴 입구 | 버섯 숲 30,11 | 버섯밭 계단 101,7 | 항상 |
| 무너진 숨구멍으로 내려가기 | 땅 위로 오르기 | 밧줄 | (이름 없는 구역 `vent_sink`) 12,26 | 숨구멍 갱도 197,10 | 항상 |
| 지름길로 들어가기 | 지름길로 나가기 | 굴 입구 | 구역 밖 28,35 | 우물방 175,10 | 항상 |
| 우물방으로 | 버섯밭 계단으로 | 굴 입구 | 버섯밭 계단 100,31 | 우물방 158,12 | 항상 |
| 우물방 천장 틈으로 내려가기 | 숨구멍 갱도로 오르기 | 굴 입구 | 숨구멍 갱도 236,13 | 우물방 167,5 | 항상 |
| 새끼방으로 | 우물방으로 | 굴 입구 | 우물방 166,18 | 새끼방 264,16 | 항상 |
| 뿌리 굴을 따라가기 | 새끼방으로 돌아가기 | 굴 입구 | 새끼방 272,11 | 어미버섯 굴 308,30 | 항상 |

## 숨은 것과 함정

- 함정 `puff_a` 칸 204,9 — 발견 DC 14, 해체 DC 14, 내성 건강 DC 14, 3d6 poison
- 함정 `puff_b` 칸 212,10 — 발견 DC 14, 해체 DC 14, 내성 건강 DC 14, 3d6 poison
- 함정 `puff_c` 칸 216,13 — 발견 DC 14, 해체 DC 14, 내성 건강 DC 14, 3d6 poison
- 함정 `puff_d` 칸 224,13 — 발견 DC 14, 해체 DC 14, 내성 건강 DC 14, 3d6 poison
- 함정 `puff_e` 칸 227,7 — 발견 DC 14, 해체 DC 14, 내성 건강 DC 14, 3d6 poison
- 판정으로만 드러나는 단서: 숨 쉬는 구멍(생존 DC 12) → `gw_vent_rhythm`
- 판정으로만 드러나는 단서: 굶어 쓰러진 자리(의학 DC 11) → `gw_starved`
- 판정으로만 드러나는 단서: 벽의 손톱 글씨(조사 DC 10) → `greyear_tunnel_map`, `gw_claw_read`
- 판정으로만 드러나는 단서: 우물가의 늙은 고블린(통찰 DC 12) → `gw_brother_seen`
- 판정으로만 드러나는 단서: 닳지 않은 새끼들(자연 DC 13) → `gw_know_kids`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`gw_shortcut_open`](../10_World_State_and_Flags/flags_ghij.md#gw_shortcut_open) | break | {"object": "shortcut_boulder"} | `data/maps/greyear_warren.json:766` |
| 깃발이 켜지면 [`gw_heard_mother`](../10_World_State_and_Flags/flags_ghij.md#gw_heard_mother) | 지도 표시 | 어미버섯 {"cell": [308.0, 16.0]} | `data/maps/greyear_warren.json:767` |
| 깃발이 켜지면 [`gw_know_kids`](../10_World_State_and_Flags/flags_ghij.md#gw_know_kids) | 지도 표시 | 굳은 새끼들 {"cell": [265.0, 11.0]} | `data/maps/greyear_warren.json:768` |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) | 사라짐: 회색귀 두목 그루샥 ×2 |
| [`dead_pib`](../10_World_State_and_Flags/flags_def.md#dead_pib) | 사라짐: 잠든 채 걷는 핍; 사라짐: 핍 |
| [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) | 나타남: 회색귀 두목 그루샥 ×2 |
| [`goblins_scattered`](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered) | 나타남: 굴에 돌아온 망령 ×4 |
| [`goblins_slain`](../10_World_State_and_Flags/flags_ghij.md#goblins_slain) | 나타남: 굴에 돌아온 망령 ×4 |
| [`gw_grushak_guides`](../10_World_State_and_Flags/flags_ghij.md#gw_grushak_guides) | 사라짐: 회색귀 두목 그루샥; 나타남: 회색귀 두목 그루샥 |
| [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) | 사라짐: 잠든 채 걷는 핍; 나타남: 핍; 사라짐: 장면 인물 kid_0; 나타남: 장면 인물 kid_safe_0; 사라짐: 장면 인물 kid_1; 나타남: 장면 인물 kid_safe_1; 사라짐: 장면 인물 kid_2; 나타남: 장면 인물 kid_safe_2; 사라짐: 장면 인물 kid_3; 나타남: 장면 인물 kid_safe_3; 사라짐: 장면 인물 kid_4; 나타남: 장면 인물 kid_safe_4; 사라짐: 장면 인물 kid_5; 나타남: 장면 인물 kid_safe_5; 사라짐: 장면 인물 kid_6; 나타남: 장면 인물 kid_safe_6; 사라짐: 장면 인물 kid_7; 나타남: 장면 인물 kid_safe_7 |
| [`gw_mother_asleep`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_asleep) | 사라짐: 어미버섯; 사라짐: 버섯 걸음이 ×2 |
| [`gw_mother_spared`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_spared) | 사라짐: 버섯 걸음이 ×2 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [gw_grushak](../04_Dialogue_Database/gw_grushak.md) | 의 회색귀 두목 그루샥에게 말 걸기(칸 34,18) — `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`) |
| 대화 | [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) | 의 회색귀 두목 그루샥에게 말 걸기(칸 170,12) — `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) |
| 대화 | [gw_mother](../04_Dialogue_Database/gw_mother.md) | 의 어미버섯에게 말 걸기(칸 308,12) — 꺼짐(`gw_mother_asleep`); 구역 진입:  구역 「어미버섯 굴」(`mother_cap`) · 필요한 인물 `mother_cap` — 꺼짐(`gw_mother_asleep`) 그리고 꺼짐(`gw_mother_spared`) 그리고 꺼짐(`gw_mother_burned`) |
| 대화 | [gw_pib](../04_Dialogue_Database/gw_pib.md) | 의 잠든 채 걷는 핍에게 말 걸기(칸 262,14) — 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) |
| 대화 | [gw_pib_after](../04_Dialogue_Database/gw_pib_after.md) | 의 핍에게 말 걸기(칸 163,11) — `gw_kids_moved` 그리고 꺼짐(`dead_pib`) |
| 컷신 | [greyear_warren_arrive](../06_Event_Database/cutscenes.md#greyear_warren_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) | 퀘스트 시작 |
| [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) | 퀘스트 단계 brother, 퀘스트 단계 cleared (완료), 퀘스트 단계 end_resettled (완료), 퀘스트 단계 end_sold (완료), 퀘스트 단계 grushak_waits, 퀘스트 단계 map, 퀘스트 단계 resettled, 퀘스트 단계 starved, 퀘스트 시작 |
| [어미버섯](../05_Quest_Database/sq_mother_cap.md) | 퀘스트 단계 asleep (완료), 퀘스트 단계 burned_lost (완료), 퀘스트 단계 burned_safe (완료), 퀘스트 단계 kids, 퀘스트 단계 moved, 퀘스트 단계 roots, 퀘스트 단계 spared (완료), 퀘스트 단계 three, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가시껍질 방패](../07_Item_and_Equipment_Database/magic_armor.md#thornbark_shield) | 정해진 상자 `gallery_chest` |
| [가시덤불 시미터](../07_Item_and_Equipment_Database/magic_weapons.md#briar_scimitar) | 정해진 상자 `terrace_chest` |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 회색귀 두목 그루샥 2명(총 ×2)<br>시체 — 잠든 채 걷는 핍 `pib` — 조건: 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`)<br>시체 — 핍 `pib_well` — 조건: `gw_kids_moved` 그리고 꺼짐(`dead_pib`) |
| [광휘 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_radiant_resistance) | 물체·상자 `gw_green_dragon_chest`(잠김 DC 15) |
| [균사 가죽 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#mycelial_leather) | 이름 있는 전리품 — 어미버섯 `mother_cap` — 조건: 꺼짐(`gw_mother_asleep`) |
| [그루샥의 악수](../07_Item_and_Equipment_Database/magic_accessories.md#grushaks_grip) | 대화 [gw_grushak_well/moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) 선택지 1 |
| [글레이브](../07_Item_and_Equipment_Database/basic_weapons_armor.md#glaive) | 물체·상자 `gw_green_dragon_chest`(잠김 DC 15) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `gw_green_dragon_chest`(잠김 DC 15) ×240<br>물체·상자 `terrace_chest`(잠김 DC 15) ×140<br>물체·상자 `terrace_crate` ×35<br>물체·상자 `gallery_chest`(잠김 DC 10) ×120<br>물체·상자 `well_box`(잠김 DC 15) ×75<br>물체·상자 `wood_crate` ×22<br>시체 — 회색귀 두목 그루샥 `grushak` ×5 — 조건: `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`)<br>시체 — 잠든 채 걷는 핍 `pib` ×3 — 조건: 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`)<br>시체 — 핍 `pib_well` ×2 — 조건: `gw_kids_moved` 그리고 꺼짐(`dead_pib`) |
| [꿈의 갓](../07_Item_and_Equipment_Database/magic_accessories.md#dreaming_cap) | 대화 [gw_mother/spare](../04_Dialogue_Database/gw_mother.md#node-spare) 선택지 1 |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 잠든 채 걷는 핍 `pib` — 조건: 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`)<br>시체 — 핍 `pib_well` — 조건: `gw_kids_moved` 그리고 꺼짐(`dead_pib`) |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 회색귀 두목 그루샥 2명(총 ×2) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 젊은 녹룡 `gw_green_dragon_0` |
| [바실리스크 기름](../07_Item_and_Equipment_Database/item_potion.md#basilisk_oil) | 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `terrace_crate`<br>물체·상자 `wood_crate` |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 굴에 돌아온 망령 2명(총 ×3) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `terrace_chest`(잠김 DC 15) ×2<br>대화 [gw_pib/carry](../04_Dialogue_Database/gw_pib.md#node-carry) 선택지 1 |
| [소갈비 구이](../07_Item_and_Equipment_Database/item_food.md#grilled_ox_ribs) | 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 핍 `pib_well` — 조건: `gw_kids_moved` 그리고 꺼짐(`dead_pib`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 굴에 돌아온 망령 `shade_1` — 조건: (`goblins_slain` 또는 `goblins_scattered`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 회색귀 두목 그루샥 2명(총 ×2) |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 굴에 돌아온 망령 `shade_2` — 조건: (`goblins_slain` 또는 `goblins_scattered`) |
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 시체 — 젊은 녹룡 `gw_green_dragon_0` |
| [이상한 남은 음식](../07_Item_and_Equipment_Database/item_food.md#odd_leftovers) | 시체 — 잠든 채 걷는 핍 `pib` — 조건: 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 굴에 돌아온 망령 `shade_1` — 조건: (`goblins_slain` 또는 `goblins_scattered`) |
| [주문 두루마리: 악취 구름](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_stinking_cloud) | 물체·상자 `gw_green_dragon_chest`(잠김 DC 15) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`)<br>시체 — 젊은 녹룡 `gw_green_dragon_0` ×3 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 시체 — 회색귀 두목 그루샥 `grushak_well` — 조건: `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 어미버섯 `mother_cap` ×2 — 조건: 꺼짐(`gw_mother_asleep`)<br>시체 — 버섯 걸음이 6명(총 ×7)<br>시체 — 굴에 돌아온 망령 `shade_1` — 조건: (`goblins_slain` 또는 `goblins_scattered`)<br>시체 — 홀씨 피리꾼 2명(총 ×3)<br>증원 시체 — 버섯 걸음이(조우 `gw_mother`)<br>증원 시체 — 버섯 걸음이(조우 `gw_warren`) |
| [홀씨 방독면](../07_Item_and_Equipment_Database/magic_accessories.md#spore_mask) | 물체·상자 `gallery_chest`(잠김 DC 10) |
| [홀씨 병](../07_Item_and_Equipment_Database/item_gear.md#spore_flask) | 물체·상자 `terrace_chest`(잠김 DC 15) ×2<br>물체·상자 `gallery_chest`(잠김 DC 10) ×2 |
| [홀씨 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#spore_staff) | 대화 [gw_mother/sleep](../04_Dialogue_Database/gw_mother.md#node-sleep) 선택지 1 |
| [회색 귀 부적](../07_Item_and_Equipment_Database/magic_accessories.md#greyear_charm) | 물체·상자 `well_box`(잠김 DC 15) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `terrace_crate` ×2<br>시체 — 잠든 채 걷는 핍 `pib` — 조건: 꺼짐(`gw_kids_moved`) 그리고 꺼짐(`dead_pib`) |
