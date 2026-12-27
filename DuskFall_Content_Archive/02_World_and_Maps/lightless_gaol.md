# 빛 없는 옥 (lightless_gaol)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Lightless Gaol |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 225×50칸(층·굴 자리 포함, 바깥 66×50) |
| 권장 레벨 | 9(진행표 레벨 9, 경험치 배율 0.8) |
| 빛 | dark |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/lightless_gaol.json` |
| 기획 메모(원본 note_ko) | 월드 확장 R5(66×50, 전체 어둠·숙영 금지) — 우물 바닥(남서) → 옥문 앞마당(간수 순찰) → 옥사(3층: 1층 첫째 옥·초소, 2층 심문실·간수장 방, 지하 물 감옥·증거 보관실) → 판사의 독방(굴) → 동쪽 큰 배수로(탈출 버티기). 숨은 길: 서쪽 벼랑 턱 사다리 → 셋째 감방 틈·2층 물받이. 간수는 등불만 본다: private_zones 넷 + 끌 수 있는 등. 깃발 lg_*. |

## 배치도

![빛 없는 옥 배치도](images/lightless_gaol.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 밧줄로 우물 위에 [6, 39] | [왕도 칼레단](../02_World_and_Maps/calledan.md) | `lightless_gaol_entry` | 조건 없음(항상) | `data/maps/lightless_gaol.json:428` |
| 배수로 밖, 칼레단 거리로 [51, 1] | [왕도 칼레단](../02_World_and_Maps/calledan.md) | `lightless_drain_entry` | `lg_gate_up` | `data/maps/lightless_gaol.json:430` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 마른 우물 속으로 | 조건 없음(항상) |

## 안의 장소

### 판사의 독방

`hast_cell` · 층·지하·굴 · 어두움 · `data/maps/lightless_gaol.json:11`

- 사람: [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) (꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`))
- 드나드는 길: 깊은 독방으로 내려가기

### 우물 바닥

`well_bottom` · 구역 · 이동 지점 우물 바닥 · `data/maps/lightless_gaol.json:12`

- 살펴볼 것: 우물 벽의 자국(감지 DC 11)
- 드나드는 길: 무너진 비계를 타고 벼랑 턱에
- 사건: 대화 [lg_descend](../04_Dialogue_Database/lg_descend.md)

### 옥문 앞마당

`gaol_yard` · 구역 · `data/maps/lightless_gaol.json:13`

- 사람: [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md) 2명 (꺼짐(`lg_gate_up`)); [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md) (꺼짐(`lg_gate_up`))
- 물체·장치: 장치 2개(`snuff_lamp_yard_w`, `snuff_lamp_yard_e`); 상자·담긴 물건 1개(`yard_crate`)
- 사건: 조우 `lg_yard`

### (이름 없는 구역 wall_ledge)

`wall_ledge` · 구역 · `data/maps/lightless_gaol.json:14`

- 살펴볼 것: 벼랑 턱의 그을음 없는 돌(생존 DC 13)
- 물체·장치: 상자·담긴 물건 1개(`ledge_crate`)
- 드나드는 길: 무너진 비계를 타고 벼랑 턱에; 벽 틈으로 빈 감방에; 물받이를 타고 2층 환기구에

### 큰 배수로

`storm_drain` · 구역 · 이동 지점 큰 배수로 · `data/maps/lightless_gaol.json:15`

- 사람: [노래꾼 시에나](../03_NPC_Database/lg_siena.md) (`lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`)); [빵장수 파벨](../03_NPC_Database/lg_pavel.md) (`lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`)); [심부름꾼 미로](../03_NPC_Database/lg_miro.md) (`lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`)); [서기 도르나](../03_NPC_Database/lg_dorna.md) (`lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`)); [등지기 베라](../03_NPC_Database/lg_vera.md) (`lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`)); [재망토 하벨](../03_NPC_Database/lg_havel.md) (`lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`)); [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) (`lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`)); [형리 타울](../03_NPC_Database/lg_taul.md) 2명 (조건에 따라); [간수장 바스크](../03_NPC_Database/lg_bask.md) (`lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`))
- 적: 등불 간수 ×3 (`lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`)); 사슬잡이 간수 ×1 (`lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`)); 등불 간수 ×2 (`lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 `lg_free_pavel` 그리고 꺼짐(`lg_pavel_turned`))
- 살펴볼 것: 수문 앞의 뼈(의학 DC 12)
- 물체·장치: 장치 1개(`storm_winch`); 상자·담긴 물건(잠김) 1개(`drain_chest`)
- 함정: `drain_blades`
- 드나드는 길: 토사 물길로 배수로에 🔒
- 사건: 조우 `lg_drain`

### (이름 없는 구역 outfall)

`outfall` · 구역 · `data/maps/lightless_gaol.json:16`

- 배치된 콘텐츠 없음

### (이름 없는 구역 guard_post)

`guard_post` · 구역 · `data/maps/lightless_gaol.json:804`

- 사람: [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) (꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)); [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md) (꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`))
- 살펴볼 것: 죄수 명부(조사 DC 12)
- 물체·장치: 장치 3개(`snuff_lamp_post`, `snuff_lamp_mess`, `master_bar`); 상자·담긴 물건 2개(`key_board`, `mess_crate`)

### 첫째 옥

`first_gaol` · 구역 · `data/maps/lightless_gaol.json:619`

- 사람: [재망토 하벨](../03_NPC_Database/lg_havel.md) (꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`)); [노래꾼 시에나](../03_NPC_Database/lg_siena.md) (꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`)); [빵장수 파벨](../03_NPC_Database/lg_pavel.md) (꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`)); [심부름꾼 미로](../03_NPC_Database/lg_miro.md) (꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`)); [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) 2명 (꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`))
- 적: 등불 간수 ×3 (`lg_riot` 그리고 꺼짐(`lg_gate_up`)); 사슬잡이 간수 ×1 (`lg_riot` 그리고 꺼짐(`lg_gate_up`))
- 살펴볼 것: 빈 감방의 벽(통찰 DC 13)
- 물체·장치: 문(잠김) 5개(`cell_havel`, `cell_siena`, `cell_empty`, `cell_pavel`, `cell_miro`); 장치 6개(`snuff_lamp_corr_w`, `snuff_lamp_corr_e`, `shackle_havel`, `shackle_siena`, `shackle_pavel`, `shackle_miro`)
- 드나드는 길: 벽 틈으로 빈 감방에; 위층으로 올라가기
- 사건: 조우 `lg_block`

### (이름 없는 구역 gate_hall)

`gate_hall` · 구역 · `data/maps/lightless_gaol.json:802`

- 물체·장치: 장치 1개(`snuff_lamp_hall`)

### (이름 없는 구역 gaol_store)

`gaol_store` · 구역 · `data/maps/lightless_gaol.json:1066`

- 물체·장치: 상자·담긴 물건(잠김) 1개(`store_chest`); 상자·담긴 물건 1개(`store_crate`)
- 드나드는 길: 위층으로 올라가기

### (이름 없는 구역 question_room)

`question_room` · 구역 · `data/maps/lightless_gaol.json:1439`

- 사람: [서기 도르나](../03_NPC_Database/lg_dorna.md) (꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`))
- 살펴볼 것: 심문실 화로(조사 DC 12)
- 물체·장치: 장치 1개(`shackle_dorna`)

### 간수장의 방

`warden_office` · 구역 · `data/maps/lightless_gaol.json:621`

- 사람: [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) (꺼짐(`lg_gate_up`)); [간수장 바스크](../03_NPC_Database/lg_bask.md) (꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`))
- 살펴볼 것: 간수장의 서랍(손재주 DC 15)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`warden_chest`)
- 사건: 조우 `lg_office`

### (이름 없는 구역 gaol_upper)

`gaol_upper` · 구역 · `data/maps/lightless_gaol.json:805`

- 사람: [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) (꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`))
- 물체·장치: 장치 2개(`snuff_lamp_upper`, `snuff_lamp_barrack`); 상자·담긴 물건 1개(`barrack_crate`)
- 드나드는 길: 물받이를 타고 2층 환기구에; 위층으로 올라가기

### 왕의 압수품

`evidence_vault` · 구역 · `data/maps/lightless_gaol.json:622`

- 사람: [수금 수사 페넬](../03_NPC_Database/fenel.md) (꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)))
- 살펴볼 것: 압수품 선반(조사 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`royal_seizures`)

### (이름 없는 구역 nine_locks)

`nine_locks` · 구역 · `data/maps/lightless_gaol.json:1636`

- 물체·장치: 장치 9개(`nine_1`, `nine_2`, `nine_3`, `nine_4`, `nine_5`, `nine_6`, `nine_7`, `nine_8` 등)

### 물 감옥

`water_gaol` · 구역 · `data/maps/lightless_gaol.json:620`

