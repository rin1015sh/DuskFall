# 고갯길 (high_pass)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The High Pass |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 80×72칸(층·굴 자리 포함) |
| 권장 레벨 | 7(진행표 레벨 7, 경험치 배율 0.8) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/high_pass.json` |
| 기획 메모(원본 note_ko) | 2막 이음 맵(80×72, 7레벨) — 서쪽 들머리(5) → 북쪽 산허리 벼랑길 → 고개 쉼터(9) → 천연 돌다리·와이번 둥지 바위(9)·칼날 능선 또는 염소길(9→5) → 남쪽 턱(6) → 관문 들머리(8). 나머지는 모두 못 지나가는 허공. 좁은 길 싸움 하나(hp_nest). |

## 배치도

![고갯길 배치도](images/high_pass.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [1, 12] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `gate_entry` | 조건 없음(항상) | `data/maps/high_pass.json:59` |
| 일곱째 관문으로 [53, 70] | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | `amber_entry` | 조건 없음(항상) | `data/maps/high_pass.json:62` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고갯길로 | 조건 없음(항상) |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 고갯길로 | 조건 없음(항상) |

## 안의 장소

### 등지느러미가 지나간 땅

`hp_bulette` · 구역 · `data/maps/high_pass.json:11`

- 적: 땅상어 ×1
- 살펴볼 것: 반만 남은 노새 안장(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`hp_bulette_crate`)
- 사건: 조우 `hp_bulette`

### 서리가 앞서 가는 길

`hp_wolves` · 구역 · `data/maps/high_pass.json:12`

- 적: 겨울늑대 ×3
- 살펴볼 것: 얼어붙은 모닥불(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`hp_wolves_crate`)
- 사건: 조우 `hp_wolves`

### 고갯길 골짜기

`hp_troll` · 구역 · `data/maps/high_pass.json:13`

- 적: 트롤 ×1
- 살펴볼 것: 뼈로 괸 솥(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`hp_troll_crate`)
- 사건: 조우 `hp_troll`

### 고개 쉼터

`way_house` · 구역 · 이동 지점 고개 쉼터 · `data/maps/high_pass.json:14`

- 사람: [우편지기 도린](../03_NPC_Database/hp_dorrin.md) (꺼짐(`dead_hp_dorrin`))
- 살펴볼 것: 편지 선반(조사 DC 11)

### 둥지 바위

`hp_nest` · 구역 · `data/maps/high_pass.json:15`

- 적: 와이번 ×2
- 살펴볼 것: 찢어진 우편 자루(감지 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`nest_chest`)
- 사건: 조우 `hp_nest`

### 염소길 턱

`goat_nook` · 구역 · `data/maps/high_pass.json:16`

- 물체·장치: 상자·담긴 물건 1개(`nook_cart_box`)

### 그 밖의 자리

`_outside` · 나머지

- 살펴볼 것: 벽에 박힌 쇠고리(생존 DC 12)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [우편지기 도린](../03_NPC_Database/hp_dorrin.md) | 고개 쉼터 | 52,17 | hp_folk | 꺼짐(`dead_hp_dorrin`) | [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) | `31` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 등지느러미가 지나간 땅 | 땅상어 (`bulette`) | 1 | 항상 | — | `19` |
| 서리가 앞서 가는 길 | 겨울늑대 (`winter_wolf`) | 3 | 항상 | — | `20` |
| 고갯길 골짜기 | 트롤 (`troll`) | 1 | 항상 | — | `23` |
| 둥지 바위 | 와이번 (`wyvern`) | 2 | 항상 | — | `54` |

### 조우 덧붙임(증원·정예·전리품)

**hp_nest** 구역 「둥지 바위」 `data/content/regions/high_pass_encounters.json:5`


**hp_troll** 구역 「고갯길 골짜기」 `data/content/regions/wild_encounters.json:35`


**hp_wolves** 구역 「서리가 앞서 가는 길」 `data/content/regions/wild_more_encounters.json:257`


**hp_bulette** 구역 「등지느러미가 지나간 땅」 `data/content/regions/wild_more_encounters.json:263`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 등지느러미가 지나간 땅(`hp_bulette`), 서리가 앞서 가는 길(`hp_wolves`), 고갯길 골짜기(`hp_troll`), 둥지 바위(`hp_nest`)

## 살펴보기

**반만 남은 노새 안장** `hp_bulette_sign` — 감지 DC 12 · 칸 37,55 · 등지느러미가 지나간 땅 · `data/maps/high_pass.json:94`

- 성공: 안장이 반원 모양으로 잘렸습니다. 노새도 그랬을 겁니다. 흙은 물결처럼 밀려 있습니다.
- 실패: 망가진 안장입니다.

**얼어붙은 모닥불** `hp_wolves_sign` — 감지 DC 12 · 칸 39,61 · 서리가 앞서 가는 길 · `data/maps/high_pass.json:95`

- 성공: 불꽃 모양 그대로 얼었습니다. 만지니 손끝이 먼저 압니다. 이건 추위가 아니라 입김입니다.
- 실패: 꺼진 모닥불입니다.

**뼈로 괸 솥** `hp_troll_sign` — 생존 DC 10 · 칸 55,55 · 고갯길 골짜기 · `data/maps/high_pass.json:96`

- 성공: 솥을 괸 것이 돌인 줄 알았는데 무릎뼈입니다. 국물 위에 우편낭 끈이 떠 있습니다.
- 실패: 솥에서 김이 오릅니다. 무엇을 끓이는지는 알고 싶지 않습니다.

**편지 선반** `letter_wall` — 조사 DC 11 · 칸 56,14 · 고개 쉼터 · `data/maps/high_pass.json:98`

- 성공: 해마다 한 칸씩, 열다섯 칸이 관문 마을 앞으로 온 편지로 차 있습니다. 봉투 하나에는 같은 글씨로 「[slow]생일 축하한다[/slow]」가 열다섯 번 덧쓰여 있습니다. 숫자만 해마다 고쳤습니다.
- 실패: 편지가 칸마다 빽빽합니다. 받는 곳은 모두 같은 마을입니다.

**찢어진 우편 자루** `mail_bag` — 감지 DC 11 · 칸 21,27 · 둥지 바위 · `data/maps/high_pass.json:113`

- 성공: 빨간 끈을 맨 가죽 자루입니다. 와이번이 둥지에 깔아 두었습니다. 흩어진 편지까지 바위틈에서 모두 주워 담습니다. 한 통은 [slow]아이 글씨[/slow]입니다. — 켜지는 태그 [`hp_bag`](../10_World_State_and_Flags/flags_ghij.md#hp_bag)
- 실패: 둥지 짚 밑에서 갈색 자루를 끌어냅니다. 발톱에 한쪽이 터졌습니다. 몇 통은 벌써 바람에 날아간 것 같습니다. — 켜지는 태그 [`hp_bag`](../10_World_State_and_Flags/flags_ghij.md#hp_bag)

**벽에 박힌 쇠고리** `pass_marks` — 생존 DC 12 · 칸 27,11 · 구역 밖 · `data/maps/high_pass.json:135`

- 성공: 눈보라 때 밧줄을 걸던 고리입니다. 고리마다 닳은 쪽이 같습니다. 모두 [b]올라가던[/b] 손이 닳게 했습니다. 내려온 자국은 없습니다.
- 실패: 눈보라 때 밧줄을 걸던 고리입니다. 아직 단단합니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `hp_bulette_crate` | 상자·담긴 물건 | 등지느러미가 지나간 땅 | 45,55 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×126, [대형 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#maul) ×1, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 8 · AC 15 | `67` |
| `hp_wolves_crate` | 상자·담긴 물건 | 서리가 앞서 가는 길 | 39,62 | 안에 든 것: [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) ×3, [냉기 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cold_resistance) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×122<br>내구 8 · AC 15 | `68` |
| `hp_troll_crate` | 상자·담긴 물건 | 고갯길 골짜기 | 60,57 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×88, [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) ×1, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [대형 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#maul) ×1<br>내구 8 · AC 15 | `69` |
| `nook_cart_box` | 상자·담긴 물건 | 염소길 턱 | 59,39 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×46, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2<br>내구 8 · AC 15 | `72` |
| `nest_chest` | 상자·담긴 물건(잠김) | 둥지 바위 | 18,25 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 12 · AC 15 | `82` |

## 숨은 것과 함정

- 판정으로만 드러나는 단서: 찢어진 우편 자루(감지 DC 11) → `hp_bag`

## 상태 변화

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_hp_dorrin`](../10_World_State_and_Flags/flags_def.md#dead_hp_dorrin) | 사라짐: 우편지기 도린 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [hp_dorrin](../04_Dialogue_Database/hp_dorrin.md) | 의 우편지기 도린에게 말 걸기(칸 52,17) — 꺼짐(`dead_hp_dorrin`) |
| 컷신 | [high_pass_arrive](../06_Event_Database/cutscenes.md#high_pass_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [늦은 편지](../05_Quest_Database/sq_late_mail.md) | 퀘스트 단계 bag, 퀘스트 단계 done (완료), 퀘스트 단계 got, 퀘스트 단계 lost (실패), 퀘스트 단계 sent (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 우편지기 도린 `dorrin` — 조건: 꺼짐(`dead_hp_dorrin`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `hp_bulette_crate` ×126<br>물체·상자 `hp_wolves_crate` ×122<br>물체·상자 `hp_troll_crate` ×88<br>물체·상자 `nook_cart_box` ×46<br>물체·상자 `nest_chest`(잠김 DC 15) ×140<br>품·시체 — 우편지기 도린 `dorrin` ×10 — 조건: 꺼짐(`dead_hp_dorrin`)<br>시체 — 트롤 `hp_troll_0` ×10 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `hp_troll_crate` ×2 |
| [냉기 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cold_resistance) | 물체·상자 `hp_wolves_crate` ×2 |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 우편지기 도린 `dorrin` — 조건: 꺼짐(`dead_hp_dorrin`) |
| [대형 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#maul) | 물체·상자 `hp_bulette_crate`<br>물체·상자 `hp_troll_crate` |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 와이번 `nest_wyvern_1` |
| [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) | 물체·상자 `hp_troll_crate` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `nook_cart_box` ×2 |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 시체 — 트롤 `hp_troll_0` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `nook_cart_box` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 트롤 `hp_troll_0` |
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 시체 — 와이번 2명(총 ×2) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 물체·상자 `hp_wolves_crate` ×3<br>시체 — 트롤 `hp_troll_0`<br>시체 — 와이번 2명(총 ×4) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `hp_bulette_crate`<br>물체·상자 `nest_chest`(잠김 DC 15)<br>대화 [hp_dorrin/shelve](../04_Dialogue_Database/hp_dorrin.md#node-shelve) ×2<br>대화 [hp_dorrin/send](../04_Dialogue_Database/hp_dorrin.md#node-send) ×2 |
