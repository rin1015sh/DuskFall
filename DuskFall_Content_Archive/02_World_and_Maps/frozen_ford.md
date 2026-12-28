# 얼어붙은 여울 (frozen_ford)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Frozen Ford |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 162×60칸(층·굴 자리 포함, 바깥 66×60) |
| 권장 레벨 | 9(진행표 레벨 9, 경험치 배율 0.8) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/frozen_ford.json` |
| 기획 메모(원본 note_ko) | 2막 곁 지역(66×60, 8~9레벨) — 남쪽 눈길(3) → 나루터와 엘케의 집(3) · 서남 고블린 아이들 천막(3) → 얼어붙은 강(2, 나룻배·화로 셋·미끄러운 얼음) → 북쪽 둑(4, 서리 거인) → 서북 용 바위(8) · 동북 얼음 굴(레모라즈). 화로를 켜고 엘케에게 말하면 강이 풀린다(floods — 여울목 바위 줄은 남는다). |

## 배치도

![얼어붙은 여울 배치도](images/frozen_ford.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 멈춘 들판으로 [30, 58] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `frozen_entry` | 조건 없음(항상) | `data/maps/frozen_ford.json:403` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 얼어붙은 여울로 | 조건 없음(항상) |

## 안의 장소

### 낄낄거리는 눈보라

`ff_mephits` · 구역 · `data/maps/frozen_ford.json:11`

- 적: 겨울늑대 ×2; 얼음 메피트 ×3
- 살펴볼 것: 눈사람 넷(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`ff_mephits_crate`)
- 사건: 조우 `ff_mephits`

### 얼지 않는 웅덩이

`ff_water` · 구역 · `data/maps/frozen_ford.json:12`

- 적: 물 정령 ×2
- 살펴볼 것: 젖은 눈(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ff_water_crate`)
- 사건: 조우 `ff_water`

### 눈 덮인 사냥터

`ff_white_dragon` · 구역 · `data/maps/frozen_ford.json:13`

