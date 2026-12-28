# 거인의 돌계단 (giant_stair)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Giant's Stair |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 60×78칸(층·굴 자리 포함) |
| 권장 레벨 | 10(진행표 레벨 10, 경험치 배율 0.8) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/giant_stair.json` |
| 기획 메모(원본 note_ko) | 2막 곁 지역(60×78, 10레벨) — 남쪽 들머리(2)와 채석장(서) → 거인의 단 넷(4·6·8·10, 사람 계단이 좌우로 엇갈림) → 무너진 세 단(11·12·13, 깃발 gs_laid 전에는 못 지나감) → 꼭대기(14). 동쪽 벼랑의 줄(gs_rope)로 먼저 올라가 볼 수 있다. |

## 배치도

![거인의 돌계단 배치도](images/giant_stair.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 멈춘 들판으로 [29, 77] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `stair_entry` | 조건 없음(항상) | `data/maps/giant_stair.json:140` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 거인의 돌계단으로 | 조건 없음(항상) |

## 안의 장소

### 그을린 비탈

`gs_red_dragon` · 구역 · `data/maps/giant_stair.json:11`

- 적: 젊은 적룡 ×1
- 살펴볼 것: 녹아 붙은 방패(생존 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`gs_red_dragon_chest`)
- 사건: 조우 `gs_red_dragon`

### 계단 발치

`stair_foot` · 구역 · 이동 지점 계단 발치 · `data/maps/giant_stair.json:12`

- 사람: [측량사 위다](../03_NPC_Database/gs_wida.md) (꺼짐(`dead_gs_wida`))
- 살펴볼 것: 단에 새긴 끌 자국(조사 DC 12), 위다의 셈(조사 DC 11)
- 물체·장치: 상자·담긴 물건 1개(`wida_crate`)

### 깎다 만 채석장

`quarry` · 구역 · `data/maps/giant_stair.json:13`

- 적: 깎다 만 것 ×3
- 물체·장치: 상자·담긴 물건 1개(`quarry_box`)
- 사건: 조우 `gs_quarry`

### 세 입의 둥지

`nest` · 구역 · `data/maps/giant_stair.json:14`

- 사람: [세 입](../03_NPC_Database/gs_three.md) (꺼짐(`dead_gs_three`))
- 물체·장치: 상자·담긴 물건(잠김) 1개(`nest_hoard`)
- 사건: 조우 `gs_nest`

### (이름 없는 구역 stair_three)

`stair_three` · 구역 · `data/maps/giant_stair.json:15`

- 사람: [하나 더](../03_NPC_Database/gs_golem.md) (꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`))
- 살펴볼 것: 이름이 있는 단(감지 DC 12)

### 거인의 일터

`stair_four` · 구역 · 이동 지점 거인의 일터 · `data/maps/giant_stair.json:16`

