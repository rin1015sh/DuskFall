# 숯굽는 숲 (charcoal_wood)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Charcoal Wood |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 132×54칸(층·굴 자리 포함, 바깥 60×54) |
| 권장 레벨 | 4(진행표 레벨 4, 경험치 배율 0.9) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/charcoal_wood.json` |
| 기획 메모(원본 note_ko) | 1막 곁 지역(60×54, 3~4레벨) — 남쪽 숲길(2) → 숯마당(2, 가마 넷) → 서북 말뚝 울타리 진영(3, 홉고블린 부대) · 동북 통나무 비탈(6, 오우거) · 동쪽 늑대 웅덩이(1, 워그) · 서쪽 도랑(0, 진영 뒤와 숯광으로 이어지는 몰래 길). 숯광(굴)에 갇힌 가족. |

## 배치도

![숯굽는 숲 배치도](images/charcoal_wood.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 언덕길로 [29, 52] | [언덕길](../02_World_and_Maps/ember_road.md) | `charcoal_entry` | 조건 없음(항상) | `data/maps/charcoal_wood.json:297` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md) | 숯굽는 숲으로 | 조건 없음(항상) |

## 안의 장소

### 놀들의 먹이터

`cw_gnolls` · 구역 · `data/maps/charcoal_wood.json:11`

- 적: 놀 전사 ×4
- 살펴볼 것: 반쯤 먹힌 썰매 소(생존 DC 10)
- 물체·장치: 상자·담긴 물건 2개(`cw_gnolls_crate`, `ditch_bag`)
- 사건: 조우 `cw_gnolls`

### 숯광

`coal_cellar` · 층·지하·굴 · 어두움 · `data/maps/charcoal_wood.json:12`

- 사람: [마고의 남편 루드](../03_NPC_Database/rud.md) (꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`)); [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md) (꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`))
- 드나드는 길: 흙에 가려진 구멍으로; 숯광 뚜껑을 열고 내려가기

### 숯마당

`kiln_yard` · 구역 · 이동 지점 숯마당 · `data/maps/charcoal_wood.json:13`

- 사람: [숯막 주인 마고](../03_NPC_Database/cw_mago.md) (꺼짐(`dead_cw_mago`)); [숯쟁이 벤노](../03_NPC_Database/charcoal_wood__benno.md); [마고의 남편 루드](../03_NPC_Database/rud.md) ((`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`)); [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md) (`cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`)); [토비](../03_NPC_Database/charcoal_wood__tobi_home.md) (`cw_tobi_home`); [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md) (꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`)); [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md) (`cw_ogre_ally`)
- 살펴볼 것: 흰 연기가 오르는 가마(자연 DC 10), 푸른 연기가 오르는 가마(자연 DC 10), 누런 연기가 오르는 가마(자연 DC 10), 연기가 없는 가마(감지 DC 11)
- 물체·장치: 장치 3개(`kiln_a`, `kiln_c`, `kiln_d`); 상자·담긴 물건 1개(`kiln_b`)
- 사건: 조우 `cw_yard`

### 말뚝 진영

`war_camp` · 구역 · `data/maps/charcoal_wood.json:14`

- 사람: [카락 검은손](../03_NPC_Database/cw_captain.md) (꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`)); [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md) (꺼짐(`cw_drove`)); [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md) (꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`)); [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md) (꺼짐(`cw_drove`))
- 살펴볼 것: 숯을 실은 썰매(조사 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`captain_chest`); 상자·담긴 물건 1개(`camp_stores`)
- 드나드는 길: 울타리 틈으로 기어들기; 숯광 뚜껑을 열고 내려가기
- 사건: 조우 `cw_camp`

### 통나무 비탈

`log_slope` · 구역 · `data/maps/charcoal_wood.json:15`

