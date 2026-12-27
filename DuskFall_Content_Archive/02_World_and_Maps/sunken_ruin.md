# 가라앉은 성소 협곡 (sunken_ruin)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Sunken Sanctum Gorge |
| 상태 | **사용되지 않음** — 본편 어디에서도 들어오는 길이 없는 개발·시범 맵 |
| 위치 | 개발·시범(본편과 이어지지 않음) |
| 크기 | 32×24칸(층·굴 자리 포함) |
| 권장 레벨 | 1 |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/sunken_ruin.json` |
| 기획 메모(원본 note_ko) | 유적 지형 시범 맵(2026-12-19 — art.terrain ruin, 유적 실험실 견본 6). tools/style_lab/ruin/gen_game_map.py가 ruin_map.gd에서 만든다 — 손으로 고치지 말고 생성기를 고친다. 고리 단(물가 2·4·6·8)·뒤 바위벽 12·북쪽 회랑 단 8·가운데 섬·남쪽 협곡 출구, 계단 10곳(오르기 지점). |

## 배치도

![가라앉은 성소 협곡 배치도](images/sunken_ruin.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

나가는 곳이 없다.

들어오는 맵 이동이 없다. 

## 안의 장소

### (이름 없는 구역 gorge)

`gorge` · 구역 · `data/maps/sunken_ruin.json:601`

- 적: 고블린 전사 ×3

## 등장 인물

없다.

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| (이름 없는 구역 `gorge`) | 고블린 전사 (`goblin_warrior`) | 3 | 항상 | — | `641` |

## 살펴보기

없다.

## 물체·장치·상자

없다.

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
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 고블린 전사 3명(총 ×3) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 시체 — 고블린 전사 3명(총 ×17) |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 고블린 전사 3명(총 ×3) |
| [돼지 등심](../07_Item_and_Equipment_Database/item_food.md#pork_loin) | 시체 — 고블린 전사 `gallery_goblin` |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 고블린 전사 3명(총 ×3) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 고블린 전사 `gallery_goblin` |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 고블린 전사 2명(총 ×2) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 시체 — 고블린 전사 `gallery_goblin` |
