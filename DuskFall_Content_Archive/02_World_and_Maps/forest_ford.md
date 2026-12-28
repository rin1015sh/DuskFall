# 숲 여울 (forest_ford)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Forest Ford |
| 상태 | **사용되지 않음** — 본편 어디에서도 들어오는 길이 없는 개발·시범 맵 |
| 위치 | 개발·시범(본편과 이어지지 않음) |
| 크기 | 64×52칸(층·굴 자리 포함) |
| 권장 레벨 | 1 |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/forest_ford.json` |
| 기획 메모(원본 note_ko) | 도형 층 시범 맵(맵 제작 방식 2단계): 강과 여울, 비탈로 오르는 언덕과 절벽 고원(오르기 지점), 틈이 난 폐허 담, 흩뿌린 숲. 전투 구역 하나(언덕 고블린). |

## 배치도

![숲 여울 배치도](images/forest_ford.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

나가는 곳이 없다.

들어오는 맵 이동이 없다. 

## 안의 장소

### 게 구멍이 난 둑

`fr_bank` · 구역 · `data/maps/forest_ford.json:37`

- 적: 피모기 ×2; 큰게 ×2
- 살펴볼 것: 집게에 잘린 낚싯대(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`fr_bank_crate`)
- 사건: 조우 `fr_bank`

### 쥐가 파먹은 나무둥치

`fr_rats` · 구역 · `data/maps/forest_ford.json:38`

- 적: 불딱정벌레 ×1; 큰쥐 ×3
- 살펴볼 것: 갉아 먹힌 배낭(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`fr_rats_crate`)
- 사건: 조우 `fr_rats`

### 여울 언덕

`hill` · 구역 · `data/maps/forest_ford.json:39`

- 적: 고블린 검사 ×2; 고블린 졸개 ×2

## 등장 인물

없다.

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 게 구멍이 난 둑 | 피모기 (`stirge`) | 2 | 항상 | — | `50` |
| 게 구멍이 난 둑 | 큰게 (`giant_crab`) | 2 | 항상 | — | `52` |
| 쥐가 파먹은 나무둥치 | 불딱정벌레 (`giant_fire_beetle`) | 1 | 항상 | — | `54` |
| 쥐가 파먹은 나무둥치 | 큰쥐 (`giant_rat`) | 3 | 항상 | — | `55` |
| 여울 언덕 | 고블린 검사 (`goblin_warrior`) | 2 | 항상 | — | `62` |
| 여울 언덕 | 고블린 졸개 (`goblin_minion`) | 2 | 항상 | — | `63` |

### 조우 덧붙임(증원·정예·전리품)

**fr_rats** 구역 「쥐가 파먹은 나무둥치」 `data/content/regions/wild_more_encounters.json:5`


**fr_bank** 구역 「게 구멍이 난 둑」 `data/content/regions/wild_more_encounters.json:11`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 게 구멍이 난 둑(`fr_bank`), 쥐가 파먹은 나무둥치(`fr_rats`), 여울 언덕(`hill`)

## 살펴보기

**집게에 잘린 낚싯대** `fr_bank_sign` — 생존 DC 10 · 칸 50,49 · 게 구멍이 난 둑 · `data/maps/forest_ford.json:2`

- 성공: 낚싯대가 가위로 자른 듯 끊겼습니다. 옆에 벗어 둔 장화가 가지런합니다. 맨발로 뛴 발자국은 숲까지 이어집니다.
- 실패: 부러진 낚싯대입니다.

**갉아 먹힌 배낭** `fr_rats_sign` — 생존 DC 10 · 칸 33,42 · 쥐가 파먹은 나무둥치 · `data/maps/forest_ford.json:3`

- 성공: 끈부터 갉았습니다. 소금 친 가죽이 맛있었던 모양입니다. 불딱정벌레 껍질도 잇자국투성이입니다.
- 실패: 낡은 배낭입니다. 쥐똥이 가득합니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `fr_bank_crate` | 상자·담긴 물건 | 게 구멍이 난 둑 | 58,49 | 안에 든 것: [게 집게발](../07_Item_and_Equipment_Database/item_food.md#crab_claws) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×11, [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) ×2<br>내구 8 · AC 15 | `5` |
| `fr_rats_crate` | 상자·담긴 물건 | 쥐가 파먹은 나무둥치 | 42,42 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×9, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `6` |

## 숨은 것과 함정

없다.

## 상태 변화


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

없다.

## 관련 퀘스트

없다.

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [게 집게발](../07_Item_and_Equipment_Database/item_food.md#crab_claws) | 물체·상자 `fr_bank_crate` ×2 |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 고블린 검사 `plateau_goblin_a` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `fr_bank_crate` ×11<br>물체·상자 `fr_rats_crate` ×9<br>시체 — 고블린 검사 2명(총 ×11)<br>시체 — 고블린 졸개 `plateau_goblin_c` ×3 |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 고블린 졸개 2명(총 ×2) |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 고블린 검사 2명(총 ×2) |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 고블린 졸개 `plateau_goblin_b` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 고블린 검사 `plateau_goblin_a` |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 고블린 검사 2명(총 ×2) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 고블린 검사 `plateau_goblin_a` |
| [채소 수프](../07_Item_and_Equipment_Database/item_food.md#vegetable_soup) | 시체 — 고블린 검사 `slope_goblin` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `fr_rats_crate` |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 물체·상자 `fr_bank_crate` ×2 |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 시체 — 고블린 졸개 `plateau_goblin_c` |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 동료끼리의 말 | banter_mourner | 조건 없음(항상) | 브루나 오스케: 너 지난번 그 과부 장례식에 있었지.<br>티스 마르로우: …조문객이었어요. 아주 진심인.<br>브루나 오스케: 부조는 얼마 했는데.<br>티스 마르로우: … |