- 사람: [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md) (꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`))
- 물체·장치: 상자·담긴 물건 1개(`slope_crate`); 굴릴 수 있는 바위 2개(`log_roll_a`, `log_roll_b`); 부수면 일이 생기는 물체 2개(`log_peg_a`, `log_peg_b`)

### 늑대 웅덩이

`worg_hollow` · 구역 · `data/maps/charcoal_wood.json:16`

- 적: 워그 ×3
- 사건: 조우 `cw_hollow`

### (이름 없는 구역 west_ditch)

`west_ditch` · 구역 · `data/maps/charcoal_wood.json:17`

- 적: 놀 전사 ×1
- 살펴볼 것: 새로 덮은 흙(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`ditch_bag`)
- 드나드는 길: 울타리 틈으로 기어들기; 흙에 가려진 구멍으로

### 그 밖의 자리

`_outside` · 나머지

- 사람: [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md) (꺼짐(`cw_drove`))
- 살펴볼 것: 진흙의 큰 발자국(생존 DC 11)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [숯막 주인 마고](../03_NPC_Database/cw_mago.md) | 숯마당 | 30,30 | cw_burners | 꺼짐(`dead_cw_mago`) | [cw_mago](../04_Dialogue_Database/cw_mago.md) | `30` |
| [숯쟁이 벤노](../03_NPC_Database/charcoal_wood__benno.md) | 숯마당 | 24,32 | cw_burners | 항상 | [cw_benno](../04_Dialogue_Database/cw_benno.md) | `53` |
| [마고의 남편 루드](../03_NPC_Database/rud.md) | 숯광 | 111,9 | cw_burners | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`) | [cw_rud](../04_Dialogue_Database/cw_rud.md) | `73` |
| [마고의 남편 루드](../03_NPC_Database/rud.md) | 숯마당 | 32,31 | cw_burners | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`) | [cw_rud](../04_Dialogue_Database/cw_rud.md) | `86` |
| [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md) | 숯마당 | 39,31 | cw_burners | `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`) | [cw_tobi](../04_Dialogue_Database/cw_tobi.md) | `99` |
| [토비](../03_NPC_Database/charcoal_wood__tobi_home.md) | 숯마당 | 29,31 | cw_burners | `cw_tobi_home` | [cw_tobi](../04_Dialogue_Database/cw_tobi.md) | `111` |
| [카락 검은손](../03_NPC_Database/cw_captain.md) | 말뚝 진영 | 15,13 | cw_band | 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | [cw_captain](../04_Dialogue_Database/cw_captain.md) | `123` |
| [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md) | 구역 밖 | 19,22 | cw_band | 꺼짐(`cw_drove`) | [cw_gate](../04_Dialogue_Database/cw_gate.md) | `135` |
| [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md) | 말뚝 진영 | 18,12 | cw_band | 꺼짐(`cw_drove`) | [cw_guard](../04_Dialogue_Database/cw_guard.md) | `146` |
| [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md) | 말뚝 진영 | 22,14 | cw_band | 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`) | [cw_guard](../04_Dialogue_Database/cw_guard.md) | `157` |
| [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md) | 숯마당 | 36,33 | cw_band | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) | [cw_guard](../04_Dialogue_Database/cw_guard.md) | `168` |
| [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md) | 숯광 | 121,11 | cw_band | 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`) | [cw_jailer](../04_Dialogue_Database/cw_jailer.md) | `179` |
| [통나무 끄는 오우거](../03_NPC_Database/charcoal_wood__cw_ogre.md) | 통나무 비탈 | 44,12 | cw_ogre | 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`) | [cw_ogre](../04_Dialogue_Database/cw_ogre.md) | `190` |
| [뭉치](../03_NPC_Database/charcoal_wood__cw_ogre_friend.md) | 숯마당 | 34,35 | cw_burners | `cw_ogre_ally` | [cw_ogre](../04_Dialogue_Database/cw_ogre.md) | `201` |
| [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md) | 말뚝 진영 | 21,9 | cw_band | 꺼짐(`cw_drove`) | [cw_sewer](../04_Dialogue_Database/cw_sewer.md) | `215` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `held_0` | — | 숯광 | 109,12 | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| `held_1` | — | 숯광 | 113,12 | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| `held_2` | — | 숯광 | 115,8 | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| `held_3` | — | 숯광 | 112,6 | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| `back_0` | — | 숯마당 | 33,33 | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) |
| `back_1` | — | 숯마당 | 34,32 | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) |
| `back_2` | — | 숯마당 | 26,34 | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 놀들의 먹이터 | 놀 전사 (`gnoll_warrior`) | 4 | 항상 | — | `20` |
| 늑대 웅덩이 | 워그 (`worg`) | 3 | 항상 | — | `211` |

