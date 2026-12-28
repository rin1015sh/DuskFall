# 저녁의 집 본원 (house_of_evening)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The House of Evening |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 238×140칸(층·굴 자리 포함, 바깥 160×140) |
| 권장 레벨 | 6(진행표 레벨 6, 경험치 배율 4.5) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/house_of_evening.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 2막 2절(160×140): 흰 담 수도원. 동쪽 끝(호박 평원) → 순례자 들 → 정문 비탈(우호·악 루트면 열림) → 회랑(높이 4 둘레 길·안뜰 3 — 경비 수사) · 예배당(종 자리에 등불) · 원장 회관(원장실 — 쉼터 명부) · 숙소·부엌 · 서쪽 굳은 꽃 정원(담 무너진 틈 — 몰래 길). 북쪽 언덕(높이 5) 속 지하 쉼터(높이 2, 어둠 — 긴 홀 여섯·가운데 저녁 등불, 오래된 줄일수록 반투명) ← 계단(원장 회관 북쪽) / 서쪽 개울 하수로(운동 DC 14). 회랑·예배당·원장 회관은 무단 침입 구역(치료 제안·악 루트·원장 동행이면 허락). |

## 배치도

![저녁의 집 본원 배치도](images/house_of_evening.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [158, 127] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `house_entry` | 조건 없음(항상) | `data/maps/house_of_evening.json:267` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 저녁의 집 본원으로 | 조건 없음(항상) |

## 안의 장소

### 걸어온 두엄더미

`he_mound` · 구역 · `data/maps/house_of_evening.json:274`

- 적: 보랏빛 균사 ×3; 썩은 덩굴무지 ×1
- 살펴볼 것: 정원사의 일지(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`he_mound_crate`)
- 사건: 조우 `he_mound`

### 기도가 틀린 순례자들

`he_pilgrims` · 구역 · `data/maps/house_of_evening.json:275`

- 적: 첩자 ×1; 암살자 ×1
- 살펴볼 것: 새 순례복 두 벌(감지 DC 12), 담쟁이 덮인 담(감지 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`he_pilgrims_chest`)
- 사건: 조우 `he_pilgrims`

### 순례자 들

`pilgrim_field` · 구역 · 이동 지점 순례자 들 · `data/maps/house_of_evening.json:262`

- 사람: [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_0.md); [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_1.md); [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md) (꺼짐(`waiting_sent_home`)); [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md) (꺼짐(`waiting_sent_home`)); [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_4.md); [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_5.md)
- 살펴볼 것: 순례자들의 짐(의학 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`pilgrim_supplies`)

### 굳은 꽃 정원

`garden` · 구역 · `data/maps/house_of_evening.json:277`

- 사람: [정원지기 수사](../03_NPC_Database/house_of_evening__gardener.md)
- 살펴볼 것: 굳은 꽃(감지 DC 8)
- 드나드는 길: 창으로 예배당 이층에 넘어가기

### 저녁의 집 회랑

`cloister` · 구역 · `data/maps/house_of_evening.json:278`

- 사람: [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md) (꺼짐(`house_wardens_away`)); [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_1.md) (꺼짐(`house_wardens_away`)); [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_0.md); [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_1.md)
- 물체·장치: 쏟아지는 통 4개(`gate_lamp_oil_a`, `gate_lamp_oil_b`, `cloister_rain_a`, `cloister_rain_b`)
- 사건: 조우 `he_cloister`

### (이름 없는 구역 chapel)

`chapel` · 구역 · `data/maps/house_of_evening.json:279`

- 사람: [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md); [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md); [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_0.md) (`house_wardens_away`); [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md) (`house_wardens_away`)
- 살펴볼 것: 종 없는 종틀(종교 DC 10), 매단 향로(감지 DC 10)
- 물체·장치: 떨어뜨릴 수 있는 물체 2개(`chapel_censer_a`, `chapel_censer_b`)
- 드나드는 길: 창으로 예배당 이층에 넘어가기; 묘실 벽 뒤 통로로 내려가기; 위층으로 올라가기

### (이름 없는 구역 abbess_hall)

`abbess_hall` · 구역 · `data/maps/house_of_evening.json:280`

- 사람: [원장 세레이](../03_NPC_Database/serei.md) (꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`))
- 살펴볼 것: 쉼터 명부(조사 DC 12), 원장의 책상(조사 DC 10)
- 물체·장치: 문 1개(`abbess_office_door`); 상자·담긴 물건(잠김) 1개(`abbess_chest`)
- 드나드는 길: 책장 뒤 계단으로 내려가기 🔒; 위층으로 올라가기

### (이름 없는 구역 dormitory)

`dormitory` · 구역 · `data/maps/house_of_evening.json:281`

- 사람: [부엌 수사](../03_NPC_Database/house_of_evening__cook.md)
- 살펴볼 것: 삐걱이는 마루(감지 DC 12)
- 물체·장치: 쏟아지는 통 3개(`kitchen_oil_a`, `kitchen_oil_b`, `kitchen_water`); 상자·담긴 물건 1개(`kitchen_stores`); 상자·담긴 물건(잠김) 1개(`dorm_cellar_box`)
- 드나드는 길: 빨래 바구니로 내려가기 🔒; 위층으로 올라가기

### (이름 없는 구역 shelter_stairs)

`shelter_stairs` · 구역 · `data/maps/house_of_evening.json:282`

- 사건: 대화 [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md)

### 지하 쉼터

`shelter` · 구역 · `data/maps/house_of_evening.json:283`

- 사람: [원장 세레이](../03_NPC_Database/serei.md) (`serei_went_down` 그리고 꺼짐(`dead_serei`)); [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_0.md); [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_1.md); [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_2.md); [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_3.md); [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md) 2명 (꺼짐(`evening_lamp_broken`)); [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_2.md) (꺼짐(`evening_lamp_broken`)); [이렌 콜](../03_NPC_Database/iren.md) 2명 (조건에 따라)
- 살펴볼 것: 첫 줄(통찰 DC 10), 여섯째 줄(감지 DC 8), 줄 끝의 작은 형체들(감지 DC 8), 저녁 등불(비전학 DC 12)
- 물체·장치: 부수면 일이 생기는 물체 1개(`evening_lamp`); 쏟아지는 통 2개(`lamp_oil_a`, `lamp_oil_b`)
- 함정: `shelter_censer`
- 드나드는 길: 묘실 벽 뒤 통로로 내려가기; 책장 뒤 계단으로 내려가기 🔒
- 사건: 대화 [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md); 컷신 `evening_shelter`([저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)); 조우 `he_shelter`

### (이름 없는 구역 shelter_old)

`shelter_old` · 구역 · `data/maps/house_of_evening.json:284`

- 사람: [이렌 콜](../03_NPC_Database/iren.md) (`iren_withdrew` 그리고 꺼짐(`iren_recruited`))
- 살펴볼 것: 첫 줄(통찰 DC 10)
- 함정: `shelter_censer`
- 사건: 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md)

### 하수로

`sewer` · 구역 · `data/maps/house_of_evening.json:285`

- 살펴볼 것: 하수로 쇠창살(운동 DC 14), 하수로 어귀(생존 DC 10)

### 예배당 묘실

`evening_chapel_cellar` · 층·지하·굴 · 어두움 · `data/maps/house_of_evening.json:1`

- 드나드는 길: 묘실 벽 뒤 통로로 내려가기; 위층으로 올라가기

### 원장 회관 2층

`evening_hall_f2` · 층·지하·굴 · `data/maps/house_of_evening.json:1`

- 드나드는 길: 위층으로 올라가기

### 숙소 2층

`evening_dormitory_f2` · 층·지하·굴 · `data/maps/house_of_evening.json:1`

- 드나드는 길: 위층으로 올라가기

### 저녁의 집 예배당

`evening_chapel` · 건물 1층 · `data/maps/house_of_evening.json:1290`

도면 메모: 저녁의 집 예배당 — 제단 단·제의실·묘실 계단방·양옆 회랑(높이 +2), 지하 묘실

- 사람: [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md); [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md); [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_0.md) (`house_wardens_away`); [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md) (`house_wardens_away`)
- 살펴볼 것: 종 없는 종틀(종교 DC 10), 매단 향로(감지 DC 10)
- 물체·장치: 떨어뜨릴 수 있는 물체 2개(`chapel_censer_a`, `chapel_censer_b`)
- 드나드는 길: 창으로 예배당 이층에 넘어가기; 위층으로 올라가기

### 원장 회관

`evening_hall` · 건물 1층 · `data/maps/house_of_evening.json:1456`

도면 메모: 원장 회관 — 1층(원장실·기록실·현관 복도·식당·기도실), 2층(원장 침실·옛 기록·손님방 셋)

- 사람: [원장 세레이](../03_NPC_Database/serei.md) (꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`))
- 살펴볼 것: 쉼터 명부(조사 DC 12), 원장의 책상(조사 DC 10)
- 물체·장치: 문 1개(`abbess_office_door`); 상자·담긴 물건(잠김) 1개(`abbess_chest`)
- 드나드는 길: 책장 뒤 계단으로 내려가기 🔒; 위층으로 올라가기

