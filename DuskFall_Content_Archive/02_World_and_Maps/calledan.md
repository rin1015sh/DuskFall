# 왕도 칼레단 (calledan)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Calledan, the Royal City |
| 상태 | **구현 완료** |
| 위치 | 3막 |
| 크기 | 298×140칸(층·굴 자리 포함, 바깥 160×140) |
| 권장 레벨 | 10(진행표 레벨 9, 경험치 배율 2.0) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/calledan.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 3막 1~2절(160×140, 9~10레벨) — 남서 성문 → 여관 '느린 해'(거점) → 축제 거리(ca_festival 호박 망령 6 — 횃불 넷) → 축제 광장(세 무리 calledan_factions, 혼자면 square_blocked) → 북 천문원·왕립 서고(ca_observatory, 이름의 책) / 서 망루 4층(ca_west_tower, 첫째 닻 — 일곱째를 끊었으면 돌에 막힘) / 남 물 관리청 지하 하수로(ca_sewer → 해시계탑 지하) / 동 정문 광장(점등인, 꺼진 등 일곱). 닫힌 집은 art.buildings closed. 생성 도구로 한 번 만들고 그 뒤로는 이 파일이 원본. |

## 배치도

![왕도 칼레단 배치도](images/calledan.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 해시계탑으로 [133, 57] | [해시계탑](../02_World_and_Maps/gnomon.md) | `gnomon_entry` | `gate_open` | `data/maps/calledan.json:814` |
| 해시계탑 지하로 [230, 133] | [해시계탑](../02_World_and_Maps/gnomon.md) | `sewer_entry` | (`greyear_tunnel_map` 또는 `sewer_way_found`) | `data/maps/calledan.json:815` |
| 마른 우물 속으로 [12, 52] | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | `well_entry` | 조건 없음(항상) | `data/maps/calledan.json:817` |
| 서고 아래로 내려가기 [105, 15] | [이름의 서고](../02_World_and_Maps/name_library.md) | `archive_entry` | 조건 없음(항상) | `data/maps/calledan.json:819` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md) | 해시계탑 정문 광장으로 | 조건 없음(항상) |
| [해시계탑](../02_World_and_Maps/gnomon.md) | 하수로로 | 조건 없음(항상) |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 밧줄로 우물 위에 | 조건 없음(항상) |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 배수로 밖, 칼레단 거리로 | `lg_gate_up` |
| [이름의 서고](../02_World_and_Maps/name_library.md) | 왕립 서고로 올라가기 | 조건 없음(항상) |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 대화 calledan_threshold/cross | 조건 없음(항상) |

## 안의 장소

### 집 지키는 흙 사람

`ca_clay` · 구역 · `data/maps/calledan.json:13`

- 적: 움직이는 갑옷 ×3; 진흙 골렘 ×1
- 살펴볼 것: 이마에 붙은 종이(감지 DC 12), 외상 장부(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 2개(`ca_clay_chest`, `ch_tavern_till`)
- 사건: 조우 `ca_clay`

### 꺼지지 않는 대장간

`ca_forge` · 구역 · `data/maps/calledan.json:14`

- 사람: [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md)
- 적: 용암 메피트 ×2; 마그민 ×2; 아제르 파수병 ×2; 샐러맨더 ×1
- 살펴볼 것: 주문서 한 장(감지 DC 12), 이름의 발코니 명부(역사 DC 15)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ca_forge_chest`)
- 사건: 조우 `ca_forge`

### 명령을 못 들은 부대

`ca_knights` · 구역 · `data/maps/calledan.json:15`

- 적: 경비병 ×3; 기사 ×2; 경비대장 ×1
- 살펴볼 것: 날짜가 지난 근무표(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ca_knights_chest`)
- 사건: 조우 `ca_knights`

### 등 꺼진 뒷마당

`ca_devil` · 구역 · `data/maps/calledan.json:16`

- 적: 뿔 악마 ×1
- 살펴볼 것: 서명 없는 계약서(생존 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ca_devil_chest`)
- 사건: 조우 `ca_devil`

### 칼레단 성문 마당

`gate_yard` · 구역 · 이동 지점 칼레단 성문 · `data/maps/calledan.json:17`

- 사람: [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md) 3명 (`house_kept_freed`); [미라](../03_NPC_Database/calledan__gd_mira.md) (`gd_out_mira`); [오스크의 손녀](../03_NPC_Database/calledan__gd_osk.md) (`gd_out_osk`); [테오](../03_NPC_Database/calledan__gd_teo.md) (`gd_out_teo`); [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) (`house_kept_freed`)
- 살펴볼 것: 축제 알림판(역사 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`gate_crate`)

### 축제 거리

`festival_street` · 구역 · `data/maps/calledan.json:18`

- 사람: [등을 든 사람](../03_NPC_Database/calledan__march_0.md) 3명 (꺼짐(`fest_march_done`)); [축제 종지기](../03_NPC_Database/_groups.md#calledanfest_wraith_2)
- 적: 호박 망령 ×5
- 살펴볼 것: 잔을 든 남자(통찰 DC 8), 아이를 데려온 아버지(통찰 DC 8), 늙은 여인(통찰 DC 8), 흰 꽃을 든 하프오크 여인(통찰 DC 8)
- 물체·장치: 장치 4개(`fest_torch_a`, `fest_torch_b`, `fest_torch_c`, `fest_torch_d`)
- 함정: `festival_powder`
- 드나드는 길: 수레 밑으로 기어 들어가기
- 사건: 조우 `ca_festival`

### (이름 없는 구역 orso_mother_spot)

`orso_mother_spot` · 구역 · `data/maps/calledan.json:19`

- 살펴볼 것: 흰 꽃을 든 하프오크 여인(통찰 DC 8)
- 사건: 대화 [orso_mother](../04_Dialogue_Database/orso_mother.md)

### 축제 광장

`square` · 구역 · 이동 지점 축제 광장 · `data/maps/calledan.json:20`

- 사람: [재망토 단장 마로크](../03_NPC_Database/marok.md) (`ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)); [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md) (꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)); [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md) (꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)); [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md) (꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)); [원장 세레이](../03_NPC_Database/serei.md) 2명 (조건에 따라); [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md) (꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`)); [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md) (꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) 그리고 꺼짐(`orel_letters_swapped`)); [천문원장 오스렐](../03_NPC_Database/osrel.md) (꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`)); [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_0.md) (꺼짐(`square_blocked`)); [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_1.md) (꺼짐(`square_blocked`)); [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0) 4명 (`square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`); [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0) 2명 (`square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`); [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0) 3명 (`square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`)); [다리야](../03_NPC_Database/dariya.md) (`lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)); [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) (`lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)); [재망토 하벨](../03_NPC_Database/lg_havel.md) (`lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`)); [노래꾼 시에나](../03_NPC_Database/lg_siena.md) (`lg_home` 그리고 `lg_free_siena`); [심부름꾼 미로](../03_NPC_Database/lg_miro.md) (`lg_home` 그리고 `lg_free_miro`); [서기 도르나](../03_NPC_Database/lg_dorna.md) (`lg_home` 그리고 `lg_free_dorna`); [등지기 베라](../03_NPC_Database/lg_vera.md) (`lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`)); [빵장수 파벨](../03_NPC_Database/lg_pavel.md) (`lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`); [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) (`lg_home` 그리고 `lg_judge_free`); [할다](../03_NPC_Database/halda.md) (`bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`)); [수금 수사 페넬](../03_NPC_Database/fenel.md) ((`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))); [베 짜는 레나](../03_NPC_Database/renna.md) (`db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`)); [젊은 수사](../03_NPC_Database/calledan__house_asks.md) (`house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`))
- 살펴볼 것: 멈춘 분수(감지 DC 8), 이름의 발코니(역사 DC 10)
- 사건: 대화 [calledan_factions](../04_Dialogue_Database/calledan_factions.md); 조우 `ca_square`

### 천문원 구역

`observatory_quarter` · 구역 · 이동 지점 천문원 · `data/maps/calledan.json:21`

- 사람: [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) 3명 (`observatory_calmed`)
- 적: 황혼 물든 마법사 ×5 (꺼짐(`observatory_calmed`))
- 물체·장치: 장치 5개(`obs_board_a`, `obs_board_b`, `obs_board_c`, `obs_board_d`, `obs_board_e`)
- 함정: `quarter_ward`
- 사건: 조우 `ca_observatory`

### (이름 없는 구역 arrival_talk)

`arrival_talk` · 구역 · `data/maps/calledan.json:22`

- 사람: [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md) 2명 (`house_kept_freed`); [미라](../03_NPC_Database/calledan__gd_mira.md) (`gd_out_mira`)
- 사건: 대화 [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md)

### 해시계탑 정문 광장

`gate_square` · 구역 · 이동 지점 해시계탑 정문 · `data/maps/calledan.json:23`

- 사람: [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md); [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md) 2명 (꺼짐(`gate_open`)); [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) 2명 (꺼짐(`gate_open`)); [오드릭 바르탄](../03_NPC_Database/odric.md) (꺼짐(`dead_odric`)); [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md) (꺼짐(`act3_with_house`)); [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md) (꺼짐(`act3_with_house`)); [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) 4명 (`act3_with_ashcloak`); [다리야](../03_NPC_Database/dariya.md) (`lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`)); [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) (`lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`))
- 살펴볼 것: 해시계탑 그림자(비전학 DC 12), 가장 큰 등(통찰 DC 12)
- 물체·장치: 장치 7개(`gate_lamp_a`, `gate_lamp_b`, `gate_lamp_c`, `gate_lamp_d`, `gate_lamp_e`, `gate_lamp_f`, `gate_lamp_g`); 상자·담긴 물건 1개(`gate_plaza_crate`)
- 사건: 컷신 `calledan_gate`([왕도 칼레단](../02_World_and_Maps/calledan.md)); 조우 `gt_lamplighter`

### 왕비의 뜰

`queen_garden` · 구역 · `data/maps/calledan.json:24`

- 살펴볼 것: 왕비의 뜰(통찰 DC 8)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`garden_chest`)

### (이름 없는 구역 west_gate_tower_yard)

`west_gate_tower_yard` · 구역 · `data/maps/calledan.json:25`

- 살펴볼 것: 무너진 망루(감지 DC 5), 탑 마당의 마른 우물(감지 DC 12)
- 사건: 대화 [lg_well](../04_Dialogue_Database/lg_well.md)

### (이름 없는 구역 lamp_front)

`lamp_front` · 구역 · `data/maps/calledan.json:26`

- 사람: [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md); [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md) 2명 (꺼짐(`gate_open`)); [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) 2명 (꺼짐(`gate_open`)); [오드릭 바르탄](../03_NPC_Database/odric.md) (꺼짐(`dead_odric`)); [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md) (꺼짐(`act3_with_house`)); [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md) (꺼짐(`act3_with_house`)); [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) 2명 (`act3_with_ashcloak`)
- 살펴볼 것: 해시계탑 그림자(비전학 DC 12), 가장 큰 등(통찰 DC 12)
- 사건: 대화 [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md)

### 술집 '마지막 잔'

`last_cup` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 술집 '마지막 잔' — 해가 멈춘 날 덧문을 닫아 둔 곳(작은 퀘스트 '마지막 손님')

- 사람: [눈먼 셀마](../03_NPC_Database/selma.md); [하슬로](../03_NPC_Database/calledan__lc_haslow.md); [페렌](../03_NPC_Database/calledan__lc_feren.md); [코빈](../03_NPC_Database/calledan__lc_corbin.md); [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md)
- 살펴볼 것: 닫힌 덧문(조사 DC 8), 마르지 않은 간판(감지 DC 8)

### (이름 없는 구역 inn_common)

`inn_common` · 구역 · `data/maps/calledan.json:11`

- 사람: [할다](../03_NPC_Database/halda.md) (`act1_refugees_saved`); [오렐 수사](../03_NPC_Database/orel.md) (꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`)); [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md) (꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`); [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) (`house_kept_freed`)
- 살펴볼 것: 숙박부(역사 DC 8)

### (이름 없는 구역 tower_foot)

`tower_foot` · 구역 · `data/maps/calledan.json:11`

- 살펴볼 것: 망루 일지(역사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`west_stores`)
- 드나드는 길: 위층으로 올라가기

### 서쪽 망루

`west_tower` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 서쪽 망루 — 1층 경비실, 2층 그늘진 계단(ca_west_tower — 덧문 셋), 3층 테반의 방, 꼭대기 첫째 닻 테반

- 적: 깊은 그림자 ×5
- 살펴볼 것: 망루 일지(역사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`west_stores`); 장치 3개(`west_shutter_a`, `west_shutter_b`, `west_shutter_c`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기
- 사건: 조우 `ca_west_tower`

### 서쪽 망루 꼭대기

`first_anchor_top` · 구역 · `data/maps/calledan.json:11`

- 사람: [테반 루크](../03_NPC_Database/teven.md) (꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`))
- 드나드는 길: 위층으로 올라가기

### (이름 없는 구역 archive_hall)

`archive_hall` · 구역 · `data/maps/calledan.json:11`

- 드나드는 길: 위층으로 올라가기

### 물 관리청

`water_office` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 물 관리청 — 1층 사무실, 지하 = 칼레단 하수로(ca_sewer 거미 4 + 깊은 그림자 3 → 해시계탑 지하)

- 살펴볼 것: 하수로 도면(생존 DC 15)
- 물체·장치: 상자·담긴 물건 1개(`water_stores`)
- 드나드는 길: 위층으로 올라가기

### 칼레단 하수로

`sewer` · 구역 · `data/maps/calledan.json:11`

- 적: 거대 거미 ×4; 깊은 그림자 ×3
- 살펴볼 것: 벽의 발톱 자국(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sewer_pack`)
- 드나드는 길: 위층으로 올라가기
- 사건: 조우 `ca_sewer`

### 축제 수레 속

`float_inside` · 구역 · `data/maps/calledan.json:11`

- 살펴볼 것: 수레 속 잠자리(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`float_chest`)
- 드나드는 길: 수레 밑으로 기어 들어가기

### 지붕 길

`rooftops` · 구역 · `data/maps/calledan.json:11`

- 살펴볼 것: 행렬을 내려다보기(감지 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`roof_chest`)
- 드나드는 길: 다락 창으로 지붕에 나가기; 사다리로 지붕에 오르기; 밧줄 타고 지붕에 오르기 🔒; 사다리로 지붕에 오르기

### 여관 2층

`slow_sun_inn_f2` · 층·지하·굴 · `data/maps/calledan.json:1`

- 살펴볼 것: 창밖의 해시계탑(감지 DC 5)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`inn_guest_chest`)
- 드나드는 길: 다락 창으로 지붕에 나가기; 위층으로 올라가기

### 그늘진 계단

`west_tower_f2` · 층·지하·굴 · `data/maps/calledan.json:1`

- 적: 깊은 그림자 ×5
- 물체·장치: 장치 3개(`west_shutter_a`, `west_shutter_b`, `west_shutter_c`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 테반의 방

`west_tower_f3` · 층·지하·굴 · `data/maps/calledan.json:1`

- 살펴볼 것: 보내지 않은 편지(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`teven_chest`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 망루 꼭대기

`west_tower_f4` · 층·지하·굴 · `data/maps/calledan.json:1`

- 사람: [테반 루크](../03_NPC_Database/teven.md) (꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`))
- 드나드는 길: 위층으로 올라가기

### 서고 2층 서가

`royal_archive_f2` · 층·지하·굴 · `data/maps/calledan.json:1`

- 살펴볼 것: 사서의 쪽지(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`librarian_chest`)
- 드나드는 길: 위층으로 올라가기

### 칼레단 하수로

`water_office_cellar` · 층·지하·굴 · 어두움 · `data/maps/calledan.json:1`

- 적: 거대 거미 ×4; 깊은 그림자 ×3
- 살펴볼 것: 벽의 발톱 자국(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sewer_pack`)
- 드나드는 길: 위층으로 올라가기

### 수레 속

`parade_float_cellar` · 층·지하·굴 · 어두움 · `data/maps/calledan.json:1`

- 살펴볼 것: 수레 속 잠자리(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`float_chest`)
- 드나드는 길: 수레 밑으로 기어 들어가기

### 지붕 길

`roof_walk_f2` · 층·지하·굴 · `data/maps/calledan.json:1`

- 살펴볼 것: 행렬을 내려다보기(감지 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`roof_chest`)
- 드나드는 길: 다락 창으로 지붕에 나가기; 사다리로 지붕에 오르기; 밧줄 타고 지붕에 오르기 🔒; 사다리로 지붕에 오르기

### 여관 '느린 해'

`slow_sun_inn` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 여관 '느린 해' — 거점. 1층 술청·부엌·창고, 2층 객실

- 사람: [할다](../03_NPC_Database/halda.md) (`act1_refugees_saved`); [오렐 수사](../03_NPC_Database/orel.md) (꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`)); [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md) (꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`); [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) (`house_kept_freed`)
- 살펴볼 것: 숙박부(역사 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`inn_stores`)
- 드나드는 길: 위층으로 올라가기

### 왕립 서고

`royal_archive` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 왕립 서고 — 1층 열람실(이름의 책), 2층 서가·사서실

- 살펴볼 것: 열린 지하 계단(감지 DC 12), 이름의 책(역사 DC 12), 검산 기록(비전학 DC 14)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`archive_strongbox`)
- 드나드는 길: 위층으로 올라가기

### 성문 남서 집

`ch_gate_sw` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 성문 남서 집

- 살펴볼 것: 축제 옷(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_weaver_chest`)

### 성문 남동 집

`ch_gate_se` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 성문 남동 집

- 살펴볼 것: 저녁상(감지 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_supper_shelf`)

### 축제 거리 서 1

`ch_west1` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 축제 거리 서 1

- 사람: [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md) (꺼짐(`square_blocked`))
- 살펴볼 것: 반쯤 찬 자루(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_manor_box`)

### 축제 거리 서 2

`ch_west2` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 축제 거리 서 2

- 살펴볼 것: 화덕(자연 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_bakery_shelf`)

### 축제 거리 서 3

`ch_west3` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 축제 거리 서 3

- 살펴볼 것: 꽃수레 바퀴(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_carpenter_box`)

### 축제 거리 동 1

`ch_east1` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 축제 거리 동 1

- 살펴볼 것: 이발소 거울(감지 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_barber_till`)

### 축제 거리 동 2

`ch_east2` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 축제 거리 동 2

- 살펴볼 것: 악보(공연 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_singer_case`)

### 축제 거리 동 3

`ch_east3` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 축제 거리 동 3

- 살펴볼 것: 문에 붙이려던 쪽지(역사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_gran_jar`)

### 왕의 길 북 1

`ch_king1` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 왕의 길 북 1

- 살펴볼 것: 베끼다 만 명령서(역사 DC 15)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_clerk_box`)

### 왕의 길 북 2

`ch_king2` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 왕의 길 북 2

- 살펴볼 것: 신부의 면사포(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_dowry`)

### 옛 왕궁 앞채

`ch_palace` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 옛 왕궁 앞채(이름의 발코니)

- 사람: [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md)
- 적: 용암 메피트 ×2; 마그민 ×2; 아제르 파수병 ×2; 샐러맨더 ×1
- 살펴볼 것: 주문서 한 장(감지 DC 12), 이름의 발코니 명부(역사 DC 15)
- 물체·장치: 상자·담긴 물건(잠김) 2개(`ca_forge_chest`, `ch_palace_coffer`)

### 북쪽 관청 1

`ch_north1` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 북쪽 관청 1

- 살펴볼 것: 세금 감면 청원서(설득 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_tax_box`)

### 북쪽 관청 2

`ch_north2` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 북쪽 관청 2

- 살펴볼 것: 선고문(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_court_shelf`)

### 천문원 탑

`ch_observatory` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 천문원 탑

- 살펴볼 것: 천문원 석판(비전학 DC 15)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_star_box`)

### 북동 관청

`ch_northeast` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 북동 관청

- 살펴볼 것: 봉헌함(종교 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_vestry`)

### 왕의 길 모퉁이

`ch_corner` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 왕의 길 모퉁이

- 살펴볼 것: 약저울(의학 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_apoth_drawer`)

### 광장 동남 집

`ch_southeast` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 광장 동남 집

- 살펴볼 것: 내일 자 소식지(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_printer_till`)

### 남쪽 거리 집 1

`ch_south1` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 남쪽 거리 집 1

- 사람: [돌아온 아들 하인](../03_NPC_Database/calledan__ch_returned_son.md)
- 살펴볼 것: 문설주의 금(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_hein_pantry`)

### 남쪽 거리 집 2

`ch_south2` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 남쪽 거리 집 2