### 조우 덧붙임(증원·정예·전리품)

**cw_camp** 구역 「말뚝 진영」 `data/content/regions/charcoal_wood_encounters.json:5`

- 3라운드 증원(난이도 hard 이상, `cw_captain`가 살아 있으면): 홉고블린 전사 ×1 — 예고 「카락이 뿔나팔을 붑니다. 카락을 쓰러뜨리지 않으면 정찰병이 돌아옵니다」 → 「정찰 나갔던 병사가 문으로 뛰어듭니다」

**cw_yard** 구역 「숯마당」 `data/content/regions/charcoal_wood_encounters.json:6`


**cw_hollow** 구역 「늑대 웅덩이」 `data/content/regions/charcoal_wood_encounters.json:7`


**cw_gnolls** 구역 「놀들의 먹이터」 `data/content/regions/wild_encounters.json:11`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 놀들의 먹이터(`cw_gnolls`), 숯마당(`kiln_yard`), 말뚝 진영(`war_camp`), 늑대 웅덩이(`worg_hollow`)

## 살펴보기

**반쯤 먹힌 썰매 소** `cw_gnolls_sign` — 생존 DC 10 · 칸 10,41 · 놀들의 먹이터 · `data/maps/charcoal_wood.json:405`

- 성공: 멍에가 아직 목에 걸려 있습니다. 끌던 썰매에는 숯이 그대로 실려 있고, 고삐 끝은 잘린 것이 아니라 씹혀 있습니다.
- 실패: 썰매 앞에 소가 쓰러져 있습니다. 파리 떼 때문에 가까이 들여다볼 수가 없습니다.

**흰 연기가 오르는 가마** `smoke_white` — 자연 DC 10 · 칸 21,31 · 숯마당 · `data/maps/charcoal_wood.json:407`

- 성공: 연기가 희고 축축합니다. 나무에서 아직 물이 빠지는 중입니다. 지금 헐면 바람이 들어가 통째로 타오를 것입니다.
- 실패: 가마에서 흰 연기가 뭉게뭉게 오릅니다. 가까이 가면 얼굴이 축축해집니다.

**푸른 연기가 오르는 가마** `smoke_blue` — 자연 DC 10 · 칸 27,28 · 숯마당 · `data/maps/charcoal_wood.json:422`

- 성공: 연기가 가늘고 푸릅니다. 다 익은 가마입니다. 숯쟁이라면 오늘 안에 헐 것입니다. 옆면의 흙은 한 번 파냈다가 다시 덮은 자리입니다.
- 실패: 가느다란 푸른 연기 한 줄이 곧게 올라갑니다. 다른 가마보다 조용합니다.

**누런 연기가 오르는 가마** `smoke_yellow` — 자연 DC 10 · 칸 34,28 · 숯마당 · `data/maps/charcoal_wood.json:437`

- 성공: 연기가 누렇고 맵습니다. 반쯤 익은 가마입니다. 하루는 더 두어야 합니다. 급하게 헐었다가 눈썹을 잃은 숯쟁이 이야기는 어디에나 있습니다.
- 실패: 누런 연기가 낮게 깔립니다. 눈이 맵습니다.

**연기가 없는 가마** `smoke_none` — 감지 DC 11 · 칸 39,32 · 숯마당 · `data/maps/charcoal_wood.json:452`

- 성공: 이 가마만 식어 있습니다. 바람구멍에 귀를 대자 [whisper]작은 코골이 소리[/whisper]가 납니다.
- 실패: 이 가마만 식어 있습니다. 바람구멍 둘레의 흙에 작은 손자국이 찍혀 있습니다.

**숯을 실은 썰매** `sled_mittens` — 조사 DC 11 · 칸 22,18 · 말뚝 진영 · `data/maps/charcoal_wood.json:464`