### 수사 숙소·부엌

`evening_dormitory` · 건물 1층 · `data/maps/house_of_evening.json:1654`

도면 메모: 수사 숙소·부엌 — 1층(부엌·식료 창고·숙소 방 둘 — 동쪽은 썩은 마루), 2층(수사 방 여섯·일하는 방·복도)

- 사람: [부엌 수사](../03_NPC_Database/house_of_evening__cook.md)
- 살펴볼 것: 삐걱이는 마루(감지 DC 12)
- 물체·장치: 쏟아지는 통 3개(`kitchen_oil_a`, `kitchen_oil_b`, `kitchen_water`); 상자·담긴 물건 1개(`kitchen_stores`); 상자·담긴 물건(잠김) 1개(`dorm_cellar_box`)
- 드나드는 길: 빨래 바구니로 내려가기 🔒; 위층으로 올라가기

### 그 밖의 자리

`_outside` · 나머지

- 물체·장치: 문(잠김) 2개(`main_gate`, `sewer_grate`)
- 드나드는 길: 빨래 바구니로 내려가기 🔒

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [원장 세레이](../03_NPC_Database/serei.md) | 원장 회관 | 113,66 | house | 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) | [abbess_serei](../04_Dialogue_Database/abbess_serei.md) | `23` |
| [원장 세레이](../03_NPC_Database/serei.md) | 지하 쉼터 | 82,34 | house | `serei_went_down` 그리고 꺼짐(`dead_serei`) | [abbess_serei](../04_Dialogue_Database/abbess_serei.md) | `34` |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_0.md) | 저녁의 집 회랑 | 83,114 | house | 꺼짐(`house_wardens_away`) | [st_cloister_warden_a](../04_Dialogue_Database/st_cloister_warden_a.md) | `45` |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_warden_1.md) | 저녁의 집 회랑 | 99,84 | house | 꺼짐(`house_wardens_away`) | [st_cloister_warden_b](../04_Dialogue_Database/st_cloister_warden_b.md) | `57` |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_0.md) | 저녁의 집 회랑 | 80,116 | house | 항상 | [st_cloister_brother_a](../04_Dialogue_Database/st_cloister_brother_a.md) | `69` |
| [경비 수사](../03_NPC_Database/house_of_evening__cloister_brother_1.md) | 저녁의 집 회랑 | 86,116 | house | 항상 | [st_cloister_brother_b](../04_Dialogue_Database/st_cloister_brother_b.md) | `79` |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_0.md) | 지하 쉼터 | 79,38 | house | 항상 | [st_shelter_a](../04_Dialogue_Database/st_shelter_a.md) | `89` |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_1.md) | 지하 쉼터 | 85,38 | house | 항상 | [st_shelter_b](../04_Dialogue_Database/st_shelter_b.md) | `99` |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_2.md) | 지하 쉼터 | 104,49 | house | 항상 | [st_shelter_c](../04_Dialogue_Database/st_shelter_c.md) | `109` |
| [저녁의 집 수사](../03_NPC_Database/house_of_evening__shelter_brother_3.md) | 지하 쉼터 | 92,31 | house | 항상 | [st_shelter_d](../04_Dialogue_Database/st_shelter_d.md) | `119` |
| [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md) | 지하 쉼터 | 73,30 | house | 꺼짐(`evening_lamp_broken`) | [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md) | `128` |
| [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_0.md) | 지하 쉼터 | 91,17 | house | 꺼짐(`evening_lamp_broken`) | [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md) | `129` |
| [긴 그림자](../03_NPC_Database/house_of_evening__long_shadow_2.md) | 지하 쉼터 | 91,45 | house | 꺼짐(`evening_lamp_broken`) | [st_house_shadow_b](../04_Dialogue_Database/st_house_shadow_b.md) | `130` |
| [이렌 콜](../03_NPC_Database/iren.md) | 지하 쉼터 | 100,49 | house | 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`) | [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md) | `132` |
| [이렌 콜](../03_NPC_Database/iren.md) | (이름 없는 구역 `shelter_old`) | 62,15 | iren | `iren_withdrew` 그리고 꺼짐(`iren_recruited`) | [iren_hospice](../04_Dialogue_Database/iren_hospice.md) | `143` |
| [정원지기 수사](../03_NPC_Database/house_of_evening__gardener.md) | 굳은 꽃 정원 | 50,70 | house_lay | 항상 | [st_gardener](../04_Dialogue_Database/st_gardener.md) | `153` |
| [부엌 수사](../03_NPC_Database/house_of_evening__cook.md) | 수사 숙소·부엌 | 112,98 | house_lay | 항상 | [house_cook](../04_Dialogue_Database/house_cook.md) | `162` |
| [어린 수련자](../03_NPC_Database/house_of_evening__novice_0.md) | 저녁의 집 예배당 | 71,70 | house_lay | 항상 | [st_novice](../04_Dialogue_Database/st_novice.md) | `163` |
| [의심하는 수련자 유트](../03_NPC_Database/house_of_evening__novice_1.md) | 저녁의 집 예배당 | 91,70 | house_lay | 항상 | [house_doubter](../04_Dialogue_Database/house_doubter.md) | `165` |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_0.md) | 순례자 들 | 70,128 | pilgrims | 항상 | [st_pilgrim_a](../04_Dialogue_Database/st_pilgrim_a.md) | `175` |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_1.md) | 순례자 들 | 76,131 | pilgrims | 항상 | [st_pilgrim_b](../04_Dialogue_Database/st_pilgrim_b.md) | `185` |
| [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md) | 순례자 들 | 97,128 | pilgrims | 꺼짐(`waiting_sent_home`) | [house_waiting](../04_Dialogue_Database/house_waiting.md) | `195` |
| [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md) | 순례자 들 | 98,128 | pilgrims | 꺼짐(`waiting_sent_home`) | [house_waiting](../04_Dialogue_Database/house_waiting.md) | `207` |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_4.md) | 순례자 들 | 66,134 | pilgrims | 항상 | [st_pilgrim_c](../04_Dialogue_Database/st_pilgrim_c.md) | `219` |
| [병든 순례자](../03_NPC_Database/house_of_evening__pilgrim_5.md) | 순례자 들 | 104,133 | pilgrims | 항상 | [st_pilgrim_d](../04_Dialogue_Database/st_pilgrim_d.md) | `229` |
| [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_0.md) | 저녁의 집 예배당 | 78,70 | house | `house_wardens_away` | [st_praying_warden_a](../04_Dialogue_Database/st_praying_warden_a.md) | `239` |
| [경비 수사](../03_NPC_Database/house_of_evening__praying_warden_1.md) | 저녁의 집 예배당 | 83,70 | house | `house_wardens_away` | [st_praying_warden_b](../04_Dialogue_Database/st_praying_warden_b.md) | `250` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 걸어온 두엄더미 | 보랏빛 균사 (`violet_fungus`) | 3 | 항상 | — | `11` |
| 걸어온 두엄더미 | 썩은 덩굴무지 (`shambling_mound`) | 1 | 항상 | — | `14` |
| 기도가 틀린 순례자들 | 첩자 (`spy`) | 1 | 항상 | — | `15` |
| 기도가 틀린 순례자들 | 암살자 (`assassin`) | 1 | 항상 | — | `16` |

### 조우 덧붙임(증원·정예·전리품)

**he_cloister** 구역 「저녁의 집 회랑」 `data/content/encounters.json:200`

- 어려운 난이도 정예 배율 {"hp": 1.5, "dmg": 1.95, "hit": 2}
- 3라운드 증원(난이도 normal 이상, `cloister_warden_0`가 살아 있으면): 사제 시종 ×2 — 예고 「경비 수사 하나가 기도 종을 마구 칩니다. 그자를 쓰러뜨리지 않으면 기도하던 이들이 뛰어옵니다」 → 「기도하던 수사들이 뛰어옵니다」
- 4라운드 증원(난이도 hard 이상, `cloister_warden_0`가 살아 있으면): 사제 ×1 — 예고 「경비 수사 하나가 기도 종을 마구 칩니다. 그자를 쓰러뜨리지 않으면 기도하던 이들이 뛰어옵니다」 → 「경비 수사가 한 명 더 옵니다」
- 전리품: [메이스 +1](../07_Item_and_Equipment_Database/magic_weapons.md#mace_plus_1) — `cloister_warden_0`가 지님

**he_shelter** 구역 「지하 쉼터」 `data/content/encounters.json:207`

- 어려운 난이도 정예 배율 {"hp": 1.2, "dmg": 1.4, "hit": 1}
- 3라운드 증원(난이도 hard 이상, `serei_below`가 살아 있으면): 사제 시종 ×1 — 예고 「원장 세레이가 손뼉을 가볍게 두 번 칩니다. 원장을 쓰러뜨리지 않으면 위층에서 사람이 내려옵니다」 → 「시종 하나가 계단을 내려옵니다」
- 전리품: [조용한 조언의 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#pendant_of_quiet_counsel) — `shelter_brother_0`가 지님

**he_pilgrims** 구역 「기도가 틀린 순례자들」 `data/content/regions/wild_more_encounters.json:173`


**he_mound** 구역 「걸어온 두엄더미」 `data/content/regions/wild_more_encounters.json:179`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 걸어온 두엄더미(`he_mound`), 기도가 틀린 순례자들(`he_pilgrims`), 저녁의 집 회랑(`cloister`), 지하 쉼터(`shelter`)

## 살펴보기

**정원사의 일지** `he_mound_sign` — 감지 DC 12 · 칸 26,74 · 걸어온 두엄더미 · `data/maps/house_of_evening.json:455`

- 성공: 「거름더미가 어제보다 문에 가깝다.」 다음 장. 「더 가깝다.」 다음 장은 젖어서 붙었습니다.
- 실패: 흙 묻은 공책입니다. 글씨가 번졌습니다.

**새 순례복 두 벌** `he_pilgrims_sign` — 감지 DC 12 · 칸 26,88 · 기도가 틀린 순례자들 · `data/maps/house_of_evening.json:456`

- 성공: 접힌 자국이 아직 선명합니다. 무릎은 해진 데가 없고, 소매 안쪽에는 칼집 고리가 달렸습니다.
- 실패: 순례자들이 흔히 입는 옷입니다.

**쉼터 명부** `shelter_ledger` — 조사 DC 12 · 칸 114,64 · 원장 회관 · `data/maps/house_of_evening.json:458`

- 성공: 기도문 사이에 끼워 둔 글을 차례대로 맞추자 쉼터의 명부가 됩니다. 「[letter]반쪽 해를 지닌 자: 쉼터에 두지 말 것. 수도로 보낼 것. 왕께서 부르시는 날까지 정원에서 쉬게 할 것. 줄 1 (10년 전): 이렌 콜 — 첫 손님. 아스트란. 이름표만 둠. 그 아이는 밖을 돌며 데려오는 일을 한다. 줄 6 (올해): 바르탄 헌납 일흔 + α. 그중 고블린 열둘 — 영주가 섞어 보냄. 받을지 원장님께 여쭐 것. → 받으라 하심. '저녁은 고블린도 쉬게 한다.'[/letter]」 당신은 명부를 챙깁니다. 원장 앞에 펼쳐 보일 수 있겠습니다. — 켜지는 태그 [`shelter_ledger_taken`](../10_World_State_and_Flags/flags_stuv.md#shelter_ledger_taken)
- 실패: 기도문 사이에 편지가, 편지 사이에 숫자가 끼어 있습니다. 분명 누가 일부러 섞어 놓은 순서입니다. 섞은 사람이 아니면 풀기 어렵겠습니다.

**하수로 쇠창살** `sewer_grate_force` — 운동 DC 14 · 칸 42,30 · 하수로 · `data/maps/house_of_evening.json:479`

- 성공: 힘껏 들어 올리자 녹슨 경첩이 비명을 지르며 휩니다. 창살이 들렸으니 이제 밑으로 지나갈 수 있습니다. — 켜지는 태그 [`sewer_grate_forced`](../10_World_State_and_Flags/flags_stuv.md#sewer_grate_forced)
- 실패: 아무리 당겨도 창살은 꿈쩍하지 않습니다. 그러는 사이 찬물이 발목까지 적셨습니다.

**첫 줄** `shelter_row_one` — 통찰 DC 10 · 칸 47,12 · (이름 없는 구역 `shelter_old`) · `data/maps/house_of_evening.json:492`

- 성공: 빛이 몸을 그대로 지나가서, 서 있는 사람들 너머로 벽이 비쳐 보입니다. 줄 맨 끝에는 '이렌 콜'이라고 적힌 이름표가 있는데, 그 자리만 비어 있습니다.
- 실패: 줄지어 선 사람들이 물에 풀린 듯 희미합니다. 자세히 보려고 할수록 눈만 아파 옵니다.

**여섯째 줄** `shelter_row_six` — 감지 DC 8 · 칸 117,41 · 지하 쉼터 · 조건 `act1_refugees_given` · `data/maps/house_of_evening.json:509`

- 성공: 헌납의 밤에 당신을 보던 그 얼굴들이 그때 그대로 굳어 있습니다. 줄 한가운데에는 아이를 안은 여자가 있습니다. 아이의 손은 아직도 엄마 옷깃을 쥐고 있습니다.
- 실패: 이 줄은 새로 들어온 줄입니다. 앞줄과 달리 아직 한 사람도 비쳐 보이지 않습니다.

**줄 끝의 작은 형체들** `greyears_frozen` — 감지 DC 8 · 칸 119,50 · 지하 쉼터 · 조건 `goblins_sold` · `data/maps/house_of_evening.json:525`

- 성공: 줄 끝에 선 것은 니브 할매와 회색귀 새끼들입니다. 손목마다 사슬 자국이 남아 있습니다. 바르탄이 올해 헌납에 이들을 섞어 보낸 겁니다. — 켜지는 태그 [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen)
- 실패: 줄 끝에 키 작은 형체가 모여 있는데, 등불이 거기까지는 잘 닿지 않습니다. 아이들인가 했더니 귀가 깁니다.

**저녁 등불** `evening_lamp_look` — 비전학 DC 12 · 칸 82,33 · 지하 쉼터 · `data/maps/house_of_evening.json:547`

- 성공: 이것은 점등인의 불입니다. 이 빛이 닿는 동안 사람들은 저녁에 멈춰 있습니다. 유리가 얇아 화살 하나면 깨지겠지만, 그늘에서 뭔가가 등불을 지키고 있습니다.
- 실패: 등불이 꼭 해 질 녘 같은 빛으로 타고 있습니다. 그런데 손을 가까이 대 봐도 따뜻하지가 않습니다.

**종 없는 종틀** `chapel_bell_lamp` — 종교 DC 10 · 칸 81,64 · 저녁의 집 예배당 · `data/maps/house_of_evening.json:562`

- 성공: 원래 올루네의 종이 있던 자리인데, 종을 떼고 등불을 매달아 놓았습니다. 들보에는 종지기의 철퇴 자국이 아직 남아 있습니다.
- 실패: 종틀에 종은 없고 등불이 걸려 있습니다. 들보가 군데군데 팬 것을 보니, 얌전히 바꿔 단 것 같지는 않습니다.

**매단 향로** `chapel_censer_look` — 감지 DC 10 · 칸 82,74 · 저녁의 집 예배당 · `data/maps/house_of_evening.json:582`

- 성공: 머리 위에 무쇠 향로가 가는 줄 하나로 매달려 있습니다. 줄이 많이 낡았습니다. 누가 저 줄을 끊으면 밑에 있는 사람은 크게 다칠 겁니다.
- 실패: 무쇠 향로가 머리 위에서 조금씩 돌고 있습니다. 바람 한 점 없는데도 그렇습니다. 밑에 서 있으려니 목덜미가 서늘합니다.

**삐걱이는 마루** `dorm_floor_look` — 감지 DC 12 · 칸 115,113 · 수사 숙소·부엌 · `data/maps/house_of_evening.json:602`

- 성공: 발끝으로 두드려 보니 마루 밑이 텅 비어 있습니다. 한 사람은 버티겠지만, 둘이 올라서면 꺼질 겁니다.
- 실패: 발을 디딜 때마다 마루가 낮게 삐걱입니다. 여럿이 쓰는 방인데도 닳은 자국은 한쪽 벽을 따라서만 나 있네요.

**하수로 어귀** `sewer_mouth` — 생존 DC 10 · 칸 24,31 · 하수로 · `data/maps/house_of_evening.json:617`

- 성공: 언덕 밑으로 물길이 뚫려 있고, 안쪽은 녹슨 쇠창살이 막고 있습니다. 경첩이 다 삭았으니 힘깨나 쓰면 들어 올릴 수 있을 것 같습니다.
- 실패: 언덕 밑으로 물길이 들어가는데, 불을 들이대도 안쪽은 캄캄합니다. 흘러나오는 물에서 쇠 녹 냄새가 납니다.

**담쟁이 덮인 담** `garden_breach` — 감지 DC 10 · 칸 36,80 · 기도가 틀린 순례자들 · `data/maps/house_of_evening.json:637`

- 성공: 담쟁이를 들춰 보니 담이 무너져 있고, 그 밑 절벽에는 쇠고리가 박혀 있습니다. 고리를 잡고 기어오르면 정원으로 들어갈 수 있습니다. 안에는 정원지기 하나뿐입니다.
- 실패: 담쟁이가 담을 다 덮었는데, 한 군데만 잎이 안쪽으로 꺼져 있습니다. 밑이 절벽이라 가까이 가서 보기는 어렵겠습니다.

**굳은 꽃** `frozen_garden` — 감지 DC 8 · 칸 47,96 · 굳은 꽃 정원 · `data/maps/house_of_evening.json:657`

- 성공: 꽃잎이 바람에 휜 모양 그대로 멈춰 있습니다. 꽃에서 손가락 한 마디쯤 위에는 벌 한 마리가 떠 있습니다.
- 실패: 꽃밭이 지나치게 고요합니다. 건드려도 꽃대가 흔들리지 않고, 들려야 할 날갯짓 소리도 들리지 않습니다.

**순례자들의 짐** `pilgrim_cots` — 의학 DC 10 · 칸 84,132 · 순례자 들 · `data/maps/house_of_evening.json:674`

- 성공: 순례자들의 짐마다 똑같은 쪽지가 들어 있습니다. 「본원에서 쉬면 낫는다.」 그런데 누운 사람 하나는 몸이 이미 식었습니다. 차례를 기다리다 숨진 겁니다.
- 실패: 짐마다 쪽지가 꽂혀 있는데 글씨가 모두 같습니다. 그리고 누운 사람들 가운데 하나가 너무 조용합니다.

**원장의 책상** `orel_letters` — 조사 DC 10 · 칸 114,62 · 원장 회관 · `data/maps/house_of_evening.json:691`

- 성공: 원장의 책상에 있던 편지 묶음은 이제 없습니다. 묶었던 끈만 덩그러니 남았습니다.
- 실패: 원장의 책상에 끈 한 오라기가 남아 있습니다. 꼬불꼬불하게 감겼던 자국이 그대로입니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `he_mound_crate` | 상자·담긴 물건 | 걸어온 두엄더미 | 34,74 | 안에 든 것: [독 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_poison_resistance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×100, [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) ×1<br>내구 8 · AC 15 | `322` |
| `he_pilgrims_chest` | 상자·담긴 물건(잠김) | 기도가 틀린 순례자들 | 34,88 | 잠김 DC 15<br>안에 든 것: [어둠 엘프 독](../07_Item_and_Equipment_Database/item_gear.md#dark_elf_poison) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×170, [주문 두루마리: 안개 걸음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_misty_step) ×1<br>내구 12 · AC 15 | `323` |
| `main_gate` | 문(잠김) | 구역 밖 | 82,118 | 잠김 DC 20<br>내구 40 · AC 15 | `263` |
| `abbess_office_door` | 문 | 원장 회관 | 113,73 | 내구 18 · AC 15 | `333` |
| `sewer_grate` | 문(잠김) | 구역 밖 | 43,30 | 잠김 DC 20<br>내구 30 · AC 19 | `336` |
| `evening_lamp` | 부수면 일이 생기는 물체 | 지하 쉼터 | 82,30 | 부수면 → 빛 evening_lamp<br>부수면 → 깃발 `evening_lamp_broken` 켬<br>주인: `house`(훔치면 범죄)<br>내구 10 · AC 13 | `345` |
| `abbess_chest` | 상자·담긴 물건(잠김) | 원장 회관 | 116,62 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×150, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>정해진 전리품: [고요한 메아리 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#amulet_of_silent_echoes)<br>주인: `house`(훔치면 범죄)<br>내구 12 · AC 15 | `357` |
| `chapel_censer_a` | 떨어뜨릴 수 있는 물체 | 저녁의 집 예배당 | 81,68 | 부서지면 반경 1칸 3d8 bludgeoning(DC 15) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `369` |
| `chapel_censer_b` | 떨어뜨릴 수 있는 물체 | 저녁의 집 예배당 | 81,72 | 부서지면 반경 1칸 3d8 bludgeoning(DC 15) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `380` |
| `gate_lamp_oil_a` | 쏟아지는 통 | 저녁의 집 회랑 | 76,115 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `390` |
| `gate_lamp_oil_b` | 쏟아지는 통 | 저녁의 집 회랑 | 90,115 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `391` |
| `cloister_rain_a` | 쏟아지는 통 | 저녁의 집 회랑 | 71,86 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `392` |
| `cloister_rain_b` | 쏟아지는 통 | 저녁의 집 회랑 | 95,107 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `393` |
| `kitchen_oil_a` | 쏟아지는 통 | 수사 숙소·부엌 | 106,94 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `394` |
| `kitchen_oil_b` | 쏟아지는 통 | 수사 숙소·부엌 | 107,94 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `395` |
| `kitchen_water` | 쏟아지는 통 | 수사 숙소·부엌 | 121,94 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `396` |
| `kitchen_stores` | 상자·담긴 물건 | 수사 숙소·부엌 | 120,102 | 안에 든 것: [화덕 빵 파이](../07_Item_and_Equipment_Database/item_food.md#flatbread_pie) ×2, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>주인: `house`(훔치면 범죄)<br>내구 4 · AC 10 | `397` |
| `dorm_cellar_box` | 상자·담긴 물건(잠김) | 수사 숙소·부엌 | 117,114 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>정해진 전리품: [벨벳 속삭임 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#velvet_whisper_amulet)<br>주인: `house`(훔치면 범죄)<br>내구 12 · AC 15 | `399` |
| `lamp_oil_a` | 쏟아지는 통 | 지하 쉼터 | 80,25 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `411` |
| `lamp_oil_b` | 쏟아지는 통 | 지하 쉼터 | 84,25 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `412` |
| `pilgrim_supplies` | 상자·담긴 물건 | 순례자 들 | 102,130 | 안에 든 것: [화덕 빵 파이](../07_Item_and_Equipment_Database/item_food.md#flatbread_pie) ×3, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>주인: `pilgrims`(훔치면 범죄)<br>내구 8 · AC 15 | `414` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 창으로 예배당 이층에 넘어가기 | 창으로 절벽 정원에 나가기 | 사다리 | 굳은 꽃 정원 60,68 | 저녁의 집 예배당 66,69 | 항상 |
| 묘실 벽 뒤 통로로 내려가기 | 묘실로 올라가기 | 계단 | 예배당 묘실 205,11 | 지하 쉼터 45,50 | 항상 |
| 책장 뒤 계단으로 내려가기 | 계단으로 원장 기록실에 오르기 | 계단 | 원장 회관 106,72 | 지하 쉼터 120,52 | 이쪽 끝에서만 열 수 있음 → [`he_back_stair`](../10_World_State_and_Flags/flags_ghij.md#he_back_stair)<br>막힌 쪽 글: 「책장이 안에서 걸려 있습니다. 바닥이 문 여는 자리만 둥글게 닳았습니다.」<br>열릴 때: 「」 |
| 빨래 바구니로 내려가기 | 빨래 바구니로 올라가기 | lift | 수사 숙소·부엌 120,99 | 구역 밖 112,129 | 저쪽 끝에서만 열 수 있음 → [`he_laundry_lift`](../10_World_State_and_Flags/flags_ghij.md#he_laundry_lift)<br>막힌 쪽 글: 「빈 바구니가 절벽 위에 매여 있습니다. 위에서 누가 풀어 주어야 내려올 겁니다.」<br>열릴 때: 「」 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 예배당 묘실 234,2 | 저녁의 집 예배당 95,60 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 원장 회관 121,74 | 원장 회관 2층 222,47 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 수사 숙소·부엌 104,105 | 숙소 2층 205,88 | 항상 |

## 숨은 것과 함정

- 함정 `shelter_censer` 칸 60,14 — 발견 DC 14, 해체 DC 14, 내성 지혜 DC 14,  time_drag, 2d6 necrotic · 해체하면 [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) ×2, [흘린 한 시간](../07_Item_and_Equipment_Database/item_material.md#lost_hour) ×1
- 한쪽에서만 열리는 지름길: 책장 뒤 계단으로 내려가기
- 한쪽에서만 열리는 지름길: 빨래 바구니로 내려가기
- 판정으로만 드러나는 단서: 쉼터 명부(조사 DC 12) → `shelter_ledger_taken`
- 판정으로만 드러나는 단서: 하수로 쇠창살(운동 DC 14) → `sewer_grate_forced`
- 판정으로만 드러나는 단서: 줄 끝의 작은 형체들(감지 DC 8) → `found_greyears_frozen`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| 저녁의 집 회랑 | house | (`house_cure_offered` 또는 `iren_recruited` 또는 `serei_went_down`) | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| chapel | house | (`house_cure_offered` 또는 `iren_recruited` 또는 `serei_went_down`) | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| abbess_hall | house | (`house_cure_offered` 또는 `iren_recruited` 또는 `serei_went_down`) | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| dormitory | house | (`house_cure_offered` 또는 `iren_recruited` 또는 `serei_went_down`) | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`house_cure_offered`](../10_World_State_and_Flags/flags_ghij.md#house_cure_offered) | 자물쇠 열림 | {"object": "main_gate"} | `data/maps/house_of_evening.json:314` |
| 깃발이 켜지면 [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | 자물쇠 열림 | {"object": "main_gate"} | `data/maps/house_of_evening.json:315` |
| 깃발이 켜지면 [`sewer_grate_forced`](../10_World_State_and_Flags/flags_stuv.md#sewer_grate_forced) | 자물쇠 열림 | {"object": "sewer_grate"} | `data/maps/house_of_evening.json:316` |
| 깃발이 켜지면 [`evening_lamp_broken`](../10_World_State_and_Flags/flags_def.md#evening_lamp_broken) | break | {"object": "evening_lamp"} | `data/maps/house_of_evening.json:317` |
| 깃발이 켜지면 [`shelter_ledger_taken`](../10_World_State_and_Flags/flags_stuv.md#shelter_ledger_taken) | 지도 표시 | 명부를 원장 앞에 {"spawn": "serei_below"} | `data/maps/house_of_evening.json:318` |
| 깃발이 켜지면 [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) | 장치 | {"link": {"do": "off", "light": "evening_lamp"}} | `data/maps/house_of_evening.json:319` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `bell_4` | 맵 전체의 빛·색이 바뀜 |
| `bell_5` | 맵 전체의 빛·색이 바뀜 |
| 꺼짐(`evening_lamp_broken`) 그리고 꺼짐(`house_kept_freed`) | 칸 [76, 9, 13, 45]의 빛·색이 바뀜 |
| `house_kept_freed` | 칸 [43, 9, 79, 45]의 빛·색이 바뀜 |
| `evening_lamp_broken` | 이야기 장면 `quiet_prayer` 칸 [84, 35] |
| `house_kept_freed` | 배경 `wake_w0`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_w1`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_w2`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_w3`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_w4`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_w5`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_e0`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_e1`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_e2`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_e3`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_e4`(shaft) — 이 나타남 |
| `house_kept_freed` | 배경 `wake_e5`(shaft) — 이 나타남 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | 사라짐: 원장 세레이 담 ×2 |
| [`evening_lamp_broken`](../10_World_State_and_Flags/flags_def.md#evening_lamp_broken) | 사라짐: 늘어진 그림자 ×3 |
| [`house_wardens_away`](../10_World_State_and_Flags/flags_ghij.md#house_wardens_away) | 사라짐: 경비 수사 ×2; 나타남: 경비 수사 ×2 |
| [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | 사라짐: 이렌 콜 ×2 |
| [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) | 사라짐: 이렌 콜; 나타남: 이렌 콜 |
| [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down) | 사라짐: 원장 세레이 담; 나타남: 원장 세레이 담 |
| [`waiting_sent_home`](../10_World_State_and_Flags/flags_wxyz.md#waiting_sent_home) | 사라짐: 차례를 기다리는 소프; 사라짐: 차례를 기다리는 가렛 |

- 무너지는 바닥 1곳: `dorm_floor`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [abbess_serei](../04_Dialogue_Database/abbess_serei.md) | 의 원장 세레이 담에게 말 걸기(칸 113,66) — 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`); 의 원장 세레이 담에게 말 걸기(칸 82,34) — `serei_went_down` 그리고 꺼짐(`dead_serei`) |
| 대화 | [house_cook](../04_Dialogue_Database/house_cook.md) | 의 부엌 수사에게 말 걸기(칸 112,98) |
| 대화 | [house_doubter](../04_Dialogue_Database/house_doubter.md) | 의 의심하는 수련자 유트에게 말 걸기(칸 91,70) |
| 대화 | [house_waiting](../04_Dialogue_Database/house_waiting.md) | 의 차례를 기다리는 소프에게 말 걸기(칸 97,128) — 꺼짐(`waiting_sent_home`); 의 차례를 기다리는 가렛에게 말 걸기(칸 98,128) — 꺼짐(`waiting_sent_home`) |
| 대화 | [iren_hospice](../04_Dialogue_Database/iren_hospice.md) | 의 이렌 콜에게 말 걸기(칸 62,15) — `iren_withdrew` 그리고 꺼짐(`iren_recruited`); 구역 진입:  구역 「shelter_old」(`shelter_old`) · 필요한 인물 `iren` — (`iren_recruited` 또는 `iren_withdrew`) |
| 대화 | [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md) | 의 이렌 콜에게 말 걸기(칸 100,49) — 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`); 구역 진입:  구역 「shelter_stairs」(`shelter_stairs`) · 필요한 인물 `iren_guard` · 우선순위 2 |
| 대화 | [orel_letters](../04_Dialogue_Database/orel_letters.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `orel_letters` — 꺼짐(`orel_letters_read`) |
| 대화 | [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md) | 구역 진입:  구역 「지하 쉼터」(`shelter`) · 우선순위 1 — 꺼짐(`serei_went_down`) |
| 대화 | [st_cloister_brother_a](../04_Dialogue_Database/st_cloister_brother_a.md) | 의 경비 수사에게 말 걸기(칸 80,116) |
| 대화 | [st_cloister_brother_b](../04_Dialogue_Database/st_cloister_brother_b.md) | 의 경비 수사에게 말 걸기(칸 86,116) |
| 대화 | [st_cloister_warden_a](../04_Dialogue_Database/st_cloister_warden_a.md) | 의 경비 수사에게 말 걸기(칸 83,114) — 꺼짐(`house_wardens_away`) |
| 대화 | [st_cloister_warden_b](../04_Dialogue_Database/st_cloister_warden_b.md) | 의 경비 수사에게 말 걸기(칸 99,84) — 꺼짐(`house_wardens_away`) |
| 대화 | [st_gardener](../04_Dialogue_Database/st_gardener.md) | 의 정원지기 수사에게 말 걸기(칸 50,70) |
| 대화 | [st_house_shadow_a](../04_Dialogue_Database/st_house_shadow_a.md) | 의 늘어진 그림자에게 말 걸기(칸 73,30) — 꺼짐(`evening_lamp_broken`); 의 늘어진 그림자에게 말 걸기(칸 91,17) — 꺼짐(`evening_lamp_broken`) |
| 대화 | [st_house_shadow_b](../04_Dialogue_Database/st_house_shadow_b.md) | 의 늘어진 그림자에게 말 걸기(칸 91,45) — 꺼짐(`evening_lamp_broken`) |
| 대화 | [st_novice](../04_Dialogue_Database/st_novice.md) | 의 어린 수련자에게 말 걸기(칸 71,70) |
| 대화 | [st_pilgrim_a](../04_Dialogue_Database/st_pilgrim_a.md) | 의 병든 순례자에게 말 걸기(칸 70,128) |
| 대화 | [st_pilgrim_b](../04_Dialogue_Database/st_pilgrim_b.md) | 의 병든 순례자에게 말 걸기(칸 76,131) |
| 대화 | [st_pilgrim_c](../04_Dialogue_Database/st_pilgrim_c.md) | 의 병든 순례자에게 말 걸기(칸 66,134) |
| 대화 | [st_pilgrim_d](../04_Dialogue_Database/st_pilgrim_d.md) | 의 병든 순례자에게 말 걸기(칸 104,133) |
| 대화 | [st_praying_warden_a](../04_Dialogue_Database/st_praying_warden_a.md) | 의 경비 수사에게 말 걸기(칸 78,70) — `house_wardens_away` |
| 대화 | [st_praying_warden_b](../04_Dialogue_Database/st_praying_warden_b.md) | 의 경비 수사에게 말 걸기(칸 83,70) — `house_wardens_away` |
| 대화 | [st_shelter_a](../04_Dialogue_Database/st_shelter_a.md) | 의 저녁의 집 수사에게 말 걸기(칸 79,38) |
| 대화 | [st_shelter_b](../04_Dialogue_Database/st_shelter_b.md) | 의 저녁의 집 수사에게 말 걸기(칸 85,38) |
| 대화 | [st_shelter_c](../04_Dialogue_Database/st_shelter_c.md) | 의 저녁의 집 수사에게 말 걸기(칸 104,49) |
| 대화 | [st_shelter_d](../04_Dialogue_Database/st_shelter_d.md) | 의 저녁의 집 수사에게 말 걸기(칸 92,31) |
| 컷신 | [evening_arrive](../06_Event_Database/cutscenes.md#evening_arrive) | {"arrive": true} |
| 컷신 | [evening_shelter](../06_Event_Database/cutscenes.md#evening_shelter) | {"zone": "shelter"} — 꺼짐(`house_kept_freed`) 그리고 꺼짐(`evening_lamp_broken`) |
| 컷신 | [evening_wake](../06_Event_Database/cutscenes.md#evening_wake) | {"flags": true} — `house_kept_freed` |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [멈춘 숨](../05_Quest_Database/cq_iren.md) | 퀘스트 단계 faith, 퀘스트 단계 freed, 퀘스트 단계 turned, 퀘스트 단계 withdrew, 퀘스트 시작 |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 harvest |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | 퀘스트 단계 end_serei_dead (완료), 퀘스트 단계 freed (완료), 퀘스트 단계 greyears, 퀘스트 단계 protected (완료), 퀘스트 단계 seized (완료), 퀘스트 단계 truth, 퀘스트 시작 |
| [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) | 퀘스트 단계 frozen |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 시체 — 첩자 `he_pilgrims_1` |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 암살자 `he_pilgrims_0` |
| [고요한 메아리 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#amulet_of_silent_echoes) | 정해진 상자 `abbess_chest` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 부엌 수사 `cook`<br>품·시체 — 정원지기 수사 `gardener`<br>품·시체 — 어린 수련자 `novice_0`<br>품·시체 — 의심하는 수련자 유트 `novice_1`<br>품·시체 — 병든 순례자 4명(총 ×4)<br>품·시체 — 차례를 기다리는 소프 `pilgrim_2` — 조건: 꺼짐(`waiting_sent_home`)<br>품·시체 — 차례를 기다리는 가렛 `pilgrim_3` — 조건: 꺼짐(`waiting_sent_home`) |
| [곰팡이 핀 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#moulded_cheese_wedge) | 증원 시체 — 사제 시종(조우 `he_cloister`) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 품·시체 — 경비 수사 `cloister_brother_0`<br>시체 — 첩자 `he_pilgrims_1`<br>시체 — 늘어진 그림자 `long_shadow_0` — 조건: 꺼짐(`evening_lamp_broken`)<br>시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`)<br>증원 시체 — 사제 시종(조우 `he_cloister`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 품·시체 — 부엌 수사 `cook`<br>품·시체 — 병든 순례자 `pilgrim_5` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `he_mound_crate` ×100<br>물체·상자 `he_pilgrims_chest`(잠김 DC 15) ×170<br>물체·상자 `abbess_chest`(잠김 DC 15) ×150<br>물체·상자 `dorm_cellar_box`(잠김 DC 10) ×60<br>품·시체 — 경비 수사 6명(총 ×63)<br>품·시체 — 부엌 수사 `cook` ×9<br>품·시체 — 정원지기 수사 `gardener` ×5<br>품·시체 — 어린 수련자 `novice_0` ×13<br>품·시체 — 의심하는 수련자 유트 `novice_1` ×6<br>품·시체 — 병든 순례자 4명(총 ×4)<br>품·시체 — 차례를 기다리는 소프 `pilgrim_2` ×2 — 조건: 꺼짐(`waiting_sent_home`)<br>품·시체 — 차례를 기다리는 가렛 `pilgrim_3` ×4 — 조건: 꺼짐(`waiting_sent_home`)<br>시체 — 원장 세레이 담 `serei_below` ×9 — 조건: `serei_went_down` 그리고 꺼짐(`dead_serei`)<br>품·시체 — 저녁의 집 수사 4명(총 ×59)<br>증원 시체 — 사제 시종(조우 `he_cloister`) 2명(총 ×11)<br>증원 시체 — 사제 시종(조우 `he_shelter`) ×12 |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`)<br>증원 시체 — 사제 시종(조우 `he_cloister`)<br>증원 시체 — 사제(조우 `he_cloister`) |
| [기본 독](../07_Item_and_Equipment_Database/item_gear.md#basic_poison) | 품·시체 — 정원지기 수사 `gardener` |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `kitchen_stores` ×2 |
| [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) | 물체·상자 `he_mound_crate` |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 품·시체 — 의심하는 수련자 유트 `novice_1`<br>품·시체 — 병든 순례자 `pilgrim_1`<br>품·시체 — 차례를 기다리는 소프 `pilgrim_2` — 조건: 꺼짐(`waiting_sent_home`) |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 증원 시체 — 사제 시종(조우 `he_cloister`) |
| [독 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_poison_resistance) | 물체·상자 `he_mound_crate` |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 암살자 `he_pilgrims_0`<br>품·시체 — 경비 수사 `praying_warden_1` — 조건: `house_wardens_away`<br>시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`)<br>품·시체 — 저녁의 집 수사 `shelter_brother_2` |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 품·시체 — 어린 수련자 `novice_0` |
| [말린 줄 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_rope_sausage) | 품·시체 — 경비 수사 `cloister_brother_1` |
| [매운 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#spicy_sausage_links) | 품·시체 — 어린 수련자 `novice_0` |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 품·시체 — 경비 수사 6명(총 ×6)<br>시체 — 원장 세레이 담 2명(총 ×2)<br>품·시체 — 저녁의 집 수사 4명(총 ×4)<br>증원 시체 — 사제 시종(조우 `he_cloister`) 2명(총 ×2)<br>증원 시체 — 사제(조우 `he_cloister`)<br>증원 시체 — 사제 시종(조우 `he_shelter`) |
| [메이스 +1](../07_Item_and_Equipment_Database/magic_weapons.md#mace_plus_1) | 이름 있는 전리품 — 경비 수사 `cloister_warden_0` — 조건: 꺼짐(`house_wardens_away`) |
| [바게트](../07_Item_and_Equipment_Database/item_food.md#baguette) | 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) |
| [벨벳 속삭임 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#velvet_whisper_amulet) | 정해진 상자 `dorm_cellar_box` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 시체 — 원장 세레이 담 `serei_below` — 조건: `serei_went_down` 그리고 꺼짐(`dead_serei`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 늘어진 그림자 2명(총 ×4) |
| [붉은갓 버섯](../07_Item_and_Equipment_Database/item_food.md#blushcap_mushroom) | 시체 — 첩자 `he_pilgrims_1` |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 부엌 수사 `cook`<br>품·시체 — 의심하는 수련자 유트 `novice_1` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `abbess_chest`(잠김 DC 15)<br>물체·상자 `dorm_cellar_box`(잠김 DC 10) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 품·시체 — 경비 수사 2명(총 ×2)<br>품·시체 — 저녁의 집 수사 `shelter_brother_3` |
| [소검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortsword) | 시체 — 암살자 `he_pilgrims_0`<br>시체 — 첩자 `he_pilgrims_1` |
| [손쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#hand_crossbow) | 시체 — 첩자 `he_pilgrims_1` |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 증원 시체 — 사제 시종(조우 `he_shelter`) |
| [어둠 엘프 독](../07_Item_and_Equipment_Database/item_gear.md#dark_elf_poison) | 물체·상자 `he_pilgrims_chest`(잠김 DC 15) ×2 |
| [완두콩 수프](../07_Item_and_Equipment_Database/item_food.md#split_pea_soup) | 시체 — 원장 세레이 담 `serei_below` — 조건: `serei_went_down` 그리고 꺼짐(`dead_serei`) |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 함정 `shelter_censer` 해체(DC 14) ×2<br>시체 — 원장 세레이 담 `serei_below` — 조건: `serei_went_down` 그리고 꺼짐(`dead_serei`)<br>증원 시체 — 사제 시종(조우 `he_cloister`) 2명(총 ×2)<br>증원 시체 — 사제 시종(조우 `he_shelter`) |
| [조용한 조언의 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#pendant_of_quiet_counsel) | 이름 있는 전리품 — 저녁의 집 수사 `shelter_brother_0` |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 품·시체 — 어린 수련자 `novice_0` |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 물체·상자 `abbess_chest`(잠김 DC 15) |
| [주문 두루마리: 안개 걸음](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_misty_step) | 물체·상자 `he_pilgrims_chest`(잠김 DC 15) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `pilgrim_supplies`<br>품·시체 — 경비 수사 2명(총 ×2) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 증원 시체 — 사제 시종(조우 `he_cloister`) |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 증원 시체 — 사제 시종(조우 `he_cloister`) |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 썩은 덩굴무지 `he_mound_0` ×2<br>시체 — 보랏빛 균사 2명(총 ×2) |
| [화덕 빵 파이](../07_Item_and_Equipment_Database/item_food.md#flatbread_pie) | 물체·상자 `kitchen_stores` ×2<br>물체·상자 `pilgrim_supplies` ×3 |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 원장 세레이 담 `serei` — 조건: 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) |
| [흘린 한 시간](../07_Item_and_Equipment_Database/item_material.md#lost_hour) | 함정 `shelter_censer` 해체(DC 14) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 품·시체 — 병든 순례자 2명(총 ×2)<br>품·시체 — 차례를 기다리는 소프 `pilgrim_2` — 조건: 꺼짐(`waiting_sent_home`)<br>품·시체 — 차례를 기다리는 가렛 `pilgrim_3` — 조건: 꺼짐(`waiting_sent_home`)<br>대화 [house_cook/bread](../04_Dialogue_Database/house_cook.md#node-bread) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_house_of_evening_9 | 꺼짐(`house_truth_seen`) | 어린 수련자: 쉼터 문은 왜 밖에서 잠가?<br>의심하는 수련자 유트: 안에서는 아무도 안 잠가 달라고 해서 그렇대. |