- 적: 젊은 백룡 ×1
- 살펴볼 것: 얼음에 박힌 순록(생존 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ff_white_dragon_chest`)
- 드나드는 길: 얼음 틈으로 들어가기
- 사건: 조우 `ff_white_dragon`

### 얼음 밑 굴

`under_ice` · 층·지하·굴 · 어두움 · `data/maps/frozen_ford.json:14`

- 사람: [레모라즈](../03_NPC_Database/ff_worm.md) (꺼짐(`ff_thaw`))
- 살펴볼 것: 녹아내리는 벽(자연 DC 13)
- 물체·장치: 상자·담긴 물건 1개(`drowned_pack`)
- 드나드는 길: 얼음 틈으로 들어가기

### (이름 없는 구역 worm_den)

`worm_den` · 구역 · `data/maps/frozen_ford.json:15`

- 사람: [레모라즈](../03_NPC_Database/ff_worm.md) (꺼짐(`ff_thaw`))
- 사건: 조우 `ff_worm`

### 엘케의 나루터

`landing` · 구역 · 이동 지점 엘케의 나루터 · `data/maps/frozen_ford.json:16`

- 사람: [나루터의 엘케](../03_NPC_Database/ff_elke.md) (꺼짐(`dead_ff_elke`)); [뱃사공 요스트](../03_NPC_Database/ff_jost.md) (`ff_thaw` 그리고 꺼짐(`dead_ff_jost`))
- 살펴볼 것: 나루터 말뚝의 눈금(조사 DC 12), 벙어리장갑 한 짝(통찰 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`landing_crate`)

### 마흔한 켤레의 천막

`goblin_tents` · 구역 · `data/maps/frozen_ford.json:17`

- 사람: [모그](../03_NPC_Database/frozen_ford__mog_tent.md) (`ff_mog_home`); [보모 할멈 뭅](../03_NPC_Database/ff_mup.md) (꺼짐(`dead_ff_mup`)); [카락 검은손](../03_NPC_Database/cw_captain.md) ((`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`))

### 멈춘 강

`ice_field` · 구역 · `data/maps/frozen_ford.json:18`

- 적: 서리 망령 ×3 (꺼짐(`ff_thaw`))
- 살펴볼 것: 얼음 속의 나룻배(통찰 DC 12)
- 물체·장치: 장치 3개(`brazier_low`, `brazier_mid`, `brazier_up`)
- 사건: 조우 `ff_ice`

### 거인이 앉은 둑

`giant_bank` · 구역 · 이동 지점 북쪽 둑 · `data/maps/frozen_ford.json:19`

- 사람: [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md) (꺼짐(`dead_ff_hruna`)); [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md) (`ff_thaw`)
- 살펴볼 것: 얼음에 파인 손자국(감지 DC 13)
- 사건: 조우 `ff_giant`

### 흰 이빨 바위

`dragon_rock` · 구역 · `data/maps/frozen_ford.json:20`

- 사람: [흰 이빨 이스킬](../03_NPC_Database/iskil.md) (꺼짐(`dead_iskil`)); [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md) (꺼짐(`ff_mog_home`))
- 살펴볼 것: 발톱으로 그은 줄(역사 DC 13)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`hoard_chest`); 상자·담긴 물건 1개(`hoard_bag`)
- 사건: 조우 `ff_dragon`

### 엘케의 집

`ff_h_elke` · 건물 1층 · `data/maps/frozen_ford.json:782`

도면 메모: 엘케의 집

- 살펴볼 것: 벙어리장갑 한 짝(통찰 DC 10)

### 그 밖의 자리

`_outside` · 나머지

- 살펴볼 것: 눈 위의 작은 발자국(생존 DC 12)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [나루터의 엘케](../03_NPC_Database/ff_elke.md) | 엘케의 나루터 | 33,41 | ff_landing | 꺼짐(`dead_ff_elke`) | [ff_elke](../04_Dialogue_Database/ff_elke.md) | `37` |
| [뱃사공 요스트](../03_NPC_Database/ff_jost.md) | 엘케의 나루터 | 34,42 | ff_landing | `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) | [ff_jost](../04_Dialogue_Database/ff_jost.md) | `62` |
| [서리 거인 흐루나](../03_NPC_Database/ff_hruna.md) | 거인이 앉은 둑 | 38,20 | ff_giants | 꺼짐(`dead_ff_hruna`) | [ff_hruna](../04_Dialogue_Database/ff_hruna.md) | `85` |
| [흐루나의 남편 오름](../03_NPC_Database/frozen_ford__ff_orm.md) | 거인이 앉은 둑 | 42,16 | ff_giants | `ff_thaw` | [ff_orm](../04_Dialogue_Database/ff_orm.md) | `97` |
| [흰 이빨 이스킬](../03_NPC_Database/iskil.md) | 흰 이빨 바위 | 9,7 | ff_dragon | 꺼짐(`dead_iskil`) | [ff_iskil](../04_Dialogue_Database/ff_iskil.md) | `108` |
| [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md) | 흰 이빨 바위 | 13,9 | ff_kids | 꺼짐(`ff_mog_home`) | [ff_mog](../04_Dialogue_Database/ff_mog.md) | `120` |
| [모그](../03_NPC_Database/frozen_ford__mog_tent.md) | 마흔한 켤레의 천막 | 16,44 | ff_kids | `ff_mog_home` | [ff_mog](../04_Dialogue_Database/ff_mog.md) | `143` |
| [보모 할멈 뭅](../03_NPC_Database/ff_mup.md) | 마흔한 켤레의 천막 | 17,46 | ff_kids | 꺼짐(`dead_ff_mup`) | [ff_mup](../04_Dialogue_Database/ff_mup.md) | `166` |
| [카락 검은손](../03_NPC_Database/cw_captain.md) | 마흔한 켤레의 천막 | 20,44 | ff_kids | (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | [ff_karak](../04_Dialogue_Database/ff_karak.md) | `190` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `jost_ice` | — | 멈춘 강 | 33,31 | 꺼짐(`ff_thaw`) |
| `rider_a` | — | 멈춘 강 | 34,31 | 꺼짐(`ff_thaw`) |
| `orm_ice` | — | 얼음 밑 굴 | 127,10 | 꺼짐(`ff_thaw`) |
| `giant_child_ice` | — | 얼음 밑 굴 | 130,11 | 꺼짐(`ff_thaw`) |
| `giant_child` | — | 거인이 앉은 둑 | 39,17 | `ff_thaw` |
| `gob_kid_0` | — | 마흔한 켤레의 천막 | 11,44 | 항상 |
| `gob_kid_1` | — | 마흔한 켤레의 천막 | 13,43 | 항상 |
| `gob_kid_2` | — | 마흔한 켤레의 천막 | 12,47 | 항상 |
| `gob_kid_3` | — | 마흔한 켤레의 천막 | 14,48 | 항상 |
| `gob_kid_4` | — | 마흔한 켤레의 천막 | 19,48 | 항상 |
| `gob_kid_5` | — | 마흔한 켤레의 천막 | 10,46 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 낄낄거리는 눈보라 | 겨울늑대 (`winter_wolf`) | 2 | 항상 | — | `23` |
| 낄낄거리는 눈보라 | 얼음 메피트 (`ice_mephit`) | 3 | 항상 | — | `25` |
| 얼지 않는 웅덩이 | 물 정령 (`water_elemental`) | 2 | 항상 | — | `28` |
| 눈 덮인 사냥터 | 젊은 백룡 (`young_white_dragon`) | 1 | 항상 | — | `30` |
| 멈춘 강 | 서리 망령 (`rime_shade`) | 3 | 꺼짐(`ff_thaw`) | — | `201` |
| (이름 없는 구역 `worm_den`) | [레모라즈](../03_NPC_Database/ff_worm.md) (`remorhaz`) | 1 | 꺼짐(`ff_thaw`) | — | `204` |

### 조우 덧붙임(증원·정예·전리품)

**ff_dragon** 구역 「흰 이빨 바위」 `data/content/regions/frozen_ford_encounters.json:5`

- 2라운드 증원(난이도 normal 이상): 서리 망령 ×2 — 예고 「조각상들의 얼음에 금이 갑니다」 → 「용이 모은 얼음 조각들이 눈을 뜹니다」

**ff_ice** 구역 「멈춘 강」 `data/content/regions/frozen_ford_encounters.json:6`


**ff_worm** 구역 「worm_den」 `data/content/regions/frozen_ford_encounters.json:7`


**ff_giant** 구역 「거인이 앉은 둑」 `data/content/regions/frozen_ford_encounters.json:8`

- 2라운드 증원(난이도 normal 이상): 서리 망령 ×2 — 예고 「거인이 짚고 있던 얼음이 갈라집니다」 → 「거인이 손을 뗀 자리로 물에 빠졌던 이들이 기어오릅니다」

**ff_white_dragon** 구역 「눈 덮인 사냥터」 `data/content/regions/wild_encounters.json:53`


**ff_water** 구역 「얼지 않는 웅덩이」 `data/content/regions/wild_encounters.json:59`


**ff_mephits** 구역 「낄낄거리는 눈보라」 `data/content/regions/wild_more_encounters.json:311`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 낄낄거리는 눈보라(`ff_mephits`), 얼지 않는 웅덩이(`ff_water`), 눈 덮인 사냥터(`ff_white_dragon`), 멈춘 강(`ice_field`), 거인이 앉은 둑(`giant_bank`), 흰 이빨 바위(`dragon_rock`)

## 살펴보기

**눈사람 넷** `ff_mephits_sign` — 감지 DC 12 · 칸 29,8 · 낄낄거리는 눈보라 · `data/maps/frozen_ford.json:530`

- 성공: 눈사람 넷이 나란히 섰습니다. 셋은 눈뿐이고, 하나는 안에 사람이 있습니다. 모자가 진짜입니다.
- 실패: 눈사람입니다. 이런 데서도 아이들이 노나 봅니다.

**젖은 눈** `ff_water_sign` — 생존 DC 10 · 칸 56,54 · 얼지 않는 웅덩이 · `data/maps/frozen_ford.json:531`

- 성공: 이 추위에 눈이 녹아 있습니다. 녹은 자리가 사람이 걷는 속도로 천천히 넓어집니다.
- 실패: 눈밭 한쪽이 젖어 있습니다. 밑에 따뜻한 샘이라도 있는 모양입니다.

**얼음에 박힌 순록** `ff_white_dragon_sign` — 생존 DC 10 · 칸 60,22 · 눈 덮인 사냥터 · `data/maps/frozen_ford.json:532`

- 성공: 뛰던 모습 그대로 얼었습니다. 눈 속을 들여다보니 옆에 둘이 더 있습니다. 아껴 먹는 모양입니다.
- 실패: 얼음 속에 뿔이 보입니다. 눈보라에 갇혀 얼어 죽은 순록이겠지요.

**얼음 속의 나룻배** `ferry_ice` — 통찰 DC 12 · 칸 33,33 · 멈춘 강 · `data/maps/frozen_ford.json:534`

- 성공: 뱃사공이 노를 짚은 채 뒤를 돌아보고 있습니다. 남쪽 나루터에 선 누군가에게 손을 흔들던 참입니다. 등불의 불꽃이 흔들리다 만 모양 그대로 서 있습니다.
- 실패: 뱃사공 하나가 얼음 속에서 웃고 있습니다. 스물을 갓 넘긴 얼굴입니다.

**나루터 말뚝의 눈금** `ford_notches` — 조사 DC 12 · 칸 30,41 · 엘케의 나루터 · `data/maps/frozen_ford.json:549`

- 성공: 해마다 얼음이 풀린 날을 새긴 눈금입니다. 줄마다 끌로 판 화살표가 셋, 모두 [b]아래쪽 화로에서 위쪽으로[/b] 갑니다. 그 밑에 작게 적혀 있습니다. 「물이 갈 데부터 만들어라.」 마지막 눈금은 열다섯 해 전 것입니다. — 켜지는 태그 [`ff_order`](../10_World_State_and_Flags/flags_def.md#ff_order)
- 실패: 해마다 얼음이 풀린 날을 새긴 눈금입니다. 줄마다 화살표가 셋씩 있는데, 눈이 얼어붙어 방향이 잘 보이지 않습니다. 마지막 눈금은 열다섯 해 전 것입니다.

**얼음에 파인 손자국** `hand_in_ice` — 감지 DC 13 · 칸 38,22 · 거인이 앉은 둑 · `data/maps/frozen_ford.json:570`

- 성공: 얼음에 문짝만 한 손자국이 깊이 파여 있습니다. 같은 자리를 아주 오래 짚고 있었던 자국입니다. 바로 아래 얼음 속에 작은 손 하나가 마주 대고 있습니다. 작다고 해도 당신의 머리만 합니다.
- 실패: 얼음에 문짝만 한 손자국이 파여 있습니다. 눈이 쌓일 틈이 없었는지 거기만 맑습니다.

**발톱으로 그은 줄** `claw_tally` — 역사 DC 13 · 칸 16,8 · 흰 이빨 바위 · `data/maps/frozen_ford.json:585`

- 성공: 바위에 발톱으로 그은 줄이 열다섯. 줄의 높이가 모두 같습니다. 줄 옆마다 작은 발자국이 있습니다. 발자국 크기도 모두 같습니다. — 켜지는 태그 [`ff_tally`](../10_World_State_and_Flags/flags_def.md#ff_tally)
- 실패: 바위에 발톱으로 그은 줄이 열다섯. 모두 같은 높이입니다.

**눈 위의 작은 발자국** `small_boots` — 생존 DC 12 · 칸 20,18 · 구역 밖 · `data/maps/frozen_ford.json:601`

- 성공: 맨발 자국 하나가 용 바위 쪽으로 올라갔습니다. 발가락이 넷입니다. 끌려간 자국은 없습니다. 중간중간 깡충 뛴 자리까지 있습니다. — 켜지는 태그 [`ff_mog_trail`](../10_World_State_and_Flags/flags_def.md#ff_mog_trail)
- 실패: 맨발 자국 하나가 용 바위 쪽으로 올라갔습니다. 아이 발입니다.

**녹아내리는 벽** `worm_glow` — 자연 DC 13 · 칸 133,12 · 얼음 밑 굴 · `data/maps/frozen_ford.json:617`

- 성공: 벽이 땀을 흘립니다. 안쪽에서 무언가 뜨거운 것이 자고 있습니다. 이 속도면 거인들이 갇힌 얼음은 [b]밑에서부터[/b] 무너집니다. 깨어나는 게 아니라, 깔립니다. — 켜지는 태그 [`ff_worm_seen`](../10_World_State_and_Flags/flags_def.md#ff_worm_seen)
- 실패: 벽이 땀을 흘립니다. 여름날의 돌담처럼 따뜻합니다.

**벙어리장갑 한 짝** `ch_elke_mittens` — 통찰 DC 10 · 칸 40,45 · 엘케의 집 · `data/maps/frozen_ford.json:809`

- 성공: 열다섯 해 동안 해마다 한 짝씩 떴습니다. 모두 왼손입니다. 오른손 것은 그 사람이 끼고 나갔습니다.
- 실패: 털실로 뜬 벙어리장갑이 상자에 가득합니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `ff_mephits_crate` | 상자·담긴 물건 | 낄낄거리는 눈보라 | 35,8 | 안에 든 것: [서리 에일](../07_Item_and_Equipment_Database/item_food.md#frost_ale) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [주문 두루마리: 얼음 폭풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ice_storm) ×1<br>내구 8 · AC 15 | `408` |
| `ff_water_crate` | 상자·담긴 물건 | 얼지 않는 웅덩이 | 61,54 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×110, [장창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#pike) ×1, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 8 · AC 15 | `409` |
| `ff_white_dragon_chest` | 상자·담긴 물건(잠김) | 눈 덮인 사냥터 | 54,21 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×210, [주문 두루마리: 진눈깨비 폭풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sleet_storm) ×1, [부목 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#splint_armor) ×1<br>내구 12 · AC 15 | `410` |
| `brazier_low` | 장치 | 멈춘 강 | 54,33 | 쓸 수 있는 조건: `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`)<br>작동 → 깃발 `ff_lit` 켬(순서 1.0/3.0) · note {"en": "The whole river groans, low and long. You'd better tell Elke", "ko": "강 전체가 낮게 운다. 엘케에게 알려야 한다"} · 순서가 틀리면 → 깃발 `ff_jammed` 켬, note {"en": "The ice upstream breaks first and has nowhere to go. It piles up over the braziers and puts them out", "ko": "위쪽 얼음이 먼저 갈라져 밀려 내려온다. 갈 데 없는 얼음이 화로를 덮친다"} · 순서가 틀리면 → 표면 ice<br>내구 30 · AC 19 | `412` |
| `brazier_mid` | 장치 | 멈춘 강 | 40,31 | 쓸 수 있는 조건: `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`)<br>작동 → 깃발 `ff_lit` 켬(순서 2.0/3.0) · note {"en": "The whole river groans, low and long. You'd better tell Elke", "ko": "강 전체가 낮게 운다. 엘케에게 알려야 한다"} · 순서가 틀리면 → 깃발 `ff_jammed` 켬, note {"en": "The ice upstream breaks first and has nowhere to go. It piles up over the braziers and puts them out", "ko": "위쪽 얼음이 먼저 갈라져 밀려 내려온다. 갈 데 없는 얼음이 화로를 덮친다"} · 순서가 틀리면 → 표면 ice<br>내구 30 · AC 19 | `446` |
| `brazier_up` | 장치 | 멈춘 강 | 9,29 | 쓸 수 있는 조건: `ff_fuel` 그리고 (`ff_hruna_yes` 또는 `dead_ff_hruna`)<br>작동 → 깃발 `ff_lit` 켬(순서 3.0/3.0) · note {"en": "The whole river groans, low and long. You'd better tell Elke", "ko": "강 전체가 낮게 운다. 엘케에게 알려야 한다"} · 순서가 틀리면 → 깃발 `ff_jammed` 켬, note {"en": "The ice upstream breaks first and has nowhere to go. It piles up over the braziers and puts them out", "ko": "위쪽 얼음이 먼저 갈라져 밀려 내려온다. 갈 데 없는 얼음이 화로를 덮친다"} · 순서가 틀리면 → 표면 ice<br>내구 30 · AC 19 | `480` |
| `landing_crate` | 상자·담긴 물건 | 엘케의 나루터 | 35,40 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2<br>내구 8 · AC 15 | `513` |
| `hoard_chest` | 상자·담긴 물건(잠김) | 흰 이빨 바위 | 6,5 | 잠김 DC 20<br>안에 든 것: [용 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_dragon_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×240, [주문 두루마리: 얼어붙는 구체](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_freezing_sphere) ×1<br>정해진 전리품: [서리고사리 로브](../07_Item_and_Equipment_Database/magic_armor.md#frostfern_robe)<br>내구 12 · AC 15 | `516` |
| `hoard_bag` | 상자·담긴 물건 | 흰 이빨 바위 | 13,4 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 8 · AC 15 | `526` |
| `drowned_pack` | 상자·담긴 물건 | 얼음 밑 굴 | 118,15 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×45, [악의](../07_Item_and_Equipment_Database/item_gear.md#malice) ×1, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 8 · AC 15 | `527` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 얼음 틈으로 들어가기 | 밖으로 | 굴 입구 | 눈 덮인 사냥터 52,14 | 얼음 밑 굴 114,13 | 항상 |

## 숨은 것과 함정

- 판정으로만 드러나는 단서: 나루터 말뚝의 눈금(조사 DC 12) → `ff_order`
- 판정으로만 드러나는 단서: 발톱으로 그은 줄(역사 DC 13) → `ff_tally`
- 판정으로만 드러나는 단서: 눈 위의 작은 발자국(생존 DC 12) → `ff_mog_trail`
- 판정으로만 드러나는 단서: 녹아내리는 벽(자연 DC 13) → `ff_worm_seen`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 물이 빠짐 꺼짐(`ff_thaw`) | 물 | {"note": "river"} | `data/maps/frozen_ford.json:711` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| 꺼짐(`ff_thaw`) | 맵 전체의 빛·색이 바뀜 |
| `ff_thaw` | 맵 전체의 빛·색이 바뀜 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal) | 나타남: 카락 검은손 |
| [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) | 나타남: 카락 검은손 |
| [`dead_cw_captain`](../10_World_State_and_Flags/flags_def.md#dead_cw_captain) | 사라짐: 카락 검은손 |
| [`dead_ff_elke`](../10_World_State_and_Flags/flags_def.md#dead_ff_elke) | 사라짐: 나루터의 엘케 |
| [`dead_ff_hruna`](../10_World_State_and_Flags/flags_def.md#dead_ff_hruna) | 사라짐: 서리 거인 흐루나 |
| [`dead_ff_jost`](../10_World_State_and_Flags/flags_def.md#dead_ff_jost) | 사라짐: 뱃사공 요스트 |
| [`dead_ff_mup`](../10_World_State_and_Flags/flags_def.md#dead_ff_mup) | 사라짐: 보모 할멈 뭅 |
| [`dead_iskil`](../10_World_State_and_Flags/flags_def.md#dead_iskil) | 사라짐: 흰 이빨 이스킬 |
| [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) | 사라짐: 고블린 아이 모그; 나타남: 모그 |
| [`ff_thaw`](../10_World_State_and_Flags/flags_def.md#ff_thaw) | 나타남: 뱃사공 요스트; 나타남: 흐루나의 남편 오름; 사라짐: 서리 망령 ×3; 사라짐: 레모라즈; 사라짐: 장면 인물 jost_ice; 사라짐: 장면 인물 rider_a; 사라짐: 장면 인물 orm_ice; 사라짐: 장면 인물 giant_child_ice; 나타남: 장면 인물 giant_child |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [ff_elke](../04_Dialogue_Database/ff_elke.md) | 의 나루터의 엘케에게 말 걸기(칸 33,41) — 꺼짐(`dead_ff_elke`) |
| 대화 | [ff_hruna](../04_Dialogue_Database/ff_hruna.md) | 의 서리 거인 흐루나에게 말 걸기(칸 38,20) — 꺼짐(`dead_ff_hruna`) |
| 대화 | [ff_iskil](../04_Dialogue_Database/ff_iskil.md) | 의 흰 이빨 이스킬에게 말 걸기(칸 9,7) — 꺼짐(`dead_iskil`) |
| 대화 | [ff_jost](../04_Dialogue_Database/ff_jost.md) | 의 뱃사공 요스트에게 말 걸기(칸 34,42) — `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) |
| 대화 | [ff_karak](../04_Dialogue_Database/ff_karak.md) | 의 카락 검은손에게 말 걸기(칸 20,44) — (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| 대화 | [ff_mog](../04_Dialogue_Database/ff_mog.md) | 의 고블린 아이 모그에게 말 걸기(칸 13,9) — 꺼짐(`ff_mog_home`); 의 모그에게 말 걸기(칸 16,44) — `ff_mog_home` |
| 대화 | [ff_mup](../04_Dialogue_Database/ff_mup.md) | 의 보모 할멈 뭅에게 말 걸기(칸 17,46) — 꺼짐(`dead_ff_mup`) |
| 대화 | [ff_orm](../04_Dialogue_Database/ff_orm.md) | 의 흐루나의 남편 오름에게 말 걸기(칸 42,16) — `ff_thaw` |
| 대화 | [st_giant_child](../04_Dialogue_Database/st_giant_child.md) | 그 자리의 사람에게 말 걸기(칸 39,17) — `ff_thaw` |
| 대화 | [st_gob_kid_a](../04_Dialogue_Database/st_gob_kid_a.md) | 그 자리의 사람에게 말 걸기(칸 11,44); 그 자리의 사람에게 말 걸기(칸 14,48) |
| 대화 | [st_gob_kid_b](../04_Dialogue_Database/st_gob_kid_b.md) | 그 자리의 사람에게 말 걸기(칸 13,43); 그 자리의 사람에게 말 걸기(칸 19,48) |
| 대화 | [st_gob_kid_c](../04_Dialogue_Database/st_gob_kid_c.md) | 그 자리의 사람에게 말 걸기(칸 12,47); 그 자리의 사람에게 말 걸기(칸 10,46) |
| 컷신 | [frozen_ford_arrive](../06_Event_Database/cutscenes.md#frozen_ford_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) | 퀘스트 단계 done_slain (완료), 퀘스트 단계 slain, 퀘스트 시작 |
| [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) | 퀘스트 단계 asked, 퀘스트 단계 home (완료), 퀘스트 단계 home_quiet (완료), 퀘스트 단계 met, 퀘스트 단계 trail, 퀘스트 시작 |
| [겨울의 한 시각](../05_Quest_Database/sq_frozen_hour.md) | 퀘스트 단계 elke, 퀘스트 단계 fuel, 퀘스트 단계 hruna, 퀘스트 단계 left (완료), 퀘스트 단계 lit, 퀘스트 단계 lost (실패), 퀘스트 단계 order, 퀘스트 단계 thaw (완료), 퀘스트 단계 worm, 퀘스트 단계 worm_dead, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 증원 시체 — 서리 망령(조우 `ff_giant`) |
| [거인 베는 대검](../07_Item_and_Equipment_Database/magic_weapons.md#titanfeller_greatsword) | 이름 있는 전리품 — 서리 거인 흐루나 `ff_hruna` — 조건: 꺼짐(`dead_ff_hruna`)<br>대화 [ff_hruna/sword](../04_Dialogue_Database/ff_hruna.md#node-sword) |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 고블린 아이 모그 `mog_rock` — 조건: 꺼짐(`ff_mog_home`)<br>시체 — 모그 `mog_tent` — 조건: `ff_mog_home`<br>시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 나루터의 엘케 `elke` — 조건: 꺼짐(`dead_ff_elke`)<br>품·시체 — 뱃사공 요스트 `jost` — 조건: `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `ff_mephits_crate` ×140<br>물체·상자 `ff_water_crate` ×110<br>물체·상자 `ff_white_dragon_chest`(잠김 DC 15) ×210<br>물체·상자 `landing_crate` ×12<br>물체·상자 `hoard_chest`(잠김 DC 20) ×240<br>물체·상자 `hoard_bag` ×60<br>물체·상자 `drowned_pack` ×45<br>품·시체 — 나루터의 엘케 `elke` ×13 — 조건: 꺼짐(`dead_ff_elke`)<br>품·시체 — 뱃사공 요스트 `jost` ×12 — 조건: `ff_thaw` 그리고 꺼짐(`dead_ff_jost`)<br>시체 — 고블린 아이 모그 `mog_rock` ×3 — 조건: 꺼짐(`ff_mog_home`)<br>시체 — 모그 `mog_tent` ×3 — 조건: `ff_mog_home`<br>시체 — 보모 할멈 뭅 `mup` ×7 — 조건: 꺼짐(`dead_ff_mup`) |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 고블린 아이 모그 `mog_rock` — 조건: 꺼짐(`ff_mog_home`)<br>시체 — 모그 `mog_tent` — 조건: `ff_mog_home`<br>시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 젊은 백룡 `ff_white_dragon_0` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `landing_crate` ×2 |
| [보호의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_protection) | 대화 [ff_jost/gift](../04_Dialogue_Database/ff_jost.md#node-gift) |
| [부목 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#splint_armor) | 물체·상자 `ff_white_dragon_chest`(잠김 DC 15) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 서리 망령 2명(총 ×2)<br>증원 시체 — 서리 망령(조우 `ff_dragon`) ×2 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 뱃사공 요스트 `jost` — 조건: `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `drowned_pack` |
| [서리 에일](../07_Item_and_Equipment_Database/item_food.md#frost_ale) | 물체·상자 `ff_mephits_crate` ×3 |
| [서리 주먹 감개](../07_Item_and_Equipment_Database/magic_accessories.md#frostknuckle_wraps) | 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) |
| [서리고사리 로브](../07_Item_and_Equipment_Database/magic_armor.md#frostfern_robe) | 정해진 상자 `hoard_chest` |
| [서리조각 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#rimeshard_amulet) | 이름 있는 전리품 — 흰 이빨 이스킬 `iskil` — 조건: 꺼짐(`dead_iskil`) |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 서리 망령 `ff_shade_0` — 조건: 꺼짐(`ff_thaw`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 서리 망령 3명(총 ×3) |
| [시나몬 롤](../07_Item_and_Equipment_Database/item_food.md#cinnamon_roll) | 시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`) |
| [악의](../07_Item_and_Equipment_Database/item_gear.md#malice) | 물체·상자 `drowned_pack` |
| [애도의 서리 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#grieving_frost_staff) | 대화 [ff_iskil/gift](../04_Dialogue_Database/ff_iskil.md#node-gift) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 품·시체 — 뱃사공 요스트 `jost` — 조건: `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) |
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 시체 — 젊은 백룡 `ff_white_dragon_0` |
| [용 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_dragon_slaying) | 물체·상자 `hoard_chest`(잠김 DC 20) ×2 |
| [웨지 감자](../07_Item_and_Equipment_Database/item_food.md#potato_wedges) | 품·시체 — 뱃사공 요스트 `jost` — 조건: `ff_thaw` 그리고 꺼짐(`dead_ff_jost`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 시체 — 카락 검은손 `karak_ford` — 조건: (`cw_deal` 또는 `cw_drove`) 그리고 꺼짐(`dead_cw_captain`) |
| [장창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#pike) | 물체·상자 `ff_water_crate` |
| [주문 두루마리: 얼어붙는 구체](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_freezing_sphere) | 물체·상자 `hoard_chest`(잠김 DC 20) |
| [주문 두루마리: 얼음 폭풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ice_storm) | 물체·상자 `ff_mephits_crate` |
| [주문 두루마리: 진눈깨비 폭풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sleet_storm) | 물체·상자 `ff_white_dragon_chest`(잠김 DC 15) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 젊은 백룡 `ff_white_dragon_0` ×2<br>시체 — 모그 `mog_tent` — 조건: `ff_mog_home`<br>시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `ff_water_crate`<br>물체·상자 `hoard_bag` |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 서리 망령 `ff_shade_1` — 조건: 꺼짐(`ff_thaw`) |
| [흐르는 물방울](../07_Item_and_Equipment_Database/item_material.md#water_core) | 시체 — 물 정령 2명(총 ×2) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 시체 — 보모 할멈 뭅 `mup` — 조건: 꺼짐(`dead_ff_mup`) |