- 사람: [등지기 베라](../03_NPC_Database/lg_vera.md) (꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`))
- 적: 물 밑의 죄수 ×4 (`lg_water_dry`)
- 살펴볼 것: 문에 새긴 글(통찰 DC 13)
- 물체·장치: 장치 2개(`water_valve`, `shackle_vera`)
- 드나드는 길: 위층으로 올라가기
- 사건: 조우 `lg_water`

### 마지막 문

`last_cell` · 구역 · `data/maps/lightless_gaol.json:623`

- 사람: [형리 타울](../03_NPC_Database/lg_taul.md) (꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`))

### (이름 없는 구역 deep_passage)

`deep_passage` · 구역 · `data/maps/lightless_gaol.json:1639`

- 물체·장치: 상자·담긴 물건 1개(`deep_crate`)
- 드나드는 길: 깊은 독방으로 내려가기; 토사 물길로 배수로에 🔒

### 심문실과 간수장의 방

`gaol_f2` · 층·지하·굴 · `data/maps/lightless_gaol.json:1`

- 사람: [서기 도르나](../03_NPC_Database/lg_dorna.md) (꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`)); [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) 2명 (조건에 따라); [간수장 바스크](../03_NPC_Database/lg_bask.md) (꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`))
- 살펴볼 것: 심문실 화로(조사 DC 12), 간수장의 서랍(손재주 DC 15)
- 물체·장치: 장치 3개(`snuff_lamp_upper`, `snuff_lamp_barrack`, `shackle_dorna`); 문(잠김) 1개(`question_door`); 문 1개(`office_door`); 상자·담긴 물건(잠김) 1개(`warden_chest`); 상자·담긴 물건 1개(`barrack_crate`)
- 드나드는 길: 물받이를 타고 2층 환기구에; 위층으로 올라가기

### 물 감옥

`gaol_cellar` · 층·지하·굴 · 어두움 · `data/maps/lightless_gaol.json:1`

- 사람: [등지기 베라](../03_NPC_Database/lg_vera.md) (꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`)); [형리 타울](../03_NPC_Database/lg_taul.md) (꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`)); [수금 수사 페넬](../03_NPC_Database/fenel.md) (꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)))
- 적: 물 밑의 죄수 ×4 (`lg_water_dry`)
- 살펴볼 것: 압수품 선반(조사 DC 12), 문에 새긴 글(통찰 DC 13)
- 물체·장치: 문(잠김) 2개(`vault_door`, `deep_door`); 문 1개(`last_door`); 장치 11개(`nine_1`, `nine_2`, `nine_3`, `nine_4`, `nine_5`, `nine_6`, `nine_7`, `nine_8` 등); 상자·담긴 물건(잠김) 1개(`royal_seizures`); 상자·담긴 물건 1개(`deep_crate`)
- 숨은 문: `vault_backdoor`
- 드나드는 길: 깊은 독방으로 내려가기; 토사 물길로 배수로에 🔒; 위층으로 올라가기

### 옥사

`gaol` · 건물 1층 · `data/maps/lightless_gaol.json:991`

도면 메모: 옥사 — 1층 첫째 옥(감방 다섯·초소·큰 빗장), 2층 심문실·간수장 방·막사, 지하 증거 보관실(아홉 자물쇠)·물 감옥·마지막 문

- 사람: [재망토 하벨](../03_NPC_Database/lg_havel.md) (꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`)); [노래꾼 시에나](../03_NPC_Database/lg_siena.md) (꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`)); [빵장수 파벨](../03_NPC_Database/lg_pavel.md) (꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`)); [심부름꾼 미로](../03_NPC_Database/lg_miro.md) (꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`)); [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) 3명 (꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)); [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md) (꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`))
- 적: 등불 간수 ×3 (`lg_riot` 그리고 꺼짐(`lg_gate_up`)); 사슬잡이 간수 ×1 (`lg_riot` 그리고 꺼짐(`lg_gate_up`))
- 살펴볼 것: 죄수 명부(조사 DC 12), 빈 감방의 벽(통찰 DC 13)
- 물체·장치: 문(잠김) 6개(`cell_havel`, `cell_siena`, `cell_empty`, `cell_pavel`, `cell_miro`, `store_door`); 문 1개(`post_door`); 장치 10개(`snuff_lamp_corr_w`, `snuff_lamp_corr_e`, `snuff_lamp_hall`, `snuff_lamp_post`, `snuff_lamp_mess`, `shackle_havel`, `shackle_siena`, `shackle_pavel` 등); 상자·담긴 물건 3개(`key_board`, `mess_crate`, `store_crate`); 상자·담긴 물건(잠김) 1개(`store_chest`)
- 드나드는 길: 벽 틈으로 빈 감방에; 위층으로 올라가기; 위층으로 올라가기

### 그 밖의 자리

`_outside` · 나머지

- 물체·장치: 문(잠김) 2개(`drain_wicket`, `storm_gate`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [재망토 하벨](../03_NPC_Database/lg_havel.md) | 첫째 옥 | 20,6 | lg_prisoners | 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`) | [lg_havel](../04_Dialogue_Database/lg_havel.md) | `26` |
| [노래꾼 시에나](../03_NPC_Database/lg_siena.md) | 첫째 옥 | 26,6 | lg_prisoners | 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`) | [lg_siena](../04_Dialogue_Database/lg_siena.md) | `39` |
| [노래꾼 시에나](../03_NPC_Database/lg_siena.md) | 큰 배수로 | 51,11 | lg_prisoners | `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `52` |
| [빵장수 파벨](../03_NPC_Database/lg_pavel.md) | 첫째 옥 | 36,6 | lg_prisoners | 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`) | [lg_pavel](../04_Dialogue_Database/lg_pavel.md) | `65` |
| [빵장수 파벨](../03_NPC_Database/lg_pavel.md) | 큰 배수로 | 54,12 | lg_prisoners | `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `78` |
| [심부름꾼 미로](../03_NPC_Database/lg_miro.md) | 첫째 옥 | 41,7 | lg_prisoners | 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`) | [lg_miro](../04_Dialogue_Database/lg_miro.md) | `91` |
| [심부름꾼 미로](../03_NPC_Database/lg_miro.md) | 큰 배수로 | 52,12 | lg_prisoners | `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `104` |
| [서기 도르나](../03_NPC_Database/lg_dorna.md) | (이름 없는 구역 `question_room`) | 154,6 | lg_prisoners | 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`) | [lg_dorna](../04_Dialogue_Database/lg_dorna.md) | `117` |
| [서기 도르나](../03_NPC_Database/lg_dorna.md) | 큰 배수로 | 51,13 | lg_prisoners | `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `130` |
| [등지기 베라](../03_NPC_Database/lg_vera.md) | 물 감옥 | 202,13 | lg_prisoners | 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`) | [lg_vera](../04_Dialogue_Database/lg_vera.md) | `143` |
| [등지기 베라](../03_NPC_Database/lg_vera.md) | 큰 배수로 | 54,10 | lg_prisoners | `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `156` |
| [재망토 하벨](../03_NPC_Database/lg_havel.md) | 큰 배수로 | 53,14 | lg_freed_fighter | `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `169` |
| [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | 판사의 독방 | 130,9 | lg_judge | 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) | [lg_roen](../04_Dialogue_Database/lg_roen.md) | `182` |
| [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) | 큰 배수로 | 52,10 | lg_judge | `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | `195` |
| [형리 타울](../03_NPC_Database/lg_taul.md) | 마지막 문 | 197,22 | lg_taul | 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`) | [lg_taul](../04_Dialogue_Database/lg_taul.md) | `208` |
| [형리 타울](../03_NPC_Database/lg_taul.md) | 큰 배수로 | 54,15 | lg_taul | `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | [lg_taul_oath](../04_Dialogue_Database/lg_taul_oath.md) | `220` |
| [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md) | 옥문 앞마당 | 24,33 | lg_yard | 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `242` |
| [등불 간수](../03_NPC_Database/lightless_gaol__yard_a.md) | 옥문 앞마당 | 44,36 | lg_yard | 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `254` |
| [사슬잡이 간수](../03_NPC_Database/lightless_gaol__yard_c.md) | 옥문 앞마당 | 35,29 | lg_yard | 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `266` |
| [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) | 첫째 옥 | 21,11 | lg_block | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `277` |
| [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) | 첫째 옥 | 44,12 | lg_block | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `289` |
| [등불 간수](../03_NPC_Database/lightless_gaol__block_a.md) | (이름 없는 구역 `guard_post`) | 24,18 | lg_block | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `301` |
| [사슬잡이 간수](../03_NPC_Database/lightless_gaol__post_b.md) | (이름 없는 구역 `guard_post`) | 27,16 | lg_block | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `312` |
| [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) | (이름 없는 구역 `gaol_upper`) | 157,12 | lg_upper | 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `323` |
| [등불 간수](../03_NPC_Database/lightless_gaol__upper_a.md) | 간수장의 방 | 165,4 | lg_upper | 꺼짐(`lg_gate_up`) | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | `335` |
| [간수장 바스크](../03_NPC_Database/lg_bask.md) | 간수장의 방 | 170,6 | lg_upper | 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`) | [lg_bask](../04_Dialogue_Database/lg_bask.md) | `346` |
| [수금 수사 페넬](../03_NPC_Database/fenel.md) | 왕의 압수품 | 199,5 | house_debt | 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) | [fenel_vault](../04_Dialogue_Database/fenel_vault.md) | `406` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `siena_lost` | — | 첫째 옥 | 25,11 | `lg_riot` 그리고 꺼짐(`lg_free_siena`) |
| `pavel_lost` | — | 첫째 옥 | 35,12 | `lg_riot` 그리고 꺼짐(`lg_free_pavel`) |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 큰 배수로 | [형리 타울](../03_NPC_Database/lg_taul.md) (`lg_taul`) | 1 | `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) | — | `232` |
| 첫째 옥 | 등불 간수 (`lg_turnkey`) | 3 | `lg_riot` 그리고 꺼짐(`lg_gate_up`) | — | `358` |
| 첫째 옥 | 사슬잡이 간수 (`lg_chainman`) | 1 | `lg_riot` 그리고 꺼짐(`lg_gate_up`) | — | `361` |
| 물 감옥 | 물 밑의 죄수 (`lg_drowned_convict`) | 4 | `lg_water_dry` | — | `362` |
| 큰 배수로 | [간수장 바스크](../03_NPC_Database/lg_bask.md) (`lg_bask`) | 1 | `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) | — | `367` |
| 큰 배수로 | 등불 간수 (`lg_turnkey`) | 3 | `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) | — | `376` |
| 큰 배수로 | 사슬잡이 간수 (`lg_chainman`) | 1 | `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) | — | `379` |
| 큰 배수로 | 등불 간수 (`lg_turnkey`) | 2 | `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 `lg_free_pavel` 그리고 꺼짐(`lg_pavel_turned`) | — | `389` |

