# 바위 언덕길 (hill_path)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Rocky Hill Path |
| 상태 | **사용되지 않음** — 본편 어디에서도 들어오는 길이 없는 개발·시범 맵 |
| 위치 | 개발·시범(본편과 이어지지 않음) |
| 크기 | 24×16칸(층·굴 자리 포함) |
| 권장 레벨 | 1 |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/hill_path.json` |
| 기획 메모(원본 note_ko) | 자연 지형 시범 맵(지형 프리셋 도장): 북쪽 높이 3 절벽 띠·동굴 절벽, 서쪽 긴 비탈길(0→3), 동쪽 큰 둔덕, 가운데 바위 노두, 물웅덩이·기름통. 사다리 오르기 지점. 고지 궁수와 지면 고블린으로 고지대 전투를 시험한다. |

## 배치도

![바위 언덕길 배치도](images/hill_path.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

나가는 곳이 없다.

들어오는 맵 이동이 없다. 

## 안의 장소

### 바위 언덕

`hill` · 구역 · `data/maps/hill_path.json:207`

- 적: 고블린 전사 ×4; 고블린 두목 ×1
- 살펴볼 것: 고지 사수 자리(감지 DC 10)
- 물체·장치: 쏟아지는 통 2개(`oil_barrel`, `puddle_barrel`); 상자·담긴 물건(잠김) 1개(`cave_chest`)

## 등장 인물

없다.

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 바위 언덕 | 고블린 전사 (`goblin_warrior`) | 4 | 항상 | — | `319` |
| 바위 언덕 | 고블린 두목 (`goblin_boss`) | 1 | 항상 | — | `358` |

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 바위 언덕(`hill`)

## 살펴보기

**고지 사수 자리** `archer_perch` — 감지 DC 10 · 칸 12,6 · 바위 언덕 · `data/maps/hill_path.json:664`

- 성공: 절벽 위 바닥에 화살 통을 세워 둔 자국과 발자국이 남아 있습니다. 저 높이에서 쏘면 아래를 맞히기가 훨씬 쉬울 겁니다. 비탈로 돌아 오르거나 동쪽 사다리를 타면 저기까지 붙을 수 있겠습니다.
- 실패: 절벽 위에 누가 있던 자리 같은데, 해가 눈에 들어 자세히 보이지 않습니다. 저기서는 이쪽이 훤히 내려다보일 겁니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `oil_barrel` | 쏟아지는 통 | 바위 언덕 | 9,2 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `239` |
| `cave_chest` | 상자·담긴 물건(잠김) | 바위 언덕 | 11,4 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×25, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `255` |
| `puddle_barrel` | 쏟아지는 통 | 바위 언덕 | 11,13 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `273` |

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
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `cave_chest`(잠김 DC 15) ×25<br>시체 — 고블린 두목 `cave_guard` ×9<br>시체 — 고블린 전사 2명(총 ×12) |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 시체 — 고블린 두목 `cave_guard` |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 시체 — 고블린 전사 `hill_archer_b` |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 고블린 두목 `cave_guard`<br>시체 — 고블린 전사 4명(총 ×4) |
| [단단한 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wedge) | 시체 — 고블린 전사 `hill_archer_a` |
| [라즈베리](../07_Item_and_Equipment_Database/item_food.md#raspberry) | 시체 — 고블린 전사 `mound_goblin` |
| [번개 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_lightning_resistance) | 시체 — 고블린 두목 `cave_guard` |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 시체 — 고블린 전사 `path_goblin` |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 고블린 두목 `cave_guard`<br>시체 — 고블린 전사 4명(총 ×4) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 고블린 전사 `path_goblin` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `cave_chest`(잠김 DC 15) |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 시체 — 고블린 전사 `path_goblin` |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 고블린 전사 `hill_archer_a` |
