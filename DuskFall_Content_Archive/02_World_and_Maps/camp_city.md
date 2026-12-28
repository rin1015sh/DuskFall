# 성문 밖 여인숙 마당 (camp_city)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Inn Yard by the City Gate |
| 상태 | **구현 완료** |
| 위치 | 공용 |
| 크기 | 95×38칸(층·굴 자리 포함, 바깥 50×38) |
| 권장 레벨 | — |
| 빛 | dim |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/camp_city.json` |
| 기획 메모(원본 note_ko) | 긴 휴식 장소(룰북 7단계 캠프: 별도 장면). tools/maps/camps.py가 굽는다. 쉬는 동료는 camp_spots의 제 자리에 선다. 캠프지기(부활·재분배·보급관). |

## 배치도

![성문 밖 여인숙 마당 배치도](images/camp_city.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 캠프 떠나기 [23, 37] | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | `return` | 조건 없음(항상) | `data/maps/camp_city.json:289` |

도착 자리가 `return`인 길은 떠나온 맵의 떠나온 자리로 돌아간다(여기 적힌 맵은 적힌 곳이 없을 때의 기본값 — scripts/rules/travel.gd:41).

들어오는 맵 이동이 없다. 긴 휴식(캠프로) 때 들어온다.

## 안의 장소

### 여인숙 식당

`camp_inn` · 건물 1층 · `data/maps/camp_city.json:466`

도면 메모: 여인숙 식당

- 배치된 콘텐츠 없음

### 마구간과 다락 침상

`camp_stable` · 건물 1층 · `data/maps/camp_city.json:488`

도면 메모: 마구간과 다락 침상

- 배치된 콘텐츠 없음

### 그 밖의 자리

`_outside` · 나머지

- 사람: [리네](../03_NPC_Database/rine_child.md) (`torvan_daughter_woken` 그리고 꺼짐(`torvan_left`)); [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md); [사이라 벨](../03_NPC_Database/sayra.md) (`act1_refugees_saved` 그리고 `ashcloak_truce`); [이렌 콜](../03_NPC_Database/iren.md) ((`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)); [오르소 케인](../03_NPC_Database/orso.md) (`orso_freed`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [리네](../03_NPC_Database/rine_child.md) | 구역 밖 | 22,23 | — | `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) | [rine_camp](../04_Dialogue_Database/rine_camp.md) | `280` |
| [캠프지기 우르사](../03_NPC_Database/camp__camp_keeper.md) | 구역 밖 | 30,19 | — | 항상 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | `281` |
| [사이라 벨](../03_NPC_Database/sayra.md) | 구역 밖 | 36,20 | — | `act1_refugees_saved` 그리고 `ashcloak_truce` | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | `282` |
| [이렌 콜](../03_NPC_Database/iren.md) | 구역 밖 | 13,21 | — | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `283` |
| [오르소 케인](../03_NPC_Database/orso.md) | 구역 밖 | 17,26 | — | `orso_freed` | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | `284` |

## 적

없다.

## 살펴보기

없다.

## 물체·장치·상자

없다.

## 숨은 것과 함정

없다.

## 상태 변화

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 나타남: 사이라 벨 |
| [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) | 나타남: 사이라 벨 |
| [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) | 나타남: 이렌 콜 |
| [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) | 나타남: 이렌 콜 |
| [`iren_went_home`](../10_World_State_and_Flags/flags_ghij.md#iren_went_home) | 사라짐: 이렌 콜 |
| [`orso_freed`](../10_World_State_and_Flags/flags_opqr.md#orso_freed) | 나타남: 오르소 케인 |
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | 나타남: 리네 |
| [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) | 사라짐: 리네 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [camp_keeper](../04_Dialogue_Database/camp_keeper.md) | 의 산적 두목에게 말 걸기(칸 30,19) |
| 대화 | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | 의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) |
| 대화 | [recruit_orso_camp](../04_Dialogue_Database/recruit_orso_camp.md) | 의 오르소 케인에게 말 걸기(칸 17,26) — `orso_freed` |
| 대화 | [recruit_sayra](../04_Dialogue_Database/recruit_sayra.md) | 의 사이라 벨에게 말 걸기(칸 36,20) — `act1_refugees_saved` 그리고 `ashcloak_truce` |
| 대화 | [rine_camp](../04_Dialogue_Database/rine_camp.md) | 의 리네에게 말 걸기(칸 22,23) — `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [멈춘 숨](../05_Quest_Database/cq_iren.md) | 퀘스트 시작 |
| [입장료](../05_Quest_Database/cq_orso.md) | 퀘스트 단계 end_unvisited (완료), 퀘스트 시작 |
| [놓은 손](../05_Quest_Database/cq_sayra.md) | 퀘스트 단계 joined, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 산적 두목 `camp_keeper` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 시체 — 산적 두목 `camp_keeper` ×14<br>품·시체 — 리네 `rine` ×11 — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 품·시체 — 리네 `rine` — 조건: `torvan_daughter_woken` 그리고 꺼짐(`torvan_left`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 시체 — 산적 두목 `camp_keeper` |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 산적 두목 `camp_keeper` |
| [주문 두루마리: 바위 피부](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_stoneskin) | 시체 — 산적 두목 `camp_keeper` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 시체 — 산적 두목 `camp_keeper` |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 시체 — 산적 두목 `camp_keeper` |
| [흰 버섯](../07_Item_and_Equipment_Database/item_food.md#white_mushroom) | 시체 — 산적 두목 `camp_keeper` |