### 조우 덧붙임(증원·정예·전리품)

**lg_yard** 구역 「옥문 앞마당」 `data/content/regions/lightless_gaol_encounters.json:5`

- 2라운드 증원(난이도 normal 이상, `yard_a`가 살아 있으면): 등불 간수 ×1 — 예고 「간수 하나가 쇠막대로 벽을 칩니다. 그자를 쓰러뜨리지 않으면 옥문에서 등불이 더 나옵니다」 → 「옥문에서 등불이 하나 더 나옵니다」

**lg_block** 구역 「첫째 옥」 `data/content/regions/lightless_gaol_encounters.json:6`

- 2라운드 증원(난이도 normal 이상, `block_a`가 살아 있으면): 등불 간수 ×1 — 예고 「간수가 계단에 대고 등불을 흔듭니다. 그자를 쓰러뜨리지 않으면 위에서 등불이 더 내려옵니다」 → 「계단에서 등불이 하나 더 내려옵니다」

**lg_office** 구역 「간수장의 방」 `data/content/regions/lightless_gaol_encounters.json:7`

- 4라운드 증원(난이도 hard 이상): 등불 간수 ×1 — 예고 「막사에서 침대 끌리는 소리가 들립니다」 → 「막사 간수들이 문을 밀고 들어옵니다」
- 전리품: [간수장의 등유리](../07_Item_and_Equipment_Database/item_gear.md#lantern_glass) — `bask`가 지님

**lg_water** 구역 「물 감옥」 `data/content/regions/lightless_gaol_encounters.json:8`

- 2라운드 증원(난이도 hard 이상): 물 밑의 죄수 ×1 — 예고 「배수구가 울컥거리기 시작합니다」 → 「물 밑에 있던 죄수 하나가 배수구를 짚고 올라옵니다」

**lg_drain** 구역 「큰 배수로」 `data/content/regions/lightless_gaol_encounters.json:9`

- 3라운드 증원(난이도 hard 이상): 등불 간수 ×1 — 예고 「쪽문 너머로 등불들이 늘어섭니다」 → 「간수들이 쪽문으로 들어옵니다」
- 전리품: [간수장의 등유리](../07_Item_and_Equipment_Database/item_gear.md#lantern_glass) — `bask_chase`가 지님
- 전리품: [사형수의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#condemned_hood) — `taul_wild`가 지님

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 옥문 앞마당(`gaol_yard`), 큰 배수로(`storm_drain`), 첫째 옥(`first_gaol`), 물 감옥(`water_gaol`), 간수장의 방(`warden_office`)

## 살펴보기

**우물 벽의 자국** `well_rope` — 감지 DC 11 · 칸 7,40 · 우물 바닥 · `data/maps/lightless_gaol.json:517`

- 성공: 벽을 따라 손바닥으로 두드린 자국이 번들거립니다. 세 번 두드리고, 쉬고, 다시 세 번입니다. 누군가 소리가 위로 닿으라고 여기까지 나왔다가 도로 들어갔습니다. 분명 돌아가야만 할 까닭이 있었을 겁니다. — 켜지는 태그 [`lg_knock_marks`](../10_World_State_and_Flags/flags_klmn.md#lg_knock_marks)
- 실패: 우물 벽 한쪽이 유난히 반들거리는데, 물에 닳았다기에는 자리가 너무 높습니다. 손을 대 보니 꼭 맞습니다.

**벼랑 턱의 그을음 없는 돌** `ledge_soot` — 생존 DC 13 · 칸 29,2 · (이름 없는 구역 `wall_ledge`) · `data/maps/lightless_gaol.json:533`

- 성공: 다른 돌에는 모두 등불 그을음이 앉았는데 이 틈의 둘레만 깨끗합니다. 누가 어깨를 비비며 드나든 겁니다. 안쪽에서 짚 냄새가 나는 것을 보니 감방으로 이어집니다. — 켜지는 태그 [`lg_crack`](../10_World_State_and_Flags/flags_klmn.md#lg_crack)
- 실패: 바위 틈에서 짚 냄새가 새어 나옵니다. 벼랑에 짚이 있을 리 없습니다. 두드려 보니 안쪽이 비었습니다.

**수문 앞의 뼈** `gate_dead` — 의학 DC 12 · 칸 54,9 · 큰 배수로 · `data/maps/lightless_gaol.json:549`

- 성공: 여덟 사람이 수문까지 와서 죽었습니다. 손가락뼈가 쇠살 사이로 나가 있습니다. 감개는 물 건너에 있어서 누군가 남아 감아야 문이 열립니다. 아무도 남겠다고 하지 않았거나, 모두가 남겠다고 했을 겁니다. — 켜지는 태그 [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known)
- 실패: 수문 앞에 뼈가 쌓여 있는데, 몇 사람인지 가려내기도 어렵습니다. 모두 문 쪽으로 쓰러졌습니다. 정작 문을 여는 장치는 이쪽에 보이지 않습니다.

**죄수 명부** `gaol_register` — 조사 DC 12 · 칸 26,17 · (이름 없는 구역 `guard_post`) · `data/maps/lightless_gaol.json:1335`

- 성공: 하벨은 문을 닫으라는 명을 거슬렀고, 시에나는 금지된 노래를 불렀고, 파벨은 저녁이 길다고 말했고, 미로는 편지를 날랐답니다. 위층의 도르나는 판결문을 베꼈고, 아래층의 베라는 등불을 껐습니다. 그런데 파벨의 줄만 잉크 색이 다릅니다. 분명 나중에 써 넣은 이름입니다. — 켜지는 태그 [`lg_register`](../10_World_State_and_Flags/flags_klmn.md#lg_register), [`lg_pavel_ink`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_ink)
- 실패: 명부에는 이름이 여섯입니다. 하벨, 시에나, 파벨, 미로가 있고, 위층에 도르나, 아래층에 베라가 있습니다. 죄목은 번져서 읽을 수 없는데, 그중 한 줄이 어딘가 튑니다. — 켜지는 태그 [`lg_register`](../10_World_State_and_Flags/flags_klmn.md#lg_register)

**빈 감방의 벽** `cell_tally` — 통찰 DC 13 · 칸 31,5 · 첫째 옥 · `data/maps/lightless_gaol.json:1354`

- 성공: 바깥은 십오 년이 지났는데 벽에 그은 날짜는 스무 개에서 끝납니다. 햇빛이 든 적 없는 곳이라 저녁도 반만 들어왔습니다. 여기 갇힌 사람들은 느려졌을 뿐입니다. 벽 밑의 돌 하나는 새로 끼웠습니다. — 켜지는 태그 [`lg_slow_time`](../10_World_State_and_Flags/flags_klmn.md#lg_slow_time)
- 실패: 벽에 날짜를 센 금이 스무 개 그어져 있습니다. 바깥은 열다섯 해가 지났는데 여기는 스무 밤입니다. 벽 밑 어딘가에서는 바람이 새어 나옵니다. — 켜지는 태그 [`lg_slow_time`](../10_World_State_and_Flags/flags_klmn.md#lg_slow_time)

**심문실 화로** `ash_brazier` — 조사 DC 12 · 칸 159,4 · (이름 없는 구역 `question_room`) · `data/maps/lightless_gaol.json:1527`

- 성공: 재 속에 종이가 반쪽 남아 있습니다. 「…왕은 백성의 끝을 세금이라 부를 수 없다. 이에 본 법정은」 거기서 찢겼고, 뒷면에는 간수장의 장갑 자국이 엄지 모양으로 찍혀 있습니다. — 켜지는 태그 [`lg_half`](../10_World_State_and_Flags/flags_klmn.md#lg_half)
- 실패: 당신은 재 속에서 종이 반쪽을 건집니다. 「…백성의 끝을 세금이라 부를 수 없다.」 그 뒤는 찢겨 나갔습니다. 불에 든 종이치고는 용케도 덜 탔네요. — 켜지는 태그 [`lg_half`](../10_World_State_and_Flags/flags_klmn.md#lg_half)

**간수장의 서랍** `warden_desk` — 손재주 DC 15 · 칸 168,4 · 간수장의 방 · `data/maps/lightless_gaol.json:1549`

- 성공: 서랍이 소리 없이 열립니다. 안에는 '아홉 가운데 일곱째'라는 꼬리표가 달린 작은 열쇠와, 접어 둔 왕의 명령서가 있습니다. 「판사는 살려 두어라. 죽이면 그 말이 옳은 것이 된다.」 — 켜지는 태그 [`lg_key_seven`](../10_World_State_and_Flags/flags_klmn.md#lg_key_seven), [`lg_royal_order`](../10_World_State_and_Flags/flags_klmn.md#lg_royal_order)
- 실패: 서랍이 삐걱거려서 손에 잡히는 종이 한 장만 얼른 꺼냈습니다. 왕의 명령서입니다. 「판사는 살려 두어라.」 서랍 안쪽에서는 열쇠 꼬리표가 짤랑거렸습니다. — 켜지는 태그 [`lg_royal_order`](../10_World_State_and_Flags/flags_klmn.md#lg_royal_order)

**압수품 선반** `seal_press` — 조사 DC 12 · 칸 196,4 · 왕의 압수품 · `data/maps/lightless_gaol.json:1901`

- 성공: 왕이 빼앗은 물건마다 꼬리표가 달려 있습니다. 아이의 해시계, 종 없는 종틀, 새벽을 그린 그림이 있고, 맨 끝에 아직 인주가 묻은 법정의 인장이 있습니다. 「하스트 판사. 돌려주지 말 것.」 — 켜지는 태그 [`lg_seal`](../10_World_State_and_Flags/flags_klmn.md#lg_seal)
- 실패: 선반의 물건은 모두 누군가에게서 빼앗은 것이고, 하나하나 꼬리표가 달렸습니다. 맨 끝에 있는 법정 인장에는 '하스트 판사'라고 적혀 있습니다. 나머지 꼬리표는 먼지에 묻혀 읽을 수 없습니다. — 켜지는 태그 [`lg_seal`](../10_World_State_and_Flags/flags_klmn.md#lg_seal)

**문에 새긴 글** `last_door_words` — 통찰 DC 13 · 칸 198,18 · 물 감옥 · `data/maps/lightless_gaol.json:1920`

- 성공: 안쪽에서 판 글자가 문을 뚫고 나와 있습니다. 「[slow]열지 마시오.[/slow]」 문에는 자물쇠가 없습니다. 십오 년 동안 잠긴 적이 없습니다. — 켜지는 태그 [`lg_last_words`](../10_World_State_and_Flags/flags_klmn.md#lg_last_words)
- 실패: 문에 글이 새겨져 있습니다. 「열지 마시오」 그런데 획의 깊이가 이상합니다. 문 앞에 서서도 어느 쪽에서 한 말인지 헷갈립니다. — 켜지는 태그 [`lg_last_words`](../10_World_State_and_Flags/flags_klmn.md#lg_last_words)

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `drain_wicket` | 문(잠김) | 구역 밖 | 49,34 | 잠김 DC 20, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `437` |
| `storm_gate` | 문(잠김) | 구역 밖 | 53,7 | 잠김 DC 25<br>내구 45 · AC 19 | `448` |
| `storm_winch` | 장치 | 큰 배수로 | 61,33 | 쓸 수 있는 조건: (`lg_saved_1` 또는 `lg_drain_known`)<br>작동 → 문 [53.0, 7.0]<br>작동 → 바닥 무너짐 drain_vault<br>작동 → 깃발 `lg_gate_up` 켬 · note {"en": "The iron gate shrieks upward, and wind comes in", "ko": "쇠수문이 비명 같은 소리를 내며 올라갑니다. 바람이 들어옵니다"}<br>내구 30 · AC 19 | `459` |
| `snuff_lamp_yard_w` | 장치 | 옥문 앞마당 | 27,31 | 작동 → 빛 lamp_yard_w<br>내구 30 · AC 19 | `481` |
| `snuff_lamp_yard_e` | 장치 | 옥문 앞마당 | 41,31 | 작동 → 빛 lamp_yard_e<br>내구 30 · AC 19 | `491` |
| `yard_crate` | 상자·담긴 물건 | 옥문 앞마당 | 46,39 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `500` |
| `ledge_crate` | 상자·담긴 물건 | (이름 없는 구역 `wall_ledge`) | 14,12 | 안에 든 것: [어둠의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_darkness) ×3, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 8 · AC 15 | `501` |
| `drain_chest` | 상자·담긴 물건(잠김) | 큰 배수로 | 62,10 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>정해진 전리품: [그늘 두른 가죽 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#shade_cloaked_leather)<br>내구 12 · AC 15 | `504` |
| `cell_havel` | 문(잠김) | 첫째 옥 | 20,9 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1077` |
| `cell_siena` | 문(잠김) | 첫째 옥 | 25,9 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1088` |
| `cell_empty` | 문(잠김) | 첫째 옥 | 30,9 | 잠김 DC 10, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1099` |
| `cell_pavel` | 문(잠김) | 첫째 옥 | 35,9 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1110` |
| `cell_miro` | 문(잠김) | 첫째 옥 | 40,9 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1121` |
| `post_door` | 문 | 옥사 | 32,18 | 내구 45 · AC 19 | `1132` |
| `store_door` | 문(잠김) | 옥사 | 38,18 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1142` |
| `snuff_lamp_corr_w` | 장치 | 첫째 옥 | 23,10 | 작동 → 빛 lamp_corr_w<br>내구 30 · AC 19 | `1153` |
| `snuff_lamp_corr_e` | 장치 | 첫째 옥 | 42,10 | 작동 → 빛 lamp_corr_e<br>내구 30 · AC 19 | `1163` |
| `snuff_lamp_hall` | 장치 | (이름 없는 구역 `gate_hall`) | 33,21 | 작동 → 빛 lamp_hall<br>내구 30 · AC 19 | `1173` |
| `snuff_lamp_post` | 장치 | (이름 없는 구역 `guard_post`) | 30,18 | 작동 → 빛 lamp_post<br>내구 30 · AC 19 | `1183` |
| `snuff_lamp_mess` | 장치 | (이름 없는 구역 `guard_post`) | 25,22 | 작동 → 빛 lamp_mess<br>내구 30 · AC 19 | `1193` |
| `shackle_havel` | 장치 | 첫째 옥 | 22,7 | 쓸 수 있는 조건: `lg_met_havel`<br>작동 → 깃발 `lg_free_havel` 켬 · note {"en": "Footsteps fade toward the drain", "ko": "배수로 쪽으로 발소리가 멀어집니다"}<br>작동 → 깃발 `lg_saved_1` 켬(lg_saved 1.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_3` 켬(lg_saved 3.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_6` 켬(lg_saved 6.0개를 모두 하면)<br>내구 30 · AC 19 | `1203` |
| `shackle_siena` | 장치 | 첫째 옥 | 27,7 | 쓸 수 있는 조건: `lg_met_siena` 그리고 꺼짐(`lg_riot`)<br>작동 → 깃발 `lg_free_siena` 켬 · note {"en": "Footsteps fade toward the drain", "ko": "배수로 쪽으로 발소리가 멀어집니다"}<br>작동 → 깃발 `lg_saved_1` 켬(lg_saved 1.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_3` 켬(lg_saved 3.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_6` 켬(lg_saved 6.0개를 모두 하면)<br>내구 30 · AC 19 | `1226` |
| `shackle_pavel` | 장치 | 첫째 옥 | 37,7 | 쓸 수 있는 조건: `lg_met_pavel` 그리고 꺼짐(`lg_riot`)<br>작동 → 깃발 `lg_free_pavel` 켬 · note {"en": "Footsteps fade toward the drain", "ko": "배수로 쪽으로 발소리가 멀어집니다"}<br>작동 → 깃발 `lg_saved_1` 켬(lg_saved 1.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_3` 켬(lg_saved 3.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_6` 켬(lg_saved 6.0개를 모두 하면)<br>내구 30 · AC 19 | `1249` |
| `shackle_miro` | 장치 | 첫째 옥 | 39,8 | 쓸 수 있는 조건: `lg_met_miro`<br>작동 → 깃발 `lg_free_miro` 켬 · note {"en": "Footsteps fade toward the drain", "ko": "배수로 쪽으로 발소리가 멀어집니다"}<br>작동 → 깃발 `lg_saved_1` 켬(lg_saved 1.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_3` 켬(lg_saved 3.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_6` 켬(lg_saved 6.0개를 모두 하면)<br>내구 30 · AC 19 | `1272` |
| `key_board` | 상자·담긴 물건 | (이름 없는 구역 `guard_post`) | 22,15 | 안에 든 것: [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys) ×1<br>내구 10 · AC 13 | `1294` |
| `master_bar` | 장치 | (이름 없는 구역 `guard_post`) | 19,16 | 작동 → 문 [20.0, 9.0]<br>작동 → 문 [25.0, 9.0]<br>작동 → 문 [35.0, 9.0]<br>작동 → 문 [40.0, 9.0]<br>작동 → 깃발 `lg_riot` 켬 · note {"en": "The iron doors swing wide together, and the corridor fills with shouting", "ko": "쇠문이 한꺼번에 열립니다. 복도가 고함으로 가득 찹니다"}<br>내구 30 · AC 19 | `1296` |
| `store_chest` | 상자·담긴 물건(잠김) | (이름 없는 구역 `gaol_store`) | 46,22 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×2, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 12 · AC 15 | `1320` |
| `mess_crate` | 상자·담긴 물건 | (이름 없는 구역 `guard_post`) | 20,22 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×3<br>내구 8 · AC 15 | `1330` |
| `store_crate` | 상자·담긴 물건 | (이름 없는 구역 `gaol_store`) | 40,17 | 안에 든 것: [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `1331` |
| `snuff_lamp_upper` | 장치 | (이름 없는 구역 `gaol_upper`) | 165,11 | 작동 → 빛 lamp_upper<br>내구 30 · AC 19 | `1448` |
| `snuff_lamp_barrack` | 장치 | (이름 없는 구역 `gaol_upper`) | 160,20 | 작동 → 빛 lamp_barrack<br>내구 30 · AC 19 | `1458` |
| `question_door` | 문(잠김) | 심문실과 간수장의 방 | 156,10 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1468` |
| `office_door` | 문 | 심문실과 간수장의 방 | 169,10 | 내구 45 · AC 19 | `1479` |
| `shackle_dorna` | 장치 | (이름 없는 구역 `question_room`) | 155,6 | 쓸 수 있는 조건: `lg_met_dorna`<br>작동 → 깃발 `lg_free_dorna` 켬 · note {"en": "Footsteps fade toward the drain", "ko": "배수로 쪽으로 발소리가 멀어집니다"}<br>작동 → 깃발 `lg_saved_1` 켬(lg_saved 1.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_3` 켬(lg_saved 3.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_6` 켬(lg_saved 6.0개를 모두 하면)<br>내구 30 · AC 19 | `1489` |
| `warden_chest` | 상자·담긴 물건(잠김) | 간수장의 방 | 164,8 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×160, [간수장의 등유리](../07_Item_and_Equipment_Database/item_gear.md#lantern_glass) ×1, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 12 · AC 15 | `1513` |
| `barrack_crate` | 상자·담긴 물건 | (이름 없는 구역 `gaol_upper`) | 163,17 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×26, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>내구 8 · AC 15 | `1523` |
| `vault_door` | 문(잠김) | 물 감옥 | 204,4 | 잠김 DC 25<br>내구 45 · AC 19 | `1651` |
| `last_door` | 문 | 물 감옥 | 197,19 | 내구 45 · AC 19 | `1662` |
| `deep_door` | 문(잠김) | 물 감옥 | 218,19 | 잠김 DC 15, 열쇠 `lg_cell_keys`<br>내구 45 · AC 19 | `1672` |
| `nine_1` | 장치 | (이름 없는 구역 `nine_locks`) | 207,7 | 판정 손재주 DC 14<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1683` |
| `nine_2` | 장치 | (이름 없는 구역 `nine_locks`) | 209,7 | 판정 손재주 DC 17<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1701` |
| `nine_3` | 장치 | (이름 없는 구역 `nine_locks`) | 211,7 | 판정 운동 DC 16<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1719` |
| `nine_4` | 장치 | (이름 없는 구역 `nine_locks`) | 213,7 | 판정 비전학 DC 15<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1737` |
| `nine_5` | 장치 | (이름 없는 구역 `nine_locks`) | 217,7 | 판정 역사 DC 14<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1755` |
| `nine_6` | 장치 | (이름 없는 구역 `nine_locks`) | 219,7 | 판정 감지 DC 15<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1773` |
| `nine_7` | 장치 | (이름 없는 구역 `nine_locks`) | 209,2 | 쓸 수 있는 조건: `lg_key_seven`<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1791` |
| `nine_8` | 장치 | (이름 없는 구역 `nine_locks`) | 212,2 | 쓸 수 있는 조건: `lg_wax_mold`<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1809` |
| `nine_9` | 장치 | (이름 없는 구역 `nine_locks`) | 216,2 | 쓸 수 있는 조건: `lg_taul_wire`<br>작동 → 깃발 `lg_vault_open` 켬(lg_nine 9.0개를 모두 하면)<br>내구 30 · AC 19 | `1827` |
| `royal_seizures` | 상자·담긴 물건(잠김) | 왕의 압수품 | 197,2 | 잠김 DC 0<br>안에 든 것: [낮을 세던 검](../07_Item_and_Equipment_Database/magic_weapons.md#day_counter) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×240, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 12 · AC 15 | `1846` |
| `water_valve` | 장치 | 물 감옥 | 198,10 | 작동 → 깃발 `lg_water_dry` 켬 · note {"en": "Black water spins away. On the floor beneath it, several shapes stand up", "ko": "검은 물이 소용돌이치며 빠집니다. 드러난 바닥에서 여럿이 일어섭니다"}<br>내구 30 · AC 19 | `1857` |
| `shackle_vera` | 장치 | 물 감옥 | 202,14 | 쓸 수 있는 조건: `lg_met_vera`<br>작동 → 깃발 `lg_free_vera` 켬 · note {"en": "Footsteps fade toward the drain", "ko": "배수로 쪽으로 발소리가 멀어집니다"}<br>작동 → 깃발 `lg_saved_1` 켬(lg_saved 1.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_3` 켬(lg_saved 3.0개를 모두 하면)<br>작동 → 깃발 `lg_saved_6` 켬(lg_saved 6.0개를 모두 하면)<br>내구 30 · AC 19 | `1874` |
| `deep_crate` | 상자·담긴 물건 | (이름 없는 구역 `deep_passage`) | 221,23 | 안에 든 것: [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `1896` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 무너진 비계를 타고 벼랑 턱에 | 비계를 타고 우물 바닥에 | 사다리 | 우물 바닥 13,34 | (이름 없는 구역 `wall_ledge`) 14,29 | 항상 |
| 벽 틈으로 빈 감방에 | 벽 틈으로 벼랑 턱에 | 굴 입구 | (이름 없는 구역 `wall_ledge`) 31,3 | 첫째 옥 31,7 | 항상 |
| 물받이를 타고 2층 환기구에 | 환기구로 벼랑 턱에 | 사다리 | (이름 없는 구역 `wall_ledge`) 16,18 | (이름 없는 구역 `gaol_upper`) 152,12 | 항상 |
| 깊은 독방으로 내려가기 | 물 감옥 뒷길로 오르기 | 사다리 | (이름 없는 구역 `deep_passage`) 221,21 | 판사의 독방 113,14 | 항상 |
| 토사 물길로 배수로에 | 토사 물길로 물 감옥에 | 굴 입구 | (이름 없는 구역 `deep_passage`) 202,22 | 큰 배수로 51,38 | 저쪽 끝에서만 열 수 있음 → [`lg_pipe_open`](../10_World_State_and_Flags/flags_klmn.md#lg_pipe_open)<br>막힌 쪽 글: 「안쪽에서 쇠살이 물려 있습니다. 물 감옥 쪽에서 밀어야 열리겠습니다.」<br>열릴 때: 「당신은 쇠살을 밀어냈습니다. 이제 배수로와 물 감옥이 이어졌습니다」 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 물 감옥 222,16 | (이름 없는 구역 `gaol_store`) 46,19 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 첫째 옥 46,7 | (이름 없는 구역 `gaol_upper`) 179,4 | 항상 |

## 숨은 것과 함정

- 숨은 문 `vault_backdoor` 칸 198,8 — 감지·조사 DC 17(물 감옥)
- 함정 `drain_blades` 칸 57,24 — 발견 DC 14, 해체 DC 15, 내성 민첩 DC 14, 4d6 slashing · 해체하면 [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) ×1, [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) ×1
- 한쪽에서만 열리는 지름길: 토사 물길로 배수로에
- 판정으로만 드러나는 단서: 우물 벽의 자국(감지 DC 11) → `lg_knock_marks`
- 판정으로만 드러나는 단서: 벼랑 턱의 그을음 없는 돌(생존 DC 13) → `lg_crack`
- 판정으로만 드러나는 단서: 수문 앞의 뼈(의학 DC 12) → `lg_drain_known`
- 판정으로만 드러나는 단서: 죄수 명부(조사 DC 12) → `lg_register`, `lg_pavel_ink`
- 판정으로만 드러나는 단서: 빈 감방의 벽(통찰 DC 13) → `lg_slow_time`
- 판정으로만 드러나는 단서: 심문실 화로(조사 DC 12) → `lg_half`
- 판정으로만 드러나는 단서: 간수장의 서랍(손재주 DC 15) → `lg_key_seven`, `lg_royal_order`
- 판정으로만 드러나는 단서: 압수품 선반(조사 DC 12) → `lg_seal`
- 판정으로만 드러나는 단서: 문에 새긴 글(통찰 DC 13) → `lg_last_words`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| 옥문 앞마당 | lg_yard | (`lg_pass` 또는 `lg_dealt`) | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| gate_hall | lg_block | (`lg_pass` 또는 `lg_dealt`) | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| 첫째 옥 | lg_block | (`lg_pass` 또는 `lg_dealt`) | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| guard_post | lg_block | (`lg_pass` 또는 `lg_dealt`) | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| gaol_upper | lg_upper | (`lg_pass` 또는 `lg_dealt`) | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |
| 간수장의 방 | lg_upper | (`lg_pass` 또는 `lg_dealt`) | …어둠이 움직였다. 거기 누구냐. 등불을 들어라. |

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) | 지도 표시 | 열린 수문 {"cell": [53.0, 3.0]} | `data/maps/lightless_gaol.json:817` |
| 깃발이 켜지면 [`lg_vault_open`](../10_World_State_and_Flags/flags_klmn.md#lg_vault_open) | 자물쇠 열림 | {"object": "vault_door"} | `data/maps/lightless_gaol.json:818` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "cell_havel"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "cell_siena"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "cell_empty"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "cell_pavel"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "cell_miro"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "store_door"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "question_door"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "deep_door"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 자물쇠 열림 | {"object": "drain_wicket"} | `data/maps/lightless_gaol.json:819` |
| 깃발이 켜지면 [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) | 자물쇠 열림 | {"object": "storm_gate"} | `data/maps/lightless_gaol.json:833` |
| 깃발이 켜지면 [`lg_register`](../10_World_State_and_Flags/flags_klmn.md#lg_register) | 지도 표시 | 심문실 — 도르나 {"cell": [156.0, 10.0]} | `data/maps/lightless_gaol.json:834` |
| 깃발이 켜지면 [`lg_register`](../10_World_State_and_Flags/flags_klmn.md#lg_register) | 지도 표시 | 물 감옥 — 베라 {"cell": [202.0, 14.0]} | `data/maps/lightless_gaol.json:834` |
| 깃발이 켜지면 [`lg_drain_known`](../10_World_State_and_Flags/flags_klmn.md#lg_drain_known) | 지도 표시 | 배수로 수문 감개 {"object": "storm_winch"} | `data/maps/lightless_gaol.json:838` |
| 물이 빠짐 `lg_water_dry` | 물 | {"note": "물 감옥 — 감방 바닥"} | `data/maps/lightless_gaol.json:675` |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_fenel`](../10_World_State_and_Flags/flags_def.md#dead_fenel) | 사라짐: 수금 수사 페넬 |
| [`dead_lg_bask`](../10_World_State_and_Flags/flags_def.md#dead_lg_bask) | 사라짐: 간수장 바스크 ×2 |
| [`dead_lg_dorna`](../10_World_State_and_Flags/flags_def.md#dead_lg_dorna) | 사라짐: 서기 도르나 ×2 |
| [`dead_lg_havel`](../10_World_State_and_Flags/flags_def.md#dead_lg_havel) | 사라짐: 재망토 하벨 ×2 |
| [`dead_lg_miro`](../10_World_State_and_Flags/flags_def.md#dead_lg_miro) | 사라짐: 심부름꾼 미로 ×2 |
| [`dead_lg_pavel`](../10_World_State_and_Flags/flags_def.md#dead_lg_pavel) | 사라짐: 빵장수 파벨 ×2 |
| [`dead_lg_roen`](../10_World_State_and_Flags/flags_def.md#dead_lg_roen) | 사라짐: 판사 로엔 하스트 ×2 |
| [`dead_lg_siena`](../10_World_State_and_Flags/flags_def.md#dead_lg_siena) | 사라짐: 노래꾼 시에나 ×2 |
| [`dead_lg_taul`](../10_World_State_and_Flags/flags_def.md#dead_lg_taul) | 사라짐: 형리 타울 ×3 |
| [`dead_lg_vera`](../10_World_State_and_Flags/flags_def.md#dead_lg_vera) | 사라짐: 등지기 베라 ×2 |
| [`fenel_vault_done`](../10_World_State_and_Flags/flags_def.md#fenel_vault_done) | 사라짐: 수금 수사 페넬 |
| [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) | 사라짐: 간수장 바스크; 사라짐: 등불 간수 ×5; 사라짐: 사슬잡이 간수 |
| [`lg_fled`](../10_World_State_and_Flags/flags_klmn.md#lg_fled) | 사라짐: 재망토 하벨; 사라짐: 형리 타울 ×2; 사라짐: 간수장 바스크; 사라짐: 등불 간수 ×5; 사라짐: 사슬잡이 간수 |
| [`lg_free_dorna`](../10_World_State_and_Flags/flags_klmn.md#lg_free_dorna) | 사라짐: 서기 도르나; 나타남: 서기 도르나 |
| [`lg_free_havel`](../10_World_State_and_Flags/flags_klmn.md#lg_free_havel) | 사라짐: 재망토 하벨; 나타남: 재망토 하벨 |
| [`lg_free_miro`](../10_World_State_and_Flags/flags_klmn.md#lg_free_miro) | 사라짐: 심부름꾼 미로; 나타남: 심부름꾼 미로 |
| [`lg_free_pavel`](../10_World_State_and_Flags/flags_klmn.md#lg_free_pavel) | 사라짐: 빵장수 파벨; 나타남: 빵장수 파벨; 나타남: 등불 간수 ×2; 사라짐: 장면 인물 pavel_lost |
| [`lg_free_siena`](../10_World_State_and_Flags/flags_klmn.md#lg_free_siena) | 사라짐: 노래꾼 시에나; 나타남: 노래꾼 시에나; 사라짐: 장면 인물 siena_lost |
| [`lg_free_vera`](../10_World_State_and_Flags/flags_klmn.md#lg_free_vera) | 사라짐: 등지기 베라; 나타남: 등지기 베라 |
| [`lg_gate_up`](../10_World_State_and_Flags/flags_klmn.md#lg_gate_up) | 사라짐: 노래꾼 시에나; 사라짐: 빵장수 파벨; 사라짐: 심부름꾼 미로; 사라짐: 서기 도르나; 사라짐: 등지기 베라; 사라짐: 판사 로엔 하스트; 사라짐: 등불 간수 ×10; 사라짐: 사슬잡이 간수 ×3; 사라짐: 간수장 바스크; 사라짐: 수금 수사 페넬; 나타남: 형리 타울; 나타남: 간수장 바스크; 나타남: 등불 간수 ×5; 나타남: 사슬잡이 간수 |
| [`lg_held`](../10_World_State_and_Flags/flags_klmn.md#lg_held) | 사라짐: 재망토 하벨; 사라짐: 형리 타울 ×2; 사라짐: 간수장 바스크; 사라짐: 등불 간수 ×5; 사라짐: 사슬잡이 간수 |
| [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) | 사라짐: 판사 로엔 하스트; 나타남: 판사 로엔 하스트 |
| [`lg_pavel_turned`](../10_World_State_and_Flags/flags_klmn.md#lg_pavel_turned) | 사라짐: 등불 간수 ×2 |
| [`lg_riot`](../10_World_State_and_Flags/flags_klmn.md#lg_riot) | 사라짐: 노래꾼 시에나; 사라짐: 빵장수 파벨; 사라짐: 등불 간수 ×4; 사라짐: 사슬잡이 간수; 나타남: 등불 간수 ×3; 나타남: 사슬잡이 간수; 나타남: 장면 인물 siena_lost; 나타남: 장면 인물 pavel_lost |
| [`lg_taul_ended`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_ended) | 사라짐: 형리 타울 |
| [`lg_taul_oath`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_oath) | 사라짐: 형리 타울; 나타남: 형리 타울 |
| [`lg_taul_wild`](../10_World_State_and_Flags/flags_klmn.md#lg_taul_wild) | 사라짐: 형리 타울; 나타남: 형리 타울 |
| [`lg_water_dry`](../10_World_State_and_Flags/flags_klmn.md#lg_water_dry) | 나타남: 등지기 베라; 나타남: 물 밑의 죄수 ×4 |
| [`spared_fenel`](../10_World_State_and_Flags/flags_stuv.md#spared_fenel) | 나타남: 수금 수사 페넬 |

- 버티기 전투(구역 「큰 배수로」): 4라운드. 조건 `lg_gate_up`. 예고 「사슬 끄는 소리가 뒤에서 온다 — 네 라운드를 버티거나 수문 밖으로 달려라」 → 끝 「마지막 사람이 수문을 빠져나갔습니다. 등불들이 멈칫하더니 돌아섭니다」 → 켜지는 깃발 [`lg_held`](../10_World_State_and_Flags/flags_klmn.md#lg_held)
- 빠져나갈 수 있는 전투(구역 「큰 배수로」, 세력 `lg_pursuit`): 켜짐 lg_fled 꺼짐 없음
- 함께 싸우는 아군: 세력 `lg_taul`, 구역 「큰 배수로」, 조건 `lg_taul_oath`
- 함께 싸우는 아군: 세력 `lg_freed_fighter`, 구역 「큰 배수로」, 조건 `lg_free_havel`
- 무너지는 바닥 1곳: `drain_vault`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [dead_gaol_eight](../04_Dialogue_Database/dead_gaol_eight.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `gate_dead` — `corpse` 그리고 꺼짐(`dead_gaol_eight_done`) |
| 대화 | [fenel_vault](../04_Dialogue_Database/fenel_vault.md) | 의 수금 수사 페넬에게 말 걸기(칸 199,5) — 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) |
| 대화 | [lg_bask](../04_Dialogue_Database/lg_bask.md) | 의 간수장 바스크에게 말 걸기(칸 170,6) — 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`) |
| 대화 | [lg_descend](../04_Dialogue_Database/lg_descend.md) | 구역 진입:  구역 「우물 바닥」(`well_bottom`) — 꺼짐(`lg_gate_up`) |
| 대화 | [lg_dorna](../04_Dialogue_Database/lg_dorna.md) | 의 서기 도르나에게 말 걸기(칸 154,6) — 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`) |
| 대화 | [lg_havel](../04_Dialogue_Database/lg_havel.md) | 의 재망토 하벨에게 말 걸기(칸 20,6) — 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`) |
| 대화 | [lg_miro](../04_Dialogue_Database/lg_miro.md) | 의 심부름꾼 미로에게 말 걸기(칸 41,7) — 꺼짐(`lg_free_miro`) 그리고 꺼짐(`dead_lg_miro`) |
| 대화 | [lg_pavel](../04_Dialogue_Database/lg_pavel.md) | 의 빵장수 파벨에게 말 걸기(칸 36,6) — 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`) |
| 대화 | [lg_roen](../04_Dialogue_Database/lg_roen.md) | 의 판사 로엔 하스트에게 말 걸기(칸 130,9) — 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) |
| 대화 | [lg_siena](../04_Dialogue_Database/lg_siena.md) | 의 노래꾼 시에나에게 말 걸기(칸 26,6) — 꺼짐(`lg_free_siena`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_siena`) |
| 대화 | [lg_taul](../04_Dialogue_Database/lg_taul.md) | 의 형리 타울에게 말 걸기(칸 197,22) — 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`) |
| 대화 | [lg_taul_oath](../04_Dialogue_Database/lg_taul_oath.md) | 의 형리 타울에게 말 걸기(칸 54,15) — `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) |
| 대화 | [lg_turnkey](../04_Dialogue_Database/lg_turnkey.md) | 의 등불 간수에게 말 걸기(칸 24,33) — 꺼짐(`lg_gate_up`); 의 등불 간수에게 말 걸기(칸 44,36) — 꺼짐(`lg_gate_up`); 의 사슬잡이 간수에게 말 걸기(칸 35,29) — 꺼짐(`lg_gate_up`); 의 등불 간수에게 말 걸기(칸 21,11) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`); 의 등불 간수에게 말 걸기(칸 44,12) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`); 의 등불 간수에게 말 걸기(칸 24,18) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`); 의 사슬잡이 간수에게 말 걸기(칸 27,16) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`); 의 등불 간수에게 말 걸기(칸 157,12) — 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`); 의 등불 간수에게 말 걸기(칸 165,4) — 꺼짐(`lg_gate_up`) |
| 대화 | [lg_vera](../04_Dialogue_Database/lg_vera.md) | 의 등지기 베라에게 말 걸기(칸 202,13) — 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`) |
| 대화 | [lg_waiting](../04_Dialogue_Database/lg_waiting.md) | 의 노래꾼 시에나에게 말 걸기(칸 51,11) — `lg_free_siena` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_siena`); 의 빵장수 파벨에게 말 걸기(칸 54,12) — `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`); 의 심부름꾼 미로에게 말 걸기(칸 52,12) — `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`); 의 서기 도르나에게 말 걸기(칸 51,13) — `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`); 의 등지기 베라에게 말 걸기(칸 54,10) — `lg_free_vera` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_vera`); 의 재망토 하벨에게 말 걸기(칸 53,14) — `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`); 의 판사 로엔 하스트에게 말 걸기(칸 52,10) — `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) |
| 컷신 | [lightless_gaol_arrive](../06_Event_Database/cutscenes.md#lightless_gaol_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [등불 없는 탈출](../05_Quest_Database/sq_gaolbreak.md) | 퀘스트 단계 gate, 퀘스트 단계 home_one (완료), 퀘스트 단계 home_six (완료), 퀘스트 단계 home_three (완료), 퀘스트 단계 listen, 퀘스트 단계 riot, 퀘스트 단계 rule, 퀘스트 단계 run, 퀘스트 단계 six, 퀘스트 시작 |
| [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) | 퀘스트 단계 bask, 퀘스트 단계 end_sold (완료), 퀘스트 단계 end_walks (완료), 퀘스트 단계 end_written (완료), 퀘스트 단계 half, 퀘스트 단계 walks, 퀘스트 단계 written, 퀘스트 시작 |
| [마지막 형](../05_Quest_Database/sq_last_sentence.md) | 퀘스트 단계 door, 퀘스트 단계 end_done (완료), 퀘스트 단계 end_left (완료), 퀘스트 단계 end_loose (완료), 퀘스트 단계 end_oath (완료), 퀘스트 단계 end_wild (완료), 퀘스트 단계 oath, 퀘스트 단계 wild, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 시체 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`)<br>품·시체 — 판사 로엔 하스트 `roen_wait` — 조건: `lg_judge_free` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_roen`) |
| [간수장의 등유리](../07_Item_and_Equipment_Database/item_gear.md#lantern_glass) | 물체·상자 `warden_chest`(잠김 DC 20)<br>이름 있는 전리품 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`)<br>이름 있는 전리품 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) |
| [감방 열쇠 뭉치](../07_Item_and_Equipment_Database/item_misc.md#lg_cell_keys) | 물체·상자 `key_board` |
| [강철 칙령의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlet_of_the_iron_decree) | 이름 있는 전리품 — 등불 간수 `upper_a` — 조건: 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 서기 도르나 2명(총 ×2)<br>품·시체 — 재망토 하벨 `havel` — 조건: 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`)<br>품·시체 — 심부름꾼 미로 2명(총 ×2)<br>품·시체 — 빵장수 파벨 2명(총 ×2)<br>품·시체 — 판사 로엔 하스트 2명(총 ×2)<br>품·시체 — 노래꾼 시에나 2명(총 ×2)<br>품·시체 — 등지기 베라 2명(총 ×2) |
| [곰팡이 핀 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#moulded_cheese_wedge) | 시체 — 형리 타울 `taul` — 조건: 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 등불 간수 2명(총 ×2)<br>시체 — 형리 타울 `taul_ally` — 조건: `lg_taul_oath` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`) |
| [그늘 두른 가죽 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#shade_cloaked_leather) | 정해진 상자 `drain_chest` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `yard_crate` ×18<br>물체·상자 `drain_chest`(잠김 DC 15) ×70<br>물체·상자 `store_chest`(잠김 DC 15) ×90<br>물체·상자 `mess_crate` ×14<br>물체·상자 `warden_chest`(잠김 DC 20) ×160<br>물체·상자 `barrack_crate` ×26<br>물체·상자 `royal_seizures`(잠김 DC 0) ×240<br>시체 — 간수장 바스크 2명(총 ×19)<br>시체 — 등불 간수 13명(총 ×125)<br>시체 — 사슬잡이 간수 2명(총 ×21)<br>품·시체 — 서기 도르나 2명(총 ×3)<br>품·시체 — 수금 수사 페넬 `fenel_vault` ×11 — 조건: 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))<br>품·시체 — 재망토 하벨 2명(총 ×20)<br>품·시체 — 심부름꾼 미로 2명(총 ×3)<br>품·시체 — 빵장수 파벨 2명(총 ×3)<br>품·시체 — 판사 로엔 하스트 2명(총 ×14)<br>품·시체 — 노래꾼 시에나 2명(총 ×2)<br>품·시체 — 등지기 베라 2명(총 ×2)<br>시체 — 물 밑의 죄수 3명(총 ×27)<br>증원 시체 — 등불 간수(조우 `lg_block`) ×6<br>증원 시체 — 등불 간수(조우 `lg_drain`) ×15<br>증원 시체 — 등불 간수(조우 `lg_office`) ×6<br>증원 시체 — 물 밑의 죄수(조우 `lg_water`) ×7<br>증원 시체 — 등불 간수(조우 `lg_yard`) ×12 |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `store_crate` ×2 |
| [날을 센 나무패](../07_Item_and_Equipment_Database/item_material.md#gaol_tally) | 시체 — 등불 간수 8명(총 ×9)<br>시체 — 사슬잡이 간수 4명(총 ×5)<br>시체 — 형리 타울 `taul` — 조건: 꺼짐(`lg_taul_oath`) 그리고 꺼짐(`lg_taul_wild`) 그리고 꺼짐(`lg_taul_ended`) 그리고 꺼짐(`dead_lg_taul`)<br>시체 — 물 밑의 죄수 `water_1` ×2 — 조건: `lg_water_dry`<br>증원 시체 — 등불 간수(조우 `lg_drain`)<br>증원 시체 — 물 밑의 죄수(조우 `lg_water`) |
| [낮을 세던 검](../07_Item_and_Equipment_Database/magic_weapons.md#day_counter) | 물체·상자 `royal_seizures`(잠김 DC 0) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 시체 — 등불 간수 `chase_1` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 품·시체 — 등지기 베라 `vera` — 조건: 꺼짐(`lg_free_vera`) 그리고 `lg_water_dry` 그리고 꺼짐(`dead_lg_vera`) |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 시체 — 사슬잡이 간수 `riot_3` — 조건: `lg_riot` 그리고 꺼짐(`lg_gate_up`) |
| [대검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatsword) | 품·시체 — 재망토 하벨 `havel_wait` — 조건: `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) |
| [로엔의 판결문](../07_Item_and_Equipment_Database/magic_accessories.md#roens_verdict) | 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1 |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 시체 — 등불 간수 `chase_3` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`)<br>품·시체 — 빵장수 파벨 `pavel_wait` — 조건: `lg_free_pavel` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_pavel`)<br>시체 — 물 밑의 죄수 `water_3` — 조건: `lg_water_dry`<br>증원 시체 — 등불 간수(조우 `lg_office`) |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 품·시체 — 수금 수사 페넬 `fenel_vault` — 조건: 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `yard_crate`<br>물체·상자 `store_crate`<br>물체·상자 `deep_crate` |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 등불 간수 5명(총 ×7)<br>시체 — 사슬잡이 간수 3명(총 ×4)<br>증원 시체 — 등불 간수(조우 `lg_drain`)<br>증원 시체 — 등불 간수(조우 `lg_office`) ×2<br>증원 시체 — 물 밑의 죄수(조우 `lg_water`) ×2 |
| [사형수의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#condemned_hood) | 이름 있는 전리품 — 형리 타울 `taul_wild` — 조건: `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`)<br>대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1<br>대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `ledge_crate`<br>물체·상자 `drain_chest`(잠김 DC 15)<br>물체·상자 `store_chest`(잠김 DC 15)<br>물체·상자 `deep_crate` |
| [생선 머리](../07_Item_and_Equipment_Database/item_food.md#fish_head) | 시체 — 등불 간수 `betray_0` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 `lg_free_pavel` 그리고 꺼짐(`lg_pavel_turned`) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `store_chest`(잠김 DC 15) ×2 |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 품·시체 — 서기 도르나 `dorna_wait` — 조건: `lg_free_dorna` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_dorna`)<br>품·시체 — 심부름꾼 미로 `miro_wait` — 조건: `lg_free_miro` 그리고 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_miro`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`)<br>시체 — 등불 간수 6명(총 ×6)<br>시체 — 사슬잡이 간수 `riot_3` — 조건: `lg_riot` 그리고 꺼짐(`lg_gate_up`)<br>시체 — 물 밑의 죄수 3명(총 ×3)<br>증원 시체 — 물 밑의 죄수(조우 `lg_water`)<br>증원 시체 — 등불 간수(조우 `lg_yard`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 품·시체 — 빵장수 파벨 `pavel` — 조건: 꺼짐(`lg_free_pavel`) 그리고 꺼짐(`lg_riot`) 그리고 꺼짐(`dead_lg_pavel`) |
| [양파](../07_Item_and_Equipment_Database/item_food.md#onion) | 증원 시체 — 물 밑의 죄수(조우 `lg_water`) |
| [어둠의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_darkness) | 물체·상자 `ledge_crate` ×3 |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 형리 타울 `taul_wild` — 조건: `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`)<br>증원 시체 — 등불 간수(조우 `lg_block`) |
| [얼룩 달걀](../07_Item_and_Equipment_Database/item_food.md#speckled_egg) | 시체 — 등불 간수 `yard_b` — 조건: 꺼짐(`lg_gate_up`) |
| [옛 영웅의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_the_old_hero) | 이름 있는 전리품 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`)<br>이름 있는 전리품 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`) |
| [완두콩 수프](../07_Item_and_Equipment_Database/item_food.md#split_pea_soup) | 시체 — 물 밑의 죄수 `water_0` — 조건: `lg_water_dry` |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 함정 `drain_blades` 해체(DC 15) |
| [자두 탄산주](../07_Item_and_Equipment_Database/item_food.md#plum_fizz) | 시체 — 등불 간수 `riot_1` — 조건: `lg_riot` 그리고 꺼짐(`lg_gate_up`)<br>품·시체 — 판사 로엔 하스트 `roen` — 조건: 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`)<br>시체 — 물 밑의 죄수 `water_1` — 조건: `lg_water_dry` |
| [잡탕 수프](../07_Item_and_Equipment_Database/item_food.md#everything_soup) | 시체 — 등불 간수 `post_a` — 조건: 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 품·시체 — 재망토 하벨 `havel_wait` — 조건: `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) |
| [저장고 진판델](../07_Item_and_Equipment_Database/item_food.md#cellar_zinfandel) | 시체 — 등불 간수 `upper_a` — 조건: 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 품·시체 — 판사 로엔 하스트 `roen` — 조건: 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) |
| [쥐 꼬치 튀김](../07_Item_and_Equipment_Database/item_food.md#fried_rat_skewer) | 품·시체 — 판사 로엔 하스트 `roen` — 조건: 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `warden_chest`(잠김 DC 20)<br>물체·상자 `royal_seizures`(잠김 DC 0) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `barrack_crate` ×2 |
| [키위](../07_Item_and_Equipment_Database/item_food.md#kiwi) | 시체 — 등불 간수 `block_a` — 조건: 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 함정 `drain_blades` 해체(DC 15) |
| [피 뺀 돼지고기](../07_Item_and_Equipment_Database/item_food.md#bloodless_pig_meat) | 시체 — 등불 간수 `chase_3` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) |
| [하스트의 판사봉](../07_Item_and_Equipment_Database/magic_weapons.md#judges_gavel) | 대화 [lg_roen/come](../04_Dialogue_Database/lg_roen.md#node-come) 선택지 1 |
| [햇 진판델](../07_Item_and_Equipment_Database/item_food.md#young_zinfandel) | 증원 시체 — 등불 간수(조우 `lg_block`) |
| [호박 수프](../07_Item_and_Equipment_Database/item_food.md#pumpkin_soup) | 품·시체 — 수금 수사 페넬 `fenel_vault` — 조건: 꺼짐(`fenel_vault_done`) 그리고 꺼짐(`lg_gate_up`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`))<br>품·시체 — 재망토 하벨 `havel_wait` — 조건: `lg_free_havel` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_havel`) |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 사슬잡이 간수 `chase_2` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`)<br>품·시체 — 서기 도르나 `dorna` — 조건: 꺼짐(`lg_free_dorna`) 그리고 꺼짐(`dead_lg_dorna`) |
| [흔들리는 갑판 럼](../07_Item_and_Equipment_Database/item_food.md#rolling_deck_rum) | 증원 시체 — 등불 간수(조우 `lg_yard`) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `mess_crate` ×3<br>시체 — 사슬잡이 간수 `chase_2` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) |