- 적: 움직이는 갑옷 ×3; 진흙 골렘 ×1
- 살펴볼 것: 이마에 붙은 종이(감지 DC 12), 외상 장부(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 2개(`ca_clay_chest`, `ch_tavern_till`)

### 뜰 옆 집 1

`ch_yard1` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 뜰 옆 집 1

- 살펴볼 것: 빨래 통(감지 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_washer_box`)

### 뜰 옆 집 2

`ch_yard2` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 뜰 옆 집 2

- 살펴볼 것: 벼리던 칼(운동 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`ch_armorer_chest`)

### 뜰 옆 집 3

`ch_yard3` · 건물 1층 · `data/maps/calledan.json:11`

도면 메모: 뜰 옆 집 3

- 사람: [문 닫아 주는 앤](../03_NPC_Database/calledan__ch_porter.md)
- 살펴볼 것: 집집마다 적은 종이(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ch_porter_crate`)

### 그 밖의 자리

`_outside` · 나머지

- 사람: [등을 든 사람](../03_NPC_Database/calledan__march_0.md) 3명 (꺼짐(`fest_march_done`)); [루카](../03_NPC_Database/fence_ruka.md)
- 살펴볼 것: 꽃 파는 소녀(통찰 DC 8), 닫힌 성문(감지 DC 5)
- 물체·장치: 상자·담긴 물건 1개(`alley_crate`); 상자·담긴 물건(잠김) 1개(`alley_chest`)
- 드나드는 길: 사다리로 지붕에 오르기; 밧줄 타고 지붕에 오르기 🔒; 사다리로 지붕에 오르기; 거룻배를 밀어 건너기; 거룻배를 밀어 건너기; 거룻배를 밀어 건너기; 거룻배를 밀어 건너기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 축제 거리 | 31,98 | last_march | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `54` |
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 축제 거리 | 31,100 | last_march | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `55` |
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 축제 거리 | 31,102 | last_march | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `56` |
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 구역 밖 | 30,104 | last_march | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `57` |
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 구역 밖 | 30,106 | last_march | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `58` |
| [등을 든 사람](../03_NPC_Database/calledan__march_0.md) | 구역 밖 | 30,108 | last_march | 꺼짐(`fest_march_done`) | [st_last_march](../04_Dialogue_Database/st_last_march.md) | `59` |
| [재망토 단장 마로크](../03_NPC_Database/marok.md) | 축제 광장 | 63,70 | ashcloak_square | `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | [st_marok_square](../04_Dialogue_Database/st_marok_square.md) | `67` |
| [재망토 기사](../03_NPC_Database/calledan__square_knight_0.md) | 축제 광장 | 62,68 | ashcloak_square | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | [st_square_knight_a](../04_Dialogue_Database/st_square_knight_a.md) | `78` |
| [재망토 기사](../03_NPC_Database/calledan__square_knight_1.md) | 축제 광장 | 62,72 | ashcloak_square | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | [st_square_knight_b](../04_Dialogue_Database/st_square_knight_b.md) | `89` |
| [재망토 기사](../03_NPC_Database/calledan__square_knight_2.md) | 축제 광장 | 64,73 | ashcloak_square | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | [st_square_knight_c](../04_Dialogue_Database/st_square_knight_c.md) | `100` |
| [원장 세레이](../03_NPC_Database/serei.md) | 축제 광장 | 88,68 | house_square | (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) | [st_serei_square](../04_Dialogue_Database/st_serei_square.md) | `111` |
| [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_0.md) | 축제 광장 | 89,66 | house_square | 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) | [st_square_brother_a](../04_Dialogue_Database/st_square_brother_a.md) | `122` |
| [저녁의 집 수사](../03_NPC_Database/calledan__square_brother_1.md) | 축제 광장 | 89,70 | house_square | 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) 그리고 꺼짐(`orel_letters_swapped`) | [st_square_brother_b](../04_Dialogue_Database/st_square_brother_b.md) | `133` |
| [천문원장 오스렐](../03_NPC_Database/osrel.md) | 축제 광장 | 76,75 | mage_square | 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`) | [st_osrel_square](../04_Dialogue_Database/st_osrel_square.md) | `144` |
| [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_0.md) | 축제 광장 | 72,77 | mage_square | 꺼짐(`square_blocked`) | [st_square_mage_a](../04_Dialogue_Database/st_square_mage_a.md) | `155` |
| [황혼 물든 마법사](../03_NPC_Database/calledan__square_mage_1.md) | 축제 광장 | 80,76 | mage_square | 꺼짐(`square_blocked`) | [st_square_mage_b](../04_Dialogue_Database/st_square_mage_b.md) | `166` |
| [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) | 천문원 구역 | 107,30 | mage_calm | `observatory_calmed` | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | `272` |
| [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) | 천문원 구역 | 117,31 | mage_calm | `observatory_calmed` | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | `283` |
| [황혼 물든 마법사](../03_NPC_Database/calledan__calm_mage_0.md) | 천문원 구역 | 110,38 | mage_calm | `observatory_calmed` | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | `294` |
| [점등인 카일렌 모르](../03_NPC_Database/lamplighter.md) | (이름 없는 구역 `lamp_front`) | 133,64 | gate_lamp | 항상 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) | `305` |
| [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md) | (이름 없는 구역 `lamp_front`) | 125,69 | gate_lamp | 꺼짐(`gate_open`) | [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md) | `316` |
| [긴 그림자](../03_NPC_Database/calledan__gate_shade_0.md) | (이름 없는 구역 `lamp_front`) | 127,74 | gate_lamp | 꺼짐(`gate_open`) | [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md) | `317` |
| [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) | (이름 없는 구역 `lamp_front`) | 138,74 | gate_lamp | 꺼짐(`gate_open`) | [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md) | `318` |
| [긴 그림자](../03_NPC_Database/calledan__gate_shade_2.md) | (이름 없는 구역 `lamp_front`) | 141,69 | gate_lamp | 꺼짐(`gate_open`) | [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md) | `319` |
| [오드릭 바르탄](../03_NPC_Database/odric.md) | (이름 없는 구역 `lamp_front`) | 139,63 | vartan_gate | 꺼짐(`dead_odric`) | [calledan_odric](../04_Dialogue_Database/calledan_odric.md) | `321` |
| [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_0.md) | (이름 없는 구역 `lamp_front`) | 138,60 | house_gate | 꺼짐(`act3_with_house`) | [st_gate_brother_a](../04_Dialogue_Database/st_gate_brother_a.md) | `332` |
| [저녁의 집 수사](../03_NPC_Database/calledan__gate_brother_1.md) | (이름 없는 구역 `lamp_front`) | 140,60 | house_gate | 꺼짐(`act3_with_house`) | [st_gate_brother_b](../04_Dialogue_Database/st_gate_brother_b.md) | `343` |
| [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) | (이름 없는 구역 `lamp_front`) | 122,64 | ashcloak_ally | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `354` |
| [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) | (이름 없는 구역 `lamp_front`) | 122,68 | ashcloak_ally | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `365` |
| [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) | 해시계탑 정문 광장 | 121,66 | ashcloak_ally | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `376` |
| [재망토 기사](../03_NPC_Database/calledan__gate_knight_0.md) | 해시계탑 정문 광장 | 120,69 | ashcloak_ally | `act3_with_ashcloak` | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | `387` |
| [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md) | (이름 없는 구역 `arrival_talk`) | 26,122 | calledan_folk | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `398` |
| [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md) | 칼레단 성문 마당 | 27,124 | calledan_folk | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `410` |
| [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md) | (이름 없는 구역 `arrival_talk`) | 25,120 | calledan_folk | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `422` |
| [다리야](../03_NPC_Database/dariya.md) | 축제 광장 | 70,77 | lm_debtors | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `434` |
| [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) | 축제 광장 | 78,78 | lm_debtors | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `447` |
| [다리야](../03_NPC_Database/dariya.md) | 해시계탑 정문 광장 | 119,72 | lm_debtors | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `458` |
| [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md) | 해시계탑 정문 광장 | 118,74 | lm_debtors | `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | `471` |
| [재망토 하벨](../03_NPC_Database/lg_havel.md) | 축제 광장 | 67,79 | lg_faces | `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) | [lg_face_havel](../04_Dialogue_Database/lg_face_havel.md) | `484` |
| [노래꾼 시에나](../03_NPC_Database/lg_siena.md) | 축제 광장 | 72,81 | lg_faces | `lg_home` 그리고 `lg_free_siena` | [lg_face_siena](../04_Dialogue_Database/lg_face_siena.md) | `497` |
| [심부름꾼 미로](../03_NPC_Database/lg_miro.md) | 축제 광장 | 62,78 | lg_faces | `lg_home` 그리고 `lg_free_miro` | [lg_face_miro](../04_Dialogue_Database/lg_face_miro.md) | `510` |
| [서기 도르나](../03_NPC_Database/lg_dorna.md) | 축제 광장 | 87,80 | lg_faces | `lg_home` 그리고 `lg_free_dorna` | [lg_face_dorna](../04_Dialogue_Database/lg_face_dorna.md) | `523` |
| [등지기 베라](../03_NPC_Database/lg_vera.md) | 축제 광장 | 84,81 | lg_faces | `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`) | [lg_face_vera](../04_Dialogue_Database/lg_face_vera.md) | `536` |
| [빵장수 파벨](../03_NPC_Database/lg_pavel.md) | 축제 광장 | 90,78 | lg_faces | `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned` | [lg_face_pavel](../04_Dialogue_Database/lg_face_pavel.md) | `549` |
| [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | 축제 광장 | 76,81 | lg_faces | `lg_home` 그리고 `lg_judge_free` | [lg_face_roen](../04_Dialogue_Database/lg_face_roen.md) | `562` |
| [루카](../03_NPC_Database/fence_ruka.md) | 구역 밖 | 51,72 | calledan_folk | 항상 | [calledan_fence](../04_Dialogue_Database/calledan_fence.md) | `575` |
| [할다](../03_NPC_Database/halda.md) | 축제 광장 | 58,78 | refugees | `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`) | [calledan_halda](../04_Dialogue_Database/calledan_halda.md) | `588` |
| [수금 수사 페넬](../03_NPC_Database/fenel.md) | 축제 광장 | 66,75 | house_debt | (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) | [fenel_last](../04_Dialogue_Database/fenel_last.md) | `600` |
| [베 짜는 레나](../03_NPC_Database/renna.md) | 축제 광장 | 66,80 | folk | `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`) | [calledan_renna](../04_Dialogue_Database/calledan_renna.md) | `612` |
| [젊은 수사](../03_NPC_Database/calledan__house_asks.md) | 축제 광장 | 92,74 | house_square | `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`) | [calledan_house_asks](../04_Dialogue_Database/calledan_house_asks.md) | `624` |
| [미라](../03_NPC_Database/calledan__gd_mira.md) | (이름 없는 구역 `arrival_talk`) | 34,121 | gate_out | `gd_out_mira` | [gd_mira](../04_Dialogue_Database/gd_mira.md) | `635` |
| [오스크의 손녀](../03_NPC_Database/calledan__gd_osk.md) | 칼레단 성문 마당 | 22,125 | gate_out | `gd_out_osk` | [gd_osk](../04_Dialogue_Database/gd_osk.md) | `636` |
| [테오](../03_NPC_Database/calledan__gd_teo.md) | 칼레단 성문 마당 | 36,126 | gate_out | `gd_out_teo` | [gd_teo](../04_Dialogue_Database/gd_teo.md) | `637` |
| [눈먼 셀마](../03_NPC_Database/selma.md) | 술집 '마지막 잔' | 46,102 | calledan_folk | 항상 | [sq_selma](../04_Dialogue_Database/sq_selma.md) | `11` |
| [하슬로](../03_NPC_Database/calledan__lc_haslow.md) | 술집 '마지막 잔' | 41,105 | calledan_folk | 항상 | [sq_haslow](../04_Dialogue_Database/sq_haslow.md) | `11` |
| [페렌](../03_NPC_Database/calledan__lc_feren.md) | 술집 '마지막 잔' | 44,107 | calledan_folk | 항상 | [sq_feren](../04_Dialogue_Database/sq_feren.md) | `11` |
| [코빈](../03_NPC_Database/calledan__lc_corbin.md) | 술집 '마지막 잔' | 40,107 | calledan_folk | 항상 | [sq_corbin](../04_Dialogue_Database/sq_corbin.md) | `11` |
| [이름 없는 문지기](../03_NPC_Database/calledan__lc_gatekeeper.md) | 술집 '마지막 잔' | 48,107 | calledan_folk | 항상 | [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) | `11` |
| [할다](../03_NPC_Database/halda.md) | (이름 없는 구역 `inn_common`) | 13,112 | calledan_folk | `act1_refugees_saved` | [calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md) | `11` |
| [오렐 수사](../03_NPC_Database/orel.md) | (이름 없는 구역 `inn_common`) | 13,112 | calledan_folk | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`) | [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md) | `11` |
| [늦게 온 상인](../03_NPC_Database/calledan__inn_keeper_other.md) | (이름 없는 구역 `inn_common`) | 13,112 | calledan_folk | 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel` | [calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md) | `11` |
| [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md) | (이름 없는 구역 `inn_common`) | 19,113 | calledan_folk | `house_kept_freed` | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | `11` |
| [테반 루크](../03_NPC_Database/teven.md) | 서쪽 망루 꼭대기 | 209,78 | — | 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) | [first_anchor](../04_Dialogue_Database/first_anchor.md) | `11` |
| [빈집 도는 셉](../03_NPC_Database/calledan__ch_looter.md) | 축제 거리 서 1 | 16,69 | folk | 꺼짐(`square_blocked`) | [st_looter](../04_Dialogue_Database/st_looter.md) | `11` |
| [이름을 적는 도렌](../03_NPC_Database/calledan__ch_namer.md) | 꺼지지 않는 대장간 | 76,39 | folk | 항상 | [st_namer](../04_Dialogue_Database/st_namer.md) | `11` |
| [돌아온 아들 하인](../03_NPC_Database/calledan__ch_returned_son.md) | 남쪽 거리 집 1 | 64,116 | folk | 항상 | [st_returned_son](../04_Dialogue_Database/st_returned_son.md) | `11` |
| [문 닫아 주는 앤](../03_NPC_Database/calledan__ch_porter.md) | 뜰 옆 집 3 | 149,100 | folk | 항상 | [st_porter](../04_Dialogue_Database/st_porter.md) | `11` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `march_fig_1` | — | 축제 광장 | 68,63 | `march_lamp_1` |
| `march_fig_2` | — | 축제 광장 | 71,62 | `march_lamp_2` |
| `march_fig_3` | — | 축제 광장 | 80,62 | `march_lamp_3` |
| `march_fig_4` | — | 축제 광장 | 83,63 | `march_lamp_4` |
| `march_fig_5` | — | 축제 광장 | 70,65 | `march_lamp_5` |
| `march_fig_6` | — | 축제 광장 | 81,65 | `march_lamp_6` |
| `feast_0` | — | 축제 거리 | 33,64 | 항상 |
| `feast_1` | — | (이름 없는 구역 `orso_mother_spot`) | 35,67 | 항상 |
| `feast_2` | — | (이름 없는 구역 `orso_mother_spot`) | 32,70 | 항상 |
| `feast_3` | — | (이름 없는 구역 `orso_mother_spot`) | 34,72 | 항상 |
| `feast_4` | — | 축제 거리 | 33,76 | 항상 |
| `feast_5` | — | 축제 거리 | 35,79 | 항상 |
| `feast_6` | — | 축제 거리 | 32,81 | 항상 |
| `feast_7` | — | 축제 거리 | 34,84 | 항상 |
| `feast_8` | — | 축제 거리 | 33,88 | 항상 |
| `feast_9` | — | 축제 거리 | 35,91 | 항상 |
| `feast_10` | — | 축제 거리 | 32,94 | 항상 |
| `feast_11` | — | 축제 거리 | 34,97 | 항상 |
| `feast_12` | — | 축제 거리 | 29,72 | 항상 |
| `feast_13` | — | 축제 거리 | 28,80 | 항상 |
| `feast_14` | — | 축제 거리 | 29,89 | 항상 |
| `feast_15` | — | 축제 거리 | 26,68 | 항상 |
| `feast_16` | — | 축제 거리 | 25,84 | 항상 |
| `feast_17` | — | 축제 거리 | 28,97 | 항상 |
| `flower_girl` | 꽃 파는 소녀 | 구역 밖 | 31,103 | 항상 |
| `drunk_man` | 잔을 든 남자 | 축제 거리 | 36,87 | 항상 |
| `father` | 아이를 데려온 아버지 | 축제 거리 | 35,74 | 항상 |
| `child_up` | 아이를 데려온 아버지 | 축제 거리 | 36,74 | 항상 |
| `old_woman` | 늙은 여인 | 축제 거리 | 32,86 | 항상 |
| `orso_mother_fig` | 흰 꽃을 든 하프오크 여인 | (이름 없는 구역 `orso_mother_spot`) | 34,69 | 항상 |
| `gate_folk_0` | — | (이름 없는 구역 `arrival_talk`) | 27,119 | 항상 |
| `gate_folk_1` | — | (이름 없는 구역 `arrival_talk`) | 34,116 | 항상 |
| `gate_folk_2` | — | (이름 없는 구역 `arrival_talk`) | 35,121 | 항상 |
| `gate_folk_3` | — | 칼레단 성문 마당 | 25,124 | 항상 |
| `gate_folk_4` | — | 칼레단 성문 마당 | 23,117 | 항상 |
| `gate_folk_5` | — | 칼레단 성문 마당 | 35,125 | 항상 |
| `gate_folk_6` | — | 칼레단 성문 마당 | 28,115 | 항상 |
| `gate_guard_w` | — | 칼레단 성문 마당 | 27,127 | 항상 |
| `gate_guard_e` | — | 칼레단 성문 마당 | 34,127 | 항상 |
| `square_folk_0` | — | 축제 광장 | 66,54 | 항상 |
| `square_folk_1` | — | 축제 광장 | 70,53 | 항상 |
| `square_folk_2` | — | 축제 광장 | 73,55 | 항상 |
| `square_folk_3` | — | 축제 광장 | 79,53 | 항상 |
| `square_folk_4` | — | 축제 광장 | 83,54 | 항상 |
| `square_folk_5` | — | 축제 광장 | 86,57 | 항상 |
| `square_folk_6` | — | 축제 광장 | 62,58 | 항상 |
| `square_folk_7` | — | 축제 광장 | 61,66 | 항상 |
| `square_folk_8` | — | 축제 광장 | 64,76 | 항상 |
| `square_folk_9` | — | 축제 광장 | 70,79 | 항상 |
| `square_folk_10` | — | 축제 광장 | 82,79 | 항상 |
| `square_folk_11` | — | 축제 광장 | 90,73 | 항상 |
| `square_folk_12` | — | 축제 광장 | 63,57 | 항상 |
| `square_folk_13` | — | 축제 광장 | 89,57 | 항상 |
| `square_folk_14` | — | 축제 광장 | 73,58 | 항상 |
| `square_folk_15` | — | 축제 광장 | 78,59 | 항상 |
| `square_folk_16` | — | 축제 광장 | 72,69 | 항상 |
| `square_folk_17` | — | 축제 광장 | 65,81 | 항상 |
| `square_folk_18` | — | 축제 광장 | 80,79 | 항상 |
| `square_folk_19` | — | 축제 광장 | 76,79 | 항상 |
| `square_folk_20` | — | 축제 광장 | 91,58 | 항상 |
| `square_folk_21` | — | 축제 광장 | 88,79 | 항상 |
| `herald` | — | 구역 밖 | 75,47 | 항상 |
| `mourner_0` | — | 왕비의 뜰 | 115,109 | 항상 |
| `mourner_1` | — | 왕비의 뜰 | 131,113 | 항상 |
| `mourner_2` | — | 왕비의 뜰 | 121,121 | 항상 |
| `mourner_3` | — | 왕비의 뜰 | 129,121 | 항상 |
| `vartan_bound_0` | — | (이름 없는 구역 `lamp_front`) | 142,62 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_1` | — | (이름 없는 구역 `lamp_front`) | 143,63 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_2` | — | (이름 없는 구역 `lamp_front`) | 144,62 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_3` | — | (이름 없는 구역 `lamp_front`) | 145,63 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_4` | — | (이름 없는 구역 `lamp_front`) | 142,64 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_5` | — | (이름 없는 구역 `lamp_front`) | 144,64 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_6` | — | (이름 없는 구역 `lamp_front`) | 143,65 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `vartan_bound_7` | — | (이름 없는 구역 `lamp_front`) | 145,65 | 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| `gd_toby` | — | (이름 없는 구역 `arrival_talk`) | 33,121 | `gd_out_mira` |
| `teven_beam` | — | 서쪽 망루 꼭대기 | 209,78 | 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `teven_rest` | — | 서쪽 망루 꼭대기 | 209,78 | `first_anchor_cut` |
| `ch_weaver` | 축제 옷 | 성문 남서 집 | 12,122 | 항상 |
| `ch_weaver_boy` | — | 성문 남서 집 | 15,124 | 항상 |
| `ch_supper_ma` | 저녁상 | 성문 남동 집 | 45,123 | 항상 |
| `ch_supper_pa` | — | 성문 남동 집 | 48,123 | 항상 |
| `ch_supper_kid` | — | 성문 남동 집 | 46,124 | 항상 |
| `ch_baker` | 화덕 | 축제 거리 서 2 | 15,83 | 항상 |
| `ch_baker_wife` | — | 축제 거리 서 2 | 12,84 | 항상 |
| `ch_carpenter` | — | 축제 거리 서 3 | 13,96 | 항상 |
| `ch_barber` | — | 축제 거리 동 1 | 45,69 | 항상 |
| `ch_customer` | 이발소 거울 | 축제 거리 동 1 | 44,68 | 항상 |
| `ch_singer` | 악보 | 축제 거리 동 2 | 45,81 | 항상 |
| `ch_listener_a` | — | 축제 거리 동 2 | 43,83 | 항상 |
| `ch_listener_b` | — | 축제 거리 동 2 | 47,83 | 항상 |
| `ch_gran` | — | 축제 거리 동 3 | 46,93 | 항상 |
| `ch_clerk_a` | — | 왕의 길 북 1 | 32,42 | 항상 |
| `ch_clerk_b` | 베끼다 만 명령서 | 왕의 길 북 1 | 35,43 | 항상 |
| `ch_bride` | 신부의 면사포 | 왕의 길 북 2 | 50,43 | 항상 |
| `ch_dresser` | — | 왕의 길 북 2 | 48,43 | 항상 |
| `ch_brother` | — | 왕의 길 북 2 | 51,44 | 항상 |
| `ch_courtier_0` | — | 옛 왕궁 앞채 | 66,40 | 항상 |
| `ch_courtier_1` | — | 옛 왕궁 앞채 | 69,40 | 항상 |
| `ch_courtier_2` | — | 꺼지지 않는 대장간 | 81,40 | 항상 |
| `ch_courtier_3` | — | 꺼지지 않는 대장간 | 84,40 | 항상 |
| `ch_tax_a` | 세금 감면 청원서 | 북쪽 관청 1 | 67,18 | 항상 |
| `ch_tax_b` | — | 북쪽 관청 1 | 69,19 | 항상 |
| `ch_judge` | 선고문 | 북쪽 관청 2 | 86,17 | 항상 |
| `ch_accused` | — | 북쪽 관청 2 | 85,20 | 항상 |
| `ch_bailiff` | — | 북쪽 관청 2 | 87,20 | 항상 |
| `ch_star_boy` | — | 천문원 탑 | 131,16 | 항상 |
| `ch_chaplain` | 봉헌함 | 북동 관청 | 147,16 | 항상 |
| `ch_kneeler` | 봉헌함 | 북동 관청 | 147,18 | 항상 |
| `ch_apoth` | 약저울 | 왕의 길 모퉁이 | 104,54 | 항상 |
| `ch_patient` | 약저울 | 왕의 길 모퉁이 | 104,56 | 항상 |
| `ch_printer` | — | 광장 동남 집 | 103,82 | 항상 |
| `ch_hein_ma` | — | 남쪽 거리 집 1 | 62,116 | 항상 |
| `ch_tavern_0` | — | 집 지키는 흙 사람 | 78,116 | 항상 |
| `ch_tavern_1` | — | 집 지키는 흙 사람 | 80,117 | 항상 |
| `ch_tavern_2` | — | 집 지키는 흙 사람 | 84,116 | 항상 |
| `ch_tavern_3` | 외상 장부 | 집 지키는 흙 사람 | 81,114 | 항상 |
| `ch_washer` | — | 뜰 옆 집 1 | 116,100 | 항상 |
| `ch_armorer` | — | 뜰 옆 집 2 | 135,100 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 집 지키는 흙 사람 | 움직이는 갑옷 (`animated_armor`) | 3 | 항상 | — | `29` |
| 집 지키는 흙 사람 | 진흙 골렘 (`clay_golem`) | 1 | 항상 | — | `32` |
| 꺼지지 않는 대장간 | 용암 메피트 (`magma_mephit`) | 2 | 항상 | — | `33` |
| 꺼지지 않는 대장간 | 마그민 (`magmin`) | 2 | 항상 | — | `35` |
| 꺼지지 않는 대장간 | 아제르 파수병 (`azer_sentinel`) | 2 | 항상 | — | `37` |
| 꺼지지 않는 대장간 | 샐러맨더 (`salamander`) | 1 | 항상 | — | `39` |
| 명령을 못 들은 부대 | 경비병 (`guard`) | 3 | 항상 | — | `40` |
| 명령을 못 들은 부대 | 기사 (`knight`) | 2 | 항상 | — | `43` |
| 명령을 못 들은 부대 | 경비대장 (`guard_captain`) | 1 | 항상 | — | `45` |
| 등 꺼진 뒷마당 | 뿔 악마 (`horned_devil`) | 1 | 항상 | — | `46` |
| 축제 거리 | 호박 망령 (`amber_wraith`) | 5 | 항상 | — | `60` |
| 축제 거리 | [축제 종지기](../03_NPC_Database/_groups.md#calledanfest_wraith_2) (`bell_crier`) | 1 | 항상 | — | `62` |
| 축제 광장 | [재망토 기사](../03_NPC_Database/_groups.md#calledanblock_knight_0) (`ashcloak_veteran`) | 4 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` | — | `177` |
| 축제 광장 | [원장 세레이](../03_NPC_Database/serei.md) (`serei_dahm`) | 1 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`) | — | `213` |
| 축제 광장 | [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0) (`priest`) | 2 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` | — | `222` |
| 축제 광장 | [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0) (`dusk_mage`) | 3 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) | — | `240` |
| 천문원 구역 | 황혼 물든 마법사 (`dusk_mage`) | 5 | 꺼짐(`observatory_calmed`) | — | `266` |
| (이름 없는 구역 `west_tower`) | 깊은 그림자 (`deep_shadow`) | 5 | 항상 | — | `11` |
| 칼레단 하수로 | 거대 거미 (`giant_spider`) | 4 | 항상 | — | `11` |
| 칼레단 하수로 | 깊은 그림자 (`deep_shadow`) | 3 | 항상 | — | `11` |

### 조우 덧붙임(증원·정예·전리품)

**ca_festival** 구역 「축제 거리」 `data/content/encounters.json:148`

- 어려운 난이도 정예 배율 {"hp": 1.4, "dmg": 1.8, "hit": 2}

**ca_square** 구역 「축제 광장」 `data/content/encounters.json:150`

- 어려운 난이도 정예 배율 {"hp": 1.25, "dmg": 1.5, "hit": 1}
- 2라운드 증원(난이도 normal 이상, `block_knight_0`가 살아 있으면): 재망토 궁수 ×1, 재망토 고참 기사 ×1 — 예고 「재망토 기사 하나가 바리케이드 너머로 이름을 부릅니다. 그자를 쓰러뜨리지 않으면 불린 이들이 옵니다」 → 「바리케이드 너머에서 기사 둘이 옵니다」
- 3라운드 증원(난이도 hard 이상, `block_knight_0`가 살아 있으면): 재망토 궁수 ×1 — 예고 「재망토 기사 하나가 바리케이드 너머로 이름을 부릅니다. 그자를 쓰러뜨리지 않으면 불린 이들이 옵니다」 → 「기사가 한 명 더 옵니다」
- 2라운드 증원(난이도 normal 이상, `block_priest_0`가 살아 있으면, `block_serei`가 있으면): 사제 ×1, 사제 시종 ×2 — 예고 「저녁의 집 수사 하나가 흰 천을 흔듭니다. 그자를 쓰러뜨리지 않으면 저녁의 집 사람들이 더 옵니다」 → 「저녁의 집 사람들이 광장으로 들어옵니다」
- 전리품: [방패 +2](../07_Item_and_Equipment_Database/magic_armor.md#shield_plus_2) — `block_knight_0`가 지님
- 전리품: [영혼 부름 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#spirit_caller_staff) — `block_priest_0`가 지님

**ca_observatory** 구역 「천문원 구역」 `data/content/encounters.json:158`

- 어려운 난이도 정예 배율 {"hp": 1.1, "dmg": 1.25, "hit": 0}
- 3라운드 증원(난이도 normal 이상, `obs_mage_0`가 살아 있으면): 황혼 물든 마법사 ×2 — 예고 「마법사 하나가 손거울로 천문원 창에 빛을 비춥니다. 그자를 쓰러뜨리지 않으면 안에서 더 나옵니다」 → 「천문원 안에서 마법사들이 나옵니다」
- 4라운드 증원(난이도 hard 이상, `obs_mage_0`가 살아 있으면): 황혼 물든 마법사 ×1 — 예고 「마법사 하나가 손거울로 천문원 창에 빛을 비춥니다. 그자를 쓰러뜨리지 않으면 안에서 더 나옵니다」 → 「문이 닫히기 전에 마법사가 하나 더 빠져나옵니다」
- 전리품: [주문 엮기 두건](../07_Item_and_Equipment_Database/magic_accessories.md#hood_of_spellweaving) — `obs_mage_0`가 지님

**ca_west_tower** 구역 「west_tower」 `data/content/encounters.json:165`

- 어려운 난이도 정예 배율 {"hp": 1.05, "dmg": 1.1, "hit": 0}
- 2라운드 증원(난이도 normal 이상): 깊은 그림자 ×2 — 예고 「망루 벽을 긁는 소리가 위에서부터 내려옵니다」 → 「망루 벽을 타고 그림자들이 내려옵니다」

**ca_sewer** 구역 「칼레단 하수로」 `data/content/encounters.json:170`

- 어려운 난이도 정예 배율 {"hp": 1.2, "dmg": 1.4, "hit": 1}
- 2라운드 증원(난이도 normal 이상): 깊은 그림자 ×1, 거대 거미 ×1 — 예고 「물길 안쪽에서 나던 물소리가 뚝 끊깁니다」 → 「물길 안쪽에서 무언가가 더 옵니다」

**gt_lamplighter** 구역 「해시계탑 정문 광장」 `data/content/encounters.json:175`

- 2라운드 증원(난이도 normal 이상, `lamplighter`가 살아 있으면): 깊은 그림자 ×2 — 예고 「점등인이 등을 하나씩 끕니다. 점등인을 쓰러뜨리지 않으면 꺼진 등 밑에서 그림자가 옵니다」 → 「꺼진 등 밑에서 깊은 그림자들이 일어섭니다」
- 3라운드 증원(난이도 hard 이상, `lamplighter`가 살아 있으면): 깊은 그림자 ×1 — 예고 「점등인이 등을 하나씩 끕니다. 점등인을 쓰러뜨리지 않으면 꺼진 등 밑에서 그림자가 옵니다」 → 「마지막 등이 꺼집니다」
- 전리품: [접힌 걸음 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_folded_step) — `lamplighter`가 지님

**ca_devil** 구역 「등 꺼진 뒷마당」 `data/content/regions/wild_encounters.json:71`


**ca_knights** 구역 「명령을 못 들은 부대」 `data/content/regions/wild_more_encounters.json:341`


**ca_forge** 구역 「꺼지지 않는 대장간」 `data/content/regions/wild_more_encounters.json:347`


**ca_clay** 구역 「집 지키는 흙 사람」 `data/content/regions/wild_more_encounters.json:353`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 집 지키는 흙 사람(`ca_clay`), 꺼지지 않는 대장간(`ca_forge`), 명령을 못 들은 부대(`ca_knights`), 등 꺼진 뒷마당(`ca_devil`), 축제 거리(`festival_street`), 천문원 구역(`observatory_quarter`), 서쪽 망루(`west_tower`), 칼레단 하수로(`sewer`), 해시계탑 정문 광장(`gate_square`)

## 살펴보기

**이마에 붙은 종이** `ca_clay_sign` — 감지 DC 12 · 칸 77,119 · 집 지키는 흙 사람 · `data/maps/calledan.json:1199`

- 성공: 「내가 돌아올 때까지 아무도 들이지 마라.」 종이 귀퉁이의 날짜는 백 년 전입니다. 흙 사람은 아직 기다립니다.
- 실패: 글이 적힌 종잇조각입니다.

**주문서 한 장** `ca_forge_sign` — 감지 DC 12 · 칸 75,43 · 꺼지지 않는 대장간 · `data/maps/calledan.json:1200`

- 성공: 「왕관 받침 하나. 기한: 어제.」 대장장이는 기한에 맞추려고 사람 아닌 일꾼을 불렀습니다. 품삯 칸은 비어 있습니다.
- 실패: 그을린 주문서입니다.

**날짜가 지난 근무표** `ca_knights_sign` — 감지 DC 12 · 칸 130,41 · 명령을 못 들은 부대 · `data/maps/calledan.json:1201`

- 성공: 근무표가 석 달째 같은 날입니다. 교대할 사람 이름은 비어 있습니다. 그래도 날마다 줄을 긋고 서명했습니다.
- 실패: 경비 근무표입니다.

**서명 없는 계약서** `ca_devil_sign` — 생존 DC 10 · 칸 144,30 · 등 꺼진 뒷마당 · `data/maps/calledan.json:1202`

- 성공: 돌바닥에 양피지가 못 박혀 있습니다. 조건은 모두 적혀 있고 서명할 자리만 비었습니다. 그 밑으로 긁힌 손톱자국이 담까지 이어집니다.
- 실패: 돌바닥에 양피지 한 장이 못 박혀 있습니다. 글씨가 자꾸 눈에서 미끄러집니다.

**꽃 파는 소녀** `flower_girl_ex` — 통찰 DC 8 · 칸 30,104 · 구역 밖 · `data/maps/calledan.json:1204`

- 성공: 열일곱쯤 된 소녀의 바구니에 흰 꽃이 가득합니다. 올루네의 꽃입니다. 장례 축제에서는 죽은 이의 이름을 부르며 이 꽃을 던지지요.
- 실패: 소녀가 흰 꽃이 가득한 바구니를 들고 있습니다. 누군가에게 건네려던 것인지, 꽃 한 송이가 아직 손끝을 떠나지 못했습니다.

**잔을 든 남자** `drunk_ex` — 통찰 DC 8 · 칸 35,88 · 축제 거리 · `data/maps/calledan.json:1224`

- 성공: 남자가 잔을 들어 올렸고, 술은 넘치다 멈췄습니다. 입은 누군가의 이름을 외치고 있습니다. 웃는 얼굴인데 눈가가 젖어 있습니다.
- 실패: 남자가 잔을 높이 들고 있습니다. 건배를 하는 것 같은데, 마주 잔을 든 사람이 보이지 않습니다.

**아이를 데려온 아버지** `father_ex` — 통찰 DC 8 · 칸 36,75 · 축제 거리 · `data/maps/calledan.json:1239`

- 성공: 아이는 동쪽을 가리키고 있고, 그 손끝에는 해시계탑 아래 발코니가 있습니다. 왕이 이름을 읽던 자리입니다. 아버지는 아이가 아니라 그 발코니를 보고 있군요.
- 실패: 아이가 탑 쪽을 가리키고, 아버지는 막 고개를 끄덕이려던 참입니다. 그런데 아버지의 눈은 딴 데 가 있습니다.

**늙은 여인** `old_woman_ex` — 통찰 DC 8 · 칸 31,87 · 축제 거리 · `data/maps/calledan.json:1256`

- 성공: 늙은 여인이 손에 쪽지를 쥐고 있습니다. 「올해는 내 이름도 읽히겠지. 그 양반 목소리로 듣고 싶었는데.」
- 실패: 늙은 여인이 쪽지를 꼭 쥐고 있습니다. 당신이 고개를 숙여 보아도 글씨는 손가락에 가려 보이지 않습니다.

**흰 꽃을 든 하프오크 여인** `orso_mother_ex` — 통찰 DC 8 · 칸 35,70 · (이름 없는 구역 `orso_mother_spot`) · 조건 꺼짐([동행: orso]) · `data/maps/calledan.json:1268`

- 성공: 늙은 하프오크 여인이 막 흰 꽃을 던지려 하고 있습니다. 다른 손에는 쪽지가 있습니다. 「오르소. 올해 이름 읽기 끝나면 술집에 가 볼게.」
- 실패: 늙은 하프오크 여인이 흰 꽃을 들고 있습니다. 다른 손은 소매에 반쯤 가렸는데, 거기서 종이 귀퉁이가 조금 나와 있습니다.

**닫힌 성문** `shut_gate` — 감지 DC 5 · 칸 30,130 · 구역 밖 · `data/maps/calledan.json:1289`

- 성공: 당신의 등 뒤에서 성문이 닫혔고, 바깥 들판의 바람 소리도 끊겼습니다. 문틈으로 드는 빛은 움직이지 않습니다.
- 실패: 성문이 닫혀 있습니다. 당신이 들어올 때는 분명 열려 있었는데, 문 닫히는 소리를 들은 사람이 없습니다.

**축제 알림판** `feast_board` — 역사 DC 8 · 칸 34,113 · 칼레단 성문 마당 · `data/maps/calledan.json:1304`

- 성공: 알림판에 축제 안내가 붙어 있습니다. 「큰 해넘이제. 저녁 종 일곱 번에 이름 읽기 시작. 꽃은 한 사람에 한 송이. 술은 왕실이 낸다. 우는 이를 놀리지 말 것.」 맨 아래 한 줄은 새로 쓴 글씨입니다. 「올해는 종이 울리지 않을 수 있음.」
- 실패: 축제 알림판에서 술과 꽃 이야기가 먼저 눈에 들어옵니다. 맨 아래 줄은 잉크 빛이 다른데, 하필 꽃잎이 붙어 글자를 가렸습니다.

**멈춘 분수** `fountain_ex` — 감지 DC 8 · 칸 77,67 · 축제 광장 · `data/maps/calledan.json:1324`

- 성공: 분수의 물줄기가 공중에 멈춰 있고, 물방울 하나하나에 해가 들어 있습니다. 바닥에는 접은 종이가 가득합니다. 하나를 펴 봅니다. 이름이 적혀 있습니다.
- 실패: 분수가 뿜던 모습 그대로 멎어 있고, 물방울마다 눈이 부십니다. 바닥에 뭔가 가득한데, 동전치고는 색이 너무 허옇습니다.

**이름의 발코니** `balcony_ex` — 역사 DC 10 · 칸 76,49 · 축제 광장 · `data/maps/calledan.json:1344`

- 성공: 왕이 140년 동안 이름을 읽던 자리입니다. 난간 가운데가 손 모양으로 닳았는데, 오른손 자리가 더 깊습니다. 왼손에는 늘 책을 들고 있었기 때문이겠지요.
- 실패: 왕이 이름을 읽던 발코니입니다. 난간 가운데가 움푹 닳아 있는데, 왜 거기만 그런지는 모르겠습니다.

**해시계탑 그림자** `sun_dial_ex` — 비전학 DC 12 · 칸 126,67 · (이름 없는 구역 `lamp_front`) · `data/maps/calledan.json:1361`

- 성공: 바닥에 눈금이 열두 개 있고, 탑 그림자는 마지막 눈금 바로 앞에서 멈춰 있습니다. 그 자리의 돌은 검고 차갑습니다. 15년 동안 한 번도 해를 보지 못한 돌입니다.
- 실패: 바닥에 시각을 나타내는 눈금이 있습니다. 탑 그림자는 마지막 눈금 바로 앞에 멈춰서 더 나아가지 않습니다.

**왕비의 뜰** `queen_stone` — 통찰 DC 8 · 칸 125,122 · 왕비의 뜰 · `data/maps/calledan.json:1381`

- 성공: 흰 꽃밭 한가운데 「리세아」라고 새긴 낮은 비석이 있습니다. 이름 아래로 해마다 하나씩 그은 금이 백서른아홉 개입니다. 그 옆에 하나를 더 긋다 만 자국이 있네요.
- 실패: 흰 꽃밭 한가운데 「리세아」라고 새긴 낮은 비석이 있습니다. 이름 아래로 잔금이 줄지어 있는데, 장식은 아닌 것 같습니다.

**무너진 망루** `tower_shut` — 감지 DC 5 · 칸 16,50 · (이름 없는 구역 `west_gate_tower_yard`) · 조건 `seventh_anchor_cut` · `data/maps/calledan.json:1401`

- 성공: 망루 꼭대기에 빛이 없는 것을 보니 첫째 닻은 이미 무너졌습니다. 안쪽 계단이 내려앉으면서 문도 돌에 막혀 버렸습니다.
- 실패: 망루 문이 열리지 않습니다. 당신이 밀면 안에서 돌 구르는 소리가 납니다. 올려다보니 꼭대기가 전보다 어둡군요.

**가장 큰 등** `great_lamp_ex` — 통찰 DC 12 · 칸 136,63 · (이름 없는 구역 `lamp_front`) · `data/maps/calledan.json:1422`

- 성공: 받침에 「서른일곱」이라고 새겨져 있고, 광장의 다른 등에도 서른부터 서른여섯까지 번호가 있습니다. 다른 등의 심지는 새것 그대로입니다. 켜진 것은 이 등뿐이고, 나머지는 켤 사람을 기다리는 중입니다.
- 실패: 이 등의 받침에는 「서른일곱」이라고 새겨져 있습니다. 광장의 다른 등은 모두 꺼져 있는데, 왜 이것만 켜 두었는지는 모르겠습니다.

**탑 마당의 마른 우물** `gaol_well_look` — 감지 DC 12 · 칸 11,51 · (이름 없는 구역 `west_gate_tower_yard`) · `data/maps/calledan.json:1442`

- 성공: 두레박은 없고 새 밧줄만 매여 있는데, 매듭을 우물 안쪽에서 지었습니다. 귀를 대자 멀리서 두드리는 소리가 [b]세 번, 쉬고, 세 번[/b] 납니다. 물소리는 아닙니다. — 켜지는 태그 [`lg_knock`](../10_World_State_and_Flags/flags_klmn.md#lg_knock)
- 실패: 두레박도 없이 밧줄만 걸린 마른 우물입니다. 당신이 귀를 기울이자 뭔가 들리다가 맙니다. 바람은 아니었던 것 같습니다.

**열린 지하 계단** `library_stair_look` — 감지 DC 12 · 칸 107,14 · 왕립 서고 · `data/maps/calledan.json:1463`

- 성공: 계단에 발자국이 많습니다. 내려간 것은 [b]수백 쌍[/b], 올라온 것도 수백 쌍입니다. 그런데 올라온 발자국은 하나같이 계단 맨 위에서 한참 서성였습니다. 어디로 가야 하는지 잊은 사람들처럼. — 켜지는 태그 [`nl_track_seen`](../10_World_State_and_Flags/flags_klmn.md#nl_track_seen)
- 실패: 계단에 발자국이 많습니다. 아래에서 책장 넘기는 소리와, 동전 세는 소리가 납니다.

**닫힌 덧문** `lc_shutters` — 조사 DC 8 · 칸 41,107 · 술집 '마지막 잔' · `data/maps/calledan.json:11`

- 성공: 덧문 틈마다 천 조각이 끼워져 있습니다. 맨 아래 틈에는 [b]빨간 페인트[/b]가 묻은 헝겊이 들어 있습니다.
- 실패: 덧문 틈마다 천 조각이 끼워져 있습니다. 빛이 한 줄기도 들어오지 않습니다.

**마르지 않은 간판** `lc_sign` — 감지 DC 8 · 칸 43,105 · 술집 '마지막 잔' · `data/maps/calledan.json:11`

- 성공: 간판에는 기울어진 잔 하나와 '마지막 잔'이라는 글자가 그려져 있습니다. 손을 대 보면 아직도 칠이 묻어납니다. 뒷면에는 작은 빨간 문이 연습 삼아 그려져 있습니다.
- 실패: 기울어진 잔이 그려진 간판입니다. 손을 대 보면 아직도 칠이 묻어납니다.

**숙박부** `inn_ledger` — 역사 DC 8 · 칸 13,110 · (이름 없는 구역 `inn_common`) · `data/maps/calledan.json:11`

- 성공: 숙박부 마지막 장을 보니 큰 해넘이제 전날 방이 모두 찼습니다. 손님마다 이름 옆의 '내일 부를 이름' 칸에 어머니, 남편, 막내, 이름 모를 병사를 적어 냈습니다. 마지막 줄은 주인이 쓴 「올해는 나도 하나 적는다.」이고, 그 뒤는 비어 있습니다. — 켜지는 태그 [`lc_book`](../10_World_State_and_Flags/flags_klmn.md#lc_book)
- 실패: 숙박부의 마지막 장은 방이 모두 찬 날입니다. 이름 옆에 못 보던 칸이 하나 더 있는데, 잉크가 앞장에 배어 줄이 뒤엉켰습니다.

**창밖의 해시계탑** `inn_window` — 감지 DC 5 · 칸 214,6 · 여관 2층 · `data/maps/calledan.json:11`

- 성공: 창으로 도시 한가운데 선 해시계탑이 보입니다. 바늘 끝은 해를 가리키고, 그림자는 집들을 넘어 동쪽 끝까지 뻗어 있습니다. 15년째 똑같은 지붕들을 덮고 있습니다.
- 실패: 지붕들 너머로 탑이 솟아 있는데, 눈이 부셔서 끝까지 올려다볼 수가 없습니다. 동쪽 집들만 유난히 어둡네요.

**망루 일지** `west_watch_log` — 역사 DC 10 · 칸 13,39 · (이름 없는 구역 `tower_foot`) · `data/maps/calledan.json:11`

- 성공: 망루 일지에는 「해 진 뒤 등불 셋. 해 뜨기 전 등불 하나.」가 같은 글씨로 몇 해나 이어집니다. 그러다 마지막 줄만 다릅니다. 「[letter]궁정 마법사 테반 님이 올라가심. 내려오지 않으심. 등불을 켤 시각이 오지 않음.[/letter]」
- 실패: 몇 해 내내 등불을 켠 시각만 같은 글씨로 적혀 있습니다. 맨 끝 장은 앞장에 들러붙어서 넘어가지 않습니다.

**보내지 않은 편지** `teven_letter` — 통찰 DC 10 · 칸 208,52 · 테반의 방 · `data/maps/calledan.json:11`

- 성공: 테반이 왕에게 쓰고 보내지 않은 편지입니다. 「[letter]폐하. 기일에 술을 가져다드린다는 핑계로 찾아뵙겠습니다. 우실 거면 제 앞에서 우십시오. 다른 데서 우시면 신하들이 겁을 먹습니다.[/letter]」 접힌 자국이 닳아 있습니다.
- 실패: 왕에게 써 놓고 부치지 않은 편지입니다. 하도 여러 번 폈다 접어서 글씨가 접힌 자리마다 닳아 버렸습니다.

**이름의 책** `book_of_names` — 역사 DC 12 · 칸 112,15 · 왕립 서고 · `data/maps/calledan.json:11`

- 성공: 왕이 140년 동안 큰 해넘이제에 읽은 이름들입니다. 마지막 장은 「…올해의 이름.」에서 비어 있고, 여백에 왕의 글씨가 있습니다. 「[letter]올해는 아무도 쓰지 않는다. 내년에도. 그다음 해에도. 이 책은 여기서 끝난다. 끝나는 것은 이 책뿐이다.[/letter]」 앞쪽에는 한 쪽에 큰 글씨로 「리세아」라고만 적혀 있고, 그 아래 작게 「세금」이라고 쓰여 있습니다. — 켜지는 태그 [`read_book_of_names`](../10_World_State_and_Flags/flags_opqr.md#read_book_of_names)
- 실패: 왕이 해마다 소리 내어 읽던 이름들입니다. 마지막 장은 거의 비었고 여백의 글씨는 번졌습니다. 왜 거기서 끝났는지는 쓴 사람에게 들어야겠군요.

**검산 기록** `archive_isern_formula` — 비전학 DC 14 · 칸 117,15 · 왕립 서고 · `data/maps/calledan.json:11`

- 성공: 궁정 마법사들이 이세른의 계산을 일곱 번 검산한 종이인데, 일곱 번 모두 '맞음'입니다. 마지막 서명 옆에는 작은 글씨가 붙어 있습니다. 「맞는다. 그게 문제다. —오스렐」
- 실패: 누군가의 계산을 여러 사람이 돌아가며 검산한 종이입니다. 하나같이 '맞음'이라고만 적었는데, 이렇게까지 거듭 확인한 까닭은 모르겠습니다.

**사서의 쪽지** `librarian_note` — 통찰 DC 10 · 칸 215,105 · 서고 2층 서가 · `data/maps/calledan.json:11`

- 성공: 사서가 남긴 쪽지입니다. 「[letter]책은 왕께서 직접 가져다 두고 가셨다. 울지 않으셨다. 이제 울지 않으실 거라고, 웃으며 말씀하셨다. 나는 그게 더 무서웠다.[/letter]」
- 실패: 사서가 꾹꾹 눌러쓴 쪽지인데, 「책은 왕께서 직접」까지만 읽힙니다. 그 뒤는 글자가 서로 겹쳐 있습니다.

**하수로 도면** `water_plan` — 생존 DC 15 · 칸 77,92 · (이름 없는 구역 `water_office`) · `data/maps/calledan.json:11`

- 성공: 벽 한 면이 통째로 도시의 물길 도면입니다. 먼지를 털고 더듬어 보니, 가장 굵은 선 하나가 정문을 거치지 않고 [gold]해시계탑 지하[/gold]로 곧장 들어갑니다. 당신은 어디서 꺾어야 하는지 외워 둡니다. — 켜지는 태그 [`sewer_way_found`](../10_World_State_and_Flags/flags_stuv.md#sewer_way_found)
- 실패: 벽 한 면이 도시의 물길 도면인데, 손가락으로 따라가다 번번이 놓칩니다. 차라리 내려가서 물이 흐르는 쪽을 보는 편이 빠르겠습니다.

**벽의 발톱 자국** `sewer_marks` — 생존 DC 12 · 칸 208,125 · 칼레단 하수로 · `data/maps/calledan.json:11`

- 성공: 벽 낮은 데에 발톱으로 그은 고블린의 길 표시가 있습니다. 화살 하나, 버섯 하나. 「이쪽. 먹지 마.」
- 실패: 벽 낮은 데에 긁힌 자국이 있습니다. 쥐가 냈다기엔 줄이 너무 곧고, 사람이 손댈 만한 높이도 아닙니다.

**수레 속 잠자리** `float_bed` — 조사 DC 10 · 칸 246,3 · 축제 수레 속 · `data/maps/calledan.json:11`

- 성공: 종이 해를 만든 사람이 여기서 먹고 잤고, 벽에는 밑그림이 붙어 있습니다. 처음 그림의 해는 눈을 뜨고 웃는데, 마지막 그림에서는 눈을 감았습니다. 귀퉁이에 「졸린 해가 더 예쁘다고 함. 왕비님이.」라고 적혀 있네요.
- 실패: 수레 속에 누가 먹고 자던 자리가 있습니다. 벽에 해 그림이 여러 장 붙어 있는데, 다 비슷하면서도 어딘가 조금씩 다릅니다.

**행렬을 내려다보기** `roof_view` — 감지 DC 10 · 칸 266,40 · 지붕 길 · `data/maps/calledan.json:11`

- 성공: 당신의 발밑에 축제가 통째로 멈춰 있습니다. 위에서 보니 모두가 해시계탑이 아니라 거리 끝의 금빛 수레를 보고 있군요. 수레 위의 종이 해는 눈을 감은 채 그들을 마주 봅니다.
- 실패: 거리가 끝까지 내려다보입니다. 도시가 통째로 숨을 참고 있는 것 같습니다. 그런데 사람들의 고개가 묘하게 가지런하네요.

**축제 옷** `ch_loom` — 통찰 DC 10 · 칸 13,123 · 성문 남서 집 · `data/maps/calledan.json:11`

- 성공: 소매 하나만 남기고 다 꿰맨 아이 옷입니다. 바늘은 아직 실을 끌고 있고, 아이는 벌써 뛰어나가려는 참입니다.
- 실패: 짓다 만 아이 옷입니다. 소매가 하나뿐입니다.

**저녁상** `ch_supper` — 감지 DC 10 · 칸 46,122 · 성문 남동 집 · `data/maps/calledan.json:11`

- 성공: 그릇이 넷입니다. 굳은 사람은 셋이고요. 넷째 그릇 앞 의자는 밖으로 빼놓은 채이고, 문 쪽으로 난 발자국이 하나 있습니다. 누군가는 그날 저녁을 먹지 않고 나갔습니다.
- 실패: 수프에서 김이 오르다 멈춰 있습니다. 숟가락을 대면 딱 소리가 납니다.

**반쯤 찬 자루** `ch_looter_sack` — 조사 DC 10 · 칸 13,70 · 축제 거리 서 1 · `data/maps/calledan.json:11`

- 성공: 은촛대 둘, 숟가락 한 벌, 그리고 아이 신발 한 켤레입니다. 신발은 값이 나가지 않습니다. 따로 천에 싸여 있습니다.
- 실패: 자루 안에서 은그릇 부딪치는 소리가 납니다.

**화덕** `ch_oven` — 자연 DC 10 · 칸 16,82 · 축제 거리 서 2 · `data/maps/calledan.json:11`

- 성공: 화덕 속 빵이 딱 알맞게 부풀었습니다. 일 분만 더 있었으면 탔을 겁니다. 열다섯 해째, 일 분이 모자랍니다.
- 실패: 화덕 안의 불꽃이 손가락처럼 선 채 굳어 있습니다. 따뜻하기는 합니다.

**꽃수레 바퀴** `ch_float_leg` — 조사 DC 10 · 칸 16,97 · 축제 거리 서 3 · `data/maps/calledan.json:11`

- 성공: 축제 꽃수레에 달 바퀴입니다. 살 하나에 작은 글씨로 '아버지, 이번엔 안 빠집니다'라고 새겨 놓았습니다. 거리의 꽃수레는 바퀴 하나가 빠진 채 서 있습니다.
- 실패: 아직 칠이 마르지 않은 바퀴입니다. 손가락에 묻지는 않습니다.

**이발소 거울** `ch_mirror` — 감지 DC 10 · 칸 43,68 · 축제 거리 동 1 · `data/maps/calledan.json:11`

- 성공: 거울 속 손님은 눈을 뜨고 있습니다. 의자에 앉은 손님은 감고 있고요. 다시 보니 둘 다 감고 있습니다.
- 실패: 거울에 김이 서려 있습니다. 닦아도 닦이지 않습니다.

**악보** `ch_score` — 공연 DC 10 · 칸 46,81 · 축제 거리 동 2 · `data/maps/calledan.json:11`

- 성공: 큰 해넘이제에서 부를 노래입니다. 마지막 줄 음표에 동그라미를 치고 '여기서 숨 참지 말 것'이라고 적어 두었습니다. 굳은 가수는 바로 그 음을 부르고 있습니다.
- 실패: 축제 노래의 악보입니다. 귀퉁이에 찻잔 자국이 있습니다.

**문에 붙이려던 쪽지** `ch_gran_note` — 역사 DC 10 · 칸 44,94 · 축제 거리 동 3 · `data/maps/calledan.json:11`

- 성공: 「[letter]시끄러우니 축제는 다른 데 가서 하시오. / 꽃은 두고 가도 됨.[/letter]」 손에는 이미 꽃 한 송이가 들려 있습니다.
- 실패: 화가 난 글씨체입니다. 풀이 덜 말랐습니다.

**베끼다 만 명령서** `ch_order_copy` — 역사 DC 15 · 칸 34,43 · 왕의 길 북 1 · `data/maps/calledan.json:11`

- 성공: 「[letter]…해가 지기 전에 모든 성문을 닫을 것. 나오려는 자가 있거든[/letter]」 여기서 펜이 멎었습니다. 베끼던 서기는 다음 줄을 읽고 있습니다. 눈이 크게 뜨여 있습니다.
- 실패: 왕실 봉인이 찍힌 명령서의 사본입니다. 잉크가 번져 뒷부분은 읽을 수 없습니다.

**신부의 면사포** `ch_veil` — 통찰 DC 10 · 칸 50,42 · 왕의 길 북 2 · `data/maps/calledan.json:11`

- 성공: 해가 질 때 식을 올릴 참이었습니다. 신부는 창밖의 해를 보면서 조금만 늦게 지라고 빌고 있습니다.
- 실패: 핀이 하나 덜 꽂힌 면사포입니다. 핀은 옆 사람의 입에 물려 있습니다.

**이름의 발코니 명부** `ch_balcony_book` — 역사 DC 15 · 칸 73,37 · 꺼지지 않는 대장간 · `data/maps/calledan.json:11`

- 성공: 왕이 해마다 발코니에서 읽던 죽은 이들의 이름입니다. 마지막 해의 쪽에는 이름이 하나뿐입니다. '리세아.' 그 아래 빈 줄이 끝까지 이어집니다. 그날 왕은 다른 이름을 읽지 못했습니다.
- 실패: 두꺼운 명부입니다. 쪽마다 이름이 빼곡한데, 맨 뒤쪽만 거의 비어 있습니다.

**세금 감면 청원서** `ch_tax_roll` — 설득 DC 10 · 칸 68,17 · 북쪽 관청 1 · `data/maps/calledan.json:11`

- 성공: 창구 앞 사람의 손에 청원서가 들려 있습니다. 서기는 도장을 들고 있고요. '허가' 도장입니다. 종이까지 손가락 두 마디가 남았습니다.
- 실패: 흉년을 이유로 세금을 줄여 달라는 청원서입니다.

**선고문** `ch_verdict` — 조사 DC 10 · 칸 87,18 · 북쪽 관청 2 · `data/maps/calledan.json:11`

- 성공: 판사의 손에 든 종이에는 '무죄'라고 적혀 있습니다. 앞에 선 사람은 눈을 질끈 감고 있습니다. 열다섯 해째 모르고 있습니다.
- 실패: 판사가 막 읽으려는 종이입니다. 각도가 나빠 글씨가 보이지 않습니다.

**천문원 석판** `ch_star_slate` — 비전학 DC 15 · 칸 133,15 · 천문원 탑 · `data/maps/calledan.json:11`

- 성공: 견습생이 풀던 셈입니다. 답은 맞았습니다. '해가 멈추면, 빛은 다른 곳에서 빌려야 한다.' 밑에 스승의 글씨로 이렇게 적혀 있습니다. '어디서?' 답 칸은 비어 있습니다.
- 실패: 숫자와 별 그림이 빼곡한 석판입니다. 반은 소매로 지워졌습니다.

**봉헌함** `ch_offertory` — 종교 DC 10 · 칸 146,17 · 북동 관청 · `data/maps/calledan.json:11`

- 성공: 동전 사이에 접은 종이가 하나 있습니다. '오늘 해가 지면 제 남편의 이름도 불러 주세요. 작년에 빠졌어요.' 봉헌한 돈은 구리 동전 셋입니다.
- 실패: 돌로 된 봉헌함입니다. 동전이 가득합니다.

**약저울** `ch_scales` — 의학 DC 10 · 칸 105,55 · 왕의 길 모퉁이 · `data/maps/calledan.json:11`

- 성공: 저울에 오른 것은 잠드는 약이고, 양이 많습니다. 약사는 손님의 얼굴을 보고 있습니다. 한 손이 약봉지를 도로 덮고 있습니다.
- 실패: 흰 가루가 저울에 올라 있습니다. 저울은 수평이 되기 직전입니다.

**내일 자 소식지** `ch_headline` — 조사 DC 10 · 칸 105,82 · 광장 동남 집 · `data/maps/calledan.json:11`

- 성공: 「[letter]큰 해넘이제 무사히 끝나 / 왕께서 눈물 보이시다 / 내일 날씨 맑음[/letter]」 하루 먼저 찍어 둔 소식지입니다. 삼백 장이 쌓여 있습니다.
- 실패: 잉크 냄새가 나는 종이 더미입니다. 큰 글씨만 겨우 보입니다. '무사히 끝나.'

**문설주의 금** `ch_height_marks` — 조사 DC 10 · 칸 66,116 · 남쪽 거리 집 1 · `data/maps/calledan.json:11`

- 성공: 키를 잰 금이 열둘입니다. 열한 개는 오래됐고, 맨 위의 것은 방금 그었습니다. 옆에 '27'이라고 적혀 있습니다.
- 실패: 아이 키를 잰 금이 여럿 있습니다.

**외상 장부** `ch_tab` — 조사 DC 10 · 칸 82,115 · 집 지키는 흙 사람 · `data/maps/calledan.json:11`

- 성공: 맨 끝 줄은 이렇습니다. '전부 — 오늘은 내가 낸다. 해 지는 거 보러들 가라.' 주인의 서명이 있습니다. 아무도 나가지 않았습니다. 술이 공짜라서요.
- 실패: 이름과 금액이 빼곡합니다. 맨 끝 줄만 크게 적혀 있습니다.

**빨래 통** `ch_wash` — 감지 DC 10 · 칸 118,100 · 뜰 옆 집 1 · `data/maps/calledan.json:11`

- 성공: 거품 하나가 물 위에 떠 있습니다. 들여다보니 거품 겉에 이 방과 당신이 거꾸로 비칩니다. 당신 뒤로 문이 열려 있습니다. 거품 속의 문 앞에는 누가 서 있는데, 돌아보면 아무도 없습니다.
- 실패: 비누 거품이 그대로 굳었습니다. 찌르면 유리 소리가 납니다.

**벼리던 칼** `ch_blade` — 운동 DC 10 · 칸 133,100 · 뜰 옆 집 2 · `data/maps/calledan.json:11`

- 성공: 칼날에 이름을 새기다 말았습니다. '카스에게'까지입니다. 불꽃 몇 개가 모루 위에 떠 있어서 손으로 헤치고 봐야 합니다.
- 실패: 아직 벌건 칼입니다. 가까이 가면 뺨이 뜨겁습니다.

**집집마다 적은 종이** `ch_porter_list` — 조사 DC 10 · 칸 147,100 · 뜰 옆 집 3 · `data/maps/calledan.json:11`

- 성공: 집집마다 사람 수와 '창문 닫음', '촛불 끔', '아이 이불 덮어 줌' 같은 말이 적혀 있습니다. 서른여섯 집입니다. 굳은 사람은 추위를 모르는데도요.
- 실패: 깨알 같은 글씨로 집 이름을 적은 종이입니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `ca_clay_chest` | 상자·담긴 물건(잠김) | 집 지키는 흙 사람 | 85,119 | 잠김 DC 20<br>안에 든 것: [구조물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_construct_slaying) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×250, [부목 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#splint_armor) ×1<br>내구 12 · AC 15 | `822` |
| `ca_forge_chest` | 상자·담긴 물건(잠김) | 꺼지지 않는 대장간 | 83,43 | 잠김 DC 20<br>안에 든 것: [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×260, [정확의 기름](../07_Item_and_Equipment_Database/item_gear.md#oil_of_accuracy) ×1, [전쟁 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#warhammer) ×1<br>내구 12 · AC 15 | `823` |
| `ca_knights_chest` | 상자·담긴 물건(잠김) | 명령을 못 들은 부대 | 138,41 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×230, [중쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#heavy_crossbow) ×1, [판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#plate_armor) ×1, [소고기 통구이](../07_Item_and_Equipment_Database/item_food.md#roast_beef_joint) ×2<br>내구 12 · AC 15 | `824` |
| `ca_devil_chest` | 상자·담긴 물건(잠김) | 등 꺼진 뒷마당 | 150,30 | 잠김 DC 20<br>안에 든 것: [악마 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fiend_slaying) ×3, [사슬 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#chain_mail) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×380, [주문 두루마리: 화염 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flame_strike) ×1<br>내구 12 · AC 15 | `825` |
| `fest_torch_a` | 장치 | 축제 거리 | 30,66 | 판정 손재주 DC 10<br>작동 → 빛 fest_torch_a<br>내구 20 · AC 19 | `827` |
| `fest_torch_b` | 장치 | 축제 거리 | 27,75 | 판정 손재주 DC 10<br>작동 → 빛 fest_torch_b<br>내구 20 · AC 19 | `845` |
| `fest_torch_c` | 장치 | 축제 거리 | 30,84 | 판정 손재주 DC 10<br>작동 → 빛 fest_torch_c<br>내구 20 · AC 19 | `863` |
| `fest_torch_d` | 장치 | 축제 거리 | 27,93 | 판정 손재주 DC 10<br>작동 → 빛 fest_torch_d<br>내구 20 · AC 19 | `881` |
| `gate_lamp_a` | 장치 | 해시계탑 정문 광장 | 118,63 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_a<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_a` 켬<br>내구 20 · AC 19 | `899` |
| `gate_lamp_b` | 장치 | 해시계탑 정문 광장 | 117,74 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_b<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_b` 켬<br>내구 20 · AC 19 | `924` |
| `gate_lamp_c` | 장치 | 해시계탑 정문 광장 | 119,85 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_c<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_c` 켬<br>내구 20 · AC 19 | `949` |
| `gate_lamp_d` | 장치 | 해시계탑 정문 광장 | 128,88 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_d<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_d` 켬<br>내구 20 · AC 19 | `974` |
| `gate_lamp_e` | 장치 | 해시계탑 정문 광장 | 139,88 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_e<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_e` 켬<br>내구 20 · AC 19 | `999` |
| `gate_lamp_f` | 장치 | 해시계탑 정문 광장 | 148,82 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_f<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_f` 켬<br>내구 20 · AC 19 | `1024` |
| `gate_lamp_g` | 장치 | 해시계탑 정문 광장 | 148,66 | 판정 손재주 DC 12<br>작동 → 빛 gate_lamp_g<br>작동 → vanish long_shadow<br>작동 → 깃발 `lamplighter_remembers` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → note {"en": "The Lamplighter lowers his lamp", "ko": "점등인이 등을 내려놓았습니다"} · 세력 진정 gate_lamp · 조건 `lamplighter_remembers`<br>작동 → 깃발 `gate_open` 켬(gate_lamps 7.0개를 모두 하면)<br>작동 → 깃발 `ca_lit_g` 켬<br>내구 20 · AC 19 | `1049` |
| `obs_board_a` | 장치 | 천문원 구역 | 106,29 | 쓸 수 있는 조건: [동행: isern] 그리고 `isern_memory_restored`<br>판정 비전학 DC 16<br>작동 → note {"en": "stops repeating the spell and turns away", "ko": "같은 주문을 멈추고 돌아섰습니다"} · vanish dusk_mage<br>내구 12 · AC 12 | `1074` |
| `obs_board_b` | 장치 | 천문원 구역 | 119,29 | 쓸 수 있는 조건: [동행: isern] 그리고 `isern_memory_restored`<br>판정 비전학 DC 16<br>작동 → note {"en": "stops repeating the spell and turns away", "ko": "같은 주문을 멈추고 돌아섰습니다"} · vanish dusk_mage<br>내구 12 · AC 12 | `1093` |
| `obs_board_c` | 장치 | 천문원 구역 | 112,36 | 쓸 수 있는 조건: [동행: isern] 그리고 `isern_memory_restored`<br>판정 비전학 DC 16<br>작동 → note {"en": "stops repeating the spell and turns away", "ko": "같은 주문을 멈추고 돌아섰습니다"} · vanish dusk_mage<br>내구 12 · AC 12 | `1112` |
| `obs_board_d` | 장치 | 천문원 구역 | 107,39 | 쓸 수 있는 조건: [동행: isern] 그리고 `isern_memory_restored`<br>판정 비전학 DC 16<br>작동 → note {"en": "stops repeating the spell and turns away", "ko": "같은 주문을 멈추고 돌아섰습니다"} · vanish dusk_mage<br>내구 12 · AC 12 | `1131` |
| `obs_board_e` | 장치 | 천문원 구역 | 118,39 | 쓸 수 있는 조건: [동행: isern] 그리고 `isern_memory_restored`<br>판정 비전학 DC 16<br>작동 → note {"en": "stops repeating the spell and turns away", "ko": "같은 주문을 멈추고 돌아섰습니다"} · vanish dusk_mage<br>내구 12 · AC 12 | `1150` |
| `gate_crate` | 상자·담긴 물건 | 칼레단 성문 마당 | 21,122 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14, [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) ×5, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×4<br>내구 8 · AC 15 | `1168` |
| `alley_crate` | 상자·담긴 물건 | 구역 밖 | 52,83 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×38, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 8 · AC 15 | `1169` |
| `alley_chest` | 상자·담긴 물건(잠김) | 구역 밖 | 52,70 | 잠김 DC 15<br>안에 든 것: [여러 표적 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_many_targets) ×4, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×165, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>정해진 전리품: [은빛 혀의 모자](../07_Item_and_Equipment_Database/magic_accessories.md#silver_tongue_hat)<br>내구 12 · AC 15 | `1172` |
| `garden_chest` | 상자·담긴 물건(잠김) | 왕비의 뜰 | 104,125 | 잠김 DC 15<br>안에 든 것: [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×150, [주문 두루마리: 소생](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_revivify) ×1<br>정해진 전리품: [엮인 비전의 로브](../07_Item_and_Equipment_Database/magic_armor.md#robe_of_woven_arcana)<br>내구 12 · AC 15 | `1184` |
| `gate_plaza_crate` | 상자·담긴 물건 | 해시계탑 정문 광장 | 151,90 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2<br>내구 8 · AC 15 | `1194` |
| `inn_stores` | 상자·담긴 물건 | 여관 '느린 해' | 22,108 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×3, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×4<br>내구 8 · AC 15 | `11` |
| `inn_guest_chest` | 상자·담긴 물건(잠김) | 여관 2층 | 217,10 | 잠김 DC 15<br>안에 든 것: [경계의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_vigilance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 12 · AC 15 | `11` |
| `west_stores` | 상자·담긴 물건 | (이름 없는 구역 `tower_foot`) | 11,44 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×26, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×3, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 8 · AC 15 | `11` |
| `west_shutter_a` | 장치 | (이름 없는 구역 `west_tower`) | 213,27 | 판정 손재주 DC 12<br>작동 → 빛 west_light_b<br>내구 15 · AC 15 | `11` |
| `west_shutter_b` | 장치 | (이름 없는 구역 `west_tower`) | 209,31 | 판정 손재주 DC 12<br>작동 → 빛 west_light_a<br>내구 15 · AC 15 | `11` |
| `west_shutter_c` | 장치 | (이름 없는 구역 `west_tower`) | 211,34 | 판정 손재주 DC 12<br>작동 → 빛 west_light_c<br>내구 15 · AC 15 | `11` |
| `teven_chest` | 상자·담긴 물건(잠김) | 테반의 방 | 205,56 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×210, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [주문 두루마리: 냉기 분사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cone_of_cold) ×1, [주문 두루마리: 상급 투명](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_invisibility) ×1<br>내구 12 · AC 15 | `11` |
| `archive_strongbox` | 상자·담긴 물건(잠김) | 왕립 서고 | 106,14 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×240, [학자의 띠](../07_Item_and_Equipment_Database/magic_accessories.md#scholars_band) ×1, [주문 두루마리: 추방](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_banishment) ×1, [주문 두루마리: 화염구](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fireball) ×2<br>내구 12 · AC 15 | `11` |
| `librarian_chest` | 상자·담긴 물건(잠김) | 서고 2층 서가 | 219,107 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×130, [주문 두루마리: 차원문](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_dimension_door) ×1, [주문 두루마리: 상급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_restoration) ×1<br>내구 12 · AC 15 | `11` |
| `water_stores` | 상자·담긴 물건 | (이름 없는 구역 `water_office`) | 90,100 | 안에 든 것: [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×31, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×4<br>내구 8 · AC 15 | `11` |
| `sewer_pack` | 상자·담긴 물건 | 칼레단 하수로 | 215,132 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×64, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [주문 두루마리: 햇빛](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_daylight) ×1<br>내구 8 · AC 15 | `11` |
| `float_chest` | 상자·담긴 물건(잠김) | 축제 수레 속 | 252,4 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×130, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2<br>내구 12 · AC 15 | `11` |
| `roof_chest` | 상자·담긴 물건(잠김) | 지붕 길 | 278,27 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×220, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [주문 두루마리: 안개 걸음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_misty_step) ×1<br>내구 12 · AC 15 | `11` |
| `ch_weaver_chest` | 상자·담긴 물건(잠김) | 성문 남서 집 | 11,124 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×22<br>내구 12 · AC 15 | `11` |
| `ch_supper_shelf` | 상자·담긴 물건 | 성문 남동 집 | 49,121 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×1, [시큼한 빵](../07_Item_and_Equipment_Database/item_food.md#sourdough_bread) ×2<br>내구 12 · AC 15 | `11` |
| `ch_manor_box` | 상자·담긴 물건(잠김) | 축제 거리 서 1 | 19,68 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×64, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `11` |
| `ch_bakery_shelf` | 상자·담긴 물건 | 축제 거리 서 2 | 18,84 | 안에 든 것: [산딸기 타르트](../07_Item_and_Equipment_Database/item_food.md#berry_tart) ×1, [버터 빵](../07_Item_and_Equipment_Database/item_food.md#butter_bun) ×3<br>내구 12 · AC 15 | `11` |
| `ch_carpenter_box` | 상자·담긴 물건 | 축제 거리 서 3 | 17,97 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12, [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) ×1<br>내구 12 · AC 15 | `11` |
| `ch_barber_till` | 상자·담긴 물건 | 축제 거리 동 1 | 48,69 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×31<br>내구 12 · AC 15 | `11` |
| `ch_singer_case` | 상자·담긴 물건(잠김) | 축제 거리 동 2 | 42,82 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×45, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `11` |
| `ch_gran_jar` | 상자·담긴 물건 | 축제 거리 동 3 | 47,92 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×9, [손수 구운 쿠키](../07_Item_and_Equipment_Database/item_food.md#homemade_cookies) ×2<br>내구 12 · AC 15 | `11` |
| `ch_clerk_box` | 상자·담긴 물건(잠김) | 왕의 길 북 1 | 37,42 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×58, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>내구 12 · AC 15 | `11` |
| `ch_dowry` | 상자·담긴 물건(잠김) | 왕의 길 북 2 | 46,42 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90<br>내구 12 · AC 15 | `11` |
| `ch_palace_coffer` | 상자·담긴 물건(잠김) | 옛 왕궁 앞채 | 86,36 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×160, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 12 · AC 15 | `11` |
| `ch_tax_box` | 상자·담긴 물건(잠김) | 북쪽 관청 1 | 72,16 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120<br>내구 12 · AC 15 | `11` |
| `ch_court_shelf` | 상자·담긴 물건(잠김) | 북쪽 관청 2 | 82,16 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [주문 두루마리: 마력탄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_magic_missile) ×1<br>내구 12 · AC 15 | `11` |
| `ch_star_box` | 상자·담긴 물건(잠김) | 천문원 탑 | 135,14 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×55, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>내구 12 · AC 15 | `11` |
| `ch_vestry` | 상자·담긴 물건(잠김) | 북동 관청 | 149,14 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×24, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×2<br>내구 12 · AC 15 | `11` |
| `ch_apoth_drawer` | 상자·담긴 물건(잠김) | 왕의 길 모퉁이 | 101,52 | 잠김 DC 15<br>안에 든 것: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>내구 12 · AC 15 | `11` |
| `ch_printer_till` | 상자·담긴 물건(잠김) | 광장 동남 집 | 107,80 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×38<br>내구 12 · AC 15 | `11` |
| `ch_hein_pantry` | 상자·담긴 물건 | 남쪽 거리 집 1 | 59,114 | 안에 든 것: [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) ×1, [연어 파이](../07_Item_and_Equipment_Database/item_food.md#salmon_pie) ×1<br>내구 12 · AC 15 | `11` |
| `ch_tavern_till` | 상자·담긴 물건(잠김) | 집 지키는 흙 사람 | 86,114 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×52, [흑맥주 스튜](../07_Item_and_Equipment_Database/item_food.md#stout_stew) ×1<br>내구 12 · AC 15 | `11` |
| `ch_washer_box` | 상자·담긴 물건 | 뜰 옆 집 1 | 120,99 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14<br>내구 12 · AC 15 | `11` |
| `ch_armorer_chest` | 상자·담긴 물건(잠김) | 뜰 옆 집 2 | 138,99 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×30, [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) ×1<br>내구 12 · AC 15 | `11` |
| `ch_porter_crate` | 상자·담긴 물건 | 뜰 옆 집 3 | 150,99 | 안에 든 것: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1, [채소 수프](../07_Item_and_Equipment_Database/item_food.md#vegetable_soup) ×2<br>내구 12 · AC 15 | `11` |

그 밖에 부술 수 있기만 한 물체 3개(목록은 maps.json).

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 수레 밑으로 기어 들어가기 | 수레 밖으로 나가기 | hatch | 축제 거리 30,61 | 축제 수레 속 247,4 | 항상 |
| 다락 창으로 지붕에 나가기 | 창으로 들어가기 | 사다리 | 여관 2층 211,2 | 지붕 길 251,59 | 항상 |
| 사다리로 지붕에 오르기 | 왕의 길로 내려가기 | 사다리 | 구역 밖 17,62 | 지붕 길 250,21 | 항상 |
| 밧줄 타고 지붕에 오르기 | 밧줄 타고 뒷골목으로 내려가기 | 밧줄 | 구역 밖 51,79 | 지붕 길 283,38 | 이쪽 끝에서만 열 수 있음 → [`ca_roof_rope`](../10_World_State_and_Flags/flags_abc.md#ca_roof_rope)<br>막힌 쪽 글: 「밧줄이 지붕 위에 감겨 있습니다. 누가 위에서 풀어 주어야 내려올 겁니다.」<br>열릴 때: 「」 |
| 사다리로 지붕에 오르기 | 물가 길로 내려가기 | 사다리 | 구역 밖 60,87 | 지붕 길 295,43 | 항상 |
| 거룻배를 밀어 건너기 | 거룻배를 밀어 건너기 | 계단 | 구역 밖 52,99 | 구역 밖 92,95 | 항상 |
| 거룻배를 밀어 건너기 | 거룻배를 밀어 건너기 | 계단 | 구역 밖 94,99 | 구역 밖 100,73 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 여관 '느린 해' 10,105 | 여관 2층 205,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `tower_foot`) 21,39 | (이름 없는 구역 `west_tower`) 215,26 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `west_tower`) 205,34 | 테반의 방 205,58 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 테반의 방 215,50 | 서쪽 망루 꼭대기 215,74 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `archive_hall`) 105,21 | 서고 2층 서가 205,106 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 칼레단 하수로 205,123 | (이름 없는 구역 `water_office`) 65,100 | 항상 |

## 숨은 것과 함정

- 함정 `festival_powder` 칸 26,80 — 발견 DC 15, 해체 DC 15, 내성 민첩 DC 15, 5d6 fire
- 함정 `quarter_ward` 칸 111,30 — 발견 DC 16, 해체 DC 16, 내성 지혜 DC 15, 5d6 force
- 한쪽에서만 열리는 지름길: 밧줄 타고 지붕에 오르기
- 판정으로만 드러나는 단서: 탑 마당의 마른 우물(감지 DC 12) → `lg_knock`
- 판정으로만 드러나는 단서: 열린 지하 계단(감지 DC 12) → `nl_track_seen`
- 판정으로만 드러나는 단서: 숙박부(역사 DC 8) → `lc_book`
- 판정으로만 드러나는 단서: 이름의 책(역사 DC 12) → `read_book_of_names`
- 판정으로만 드러나는 단서: 하수로 도면(생존 DC 15) → `sewer_way_found`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`march_lamp_1`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_1) | 장치 | {"link": {"do": "on", "light": "march_lamp_1"}} | `data/maps/calledan.json:798` |
| 깃발이 켜지면 [`march_lamp_2`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_2) | 장치 | {"link": {"do": "on", "light": "march_lamp_2"}} | `data/maps/calledan.json:799` |
| 깃발이 켜지면 [`march_lamp_3`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_3) | 장치 | {"link": {"do": "on", "light": "march_lamp_3"}} | `data/maps/calledan.json:800` |
| 깃발이 켜지면 [`march_lamp_4`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_4) | 장치 | {"link": {"do": "on", "light": "march_lamp_4"}} | `data/maps/calledan.json:801` |
| 깃발이 켜지면 [`march_lamp_5`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_5) | 장치 | {"link": {"do": "on", "light": "march_lamp_5"}} | `data/maps/calledan.json:802` |
| 깃발이 켜지면 [`march_lamp_6`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_6) | 장치 | {"link": {"do": "on", "light": "march_lamp_6"}} | `data/maps/calledan.json:803` |
| 깃발이 켜지면 [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept) | break | {"object": "tower_rubble"} | `data/maps/calledan.json:804` |
| 깃발이 켜지면 [`sewer_way_found`](../10_World_State_and_Flags/flags_stuv.md#sewer_way_found) | 지도 표시 | 해시계탑 지하 {"cell": [229.0, 134.0]} | `data/maps/calledan.json:805` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `bell_6` | 맵 전체의 빛·색이 바뀜 |
| (`act3_alone` 또는 `act3_with_ashcloak` 또는 `act3_with_house`) | 맵 전체의 빛·색이 바뀜, 소리 `far_bell` |
| `march_lamp_1` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 |
| `march_lamp_2` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 |
| `march_lamp_3` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 |
| `march_lamp_4` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 |
| `march_lamp_5` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 |
| `march_lamp_6` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 |
| `ca_lit_a` | 칸 [113, 57, 17, 17]의 빛·색이 바뀜 |
| `ca_lit_b` | 칸 [113, 66, 17, 17]의 빛·색이 바뀜 |
| `ca_lit_c` | 칸 [113, 77, 17, 17]의 빛·색이 바뀜 |
| `ca_lit_d` | 칸 [120, 80, 17, 17]의 빛·색이 바뀜 |
| `ca_lit_e` | 칸 [131, 80, 17, 17]의 빛·색이 바뀜 |
| `ca_lit_f` | 칸 [140, 74, 17, 17]의 빛·색이 바뀜 |
| `ca_lit_g` | 칸 [140, 58, 17, 17]의 빛·색이 바뀜 |
| `gate_open` | 칸 [113, 57, 41, 37]의 빛·색이 바뀜 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 나타남: 할다 ×2; 사라짐: 오렐 수사; 사라짐: 늦게 온 상인 |
| [`act3_alone`](../10_World_State_and_Flags/flags_abc.md#act3_alone) | 나타남: 다리야; 나타남: 장터에서 온 빚꾼 |
| [`act3_with_ashcloak`](../10_World_State_and_Flags/flags_abc.md#act3_with_ashcloak) | 사라짐: 마로크 엘스; 사라짐: 재망토 기사 ×3; 나타남: 재망토 기사 ×4; 나타남: 다리야; 나타남: 장터에서 온 빚꾼 |
| [`act3_with_house`](../10_World_State_and_Flags/flags_abc.md#act3_with_house) | 사라짐: 원장 세레이 담; 사라짐: 저녁의 집 수사 ×4; 나타남: 다리야; 나타남: 장터에서 온 빚꾼 |
| [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) | 나타남: 마로크 엘스 |
| [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) | 나타남: 재망토 기사 ×4; 사라짐: 원장 세레이 담; 사라짐: 저녁의 집 수사 ×2; 사라짐: 황혼 물든 마법사 ×3 |
| [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5) | 나타남: 할다 |
| [`db_oda_covered`](../10_World_State_and_Flags/flags_def.md#db_oda_covered) | 나타남: 베 짜는 레나 |
| [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) | 사라짐: 다리야 ×2; 사라짐: 장터에서 온 빚꾼 ×2 |
| [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel) | 사라짐: 수금 수사 페넬 |
| [`dead_halda`](../10_World_State_and_Flags/flags_def.md#dead_halda) | 사라짐: 할다 |
| [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel) | 사라짐: 재망토 하벨 |
| [`dead_marok`](../10_World_State_and_Flags/flags_def.md#dead_marok) | 사라짐: 마로크 엘스 |
| [`dead_odric`](../10_World_State_and_Flags/flags_def.md#dead_odric) | 사라짐: 오드릭 바르탄 |
| [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel) | 사라짐: 오렐 수사; 나타남: 늦게 온 상인 |
| [`dead_osrel`](../10_World_State_and_Flags/flags_def.md#dead_osrel) | 사라짐: 부원장 오스렐 |
| [`dead_renna`](../10_World_State_and_Flags/flags_def.md#dead_renna) | 사라짐: 베 짜는 레나 |
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | 사라짐: 원장 세레이 담 ×2 |
| [`debt_forged`](../10_World_State_and_Flags/flags_def.md#debt_forged) | 나타남: 수금 수사 페넬 |
| [`debt_shifted_to_odric`](../10_World_State_and_Flags/flags_def.md#debt_shifted_to_odric) | 나타남: 수금 수사 페넬 |
| [`fenel_closed`](../10_World_State_and_Flags/flags_def.md#fenel_closed) | 사라짐: 수금 수사 페넬 |
| [`fenel_trail_1`](../10_World_State_and_Flags/flags_def.md#fenel_trail_1) | 나타남: 수금 수사 페넬 |
| [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) | 나타남: 수금 수사 페넬 |
| [`fest_march_done`](../10_World_State_and_Flags/flags_def.md#fest_march_done) | 사라짐: 등을 든 사람 ×6 |
| [`first_anchor_cut`](../10_World_State_and_Flags/flags_def.md#first_anchor_cut) | 사라짐: 테반 루크; 사라짐: 장면 인물 teven_beam; 나타남: 장면 인물 teven_rest |
| [`gate_open`](../10_World_State_and_Flags/flags_ghij.md#gate_open) | 사라짐: 늘어진 그림자 ×4 |
| [`gd_out_mira`](../10_World_State_and_Flags/flags_ghij.md#gd_out_mira) | 나타남: 미라; 나타남: 장면 인물 gd_toby |
| [`gd_out_osk`](../10_World_State_and_Flags/flags_ghij.md#gd_out_osk) | 나타남: 오스크의 손녀 |
| [`gd_out_teo`](../10_World_State_and_Flags/flags_ghij.md#gd_out_teo) | 나타남: 테오 |
| [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) | 나타남: 쉼터에서 깨어난 이 ×3; 나타남: 쉼터에서 깨어난 노인; 나타남: 원장 세레이 담; 나타남: 저녁의 집 수사 ×2; 사라짐: 황혼 물든 마법사 ×3 |
| [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given) | 사라짐: 젊은 수사 |
| [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected) | 나타남: 원장 세레이 담 |
| [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) | 나타남: 원장 세레이 담; 나타남: 젊은 수사 |
| [`lamplighter_remembers`](../10_World_State_and_Flags/flags_klmn.md#lamplighter_remembers) | 사라짐: 장면 인물 vartan_bound_0; 사라짐: 장면 인물 vartan_bound_1; 사라짐: 장면 인물 vartan_bound_2; 사라짐: 장면 인물 vartan_bound_3; 사라짐: 장면 인물 vartan_bound_4; 사라짐: 장면 인물 vartan_bound_5; 사라짐: 장면 인물 vartan_bound_6; 사라짐: 장면 인물 vartan_bound_7 |
| [`leonic_opened_land`](../10_World_State_and_Flags/flags_klmn.md#leonic_opened_land) | 사라짐: 장면 인물 vartan_bound_0; 사라짐: 장면 인물 vartan_bound_1; 사라짐: 장면 인물 vartan_bound_2; 사라짐: 장면 인물 vartan_bound_3; 사라짐: 장면 인물 vartan_bound_4; 사라짐: 장면 인물 vartan_bound_5; 사라짐: 장면 인물 vartan_bound_6; 사라짐: 장면 인물 vartan_bound_7 |
| [`lg_fled`](../10_World_State_and_Flags/flags_klmn.md#lg_fled) | 사라짐: 등지기 베라 |
| [`lg_free_dorna`](../10_World_State_and_Flags/flags_klmn.md#lg_free_dorna) | 나타남: 서기 도르나 |
| [`lg_free_havel`](../10_World_State_and_Flags/flags_klmn.md#lg_free_havel) | 나타남: 재망토 하벨 |
| [`lg_free_miro`](../10_World_State_and_Flags/flags_klmn.md#lg_free_miro) | 나타남: 심부름꾼 미로 |
| [`lg_free_pavel`](../10_World_State_and_Flags/flags_klmn.md#lg_free_pavel) | 나타남: 빵장수 파벨 |
| [`lg_free_siena`](../10_World_State_and_Flags/flags_klmn.md#lg_free_siena) | 나타남: 노래꾼 시에나 |
| [`lg_free_vera`](../10_World_State_and_Flags/flags_klmn.md#lg_free_vera) | 나타남: 등지기 베라 |
| [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) | 나타남: 재망토 하벨; 나타남: 노래꾼 시에나; 나타남: 심부름꾼 미로; 나타남: 서기 도르나; 나타남: 등지기 베라; 나타남: 빵장수 파벨; 나타남: 판사 로엔 하스트 |
| [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) | 나타남: 판사 로엔 하스트 |
| [`lg_pavel_turned`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_turned) | 나타남: 빵장수 파벨 |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | 나타남: 다리야 ×2; 나타남: 장터에서 온 빚꾼 ×2 |
| [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) | 사라짐: 다리야 ×2; 사라짐: 장터에서 온 빚꾼 ×2 |
| [`march_lamp_1`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_1) | 나타남: 장면 인물 march_fig_1 |
| [`march_lamp_2`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_2) | 나타남: 장면 인물 march_fig_2 |
| [`march_lamp_3`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_3) | 나타남: 장면 인물 march_fig_3 |
| [`march_lamp_4`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_4) | 나타남: 장면 인물 march_fig_4 |
| [`march_lamp_5`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_5) | 나타남: 장면 인물 march_fig_5 |
| [`march_lamp_6`](../10_World_State_and_Flags/flags_klmn.md#march_lamp_6) | 나타남: 장면 인물 march_fig_6 |
| [`observatory_calmed`](../10_World_State_and_Flags/flags_opqr.md#observatory_calmed) | 나타남: 황혼 물든 마법사 ×3; 사라짐: 황혼 물든 마법사 ×5 |
| [`orel_letters_swapped`](../10_World_State_and_Flags/flags_opqr.md#orel_letters_swapped) | 사라짐: 저녁의 집 수사 |
| [`orso_given_to_house`](../10_World_State_and_Flags/flags_opqr.md#orso_given_to_house) | 나타남: 수금 수사 페넬 |
| [`renna_answered`](../10_World_State_and_Flags/flags_opqr.md#renna_answered) | 사라짐: 베 짜는 레나 |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | 사라짐: 테반 루크; 사라짐: 장면 인물 teven_beam |
| [`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel) | 나타남: 수금 수사 페넬 ×2 |
| [`square_blocked`](../10_World_State_and_Flags/flags_stuv.md#square_blocked) | 사라짐: 마로크 엘스; 사라짐: 재망토 기사 ×3; 사라짐: 원장 세레이 담; 사라짐: 저녁의 집 수사 ×2; 사라짐: 부원장 오스렐; 사라짐: 황혼 물든 마법사 ×2; 나타남: 다리야; 나타남: 장터에서 온 빚꾼; 사라짐: 젊은 수사; 사라짐: 빈집 도는 셉; 나타남: 재망토 기사 ×4; 나타남: 원장 세레이 담; 나타남: 저녁의 집 수사 ×2; 나타남: 황혼 물든 마법사 ×3 |
| [`square_passed`](../10_World_State_and_Flags/flags_stuv.md#square_passed) | 사라짐: 다리야; 사라짐: 장터에서 온 빚꾼; 나타남: 다리야; 나타남: 장터에서 온 빚꾼; 사라짐: 재망토 기사 ×4; 사라짐: 원장 세레이 담; 사라짐: 저녁의 집 수사 ×2; 사라짐: 황혼 물든 마법사 ×3 |

- 빠져나갈 수 있는 전투(구역 「축제 광장」, 세력 `square_foes`): 켜짐 square_passed 꺼짐 없음
- 함께 싸우는 아군: 세력 `ashcloak_ally`, 구역 「해시계탑 정문 광장」, 조건 `act3_with_ashcloak`
- 함께 싸우는 아군: 세력 `lm_debtors`, 구역 「해시계탑 정문 광장」, 조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)
- 함께 싸우는 아군: 세력 `lm_debtors`, 구역 「축제 광장」, 조건 `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [calledan_ally_knight](../04_Dialogue_Database/calledan_ally_knight.md) | 의 재망토 기사에게 말 걸기(칸 122,64) — `act3_with_ashcloak`; 의 재망토 기사에게 말 걸기(칸 122,68) — `act3_with_ashcloak`; 의 재망토 기사에게 말 걸기(칸 121,66) — `act3_with_ashcloak`; 의 재망토 기사에게 말 걸기(칸 120,69) — `act3_with_ashcloak` |
| 대화 | [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) | 구역 진입:  구역 「arrival_talk」(`arrival_talk`) |
| 대화 | [calledan_awakened](../04_Dialogue_Database/calledan_awakened.md) | 의 쉼터에서 깨어난 이에게 말 걸기(칸 26,122) — `house_kept_freed`; 의 쉼터에서 깨어난 이에게 말 걸기(칸 27,124) — `house_kept_freed`; 의 쉼터에서 깨어난 이에게 말 걸기(칸 25,120) — `house_kept_freed`; 의 쉼터에서 깨어난 노인에게 말 걸기(칸 19,113) — `house_kept_freed` |
| 대화 | [calledan_calm_mage](../04_Dialogue_Database/calledan_calm_mage.md) | 의 황혼 물든 마법사에게 말 걸기(칸 107,30) — `observatory_calmed`; 의 황혼 물든 마법사에게 말 걸기(칸 117,31) — `observatory_calmed`; 의 황혼 물든 마법사에게 말 걸기(칸 110,38) — `observatory_calmed` |
| 대화 | [calledan_factions](../04_Dialogue_Database/calledan_factions.md) | 구역 진입:  구역 「축제 광장」(`square`) |
| 대화 | [calledan_fence](../04_Dialogue_Database/calledan_fence.md) | 의 루카에게 말 걸기(칸 51,72) |
| 대화 | [calledan_halda](../04_Dialogue_Database/calledan_halda.md) | 의 할다에게 말 걸기(칸 58,78) — `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`) |
| 대화 | [calledan_house_asks](../04_Dialogue_Database/calledan_house_asks.md) | 의 젊은 수사에게 말 걸기(칸 92,74) — `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [calledan_inn_halda](../04_Dialogue_Database/calledan_inn_halda.md) | 의 할다에게 말 걸기(칸 13,112) — `act1_refugees_saved` |
| 대화 | [calledan_inn_merchant](../04_Dialogue_Database/calledan_inn_merchant.md) | 의 늦게 온 상인에게 말 걸기(칸 13,112) — 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel` |
| 대화 | [calledan_inn_orel](../04_Dialogue_Database/calledan_inn_orel.md) | 의 오렐 수사에게 말 걸기(칸 13,112) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`) |
| 대화 | [calledan_odric](../04_Dialogue_Database/calledan_odric.md) | 의 오드릭 바르탄에게 말 걸기(칸 139,63) — 꺼짐(`dead_odric`) |
| 대화 | [calledan_renna](../04_Dialogue_Database/calledan_renna.md) | 의 베 짜는 레나에게 말 걸기(칸 66,80) — `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`) |
| 대화 | [fenel_last](../04_Dialogue_Database/fenel_last.md) | 의 수금 수사 페넬에게 말 걸기(칸 66,75) — (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) |
| 대화 | [first_anchor](../04_Dialogue_Database/first_anchor.md) | 의 테반 루크에게 말 걸기(칸 209,78) — 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) |
| 대화 | [gd_mira](../04_Dialogue_Database/gd_mira.md) | 의 미라에게 말 걸기(칸 34,121) — `gd_out_mira`; 그 자리의 사람에게 말 걸기(칸 33,121) — `gd_out_mira` |
| 대화 | [gd_osk](../04_Dialogue_Database/gd_osk.md) | 의 오스크의 손녀에게 말 걸기(칸 22,125) — `gd_out_osk` |
| 대화 | [gd_teo](../04_Dialogue_Database/gd_teo.md) | 의 테오에게 말 걸기(칸 36,126) — `gd_out_teo` |
| 대화 | [gnomon_gate](../04_Dialogue_Database/gnomon_gate.md) | 의 점등인 카일렌 모르에게 말 걸기(칸 133,64); 구역 진입:  구역 「lamp_front」(`lamp_front`) · 필요한 인물 `lamplighter` · 조건이 맞는 동안 되풀이 — 꺼짐(`gate_open`) |
| 대화 | [lg_after](../04_Dialogue_Database/lg_after.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 6 — `lg_gate_up` 그리고 꺼짐(`lg_home`) |
| 대화 | [lg_face_dorna](../04_Dialogue_Database/lg_face_dorna.md) | 의 서기 도르나에게 말 걸기(칸 87,80) — `lg_home` 그리고 `lg_free_dorna` |
| 대화 | [lg_face_havel](../04_Dialogue_Database/lg_face_havel.md) | 의 재망토 하벨에게 말 걸기(칸 67,79) — `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) |
| 대화 | [lg_face_miro](../04_Dialogue_Database/lg_face_miro.md) | 의 심부름꾼 미로에게 말 걸기(칸 62,78) — `lg_home` 그리고 `lg_free_miro` |
| 대화 | [lg_face_pavel](../04_Dialogue_Database/lg_face_pavel.md) | 의 빵장수 파벨에게 말 걸기(칸 90,78) — `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned` |
| 대화 | [lg_face_roen](../04_Dialogue_Database/lg_face_roen.md) | 의 판사 로엔 하스트에게 말 걸기(칸 76,81) — `lg_home` 그리고 `lg_judge_free` |
| 대화 | [lg_face_siena](../04_Dialogue_Database/lg_face_siena.md) | 의 노래꾼 시에나에게 말 걸기(칸 72,81) — `lg_home` 그리고 `lg_free_siena` |
| 대화 | [lg_face_vera](../04_Dialogue_Database/lg_face_vera.md) | 의 등지기 베라에게 말 걸기(칸 84,81) — `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`) |
| 대화 | [lg_well](../04_Dialogue_Database/lg_well.md) | 구역 진입:  구역 「west_gate_tower_yard」(`west_gate_tower_yard`) — 꺼짐(`lg_gate_up`) |
| 대화 | [lm_dariya_calledan](../04_Dialogue_Database/lm_dariya_calledan.md) | 의 다리야에게 말 걸기(칸 70,77) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); 의 장터에서 온 빚꾼에게 말 걸기(칸 78,78) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`); 의 다리야에게 말 걸기(칸 119,72) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`); 의 장터에서 온 빚꾼에게 말 걸기(칸 118,74) — `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 (`act3_with_ashcloak` 또는 `act3_with_house` 또는 `act3_alone` 또는 `square_passed`) |
| 대화 | [orso_mother](../04_Dialogue_Database/orso_mother.md) | 구역 진입:  구역 「orso_mother_spot」(`orso_mother_spot`) — [동행: orso] |
| 대화 | [sq_corbin](../04_Dialogue_Database/sq_corbin.md) | 의 코빈에게 말 걸기(칸 40,107) |
| 대화 | [sq_feren](../04_Dialogue_Database/sq_feren.md) | 의 페렌에게 말 걸기(칸 44,107) |
| 대화 | [sq_gatekeeper](../04_Dialogue_Database/sq_gatekeeper.md) | 의 이름 없는 문지기에게 말 걸기(칸 48,107) |
| 대화 | [sq_haslow](../04_Dialogue_Database/sq_haslow.md) | 의 하슬로에게 말 걸기(칸 41,105) |
| 대화 | [sq_selma](../04_Dialogue_Database/sq_selma.md) | 의 눈먼 셀마에게 말 걸기(칸 46,102) |
| 대화 | [st_bound_land_a](../04_Dialogue_Database/st_bound_land_a.md) | 그 자리의 사람에게 말 걸기(칸 142,62) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`); 그 자리의 사람에게 말 걸기(칸 144,64) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| 대화 | [st_bound_land_b](../04_Dialogue_Database/st_bound_land_b.md) | 그 자리의 사람에게 말 걸기(칸 143,63) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`); 그 자리의 사람에게 말 걸기(칸 143,65) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| 대화 | [st_bound_land_c](../04_Dialogue_Database/st_bound_land_c.md) | 그 자리의 사람에게 말 걸기(칸 144,62) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`); 그 자리의 사람에게 말 걸기(칸 145,65) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| 대화 | [st_bound_land_d](../04_Dialogue_Database/st_bound_land_d.md) | 그 자리의 사람에게 말 걸기(칸 145,63) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`); 그 자리의 사람에게 말 걸기(칸 142,64) — 꺼짐(`leonic_opened_land`) 그리고 꺼짐(`lamplighter_remembers`) |
| 대화 | [st_gate_brother_a](../04_Dialogue_Database/st_gate_brother_a.md) | 의 저녁의 집 수사에게 말 걸기(칸 138,60) — 꺼짐(`act3_with_house`) |
| 대화 | [st_gate_brother_b](../04_Dialogue_Database/st_gate_brother_b.md) | 의 저녁의 집 수사에게 말 걸기(칸 140,60) — 꺼짐(`act3_with_house`) |
| 대화 | [st_gate_shade](../04_Dialogue_Database/st_gate_shade.md) | 의 늘어진 그림자에게 말 걸기(칸 125,69) — 꺼짐(`gate_open`); 의 늘어진 그림자에게 말 걸기(칸 127,74) — 꺼짐(`gate_open`) |
| 대화 | [st_gate_shade_b](../04_Dialogue_Database/st_gate_shade_b.md) | 의 늘어진 그림자에게 말 걸기(칸 138,74) — 꺼짐(`gate_open`); 의 늘어진 그림자에게 말 걸기(칸 141,69) — 꺼짐(`gate_open`) |
| 대화 | [st_last_march](../04_Dialogue_Database/st_last_march.md) | 의 등을 든 사람에게 말 걸기(칸 31,98) — 꺼짐(`fest_march_done`); 의 등을 든 사람에게 말 걸기(칸 31,100) — 꺼짐(`fest_march_done`); 의 등을 든 사람에게 말 걸기(칸 31,102) — 꺼짐(`fest_march_done`); 의 등을 든 사람에게 말 걸기(칸 30,104) — 꺼짐(`fest_march_done`); 의 등을 든 사람에게 말 걸기(칸 30,106) — 꺼짐(`fest_march_done`); 의 등을 든 사람에게 말 걸기(칸 30,108) — 꺼짐(`fest_march_done`) |
| 대화 | [st_last_march_square](../04_Dialogue_Database/st_last_march_square.md) | 그 자리의 사람에게 말 걸기(칸 68,63) — `march_lamp_1`; 그 자리의 사람에게 말 걸기(칸 71,62) — `march_lamp_2`; 그 자리의 사람에게 말 걸기(칸 80,62) — `march_lamp_3`; 그 자리의 사람에게 말 걸기(칸 83,63) — `march_lamp_4`; 그 자리의 사람에게 말 걸기(칸 70,65) — `march_lamp_5`; 그 자리의 사람에게 말 걸기(칸 81,65) — `march_lamp_6` |
| 대화 | [st_looter](../04_Dialogue_Database/st_looter.md) | 의 빈집 도는 셉에게 말 걸기(칸 16,69) — 꺼짐(`square_blocked`) |
| 대화 | [st_marok_square](../04_Dialogue_Database/st_marok_square.md) | 의 마로크 엘스에게 말 걸기(칸 63,70) — `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_namer](../04_Dialogue_Database/st_namer.md) | 의 이름을 적는 도렌에게 말 걸기(칸 76,39) |
| 대화 | [st_osrel_square](../04_Dialogue_Database/st_osrel_square.md) | 의 부원장 오스렐에게 말 걸기(칸 76,75) — 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_porter](../04_Dialogue_Database/st_porter.md) | 의 문 닫아 주는 앤에게 말 걸기(칸 149,100) |
| 대화 | [st_returned_son](../04_Dialogue_Database/st_returned_son.md) | 의 돌아온 아들 하인에게 말 걸기(칸 64,116) |
| 대화 | [st_serei_square](../04_Dialogue_Database/st_serei_square.md) | 의 원장 세레이 담에게 말 걸기(칸 88,68) — (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_square_brother_a](../04_Dialogue_Database/st_square_brother_a.md) | 의 저녁의 집 수사에게 말 걸기(칸 89,66) — 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_square_brother_b](../04_Dialogue_Database/st_square_brother_b.md) | 의 저녁의 집 수사에게 말 걸기(칸 89,70) — 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) 그리고 꺼짐(`orel_letters_swapped`) |
| 대화 | [st_square_knight_a](../04_Dialogue_Database/st_square_knight_a.md) | 의 재망토 기사에게 말 걸기(칸 62,68) — 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_square_knight_b](../04_Dialogue_Database/st_square_knight_b.md) | 의 재망토 기사에게 말 걸기(칸 62,72) — 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_square_knight_c](../04_Dialogue_Database/st_square_knight_c.md) | 의 재망토 기사에게 말 걸기(칸 64,73) — 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| 대화 | [st_square_mage_a](../04_Dialogue_Database/st_square_mage_a.md) | 의 황혼 물든 마법사에게 말 걸기(칸 72,77) — 꺼짐(`square_blocked`) |
| 대화 | [st_square_mage_b](../04_Dialogue_Database/st_square_mage_b.md) | 의 황혼 물든 마법사에게 말 걸기(칸 80,76) — 꺼짐(`square_blocked`) |
| 컷신 | [calledan_arrive](../06_Event_Database/cutscenes.md#calledan_arrive) | {"arrive": true} |
| 컷신 | [calledan_gate](../06_Event_Database/cutscenes.md#calledan_gate) | {"zone": "gate_square"} — 꺼짐(`gate_open`) 그리고 꺼짐(`lamplighter_remembers`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [등불 값](../05_Quest_Database/cq_leonic.md) | 퀘스트 단계 lamp_out (완료), 퀘스트 단계 lord (완료), 퀘스트 단계 son (완료) |
| [입장료](../05_Quest_Database/cq_orso.md) | 퀘스트 단계 ring (완료), 퀘스트 단계 sang (완료) |
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | 퀘스트 단계 end_alone (완료), 퀘스트 단계 end_house (완료), 퀘스트 단계 end_marok_dead (완료), 퀘스트 단계 together (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | 퀘스트 단계 ashcloak, 퀘스트 단계 calmed, 퀘스트 단계 house, 퀘스트 단계 lamp, 퀘스트 단계 square |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | 퀘스트 단계 door (완료), 퀘스트 단계 end_serei_dead (완료) |
| [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) | 퀘스트 단계 dead_dariya (실패) |
| [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | 퀘스트 단계 done (완료) |
| [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) | 퀘스트 단계 cut (완료), 퀘스트 단계 end_kept (완료), 퀘스트 단계 end_teven_dead (완료), 퀘스트 단계 why, 퀘스트 시작 |
| [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 퀘스트 단계 home_none (완료), 퀘스트 단계 home_one (완료), 퀘스트 단계 home_six (완료), 퀘스트 단계 home_three (완료), 퀘스트 단계 home_vera (완료), 퀘스트 단계 listen, 퀘스트 시작 |
| [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | 퀘스트 단계 end_walks (완료), 퀘스트 단계 end_written (완료) |
| [마지막 손님](../05_Quest_Database/sq_last_cup.md) | 퀘스트 단계 a, 퀘스트 단계 b, 퀘스트 단계 c, 퀘스트 단계 d, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 met, 퀘스트 단계 quest, 퀘스트 시작 |
| [마지막 형](../05_Quest_Database/sq_last_sentence.md) | 퀘스트 단계 end_left (완료), 퀘스트 단계 end_loose (완료), 퀘스트 단계 end_oath (완료) |
| [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) | 퀘스트 단계 lost (실패), 퀘스트 단계 returned (완료) |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가시 구근](../07_Item_and_Equipment_Database/item_gear.md#spiked_bulb) | 시체 — 장터에서 온 빚꾼 `lm_debtor_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) |
| [간수의 고리](../07_Item_and_Equipment_Database/magic_accessories.md#gaolers_ring) | 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1<br>대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1<br>대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1 |
| [강물 에일](../07_Item_and_Equipment_Database/item_food.md#river_ale) | 품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena` |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 황혼 물든 마법사 2명(총 ×2)<br>시체 — 다리야 `dariya_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)<br>품·시체 — 늦게 온 상인 `inn_keeper_other` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`<br>시체 — 부원장 오스렐 `osrel_square` — 조건: 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`)<br>시체 — 거대 거미 2명(총 ×2)<br>품·시체 — 저녁의 집 수사 `square_brother_0` — 조건: 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`)<br>증원 시체 — 거대 거미(조우 `ca_sewer`) |
| [경계의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_vigilance) | 물체·상자 `inn_guest_chest`(잠김 DC 15) |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`)<br>품·시체 — 이름 없는 문지기 `lc_gatekeeper`<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`) |
| [고구마](../07_Item_and_Equipment_Database/item_food.md#sweet_potato) | 시체 — 황혼 물든 마법사 `calm_mage_1` — 조건: `observatory_calmed` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 이름을 적는 도렌 `ch_namer`<br>품·시체 — 문 닫아 주는 앤 `ch_porter`<br>품·시체 — 돌아온 아들 하인 `ch_returned_son`<br>품·시체 — 루카 `fence_ruka`<br>품·시체 — 미라 `gd_mira` — 조건: `gd_out_mira`<br>품·시체 — 오스크의 손녀 `gd_osk` — 조건: `gd_out_osk`<br>품·시체 — 테오 `gd_teo` — 조건: `gd_out_teo`<br>품·시체 — 할다 2명(총 ×2)<br>품·시체 — 쉼터에서 깨어난 노인 `inn_elder` — 조건: `house_kept_freed`<br>품·시체 — 늦게 온 상인 `inn_keeper_other` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`<br>품·시체 — 코빈 `lc_corbin`<br>품·시체 — 페렌 `lc_feren`<br>품·시체 — 하슬로 `lc_haslow`<br>품·시체 — 눈먼 셀마 `lc_selma`<br>품·시체 — 서기 도르나 `lg_face_dorna` — 조건: `lg_home` 그리고 `lg_free_dorna`<br>품·시체 — 재망토 하벨 `lg_face_havel` — 조건: `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`)<br>품·시체 — 심부름꾼 미로 `lg_face_miro` — 조건: `lg_home` 그리고 `lg_free_miro`<br>품·시체 — 빵장수 파벨 `lg_face_pavel` — 조건: `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`<br>품·시체 — 판사 로엔 하스트 `lg_face_roen` — 조건: `lg_home` 그리고 `lg_judge_free`<br>품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena`<br>품·시체 — 등지기 베라 `lg_face_vera` — 조건: `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`)<br>품·시체 — 쉼터에서 깨어난 이 3명(총 ×3)<br>품·시체 — 베 짜는 레나 `renna_asks` — 조건: `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`)<br>품·시체 — 테반 루크 `teven` — 조건: 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) |
| [과즙 많은 배](../07_Item_and_Equipment_Database/item_food.md#succulent_pear) | 시체 — 등을 든 사람 `march_5` — 조건: 꺼짐(`fest_march_done`) |
| [구조물 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_construct_slaying) | 물체·상자 `ca_clay_chest`(잠김 DC 20) ×3 |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 늘어진 그림자 `gate_shade_2` — 조건: 꺼짐(`gate_open`)<br>시체 — 등을 든 사람 `march_3` — 조건: 꺼짐(`fest_march_done`)<br>시체 — 황혼 물든 마법사 `obs_mage_1` ×2 — 조건: 꺼짐(`observatory_calmed`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 다리야 `dariya_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)<br>품·시체 — 쉼터에서 깨어난 이 2명(총 ×2) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `ca_clay_chest`(잠김 DC 20) ×250<br>물체·상자 `ca_forge_chest`(잠김 DC 20) ×260<br>물체·상자 `ca_knights_chest`(잠김 DC 20) ×230<br>물체·상자 `ca_devil_chest`(잠김 DC 20) ×380<br>물체·상자 `gate_crate` ×14<br>물체·상자 `alley_crate` ×38<br>물체·상자 `alley_chest`(잠김 DC 15) ×165<br>물체·상자 `garden_chest`(잠김 DC 15) ×150<br>물체·상자 `gate_plaza_crate` ×80<br>물체·상자 `inn_guest_chest`(잠김 DC 15) ×120<br>물체·상자 `west_stores` ×26<br>물체·상자 `teven_chest`(잠김 DC 15) ×210<br>물체·상자 `archive_strongbox`(잠김 DC 20) ×240<br>물체·상자 `librarian_chest`(잠김 DC 15) ×130<br>물체·상자 `water_stores` ×31<br>물체·상자 `sewer_pack` ×64<br>물체·상자 `float_chest`(잠김 DC 15) ×130<br>물체·상자 `roof_chest`(잠김 DC 20) ×220<br>물체·상자 `ch_weaver_chest`(잠김 DC 10) ×22<br>물체·상자 `ch_manor_box`(잠김 DC 15) ×64<br>물체·상자 `ch_carpenter_box` ×12<br>물체·상자 `ch_barber_till` ×31<br>물체·상자 `ch_singer_case`(잠김 DC 10) ×45<br>물체·상자 `ch_gran_jar` ×9<br>물체·상자 `ch_clerk_box`(잠김 DC 15) ×58<br>물체·상자 `ch_dowry`(잠김 DC 15) ×90<br>물체·상자 `ch_palace_coffer`(잠김 DC 20) ×160<br>물체·상자 `ch_tax_box`(잠김 DC 20) ×120<br>물체·상자 `ch_court_shelf`(잠김 DC 15) ×70<br>물체·상자 `ch_star_box`(잠김 DC 15) ×55<br>물체·상자 `ch_vestry`(잠김 DC 10) ×24<br>물체·상자 `ch_printer_till`(잠김 DC 10) ×38<br>물체·상자 `ch_tavern_till`(잠김 DC 10) ×52<br>물체·상자 `ch_washer_box` ×14<br>물체·상자 `ch_armorer_chest`(잠김 DC 20) ×30<br>시체 — 재망토 기사 4명(총 ×68)<br>시체 — 황혼 물든 마법사 10명(총 ×164)<br>시체 — 저녁의 집 수사 2명(총 ×13)<br>시체 — 원장 세레이 담 2명(총 ×18)<br>시체 — 빈집 도는 셉 `ch_looter` ×16 — 조건: 꺼짐(`square_blocked`)<br>품·시체 — 이름을 적는 도렌 `ch_namer` ×7<br>품·시체 — 문 닫아 주는 앤 `ch_porter` ×14<br>품·시체 — 돌아온 아들 하인 `ch_returned_son` ×8<br>품·시체 — 루카 `fence_ruka` ×4<br>품·시체 — 수금 수사 페넬 `fenel_last` ×10 — 조건: (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))<br>품·시체 — 저녁의 집 수사 4명(총 ×43)<br>품·시체 — 재망토 기사 7명(총 ×136)<br>품·시체 — 미라 `gd_mira` ×10 — 조건: `gd_out_mira`<br>품·시체 — 오스크의 손녀 `gd_osk` ×12 — 조건: `gd_out_osk`<br>품·시체 — 테오 `gd_teo` ×7 — 조건: `gd_out_teo`<br>품·시체 — 할다 2명(총 ×19)<br>품·시체 — 젊은 수사 `house_asks` ×13 — 조건: `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`)<br>품·시체 — 쉼터에서 깨어난 노인 `inn_elder` ×5 — 조건: `house_kept_freed`<br>품·시체 — 늦게 온 상인 `inn_keeper_other` ×9 — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`<br>품·시체 — 오렐 수사 `inn_orel` ×9 — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`)<br>품·시체 — 코빈 `lc_corbin` ×7<br>품·시체 — 페렌 `lc_feren` ×4<br>품·시체 — 이름 없는 문지기 `lc_gatekeeper` ×18<br>품·시체 — 하슬로 `lc_haslow` ×8<br>품·시체 — 눈먼 셀마 `lc_selma` ×10<br>품·시체 — 서기 도르나 `lg_face_dorna` ×9 — 조건: `lg_home` 그리고 `lg_free_dorna`<br>품·시체 — 재망토 하벨 `lg_face_havel` ×11 — 조건: `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`)<br>품·시체 — 심부름꾼 미로 `lg_face_miro` ×7 — 조건: `lg_home` 그리고 `lg_free_miro`<br>품·시체 — 빵장수 파벨 `lg_face_pavel` ×5 — 조건: `lg_home` 그리고 `lg_free_pavel` 그리고 `lg_pavel_turned`<br>품·시체 — 판사 로엔 하스트 `lg_face_roen` ×13 — 조건: `lg_home` 그리고 `lg_judge_free`<br>품·시체 — 노래꾼 시에나 `lg_face_siena` ×13 — 조건: `lg_home` 그리고 `lg_free_siena`<br>품·시체 — 등지기 베라 `lg_face_vera` ×10 — 조건: `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`)<br>시체 — 장터에서 온 빚꾼 2명(총 ×52)<br>시체 — 마로크 엘스 `marok_square` ×13 — 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)<br>시체 — 부원장 오스렐 `osrel_square` ×14 — 조건: 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`)<br>품·시체 — 쉼터에서 깨어난 이 3명(총 ×39)<br>품·시체 — 베 짜는 레나 `renna_asks` ×6 — 조건: `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`)<br>품·시체 — 테반 루크 `teven` ×14 — 조건: 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`)<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 3명(총 ×40)<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) 3명(총 ×36)<br>증원 시체 — 사제(조우 `ca_square`) ×4<br>증원 시체 — 사제 시종(조우 `ca_square`) 2명(총 ×16) |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 시체 — 원장 세레이 담 `block_serei` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`)<br>증원 시체 — 사제(조우 `ca_square`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `alley_crate` ×2<br>물체·상자 `west_stores` ×3<br>물체·상자 `water_stores` ×4 |
| [기사의 인장 반지](../07_Item_and_Equipment_Database/item_material.md#knight_signet) | 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [깨끗한 붕대](../07_Item_and_Equipment_Database/item_misc.md#bandage) | 품·시체 — 돌아온 아들 하인 `ch_returned_son`<br>품·시체 — 재망토 기사 `gate_knight_1` — 조건: `act3_with_ashcloak`<br>품·시체 — 심부름꾼 미로 `lg_face_miro` — 조건: `lg_home` 그리고 `lg_free_miro`<br>시체 — 황혼 물든 마법사 `obs_mage_4` — 조건: 꺼짐(`observatory_calmed`) |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `inn_stores` ×3<br>물체·상자 `ch_supper_shelf` |
| [나무껍질의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_barkskin) | 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 시체 — 경비병 2명(총 ×2)<br>품·시체 — 등지기 베라 `lg_face_vera` — 조건: `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`)<br>증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 할다 `inn_halda` — 조건: `act1_refugees_saved`<br>품·시체 — 이름 없는 문지기 `lc_gatekeeper`<br>시체 — 등을 든 사람 `march_4` — 조건: 꺼짐(`fest_march_done`)<br>증원 시체 — 사제 시종(조우 `ca_square`) |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`<br>품·시체 — 늦게 온 상인 `inn_keeper_other` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`<br>시체 — 원장 세레이 담 `serei_square` — 조건: (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`)<br>증원 시체 — 깊은 그림자(조우 `ca_sewer`) |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 시체 — 재망토 기사 `block_knight_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) | 물체·상자 `ch_hein_pantry` |
| [당근](../07_Item_and_Equipment_Database/item_food.md#carrot) | 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [대검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatsword) | 시체 — 재망토 기사 4명(총 ×4)<br>시체 — 기사 2명(총 ×2)<br>품·시체 — 재망토 기사 7명(총 ×7)<br>시체 — 마로크 엘스 `marok_square` — 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`)<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) 3명(총 ×3) |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 물체·상자 `ch_carpenter_box` |
| [독 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_poison_resistance) | 시체 — 재망토 기사 `block_knight_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 황혼 물든 마법사 2명(총 ×3)<br>시체 — 호박 망령 `fest_wraith_5`<br>시체 — 거대 거미 `sewer_spider_3`<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) ×2 |
| [돼지 등심](../07_Item_and_Equipment_Database/item_food.md#pork_loin) | 시체 — 기사 `ca_knights_1` |
| [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) | 물체·상자 `ch_armorer_chest`(잠김 DC 20) |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 시체 — 황혼 물든 마법사 `block_mage_1` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`)<br>시체 — 원장 세레이 담 `block_serei` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`)<br>품·시체 — 판사 로엔 하스트 `lg_face_roen` — 조건: `lg_home` 그리고 `lg_judge_free`<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`)<br>증원 시체 — 사제 시종(조우 `ca_square`) |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 시체 — 황혼 물든 마법사 7명(총 ×8)<br>품·시체 — 저녁의 집 수사 `gate_brother_0` — 조건: 꺼짐(`act3_with_house`)<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 2명(총 ×2) |
| [만능 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_universal_resistance) | 대화 [sq_selma/toast](../04_Dialogue_Database/sq_selma.md#node-toast) |
| [말린 돼지고기 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_pork_sausage) | 품·시체 — 심부름꾼 미로 `lg_face_miro` — 조건: `lg_home` 그리고 `lg_free_miro` |
| [매운 돼지고기 소시지](../07_Item_and_Equipment_Database/item_food.md#spicy_pork_sausage) | 시체 — 황혼 물든 마법사 `square_mage_1` — 조건: 꺼짐(`square_blocked`) |
| [매운 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#spicy_sausage_links) | 품·시체 — 페렌 `lc_feren` |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 시체 — 저녁의 집 수사 2명(총 ×2)<br>시체 — 원장 세레이 담 2명(총 ×2)<br>품·시체 — 수금 수사 페넬 `fenel_last` — 조건: (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))<br>품·시체 — 저녁의 집 수사 4명(총 ×4)<br>품·시체 — 젊은 수사 `house_asks` — 조건: `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`)<br>품·시체 — 오렐 수사 `inn_orel` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`)<br>증원 시체 — 사제(조우 `ca_square`)<br>증원 시체 — 사제 시종(조우 `ca_square`) 2명(총 ×2) |
| [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) | 품·시체 — 쉼터에서 깨어난 노인 `inn_elder` — 조건: `house_kept_freed` |
| [바나나](../07_Item_and_Equipment_Database/item_food.md#banana) | 시체 — 저녁의 집 수사 `block_priest_1` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` |
| [바르탄 급료표](../07_Item_and_Equipment_Database/item_material.md#vartan_scrip) | 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`) |
| [방패 +2](../07_Item_and_Equipment_Database/magic_armor.md#shield_plus_2) | 이름 있는 전리품 — 재망토 기사 `block_knight_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [배](../07_Item_and_Equipment_Database/item_food.md#pear) | 시체 — 등을 든 사람 `march_0` — 조건: 꺼짐(`fest_march_done`) |
| [버섯 수프](../07_Item_and_Equipment_Database/item_food.md#mushroom_soup) | 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`) |
| [버터 빵](../07_Item_and_Equipment_Database/item_food.md#butter_bun) | 물체·상자 `ch_bakery_shelf` ×3 |
| [병사의 허리띠 고리](../07_Item_and_Equipment_Database/item_material.md#soldier_buckle) | 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) 2명(총 ×2) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `inn_stores`<br>물체·상자 `ch_porter_crate`<br>시체 — 경비병 `ca_knights_3`<br>시체 — 다리야 `dariya_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`)<br>시체 — 등을 든 사람 `march_5` — 조건: 꺼짐(`fest_march_done`)<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`)<br>대화 [calledan_inn_orel/meant](../04_Dialogue_Database/calledan_inn_orel.md#node-meant) ×2 |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 황혼 물든 마법사 2명(총 ×2)<br>시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`)<br>품·시체 — 재망토 기사 2명(총 ×2)<br>시체 — 깊은 그림자 `west_shade_1`<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) |
| [부목 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#splint_armor) | 물체·상자 `ca_clay_chest`(잠김 DC 20) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 호박 망령 `fest_wraith_0`<br>시체 — 축제 종지기 `fest_wraith_2`<br>시체 — 늘어진 그림자 2명(총 ×3)<br>시체 — 깊은 그림자 3명(총 ×4)<br>증원 시체 — 깊은 그림자(조우 `ca_west_tower`) 2명(총 ×2)<br>증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) ×2 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 물체·상자 `gate_crate` ×5<br>품·시체 — 문 닫아 주는 앤 `ch_porter`<br>품·시체 — 미라 `gd_mira` — 조건: `gd_out_mira`<br>품·시체 — 할다 `halda` ×2 — 조건: `bell_5` 그리고 `act1_refugees_saved` 그리고 꺼짐(`dead_halda`)<br>품·시체 — 늦게 온 상인 `inn_keeper_other` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 `dead_orel`<br>품·시체 — 페렌 `lc_feren`<br>품·시체 — 눈먼 셀마 `lc_selma`<br>품·시체 — 판사 로엔 하스트 `lg_face_roen` — 조건: `lg_home` 그리고 `lg_judge_free`<br>품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena`<br>품·시체 — 등지기 베라 `lg_face_vera` — 조건: `lg_home` 그리고 `lg_free_vera` 그리고 꺼짐(`lg_fled`)<br>품·시체 — 쉼터에서 깨어난 이 2명(총 ×2) |
| [사막 술](../07_Item_and_Equipment_Database/item_food.md#desert_sup) | 품·시체 — 쉼터에서 깨어난 이 `procession_0` — 조건: `house_kept_freed` |
| [사슬 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#chain_mail) | 물체·상자 `ca_devil_chest`(잠김 DC 20) |
| [산딸기 타르트](../07_Item_and_Equipment_Database/item_food.md#berry_tart) | 물체·상자 `ch_bakery_shelf` |
| [삶은 감자](../07_Item_and_Equipment_Database/item_food.md#boiled_potato) | 품·시체 — 재망토 기사 `square_knight_0` — 조건: 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `alley_crate`<br>물체·상자 `west_stores`<br>물체·상자 `float_chest`(잠김 DC 15) ×2<br>물체·상자 `ch_palace_coffer`(잠김 DC 20)<br>물체·상자 `ch_apoth_drawer`(잠김 DC 15)<br>대화 [gd_teo/torvan2](../04_Dialogue_Database/gd_teo.md#node-torvan2) |
| [생선 살](../07_Item_and_Equipment_Database/item_food.md#fish_fillet) | 품·시체 — 수금 수사 페넬 `fenel_last` — 조건: (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))<br>품·시체 — 젊은 수사 `house_asks` — 조건: `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`) |
| [섬 진판델](../07_Item_and_Equipment_Database/item_food.md#island_zinfandel) | 품·시체 — 문 닫아 주는 앤 `ch_porter` |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `ch_vestry`(잠김 DC 10) ×2<br>시체 — 저녁의 집 수사 `block_priest_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`<br>품·시체 — 수금 수사 페넬 `fenel_last` — 조건: (`fenel_trail_1` 또는 `fenel_vault_done` 또는 `debt_shifted_to_odric` 또는 `debt_forged` 또는 `orso_given_to_house` 또는 `spared_fenel`) 그리고 꺼짐(`fenel_closed`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))<br>품·시체 — 저녁의 집 수사 2명(총 ×2) |
| [소고기 통구이](../07_Item_and_Equipment_Database/item_food.md#roast_beef_joint) | 물체·상자 `ca_knights_chest`(잠김 DC 20) ×2 |
| [손수 구운 쿠키](../07_Item_and_Equipment_Database/item_food.md#homemade_cookies) | 물체·상자 `ch_gran_jar` ×2<br>시체 — 황혼 물든 마법사 `obs_mage_0` — 조건: 꺼짐(`observatory_calmed`) |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`<br>시체 — 황혼 물든 마법사 `block_mage_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`)<br>품·시체 — 페렌 `lc_feren`<br>품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena`<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`)<br>품·시체 — 재망토 기사 2명(총 ×2) |
| [수도원 불와인](../07_Item_and_Equipment_Database/item_food.md#monastery_firewine) | 시체 — 장터에서 온 빚꾼 `lm_debtor_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 호박 망령 2명(총 ×2)<br>시체 — 축제 종지기 `fest_wraith_2`<br>시체 — 늘어진 그림자 2명(총 ×2)<br>시체 — 점등인 카일렌 모르 `lamplighter`<br>시체 — 깊은 그림자 4명(총 ×4)<br>증원 시체 — 깊은 그림자(조우 `ca_west_tower`)<br>증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) 2명(총 ×2) |
| [순무](../07_Item_and_Equipment_Database/item_food.md#turnip) | 시체 — 원장 세레이 담 `serei_square` — 조건: (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 황혼 물든 마법사 2명(총 ×2)<br>품·시체 — 재망토 기사 `gate_knight_2` — 조건: `act3_with_ashcloak`<br>시체 — 등을 든 사람 `march_5` — 조건: 꺼짐(`fest_march_done`)<br>증원 시체 — 사제(조우 `ca_square`) |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`) |
| [시큼한 빵](../07_Item_and_Equipment_Database/item_food.md#sourdough_bread) | 물체·상자 `ch_supper_shelf` ×2 |
| [악마 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fiend_slaying) | 물체·상자 `ca_devil_chest`(잠김 DC 20) ×3<br>시체 — 재망토 기사 `block_knight_3` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [양 다리](../07_Item_and_Equipment_Database/item_food.md#leg_of_mutton) | 품·시체 — 돌아온 아들 하인 `ch_returned_son` |
| [양파](../07_Item_and_Equipment_Database/item_food.md#onion) | 증원 시체 — 재망토 고참 기사(조우 `ca_square`) |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 호박 망령 `fest_wraith_0`<br>시체 — 늘어진 그림자 `gate_shade_3` — 조건: 꺼짐(`gate_open`)<br>시체 — 깊은 그림자 3명(총 ×3)<br>증원 시체 — 깊은 그림자(조우 `ca_sewer`)<br>증원 시체 — 깊은 그림자(조우 `ca_west_tower`) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 품·시체 — 이름을 적는 도렌 `ch_namer`<br>품·시체 — 테오 `gd_teo` — 조건: `gd_out_teo`<br>시체 — 황혼 물든 마법사 `obs_mage_2` — 조건: 꺼짐(`observatory_calmed`) |
| [여러 표적 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_many_targets) | 물체·상자 `alley_chest`(잠김 DC 15) ×4 |
| [여섯 번 기운 망토](../07_Item_and_Equipment_Database/magic_accessories.md#patched_cloak) | 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1 |
| [엮인 비전의 로브](../07_Item_and_Equipment_Database/magic_armor.md#robe_of_woven_arcana) | 정해진 상자 `garden_chest` |
| [연어 파이](../07_Item_and_Equipment_Database/item_food.md#salmon_pie) | 물체·상자 `ch_hein_pantry` |
| [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) | 물체·상자 `garden_chest`(잠김 DC 15) |
| [영혼 부름 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#spirit_caller_staff) | 이름 있는 전리품 — 저녁의 집 수사 `block_priest_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` |
| [옅은 박하](../07_Item_and_Equipment_Database/item_food.md#pale_mint) | 품·시체 — 쉼터에서 깨어난 이 `procession_1` — 조건: `house_kept_freed` |
| [웨지 감자](../07_Item_and_Equipment_Database/item_food.md#potato_wedges) | 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) |
| [으깬 감자](../07_Item_and_Equipment_Database/item_food.md#mashed_potatoes) | 시체 — 장터에서 온 빚꾼 `lm_debtor_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) |
| [은빛 혀의 모자](../07_Item_and_Equipment_Database/magic_accessories.md#silver_tongue_hat) | 정해진 상자 `alley_chest` |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 시체 — 움직이는 갑옷 `ca_clay_1` |
| [잔혹함의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_viciousness) | 대화 [sq_selma/toast](../04_Dialogue_Database/sq_selma.md#node-toast) |
| [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) | 시체 — 경비대장 `ca_knights_0`<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 시체 — 재망토 기사 4명(총 ×4)<br>품·시체 — 재망토 기사 7명(총 ×7)<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) 3명(총 ×3) |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 시체 — 황혼 물든 마법사 2명(총 ×3)<br>품·시체 — 돌아온 아들 하인 `ch_returned_son`<br>품·시체 — 할다 `inn_halda` — 조건: `act1_refugees_saved`<br>품·시체 — 노래꾼 시에나 `lg_face_siena` — 조건: `lg_home` 그리고 `lg_free_siena`<br>증원 시체 — 사제 시종(조우 `ca_square`)<br>증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`)<br>시체 — 장터에서 온 빚꾼 2명(총 ×2) |
| [전쟁 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#warhammer) | 물체·상자 `ca_forge_chest`(잠김 DC 20) |
| [접힌 걸음 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_folded_step) | 이름 있는 전리품 — 점등인 카일렌 모르 `lamplighter` |
| [정확의 기름](../07_Item_and_Equipment_Database/item_gear.md#oil_of_accuracy) | 물체·상자 `ca_forge_chest`(잠김 DC 20) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 증원 시체 — 재망토 고참 기사(조우 `ca_square`)<br>증원 시체 — 깊은 그림자(조우 `ca_west_tower`) |
| [주문 두루마리: 고사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_blight) | 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [주문 두루마리: 냉기 분사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cone_of_cold) | 물체·상자 `teven_chest`(잠김 DC 15) |
| [주문 두루마리: 마력탄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_magic_missile) | 물체·상자 `ch_court_shelf`(잠김 DC 15) |
| [주문 두루마리: 방패](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_shield) | 시체 — 황혼 물든 마법사 2명(총 ×2)<br>시체 — 부원장 오스렐 `osrel_square` — 조건: 꺼짐(`dead_osrel`) 그리고 꺼짐(`square_blocked`) |
| [주문 두루마리: 번개 사슬](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_arc_tether) | 증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) |
| [주문 두루마리: 비행](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fly) | 시체 — 황혼 물든 마법사 `obs_mage_0` — 조건: 꺼짐(`observatory_calmed`) |
| [주문 두루마리: 상급 투명](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_invisibility) | 물체·상자 `teven_chest`(잠김 DC 15) |
| [주문 두루마리: 상급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_restoration) | 물체·상자 `librarian_chest`(잠김 DC 15) |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 물체·상자 `ch_clerk_box`(잠김 DC 15) |
| [주문 두루마리: 소생](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_revivify) | 물체·상자 `garden_chest`(잠김 DC 15) |
| [주문 두루마리: 속박의 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ensnaring_strike) | 시체 — 황혼 물든 마법사 `square_mage_1` — 조건: 꺼짐(`square_blocked`) |
| [주문 두루마리: 안개 걸음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_misty_step) | 물체·상자 `roof_chest`(잠김 DC 20) |
| [주문 두루마리: 영웅심](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_heroism) | 시체 — 황혼 물든 마법사 `obs_mage_3` — 조건: 꺼짐(`observatory_calmed`) |
| [주문 두루마리: 차원문](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_dimension_door) | 물체·상자 `librarian_chest`(잠김 DC 15) |
| [주문 두루마리: 천둥 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_thunderclap_strike) | 시체 — 황혼 물든 마법사 `block_mage_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) |
| [주문 두루마리: 추방](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_banishment) | 물체·상자 `archive_strongbox`(잠김 DC 20) |
| [주문 두루마리: 축복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bless) | 시체 — 황혼 물든 마법사 `calm_mage_0` — 조건: `observatory_calmed` |
| [주문 두루마리: 햇빛](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_daylight) | 물체·상자 `sewer_pack` |
| [주문 두루마리: 화염 일격](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_flame_strike) | 물체·상자 `ca_devil_chest`(잠김 DC 20) |
| [주문 두루마리: 화염구](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fireball) | 물체·상자 `archive_strongbox`(잠김 DC 20) ×2 |
| [주문 엮기 두건](../07_Item_and_Equipment_Database/magic_accessories.md#hood_of_spellweaving) | 이름 있는 전리품 — 황혼 물든 마법사 `obs_mage_0` — 조건: 꺼짐(`observatory_calmed`) |
| [주문서 낱장](../07_Item_and_Equipment_Database/item_material.md#loose_pages) | 시체 — 황혼 물든 마법사 8명(총 ×8)<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 2명(총 ×2) |
| [주문실 망토](../07_Item_and_Equipment_Database/magic_accessories.md#spellthread_cloak) | 이름 있는 전리품 — 황혼 물든 마법사 `block_mage_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) |
| [중쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#heavy_crossbow) | 물체·상자 `ca_knights_chest`(잠김 DC 20)<br>시체 — 기사 2명(총 ×2)<br>시체 — 마로크 엘스 `marok_square` — 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| [쥐 꼬치 튀김](../07_Item_and_Equipment_Database/item_food.md#fried_rat_skewer) | 증원 시체 — 사제 시종(조우 `ca_square`) |
| [지팡이 브랜디](../07_Item_and_Equipment_Database/item_food.md#staff_brandy) | 품·시체 — 이름 없는 문지기 `lc_gatekeeper` |
| [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear) | 시체 — 경비병 3명(총 ×3)<br>품·시체 — 이름 없는 문지기 `lc_gatekeeper` |
| [채소 수프](../07_Item_and_Equipment_Database/item_food.md#vegetable_soup) | 물체·상자 `ch_porter_crate` ×2 |
| [청포도](../07_Item_and_Equipment_Database/item_food.md#green_grapes) | 품·시체 — 테반 루크 `teven` — 조건: 꺼짐(`first_anchor_cut`) 그리고 꺼짐(`seventh_anchor_cut`) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `alley_chest`(잠김 DC 15)<br>물체·상자 `gate_plaza_crate` ×2<br>물체·상자 `inn_guest_chest`(잠김 DC 15)<br>물체·상자 `teven_chest`(잠김 DC 15)<br>물체·상자 `sewer_pack`<br>물체·상자 `roof_chest`(잠김 DC 20)<br>대화 [st_last_march_square/all](../04_Dialogue_Database/st_last_march_square.md#node-all) 선택지 1 ×2 — 조건: 꺼짐(`march_gift`) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `ch_manor_box`(잠김 DC 15)<br>물체·상자 `ch_singer_case`(잠김 DC 10)<br>물체·상자 `ch_star_box`(잠김 DC 15) ×2<br>물체·상자 `ch_apoth_drawer`(잠김 DC 15) ×2<br>시체 — 재망토 기사 3명(총 ×3)<br>품·시체 — 재망토 기사 2명(총 ×2)<br>품·시체 — 오렐 수사 `inn_orel` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`dead_orel`)<br>품·시체 — 저녁의 집 수사 `square_brother_1` — 조건: 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) 그리고 꺼짐(`orel_letters_swapped`)<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 재망토 하벨 `lg_face_havel` — 조건: `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`)<br>시체 — 등을 든 사람 `march_2` — 조건: 꺼짐(`fest_march_done`)<br>품·시체 — 쉼터에서 깨어난 이 `procession_0` — 조건: `house_kept_freed`<br>시체 — 깊은 그림자 `sewer_shade_1` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 움직이는 갑옷 `ca_clay_3`<br>시체 — 빈집 도는 셉 `ch_looter` — 조건: 꺼짐(`square_blocked`)<br>시체 — 깊은 그림자 `west_shade_4`<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) |
| [투석구](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sling) | 시체 — 다리야 2명(총 ×2)<br>시체 — 장터에서 온 빚꾼 2명(총 ×2) |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 시체 — 경비대장 `ca_knights_0` |
| [판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#plate_armor) | 물체·상자 `ca_knights_chest`(잠김 DC 20) |
| [푸른곰팡이 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#blue_cheese_wedge) | 품·시체 — 재망토 하벨 `lg_face_havel` — 조건: `lg_home` 그리고 `lg_free_havel` 그리고 꺼짐(`dead_lg_havel`) |
| [피 뺀 돼지고기](../07_Item_and_Equipment_Database/item_food.md#bloodless_pig_meat) | 품·시체 — 이름 없는 문지기 `lc_gatekeeper` |
| [학자의 띠](../07_Item_and_Equipment_Database/magic_accessories.md#scholars_band) | 물체·상자 `archive_strongbox`(잠김 DC 20) |
| [해기스](../07_Item_and_Equipment_Database/item_food.md#haggis) | 증원 시체 — 재망토 고참 기사(조우 `ca_square`) |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 물체·상자 `water_stores` ×2<br>증원 시체 — 재망토 고참 기사(조우 `ca_square`) |
| [해물 부야베스](../07_Item_and_Equipment_Database/item_food.md#seafood_bouillabaisse) | 시체 — 재망토 기사 `block_knight_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [해바라기씨 빵](../07_Item_and_Equipment_Database/item_food.md#sunflower_seed_bun) | 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [해시계 조각](../07_Item_and_Equipment_Database/item_material.md#sundial_splinter) | 시체 — 진흙 골렘 `ca_clay_0`<br>시체 — 뿔 악마 `ca_devil_0`<br>시체 — 마그민 `ca_forge_4`<br>시체 — 경비대장 `ca_knights_0`<br>시체 — 호박 망령 2명(총 ×2)<br>시체 — 축제 종지기 `fest_wraith_2`<br>시체 — 황혼 물든 마법사 2명(총 ×2)<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`dead_odric`)<br>시체 — 깊은 그림자 `sewer_shade_1`<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`)<br>증원 시체 — 깊은 그림자(조우 `ca_west_tower`) 2명(총 ×2)<br>증원 시체 — 깊은 그림자(조우 `gt_lamplighter`) 2명(총 ×2) |
| [햇살 멜론 조각](../07_Item_and_Equipment_Database/item_food.md#sunmelon_piece) | 품·시체 — 미라 `gd_mira` — 조건: `gd_out_mira` |
| [햇살 빠에야](../07_Item_and_Equipment_Database/item_food.md#sunlit_paella) | 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 시체 — 저녁의 집 수사 `block_priest_1` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`<br>시체 — 황혼 물든 마법사 `square_mage_1` — 조건: 꺼짐(`square_blocked`) |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 저녁의 집 수사 `block_priest_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed`<br>시체 — 황혼 물든 마법사 `obs_mage_1` — 조건: 꺼짐(`observatory_calmed`)<br>시체 — 깊은 그림자 `west_shade_0`<br>증원 시체 — 황혼 물든 마법사(조우 `ca_observatory`) 2명(총 ×2)<br>증원 시체 — 사제(조우 `ca_square`) |
| [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) | 물체·상자 `ca_forge_chest`(잠김 DC 20) ×2<br>시체 — 재망토 기사 `block_knight_1` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 재망토 기사 `block_knight_2` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain`<br>품·시체 — 쉼터에서 깨어난 노인 `inn_elder` — 조건: `house_kept_freed` |
| [흑맥주 스튜](../07_Item_and_Equipment_Database/item_food.md#stout_stew) | 물체·상자 `ch_tavern_till`(잠김 DC 10) |
| [흘린 한 시간](../07_Item_and_Equipment_Database/item_material.md#lost_hour) | 시체 — 장터에서 온 빚꾼 `lm_debtor_square` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) 그리고 `square_blocked` 그리고 꺼짐(`square_passed`) |
| [흰 버섯](../07_Item_and_Equipment_Database/item_food.md#white_mushroom) | 시체 — 마로크 엘스 `marok_square` — 조건: `ashcloak_allied` 그리고 꺼짐(`dead_marok`) 그리고 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `gate_crate` ×4<br>물체·상자 `inn_stores` ×4 |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 동료끼리의 말 | banter_calledan_shadow | `act3_started` | 이세른 몰라스: 15년 전에 이 성문의 그림자를 쟀어요.<br>토르방 하르크: 몇이었나.<br>이세른 몰라스: 지금하고 같아요. 그게 문제죠. |
| 동료끼리의 말 | banter_last_street | `act3_started` | 티스 마르로우: 저 사람들, 다 깨면 배고프겠다.<br>브루나 오스케: 15년 치요.<br>티스 마르로우: 빵집부터 깨우자고 해요, 우리. |
| 동료끼리의 말 | banter_quiet_city | `act3_started` | 레오닉 바르탄: 수도에 오면 드레스를 입을 줄 알았습니다.<br>브루나 오스케: 지금 옷도 좋아요. 피만 좀 닦으면.<br>레오닉 바르탄: 제 피가 아니라서 예의상 두었습니다. |
