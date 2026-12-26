# 시험 동굴 (test_arena)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Test Cave |
| 상태 | **사용되지 않음** — 본편 어디에서도 들어오는 길이 없는 개발·시범 맵 |
| 위치 | 개발·시범(본편과 이어지지 않음) |
| 크기 | 16×12칸(층·굴 자리 포함) |
| 권장 레벨 | — |
| 빛 | dark |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/test_arena.json` |
| 기획 메모(원본 note_ko) | 4단계 최소 화면 시험 맵(3/4 탑뷰). 풀밭(가연성)·물웅덩이·2단계 바위 턱(오르기 지점)·기름통·화로. 그림은 던전 에셋 키트. |

## 배치도

![시험 동굴 배치도](images/test_arena.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

나가는 곳이 없다.

들어오는 맵 이동이 없다. 

## 안의 장소

### (이름 없는 구역 arena)

`arena` · 구역 · `data/maps/test_arena.json:123`

- 사람: [goblin_a](../03_NPC_Database/test_arena__goblin_a.md)
- 살펴볼 것: 오래된 해골(조사 DC 12)
- 물체·장치: 쏟아지는 통 1개(`oil_barrel`); 상자·담긴 물건(잠김) 1개(`chest`)
- 함정: `dart_plate`

## 등장 인물

없다.

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| (이름 없는 구역 `arena`) | [goblin_a](../03_NPC_Database/test_arena__goblin_a.md) (`None`) | 1 | 항상 | — | `204` |

## 살펴보기

**오래된 해골** `old_skeleton` — 조사 DC 12 · 칸 5,8 · (이름 없는 구역 `arena`) · `data/maps/test_arena.json:477`

- 성공: 뼈 사이를 헤치자 녹슨 도둑 도구가 나옵니다. 아무래도 자물쇠를 따던 사람이었던 모양입니다. — 얻는 것 [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools)
- 실패: 오래된 해골인데, 뼈가 묘하게 한쪽으로 몰려 있습니다. 헤집어 봐도 먼지만 납니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `oil_barrel` | 쏟아지는 통 | (이름 없는 구역 `arena`) | 8,3 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `138` |
| `chest` | 상자·담긴 물건(잠김) | (이름 없는 구역 `arena`) | 13,10 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×30, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>주인: `goblin_warrior`(훔치면 범죄)<br>내구 12 · AC 15 | `154` |

## 숨은 것과 함정

- 함정 `dart_plate` 칸 6,7 — 발견 DC 13, 해체 DC 13, 내성 민첩 DC 13, 2d4 piercing

## 상태 변화


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md) | 의 goblin_a에게 말 걸기(칸 12,3); 주인 있는 상자 `chest`를 건드림 |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | 퀘스트 시작 |
| [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) | 퀘스트 단계 chest, 퀘스트 단계 fed, 퀘스트 단계 ledge, 퀘스트 단계 peace (완료), 퀘스트 단계 toll, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `chest`(잠김 DC 15) ×30 |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 살펴보기 「오래된 해골」 성공 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `chest`(잠김 DC 15) ×2 |