- 사람: [보룬](../03_NPC_Database/gs_borun.md) (꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`)); [하나 더](../03_NPC_Database/gs_golem.md) (`gs_laid` 그리고 꺼짐(`dead_gs_golem`))
- 살펴볼 것: 떨어진 세 단(생존 DC 14)
- 드나드는 길: 줄을 잡고 꼭대기로 오르기 🔒
- 사건: 조우 `gs_work`

### 마지막 단

`stair_top` · 구역 · `data/maps/giant_stair.json:17`

- 사람: [보룬](../03_NPC_Database/gs_borun.md) (`gs_met` 그리고 꺼짐(`dead_gs_borun`)); [베스나](../03_NPC_Database/gs_vesna.md) (꺼짐(`dead_gs_vesna`))
- 살펴볼 것: 해의 발치(역사 DC 13)
- 물체·장치: 상자·담긴 물건 1개(`top_bundle`)
- 드나드는 길: 줄을 잡고 꼭대기로 오르기 🔒
- 사건: 조우 `gs_top`

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [측량사 위다](../03_NPC_Database/gs_wida.md) | 계단 발치 | 33,71 | gs_folk | 꺼짐(`dead_gs_wida`) | [gs_wida](../04_Dialogue_Database/gs_wida.md) | `28` |
| [보룬](../03_NPC_Database/gs_borun.md) | 거인의 일터 | 31,31 | gs_giants | 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`) | [gs_borun](../04_Dialogue_Database/gs_borun.md) | `51` |
| [보룬](../03_NPC_Database/gs_borun.md) | 마지막 단 | 27,13 | gs_giants | `gs_met` 그리고 꺼짐(`dead_gs_borun`) | [gs_borun](../04_Dialogue_Database/gs_borun.md) | `63` |
| [베스나](../03_NPC_Database/gs_vesna.md) | 마지막 단 | 31,12 | gs_giants | 꺼짐(`dead_gs_vesna`) | [gs_vesna](../04_Dialogue_Database/gs_vesna.md) | `75` |
| [하나 더](../03_NPC_Database/gs_golem.md) | (이름 없는 구역 `stair_three`) | 23,40 | gs_giants | 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`) | [gs_golem](../04_Dialogue_Database/gs_golem.md) | `98` |
| [하나 더](../03_NPC_Database/gs_golem.md) | 거인의 일터 | 37,30 | gs_giants | `gs_laid` 그리고 꺼짐(`dead_gs_golem`) | [gs_golem](../04_Dialogue_Database/gs_golem.md) | `110` |
| [세 입](../03_NPC_Database/gs_three.md) | 세 입의 둥지 | 29,49 | gs_nest | 꺼짐(`dead_gs_three`) | [gs_chimera](../04_Dialogue_Database/gs_chimera.md) | `122` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 그을린 비탈 | 젊은 적룡 (`young_red_dragon`) | 1 | 항상 | — | `20` |
| 깎다 만 채석장 | 깎다 만 것 (`half_carved`) | 3 | 항상 | — | `134` |

### 조우 덧붙임(증원·정예·전리품)

**gs_quarry** 구역 「깎다 만 채석장」 `data/content/regions/giant_stair_encounters.json:5`


**gs_nest** 구역 「세 입의 둥지」 `data/content/regions/giant_stair_encounters.json:6`


**gs_work** 구역 「거인의 일터」 `data/content/regions/giant_stair_encounters.json:7`


**gs_top** 구역 「마지막 단」 `data/content/regions/giant_stair_encounters.json:8`


**gs_red_dragon** 구역 「그을린 비탈」 `data/content/regions/wild_encounters.json:65`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 그을린 비탈(`gs_red_dragon`), 깎다 만 채석장(`quarry`), 세 입의 둥지(`nest`), 거인의 일터(`stair_four`), 마지막 단(`stair_top`)

## 살펴보기

**녹아 붙은 방패** `gs_red_dragon_sign` — 생존 DC 10 · 칸 48,72 · 그을린 비탈 · `data/maps/giant_stair.json:181`

- 성공: 거인의 방패 두 장이 한 덩어리로 녹아 붙었습니다. 사이에 손자국이 하나 끼어 있습니다.
- 실패: 시커멓게 탄 쇳덩이입니다. 아직 뜨거워 만질 수 없습니다.

**단에 새긴 끌 자국** `step_marks` — 조사 DC 12 · 칸 24,65 · 계단 발치 · `data/maps/giant_stair.json:183`

- 성공: 단마다 거인의 손으로 같은 글을 새겼습니다. 「[b]아래부터. 빈자리부터.[/b] 급하면 무너진다.」 글씨 옆에는 해를 그린 동그라미가 있고, 동그라미 옆에 작은 사람 모양이 하나 앉아 있습니다. 거인치고는 작습니다. — 켜지는 태그 [`gs_order`](../10_World_State_and_Flags/flags_ghij.md#gs_order)
- 실패: 단마다 거인의 손으로 글을 새겼습니다. 해를 그린 동그라미가 옆에 있습니다.

**이름이 있는 단** `grave_step` — 감지 DC 12 · 칸 30,40 · (이름 없는 구역 `stair_three`) · `data/maps/giant_stair.json:199`

- 성공: 이 단의 돌에는 글씨가 있습니다. 이름과 두 개의 날짜. 스무 개쯤 되는 묘비가 반듯하게 맞물려 있습니다. 골렘은 '돌을 가져와라'는 말을 들었고, 이것도 돌입니다. — 켜지는 태그 [`gs_graves`](../10_World_State_and_Flags/flags_ghij.md#gs_graves)
- 실패: 다른 단보다 돌이 작고 얇습니다. 어디선가 가져온 돌입니다.

**떨어진 세 단** `pushed_steps` — 생존 DC 14 · 칸 30,28 · 거인의 일터 · `data/maps/giant_stair.json:215`

- 성공: 바람에 무너진 돌은 옆으로 흩어집니다. 이 돌들은 모두 [b]앞으로[/b] 떨어졌습니다. 가장 큰 조각에 손자국이 둘 남아 있습니다. 젖은 손이 짚었고, 그 물기가 아직 따끔거립니다. — 켜지는 태그 [`gs_pushed`](../10_World_State_and_Flags/flags_ghij.md#gs_pushed)
- 실패: 맨 위의 세 단이 무너져 있습니다. 돌은 새것인데 깨진 자리는 오래된 것도, 어제 것도 있습니다.

**해의 발치** `sun_shadow` — 역사 DC 13 · 칸 30,9 · 마지막 단 · `data/maps/giant_stair.json:233`

- 성공: 여기서도 해는 똑같이 멉니다. 그 대신 다른 것이 보입니다. 해에서 가늘고 검은 금 하나가 곧게 내려와 칼레단의 가장 높은 지붕에 닿아 있습니다. 바늘 같습니다. 해를 붙든 것은 [b]하늘에 있지 않습니다.[/b] — 켜지는 태그 [`gs_needle`](../10_World_State_and_Flags/flags_ghij.md#gs_needle)
- 실패: 여기서도 해는 똑같이 멉니다. 이만큼 올라왔는데, 한 뼘도 가까워지지 않았습니다.

**위다의 셈** `wida_sums` — 조사 DC 11 · 칸 35,70 · 계단 발치 · `data/maps/giant_stair.json:249`

- 성공: 계단의 높이, 하루에 쌓는 단, 하루에 무너지는 단. 종이 수십 장에 같은 셈이 되풀이됩니다. 답은 늘 같습니다. 「사천백 년.」 마지막 장에는 숫자가 없습니다. 「[slow]뭐라고 말하지.[/slow]」 — 켜지는 태그 [`gs_sums`](../10_World_State_and_Flags/flags_ghij.md#gs_sums)
- 실패: 계단을 재고 또 잰 종이들입니다. 답에 밑줄이 여러 번 그어져 있습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `gs_red_dragon_chest` | 상자·담긴 물건(잠김) | 그을린 비탈 | 54,73 | 잠김 DC 20<br>안에 든 것: [번개 줄기](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_lightning) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×420, [판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#plate_armor) ×1, [주문 두루마리: 화염 벽](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_wall_of_fire) ×1<br>내구 12 · AC 15 | `145` |
| `wida_crate` | 상자·담긴 물건 | 계단 발치 | 34,69 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×25, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2<br>내구 8 · AC 15 | `146` |
| `nest_hoard` | 상자·담긴 물건(잠김) | 세 입의 둥지 | 31,46 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×380, [아울베어 알](../07_Item_and_Equipment_Database/item_food.md#owlbear_egg) ×1, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [뱀 송곳니 독소](../07_Item_and_Equipment_Database/item_gear.md#serpent_fang_toxin) ×1, [주문 두루마리: 연쇄 번개](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_chain_lightning) ×1<br>정해진 전리품: [거인 악력의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlets_of_titan_grip)<br>내구 12 · AC 15 | `149` |
| `quarry_box` | 상자·담긴 물건 | 깎다 만 채석장 | 5,71 | 안에 든 것: [마법 방해 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_arcane_interference) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2<br>내구 8 · AC 15 | `161` |
| `top_bundle` | 상자·담긴 물건 | 마지막 단 | 22,10 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [주문 두루마리: 햇살](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sunbeam) ×1<br>내구 8 · AC 15 | `171` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 줄을 잡고 꼭대기로 오르기 | 줄을 타고 내려가기 | 밧줄 | 거인의 일터 42,22 | 마지막 단 40,18 | 이쪽 끝에서만 열 수 있음 → [`gs_rope`](../10_World_State_and_Flags/flags_ghij.md#gs_rope)<br>막힌 쪽 글: 「벼랑에 쇠못만 박혀 있다. 튼튼한 줄이 있어야 오른다.」<br>열릴 때: 「줄이 걸려 있다」 |

## 숨은 것과 함정

- 한쪽에서만 열리는 지름길: 줄을 잡고 꼭대기로 오르기
- 판정으로만 드러나는 단서: 단에 새긴 끌 자국(조사 DC 12) → `gs_order`
- 판정으로만 드러나는 단서: 이름이 있는 단(감지 DC 12) → `gs_graves`
- 판정으로만 드러나는 단서: 떨어진 세 단(생존 DC 14) → `gs_pushed`
- 판정으로만 드러나는 단서: 해의 발치(역사 DC 13) → `gs_needle`
- 판정으로만 드러나는 단서: 위다의 셈(조사 DC 11) → `gs_sums`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 물이 빠짐 `gs_laid` | 물 | {"note": "last_three"} | `data/maps/giant_stair.json:345` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [28, 26] — 밀려 떨어진 단 |
| 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [31, 25] — 밀려 떨어진 단 |
| 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [29, 23] — 밀려 떨어진 단 |
| 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [32, 22] — 밀려 떨어진 단 |
| 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [27, 21] — 밀려 떨어진 단 |
| `gs_met` | 이야기 장면 `sat_together` 칸 [31, 13] — 둘이 앉은 자리 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_gs_borun`](../10_World_State_and_Flags/flags_def.md#dead_gs_borun) | 사라짐: 보룬 ×2 |
| [`dead_gs_golem`](../10_World_State_and_Flags/flags_def.md#dead_gs_golem) | 사라짐: 하나 더 ×2 |
| [`dead_gs_three`](../10_World_State_and_Flags/flags_def.md#dead_gs_three) | 사라짐: 세 입 |
| [`dead_gs_vesna`](../10_World_State_and_Flags/flags_def.md#dead_gs_vesna) | 사라짐: 베스나 |
| [`dead_gs_wida`](../10_World_State_and_Flags/flags_def.md#dead_gs_wida) | 사라짐: 측량사 위다 |
| [`gs_laid`](../10_World_State_and_Flags/flags_ghij.md#gs_laid) | 사라짐: 하나 더; 나타남: 하나 더 |
| [`gs_met`](../10_World_State_and_Flags/flags_ghij.md#gs_met) | 사라짐: 보룬; 나타남: 보룬 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [gs_borun](../04_Dialogue_Database/gs_borun.md) | 의 보룬에게 말 걸기(칸 31,31) — 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`); 의 보룬에게 말 걸기(칸 27,13) — `gs_met` 그리고 꺼짐(`dead_gs_borun`) |
| 대화 | [gs_chimera](../04_Dialogue_Database/gs_chimera.md) | 의 세 입에게 말 걸기(칸 29,49) — 꺼짐(`dead_gs_three`) |
| 대화 | [gs_golem](../04_Dialogue_Database/gs_golem.md) | 의 하나 더에게 말 걸기(칸 23,40) — 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`); 의 하나 더에게 말 걸기(칸 37,30) — `gs_laid` 그리고 꺼짐(`dead_gs_golem`) |
| 대화 | [gs_vesna](../04_Dialogue_Database/gs_vesna.md) | 의 베스나에게 말 걸기(칸 31,12) — 꺼짐(`dead_gs_vesna`) |
| 대화 | [gs_wida](../04_Dialogue_Database/gs_wida.md) | 의 측량사 위다에게 말 걸기(칸 33,71) — 꺼짐(`dead_gs_wida`) |
| 컷신 | [giant_stair_arrive](../06_Event_Database/cutscenes.md#giant_stair_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [마지막 단](../05_Quest_Database/sq_last_step.md) | 퀘스트 단계 alone (완료), 퀘스트 단계 borun, 퀘스트 단계 laid, 퀘스트 단계 lost (실패), 퀘스트 단계 met (완료), 퀘스트 단계 pushed, 퀘스트 단계 rope, 퀘스트 단계 stopped (완료), 퀘스트 단계 vesna, 퀘스트 단계 vesna_yes, 퀘스트 시작 |
| [다수결](../05_Quest_Database/sq_three_mouths.md) | 퀘스트 단계 dead (완료), 퀘스트 단계 met, 퀘스트 단계 rope, 퀘스트 단계 voted (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [거인 악력의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlets_of_titan_grip) | 정해진 상자 `nest_hoard` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 측량사 위다 `wida` — 조건: 꺼짐(`dead_gs_wida`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `gs_red_dragon_chest`(잠김 DC 20) ×420<br>물체·상자 `wida_crate` ×25<br>물체·상자 `nest_hoard`(잠김 DC 20) ×380<br>물체·상자 `quarry_box` ×70<br>물체·상자 `top_bundle` ×120<br>품·시체 — 측량사 위다 `wida` ×11 — 조건: 꺼짐(`dead_gs_wida`) |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 품·시체 — 측량사 위다 `wida` — 조건: 꺼짐(`dead_gs_wida`) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 젊은 적룡 `gs_red_dragon_0` |
| [돌아오는 돌망치](../07_Item_and_Equipment_Database/magic_weapons.md#returning_stonehammer) | 이름 있는 전리품 — 보룬 `borun` — 조건: 꺼짐(`gs_met`) 그리고 꺼짐(`dead_gs_borun`)<br>대화 [gs_borun/stop2](../04_Dialogue_Database/gs_borun.md#node-stop2)<br>대화 [gs_borun/hammer](../04_Dialogue_Database/gs_borun.md#node-hammer) |
| [마법 방해 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_arcane_interference) | 물체·상자 `quarry_box` ×2 |
| [뱀 송곳니 독소](../07_Item_and_Equipment_Database/item_gear.md#serpent_fang_toxin) | 물체·상자 `nest_hoard`(잠김 DC 20) |
| [버섯 수프](../07_Item_and_Equipment_Database/item_food.md#mushroom_soup) | 품·시체 — 측량사 위다 `wida` — 조건: 꺼짐(`dead_gs_wida`) |
| [번개 줄기](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_lightning) | 물체·상자 `gs_red_dragon_chest`(잠김 DC 20) ×3 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `wida_crate` ×2 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 측량사 위다 `wida` — 조건: 꺼짐(`dead_gs_wida`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `quarry_box` ×2 |
| [아울베어 알](../07_Item_and_Equipment_Database/item_food.md#owlbear_egg) | 물체·상자 `nest_hoard`(잠김 DC 20) |
| [와이번 독소](../07_Item_and_Equipment_Database/item_gear.md#wyvern_toxin) | 대화 [gs_wida/got](../04_Dialogue_Database/gs_wida.md#node-got) |
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 시체 — 젊은 적룡 `gs_red_dragon_0` |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 시체 — 깎다 만 것 `gs_half_0`<br>시체 — 하나 더 2명(총 ×2) |
| [주문 두루마리: 연쇄 번개](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_chain_lightning) | 물체·상자 `nest_hoard`(잠김 DC 20) |
| [주문 두루마리: 햇살](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sunbeam) | 물체·상자 `top_bundle` |
| [주문 두루마리: 화염 벽](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_wall_of_fire) | 물체·상자 `gs_red_dragon_chest`(잠김 DC 20) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 젊은 적룡 `gs_red_dragon_0` ×3 |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `nest_hoard`(잠김 DC 20)<br>물체·상자 `top_bundle` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 깎다 만 것 `gs_half_1`<br>시체 — 하나 더 `one_more` — 조건: 꺼짐(`gs_laid`) 그리고 꺼짐(`dead_gs_golem`) |
| [판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#plate_armor) | 물체·상자 `gs_red_dragon_chest`(잠김 DC 20) |
| [폭풍 부름 삼지창](../07_Item_and_Equipment_Database/magic_weapons.md#stormcaller_trident) | 이름 있는 전리품 — 베스나 `vesna` — 조건: 꺼짐(`dead_gs_vesna`)<br>대화 [gs_vesna/gift](../04_Dialogue_Database/gs_vesna.md#node-gift) |
