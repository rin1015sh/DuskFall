# 종골 (drowned_bells)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Bellhollow |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 219×84칸(층·굴 자리 포함, 바깥 84×84) |
| 권장 레벨 | 3(진행표 레벨 3, 경험치 배율 1.0) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/drowned_bells.json` |
| 기획 메모(원본 note_ko) | 월드 확장 R1(84×84) — 동쪽 둑 밑 들머리(높이 2) → 북쪽 물가 말뚝마을(5, 거점) → 둑마루(7, 수문 감개) → 물이 빠지면 아랫마을(1, 전투) → 주물 공방(2층+지하: 조율종 차례, 둘째 수문) → 종탑(3층, 버티기) → 종 구덩이(굴, 보스 하겐). 남쪽 물가 인양꾼 야영지(전투·협상·훔치기). 숨은 길: 북서 채석장(8) → 밧줄로 종탑 3층·부두에서 공방 2층. 물: floods lower(db_lower_dry)·pit(db_pit_dry). |

## 배치도

![종골 배치도](images/drowned_bells.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 잿개울 골짜기로 [82, 60] | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | `drowned_bells_entry` | 조건 없음(항상) | `data/maps/drowned_bells.json:190` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 종골로 | 조건 없음(항상) |

## 안의 장소

### 약초 할멈의 물가

`db_hag` · 구역 · `data/maps/drowned_bells.json:11`

- 적: 악어 ×2; 녹색 마귀할멈 ×1
- 살펴볼 것: 말뚝에 묶인 인형들(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`db_hag_chest`)
- 사건: 조우 `db_hag`

### 울음 많은 갈대밭

`db_toads` · 구역 · `data/maps/drowned_bells.json:12`

- 적: 큰독사 ×2; 왕두꺼비 ×2
- 살펴볼 것: 토해 낸 장화(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`db_toads_crate`)
- 사건: 조우 `db_toads`

### 종 구덩이

`bell_pit` · 층·지하·굴 · 어두움 · `data/maps/drowned_bells.json:13`

- 사람: [뱃사공 핌](../03_NPC_Database/pim.md) (`db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`)); [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md) (꺼짐(`db_hagen_done`))
- 적: 물에 묻힌 사람 ×2 (꺼짐(`db_hagen_done`)); 종 울리는 망자 ×1 (꺼짐(`db_hagen_done`))
- 물체·장치: 장치 3개(`knell_a`, `knell_b`, `knell_c`)
- 드나드는 길: 종 구덩이로 내려가기
- 사건: 대화 [db_hagen](../04_Dialogue_Database/db_hagen.md); 조우 `db_pit`

### 종골 둑

`dam_foot` · 구역 · 이동 지점 종골 들머리 · `data/maps/drowned_bells.json:14`

- 살펴볼 것: 길 위의 시체(의학 DC 11)
- 드나드는 길: 둑 사다리 오르기

### 말뚝마을

`stilts` · 구역 · 이동 지점 말뚝마을 · `data/maps/drowned_bells.json:15`

- 사람: [종지기 그렌](../03_NPC_Database/gren.md); [촌장 오다 벨름](../03_NPC_Database/oda_belm.md) (꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`)); [베 짜는 레나](../03_NPC_Database/renna.md) (꺼짐(`db_bell_sold`)); [뱃사공 핌](../03_NPC_Database/pim.md) 2명 (조건에 따라); [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md) (꺼짐(`db_bell_sold`)); [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md) (꺼짐(`db_bell_sold`)); [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md)
- 살펴볼 것: 종 앞의 물그릇(감지 DC 5), 종 앞의 물그릇(감지 DC 5), 종 앞의 물그릇(감지 DC 5), 종 앞의 물그릇(감지 DC 5), 마을 공고문(역사 DC 8), 짜다 만 천(감지 DC 10), 벽의 그물(손재주 DC 10)
- 물체·장치: 장치 4개(`supper_bell_d`, `supper_bell_c`, `supper_bell_b`, `supper_bell_a`); 상자·담긴 물건 1개(`db_renna_basket`)
- 사건: 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md)

### 둑마루

`dam` · 구역 · 이동 지점 둑마루 · `data/maps/drowned_bells.json:16`

- 살펴볼 것: 수문 장부(조사 DC 11)
- 물체·장치: 장치 2개(`sluice_winch`, `sluice_gear`); 상자·담긴 물건 1개(`dam_crate`)
- 드나드는 길: 둑 사다리 오르기

### 옛 채석장

`quarry` · 구역 · `data/maps/drowned_bells.json:17`

- 살펴볼 것: 닳은 밧줄 고리(생존 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`quarry_chest`)
- 드나드는 길: 채석 밧줄로 종루에 내려가기

### 인양꾼 터

`salvage` · 구역 · 이동 지점 인양꾼 터 · `data/maps/drowned_bells.json:18`

- 사람: [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) (꺼짐(`dead_lasko_dunn`)); [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) 4명
- 살펴볼 것: 인양꾼 두목의 궤짝(손재주 DC 13)
- 물체·장치: 쏟아지는 통 1개(`salvage_powder`); 상자·담긴 물건 1개(`salvage_goods`)
- 사건: 조우 `db_salvage`

### 물에 묻은 마을

`lower_town` · 구역 · `data/maps/drowned_bells.json:19`

