# 무너진 초소 (fallen_watch)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Fallen Watch |
| 상태 | **구현 완료** |
| 위치 | 1막 |
| 크기 | 116×30칸(층·굴 자리 포함, 바깥 46×30) |
| 권장 레벨 | 1(진행표 레벨 1, 경험치 배율 1.2) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/fallen_watch.json` |
| 기획 메모(원본 note_ko) | 7단계 수직 슬라이스 구역: 입구 캠프 + 전투 구역 3곳(룰북 9단계 예시 전투 1·2·3). 동굴은 어둠, 바깥은 낮(고정 조명). |

## 배치도

![무너진 초소 배치도](images/fallen_watch.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 잿개울 골짜기로 [44, 25] | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | `fallen_watch_entry` | 조건 없음(항상) | `data/maps/fallen_watch.json:448` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 무너진 감시탑으로 | 조건 없음(항상) |

## 안의 장소

### 고블린 동굴

`cave` · 구역 · `data/maps/fallen_watch.json:87`

- 적: 고블린 전사 ×4
- 살펴볼 것: 벽의 낡은 문자(비전학 DC 13), 행렬 짐 더미(조사 DC 5)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`cave_chest`); 굴릴 수 있는 바위 1개(`cave_boulder`); 부수면 일이 생기는 물체 1개(`cave_wedge`)
- 함정: `cave_dart_plate`
- 드나드는 길: 바닥 창으로 밧줄 타고 내려가기 🔒

### 남쪽 오솔길

`clearing` · 구역 · 이동 지점 남쪽 오솔길 · `data/maps/fallen_watch.json:87`

- 사람: [회색귀 두목 그루샥](../03_NPC_Database/grushak.md); [쓰러진 상인 하몬](../03_NPC_Database/hamon.md)
- 적: 고블린 전사 ×3
- 살펴볼 것: 발자국(생존 DC 12), 마차 위 쪽지(판정 없음), 쓰러진 행렬(의학 DC 10)
- 물체·장치: 쏟아지는 통 1개(`oil_barrel`); 상자·담긴 물건 1개(`goblin_stash`); 떨어뜨릴 수 있는 물체 1개(`clearing_meat_rack`); 터지는 물체 1개(`clearing_keg`)

### 절벽 위

`cliff` · 구역 · 이동 지점 절벽 아래 · `data/maps/fallen_watch.json:87`

- 사람: [토르방 하르크](../03_NPC_Database/torvan.md)
- 적: 오우거 ×2; 고블린 전사 ×4
- 살펴볼 것: 절벽 위 바위(감지 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`raider_chest`); 굴릴 수 있는 바위 1개(`cliff_boulder`); 부수면 일이 생기는 물체 1개(`cliff_wedge`)
- 함정: `cliff_rockfall`
- 사건: 컷신 `watch_torvan`([무너진 초소](../02_World_and_Maps/fallen_watch.md)); 조우 `fw_cliff`

### 쓰러진 감시탑 속

`toppled_tower_f2` · 층·지하·굴 · `data/maps/fallen_watch.json:87`

- 살펴볼 것: 금 간 바닥(생존 DC 10), 탑지기의 수첩(역사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`tower_crate`)
- 드나드는 길: 부러진 밑동으로 기어들기; 탑 머리로 나가기(절벽 들판); 바닥 창으로 밧줄 타고 내려가기 🔒

### 그 밖의 자리

`_outside` · 나머지

- 사람: [이세른 몰라스](../03_NPC_Database/isern.md)
- 살펴볼 것: 감시탑 비문(역사 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`supply_crate`); 쏟아지는 통 1개(`camp_water`)
- 드나드는 길: 부러진 밑동으로 기어들기; 탑 머리로 나가기(절벽 들판)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [토르방 하르크](../03_NPC_Database/torvan.md) | 절벽 위 | 43,7 | — | 항상 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) | `299` |
| [이세른 몰라스](../03_NPC_Database/isern.md) | 구역 밖 | 8,10 | — | 항상 | [recruit_isern](../04_Dialogue_Database/recruit_isern.md) | `300` |
| [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) | 남쪽 오솔길 | 4,25 | — | 항상 | [dying_merchant](../04_Dialogue_Database/dying_merchant.md) | `315` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 고블린 동굴 | 고블린 전사 (`goblin_warrior`) | 4 | 항상 | — | `301` |
| 남쪽 오솔길 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) (`goblin_boss`) | 1 | 항상 | — | `305` |
| 남쪽 오솔길 | 고블린 전사 (`goblin_warrior`) | 3 | 항상 | — | `306` |
| 절벽 위 | 오우거 (`ogre`) | 2 | 항상 | — | `309` |
| 절벽 위 | 고블린 전사 (`goblin_warrior`) | 4 | 항상 | — | `311` |

### 조우 덧붙임(증원·정예·전리품)

**fw_cliff** 구역 「절벽 위」 `data/content/encounters.json:5`

- 전리품: [약탈자 상자의 열쇠](../07_Item_and_Equipment_Database/item_misc.md#raider_key) — `cliff_ogre_a`가 지님

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 고블린 동굴(`cave`), 남쪽 오솔길(`clearing`)

## 살펴보기

**벽의 낡은 문자** `cave_runes` — 비전학 DC 13 · 칸 15,2 · 고블린 동굴 · `data/maps/fallen_watch.json:212`

- 성공: 옛 초소에서 남긴 경고문입니다. 「절벽 위 큰 놈은 열쇠를 목에 건다.」 — 켜지는 태그 [`raider_key_hint`](../10_World_State_and_Flags/flags_opqr.md#raider_key_hint) · 배경 목표 `decipher_text`
- 실패: 옛 초소에서 쓰던 글씨인데 습기에 다 뭉개졌습니다. 「절벽 위」와 「열쇠」라는 말만 겨우 읽힙니다.

**발자국** `clearing_tracks` — 생존 DC 12 · 칸 6,20 · 남쪽 오솔길 · `data/maps/fallen_watch.json:222`

- 성공: 고블린 넷이 지나갔고, 그중 하나는 몸이 무겁습니다. 동쪽 풀숲으로 돌아가면 눈에 덜 띄겠습니다.
- 실패: 고블린 발자국이 잔뜩 엉켜 있어서, 몇인지 세다가 번번이 놓칩니다. 동쪽 풀은 밟힌 데가 없군요.

**마차 위 쪽지** `hamon_note` — 판정 없음 · 칸 3,26 · 남쪽 오솔길 · `data/maps/fallen_watch.json:232`

- 성공: 마차 위에 쪽지가 한 장 남아 있습니다. 「잿개울 사당 사제에게 약값 외상 남음 — 하몬」 — 켜지는 태그 [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer)
- 실패: 마차에 꽂힌 쪽지가 빗물에 번져 「잿개울」과 「외상」만 읽힙니다. 누군가 갚지 못한 빚이 있는 모양입니다.

**쓰러진 행렬** `caravan_wreck` — 의학 DC 10 · 칸 5,26 · 남쪽 오솔길 · `data/maps/fallen_watch.json:239`

- 성공: 죽은 이들의 손등에도 당신과 같은 반원이 있습니다. 낙인이 있는 사람만 쓰러진 뒤에도 숨이 붙어 있었습니다. 고블린의 칼에 [red]숨이 끊기기 전까지는[/red] 말입니다.
- 실패: 시신들이 하나같이 손등을 움켜쥐고 있습니다. 당신이 손가락을 떼어 보려 해도 이미 뻣뻣하게 굳었습니다.

**행렬 짐 더미** `caravan_packs` — 조사 DC 5 · 칸 27,10 · 고블린 동굴 · `data/maps/fallen_watch.json:254`

- 성공: 식량은 다 털렸는데, 고블린도 안 가져간 작은 나무 말이 하나 남아 있습니다. 다리 하나는 아직 깎다 만 나무토막입니다. 바닥에는 서툰 글씨로 '리네'라고 새겨져 있네요. — 켜지는 태그 [`found_wooden_horse`](../10_World_State_and_Flags/flags_def.md#found_wooden_horse)
- 실패: 찢어진 짐 자루들인데 식량은 부스러기까지 털렸습니다. 자루 하나에서 딱딱한 것이 만져집니다. 아무래도 장작 토막 같습니다.

**감시탑 비문** `watch_inscription_stone` — 역사 DC 12 · 칸 9,10 · 구역 밖 · `data/maps/fallen_watch.json:270`

- 성공: 비문에 감시탑의 순찰 기록이 새겨져 있습니다. 「일곱째 순찰. 해 기우는 쪽을 지켜라. 저녁이 오면 문을 닫고, 종이 울리면 열어라. 순찰 기록: 동쪽 길 이상 없음. 늑대 둘. 상인 행렬 하나, 통과. ─────(긁힘)─────」 끝에는 누가 반원 하나와 그 아래 줄 다섯을 덧새겨 두었습니다. — 켜지는 태그 [`watch_inscription_read`](../10_World_State_and_Flags/flags_wxyz.md#watch_inscription_read)
- 실패: 오래된 순찰 기록인데 닳아서 읽기가 어렵습니다. 끝에 누가 반원 하나를 덧새겨 두었습니다.

**절벽 위 바위** `cliff_boulder_look` — 감지 DC 11 · 칸 40,9 · 절벽 위 · `data/maps/fallen_watch.json:286`

- 성공: 절벽 끝에 바위 하나가 나무 쐐기에 걸려 있습니다. 쐐기만 빠지면 남쪽 들로 곧장 굴러 내려갈 자리입니다.
- 실패: 절벽 끝에 바위 하나가 얹혀 있습니다. 계속 올려다보고 있으면 지금도 떨어지는 중인 것만 같습니다.

**금 간 바닥** `tower_crack` — 생존 DC 10 · 칸 98,4 · 쓰러진 감시탑 속 · `data/maps/fallen_watch.json:506`

- 성공: 앞쪽 돌바닥은 밑이 비어 있고, 그 아래는 동굴입니다. 가운데 넷은 한 사람 무게도 버티지 못합니다. 벽에 붙어서 지나가면 되겠습니다.
- 실패: 돌바닥에 금이 가 있고, 아래쪽 어딘가에서 물소리가 납니다. 어디를 디뎌야 할지는 잘 모르겠군요.

**탑지기의 수첩** `tower_log` — 역사 DC 10 · 칸 107,6 · 쓰러진 감시탑 속 · `data/maps/fallen_watch.json:518`

- 성공: 탑지기의 수첩에서 마지막 장이 펼쳐집니다. 「[letter]해가 한 번 꿀렁하더니 땅이 따라 꿀렁했다. 탑이 운다. 내려가야 하는데 [tremble]계단이 벽이 되었다.[/tremble][/letter]」
- 실패: 탑지기의 수첩은 물에 젖어 글씨가 다 번졌습니다. 알아볼 수 있는 것은 '해'라는 글자뿐입니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `supply_crate` | 상자·담긴 물건 | 구역 밖 | 2,2 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 8 · AC 15 | `100` |
| `cave_chest` | 상자·담긴 물건(잠김) | 고블린 동굴 | 28,10 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×50, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×3, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `103` |
| `oil_barrel` | 쏟아지는 통 | 남쪽 오솔길 | 15,21 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `113` |
| `oil_barrel` | 쏟아지는 통 | 남쪽 오솔길 | 12,23 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `113` |
| `goblin_stash` | 상자·담긴 물건 | 남쪽 오솔길 | 18,19 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 12 · AC 15 | `117` |
| `raider_chest` | 상자·담긴 물건(잠김) | 절벽 위 | 43,2 | 잠김 DC 20, 열쇠 `raider_key`<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×200, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>정해진 전리품: [망꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#lookouts_shield)<br>내구 12 · AC 15 | `128` |
| `cave_boulder` | 굴릴 수 있는 바위 | 고블린 동굴 | 27,4 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 10칸)<br>내구 60 · AC 17 | `139` |
| `cave_wedge` | 부수면 일이 생기는 물체 | 고블린 동굴 | 27,3 | 부수면 → 굴러가는 바위 cave_boulder<br>내구 6 · AC 12 | `148` |
| `cliff_boulder` | 굴릴 수 있는 바위 | 절벽 위 | 41,7 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `150` |
| `cliff_wedge` | 부수면 일이 생기는 물체 | 절벽 위 | 41,6 | 부수면 → 굴러가는 바위 cliff_boulder<br>내구 6 · AC 12 | `159` |
| `clearing_meat_rack` | 떨어뜨릴 수 있는 물체 | 남쪽 오솔길 | 17,23 | 부서지면 반경 1칸 1d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `161` |
| `clearing_keg` | 터지는 물체 | 남쪽 오솔길 | 9,19 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `172` |
| `camp_water` | 쏟아지는 통 | 구역 밖 | 4,5 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `182` |
| `tower_crate` | 상자·담긴 물건 | 쓰러진 감시탑 속 | 110,3 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×20, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 8 · AC 15 | `503` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 부러진 밑동으로 기어들기 | 오솔길로 나가기 | 굴 입구 | 구역 밖 5,14 | 쓰러진 감시탑 속 91,5 | 항상 |
| 탑 머리로 나가기(절벽 들판) | 쓰러진 탑 속으로 들어가기 | 굴 입구 | 쓰러진 감시탑 속 113,4 | 구역 밖 31,13 | 항상 |
| 바닥 창으로 밧줄 타고 내려가기 | 밧줄 타고 탑 속으로 오르기 | 밧줄 | 쓰러진 감시탑 속 103,4 | 고블린 동굴 20,11 | 이쪽 끝에서만 열 수 있음 → [`watch_rope_down`](../10_World_State_and_Flags/flags_wxyz.md#watch_rope_down)<br>막힌 쪽 글: 「천장에 구멍이 보이지만 손이 닿지 않습니다. 누가 위에서 밧줄을 내려 주어야 합니다」<br>열릴 때: 「당신은 밧줄을 내렸습니다. 이제 동굴과 탑 속을 오갈 수 있습니다」 |

## 숨은 것과 함정

- 함정 `cave_dart_plate` 칸 14,6 — 발견 DC 13, 해체 DC 13, 내성 민첩 DC 13, 2d4 piercing
- 함정 `cliff_rockfall` 칸 33,6 — 발견 DC 15, 해체 DC 15, 내성 민첩 DC 13, 2d10 bludgeoning
- 한쪽에서만 열리는 지름길: 바닥 창으로 밧줄 타고 내려가기
- 판정으로만 드러나는 단서: 벽의 낡은 문자(비전학 DC 13) → `raider_key_hint`
- 판정으로만 드러나는 단서: 마차 위 쪽지(판정 없음) → `heard_ashbrook_healer`
- 판정으로만 드러나는 단서: 행렬 짐 더미(조사 DC 5) → `found_wooden_horse`
- 판정으로만 드러나는 단서: 감시탑 비문(역사 DC 12) → `watch_inscription_read`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`knows_cave_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_chest) | 지도 표시 | 식량 상자(열쇠 없음) {"object": "cave_chest"} | `data/maps/fallen_watch.json:90` |
| 깃발이 켜지면 [`knows_cave_ledge`](../10_World_State_and_Flags/flags_klmn.md#knows_cave_ledge) | 지도 표시 | 바위 턱의 숨은 고블린 {"spawn": "cave_gob_a"} | `data/maps/fallen_watch.json:91` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `watch_rope_down` | 배경 `cave_shaft`(shaft) — 이 나타남 |

- 무너지는 바닥 2곳: `cliff_sinkhole`, `tower_crack_floor`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [dead_caravan](../04_Dialogue_Database/dead_caravan.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `caravan_wreck` — `corpse` 그리고 꺼짐(`dead_caravan_done`) |
| 대화 | [dying_merchant](../04_Dialogue_Database/dying_merchant.md) | 의 산적에게 말 걸기(칸 4,25) |
| 대화 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md) | 의 고블린 두목에게 말 걸기(칸 14,22) |
| 대화 | [recruit_isern](../04_Dialogue_Database/recruit_isern.md) | 의 이세른 몰라스에게 말 걸기(칸 8,10) |
| 대화 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) | 의 토르방 하르크에게 말 걸기(칸 43,7) |
| 컷신 | [watch_arrive](../06_Event_Database/cutscenes.md#watch_arrive) | {"arrive": true} |
| 컷신 | [watch_torvan](../06_Event_Database/cutscenes.md#watch_torvan) | {"zone": "cliff"} — 꺼짐([동행: torvan]) 그리고 꺼짐(`torvan_recruited`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | 퀘스트 시작 |
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | 퀘스트 시작 |
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | 퀘스트 시작 |
| [무너진 감시탑의 고블린](../05_Quest_Database/fallen_watch_goblins.md) | 퀘스트 단계 cave (완료), 퀘스트 단계 chest, 퀘스트 단계 clearing, 퀘스트 단계 fed, 퀘스트 단계 ledge, 퀘스트 단계 peace (완료), 퀘스트 단계 toll, 퀘스트 시작 |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 healer_hint, 퀘스트 단계 marked, 퀘스트 시작 |
| [잿개울의 치유사](../05_Quest_Database/mq_healer.md) | 퀘스트 단계 go, 퀘스트 시작 |
| [감시탑의 비문](../05_Quest_Database/watch_inscription.md) | 퀘스트 단계 cave (완료), 퀘스트 단계 joined, 퀘스트 단계 rune, 퀘스트 단계 scholar, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 산적 `hamon` |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 고블린 전사 7명(총 ×7) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `cave_chest`(잠김 DC 15) ×50<br>물체·상자 `goblin_stash` ×80<br>물체·상자 `raider_chest`(잠김 DC 20) ×200<br>물체·상자 `tower_crate` ×20<br>시체 — 고블린 두목 `camp_boss` ×2<br>시체 — 고블린 전사 6명(총 ×18)<br>시체 — 오우거 2명(총 ×11)<br>시체 — 산적 `hamon` ×3<br>새 게임 시작 소지품 ×40 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `supply_crate` ×2<br>물체·상자 `cave_chest`(잠김 DC 15) ×3<br>물체·상자 `goblin_stash` ×2<br>물체·상자 `tower_crate` ×2<br>새 게임 시작 소지품 ×4 |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 고블린 두목 `camp_boss`<br>시체 — 고블린 전사 11명(총 ×11) |
| [대곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatclub) | 시체 — 오우거 2명(총 ×2) |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 새 게임 시작 소지품 |
| [망꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#lookouts_shield) | 정해진 상자 `raider_chest` |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 시체 — 고블린 전사 2명(총 ×2)<br>시체 — 오우거 `cliff_ogre_a` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `goblin_stash` |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 고블린 두목 `camp_boss`<br>시체 — 고블린 전사 11명(총 ×11)<br>시체 — 산적 `hamon` |
| [약탈자 상자의 열쇠](../07_Item_and_Equipment_Database/item_misc.md#raider_key) | 이름 있는 전리품 — 오우거 `cliff_ogre_a` |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 고블린 두목 `camp_boss`<br>시체 — 오우거 `cliff_ogre_b` |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `raider_chest`(잠김 DC 20) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `cave_chest`(잠김 DC 15)<br>시체 — 고블린 두목 `camp_boss`<br>시체 — 산적 `hamon`<br>대화 [dying_merchant/tl_stay](../04_Dialogue_Database/dying_merchant.md#node-tl_stay)<br>새 게임 시작 소지품 |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 시체 — 오우거 2명(총 ×2) |
| [함정 해체 도구](../07_Item_and_Equipment_Database/item_tool.md#trap_disarm_kit) | 새 게임 시작 소지품 |