- 성공: 숯 자루 사이마다 털실 벙어리장갑이 끼어 있습니다. 손가락 네 개짜리, 어른 손바닥 반만 한 장갑입니다. 마흔 켤레쯤 됩니다. 전쟁에 쓸 물건은 아닙니다. — 켜지는 태그 [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens)
- 실패: 숯 자루가 높이 쌓여 있습니다. 썰매 날이 넓습니다. 눈밭을 멀리 갈 썰매입니다.

**진흙의 큰 발자국** `worg_tracks` — 생존 DC 11 · 칸 42,42 · 구역 밖 · `data/maps/charcoal_wood.json:480`

- 성공: 늑대보다 두 배는 큰 발자국 셋이 웅덩이를 돕니다. 사람 신발 자국 하나가 웅덩이로 들어갔는데, 나온 자국은 없습니다. 바람은 웅덩이에서 이쪽으로 붑니다. 지금은 냄새를 들키지 않을 것입니다.
- 실패: 늑대 발자국인데, 너무 큽니다.

**새로 덮은 흙** `ditch_dirt` — 감지 DC 12 · 칸 6,28 · (이름 없는 구역 `west_ditch`) · `data/maps/charcoal_wood.json:495`

- 성공: 도랑 벽에 흙을 새로 덮은 자리가 있습니다. 안쪽에서 바람이 새어 나옵니다. 숯 냄새와, [whisper]사람들이 숨죽인 소리[/whisper]가 섞여 있습니다.
- 실패: 도랑 벽의 흙이 한 군데만 젖지 않았습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `cw_gnolls_crate` | 상자·담긴 물건 | 놀들의 먹이터 | 13,36 | 안에 든 것: [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) ×2, [도리깨](../07_Item_and_Equipment_Database/basic_weapons_armor.md#flail) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×34, [모닝스타](../07_Item_and_Equipment_Database/basic_weapons_armor.md#morningstar) ×1<br>내구 8 · AC 15 | `302` |
| `kiln_a` | 장치 | 숯마당 | 21,29 | 작동 → note {"en": "Air rushes in, and the whole kiln belches fire", "ko": "바람이 들어가자 가마가 통째로 불길을 토한다"} · 표면 fire<br>작동 → 깃발 `cw_kiln_burst` 켬<br>내구 30 · AC 19 | `304` |
| `kiln_b` | 상자·담긴 물건 | 숯마당 | 27,26 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35, [숯 한 덩이](../07_Item_and_Equipment_Database/item_misc.md#lump_of_coal) ×2, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>내구 30 · AC 12 | `321` |
| `kiln_c` | 장치 | 숯마당 | 34,26 | 작동 → note {"en": "The half-made charcoal bursts into flame", "ko": "덜 익은 숯이 확 타오른다"} · 표면 fire<br>작동 → 깃발 `cw_kiln_burst` 켬<br>내구 30 · AC 19 | `332` |
| `kiln_d` | 장치 | 숯마당 | 39,30 | 작동 → 깃발 `cw_kiln_cold` 켬 · note {"en": "A sooty face looks up at you from inside the cold kiln", "ko": "식은 가마 안에서 까만 얼굴 하나가 당신을 올려다본다"}<br>내구 30 · AC 19 | `349` |
| `captain_chest` | 상자·담긴 물건(잠김) | 말뚝 진영 | 12,16 | 잠김 DC 15<br>안에 든 것: [인간형 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_humanoid_slaying) ×1, [잔혹함의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_viciousness) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×55, [재앙의 기름](../07_Item_and_Equipment_Database/item_gear.md#oil_of_bane) ×1<br>내구 12 · AC 15 | `368` |
| `camp_stores` | 상자·담긴 물건 | 말뚝 진영 | 24,9 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×8, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2<br>내구 8 · AC 15 | `378` |
| `slope_crate` | 상자·담긴 물건 | 통나무 비탈 | 53,11 | 안에 든 것: [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `379` |
| `ditch_bag` | 상자·담긴 물건 | 놀들의 먹이터 | 4,40 | 안에 든 것: [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14<br>내구 8 · AC 15 | `380` |
| `log_roll_a` | 굴릴 수 있는 바위 | 통나무 비탈 | 41,17 | 굴리면 3d6 bludgeoning(내성 민첩 DC 12, 최대 16칸)<br>내구 30 · AC 12 | `382` |
| `log_roll_b` | 굴릴 수 있는 바위 | 통나무 비탈 | 44,17 | 굴리면 3d6 bludgeoning(내성 민첩 DC 12, 최대 16칸)<br>내구 30 · AC 12 | `392` |
| `log_peg_a` | 부수면 일이 생기는 물체 | 통나무 비탈 | 42,17 | 부수면 → 굴러가는 바위 log_roll_a<br>내구 5 · AC 11 | `401` |
| `log_peg_b` | 부수면 일이 생기는 물체 | 통나무 비탈 | 45,17 | 부수면 → 굴러가는 바위 log_roll_b<br>내구 5 · AC 11 | `402` |

그 밖에 부술 수 있기만 한 물체 1개(목록은 maps.json).

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 울타리 틈으로 기어들기 | 울타리 틈으로 빠져나가기 | 밧줄 | (이름 없는 구역 `west_ditch`) 7,12 | 말뚝 진영 11,12 | 항상 |
| 흙에 가려진 구멍으로 | 도랑으로 | 굴 입구 | (이름 없는 구역 `west_ditch`) 4,26 | 숯광 108,10 | 항상 |
| 숯광 뚜껑을 열고 내려가기 | 진영으로 | 굴 입구 | 말뚝 진영 13,9 | 숯광 126,9 | 항상 |

## 숨은 것과 함정

- 판정으로만 드러나는 단서: 숯을 실은 썰매(조사 DC 11) → `cw_mittens`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| 말뚝 진영 | cw_band | (`cw_let_in` 또는 `cw_deal` 또는 `cw_drove`) | 거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다. |

## 상태 변화

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal) | 사라짐: 마고의 남편 루드; 나타남: 마고의 남편 루드; 사라짐: 숯마당 병사; 사라짐: 조는 간수 보름; 사라짐: 장면 인물 held_0; 사라짐: 장면 인물 held_1; 사라짐: 장면 인물 held_2; 사라짐: 장면 인물 held_3; 나타남: 장면 인물 back_0; 나타남: 장면 인물 back_1; 나타남: 장면 인물 back_2 |
| [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) | 사라짐: 마고의 남편 루드; 나타남: 마고의 남편 루드; 사라짐: 카락 검은손; 사라짐: 문지기 우그; 사라짐: 숯을 세는 병사; 사라짐: 진영을 지키는 병사; 사라짐: 숯마당 병사; 사라짐: 조는 간수 보름; 사라짐: 바느질하는 고블린 니트; 사라짐: 장면 인물 held_0; 사라짐: 장면 인물 held_1; 사라짐: 장면 인물 held_2; 사라짐: 장면 인물 held_3; 나타남: 장면 인물 back_0; 나타남: 장면 인물 back_1; 나타남: 장면 인물 back_2 |
| [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) | 사라짐: 마고의 남편 루드; 나타남: 마고의 남편 루드; 사라짐: 조는 간수 보름; 사라짐: 장면 인물 held_0; 사라짐: 장면 인물 held_1; 사라짐: 장면 인물 held_2; 사라짐: 장면 인물 held_3; 나타남: 장면 인물 back_0; 나타남: 장면 인물 back_1; 나타남: 장면 인물 back_2 |
| [`cw_kiln_cold`](../10_World_State_and_Flags/flags_abc.md#cw_kiln_cold) | 나타남: 가마 속의 아이 토비 |
| [`cw_ogre_ally`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_ally) | 사라짐: 통나무 끄는 오우거; 나타남: 뭉치 |
| [`cw_ogre_gone`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_gone) | 사라짐: 통나무 끄는 오우거 |
| [`cw_ogre_rampage`](../10_World_State_and_Flags/flags_abc.md#cw_ogre_rampage) | 사라짐: 진영을 지키는 병사 |
| [`cw_tobi_home`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_home) | 사라짐: 가마 속의 아이 토비; 나타남: 토비 |
| [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) | 나타남: 마고의 남편 루드; 사라짐: 카락 검은손; 사라짐: 장면 인물 held_0; 사라짐: 장면 인물 held_1; 사라짐: 장면 인물 held_2; 사라짐: 장면 인물 held_3; 나타남: 장면 인물 back_0; 나타남: 장면 인물 back_1; 나타남: 장면 인물 back_2 |
| [`dead_cw_mago`](../10_World_State_and_Flags/flags_def.md#dead_cw_mago) | 사라짐: 숯막 주인 마고 |
| [`dead_rud`](../10_World_State_and_Flags/flags_def.md#dead_rud) | 사라짐: 마고의 남편 루드 ×2 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [cw_benno](../04_Dialogue_Database/cw_benno.md) | 의 숯쟁이 벤노에게 말 걸기(칸 24,32) |
| 대화 | [cw_captain](../04_Dialogue_Database/cw_captain.md) | 의 카락 검은손에게 말 걸기(칸 15,13) — 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| 대화 | [cw_gate](../04_Dialogue_Database/cw_gate.md) | 의 문지기 우그에게 말 걸기(칸 19,22) — 꺼짐(`cw_drove`) |
| 대화 | [cw_guard](../04_Dialogue_Database/cw_guard.md) | 의 숯을 세는 병사에게 말 걸기(칸 18,12) — 꺼짐(`cw_drove`); 의 진영을 지키는 병사에게 말 걸기(칸 22,14) — 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`); 의 숯마당 병사에게 말 걸기(칸 36,33) — 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) |
| 대화 | [cw_jailer](../04_Dialogue_Database/cw_jailer.md) | 의 조는 간수 보름에게 말 걸기(칸 121,11) — 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`) |
| 대화 | [cw_mago](../04_Dialogue_Database/cw_mago.md) | 의 숯막 주인 마고에게 말 걸기(칸 30,30) — 꺼짐(`dead_cw_mago`) |
| 대화 | [cw_ogre](../04_Dialogue_Database/cw_ogre.md) | 의 통나무 끄는 오우거에게 말 걸기(칸 44,12) — 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`); 의 뭉치에게 말 걸기(칸 34,35) — `cw_ogre_ally` |
| 대화 | [cw_rud](../04_Dialogue_Database/cw_rud.md) | 의 마고의 남편 루드에게 말 걸기(칸 111,9) — 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`); 의 마고의 남편 루드에게 말 걸기(칸 32,31) — (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`) |
| 대화 | [cw_sewer](../04_Dialogue_Database/cw_sewer.md) | 의 바느질하는 고블린 니트에게 말 걸기(칸 21,9) — 꺼짐(`cw_drove`) |
| 대화 | [cw_tobi](../04_Dialogue_Database/cw_tobi.md) | 의 가마 속의 아이 토비에게 말 걸기(칸 39,31) — `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`); 의 토비에게 말 걸기(칸 29,31) — `cw_tobi_home` |
| 대화 | [st_back_a](../04_Dialogue_Database/st_back_a.md) | 그 자리의 사람에게 말 걸기(칸 33,33) — (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`); 그 자리의 사람에게 말 걸기(칸 34,32) — (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) |
| 대화 | [st_back_b](../04_Dialogue_Database/st_back_b.md) | 그 자리의 사람에게 말 걸기(칸 26,34) — (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) |
| 대화 | [st_held_a](../04_Dialogue_Database/st_held_a.md) | 그 자리의 사람에게 말 걸기(칸 109,12) — 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); 그 자리의 사람에게 말 걸기(칸 113,12) — 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| 대화 | [st_held_b](../04_Dialogue_Database/st_held_b.md) | 그 자리의 사람에게 말 걸기(칸 115,8) — 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`); 그 자리의 사람에게 말 걸기(칸 112,6) — 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| 컷신 | [charcoal_wood_arrive](../06_Event_Database/cutscenes.md#charcoal_wood_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 퀘스트 단계 deal, 퀘스트 단계 done_deal (완료), 퀘스트 단계 done_drove (완료), 퀘스트 단계 done_slain (완료), 퀘스트 단계 drove, 퀘스트 단계 freed, 퀘스트 단계 lost (실패), 퀘스트 단계 mago, 퀘스트 단계 mittens, 퀘스트 단계 slain, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가마불 전투도끼](../07_Item_and_Equipment_Database/magic_weapons.md#kiln_battleaxe) | 이름 있는 전리품 — 카락 검은손 `cw_captain` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 마고의 남편 루드 `rud` — 조건: 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`) |
| [게 집게발](../07_Item_and_Equipment_Database/item_food.md#crab_claws) | 시체 — 문지기 우그 `cw_gate` — 조건: 꺼짐(`cw_drove`) |
| [경량 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_hammer) | 시체 — 문지기 우그 `cw_gate` — 조건: 꺼짐(`cw_drove`)<br>시체 — 조는 간수 보름 `cw_jailer` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`) |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`) |
| [고추냉이 한 묶음](../07_Item_and_Equipment_Database/item_food.md#bunch_of_horseradish) | 시체 — 조는 간수 보름 `cw_jailer` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 숯쟁이 벤노 `benno`<br>품·시체 — 숯막 주인 마고 `mago` — 조건: 꺼짐(`dead_cw_mago`)<br>품·시체 — 마고의 남편 루드 2명(총 ×2)<br>품·시체 — 가마 속의 아이 토비 `tobi` — 조건: `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`)<br>품·시체 — 토비 `tobi_home` — 조건: `cw_tobi_home` |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 놀 전사 `cw_gnolls_2` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `cw_gnolls_crate` ×34<br>물체·상자 `kiln_b` ×35<br>물체·상자 `captain_chest`(잠김 DC 15) ×55<br>물체·상자 `camp_stores` ×8<br>물체·상자 `ditch_bag` ×14<br>품·시체 — 숯쟁이 벤노 `benno` ×13<br>시체 — 문지기 우그 `cw_gate` ×10 — 조건: 꺼짐(`cw_drove`)<br>시체 — 놀 전사 4명(총 ×72)<br>시체 — 숯을 세는 병사 `cw_guard_a` ×7 — 조건: 꺼짐(`cw_drove`)<br>시체 — 진영을 지키는 병사 `cw_guard_b` ×7 — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`)<br>시체 — 조는 간수 보름 `cw_jailer` ×11 — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`)<br>시체 — 통나무 끄는 오우거 `cw_ogre` ×28 — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`)<br>시체 — 뭉치 `cw_ogre_friend` ×22 — 조건: `cw_ogre_ally`<br>시체 — 숯마당 병사 `cw_yard_guard` ×16 — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`)<br>품·시체 — 숯막 주인 마고 `mago` ×4 — 조건: 꺼짐(`dead_cw_mago`)<br>품·시체 — 마고의 남편 루드 2명(총 ×11)<br>품·시체 — 가마 속의 아이 토비 `tobi` ×6 — 조건: `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`)<br>품·시체 — 토비 `tobi_home` ×12 — 조건: `cw_tobi_home`<br>증원 시체 — 홉고블린 전사(조우 `cw_camp`) ×14 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `slope_crate` ×2<br>시체 — 숯을 세는 병사 `cw_guard_a` — 조건: 꺼짐(`cw_drove`) |
| [기사의 인장 반지](../07_Item_and_Equipment_Database/item_material.md#knight_signet) | 시체 — 진영을 지키는 병사 `cw_guard_b` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`)<br>증원 시체 — 홉고블린 전사(조우 `cw_camp`) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 시체 — 통나무 끄는 오우거 `cw_ogre` — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`) |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 숯마당 병사 `cw_yard_guard` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) |
| [늑대 가죽](../07_Item_and_Equipment_Database/item_material.md#wolf_pelt) | 시체 — 워그 3명(총 ×3) |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`) |
| [대곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatclub) | 시체 — 통나무 끄는 오우거 `cw_ogre` — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`)<br>시체 — 뭉치 `cw_ogre_friend` — 조건: `cw_ogre_ally` |
| [도리깨](../07_Item_and_Equipment_Database/basic_weapons_armor.md#flail) | 물체·상자 `cw_gnolls_crate` |
| [돼지 앞다리살](../07_Item_and_Equipment_Database/item_food.md#pork_shoulder) | 시체 — 뭉치 `cw_ogre_friend` — 조건: `cw_ogre_ally` |
| [레몬](../07_Item_and_Equipment_Database/item_food.md#lemon) | 시체 — 숯마당 병사 `cw_yard_guard` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) |
| [모닝스타](../07_Item_and_Equipment_Database/basic_weapons_armor.md#morningstar) | 물체·상자 `cw_gnolls_crate` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `camp_stores` ×2<br>물체·상자 `slope_crate` |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 품·시체 — 마고의 남편 루드 `rud_yard` — 조건: (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`) |
| [비스킷](../07_Item_and_Equipment_Database/item_food.md#biscuit) | 증원 시체 — 홉고블린 전사(조우 `cw_camp`) |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 숯쟁이 벤노 `benno`<br>품·시체 — 마고의 남편 루드 2명(총 ×2)<br>품·시체 — 가마 속의 아이 토비 `tobi` — 조건: `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`)<br>품·시체 — 토비 `tobi_home` — 조건: `cw_tobi_home` |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 시체 — 통나무 끄는 오우거 `cw_ogre` — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`) |
| [산의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_acid) | 시체 — 진영을 지키는 병사 `cw_guard_b` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 대화 [cw_mago/end_slain](../04_Dialogue_Database/cw_mago.md#node-end_slain)<br>대화 [cw_mago/end_deal](../04_Dialogue_Database/cw_mago.md#node-end_deal) ×2 |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 품·시체 — 숯쟁이 벤노 `benno` |
| [숯 한 덩이](../07_Item_and_Equipment_Database/item_misc.md#lump_of_coal) | 물체·상자 `kiln_b` ×2 |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 문지기 우그 `cw_gate` — 조건: 꺼짐(`cw_drove`) |
| [웨지 감자](../07_Item_and_Equipment_Database/item_food.md#potato_wedges) | 품·시체 — 가마 속의 아이 토비 `tobi` — 조건: `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`) |
| [인간형 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_humanoid_slaying) | 물체·상자 `captain_chest`(잠김 DC 15) |
| [잔혹함의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_viciousness) | 물체·상자 `captain_chest`(잠김 DC 15) |
| [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) | 시체 — 숯을 세는 병사 `cw_guard_a` — 조건: 꺼짐(`cw_drove`)<br>시체 — 진영을 지키는 병사 `cw_guard_b` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`)<br>시체 — 숯마당 병사 `cw_yard_guard` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`)<br>증원 시체 — 홉고블린 전사(조우 `cw_camp`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 시체 — 카락 검은손 `cw_captain` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`)<br>시체 — 숯을 세는 병사 `cw_guard_a` — 조건: 꺼짐(`cw_drove`)<br>시체 — 진영을 지키는 병사 `cw_guard_b` — 조건: 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_ogre_rampage`)<br>시체 — 숯마당 병사 `cw_yard_guard` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`)<br>증원 시체 — 홉고블린 전사(조우 `cw_camp`) |
| [재앙의 기름](../07_Item_and_Equipment_Database/item_gear.md#oil_of_bane) | 물체·상자 `captain_chest`(잠김 DC 15) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 물체·상자 `cw_gnolls_crate` ×2<br>시체 — 놀 전사 4명(총 ×4)<br>시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`)<br>시체 — 조는 간수 보름 `cw_jailer` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`)<br>시체 — 뭉치 `cw_ogre_friend` — 조건: `cw_ogre_ally`<br>시체 — 워그 2명(총 ×2) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `kiln_b` ×2 |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 시체 — 조는 간수 보름 `cw_jailer` — 조건: 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`cw_free`)<br>품·시체 — 토비 `tobi_home` — 조건: `cw_tobi_home` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 품·시체 — 숯쟁이 벤노 `benno` |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 시체 — 통나무 끄는 오우거 `cw_ogre` — 조건: 꺼짐(`cw_ogre_gone`) 그리고 꺼짐(`cw_ogre_ally`)<br>시체 — 뭉치 `cw_ogre_friend` — 조건: `cw_ogre_ally` |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 물체·상자 `ditch_bag` |
| [해물 부야베스](../07_Item_and_Equipment_Database/item_food.md#seafood_bouillabaisse) | 시체 — 놀 전사 `cw_gnolls_1` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 시체 — 바느질하는 고블린 니트 `cw_goblin_sew` — 조건: 꺼짐(`cw_drove`) |