- 사람: [진흙 파는 토비](../03_NPC_Database/drowned_bells__db_mud_digger.md)
- 적: 물에 묻힌 사람 ×4 (`db_lower_dry`); 종 울리는 망자 ×1 (`db_lower_dry`)
- 살펴볼 것: 문간의 사람들(통찰 DC 11), 진흙이 찬 솥(조사 DC 10), 벽에 난 줄(자연 DC 10), 종이배(통찰 DC 10), 바닥의 가락지(통찰 DC 10), 뒤집힌 침대(운동 DC 10), 병 속의 편지(역사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 3개(`street_chest`, `db_sunk_box_1`, `db_sunk_box_3`); 상자·담긴 물건 4개(`nave_crate`, `db_sunk_box_0`, `db_sunk_box_2`, `db_sunk_box_5`)
- 드나드는 길: 부두 밧줄로 공방 지붕창에; 종 구덩이로 내려가기; 위층으로 올라가기; 위층으로 올라가기; 위층으로 올라가기
- 사건: 조우 `db_street`

### 주물 공방

`foundry` · 건물 1층 · `data/maps/drowned_bells.json:683`

도면 메모: 주물 공방 — 1층 도가니(아랫마을 물이 빠져야 들어감), 2층 종장이의 방(편지·조율종 넷), 지하 물길(금고 = 조율종 차례 또는 따기 20, 둘째 수문)

- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 종장이의 방

`founder_rooms` · 구역 · `data/maps/drowned_bells.json:627`

- 살펴볼 것: 벽에 새긴 가락(종교 DC 10), 책상 위의 편지(조사 DC 10)
- 물체·장치: 장치 4개(`tune_cracked`, `tune_small`, `tune_mute`, `tune_great`)
- 드나드는 길: 부두 밧줄로 공방 지붕창에; 위층으로 올라가기

### (이름 없는 구역 foundry_culvert)

`foundry_culvert` · 구역 · `data/maps/drowned_bells.json:938`

- 물체·장치: 문(잠김) 1개(`vault_door`); 상자·담긴 물건(잠김) 1개(`founder_chest`); 장치 1개(`pit_valve`)
- 드나드는 길: 위층으로 올라가기

### (이름 없는 구역 tower_nave)

`tower_nave` · 구역 · `data/maps/drowned_bells.json:1011`

- 물체·장치: 상자·담긴 물건 1개(`nave_crate`)
- 드나드는 길: 위층으로 올라가기

### (이름 없는 구역 rope_room)

`rope_room` · 구역 · `data/maps/drowned_bells.json:1022`

- 살펴볼 것: 문패 더미(통찰 DC 10)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 물 위의 종루

`belfry` · 구역 · `data/maps/drowned_bells.json:626`

- 적: 물에 묻힌 사람 ×3 (`db_tower_rung` 그리고 꺼짐(`db_tower_held`))
- 물체·장치: 장치 1개(`belfry_rope`); 상자·담긴 물건(잠김) 1개(`ringer_locker`)
- 드나드는 길: 채석 밧줄로 종루에 내려가기; 위층으로 올라가기
- 사건: 조우 `db_belfry`

### 종장이의 방

`foundry_f2` · 층·지하·굴 · `data/maps/drowned_bells.json:1`

- 살펴볼 것: 벽에 새긴 가락(종교 DC 10), 책상 위의 편지(조사 DC 10)
- 물체·장치: 장치 4개(`tune_cracked`, `tune_small`, `tune_mute`, `tune_great`)
- 드나드는 길: 부두 밧줄로 공방 지붕창에; 위층으로 올라가기

### 공방 지하 물길

`foundry_cellar` · 층·지하·굴 · 어두움 · `data/maps/drowned_bells.json:1`

- 물체·장치: 문(잠김) 1개(`vault_door`); 상자·담긴 물건(잠김) 1개(`founder_chest`); 장치 1개(`pit_valve`)
- 드나드는 길: 위층으로 올라가기

### 종줄 방

`tower_f2` · 층·지하·굴 · `data/maps/drowned_bells.json:1`

- 살펴볼 것: 문패 더미(통찰 DC 10)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 종루

`tower_f3` · 층·지하·굴 · `data/maps/drowned_bells.json:1`

- 적: 물에 묻힌 사람 ×3 (`db_tower_rung` 그리고 꺼짐(`db_tower_held`))
- 물체·장치: 장치 1개(`belfry_rope`); 상자·담긴 물건(잠김) 1개(`ringer_locker`)
- 드나드는 길: 채석 밧줄로 종루에 내려가기; 위층으로 올라가기

### 종탑

`tower` · 건물 1층 · `data/maps/drowned_bells.json:986`

도면 메모: 종탑 — 1층 예배칸, 2층 문패 더미, 3층 종루(종줄 = 네 라운드 버티기, 채석장에서 밧줄로도 들어온다)

- 물체·장치: 상자·담긴 물건 1개(`nave_crate`)
- 드나드는 길: 위층으로 올라가기

### 촌장 댁

`db_h_oda` · 건물 1층 · `data/maps/drowned_bells.json:1095`

도면 메모: 촌장 댁

- 살펴볼 것: 공고문 초안(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`db_oda_chest`)

### 베 짜는 집

`db_h_renna` · 건물 1층 · `data/maps/drowned_bells.json:1158`

도면 메모: 베 짜는 집

- 살펴볼 것: 짜다 만 천(감지 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`db_renna_basket`)

### 그물 집

`db_h_nets` · 건물 1층 · `data/maps/drowned_bells.json:1210`

도면 메모: 그물 집

- 사람: [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md)
- 살펴볼 것: 벽의 그물(손재주 DC 10)

### 물에 잠겼던 집 0

`db_h_sunk_0` · 건물 1층 · `data/maps/drowned_bells.json:1269`

도면 메모: 물에 잠겼던 집 0

- 살펴볼 것: 진흙이 찬 솥(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`db_sunk_box_0`)

### 물에 잠겼던 집 1

`db_h_sunk_1` · 건물 1층 · `data/maps/drowned_bells.json:1312`

도면 메모: 물에 잠겼던 집 1

- 살펴볼 것: 벽에 난 줄(자연 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`db_sunk_box_1`)

### 물에 잠겼던 집 2

`db_h_sunk_2` · 건물 1층 · `data/maps/drowned_bells.json:1373`

도면 메모: 물에 잠겼던 집 2

- 살펴볼 것: 종이배(통찰 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`db_sunk_box_2`)

### 물에 잠겼던 집 3

`db_h_sunk_3` · 건물 1층 · `data/maps/drowned_bells.json:1420`

도면 메모: 물에 잠겼던 집 3

- 살펴볼 것: 바닥의 가락지(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`db_sunk_box_3`)

### 물에 잠겼던 집 4

`db_h_sunk_4` · 건물 1층 · `data/maps/drowned_bells.json:1485`

도면 메모: 물에 잠겼던 집 4

- 사람: [진흙 파는 토비](../03_NPC_Database/drowned_bells__db_mud_digger.md)
- 살펴볼 것: 뒤집힌 침대(운동 DC 10)

### 물에 잠겼던 집 5

`db_h_sunk_5` · 건물 1층 · `data/maps/drowned_bells.json:1539`

도면 메모: 물에 잠겼던 집 5

- 살펴볼 것: 병 속의 편지(역사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`db_sunk_box_5`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [종지기 그렌](../03_NPC_Database/gren.md) | 말뚝마을 | 36,19 | stilts | 항상 | [sq_gren](../04_Dialogue_Database/sq_gren.md) | `30` |
| [촌장 오다 벨름](../03_NPC_Database/oda_belm.md) | 말뚝마을 | 31,19 | stilts | 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`) | [db_oda](../04_Dialogue_Database/db_oda.md) | `49` |
| [베 짜는 레나](../03_NPC_Database/renna.md) | 말뚝마을 | 48,18 | stilts | 꺼짐(`db_bell_sold`) | [db_renna](../04_Dialogue_Database/db_renna.md) | `62` |
| [뱃사공 핌](../03_NPC_Database/pim.md) | 말뚝마을 | 24,25 | stilts | 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`) | [db_pim](../04_Dialogue_Database/db_pim.md) | `76` |
| [뱃사공 핌](../03_NPC_Database/pim.md) | 종 구덩이 | 133,16 | stilts | `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) | [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) | `89` |
| [뱃사공 핌](../03_NPC_Database/pim.md) | 말뚝마을 | 27,23 | stilts | (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) | [db_pim_after](../04_Dialogue_Database/db_pim_after.md) | `102` |
| [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md) | 말뚝마을 | 38,23 | stilts | 꺼짐(`db_bell_sold`) | [db_folk](../04_Dialogue_Database/db_folk.md) | `115` |
| [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md) | 말뚝마을 | 53,22 | stilts | 꺼짐(`db_bell_sold`) | [db_folk](../04_Dialogue_Database/db_folk.md) | `127` |
| [인양꾼 라스코 둔](../03_NPC_Database/lasko_dunn.md) | 인양꾼 터 | 44,71 | salvagers | 꺼짐(`dead_lasko_dunn`) | [db_lasko](../04_Dialogue_Database/db_lasko.md) | `139` |
| [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) | 인양꾼 터 | 38,71 | salvagers | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `152` |
| [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) | 인양꾼 터 | 49,69 | salvagers | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `153` |
| [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) | 인양꾼 터 | 34,70 | salvagers | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `154` |
| [인양꾼](../03_NPC_Database/drowned_bells__diver_0.md) | 인양꾼 터 | 51,71 | salvagers | 항상 | [db_diver](../04_Dialogue_Database/db_diver.md) | `155` |
| [그물 집 사브](../03_NPC_Database/drowned_bells__db_net_widow.md) | 그물 집 | 20,19 | folk | 항상 | [st_net_widow](../04_Dialogue_Database/st_net_widow.md) | `1253` |
| [진흙 파는 토비](../03_NPC_Database/drowned_bells__db_mud_digger.md) | 물에 잠겼던 집 4 | 44,59 | folk | 항상 | [st_mud_digger](../04_Dialogue_Database/st_mud_digger.md) | `1524` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `stopped_0` | — | 물에 묻은 마을 | 15,37 | 항상 |
| `stopped_1` | — | 물에 묻은 마을 | 27,39 | 항상 |
| `stopped_2` | — | 물에 묻은 마을 | 46,52 | 항상 |
| `stopped_3` | — | 물에 묻은 마을 | 45,62 | 항상 |
| `stopped_4` | — | 물에 묻은 마을 | 32,59 | 항상 |
| `db_sunk_cook` | 진흙이 찬 솥 | 물에 잠겼던 집 0 | 16,34 | 항상 |
| `db_sunk_smith` | — | 물에 잠겼던 집 1 | 28,36 | 항상 |
| `db_sunk_kid` | 종이배 | 물에 잠겼던 집 2 | 33,48 | 항상 |
| `db_sunk_pair_a` | 바닥의 가락지 | 물에 잠겼던 집 3 | 46,49 | 항상 |
| `db_sunk_pair_b` | 바닥의 가락지 | 물에 잠겼던 집 3 | 47,49 | 항상 |
| `db_sunk_old` | 병 속의 편지 | 물에 잠겼던 집 5 | 31,56 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 약초 할멈의 물가 | 악어 (`crocodile`) | 2 | 항상 | — | `22` |
| 약초 할멈의 물가 | 녹색 마귀할멈 (`green_hag`) | 1 | 항상 | — | `24` |
| 울음 많은 갈대밭 | 큰독사 (`giant_venomous_snake`) | 2 | 항상 | — | `25` |
| 울음 많은 갈대밭 | 왕두꺼비 (`giant_toad`) | 2 | 항상 | — | `27` |
| 물 위의 종루 | 물에 묻힌 사람 (`drowned_villager`) | 3 | `db_tower_rung` 그리고 꺼짐(`db_tower_held`) | — | `40` |
| 물에 묻은 마을 | 물에 묻힌 사람 (`drowned_villager`) | 4 | `db_lower_dry` | — | `156` |
| 물에 묻은 마을 | 종 울리는 망자 (`bell_crier`) | 1 | `db_lower_dry` | — | `160` |
| 종 구덩이 | [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md) (`hagen_rote`) | 1 | 꺼짐(`db_hagen_done`) | — | `162` |
| 종 구덩이 | 물에 묻힌 사람 (`drowned_villager`) | 2 | 꺼짐(`db_hagen_done`) | — | `172` |
| 종 구덩이 | 종 울리는 망자 (`bell_crier`) | 1 | 꺼짐(`db_hagen_done`) | — | `174` |

### 조우 덧붙임(증원·정예·전리품)

**db_street** 구역 「물에 묻은 마을」 `data/content/regions/drowned_bells_encounters.json:5`

- 3라운드 증원(난이도 normal 이상, `drowned_4`가 살아 있으면): 물에 묻힌 사람 ×1 — 예고 「망자가 손종을 울리자 문간의 물웅덩이가 흔들립니다. 종 울리는 망자를 쓰러뜨리지 않으면 더 나옵니다」 → 「문간에서 하나가 더 걸어 나옵니다」
- 3라운드 증원(난이도 hard 이상, `drowned_4`가 살아 있으면): 물에 묻힌 사람 ×1 — 예고 「망자가 손종을 울리자 문간의 물웅덩이가 흔들립니다. 종 울리는 망자를 쓰러뜨리지 않으면 더 나옵니다」 → 「종탑 쪽에서도 하나가 다가옵니다」

**db_salvage** 구역 「인양꾼 터」 `data/content/regions/drowned_bells_encounters.json:6`

- 전리품: [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) — `lasko`가 지님

**db_belfry** 구역 「물 위의 종루」 `data/content/regions/drowned_bells_encounters.json:7`

- 2라운드 증원(난이도 normal 이상): 물에 묻힌 사람 ×2 — 예고 「계단 밑에서 젖은 발소리가 더 올라옵니다」 → 「둘이 더 올라옵니다」
- 3라운드 증원(난이도 normal 이상): 종 울리는 망자 ×1 — 예고 「계단 밑에서 젖은 발소리가 더 올라옵니다」 → 「종 울리는 망자가 올라옵니다」

**db_pit** 구역 「종 구덩이」 `data/content/regions/drowned_bells_encounters.json:8`


**db_toads** 구역 「울음 많은 갈대밭」 `data/content/regions/wild_more_encounters.json:65`


**db_hag** 구역 「약초 할멈의 물가」 `data/content/regions/wild_more_encounters.json:71`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 약초 할멈의 물가(`db_hag`), 울음 많은 갈대밭(`db_toads`), 종 구덩이(`bell_pit`), 인양꾼 터(`salvage`), 물에 묻은 마을(`lower_town`), 물 위의 종루(`belfry`)

## 살펴보기

**말뚝에 묶인 인형들** `db_hag_sign` — 감지 DC 12 · 칸 72,29 · 약초 할멈의 물가 · `data/maps/drowned_bells.json:381`

- 성공: 짚 인형마다 진짜 머리카락이 꿰매져 있습니다. 새것 하나는 아직 머리카락이 없습니다. 크기를 보니 아이 것입니다.
- 실패: 짚으로 만든 인형입니다. 아이들 장난 같습니다.

**토해 낸 장화** `db_toads_sign` — 생존 DC 10 · 칸 66,15 · 울음 많은 갈대밭 · `data/maps/drowned_bells.json:382`

- 성공: 장화 한 짝이 침에 절어 있습니다. 안쪽에 돈을 숨기는 사람이 있다는데, 이 사람은 양말을 숨겼습니다.
- 실패: 미끈거리는 장화입니다.

**종 앞의 물그릇** `supper_bowl_d` — 감지 DC 5 · 칸 39,17 · 말뚝마을 · `data/maps/drowned_bells.json:384`

- 성공: 손끝으로 종을 톡 건드려 봅니다. 그릇의 물에 동그란 물결이 [b]세 겹[/b] 번졌다가 사라집니다.
- 실패: 종을 건드리자 물이 흔들립니다. 눈을 가늘게 뜨고 세어 봅니다. 동그라미가 세 개입니다.

**종 앞의 물그릇** `supper_bowl_c` — 감지 DC 5 · 칸 37,17 · 말뚝마을 · `data/maps/drowned_bells.json:394`

- 성공: 손끝으로 종을 톡 건드려 봅니다. 그릇의 물에 동그란 물결이 [b]일곱 겹[/b] 번졌다가 사라집니다.
- 실패: 종을 건드리자 물이 흔들립니다. 눈을 가늘게 뜨고 세어 봅니다. 동그라미가 일곱 개입니다.

**종 앞의 물그릇** `supper_bowl_b` — 감지 DC 5 · 칸 35,17 · 말뚝마을 · `data/maps/drowned_bells.json:404`

- 성공: 손끝으로 종을 톡 건드려 봅니다. 그릇의 물에 동그란 물결이 [b]두 겹[/b] 번졌다가 사라집니다.
- 실패: 종을 건드리자 물이 흔들립니다. 눈을 가늘게 뜨고 세어 봅니다. 동그라미가 두 개입니다.

**종 앞의 물그릇** `supper_bowl_a` — 감지 DC 5 · 칸 33,17 · 말뚝마을 · `data/maps/drowned_bells.json:414`

- 성공: 손끝으로 종을 톡 건드려 봅니다. 그릇의 물에 동그란 물결이 [b]다섯 겹[/b] 번졌다가 사라집니다.
- 실패: 종을 건드리자 물이 흔들립니다. 눈을 가늘게 뜨고 세어 봅니다. 동그라미가 다섯 개입니다.

**수문 장부** `sluice_ledger` — 조사 DC 11 · 칸 60,44 · 둑마루 · `data/maps/drowned_bells.json:424`

- 성공: 수문을 여닫은 때를 날마다 적은 장부인데, 마지막 줄은 황혼낙하 그날의 「저녁 종 뒤. 닫음.」입니다. 도둑이 망가뜨렸다면 장부에 적었을 리가 없습니다. 게다가 이 글씨는 마을 공고문과 똑같은 [b]촌장의 글씨[/b]입니다. — 켜지는 태그 [`db_ledger`](../10_World_State_and_Flags/flags_def.md#db_ledger)
- 실패: 수문을 여닫은 때가 날마다 적혀 있는데, 젖은 장이 엉겨 마지막 날은 떼어지지 않습니다. 그런데 이 글씨를 마을 어딘가에서 본 것 같군요.

**길 위의 시체** `wet_walker` — 의학 DC 11 · 칸 71,57 · 종골 둑 · `data/maps/drowned_bells.json:445`

- 성공: 물속에 오래 있던 몸인데 발바닥에 흙이 묻어 있습니다. 그러니까 죽은 뒤에 걸어온 겁니다. 손이 아직 줄을 당기는 모양인 것을 보니 종지기였겠네요. — 켜지는 태그 [`db_heard_bell`](../10_World_State_and_Flags/flags_def.md#db_heard_bell)
- 실패: 물에 불은 몸이 길 위에 누워 있습니다. 물가는 저 아래인데, 누가 여기까지 끌고 온 자국은 없습니다.

**마을 공고문** `village_notice` — 역사 DC 8 · 칸 36,17 · 말뚝마을 · `data/maps/drowned_bells.json:466`

- 성공: 마을 공고문이 붙어 있습니다. 「[letter]수문을 망가뜨린 도둑 바엘 둔을 마을에서 내쫓았다. 열다섯 해가 지나도 우리는 잊지 않는다. 촌장 오다 벨름.[/letter]」 '둔'이라면 남쪽 물가 인양꾼들의 깃발에도 있던 이름입니다. — 켜지는 태그 [`db_notice`](../10_World_State_and_Flags/flags_def.md#db_notice)
- 실패: 공고문이 물에 불어 번지는 바람에 「…둔을 마을에서 내쫓았다」까지만 읽힙니다. 무슨 죄였는지는 마을 사람에게 물어봐야겠습니다.

**인양꾼 두목의 궤짝** `lasko_locker` — 손재주 DC 13 · 칸 52,73 · 인양꾼 터 · 조건 꺼짐(`db_handle`) · `data/maps/drowned_bells.json:487`

- 성공: 그물 밑에 손을 넣자 쇠 손잡이가 잡힙니다. 톱니를 보니 감개에 꼭 맞겠습니다. 당신이 손잡이를 꺼내는 동안 아무도 돌아보지 않았습니다. — 켜지는 태그 [`db_handle`](../10_World_State_and_Flags/flags_def.md#db_handle)
- 실패: 안에서 쇠붙이가 부딪치는 소리가 납니다. 갑판 쪽에서 누가 고개를 돌리는 바람에, 당신은 얼른 손을 뺍니다.

**닳은 밧줄 고리** `quarry_marks` — 생존 DC 12 · 칸 18,8 · 옛 채석장 · `data/maps/drowned_bells.json:506`

- 성공: 닳은 돌 고리에 새 밧줄이 매여 종루까지 이어집니다. 둘레에 아이 신발 자국이 여럿 찍혀 있군요. — 켜지는 태그 [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope)
- 실패: 돌 고리는 닳았는데 거기 맨 밧줄은 빳빳합니다. 반대쪽 끝이 어디에 매였는지는 여기서 보이지 않습니다.

**문간의 사람들** `doorways` — 통찰 DC 11 · 칸 31,40 · 물에 묻은 마을 · `data/maps/drowned_bells.json:524`

- 성공: 집집마다 문간에 사람이 서 있던 자국이 있는데, 모두 물이 들어오기 전에 이미 멈춰 있었습니다. 이들을 앗아간 것은 물이 아닙니다. 종이 먼저였습니다. — 켜지는 태그 [`db_doorways`](../10_World_State_and_Flags/flags_def.md#db_doorways)
- 실패: 집마다 문이 열려 있습니다. 달아난 것이라면 세간을 챙겼을 텐데 전부 그대로입니다. 문간 바닥의 얼룩은 모양이 이상하네요.

**벽에 새긴 가락** `tuning_verse` — 종교 DC 10 · 칸 178,4 · 종장이의 방 · `data/maps/drowned_bells.json:866`

- 성공: 벽에 노래 구절이 새겨져 있고 줄마다 손때가 묻었습니다. 「새벽은 가장 작은 입으로 말하고, 한낮은 가장 큰 배로 웃는다. 저녁은 금이 가야 제 소리가 나고, 밤은 혀가 없다.」 이것은 종 넷을 치는 차례입니다. [gold]작은 종, 큰 종, 금 간 종, 추 없는 종[/gold]입니다.
- 실패: 벽에 노래 구절이 새겨져 있습니다. 「새벽은 가장 작은 입으로 말하고, 한낮은 가장 큰 배로 웃는다. 저녁은 금이 가야 제 소리가 나고, 밤은 혀가 없다.」 네 줄이 전부이고, 무엇을 두고 한 말인지는 적혀 있지 않습니다.

**책상 위의 편지** `hagen_letter` — 조사 DC 10 · 칸 187,8 · 종장이의 방 · `data/maps/drowned_bells.json:886`

- 성공: 책상 위에 봉투도 없는 편지가 놓여 있습니다. 「[letter]오다, 종이 멎지 않소. 소리가 닿은 아이들이 문간에서 느려지고 있소. 장정 쉰하나를 데리고 내려가 추를 떼겠소. 우리가 올라올 때까지 수문을 붙들어 주시오. 하겐.[/letter]」 뒷면에는 다른 글씨로 답장이 한 줄 적혀 있습니다. 「[whisper]미안해요.[/whisper]」 — 켜지는 태그 [`db_letter`](../10_World_State_and_Flags/flags_def.md#db_letter)
- 실패: 하겐이라는 사람이 촌장 오다에게 쓴 편지인데, 젖어서 다 번지고 끝만 남았습니다. 「…올라올 때까지 수문을 붙들어 주시오.」 뒷면에는 다른 글씨로 한마디가 있습니다. 「미안해요.」 — 켜지는 태그 [`db_letter`](../10_World_State_and_Flags/flags_def.md#db_letter)

**문패 더미** `nameplates` — 통찰 DC 10 · 칸 183,57 · (이름 없는 구역 `rope_room`) · `data/maps/drowned_bells.json:1026`

- 성공: 물이 차오르는 동안 마을 사람들이 집마다 문패를 떼어 여기에 모아 두었습니다. 도망칠 시간에 이름을 옮긴 겁니다. 모두 쉰두 장이고, 맨 위는 「로트 — 하겐, 미레」입니다. — 켜지는 태그 [`db_nameplates`](../10_World_State_and_Flags/flags_def.md#db_nameplates)
- 실패: 집집에서 떼어 온 문패가 쉰두 장 쌓여 있습니다. 버린 것치고는 가지런한데, 누가 왜 옮겼는지는 어디에도 적혀 있지 않습니다. — 켜지는 태그 [`db_nameplates`](../10_World_State_and_Flags/flags_def.md#db_nameplates)

**공고문 초안** `ch_oda_draft` — 통찰 DC 10 · 칸 39,12 · 촌장 댁 · `data/maps/drowned_bells.json:1139`

- 성공: 같은 공고문을 열한 번 고쳐 썼습니다. 처음 장에는 '바엘 둔이 닫았다'라고 되어 있고, 셋째 장부터 '망가뜨렸다'로 바뀝니다. 다섯째 장의 그 낱말만 종이가 찢어지도록 눌러 썼습니다.
- 실패: 마을 공고문을 여러 번 고쳐 쓴 종이입니다. 귀퉁이가 그을렸습니다.

**짜다 만 천** `ch_renna_loom` — 감지 DC 10 · 칸 49,12 · 베 짜는 집 · `data/maps/drowned_bells.json:1190`

- 성공: 물빛 천에 지붕들이 짜여 있습니다. 못 밑의 마을입니다. 집집마다 창문에 노란 실을 한 올씩 넣었는데, 한 집만 빠져 있습니다.
- 실패: 푸른 천이 베틀에 반쯤 걸려 있습니다.

**벽의 그물** `ch_net_knots` — 손재주 DC 10 · 칸 21,18 · 그물 집 · `data/maps/drowned_bells.json:1236`

- 성공: 매듭 묶은 손이 둘입니다. 하나는 왼손잡이였습니다. 왼손잡이의 매듭은 그물 가운데서 끊기고, 나머지는 다른 손이 끝까지 이어 묶었습니다.
- 실패: 촘촘하게 묶은 그물입니다. 한 군데도 터지지 않았습니다.

**진흙이 찬 솥** `ch_sunk_pot` — 조사 DC 10 · 칸 17,33 · 물에 잠겼던 집 0 · `data/maps/drowned_bells.json:1297`

- 성공: 솥 안 진흙을 걷어 내자 숟가락이 다섯 나옵니다. 넷은 크고 하나는 작습니다.
- 실패: 솥 안에 못 바닥 진흙이 굳어 있습니다.

**벽에 난 줄** `ch_sunk_wall` — 자연 DC 10 · 칸 26,35 · 물에 잠겼던 집 1 · `data/maps/drowned_bells.json:1353`

- 성공: 벽의 물자국이 세 줄입니다. 가장 낮은 줄에만 손톱 긁힌 자리가 있습니다. 물이 거기까지 찼을 때, 이 집에는 아직 움직이는 사람이 있었습니다.
- 실패: 물이 빠지며 남긴 줄이 벽에 여럿 나 있습니다.

**종이배** `ch_sunk_boat` — 통찰 DC 10 · 칸 32,48 · 물에 잠겼던 집 2 · `data/maps/drowned_bells.json:1400`

- 성공: 아이의 손바닥에 종이배가 놓여 있습니다. 열다섯 해를 물속에 있었는데 젖지 않았습니다. 호박빛이 배까지 함께 감쌌습니다.
- 실패: 아이가 무언가를 두 손에 받쳐 들고 있습니다.

**바닥의 가락지** `ch_sunk_ring` — 통찰 DC 10 · 칸 47,50 · 물에 잠겼던 집 3 · `data/maps/drowned_bells.json:1462`

- 성공: 마주 선 두 사람 사이에 가락지가 떨어져 있습니다. 던진 것인지, 끼워 주려다 놓친 것인지는 알 수 없습니다. 둘의 표정은 양쪽 다 어울립니다.
- 실패: 진흙 속에서 무언가 반짝입니다.

**뒤집힌 침대** `ch_sunk_bed` — 운동 DC 10 · 칸 42,58 · 물에 잠겼던 집 4 · `data/maps/drowned_bells.json:1512`

- 성공: 침대를 들추자 나무 병정 하나와 짝 없는 양말 다섯이 나옵니다. 침대 밑은 어느 집이나 같습니다.
- 실패: 침대가 진흙에 단단히 박혀 있습니다.

**병 속의 편지** `ch_sunk_letter` — 역사 DC 10 · 칸 32,56 · 물에 잠겼던 집 5 · `data/maps/drowned_bells.json:1564`

- 성공: 「[letter]물이 들면 북쪽 언덕으로 갈 것. 나는 무릎이 아프니 기다리지 말 것. / 기다리면 혼난다.[/letter]」 병마개는 단단히 막혀 있습니다.
- 실패: 진흙에 반쯤 묻힌 병 속에 종이가 있습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `db_hag_chest` | 상자·담긴 물건(잠김) | 약초 할멈의 물가 | 77,29 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×66, [치료 물약](../07_Item_and_Equipment_Database/item_potion.md#remedial_potion) ×1, [주문 두루마리: 저주 부여](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bestow_curse) ×1<br>내구 12 · AC 15 | `195` |
| `db_toads_crate` | 상자·담긴 물건 | 울음 많은 갈대밭 | 74,15 | 안에 든 것: [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×24, [뱀 송곳니 독소](../07_Item_and_Equipment_Database/item_gear.md#serpent_fang_toxin) ×1<br>내구 8 · AC 15 | `196` |
| `supper_bell_d` | 장치 | 말뚝마을 | 39,17 | 작동 → 깃발 `qb_right` 켬(순서 2.0/4.0) · note {"en": "The fourth set of ripples fades", "ko": "네 번째 물결이 잦아든다"}<br>내구 30 · AC 19 | `198` |
| `supper_bell_c` | 장치 | 말뚝마을 | 37,17 | 작동 → 깃발 `qb_right` 켬(순서 4.0/4.0) · note {"en": "The fourth set of ripples fades", "ko": "네 번째 물결이 잦아든다"}<br>내구 30 · AC 19 | `214` |
| `supper_bell_b` | 장치 | 말뚝마을 | 35,17 | 작동 → 깃발 `qb_right` 켬(순서 1.0/4.0) · note {"en": "The fourth set of ripples fades", "ko": "네 번째 물결이 잦아든다"}<br>내구 30 · AC 19 | `230` |
| `supper_bell_a` | 장치 | 말뚝마을 | 33,17 | 작동 → 깃발 `qb_right` 켬(순서 3.0/4.0) · note {"en": "The fourth set of ripples fades", "ko": "네 번째 물결이 잦아든다"}<br>내구 30 · AC 19 | `246` |
| `sluice_winch` | 장치 | 둑마루 | 59,47 | 쓸 수 있는 조건: `db_handle` 그리고 꺼짐(`db_lower_dry`)<br>작동 → 깃발 `db_lower_dry` 켬 · note {"en": "The dam groans. Fifteen years of water runs out", "ko": "둑이 우르릉 울립니다. 십오 년 묵은 물이 빠져나갑니다"}<br>내구 30 · AC 19 | `262` |
| `sluice_gear` | 장치 | 둑마루 | 59,50 | 쓸 수 있는 조건: 꺼짐(`db_lower_dry`)<br>판정 운동 DC 17<br>작동 → 깃발 `db_lower_dry` 켬 · note {"en": "Your palms tear. The gears give, one tooth at a time, and the water runs out", "ko": "손바닥이 벗겨지도록 돌리자 톱니가 한 칸씩 넘어갑니다. 물이 빠져나갑니다"}<br>내구 30 · AC 19 | `280` |
| `dam_crate` | 상자·담긴 물건 | 둑마루 | 60,33 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `298` |
| `quarry_chest` | 상자·담긴 물건(잠김) | 옛 채석장 | 15,5 | 잠김 DC 15<br>안에 든 것: [종 가루](../07_Item_and_Equipment_Database/item_gear.md#bell_dust) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×55, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>정해진 전리품: [서리조각 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#rimeshard_amulet)<br>내구 12 · AC 15 | `301` |
| `salvage_powder` | 쏟아지는 통 | 인양꾼 터 | 39,69 | 쏟아지는 표면: 기름 반경 1칸<br>내구 5 · AC 12 | `311` |
| `salvage_goods` | 상자·담긴 물건 | 인양꾼 터 | 33,73 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `312` |
| `street_chest` | 상자·담긴 물건(잠김) | 물에 묻은 마을 | 27,42 | 잠김 DC 15<br>안에 든 것: [쉰두 번째 반지](../07_Item_and_Equipment_Database/magic_accessories.md#drowned_ring) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×48<br>내구 12 · AC 15 | `315` |
| `knell_a` | 장치 | 종 구덩이 | 140,10 | 판정 공연 DC 12<br>작동 → note {"en": "one of the drowned lies down", "ko": "물속의 사람이 자리에 눕습니다"} · vanish drowned_villager<br>내구 30 · AC 19 | `326` |
| `knell_b` | 장치 | 종 구덩이 | 154,23 | 판정 공연 DC 12<br>작동 → note {"en": "one of the drowned lies down", "ko": "물속의 사람이 자리에 눕습니다"} · vanish drowned_villager<br>내구 30 · AC 19 | `344` |
| `knell_c` | 장치 | 종 구덩이 | 157,12 | 판정 공연 DC 12<br>작동 → action founders_hammer · dim hagen_rote · note {"en": "Hagen's hands shake", "ko": "하겐의 손이 떨립니다"}<br>내구 30 · AC 19 | `362` |
| `tune_cracked` | 장치 | 종장이의 방 | 179,3 | 작동 → 깃발 `db_vault_open` 켬(순서 3.0/4.0) · note {"en": "The four notes lock together. Somewhere below, a bolt slides back", "ko": "네 음이 맞물렸습니다. 아래층 어딘가에서 빗장 풀리는 소리가 들립니다"}<br>내구 30 · AC 19 | `764` |
| `tune_small` | 장치 | 종장이의 방 | 180,3 | 작동 → 깃발 `db_vault_open` 켬(순서 1.0/4.0) · note {"en": "The four notes lock together. Somewhere below, a bolt slides back", "ko": "네 음이 맞물렸습니다. 아래층 어딘가에서 빗장 풀리는 소리가 들립니다"}<br>내구 30 · AC 19 | `789` |
| `tune_mute` | 장치 | 종장이의 방 | 182,5 | 작동 → 깃발 `db_vault_open` 켬(순서 4.0/4.0) · note {"en": "The four notes lock together. Somewhere below, a bolt slides back", "ko": "네 음이 맞물렸습니다. 아래층 어딘가에서 빗장 풀리는 소리가 들립니다"}<br>내구 30 · AC 19 | `814` |
| `tune_great` | 장치 | 종장이의 방 | 183,3 | 작동 → 깃발 `db_vault_open` 켬(순서 2.0/4.0) · note {"en": "The four notes lock together. Somewhere below, a bolt slides back", "ko": "네 음이 맞물렸습니다. 아래층 어딘가에서 빗장 풀리는 소리가 들립니다"}<br>내구 30 · AC 19 | `839` |
| `vault_door` | 문(잠김) | (이름 없는 구역 `foundry_culvert`) | 184,32 | 잠김 DC 20<br>내구 40 · AC 19 | `942` |
| `founder_chest` | 상자·담긴 물건(잠김) | (이름 없는 구역 `foundry_culvert`) | 184,30 | 잠김 DC 0<br>안에 든 것: [종 가루](../07_Item_and_Equipment_Database/item_gear.md#bell_dust) ×2, [종장이의 앞치마](../07_Item_and_Equipment_Database/magic_armor.md#founders_apron) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×45<br>내구 12 · AC 15 | `955` |
| `pit_valve` | 장치 | (이름 없는 구역 `foundry_culvert`) | 179,31 | 작동 → 깃발 `db_pit_dry` 켬 · note {"en": "Water drains beneath your feet for a long while. The bell pit lies open", "ko": "발밑에서 물 빠지는 소리가 오래 이어집니다. 종 구덩이가 드러났습니다"}<br>내구 30 · AC 19 | `966` |
| `nave_crate` | 상자·담긴 물건 | (이름 없는 구역 `tower_nave`) | 15,42 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×9, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×3<br>내구 8 · AC 15 | `1013` |
| `belfry_rope` | 장치 | 물 위의 종루 | 211,3 | 작동 → 깃발 `db_tower_rung` 켬 · note {"en": "Wet footsteps climb the stairs", "ko": "젖은 발소리가 계단을 올라옵니다"}<br>내구 30 · AC 19 | `1061` |
| `ringer_locker` | 상자·담긴 물건(잠김) | 물 위의 종루 | 216,9 | 잠김 DC 25<br>안에 든 것: [물막이 방패](../07_Item_and_Equipment_Database/magic_armor.md#floodgate_shield) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40<br>내구 12 · AC 15 | `1078` |
| `db_oda_chest` | 상자·담긴 물건(잠김) | 촌장 댁 | 40,11 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40<br>내구 12 · AC 15 | `1126` |
| `db_renna_basket` | 상자·담긴 물건 | 베 짜는 집 | 52,12 | 안에 든 것: [베이글](../07_Item_and_Equipment_Database/item_food.md#bagel) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12<br>내구 12 · AC 15 | `1187` |
| `db_sunk_box_0` | 상자·담긴 물건 | 물에 잠겼던 집 0 | 17,34 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18<br>내구 12 · AC 15 | `1294` |
| `db_sunk_box_1` | 상자·담긴 물건(잠김) | 물에 잠겼던 집 1 | 30,35 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×26, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `1340` |
| `db_sunk_box_2` | 상자·담긴 물건 | 물에 잠겼던 집 2 | 35,47 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×7<br>내구 12 · AC 15 | `1397` |
| `db_sunk_box_3` | 상자·담긴 물건(잠김) | 물에 잠겼던 집 3 | 49,48 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×33<br>내구 12 · AC 15 | `1449` |
| `db_sunk_box_5` | 상자·담긴 물건 | 물에 잠겼던 집 5 | 32,56 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×15<br>내구 12 · AC 15 | `1561` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 부두 밧줄로 공방 지붕창에 | 밧줄로 부두에 | 밧줄 | 물에 묻은 마을 43,28 | 종장이의 방 184,10 | 항상 |
| 채석 밧줄로 종루에 내려가기 | 채석장으로 오르기 | 밧줄 | 옛 채석장 22,10 | 물 위의 종루 215,2 | 항상 |
| 종 구덩이로 내려가기 | 아랫마을로 나가기 | 굴 입구 | 물에 묻은 마을 24,60 | 종 구덩이 131,17 | 항상 |
| 둑 사다리 오르기 | 둑 밑으로 | 사다리 | 종골 둑 63,40 | 둑마루 60,40 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | (이름 없는 구역 `foundry_culvert`) 190,27 | (이름 없는 구역 `foundry`) 45,31 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `foundry`) 50,31 | 종장이의 방 190,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `tower_nave`) 25,41 | (이름 없는 구역 `rope_room`) 188,50 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `rope_room`) 178,50 | 물 위의 종루 216,2 | 항상 |

## 숨은 것과 함정

- 판정으로만 드러나는 단서: 수문 장부(조사 DC 11) → `db_ledger`
- 판정으로만 드러나는 단서: 길 위의 시체(의학 DC 11) → `db_heard_bell`
- 판정으로만 드러나는 단서: 마을 공고문(역사 DC 8) → `db_notice`
- 판정으로만 드러나는 단서: 인양꾼 두목의 궤짝(손재주 DC 13) → `db_handle`
- 판정으로만 드러나는 단서: 닳은 밧줄 고리(생존 DC 12) → `db_pim_rope`
- 판정으로만 드러나는 단서: 문간의 사람들(통찰 DC 11) → `db_doorways`
- 판정으로만 드러나는 단서: 책상 위의 편지(조사 DC 10) → `db_letter`
- 판정으로만 드러나는 단서: 문패 더미(통찰 DC 10) → `db_nameplates`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`db_vault_open`](../10_World_State_and_Flags/flags_def.md#db_vault_open) | 자물쇠 열림 | {"object": "vault_door"} | `data/maps/drowned_bells.json:672` |
| 깃발이 켜지면 [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | 지도 표시 | 둑마루의 수문 감개 {"object": "sluice_winch"} | `data/maps/drowned_bells.json:673` |
| 깃발이 켜지면 [`db_salvage_known`](../10_World_State_and_Flags/flags_def.md#db_salvage_known) | 지도 표시 | 수문 손잡이를 가져간 인양꾼 {"spawn": "lasko"} | `data/maps/drowned_bells.json:674` |
| 깃발이 켜지면 [`db_pit_dry`](../10_World_State_and_Flags/flags_def.md#db_pit_dry) | 지도 표시 | 드러난 종 구덩이 {"cell": [24.0, 60.0]} | `data/maps/drowned_bells.json:675` |
| 물이 빠짐 `db_lower_dry` | 물 | {"note": "아랫마을 — 첫째 수문"} | `data/maps/drowned_bells.json:658` |
| 물이 빠짐 `db_pit_dry` | 물 | {"note": "종 구덩이 어귀 — 둘째 수문"} | `data/maps/drowned_bells.json:659` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `bell_3` | 맵 전체의 빛·색이 바뀜 |
| `bell_4` | 맵 전체의 빛·색이 바뀜 |
| `bell_5` | 맵 전체의 빛·색이 바뀜 |
| `db_lower_dry` | 구역 `lower_town`의 빛·색이 바뀜, 소리 `far_bell` |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`db_bell_broken`](../10_World_State_and_Flags/flags_def.md#db_bell_broken) | 사라짐: 뱃사공 핌; 나타남: 뱃사공 핌 |
| [`db_bell_right`](../10_World_State_and_Flags/flags_def.md#db_bell_right) | 사라짐: 뱃사공 핌; 나타남: 뱃사공 핌 |
| [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) | 사라짐: 베 짜는 레나; 사라짐: 뱃사공 핌; 사라짐: 그물 깁는 사람; 사라짐: 늙은 어부 |
| [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) | 사라짐: 뱃사공 핌; 나타남: 뱃사공 핌; 사라짐: 물에 묻힌 종장이 하겐; 사라짐: 물에 묻힌 사람 ×2; 사라짐: 종 울리는 망자 |
| [`db_lower_dry`](../10_World_State_and_Flags/flags_def.md#db_lower_dry) | 나타남: 물에 묻힌 사람 ×4; 나타남: 종 울리는 망자 |
| [`db_oda_left`](../10_World_State_and_Flags/flags_def.md#db_oda_left) | 사라짐: 촌장 오다 벨름 |
| [`db_tower_held`](../10_World_State_and_Flags/flags_def.md#db_tower_held) | 사라짐: 물에 묻힌 사람 ×3 |
| [`db_tower_rung`](../10_World_State_and_Flags/flags_def.md#db_tower_rung) | 나타남: 물에 묻힌 사람 ×3 |
| [`dead_lasko_dunn`](../10_World_State_and_Flags/flags_def.md#dead_lasko_dunn) | 사라짐: 인양꾼 라스코 둔 |
| [`dead_oda_belm`](../10_World_State_and_Flags/flags_def.md#dead_oda_belm) | 사라짐: 촌장 오다 벨름 |
| [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) | 사라짐: 뱃사공 핌 ×3 |

- 버티기 전투(구역 「물 위의 종루」): 4라운드.  예고 「종소리가 물속의 것들을 부른다 — 네 라운드를 버텨라」 → 끝 「종이 멎습니다. 물속의 것들이 돌아서서 계단을 내려갑니다」 → 켜지는 깃발 [`db_tower_held`](../10_World_State_and_Flags/flags_def.md#db_tower_held)

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [db_arrive](../04_Dialogue_Database/db_arrive.md) | 구역 진입:  구역 「말뚝마을」(`stilts`) — 꺼짐(`db_hagen_done`) |
| 대화 | [db_diver](../04_Dialogue_Database/db_diver.md) | 의 인양꾼 잠수꾼에게 말 걸기(칸 38,71); 의 인양꾼 잠수꾼에게 말 걸기(칸 49,69); 의 인양꾼 잠수꾼에게 말 걸기(칸 34,70); 의 인양꾼 잠수꾼에게 말 걸기(칸 51,71) |
| 대화 | [db_folk](../04_Dialogue_Database/db_folk.md) | 의 그물 깁는 사람에게 말 걸기(칸 38,23) — 꺼짐(`db_bell_sold`); 의 늙은 어부에게 말 걸기(칸 53,22) — 꺼짐(`db_bell_sold`) |
| 대화 | [db_hagen](../04_Dialogue_Database/db_hagen.md) | 의 물에 묻힌 종장이 하겐에게 말 걸기(칸 148,16) — 꺼짐(`db_hagen_done`); 구역 진입:  구역 「종 구덩이」(`bell_pit`) · 필요한 인물 `hagen_rote` — 꺼짐(`db_hagen_done`) |
| 대화 | [db_lasko](../04_Dialogue_Database/db_lasko.md) | 의 인양꾼 라스코 둔에게 말 걸기(칸 44,71) — 꺼짐(`dead_lasko_dunn`) |
| 대화 | [db_oda](../04_Dialogue_Database/db_oda.md) | 의 촌장 오다 벨름에게 말 걸기(칸 31,19) — 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`) |
| 대화 | [db_pim](../04_Dialogue_Database/db_pim.md) | 의 뱃사공 핌에게 말 걸기(칸 24,25) — 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`) |
| 대화 | [db_pim_after](../04_Dialogue_Database/db_pim_after.md) | 의 뱃사공 핌에게 말 걸기(칸 27,23) — (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) |
| 대화 | [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) | 의 뱃사공 핌에게 말 걸기(칸 133,16) — `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) |
| 대화 | [db_renna](../04_Dialogue_Database/db_renna.md) | 의 베 짜는 레나에게 말 걸기(칸 48,18) — 꺼짐(`db_bell_sold`) |
| 대화 | [dead_wet_walker](../04_Dialogue_Database/dead_wet_walker.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `wet_walker` — `corpse` 그리고 꺼짐(`dead_wet_walker_done`) |
| 대화 | [sq_gren](../04_Dialogue_Database/sq_gren.md) | 의 종지기 그렌에게 말 걸기(칸 36,19) |
| 대화 | [st_mud_digger](../04_Dialogue_Database/st_mud_digger.md) | 의 진흙 파는 토비에게 말 걸기(칸 44,59) |
| 대화 | [st_net_widow](../04_Dialogue_Database/st_net_widow.md) | 의 그물 집 사브에게 말 걸기(칸 20,19) |
| 컷신 | [drowned_bells_arrive](../06_Event_Database/cutscenes.md#drowned_bells_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [물 밑의 종](../05_Quest_Database/sq_bell_below.md) | 퀘스트 단계 broken (완료), 퀘스트 단계 dry, 퀘스트 단계 fought, 퀘스트 단계 heard, 퀘스트 단계 held, 퀘스트 단계 lost (실패), 퀘스트 단계 order, 퀘스트 단계 pit, 퀘스트 단계 rests, 퀘스트 단계 right (완료), 퀘스트 단계 rope, 퀘스트 단계 sold (완료), 퀘스트 시작 |
| [조용한 종](../05_Quest_Database/sq_quiet_bells.md) | 퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 hint, 퀘스트 단계 lost (실패), 퀘스트 단계 right, 퀘스트 시작 |
| [건져 올린 몫](../05_Quest_Database/sq_salvage.md) | 퀘스트 단계 cleared (완료), 퀘스트 단계 dead (완료), 퀘스트 단계 dealt (완료), 퀘스트 단계 done (완료), 퀘스트 단계 dunn, 퀘스트 단계 fought, 퀘스트 단계 handle, 퀘스트 시작 |
| [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) | 퀘스트 단계 confessed (완료), 퀘스트 단계 covered (완료), 퀘스트 단계 dead_oda (실패), 퀘스트 단계 exposed (완료), 퀘스트 단계 hands, 퀘스트 단계 lantern, 퀘스트 단계 ledger, 퀘스트 단계 letter, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 품·시체 — 인양꾼 잠수꾼 4명(총 ×4)<br>품·시체 — 인양꾼 라스코 둔 `lasko` — 조건: 꺼짐(`dead_lasko_dunn`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 진흙 파는 토비 `db_mud_digger`<br>품·시체 — 그물 집 사브 `db_net_widow`<br>품·시체 — 그물 깁는 사람 `folk_0` — 조건: 꺼짐(`db_bell_sold`)<br>품·시체 — 늙은 어부 `folk_1` — 조건: 꺼짐(`db_bell_sold`)<br>품·시체 — 종지기 그렌 `gren`<br>품·시체 — 촌장 오다 벨름 `oda` — 조건: 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`)<br>품·시체 — 뱃사공 핌 3명(총 ×3)<br>품·시체 — 베 짜는 레나 `renna` — 조건: 꺼짐(`db_bell_sold`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`)<br>증원 시체 — 물에 묻힌 사람(조우 `db_street`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `db_hag_chest`(잠김 DC 15) ×66<br>물체·상자 `db_toads_crate` ×24<br>물체·상자 `dam_crate` ×12<br>물체·상자 `quarry_chest`(잠김 DC 15) ×55<br>물체·상자 `salvage_goods` ×18<br>물체·상자 `street_chest`(잠김 DC 15) ×48<br>물체·상자 `founder_chest`(잠김 DC 0) ×45<br>물체·상자 `nave_crate` ×9<br>물체·상자 `ringer_locker`(잠김 DC 25) ×40<br>물체·상자 `db_oda_chest`(잠김 DC 15) ×40<br>물체·상자 `db_renna_basket` ×12<br>물체·상자 `db_sunk_box_0` ×18<br>물체·상자 `db_sunk_box_1`(잠김 DC 15) ×26<br>물체·상자 `db_sunk_box_2` ×7<br>물체·상자 `db_sunk_box_3`(잠김 DC 10) ×33<br>물체·상자 `db_sunk_box_5` ×15<br>품·시체 — 진흙 파는 토비 `db_mud_digger` ×3<br>품·시체 — 그물 집 사브 `db_net_widow` ×10<br>품·시체 — 인양꾼 잠수꾼 4명(총 ×56)<br>품·시체 — 그물 깁는 사람 `folk_0` ×2 — 조건: 꺼짐(`db_bell_sold`)<br>품·시체 — 늙은 어부 `folk_1` — 조건: 꺼짐(`db_bell_sold`)<br>품·시체 — 종지기 그렌 `gren` ×3<br>품·시체 — 인양꾼 라스코 둔 `lasko` ×63 — 조건: 꺼짐(`dead_lasko_dunn`)<br>품·시체 — 촌장 오다 벨름 `oda` ×4 — 조건: 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`)<br>품·시체 — 뱃사공 핌 3명(총 ×8)<br>품·시체 — 베 짜는 레나 `renna` ×29 — 조건: 꺼짐(`db_bell_sold`) |
| [깨끗한 붕대](../07_Item_and_Equipment_Database/item_misc.md#bandage) | 증원 시체 — 물에 묻힌 사람(조우 `db_belfry`) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 시체 — 물에 묻힌 사람 `drowned_2` — 조건: `db_lower_dry` |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 종 울리는 망자 `drowned_4` — 조건: `db_lower_dry` |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 품·시체 — 인양꾼 잠수꾼 `diver_1`<br>품·시체 — 뱃사공 핌 `pim_pit` — 조건: `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) |
| [둑지기 장화](../07_Item_and_Equipment_Database/magic_accessories.md#dam_keepers_boots) | 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1<br>대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1 |
| [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) | 물체·상자 `db_toads_crate` ×2 |
| [물막이 방패](../07_Item_and_Equipment_Database/magic_armor.md#floodgate_shield) | 물체·상자 `ringer_locker`(잠김 DC 25) |
| [뱀 송곳니 독소](../07_Item_and_Equipment_Database/item_gear.md#serpent_fang_toxin) | 물체·상자 `db_toads_crate` |
| [베이글](../07_Item_and_Equipment_Database/item_food.md#bagel) | 물체·상자 `db_renna_basket` |
| [별빛 섄디](../07_Item_and_Equipment_Database/item_food.md#starburst_shandy) | 품·시체 — 인양꾼 잠수꾼 `diver_2` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `dam_crate`<br>물체·상자 `salvage_goods` |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 품·시체 — 진흙 파는 토비 `db_mud_digger` |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 물에 묻힌 사람 3명(총 ×5)<br>시체 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`)<br>시체 — 종 울리는 망자 `pit_crier` ×2 — 조건: 꺼짐(`db_hagen_done`)<br>증원 시체 — 물에 묻힌 사람(조우 `db_belfry`) 2명(총 ×2)<br>증원 시체 — 물에 묻힌 사람(조우 `db_street`) ×2 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 진흙 파는 토비 `db_mud_digger` |
| [산성 늪 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_acid_wader) | 이름 있는 전리품 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`) |
| [삼지창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#trident) | 품·시체 — 인양꾼 라스코 둔 `lasko` — 조건: 꺼짐(`dead_lasko_dunn`) |
| [서리조각 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#rimeshard_amulet) | 정해진 상자 `quarry_chest` |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `nave_crate` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 품·시체 — 인양꾼 잠수꾼 `diver_0` |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 물에 묻힌 사람 3명(총 ×3)<br>시체 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`)<br>시체 — 종 울리는 망자 `pit_crier` — 조건: 꺼짐(`db_hagen_done`)<br>증원 시체 — 물에 묻힌 사람(조우 `db_belfry`)<br>증원 시체 — 종 울리는 망자(조우 `db_belfry`)<br>증원 시체 — 물에 묻힌 사람(조우 `db_street`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 물에 묻힌 사람 `drowned_3` — 조건: `db_lower_dry` |
| [쉰두 번째 반지](../07_Item_and_Equipment_Database/magic_accessories.md#drowned_ring) | 물체·상자 `street_chest`(잠김 DC 15) |
| [완두콩 수프](../07_Item_and_Equipment_Database/item_food.md#split_pea_soup) | 품·시체 — 그물 집 사브 `db_net_widow` |
| [우유 한 사발](../07_Item_and_Equipment_Database/item_food.md#milk_bowl) | 품·시체 — 인양꾼 잠수꾼 `diver_1` |
| [인양꾼의 갈고리](../07_Item_and_Equipment_Database/magic_weapons.md#salvagers_gaff) | 이름 있는 전리품 — 인양꾼 라스코 둔 `lasko` — 조건: 꺼짐(`dead_lasko_dunn`)<br>대화 [db_lasko/deal](../04_Dialogue_Database/db_lasko.md#node-deal) 선택지 1<br>대화 [db_lasko/father](../04_Dialogue_Database/db_lasko.md#node-father) 선택지 1<br>대화 [db_lasko/father2](../04_Dialogue_Database/db_lasko.md#node-father2) |
| [저녁 종 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#evening_bell_pendant) | 대화 [db_pim_bell/right](../04_Dialogue_Database/db_pim_bell.md#node-right) 선택지 1 |
| [종 가루](../07_Item_and_Equipment_Database/item_gear.md#bell_dust) | 물체·상자 `quarry_chest`(잠김 DC 15)<br>물체·상자 `founder_chest`(잠김 DC 0) ×2<br>대화 [db_pim_bell/sell](../04_Dialogue_Database/db_pim_bell.md#node-sell) 선택지 1 ×3 |
| [종장이의 앞치마](../07_Item_and_Equipment_Database/magic_armor.md#founders_apron) | 물체·상자 `founder_chest`(잠김 DC 0) |
| [종추 망치](../07_Item_and_Equipment_Database/magic_weapons.md#clapper_maul) | 대화 [db_pim_bell/broken](../04_Dialogue_Database/db_pim_bell.md#node-broken) 선택지 1 |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 품·시체 — 그물 깁는 사람 `folk_0` — 조건: 꺼짐(`db_bell_sold`) |
| [주문 두루마리: 저주 부여](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bestow_curse) | 물체·상자 `db_hag_chest`(잠김 DC 15) |
| [충격 수류탄](../07_Item_and_Equipment_Database/item_gear.md#concussion_grenade) | 대화 [sq_gren/gift](../04_Dialogue_Database/sq_gren.md#node-gift) |
| [치료 물약](../07_Item_and_Equipment_Database/item_potion.md#remedial_potion) | 물체·상자 `db_hag_chest`(잠김 DC 15) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `quarry_chest`(잠김 DC 15) ×2<br>물체·상자 `salvage_goods`<br>물체·상자 `db_sunk_box_1`(잠김 DC 15)<br>품·시체 — 인양꾼 라스코 둔 `lasko` ×2 — 조건: 꺼짐(`dead_lasko_dunn`)<br>대화 [db_renna/plates](../04_Dialogue_Database/db_renna.md#node-plates) 선택지 1 ×2 |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 뱃사공 핌 `pim_after` — 조건: (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 품·시체 — 그물 집 사브 `db_net_widow` |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 품·시체 — 베 짜는 레나 `renna` — 조건: 꺼짐(`db_bell_sold`) |
| [해적의 시미터](../07_Item_and_Equipment_Database/magic_weapons.md#corsairs_scimitar) | 이름 있는 전리품 — 인양꾼 라스코 둔 `lasko` — 조건: 꺼짐(`dead_lasko_dunn`) |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 품·시체 — 그물 집 사브 `db_net_widow`<br>증원 시체 — 물에 묻힌 사람(조우 `db_street`) |
| [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) | 대화 [db_renna/plates](../04_Dialogue_Database/db_renna.md#node-plates) 선택지 1 |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 인양꾼 잠수꾼 `diver_3` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `nave_crate` ×3<br>품·시체 — 그물 깁는 사람 `folk_0` — 조건: 꺼짐(`db_bell_sold`)<br>품·시체 — 종지기 그렌 `gren`<br>품·시체 — 촌장 오다 벨름 `oda` — 조건: 꺼짐(`db_oda_left`) 그리고 꺼짐(`dead_oda_belm`)<br>품·시체 — 뱃사공 핌 `pim_after` — 조건: (`db_bell_right` 또는 `db_bell_broken`) 그리고 꺼짐(`dead_pim`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_drowned_bells_10 | 꺼짐(`db_hagen_done`) | 늙은 어부: 어젯밤에는 스물두 번 쳤어.<br>그물 깁는 사람: 스물한 번이야.<br>늙은 어부: 하나는 나한테 친 거야. |
| 마을 사람 말 | gossip_drowned_bells_11 | `db_hagen_done` | 촌장 오다 벨름: 조용하구나.<br>그물 깁는 사람: 그러게요. 잠이 안 와요. |
