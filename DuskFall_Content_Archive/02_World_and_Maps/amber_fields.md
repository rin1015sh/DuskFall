# 호박 평원 (amber_fields)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Amber Fields |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 283×140칸(층·굴 자리 포함, 바깥 160×140) |
| 권장 레벨 | 6(진행표 레벨 5, 경험치 배율 1.8) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/amber_fields.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 2막 허브(160×140) 1차: 서쪽 경계 진입점(빛의 벽 안쪽 — 돌아갈 수 없음) → 들판(굳은 사람 6 조사) → 남서 물방앗간(선 루트 거점)·서쪽 출장 수도원(악 루트) → 북쪽 바위 언덕 재망토 야영지(마로크·기사 6, 기름통 2) → 북서 협곡(추격 — 언덕길 결과별) → 북동 떨어진 해 구덩이(높이 0, 그림자 칸 망령 4·조각 4 깨면 광휘 폭발) → 남쪽 고요골(로웨나) → 남서 빚 매복(협박 갈래) → 동쪽 들 그림자 칸(망령 a·b, 와이번). 2차 동쪽 왕도: 꺼진 등불 길(둔덕 사이) → 축제 행렬(북쪽 윗길 5·남쪽 도랑길 0) → 점등인 언덕(4·6·8 굽잇길) → 칼레단 성문(닫힘 — 3막 맵이 생기면 연다). 출구 표지 6곳은 맵이 생기면 이동 칸. |

## 배치도

![호박 평원 배치도](images/amber_fields.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 정원으로 [157, 94] | [호박 정원](../02_World_and_Maps/amber_garden.md) | `amber_entry` | `dream3_seen` | `data/maps/amber_fields.json:1521` |
| 올루네 사원으로 [153, 2] | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1524` |
| 저녁의 집 본원으로 [2, 39] | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1527` |
| 옛 천문관으로 [39, 1] | [옛 천문관](../02_World_and_Maps/old_observatory.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1531` |
| 고갯길로 [157, 134] | [고갯길](../02_World_and_Maps/high_pass.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1534` |
| 회색귀 옛 굴로 [3, 16] | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | `fields_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1537` |
| 별배 무덤으로 [107, 1] | [별배 무덤](../02_World_and_Maps/starwreck.md) | `fields_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1540` |
| 하루장터로 [50, 138] | [하루장터](../02_World_and_Maps/lent_market.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1543` |
| 먹힌 바르탄으로 [3, 69] | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | `amber_entry` | `bell_5` | `data/maps/amber_fields.json:1546` |
| 얼어붙은 여울로 [129, 1] | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1549` |
| 거인의 돌계단으로 [79, 138] | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | `amber_entry` | 조건 없음(항상) | `data/maps/amber_fields.json:1552` |
| 대화로 넘어감 | [왕도 칼레단](../02_World_and_Maps/calledan.md) | `calledan_entry` | 대화 `calledan_threshold/cross`에 도착 | `data/dialogues/calledan_threshold.json:57` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 정원](../02_World_and_Maps/amber_garden.md) | 호박 평원으로 | 조건 없음(항상) |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 멈춘 들판으로 | 조건 없음(항상) |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 멈춘 들판으로 | 조건 없음(항상) |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 호박 평원으로 | 조건 없음(항상) |
| [고갯길](../02_World_and_Maps/high_pass.md) | 호박 평원으로 | 조건 없음(항상) |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 호박 평원으로 | 조건 없음(항상) |
| [하루장터](../02_World_and_Maps/lent_market.md) | 호박 평원으로 | 조건 없음(항상) |
| [옛 천문관](../02_World_and_Maps/old_observatory.md) | 호박 평원으로 | 조건 없음(항상) |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 호박 평원으로 | 조건 없음(항상) |
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 호박 평원으로 | 조건 없음(항상) |
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | 호박 평원으로 | 조건 없음(항상) |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 대화 border_threshold/cross | 조건 없음(항상) |

## 안의 장소

### 거울을 깨는 집

`af_medusa` · 구역 · `data/maps/amber_fields.json:1915`

- 적: 메두사 ×1
- 살펴볼 것: 얼굴을 가린 석상(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`af_medusa_chest`)
- 사건: 조우 `af_medusa`

### 돌담 미로

`af_minotaurs` · 구역 · `data/maps/amber_fields.json:1916`

- 적: 미노타우로스 ×2
- 살펴볼 것: 벽에 매단 실타래(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`af_minotaurs_crate`)
- 사건: 조우 `af_minotaurs`

### 엎어진 곡마단

`af_circus` · 구역 · `data/maps/amber_fields.json:1917`

- 적: 코뿔소 ×1; 왕뱀 ×1; 유인원 ×2; 호랑이 ×2
- 살펴볼 것: 찢긴 벽보(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`af_circus_chest`)
- 사건: 조우 `af_circus`

### 북쪽에서 온 짐승

`af_mammoth` · 구역 · `data/maps/amber_fields.json:1918`

- 적: 매머드 ×1
- 살펴볼 것: 뽑힌 말뚝과 사슬(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`af_mammoth_crate`)
- 사건: 조우 `af_mammoth`

### 집을 의자로 쓰는 둘

`af_giants` · 구역 · `data/maps/amber_fields.json:1919`

- 적: 오우거 ×1; 언덕거인 ×1
- 살펴볼 것: 눌린 오두막(감지 DC 12), 멈춘 파도(자연 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`af_giants_crate`)
- 사건: 조우 `af_giants`

### 춤추는 고리

`af_ring` · 구역 · `data/maps/amber_fields.json:1920`

- 적: 큰뿔사슴 ×1; 깜빡개 ×2; 스프라이트 ×2; 사티로스 ×2; 드라이어드 ×1
- 살펴볼 것: 밟혀 누운 풀(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`af_ring_crate`)
- 사건: 조우 `af_ring`

### 돌 짐승 우리

`af_basilisks` · 구역 · `data/maps/amber_fields.json:1921`

- 적: 코카트리스 ×2; 바실리스크 ×2
- 살펴볼 것: 돌이 된 양(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`af_basilisks_crate`)
- 사건: 조우 `af_basilisks`

### 타는 두렁

`af_ember` · 구역 · `data/maps/amber_fields.json:1922`

- 적: 불 정령 ×1
- 살펴볼 것: 재가 된 허수아비(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`af_ember_crate`)
- 사건: 조우 `af_ember`

### 저녁 안으로

`entry` · 구역 · 이동 지점 경계 안쪽 · `data/maps/amber_fields.json:1923`

- 살펴볼 것: 경계가 서 있던 자리(감지 DC 8)

### 물방앗간

`mill` · 건물 1층 · `data/maps/amber_fields.json:1505`

도면 메모: 물방앗간(새 피난처) — 방아실 위 곡물 복층, 앞은 피난민 거실, 2층은 창고와 잠방 둘

- 사람: [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md) (`act1_refugees_saved` 그리고 `wl_saved`); [로완](../03_NPC_Database/amber_fields__rowan_mill.md) (`act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`)); [간장독 할머니](../03_NPC_Database/denna.md) (`act1_refugees_saved` 그리고 `cr_done`); [할다](../03_NPC_Database/halda.md) (`act1_refugees_saved` 그리고 꺼짐(`bell_5`)); [치유사 오세](../03_NPC_Database/ose.md) (`act1_refugees_saved`); [과부 이다](../03_NPC_Database/ida.md) (`act1_refugees_saved`); [보르스 데일](../03_NPC_Database/bors.md) (`act1_refugees_saved` 그리고 `torvan_captain_spared`); [피난민](../03_NPC_Database/amber_fields__mill_refugee_0.md) (`act1_refugees_saved`); [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md) (`act1_refugees_saved`); [이웃 마타](../03_NPC_Database/per_neighbor.md) (`met_rowena` 그리고 꺼짐(`per_in_camp`)); [치유사 유니](../03_NPC_Database/nh_yuni.md) (`nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`)); [미오의 어머니](../03_NPC_Database/mio_mother.md) (`bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)); [미오](../03_NPC_Database/mio.md) (`bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`))
- 살펴볼 것: 멈춘 물레바퀴(비전학 DC 10)
- 물체·장치: 문 1개(`mill_door`); 장치 1개(`mill_sluice`); 떨어뜨릴 수 있는 물체 1개(`mill_hoist`); 쏟아지는 통 1개(`mill_water`)
- 드나드는 길: 마른 강둑 구멍으로; 위층으로 올라가기

### 출장 수도원 예배당

`house_chapter` · 건물 1층 · `data/maps/amber_fields.json:1859`

도면 메모: 출장 수도원 예배당 — 기둥 줄 예배실·제의실, 위는 종탑 다락과 수사 방

- 사람: [오렐 수사](../03_NPC_Database/orel.md) (`act1_refugees_given` 그리고 꺼짐(`dead_orel`)); [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_0.md) (`act1_refugees_given`); [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md) (`act1_refugees_given`)
- 살펴볼 것: 수도원 기록부(조사 DC 13)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`house_offering_box`); 쏟아지는 통 1개(`chapter_oil`)
- 드나드는 길: 위층으로 올라가기

### 재망토 야영지

`ashcloak_camp` · 구역 · `data/maps/amber_fields.json:1926`

- 사람: [재망토 단장 마로크](../03_NPC_Database/marok.md); [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_0.md); [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_1.md); [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_2.md); [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_3.md)
- 살펴볼 것: 기름 홈통(조사 DC 10), 갈라진 가장자리(생존 DC 13), 언덕 위의 배(역사 DC 10)
- 물체·장치: 쏟아지는 통 2개(`ashcloak_oil_a`, `ashcloak_oil_b`); 상자·담긴 물건(잠김) 1개(`ashcloak_chest`); 터지는 물체 2개(`ashcloak_keg_a`, `ashcloak_keg_b`); 장치 1개(`oil_chute`); 상자·담긴 물건 1개(`ashcloak_armory`)
- 사건: 조우 `af_ashcloak_camp`

### (이름 없는 구역 ashcloak_hunt)

`ashcloak_hunt` · 구역 · `data/maps/amber_fields.json:1927`

- 사람: [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md) 3명 (`ashcloak_fled`); [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) 5명 (`ashcloak_slain`)
- 살펴볼 것: 협곡 위 바위(조사 DC 12), 절벽 위 괸 바위(감지 DC 12)
- 물체·장치: 굴릴 수 있는 바위 2개(`canyon_boulder_w`, `canyon_boulder_e`); 부수면 일이 생기는 물체 2개(`canyon_wedge_w`, `canyon_wedge_e`)
- 사건: 대화 [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md); 조우 `af_ashcloak_hunt`

### 떨어진 해 구덩이

`crater` · 구역 · `data/maps/amber_fields.json:1928`

- 사람: [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0) 2명 (꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)); [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md) 2명 ((`ashcloak_truce` 또는 `ashcloak_allied`))
- 적: 호박 망령 ×4
- 살펴볼 것: 유리 흙(감지 DC 14), 갈라진 가장자리(생존 DC 13)
- 물체·장치: 터지는 물체 4개(`sun_shard_0`, `sun_shard_1`, `sun_shard_2`, `sun_shard_3`)
- 함정: `crater_ember`
- 드나드는 길: 녹아내린 틈으로
- 사건: 컷신 `fields_crater`([호박 평원](../02_World_and_Maps/amber_fields.md)); 조우 `af_crater`

### 고요골

`stillvale` · 구역 · `data/maps/amber_fields.json:1509`

- 사람: [로웨나 마르로우](../03_NPC_Database/rowena.md); [고요골 사람](../03_NPC_Database/amber_fields__stillvale_0.md); [고요골 사람](../03_NPC_Database/amber_fields__stillvale_1.md); [고요골 사람](../03_NPC_Database/amber_fields__stillvale_2.md); [고요골 사람](../03_NPC_Database/amber_fields__stillvale_3.md); [고요골 사람](../03_NPC_Database/amber_fields__stillvale_4.md); [고요골 사람](../03_NPC_Database/amber_fields__stillvale_5.md)
- 살펴볼 것: 우물가 게시판(조사 DC 1), 삐걱이는 마루(감지 DC 12), 차려진 식탁(통찰 DC 8), 파인 길(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`stillvale_larder`); 상자·담긴 물건(잠김) 1개(`stillvale_cellar_box`); 쏟아지는 통 3개(`stillvale_rain_0`, `stillvale_rain_1`, `stillvale_rain_2`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 위층으로 올라가기

### (이름 없는 구역 debt_ambush)

`debt_ambush` · 구역 · `data/maps/amber_fields.json:1930`

- 사람: [수금 수사 페넬](../03_NPC_Database/fenel.md) (`act1_odric_blackmailed`); [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md) 2명 (`act1_odric_blackmailed`); [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md) 2명 (`act1_odric_blackmailed`)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`debt_cart_box`)
- 사건: 대화 [debt_collector](../04_Dialogue_Database/debt_collector.md); 조우 `af_debt`

### (이름 없는 구역 field_wraiths_a)

`field_wraiths_a` · 구역 · `data/maps/amber_fields.json:1931`

- 사람: [새참을 알리던 이](../03_NPC_Database/_groups.md#amber_fieldsfield_wraith_a_2)
- 적: 호박 망령 ×2
- 살펴볼 것: 떠 있는 꽃잎(감지 DC 8)

### (이름 없는 구역 field_wraiths_b)

`field_wraiths_b` · 구역 · `data/maps/amber_fields.json:1932`

- 적: 호박 망령 ×4; 와이번 ×1
- 살펴볼 것: 허공에 걸린 화살(감지 DC 8)
- 물체·장치: 장치 3개(`field_lamp_a`, `field_lamp_b`, `field_lamp_c`)
- 함정: `field_noon_plate`
- 사건: 조우 `af_wraiths_b`

### 꺼진 등불 길

`lamps` · 구역 · 이동 지점 왕도 초입 · `data/maps/amber_fields.json:1933`

- 사람: [등불 끄던 이](../03_NPC_Database/_groups.md#amber_fieldslamp_shade_2)
- 적: 늘어진 그림자 ×3
- 살펴볼 것: 휘어진 가로등(통찰 DC 8)
- 물체·장치: 장치 5개(`dead_lamp_0`, `dead_lamp_1`, `dead_lamp_2`, `dead_lamp_3`, `dead_lamp_4`)
- 사건: 조우 `af_lamps`

### (이름 없는 구역 feran)

`feran` · 구역 · `data/maps/amber_fields.json:1261`

- 사람: [페란](../03_NPC_Database/feran.md)
- 살펴볼 것: 굳은 여인(통찰 DC 8)
- 사건: 대화 [orso_toll](../04_Dialogue_Database/orso_toll.md)

### 멈춘 축제 행렬

`royal_road` · 구역 · `data/maps/amber_fields.json:1935`

- 사람: [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md) (`house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)); [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3) 2명 (`house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)); [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md) (꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)); [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1) 5명 (꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)); [황혼 사냥개](../03_NPC_Database/rr_hound_0.md) (꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`)); [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md) (꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`))
- 적: 황혼 물든 마법사 ×1 (`house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)); 사제 시종 ×1 (`house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)); 황혼 사냥개 ×2 (꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`)); 황혼 사냥개 ×2 (꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`))
- 살펴볼 것: 꽃수레(통찰 DC 8)
- 물체·장치: 장치 3개(`royal_lamp_0`, `royal_lamp_1`, `royal_lamp_2`)
- 사건: 조우 `af_royal_road`

### 점등인의 언덕

`hill` · 구역 · 이동 지점 점등인의 언덕 · `data/maps/amber_fields.json:1936`

- 사건: 대화 [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md)

### (이름 없는 구역 calledan_gate)

`calledan_gate` · 구역 · `data/maps/amber_fields.json:1937`

- 사건: 대화 [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md)

### 굳은 강 밑

`river_under` · 층·지하·굴 · `data/maps/amber_fields.json:1938`

- 살펴볼 것: 강의 배(자연 DC 10), 강바닥의 잠자리(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`river_chest`); 상자·담긴 물건 1개(`river_crate`)
- 드나드는 길: 마른 강둑 구멍으로; 고요골 저장고로; 녹아내린 틈으로

### 해가 쪼갠 틈

`sun_rift` · 구역 · `data/maps/amber_fields.json:1939`

- 살펴볼 것: 틈 가장자리(자연 DC 12)

### 고요골 집 2층

`stillvale_long_f2` · 층·지하·굴 · `data/maps/amber_fields.json:1`

- 드나드는 길: 위층으로 올라가기

### 물방앗간 2층

`mill_f2` · 층·지하·굴 · `data/maps/amber_fields.json:1`

- 드나드는 길: 위층으로 올라가기

### 붉은 기와집 2층

`stillvale_tile_f2` · 층·지하·굴 · `data/maps/amber_fields.json:1`

- 드나드는 길: 위층으로 올라가기

### 저장고

`stillvale_low_cellar` · 층·지하·굴 · 어두움 · `data/maps/amber_fields.json:1`

- 드나드는 길: 고요골 저장고로; 위층으로 올라가기

### 종탑 다락

`house_chapter_f2` · 층·지하·굴 · `data/maps/amber_fields.json:1`

- 드나드는 길: 위층으로 올라가기

### 고요골 집

`stillvale_long` · 건물 1층 · `data/maps/amber_fields.json:1559`

도면 메모: 고요골 집 — 2층집(부엌 겸 거실·식료 창고 / 층계참·아이 방·큰 침실)

- 살펴볼 것: 차려진 식탁(통찰 DC 8)
- 드나드는 길: 위층으로 올라가기

### 고요골 집

`stillvale_loft_a` · 건물 1층 · `data/maps/amber_fields.json:1669`

도면 메모: 고요골 집 — 초가, 다락 복층 침상 + 식료 방

- 물체·장치: 쏟아지는 통 1개(`stillvale_rain_0`)

### 고요골 집

`stillvale_tile` · 건물 1층 · `data/maps/amber_fields.json:1702`

도면 메모: 고요골 집 — 붉은 기와 2층(부엌·거실 / 큰 침실·작은방)

- 드나드는 길: 위층으로 올라가기

### 고요골 집

`stillvale_gable` · 건물 1층 · `data/maps/amber_fields.json:1751`

도면 메모: 고요골 집 — 초가 박공, 다락 복층 + 광

- 배치된 콘텐츠 없음

### 고요골 집

`stillvale_rotten` · 건물 1층 · `data/maps/amber_fields.json:1782`

도면 메모: 고요골 집 — 너와, 침실 + 거실(썩은 마루 collapses stillvale_floor는 그대로)

- 살펴볼 것: 삐걱이는 마루(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`stillvale_larder`); 상자·담긴 물건(잠김) 1개(`stillvale_cellar_box`)

### 고요골 집

`stillvale_low` · 건물 1층 · `data/maps/amber_fields.json:1810`

도면 메모: 고요골 집 — 낮은 초가, 침실 + 지하 저장고

- 드나드는 길: 위층으로 올라가기

### 그 밖의 자리

`_outside` · 나머지

- 사람: [대장장이 욘](../03_NPC_Database/amber_fields__gd_jon.md) (`gd_out_jon`); [루오](../03_NPC_Database/amber_fields__gd_ruo.md) (`gd_out_ruo`)
- 살펴볼 것: 추수꾼(통찰 DC 8), 우체부(통찰 DC 8), 연인 둘(통찰 DC 8), 아이와 개(통찰 DC 8), 늙은 사제(통찰 DC 8), 병사(통찰 DC 8), 공중의 편지(감지 DC 8), 작은 발자국(생존 DC 10), 북쪽의 불빛(감지 DC 9), 모래가 묻은 이정표(조사 DC 9), 녹지 않은 눈(생존 DC 12)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md) | 물방앗간 | 30,111 | refugees | `act1_refugees_saved` 그리고 `wl_saved` | [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | `794` |
| [로완](../03_NPC_Database/amber_fields__rowan_mill.md) | 물방앗간 | 29,111 | refugees | `act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`) | [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | `806` |
| [간장독 할머니](../03_NPC_Database/denna.md) | 버려진 물방앗간 | 27,112 | refugees | `act1_refugees_saved` 그리고 `cr_done` | [sq_denna](../04_Dialogue_Database/sq_denna.md) | `818` |
| [할다](../03_NPC_Database/halda.md) | 물방앗간 | 32,108 | refugees | `act1_refugees_saved` 그리고 꺼짐(`bell_5`) | [halda_mill](../04_Dialogue_Database/halda_mill.md) | `838` |
| [치유사 오세](../03_NPC_Database/ose.md) | 버려진 물방앗간 | 36,119 | refugees | `act1_refugees_saved` | [ose_healer](../04_Dialogue_Database/ose_healer.md) | `850` |
| [과부 이다](../03_NPC_Database/ida.md) | 버려진 물방앗간 | 16,116 | refugees | `act1_refugees_saved` | [st_ida_mill](../04_Dialogue_Database/st_ida_mill.md) | `862` |
| [보르스 데일](../03_NPC_Database/bors.md) | 버려진 물방앗간 | 40,120 | refugees | `act1_refugees_saved` 그리고 `torvan_captain_spared` | [st_bors_mill](../04_Dialogue_Database/st_bors_mill.md) | `874` |
| [피난민](../03_NPC_Database/amber_fields__mill_refugee_0.md) | 버려진 물방앗간 | 38,114 | refugees | `act1_refugees_saved` | [st_mill_refugee_0](../04_Dialogue_Database/st_mill_refugee_0.md) | `886` |
| [피난민](../03_NPC_Database/amber_fields__mill_refugee_1.md) | 버려진 물방앗간 | 12,110 | refugees | `act1_refugees_saved` | [st_mill_refugee_1](../04_Dialogue_Database/st_mill_refugee_1.md) | `896` |
| [이웃 마타](../03_NPC_Database/per_neighbor.md) | 버려진 물방앗간 | 33,122 | refugees | `met_rowena` 그리고 꺼짐(`per_in_camp`) | [per_arrives](../04_Dialogue_Database/per_arrives.md) | `906` |
| [오렐 수사](../03_NPC_Database/orel.md) | 출장 수도원 | 20,46 | house | `act1_refugees_given` 그리고 꺼짐(`dead_orel`) | [orel_house_shop](../04_Dialogue_Database/orel_house_shop.md) | `917` |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_0.md) | 출장 수도원 예배당 | 16,40 | house | `act1_refugees_given` | [st_fields_monk_a](../04_Dialogue_Database/st_fields_monk_a.md) | `929` |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__house_monk_1.md) | 출장 수도원 | 26,42 | house | `act1_refugees_given` | [st_fields_monk_b](../04_Dialogue_Database/st_fields_monk_b.md) | `939` |
| [재망토 단장 마로크](../03_NPC_Database/marok.md) | 재망토 야영지 | 82,13 | ashcloak | 항상 | [marok_camp](../04_Dialogue_Database/marok_camp.md) | `948` |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_0.md) | 재망토 야영지 | 74,12 | ashcloak | 항상 | [st_camp_knight_0](../04_Dialogue_Database/st_camp_knight_0.md) | `950` |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_1.md) | 재망토 야영지 | 90,14 | ashcloak | 항상 | [st_camp_knight_1](../04_Dialogue_Database/st_camp_knight_1.md) | `960` |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_2.md) | 재망토 야영지 | 78,24 | ashcloak | 항상 | [st_camp_knight_2](../04_Dialogue_Database/st_camp_knight_2.md) | `970` |
| [재망토 기사](../03_NPC_Database/amber_fields__ashcloak_camp_3.md) | 재망토 야영지 | 88,26 | ashcloak | 항상 | [st_camp_knight_3](../04_Dialogue_Database/st_camp_knight_3.md) | `980` |
| [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 39,18 | ashcloak_hunt | `ashcloak_fled` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `990` |
| [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 43,16 | ashcloak_hunt | `ashcloak_fled` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1001` |
| [재망토 정찰대](../03_NPC_Database/amber_fields__hunt_scout_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 41,12 | ashcloak_hunt | `ashcloak_fled` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1012` |
| [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 38,20 | ashcloak_hunt | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1023` |
| [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 42,19 | ashcloak_hunt | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1034` |
| [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 40,14 | ashcloak_hunt | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1045` |
| [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 42,10 | ashcloak_hunt | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1056` |
| [재망토 복수조](../03_NPC_Database/amber_fields__hunt_avenger_0.md) | (이름 없는 구역 `ashcloak_hunt`) | 37,12 | ashcloak_hunt | `ashcloak_slain` | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | `1067` |
| [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md) | 떨어진 해 구덩이 | 100,30 | ashcloak_allies | (`ashcloak_truce` 또는 `ashcloak_allied`) | [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md) | `1091` |
| [재망토 정찰병](../03_NPC_Database/amber_fields__crater_ally_0.md) | 떨어진 해 구덩이 | 108,28 | ashcloak_allies | (`ashcloak_truce` 또는 `ashcloak_allied`) | [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md) | `1111` |
| [로웨나 마르로우](../03_NPC_Database/rowena.md) | 고요골 | 83,112 | house | 항상 | [tis_rowena](../04_Dialogue_Database/tis_rowena.md) | `1122` |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_0.md) | 고요골 | 70,112 | house | 항상 | [st_stillvale_0](../04_Dialogue_Database/st_stillvale_0.md) | `1133` |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_1.md) | 고요골 | 78,114 | house | 항상 | [st_stillvale_1](../04_Dialogue_Database/st_stillvale_1.md) | `1143` |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_2.md) | 고요골 | 92,113 | house | 항상 | [st_stillvale_2](../04_Dialogue_Database/st_stillvale_2.md) | `1153` |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_3.md) | 고요골 | 86,120 | house | 항상 | [st_stillvale_3](../04_Dialogue_Database/st_stillvale_3.md) | `1163` |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_4.md) | 고요골 | 72,124 | house | 항상 | [st_stillvale_4](../04_Dialogue_Database/st_stillvale_4.md) | `1173` |
| [고요골 사람](../03_NPC_Database/amber_fields__stillvale_5.md) | 고요골 | 96,124 | house | 항상 | [st_stillvale_5](../04_Dialogue_Database/st_stillvale_5.md) | `1183` |
| [수금 수사 페넬](../03_NPC_Database/fenel.md) | (이름 없는 구역 `debt_ambush`) | 48,90 | house_debt | `act1_odric_blackmailed` | [debt_collector](../04_Dialogue_Database/debt_collector.md) | `1193` |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md) | (이름 없는 구역 `debt_ambush`) | 50,88 | house_debt | `act1_odric_blackmailed` | [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md) | `1205` |
| [저녁의 집 수사](../03_NPC_Database/amber_fields__debt_0.md) | (이름 없는 구역 `debt_ambush`) | 50,93 | house_debt | `act1_odric_blackmailed` | [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md) | `1216` |
| [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md) | (이름 없는 구역 `debt_ambush`) | 46,87 | house_debt | `act1_odric_blackmailed` | [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md) | `1227` |
| [저녁의 집 경비](../03_NPC_Database/amber_fields__debt_2.md) | (이름 없는 구역 `debt_ambush`) | 46,95 | house_debt | `act1_odric_blackmailed` | [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md) | `1238` |
| [페란](../03_NPC_Database/feran.md) | (이름 없는 구역 `feran`) | 129,63 | amber_folk | 항상 | [orso_toll](../04_Dialogue_Database/orso_toll.md) | `1261` |
| [치유사 유니](../03_NPC_Database/nh_yuni.md) | 버려진 물방앗간 | 41,110 | mill | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | [nh_yuni_mill](../04_Dialogue_Database/nh_yuni_mill.md) | `1438` |
| [미오의 어머니](../03_NPC_Database/mio_mother.md) | 버려진 물방앗간 | 22,114 | refugees | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | [af_mio](../04_Dialogue_Database/af_mio.md) | `1451` |
| [미오](../03_NPC_Database/mio.md) | 버려진 물방앗간 | 23,114 | refugees | `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) | [af_mio](../04_Dialogue_Database/af_mio.md) | `1463` |
| [대장장이 욘](../03_NPC_Database/amber_fields__gd_jon.md) | 구역 밖 | 149,130 | gate_out | `gd_out_jon` | [gd_jon](../04_Dialogue_Database/gd_jon.md) | `1479` |
| [루오](../03_NPC_Database/amber_fields__gd_ruo.md) | 구역 밖 | 151,134 | gate_out | `gd_out_ruo` | [gd_ruo](../04_Dialogue_Database/gd_ruo.md) | `1491` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `archer_a0` | 허공에 걸린 화살 | (이름 없는 구역 `field_wraiths_b`) | 124,105 | 항상 |
| `archer_a1` | — | (이름 없는 구역 `field_wraiths_b`) | 124,106 | 항상 |
| `archer_b0` | — | (이름 없는 구역 `field_wraiths_b`) | 154,112 | 항상 |
| `archer_b1` | — | (이름 없는 구역 `field_wraiths_b`) | 154,113 | 항상 |
| `fire_mage` | — | (이름 없는 구역 `field_wraiths_b`) | 120,117 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 거울을 깨는 집 | 메두사 (`medusa`) | 1 | 항상 | — | `768` |
| 돌담 미로 | 미노타우로스 (`minotaur`) | 2 | 항상 | — | `769` |
| 엎어진 곡마단 | 코뿔소 (`rhinoceros`) | 1 | 항상 | — | `771` |
| 엎어진 곡마단 | 왕뱀 (`giant_constrictor_snake`) | 1 | 항상 | — | `772` |
| 엎어진 곡마단 | 유인원 (`ape`) | 2 | 항상 | — | `773` |
| 엎어진 곡마단 | 호랑이 (`tiger`) | 2 | 항상 | — | `775` |
| 북쪽에서 온 짐승 | 매머드 (`mammoth`) | 1 | 항상 | — | `777` |
| 집을 의자로 쓰는 둘 | 오우거 (`ogre`) | 1 | 항상 | — | `778` |
| 집을 의자로 쓰는 둘 | 언덕거인 (`hill_giant`) | 1 | 항상 | — | `779` |
| 춤추는 고리 | 큰뿔사슴 (`giant_elk`) | 1 | 항상 | — | `780` |
| 춤추는 고리 | 깜빡개 (`blink_dog`) | 2 | 항상 | — | `781` |
| 춤추는 고리 | 스프라이트 (`sprite`) | 2 | 항상 | — | `783` |
| 춤추는 고리 | 사티로스 (`satyr`) | 2 | 항상 | — | `785` |
| 춤추는 고리 | 드라이어드 (`dryad`) | 1 | 항상 | — | `787` |
| 돌 짐승 우리 | 코카트리스 (`cockatrice`) | 2 | 항상 | — | `788` |
| 돌 짐승 우리 | 바실리스크 (`basilisk`) | 2 | 항상 | — | `790` |
| 타는 두렁 | 불 정령 (`fire_elemental`) | 1 | 항상 | — | `792` |
| 떨어진 해 구덩이 | 호박 망령 (`amber_wraith`) | 4 | 항상 | — | `1077` |
| 떨어진 해 구덩이 | [재망토 정찰병](../03_NPC_Database/_groups.md#amber_fieldscrater_scout_0) (`ashcloak_veteran`) | 2 | 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) | — | `1082` |
| (이름 없는 구역 `field_wraiths_a`) | 호박 망령 (`amber_wraith`) | 2 | 항상 | — | `1248` |
| (이름 없는 구역 `field_wraiths_a`) | [새참을 알리던 이](../03_NPC_Database/_groups.md#amber_fieldsfield_wraith_a_2) (`bell_crier`) | 1 | 항상 | — | `1250` |
| (이름 없는 구역 `field_wraiths_b`) | 호박 망령 (`amber_wraith`) | 4 | 항상 | — | `1251` |
| (이름 없는 구역 `field_wraiths_b`) | 와이번 (`wyvern`) | 1 | 항상 | — | `1255` |
| 꺼진 등불 길 | 늘어진 그림자 (`long_shadow`) | 3 | 항상 | 매복 | `1256` |
| 꺼진 등불 길 | [등불 끄던 이](../03_NPC_Database/_groups.md#amber_fieldslamp_shade_2) (`bell_crier`) | 1 | 항상 | 매복 | `1258` |
| 멈춘 축제 행렬 | [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md) (`dusk_mage`) | 1 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1272` |
| 멈춘 축제 행렬 | 황혼 물든 마법사 (`dusk_mage`) | 1 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1282` |
| 멈춘 축제 행렬 | 사제 시종 (`priest_acolyte`) | 1 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1284` |
| 멈춘 축제 행렬 | [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3) (`priest`) | 1 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1293` |
| 멈춘 축제 행렬 | [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3) (`priest_acolyte`) | 1 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1303` |
| 멈춘 축제 행렬 | [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md) (`ashcloak_veteran`) | 1 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1313` |
| 멈춘 축제 행렬 | [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1) (`ashcloak_veteran`) | 5 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | 매복 | `1325` |
| 멈춘 축제 행렬 | [황혼 사냥개](../03_NPC_Database/rr_hound_0.md) (`dusk_hound`) | 1 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`) | 매복 | `1375` |
| 멈춘 축제 행렬 | 황혼 사냥개 (`dusk_hound`) | 2 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`ashcloak_slain`) | 매복 | `1386` |
| 멈춘 축제 행렬 | [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md) (`dusk_hound`) | 1 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`) | 매복 | `1404` |
| 멈춘 축제 행렬 | 황혼 사냥개 (`dusk_hound`) | 2 | 꺼짐(`house_kept_freed`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_ashcloak_done`) 그리고 `ashcloak_slain` 그리고 (`seen_ashcloak_hunt` 또는 `marok_forgave`) | 매복 | `1415` |

### 조우 덧붙임(증원·정예·전리품)

**af_crater** 구역 「떨어진 해 구덩이」 `data/content/encounters.json:72`

- 어려운 난이도 정예 배율 {"hp": 1.35, "dmg": 1.7, "hit": 1}
- 2라운드 증원(난이도 normal 이상): 호박 망령 ×2 — 예고 「구덩이 가장자리에서 흙이 굴러떨어집니다. 누가 내려오고 있습니다」 → 「구덩이 비탈로 망령들이 내려옵니다」
- 3라운드 증원(난이도 hard 이상): 호박 망령 ×2 — 예고 「구덩이 가장자리에서 흙이 굴러떨어집니다. 누가 내려오고 있습니다」 → 「비탈 양쪽에서 망령이 하나씩 더 내려옵니다」

**af_wraiths_b** 구역 「field_wraiths_b」 `data/content/encounters.json:78`

- 어려운 난이도 정예 배율 {"hp": 1.1, "dmg": 1.2, "hit": 0}
- 3라운드 증원(난이도 normal 이상): 호박 망령 ×2 — 예고 「바람도 없는데 굳은 밀이 서걱거립니다」 → 「굳은 밀 사이에서 망령들이 걸어 나옵니다」

**af_ashcloak_camp** 구역 「재망토 야영지」 `data/content/encounters.json:83`

- 전리품: [재기수의 장궁](../07_Item_and_Equipment_Database/magic_weapons.md#ashrider_longbow) — `ashcloak_camp_0`가 지님

**af_ashcloak_hunt** 구역 「ashcloak_hunt」 `data/content/encounters.json:86`

- 어려운 난이도 정예 배율 {"hp": 1.05, "dmg": 1.1, "hit": 0}
- 3라운드 증원(난이도 hard 이상, `hunt_avenger_0`가 살아 있으면): 재망토 고참 기사 ×1 — 예고 「재망토 하나가 칼등으로 바위를 세 번 칩니다. 그자를 쓰러뜨리지 않으면 뒤처진 기사가 옵니다」 → 「뒤처졌던 기사가 협곡으로 들어섭니다」
- 전리품: [잊힌 명장의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#forgotten_masterwork_gauntlets) — `hunt_avenger_0`가 지님

**af_debt** 구역 「debt_ambush」 `data/content/encounters.json:92`

- 어려운 난이도 정예 배율 {"hp": 1.4, "dmg": 1.85, "hit": 2}
- 3라운드 증원(난이도 normal 이상, `fenel`가 살아 있으면): 영지 경비 ×1, 바르탄 쇠뇌병 ×1 — 예고 「페넬이 장부를 덮고 손을 듭니다. 페넬을 쓰러뜨리지 않으면 뒷길을 막던 이들이 옵니다」 → 「뒷길을 막고 있던 경비 둘이 다가옵니다」
- 3라운드 증원(난이도 hard 이상, `fenel`가 살아 있으면): 사제 시종 ×1, 영지 경비 ×1 — 예고 「페넬이 장부를 덮고 손을 듭니다. 페넬을 쓰러뜨리지 않으면 뒷길을 막던 이들이 옵니다」 → 「수금하러 온 사람이 둘 더 옵니다」
- 전리품: [치유의 단어 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#amulet_of_mending_words) — `fenel`가 지님

**af_lamps** 구역 「꺼진 등불 길」 `data/content/encounters.json:99`

- 어려운 난이도 정예 배율 {"hp": 1.5, "dmg": 1.95, "hit": 2}
- 2라운드 증원(난이도 normal 이상): 늘어진 그림자 ×3 — 예고 「땅에 누운 가로등 그림자가 가로등보다 많습니다」 → 「꺼진 등불마다 그림자가 하나씩 떨어집니다」
- 3라운드 증원(난이도 hard 이상): 깊은 그림자 ×1 — 예고 「땅에 누운 가로등 그림자가 가로등보다 많습니다」 → 「그림자들이 하나로 뭉쳐 짙어집니다」

**af_royal_road** 구역 「멈춘 축제 행렬」 `data/content/encounters.json:105`

- 3라운드 증원(난이도 normal 이상, `rr_house_0`가 살아 있으면): 황혼 물든 마법사 ×1, 사제 시종 ×1 — 예고 「마법사 하나가 호박빛 불꽃을 쏘아 올립니다. 그자를 쓰러뜨리지 않으면 언덕 너머에서 더 옵니다」 → 「저녁의 집 사람들이 언덕을 넘어옵니다」
- 3라운드 증원(난이도 normal 이상, `rr_hound_0`가 있으면): 황혼 사냥개 ×1 — 예고 「사냥개 하나가 먼 데를 보고 짖습니다. 그놈을 쓰러뜨리지 않으면 한 마리가 더 따라옵니다」 → 「사냥개 한 마리가 더 냄새를 맡고 찾아옵니다」
- 전리품: [예리한 집중의 로브](../07_Item_and_Equipment_Database/magic_armor.md#robe_of_keen_focus) — `rr_house_0`가 지님
- 전리품: [비켜 딛는 신](../07_Item_and_Equipment_Database/magic_accessories.md#sidestep_shoes) — `rr_ashcloak_0`가 지님

**af_ember** 구역 「타는 두렁」 `data/content/regions/wild_encounters.json:23`


**af_basilisks** 구역 「돌 짐승 우리」 `data/content/regions/wild_more_encounters.json:131`


**af_ring** 구역 「춤추는 고리」 `data/content/regions/wild_more_encounters.json:137`


**af_giants** 구역 「집을 의자로 쓰는 둘」 `data/content/regions/wild_more_encounters.json:143`


**af_mammoth** 구역 「북쪽에서 온 짐승」 `data/content/regions/wild_more_encounters.json:149`


**af_circus** 구역 「엎어진 곡마단」 `data/content/regions/wild_more_encounters.json:155`


**af_minotaurs** 구역 「돌담 미로」 `data/content/regions/wild_more_encounters.json:161`


**af_medusa** 구역 「거울을 깨는 집」 `data/content/regions/wild_more_encounters.json:167`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 거울을 깨는 집(`af_medusa`), 돌담 미로(`af_minotaurs`), 엎어진 곡마단(`af_circus`), 북쪽에서 온 짐승(`af_mammoth`), 집을 의자로 쓰는 둘(`af_giants`), 춤추는 고리(`af_ring`), 돌 짐승 우리(`af_basilisks`), 타는 두렁(`af_ember`), 떨어진 해 구덩이(`crater`), 재망토 야영지(`ashcloak_camp`), (이름 없는 구역 `ashcloak_hunt`)(`ashcloak_hunt`), (이름 없는 구역 `debt_ambush`)(`debt_ambush`), (이름 없는 구역 `field_wraiths_a`)(`field_wraiths_a`), (이름 없는 구역 `field_wraiths_b`)(`field_wraiths_b`), 꺼진 등불 길(`lamps`), 멈춘 축제 행렬(`royal_road`)

## 살펴보기

**얼굴을 가린 석상** `af_medusa_sign` — 감지 DC 12 · 칸 14,97 · 거울을 깨는 집 · `data/maps/amber_fields.json:2434`

- 성공: 구혼자였던 모양입니다. 한 손에는 돌 꽃다발, 다른 손은 눈을 가렸는데 손가락 사이가 벌어져 있습니다.
- 실패: 눈을 가린 사람 석상입니다.

**벽에 매단 실타래** `af_minotaurs_sign` — 감지 DC 12 · 칸 44,59 · 돌담 미로 · `data/maps/amber_fields.json:2435`

- 성공: 돌담 모퉁이마다 실이 묶여 있습니다. 실은 스무 걸음을 가다가 씹힌 자국으로 끝납니다.
- 실패: 누가 흘린 실타래입니다.

**찢긴 벽보** `af_circus_sign` — 감지 DC 12 · 칸 28,80 · 엎어진 곡마단 · `data/maps/amber_fields.json:2436`

- 성공: 「단장 모로코의 순한 짐승들! 아이는 반값!」 순한 짐승이라는 글자 위에 발톱 자국이 세 줄 있습니다.
- 실패: 울긋불긋한 벽보입니다.

**뽑힌 말뚝과 사슬** `af_mammoth_sign` — 감지 DC 12 · 칸 44,45 · 북쪽에서 온 짐승 · `data/maps/amber_fields.json:2437`

- 성공: 사슬 고리가 어른 팔뚝만 합니다. 누가 여기까지 끌고 왔는지, 끌고 온 사람이 어디 있는지는 발밑을 보면 압니다.
- 실패: 굵은 사슬입니다.

**눌린 오두막** `af_giants_sign` — 감지 DC 12 · 칸 58,52 · 집을 의자로 쓰는 둘 · `data/maps/amber_fields.json:2438`

- 성공: 지붕이 엉덩이 모양으로 꺼졌습니다. 주인은 창으로 빠져나온 것 같습니다. 창틀에 옷 조각이 걸려 있습니다.
- 실패: 무너진 오두막 터입니다.

**밟혀 누운 풀** `af_ring_sign` — 감지 DC 12 · 칸 79,56 · 춤추는 고리 · `data/maps/amber_fields.json:2439`

- 성공: 발굽, 맨발, 개 발자국이 둥글게 이어집니다. 사람 구두 자국도 하나 있는데, 이것만 한 번도 멈추지 않았습니다.
- 실패: 풀이 둥글게 눌려 있습니다.

**돌이 된 양** `af_basilisks_sign` — 감지 DC 12 · 칸 105,126 · 돌 짐승 우리 · `data/maps/amber_fields.json:2440`

- 성공: 털 한 올까지 돌입니다. 앞에 놓인 풀은 싱싱합니다. 돌이 된 지 하루도 안 됐습니다.
- 실패: 양 모양 돌조각입니다. 솜씨가 좋습니다.

**재가 된 허수아비** `af_ember_sign` — 생존 DC 10 · 칸 93,96 · 타는 두렁 · `data/maps/amber_fields.json:2441`

- 성공: 허수아비가 선 채로 재가 되었습니다. 모자 챙까지 그대로인데, 손가락으로 건드리자 어깨부터 소리 없이 내려앉습니다.
- 실패: 밭 가운데 잿빛 허수아비가 서 있습니다. 손을 대자마자 가루가 됩니다.

**허공에 걸린 화살** `hung_arrows` — 감지 DC 8 · 칸 125,104 · (이름 없는 구역 `field_wraiths_b`) · `data/maps/amber_fields.json:2443`

- 성공: 화살 수십 대가 가슴 높이에 떠 있습니다. 깃은 아직 떨리는 모양 그대로입니다. 꺼진 등 밑에 나방 한 마리가 떨어져 있습니다. 부싯돌을 켜자, 불빛이 닿은 쪽 날개만 한 번 퍼덕입니다.
- 실패: 화살 수십 대가 가슴 높이에 떠 있습니다. 촉은 모두 동쪽을 봅니다. 줄 끝에 꺼진 등이 하나 서 있습니다.

**떠 있는 꽃잎** `garden_petals` — 감지 DC 8 · 칸 155,95 · (이름 없는 구역 `field_wraiths_a`) · `data/maps/amber_fields.json:2458`

- 성공: 이 들판에는 꽃나무가 한 그루도 없는데, 흰 꽃잎 몇 장이 허리 높이에 떠 있습니다. 바람이 부는데도 꿈쩍하지 않습니다. 꽃잎은 동쪽으로 갈수록 많아지고, 그 너머로 담 같은 것이 보였다 안 보였다 합니다.
- 실패: 당신은 꽃잎 한 장을 손끝으로 밀어 봅니다. 꽃잎은 밀리지 않습니다. 그런데 이 들에 이런 꽃을 피울 나무가 있었던가요?

**추수꾼** `moment_harvester` — 통찰 DC 8 · 칸 30,67 · 구역 밖 · `data/maps/amber_fields.json:2478`

- 성공: 추수꾼이 마지막 이삭 한 줌을 앞에 두고 낫을 들어 올린 채 멈춰 있습니다. 베어 놓은 단은 벌써 다 묶었고, 겉옷은 돌담에 개켜 두었습니다. 분명 이것만 베고 집에 갈 참이었을 겁니다.
- 실패: 추수꾼이 낫을 들어 올린 채 굳어 있고, 발치에는 이삭이 조금 남아 있습니다. 그런데 눈은 낫 끝이 아니라 다른 데를 보고 있네요.

**우체부** `moment_postman` — 통찰 DC 8 · 칸 48,79 · 구역 밖 · `data/maps/amber_fields.json:2498`

- 성공: 우체부의 손에 편지가 한 통 들려 있습니다. 봉투에는 「큰 해넘이제 날 꼭 전할 것」이라고 적혀 있고, 받는 이의 주소는 칼레단입니다.
- 실패: 우체부가 봉투 하나를 꼭 쥐고 있는데, 하필 엄지가 글씨를 덮고 있습니다. 당신이 펴 보려 해도 그 엄지는 펴지지 않습니다.

**연인 둘** `moment_lovers` — 통찰 DC 8 · 칸 58,63 · 구역 밖 · `data/maps/amber_fields.json:2518`

- 성공: 두 사람은 막 입을 맞추려던 참입니다. 그대로 15년째, 아직도 막 맞추려던 참입니다.
- 실패: 두 사람이 손바닥 하나 들어갈까 말까 하게 바짝 마주 서 있습니다. 어쩌면 다투던 중인지도 모르겠습니다.

**아이와 개** `moment_child` — 통찰 DC 8 · 칸 70,77 · 구역 밖 · `data/maps/amber_fields.json:2530`

- 성공: 아이가 던진 막대기가 공중에 멈춰 있고, 개는 그걸 물려고 막 뛰어오르는 중입니다. 둘의 놀이는 거기서 끝나지도 이어지지도 않습니다.
- 실패: 아이는 팔을 크게 휘두른 채 웃고 있고, 개는 네 발이 다 땅에서 떨어져 있습니다. 둘이 똑같은 데를 올려다보고 있네요.

**늙은 사제** `moment_priest` — 통찰 DC 8 · 칸 88,83 · 구역 밖 · `data/maps/amber_fields.json:2550`

- 성공: 늙은 사제가 종을 칠 망치를 들어 올리고 있습니다. 그 순간은 아직도 오지 않았습니다.
- 실패: 늙은 사제가 팔을 치켜든 채 서 있는데, 한 손으로 버틸 만한 무게가 아닙니다. 눈은 서쪽에 가 있습니다.

**병사** `moment_soldier` — 통찰 DC 8 · 칸 100,67 · 구역 밖 · `data/maps/amber_fields.json:2562`

- 성공: 이 병사는 동쪽, 그러니까 경계 쪽으로 뛰다가 멈췄습니다. 뒤에서 쫓아오는 것은 없고, 얼굴은 웃고 있습니다.
- 실패: 병사 하나가 뛰던 모습 그대로 멈춰 있습니다. 달아나던 길인지 달려가던 길인지, 발만 봐서는 알 수가 없습니다.

**유리 흙** `fallen_sunshard` — 감지 DC 14 · 칸 111,47 · 떨어진 해 구덩이 · `data/maps/amber_fields.json:2582`

- 성공: 유리처럼 녹은 흙 속에서 손바닥만 한 조각 하나가 아직 숨 쉬듯 깜빡이고 있습니다. 당신이 집어 들자 손등의 반원이 그것을 알아봅니다. — 켜지는 태그 [`has_dawn_shard`](../10_World_State_and_Flags/flags_ghij.md#has_dawn_shard) · 얻는 것 [새벽 조각](../07_Item_and_Equipment_Database/item_misc.md#dawn_shard)
- 실패: 여기 흙은 유리처럼 녹아 있습니다. 방금 어디선가 빛이 깜빡인 것 같은데, 다시 보면 그저 번들거리는 흙입니다.

**우물가 게시판** `stillvale_rules` — 조사 DC 1 · 칸 86,113 · 고요골 · `data/maps/amber_fields.json:2604`

- 성공: 우물가 게시판에 마을 규칙이 또박또박 적혀 있습니다. 「고요골 규칙: 1. 서두르지 말 것. 2. 이름을 부르지 말 것. 3. 내일 일은 내일도 오지 않는다.」
- 실패: 「고요골 규칙」까지는 또렷한데, 그 밑은 손때에 번들거려 읽히지 않습니다.

**협곡 위 바위** `canyon_rocks` — 조사 DC 12 · 칸 38,16 · (이름 없는 구역 `ashcloak_hunt`) · `data/maps/amber_fields.json:2619`

- 성공: 협곡 서쪽 벽에 위로 오를 만한 틈이 하나 있습니다. 저 위에서는 길 전체가 내려다보이겠군요. 활을 쏜다면 저 자리를 먼저 잡는 쪽이 이길 겁니다.
- 실패: 협곡 벽이 가파르게 솟아 있어 위쪽은 보이지 않습니다. 당신은 목이 뻐근해질 때까지 올려다보다가 그만둡니다.

**절벽 위 괸 바위** `canyon_boulders_look` — 감지 DC 12 · 칸 41,30 · (이름 없는 구역 `ashcloak_hunt`) · `data/maps/amber_fields.json:2636`

- 성공: 양쪽 절벽 끝에 바위가 쐐기 하나로 걸려 있습니다. 아래 협곡 길은 좁아서 피할 데가 없습니다. 위에서 쐐기를 치면 길이 한 번은 깨끗이 쓸리겠네요.
- 실패: 절벽 끝에 바위들이 아슬아슬하게 얹혀 있습니다. 굴러온 돌이 저런 자리에 저절로 멈춰 서는 일은 드뭅니다.

**기름 홈통** `oil_chute_look` — 조사 DC 10 · 칸 85,24 · 재망토 야영지 · `data/maps/amber_fields.json:2656`

- 성공: 나무 홈통이 비탈 아래로 이어지고, 위쪽 통에는 기름이 가득 들어 있습니다. 레버를 당기면 언덕길이 온통 미끄러워질 겁니다. 거기 불까지 붙이면 더 볼만하겠지요.
- 실패: 비탈을 따라 나무 홈통이 내려갑니다. 물길인가 싶은데, 물길치고는 냄새가 미끈합니다.

**멈춘 물레바퀴** `mill_wheel` — 비전학 DC 10 · 칸 26,108 · 버려진 물방앗간 · `data/maps/amber_fields.json:2671`

- 성공: 바퀴 날개 사이에 물이 맺힌 채 떨어지지 않습니다. 당신이 물방울 하나를 손끝으로 밀어 보아도 움직이지 않습니다. 멈춘 것은 시간이 아니라 물입니다.
- 실패: 바퀴 축은 멀쩡합니다. 그런데 당신이 온몸으로 밀어도 바퀴는 돌지 않고, 어디에 걸렸는지도 보이지 않습니다.

**갈라진 가장자리** `crater_lip_look` — 생존 DC 13 · 칸 98,29 · 떨어진 해 구덩이 · `data/maps/amber_fields.json:2691`

- 성공: 가장자리 흙은 밑이 텅 비어 있습니다. 한 사람은 버티겠지만 둘이 올라서면 무너질 겁니다. 적을 이리로 꾀어낼 수만 있다면 쓸모가 있겠군요.
- 실패: 가장자리에서 잔돌이 자꾸 굴러떨어집니다. 바닥에 닿는 소리가 생각보다 늦게 들립니다.

**삐걱이는 마루** `stillvale_floor_look` — 감지 DC 12 · 칸 91,120 · 고요골 집 · `data/maps/amber_fields.json:2706`

- 성공: 당신이 발로 두드려 보니 마루 밑이 비어 있습니다. 아래에 저장고가 있는 모양인데, 잘못 디디면 그대로 꺼질 것 같습니다.
- 실패: 한 걸음 디딜 때마다 마루가 삐걱거리며 웁니다. 그저 낡아서일까요, 아니면 다른 까닭이 있는 걸까요?

**차려진 식탁** `stillvale_table` — 통찰 DC 8 · 칸 76,106 · 고요골 집 · `data/maps/amber_fields.json:2721`

- 성공: 상 위의 국은 아직 따뜻합니다. 숟가락 하나가 입으로 가다 멈춘 자리에 그대로 떠 있는데, 정작 먹던 사람이 없습니다.
- 실패: 상이 말끔히 차려져 있어서 누가 방금 일어난 자리 같습니다. 그런데 의자가 뒤로 밀린 흔적이 없네요.

**수도원 기록부** `chapter_register` — 조사 DC 13 · 칸 16,42 · 출장 수도원 예배당 · `data/maps/amber_fields.json:2738`

- 성공: 수도원 기록부에 「헌납 인계 — 바르탄 70.」이라는 줄이 있습니다. 그 밑에는 다른 사람이 「인계받은 사람들은 어디로 갔는가?」라고 적어 두었습니다. 대답은 어디에도 없습니다. — 켜지는 태그 [`chapter_register_read`](../10_World_State_and_Flags/flags_abc.md#chapter_register_read)
- 실패: 기도 시간과 초 값만 몇 해 치가 이어지고, 한 쪽은 눌어붙어 떨어지지 않습니다. 어딘가에 맞춰 볼 다른 장부가 있을 겁니다.

**공중의 편지** `frozen_letter` — 감지 DC 8 · 칸 49,77 · 구역 밖 · `data/maps/amber_fields.json:2759`

- 성공: 우편배달부의 손에서 떨어지던 편지가 무릎 높이에 떠 있습니다. 당신이 몸을 숙여 읽어 보니, 겉봉에 「고요골 로웨나에게 — 아버지가.」라고 적혀 있습니다. — 켜지는 태그 [`rowena_letter_seen`](../10_World_State_and_Flags/flags_opqr.md#rowena_letter_seen)
- 실패: 떨어지다 만 편지 한 통이 겉봉을 땅으로 향한 채 떠 있습니다. 당신이 돌려 보려 해도 돌아가지 않습니다. 배달부는 고요골 쪽으로 가던 길이었습니다.

**굳은 여인** `feran_wife` — 통찰 DC 8 · 칸 130,63 · (이름 없는 구역 `feran`) · `data/maps/amber_fields.json:2780`

- 성공: 여인의 맨손가락에 반지 자국만 희게 남아 있습니다. 온몸이 굳었는데 그 손만 따뜻합니다. 누군가 아주 오랫동안 이 손을 감싸 쥐고 있었던 게 분명합니다.
- 실패: 여인의 얼굴은 편안해 보입니다. 한쪽 손만 앞으로 나와 있습니다. 비어 있는데, 손가락은 무언가를 쥔 듯 굽었습니다.

**휘어진 가로등** `bent_lamp` — 통찰 DC 8 · 칸 111,72 · 꺼진 등불 길 · `data/maps/amber_fields.json:2800`

- 성공: 가로등 기둥에 점등인이 하루에 하나씩 새긴 줄이 빼곡합니다. 마지막 줄은 반만 그어져 있습니다. 해가 지지 않았으니, 그날은 불을 켤 필요가 없었습니다.
- 실패: 휘어진 가로등 기둥의 눈높이에 칼자국이 촘촘히 나 있습니다. 누가 장난으로 낸 것치고는 간격이 너무 고릅니다.

**꽃수레** `festival_cart` — 통찰 DC 8 · 칸 133,78 · 멈춘 축제 행렬 · `data/maps/amber_fields.json:2820`

- 성공: 수레에 해넘이제 때 뿌릴 꽃이 가득한데, 15년째 한 송이도 시들지 않았습니다. 수레꾼은 해가 지면 던지려고 꽃 한 줌을 쥐고 기다리는 중입니다.
- 실패: 꽃을 가득 실은 수레인데 수레꾼은 팔 생각도 내릴 생각도 없어 보입니다. 주먹 하나를 꼭 쥔 채 서쪽만 보고 있습니다.

**강의 배** `river_ceiling` — 자연 DC 10 · 칸 236,20 · 굳은 강 밑 · `data/maps/amber_fields.json:2840`

- 성공: 당신의 머리 위로 강이 지나가고, 물고기 한 마리의 그림자가 지느러미를 편 채 걸려 있습니다. 손을 뻗어 만져 보아도 손끝이 젖지 않습니다. 저 물은 떨어질 순간을 아직 만나지 못한 겁니다.
- 실패: 강이 머리 위로 지나가는데 물소리가 나지 않습니다. 저만한 물이 한 방울도 쏟아지지 않으니, 당신의 어깨가 자꾸 움츠러듭니다.

**강바닥의 잠자리** `river_bed_note` — 조사 DC 10 · 칸 211,10 · 굳은 강 밑 · `data/maps/amber_fields.json:2860`

- 성공: 방앗간 일꾼이 지내던 잠자리입니다. 벽에 금이 열일곱 줄 있고, 고요골 저장고까지 파 들어간 길도 이 사람 솜씨입니다. 마지막 줄 옆에는 「거기 사람들은 배고프단 말을 안 한다. 이상하다.」라고 적혀 있습니다.
- 실패: 짚자리와 빈 그릇이 있습니다. 벽에 뭔가 새겨 두었는데 물이끼가 다 덮어 버렸습니다.

**언덕 위의 배** `camp_boats` — 역사 DC 10 · 칸 80,9 · 재망토 야영지 · `data/maps/amber_fields.json:2875`

- 성공: 강배가 다섯 척 있습니다. 물이 멈춘 날 강에 박혀 버린 것을 재망토가 이 언덕까지 끌어 올렸습니다. 뱃전에는 '내일', '모레', '다음 봄'이라는 옛 이름이 남아 있네요.
- 실패: 물도 없는 언덕에 강배들이 올라와 있습니다. 밑창은 긁힌 자국투성이이고, 뱃전의 글씨는 칠이 벗겨져 읽을 수가 없습니다.

**멈춘 파도** `wave_look` — 자연 DC 12 · 칸 58,53 · 집을 의자로 쓰는 둘 · `data/maps/amber_fields.json:2895`

- 성공: 밀밭은 바람에 눕던 모습 그대로 굳어 버렸습니다. 당신이 이삭 하나를 꺾자 유리처럼 부러집니다. 부러진 자리에서 십오 년 전 여름 냄새가 납니다.
- 실패: 바람도 없는데 밀밭이 한쪽으로 누워 있습니다. 당신의 옷자락이 스치자 어디선가 유리 긁는 소리가 납니다.

**작은 발자국** `small_prints` — 생존 DC 10 · 칸 15,28 · 구역 밖 · `data/maps/amber_fields.json:2915`

- 성공: 고블린 발자국인데, 들어간 자국은 없고 나온 자국뿐입니다. 열다섯 해 전 것이 굳은 흙에 그대로 남았습니다. 그중 하나는 가다가 자꾸 돌아서서 북서쪽을 보았군요. — 켜지는 태그 [`gw_prints`](../10_World_State_and_Flags/flags_ghij.md#gw_prints)
- 실패: 작은 맨발 자국이 북서쪽 숲에서 나와 있습니다. 아이들 발인가 했는데 발톱이 깁니다. 흙이 굳어 버려 언제 찍힌 것인지는 가늠이 안 됩니다.

**북쪽의 불빛** `far_fall` — 감지 DC 9 · 칸 106,20 · 구역 밖 · `data/maps/amber_fields.json:2936`

- 성공: 북쪽 하늘에서 불빛 하나가 떨어집니다. 그런데 잠시 뒤, 똑같은 불빛이 똑같은 자리에서 또 떨어집니다. — 켜지는 태그 [`sw_fall_seen`](../10_World_State_and_Flags/flags_stuv.md#sw_fall_seen)
- 실패: 북쪽 하늘에서 뭔가 번쩍했는데, 당신이 고개를 돌렸을 때는 벌써 사라지고 없습니다. 한 박자 늦게 그쪽에서 소리가 옵니다.

**모래가 묻은 이정표** `lent_market_sign` — 조사 DC 9 · 칸 54,110 · 구역 밖 · `data/maps/amber_fields.json:2957`

- 성공: 이정표에 「하루 팝니다. 남쪽으로 반나절.」이라고 적혀 있습니다. 밑동에 흘린 호박빛 모래에 발을 대자, 저리던 다리가 가벼워집니다. 고요골에서 온 수레바퀴 자국이 남쪽으로 이어지는데, 갈 때 난 자국이 더 깊습니다. — 켜지는 태그 [`lm_heard_road`](../10_World_State_and_Flags/flags_klmn.md#lm_heard_road)
- 실패: 「하루 팝니다」까지는 읽히는데, 아랫줄은 모래가 엉겨 뭉개졌습니다. 멀쩡한 것은 남쪽을 가리키는 화살표뿐입니다.

**경계가 서 있던 자리** `border_gone` — 감지 DC 8 · 칸 5,67 · 저녁 안으로 · 조건 `bell_5` · `data/maps/amber_fields.json:2978`

- 성공: 빛의 벽은 사라지고 땅에 불에 그은 듯한 금만 남았습니다. 금 너머 바르탄의 들도 이제 이쪽과 같은 빛깔입니다. 멀리 언덕 위에 [gold]노란 등불[/gold] 하나가 보이는데, 이 풍경에서 흔들리는 것은 그것뿐입니다.
- 실패: 벽이 섰던 자리가 휑합니다. 이제 한 걸음이면 저쪽입니다. 멀리서 뭔가 움직인 것 같은데, 다시 보면 보이지 않습니다.

**녹지 않은 눈** `frozen_track` — 생존 DC 12 · 칸 135,24 · 구역 밖 · `data/maps/amber_fields.json:2999`

- 성공: 여기부터 북쪽으로만 눈이 쌓여 있습니다. 숯 부스러기가 떨어진 썰매 자국이 [b]북쪽으로[/b] 나 있고, 그 옆을 네 발가락짜리 작은 발자국들이 나란히 갔습니다. 노래라도 불렀는지 발걸음이 모두 맞습니다. — 켜지는 태그 [`ff_track_seen`](../10_World_State_and_Flags/flags_def.md#ff_track_seen)
- 실패: 여기부터 북쪽으로만 눈이 쌓여 있습니다. 선을 그은 것처럼 뚜렷합니다. 눈송이 몇 개는 떨어지다 말고 떠 있습니다.

**파인 길** `drag_road` — 생존 DC 12 · 칸 81,127 · 고요골 · `data/maps/amber_fields.json:3020`

- 성공: 무거운 돌을 끌고 간 자국이 남쪽으로 나 있습니다. 발자국은 네모나고, 보폭이 한 치도 다르지 않습니다. 같은 길을 수천 번 오간 자국입니다. 고요골의 묘지에서 빈자리가 난 것도 이 길가입니다. — 켜지는 태그 [`gs_track_seen`](../10_World_State_and_Flags/flags_ghij.md#gs_track_seen)
- 실패: 무거운 돌을 끌고 간 자국이 남쪽으로 나 있습니다. 그 끝에, 하늘 쪽으로 올라가다 만 무언가가 보입니다.

**틈 가장자리** `rift_edge` — 자연 DC 12 · 칸 85,73 · 해가 쪼갠 틈 · `data/maps/amber_fields.json:3041`

- 성공: 갈라진 벽에 밀 뿌리가 아직 매달려 있습니다. 돌을 떨어뜨리니 열을 셀 때까지 소리가 나지 않다가, 돌이 다시 손 높이로 천천히 떠오릅니다.
- 실패: 돌을 떨어뜨려 봅니다. 바닥에 닿는 소리가 들리지 않습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `af_medusa_chest` | 상자·담긴 물건(잠김) | 거울을 깨는 집 | 22,97 | 잠김 DC 15<br>안에 든 것: [바실리스크 기름](../07_Item_and_Equipment_Database/item_potion.md#basilisk_oil) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×160, [주문 두루마리: 상급 투명](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_invisibility) ×1<br>내구 12 · AC 15 | `1985` |
| `af_minotaurs_crate` | 상자·담긴 물건 | 돌담 미로 | 52,59 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×98, [핼버드](../07_Item_and_Equipment_Database/basic_weapons_armor.md#halberd) ×1, [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) ×1<br>내구 8 · AC 15 | `1986` |
| `af_circus_chest` | 상자·담긴 물건(잠김) | 엎어진 곡마단 | 37,73 | 잠김 DC 10<br>안에 든 것: [경계의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_vigilance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×105, [손수 구운 쿠키](../07_Item_and_Equipment_Database/item_food.md#homemade_cookies) ×3, [주문 두루마리: 동물과 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_animals) ×1<br>내구 12 · AC 15 | `1987` |
| `af_mammoth_crate` | 상자·담긴 물건 | 북쪽에서 온 짐승 | 52,45 | 안에 든 것: [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×85, [핼버드](../07_Item_and_Equipment_Database/basic_weapons_armor.md#halberd) ×1<br>내구 8 · AC 15 | `1988` |
| `af_giants_crate` | 상자·담긴 물건 | 집을 의자로 쓰는 둘 | 66,48 | 안에 든 것: [언덕 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_hill_giant_strength) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×130, [대곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatclub) ×1, [통닭](../07_Item_and_Equipment_Database/item_food.md#whole_chicken) ×3<br>내구 8 · AC 15 | `1989` |
| `af_ring_crate` | 상자·담긴 물건 | 춤추는 고리 | 87,56 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×72, [오래 묵힌 와인](../07_Item_and_Equipment_Database/item_food.md#old_reserve_wine) ×1, [멋진 도약 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_glorious_vaulting) ×1, [주문 두루마리: 요정불](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_faerie_fire) ×1<br>내구 8 · AC 15 | `1990` |
| `af_basilisks_crate` | 상자·담긴 물건 | 돌 짐승 우리 | 113,126 | 안에 든 것: [바실리스크 기름](../07_Item_and_Equipment_Database/item_potion.md#basilisk_oil) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [모닝스타](../07_Item_and_Equipment_Database/basic_weapons_armor.md#morningstar) ×1<br>내구 8 · AC 15 | `1991` |
| `af_ember_crate` | 상자·담긴 물건 | 타는 두렁 | 100,95 | 안에 든 것: [원소 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_elemental_slaying) ×2, [산 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_acid_resistance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70<br>내구 8 · AC 15 | `1992` |
| `field_lamp_a` | 장치 | (이름 없는 구역 `field_wraiths_b`) | 129,103 | 작동 → 빛 field_lamp_a<br>작동 → volley field_volley_a<br>내구 20 · AC 19 | `1994` |
| `field_lamp_b` | 장치 | (이름 없는 구역 `field_wraiths_b`) | 131,115 | 작동 → 빛 field_lamp_b<br>작동 → volley field_volley_b<br>내구 20 · AC 19 | `2011` |
| `field_lamp_c` | 장치 | (이름 없는 구역 `field_wraiths_b`) | 125,115 | 작동 → 빛 field_lamp_c<br>작동 → volley field_flame<br>내구 20 · AC 19 | `2028` |
| `sun_shard_0` | 터지는 물체 | 떨어진 해 구덩이 | 104,44 | 부서지면 반경 2칸 3d6 radiant(DC 13)<br>내구 6 · AC 12 | `2051` |
| `sun_shard_1` | 터지는 물체 | 떨어진 해 구덩이 | 110,52 | 부서지면 반경 2칸 3d6 radiant(DC 13)<br>내구 6 · AC 12 | `2060` |
| `sun_shard_2` | 터지는 물체 | 떨어진 해 구덩이 | 118,44 | 부서지면 반경 2칸 3d6 radiant(DC 13)<br>내구 6 · AC 12 | `2069` |
| `sun_shard_3` | 터지는 물체 | 떨어진 해 구덩이 | 114,38 | 부서지면 반경 2칸 3d6 radiant(DC 13)<br>내구 6 · AC 12 | `2078` |
| `mill_door` | 문 | 물방앗간 | 32,112 | 내구 18 · AC 15 | `2080` |
| `ashcloak_oil_a` | 쏟아지는 통 | 재망토 야영지 | 92,20 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `2081` |
| `ashcloak_oil_b` | 쏟아지는 통 | 재망토 야영지 | 70,14 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `2082` |
| `ashcloak_chest` | 상자·담긴 물건(잠김) | 재망토 야영지 | 80,6 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×150, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2<br>정해진 전리품: [긴 행군의 정강이받이](../07_Item_and_Equipment_Database/magic_accessories.md#greaves_of_the_long_march)<br>내구 12 · AC 15 | `2085` |
| `house_offering_box` | 상자·담긴 물건(잠김) | 출장 수도원 예배당 | 20,40 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [수면 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_sleep) ×2<br>주인: `house`(훔치면 범죄)<br>내구 8 · AC 15 | `2097` |
| `stillvale_larder` | 상자·담긴 물건 | 고요골 집 | 93,120 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×3<br>주인: `house`(훔치면 범죄)<br>내구 8 · AC 15 | `2108` |
| `debt_cart_box` | 상자·담긴 물건(잠김) | (이름 없는 구역 `debt_ambush`) | 47,92 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120<br>내구 12 · AC 15 | `2111` |
| `canyon_boulder_w` | 굴릴 수 있는 바위 | (이름 없는 구역 `ashcloak_hunt`) | 37,20 | 굴리면 6d6 bludgeoning(내성 민첩 DC 15, 최대 14칸)<br>내구 60 · AC 17 | `2122` |
| `canyon_wedge_w` | 부수면 일이 생기는 물체 | (이름 없는 구역 `ashcloak_hunt`) | 36,20 | 부수면 → 굴러가는 바위 canyon_boulder_w<br>내구 6 · AC 12 | `2131` |
| `canyon_boulder_e` | 굴릴 수 있는 바위 | (이름 없는 구역 `ashcloak_hunt`) | 44,12 | 굴리면 6d6 bludgeoning(내성 민첩 DC 15, 최대 14칸)<br>내구 60 · AC 17 | `2133` |
| `canyon_wedge_e` | 부수면 일이 생기는 물체 | (이름 없는 구역 `ashcloak_hunt`) | 45,12 | 부수면 → 굴러가는 바위 canyon_boulder_e<br>내구 6 · AC 12 | `2142` |
| `ashcloak_keg_a` | 터지는 물체 | 재망토 야영지 | 75,20 | 부서지면 반경 2칸 4d6 fire(DC 15) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `2144` |
| `ashcloak_keg_b` | 터지는 물체 | 재망토 야영지 | 93,14 | 부서지면 반경 2칸 4d6 fire(DC 15) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `2155` |
| `oil_chute` | 장치 | 재망토 야영지 | 84,23 | 작동 → 표면 oil<br>내구 10 · AC 15 | `2166` |
| `ashcloak_armory` | 상자·담긴 물건 | 재망토 야영지 | 76,8 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×4, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>주인: `ashcloak`(훔치면 범죄)<br>내구 12 · AC 15 | `2175` |
| `mill_sluice` | 장치 | 버려진 물방앗간 | 37,106 | 작동 → 표면 water<br>내구 10 · AC 15 | `2187` |
| `mill_hoist` | 떨어뜨릴 수 있는 물체 | 버려진 물방앗간 | 33,114 | 부서지면 반경 1칸 3d8 bludgeoning(DC 15) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `2196` |
| `mill_water` | 쏟아지는 통 | 버려진 물방앗간 | 39,110 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `2206` |
| `stillvale_cellar_box` | 상자·담긴 물건(잠김) | 고요골 집 | 93,120 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>주인: `stillvale`(훔치면 범죄)<br>내구 12 · AC 15 | `2208` |
| `stillvale_rain_0` | 쏟아지는 통 | 고요골 집 | 68,107 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `2220` |
| `stillvale_rain_1` | 쏟아지는 통 | 고요골 | 85,107 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `2221` |
| `stillvale_rain_2` | 쏟아지는 통 | 고요골 | 72,121 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `2222` |
| `chapter_oil` | 쏟아지는 통 | 출장 수도원 예배당 | 22,40 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `2223` |
| `dead_lamp_0` | 장치 | 꺼진 등불 길 | 106,70 | 판정 손재주 DC 12<br>작동 → 빛 dead_lamp_0<br>작동 → vanish long_shadow<br>내구 20 · AC 19 | `2225` |
| `dead_lamp_1` | 장치 | 꺼진 등불 길 | 116,73 | 판정 손재주 DC 12<br>작동 → 빛 dead_lamp_1<br>작동 → vanish long_shadow<br>내구 20 · AC 19 | `2243` |
| `dead_lamp_2` | 장치 | 꺼진 등불 길 | 108,77 | 판정 손재주 DC 12<br>작동 → 빛 dead_lamp_2<br>작동 → vanish long_shadow<br>내구 20 · AC 19 | `2261` |
| `dead_lamp_3` | 장치 | 꺼진 등불 길 | 113,79 | 판정 손재주 DC 12<br>작동 → 빛 dead_lamp_3<br>작동 → vanish long_shadow<br>내구 20 · AC 19 | `2279` |
| `dead_lamp_4` | 장치 | 꺼진 등불 길 | 118,80 | 판정 손재주 DC 12<br>작동 → 빛 dead_lamp_4<br>작동 → vanish long_shadow<br>내구 20 · AC 19 | `2297` |
| `royal_lamp_0` | 장치 | 멈춘 축제 행렬 | 129,74 | 판정 손재주 DC 12<br>작동 → 빛 royal_lamp_0<br>내구 20 · AC 19 | `2315` |
| `royal_lamp_1` | 장치 | 멈춘 축제 행렬 | 139,75 | 판정 손재주 DC 12<br>작동 → 빛 royal_lamp_1<br>내구 20 · AC 19 | `2333` |
| `royal_lamp_2` | 장치 | 멈춘 축제 행렬 | 140,82 | 판정 손재주 DC 12<br>작동 → 빛 royal_lamp_2<br>내구 20 · AC 19 | `2351` |
| `river_chest` | 상자·담긴 물건(잠김) | 굳은 강 밑 | 232,23 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×85, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>정해진 전리품: [떠돌이 악사의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_wandering_minstrel)<br>내구 12 · AC 15 | `2370` |
| `river_crate` | 상자·담긴 물건 | 굳은 강 밑 | 218,10 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×1<br>내구 8 · AC 15 | `2380` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 마른 강둑 구멍으로 | 강둑으로 올라가기 | 굴 입구 | 버려진 물방앗간 21,104 | 굳은 강 밑 210,8 | 항상 |
| 고요골 저장고로 | 자루 뒤 구멍으로 | 계단 | 굳은 강 밑 250,28 | 저장고 270,72 | 항상 |
| 녹아내린 틈으로 | 해 구덩이로 올라가기 | 굴 입구 | 떨어진 해 구덩이 124,47 | 굳은 강 밑 248,7 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 고요골 집 78,102 | 고요골 집 2층 274,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 물방앗간 35,103 | 물방앗간 2층 276,24 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 고요골 집 95,105 | 붉은 기와집 2층 277,48 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 저장고 275,73 | 고요골 집 82,124 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 출장 수도원 예배당 24,38 | 종탑 다락 280,89 | 항상 |

## 숨은 것과 함정

- 함정 `crater_ember` 칸 112,48 — 발견 DC 14, 해체 DC 15, 내성 민첩 DC 14, 4d6 fire
- 함정 `field_noon_plate` 칸 135,110 — 발견 DC 14, 해체 DC 14, 내성 건강 DC 14, 4d6 radiant
- 판정으로만 드러나는 단서: 유리 흙(감지 DC 14) → `has_dawn_shard`
- 판정으로만 드러나는 단서: 수도원 기록부(조사 DC 13) → `chapter_register_read`
- 판정으로만 드러나는 단서: 공중의 편지(감지 DC 8) → `rowena_letter_seen`
- 판정으로만 드러나는 단서: 작은 발자국(생존 DC 10) → `gw_prints`
- 판정으로만 드러나는 단서: 북쪽의 불빛(감지 DC 9) → `sw_fall_seen`
- 판정으로만 드러나는 단서: 모래가 묻은 이정표(조사 DC 9) → `lm_heard_road`
- 판정으로만 드러나는 단서: 녹지 않은 눈(생존 DC 12) → `ff_track_seen`
- 판정으로만 드러나는 단서: 파인 길(생존 DC 12) → `gs_track_seen`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`dream3_seen`](../10_World_State_and_Flags/flags_def.md#dream3_seen) | 지도 표시 | 꽃잎이 떠 있는 곳 {"cell": [156.0, 95.0]} | `data/maps/amber_fields.json:1519` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `bell_3` | 맵 전체의 빛·색이 바뀜 |
| `bell_4` | 맵 전체의 빛·색이 바뀜 |
| `bell_5` | 맵 전체의 빛·색이 바뀜 |
| `dream3_seen` | 이야기 장면 `still_petals` 칸 [154, 95] — 호박 정원으로 드는 자리(2026-12-24) |
| `act1_refugees_saved` | 이야기 장면 `settled_in` 칸 [23, 106] |
| 꺼짐(`act1_refugees_saved`) | 이야기 장면 `family_fled` 칸 [23, 106] |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 나타남: 수금 수사 페넬; 나타남: 저녁의 집 수사 ×2; 나타남: 저녁의 집 경비 ×2 |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | 나타남: 오렐 수사; 나타남: 저녁의 집 수사 ×2 |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 나타남: 로완의 누이 리스; 나타남: 로완; 나타남: 간장독 할머니; 나타남: 할다; 나타남: 치유사 오세; 나타남: 과부 이다; 나타남: 보르스 데일; 나타남: 피난민 ×2; 나타남: 미오의 어머니; 나타남: 미오 |
| [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) | 나타남: 재망토 정찰병 ×2; 사라짐: 재망토 정찰병 ×2 |
| [`ashcloak_fled`](../10_World_State_and_Flags/flags_abc.md#ashcloak_fled) | 나타남: 재망토 정찰대 ×3 |
| [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) | 나타남: 재망토 복수조 ×11; 사라짐: 황혼 사냥개 ×3; 나타남: 황혼 사냥개 ×3 |
| [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) | 나타남: 재망토 정찰병 ×2; 사라짐: 재망토 정찰병 ×2 |
| [`bell_3`](../10_World_State_and_Flags/flags_abc.md#bell_3) | 나타남: 미오의 어머니; 나타남: 미오 |
| [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5) | 사라짐: 할다 |
| [`bruna_voice_answered`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_answered) | 나타남: 미오의 어머니; 나타남: 미오 |
| [`bruna_voice_refused`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_refused) | 나타남: 미오의 어머니; 나타남: 미오 |
| [`cr_done`](../10_World_State_and_Flags/flags_abc.md#cr_done) | 나타남: 간장독 할머니 |
| [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) | 사라짐: 치유사 유니 |
| [`dead_orel`](../10_World_State_and_Flags/flags_def.md#dead_orel) | 사라짐: 오렐 수사 |
| [`gd_out_jon`](../10_World_State_and_Flags/flags_ghij.md#gd_out_jon) | 나타남: 대장장이 욘 |
| [`gd_out_ruo`](../10_World_State_and_Flags/flags_ghij.md#gd_out_ruo) | 나타남: 루오 |
| [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) | 나타남: 황혼 물든 마법사 ×2; 나타남: 사제 시종; 나타남: 저녁의 집 수사 ×2; 사라짐: 재망토 복수조 ×6; 사라짐: 황혼 사냥개 ×6 |
| [`marok_forgave`](../10_World_State_and_Flags/flags_klmn.md#marok_forgave) | 사라짐: 재망토 복수조 ×6; 나타남: 황혼 사냥개 ×3 |
| [`met_rowena`](../10_World_State_and_Flags/flags_klmn.md#met_rowena) | 나타남: 이웃 마타 |
| [`nh_yuni_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_free) | 나타남: 치유사 유니 |
| [`per_in_camp`](../10_World_State_and_Flags/flags_opqr.md#per_in_camp) | 사라짐: 이웃 마타 |
| [`rr_ashcloak_done`](../10_World_State_and_Flags/flags_opqr.md#rr_ashcloak_done) | 사라짐: 황혼 물든 마법사 ×2; 사라짐: 사제 시종; 사라짐: 저녁의 집 수사 ×2; 사라짐: 황혼 사냥개 ×6 |
| [`rr_hounds_done`](../10_World_State_and_Flags/flags_opqr.md#rr_hounds_done) | 사라짐: 황혼 물든 마법사 ×2; 사라짐: 사제 시종; 사라짐: 저녁의 집 수사 ×2; 사라짐: 재망토 복수조 ×6 |
| [`rr_house_done`](../10_World_State_and_Flags/flags_opqr.md#rr_house_done) | 사라짐: 재망토 복수조 ×6; 사라짐: 황혼 사냥개 ×6 |
| [`seen_ashcloak_hunt`](../10_World_State_and_Flags/flags_stuv.md#seen_ashcloak_hunt) | 사라짐: 재망토 복수조 ×6; 나타남: 황혼 사냥개 ×3 |
| [`torvan_captain_spared`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_spared) | 나타남: 보르스 데일 |
| [`wl_gone`](../10_World_State_and_Flags/flags_wxyz.md#wl_gone) | 나타남: 로완 |
| [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved) | 나타남: 로완의 누이 리스; 나타남: 로완 |

- 무너지는 바닥 2곳: `crater_lip`, `stillvale_floor`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [af_mio](../04_Dialogue_Database/af_mio.md) | 의 미오의 어머니에게 말 걸기(칸 22,114) — `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`); 의 미오에게 말 걸기(칸 23,114) — `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) |
| 대화 | [ashcloak_hunt](../04_Dialogue_Database/ashcloak_hunt.md) | 의 재망토 정찰대에게 말 걸기(칸 39,18) — `ashcloak_fled`; 의 재망토 정찰대에게 말 걸기(칸 43,16) — `ashcloak_fled`; 의 재망토 정찰대에게 말 걸기(칸 41,12) — `ashcloak_fled`; 의 재망토 복수조에게 말 걸기(칸 38,20) — `ashcloak_slain`; 의 재망토 복수조에게 말 걸기(칸 42,19) — `ashcloak_slain`; 의 재망토 복수조에게 말 걸기(칸 40,14) — `ashcloak_slain`; 의 재망토 복수조에게 말 걸기(칸 42,10) — `ashcloak_slain`; 의 재망토 복수조에게 말 걸기(칸 37,12) — `ashcloak_slain`; 구역 진입:  구역 「ashcloak_hunt」(`ashcloak_hunt`) — (`ashcloak_fled` 또는 `ashcloak_slain`) |
| 대화 | [calledan_threshold](../04_Dialogue_Database/calledan_threshold.md) | 구역 진입:  구역 「calledan_gate」(`calledan_gate`) · 조건이 맞는 동안 되풀이 — 꺼짐(`act3_started`) |
| 대화 | [debt_collector](../04_Dialogue_Database/debt_collector.md) | 의 수금 수사 페넬에게 말 걸기(칸 48,90) — `act1_odric_blackmailed`; 구역 진입:  구역 「debt_ambush」(`debt_ambush`) · 필요한 인물 `fenel` — `act1_odric_blackmailed` |
| 대화 | [gd_jon](../04_Dialogue_Database/gd_jon.md) | 의 대장장이 욘에게 말 걸기(칸 149,130) — `gd_out_jon` |
| 대화 | [gd_ruo](../04_Dialogue_Database/gd_ruo.md) | 의 루오에게 말 걸기(칸 151,134) — `gd_out_ruo` |
| 대화 | [halda_mill](../04_Dialogue_Database/halda_mill.md) | 의 할다에게 말 걸기(칸 32,108) — `act1_refugees_saved` 그리고 꺼짐(`bell_5`) |
| 대화 | [lamplighter_bells](../04_Dialogue_Database/lamplighter_bells.md) | 구역 진입:  구역 「점등인의 언덕」(`hill`) |
| 대화 | [marok_camp](../04_Dialogue_Database/marok_camp.md) | 의 마로크 엘스에게 말 걸기(칸 82,13) |
| 대화 | [nh_yuni_mill](../04_Dialogue_Database/nh_yuni_mill.md) | 의 치유사 유니에게 말 걸기(칸 41,110) — `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| 대화 | [orel_house_shop](../04_Dialogue_Database/orel_house_shop.md) | 의 오렐 수사에게 말 걸기(칸 20,46) — `act1_refugees_given` 그리고 꺼짐(`dead_orel`) |
| 대화 | [orso_toll](../04_Dialogue_Database/orso_toll.md) | 의 페란에게 말 걸기(칸 129,63); 구역 진입:  구역 「feran」(`feran`) · 필요한 인물 `feran` — [동행: orso] |
| 대화 | [ose_healer](../04_Dialogue_Database/ose_healer.md) | 의 치유사 오세에게 말 걸기(칸 36,119) — `act1_refugees_saved` |
| 대화 | [per_arrives](../04_Dialogue_Database/per_arrives.md) | 의 이웃 마타에게 말 걸기(칸 33,122) — `met_rowena` 그리고 꺼짐(`per_in_camp`) |
| 대화 | [sq_denna](../04_Dialogue_Database/sq_denna.md) | 의 간장독 할머니에게 말 걸기(칸 27,112) — `act1_refugees_saved` 그리고 `cr_done` |
| 대화 | [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | 의 로완의 누이 리스에게 말 걸기(칸 30,111) — `act1_refugees_saved` 그리고 `wl_saved`; 의 로완에게 말 걸기(칸 29,111) — `act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`) |
| 대화 | [st_bors_mill](../04_Dialogue_Database/st_bors_mill.md) | 의 보르스 데일에게 말 걸기(칸 40,120) — `act1_refugees_saved` 그리고 `torvan_captain_spared` |
| 대화 | [st_camp_knight_0](../04_Dialogue_Database/st_camp_knight_0.md) | 의 재망토 기사에게 말 걸기(칸 74,12) |
| 대화 | [st_camp_knight_1](../04_Dialogue_Database/st_camp_knight_1.md) | 의 재망토 기사에게 말 걸기(칸 90,14) |
| 대화 | [st_camp_knight_2](../04_Dialogue_Database/st_camp_knight_2.md) | 의 재망토 기사에게 말 걸기(칸 78,24) |
| 대화 | [st_camp_knight_3](../04_Dialogue_Database/st_camp_knight_3.md) | 의 재망토 기사에게 말 걸기(칸 88,26) |
| 대화 | [st_crater_ally](../04_Dialogue_Database/st_crater_ally.md) | 의 재망토 정찰병에게 말 걸기(칸 100,30) — (`ashcloak_truce` 또는 `ashcloak_allied`); 의 재망토 정찰병에게 말 걸기(칸 108,28) — (`ashcloak_truce` 또는 `ashcloak_allied`) |
| 대화 | [st_debt_guard](../04_Dialogue_Database/st_debt_guard.md) | 의 저녁의 집 경비에게 말 걸기(칸 46,87) — `act1_odric_blackmailed`; 의 저녁의 집 경비에게 말 걸기(칸 46,95) — `act1_odric_blackmailed` |
| 대화 | [st_debt_monk](../04_Dialogue_Database/st_debt_monk.md) | 의 저녁의 집 수사에게 말 걸기(칸 50,88) — `act1_odric_blackmailed`; 의 저녁의 집 수사에게 말 걸기(칸 50,93) — `act1_odric_blackmailed` |
| 대화 | [st_fields_monk_a](../04_Dialogue_Database/st_fields_monk_a.md) | 의 저녁의 집 수사에게 말 걸기(칸 16,40) — `act1_refugees_given` |
| 대화 | [st_fields_monk_b](../04_Dialogue_Database/st_fields_monk_b.md) | 의 저녁의 집 수사에게 말 걸기(칸 26,42) — `act1_refugees_given` |
| 대화 | [st_ida_mill](../04_Dialogue_Database/st_ida_mill.md) | 의 과부 이다에게 말 걸기(칸 16,116) — `act1_refugees_saved` |
| 대화 | [st_mill_refugee_0](../04_Dialogue_Database/st_mill_refugee_0.md) | 의 피난민에게 말 걸기(칸 38,114) — `act1_refugees_saved` |
| 대화 | [st_mill_refugee_1](../04_Dialogue_Database/st_mill_refugee_1.md) | 의 피난민에게 말 걸기(칸 12,110) — `act1_refugees_saved` |
| 대화 | [st_stillvale_0](../04_Dialogue_Database/st_stillvale_0.md) | 의 고요골 사람에게 말 걸기(칸 70,112) |
| 대화 | [st_stillvale_1](../04_Dialogue_Database/st_stillvale_1.md) | 의 고요골 사람에게 말 걸기(칸 78,114) |
| 대화 | [st_stillvale_2](../04_Dialogue_Database/st_stillvale_2.md) | 의 고요골 사람에게 말 걸기(칸 92,113) |
| 대화 | [st_stillvale_3](../04_Dialogue_Database/st_stillvale_3.md) | 의 고요골 사람에게 말 걸기(칸 86,120) |
| 대화 | [st_stillvale_4](../04_Dialogue_Database/st_stillvale_4.md) | 의 고요골 사람에게 말 걸기(칸 72,124) |
| 대화 | [st_stillvale_5](../04_Dialogue_Database/st_stillvale_5.md) | 의 고요골 사람에게 말 걸기(칸 96,124) |
| 대화 | [tis_rowena](../04_Dialogue_Database/tis_rowena.md) | 의 로웨나 마르로우에게 말 걸기(칸 83,112) |
| 컷신 | [fields_arrive](../06_Event_Database/cutscenes.md#fields_arrive) | {"arrive": true} |
| 컷신 | [fields_crater](../06_Event_Database/cutscenes.md#fields_crater) | {"zone": "crater"} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [입장료](../05_Quest_Database/cq_orso.md) | 퀘스트 단계 confessed, 퀘스트 단계 given (완료), 퀘스트 단계 lied, 퀘스트 단계 paid |
| [놓은 손](../05_Quest_Database/cq_sayra.md) | 퀘스트 단계 accepted, 퀘스트 단계 exiled |
| [마지막 인사](../05_Quest_Database/cq_tis.md) | 퀘스트 단계 exposed, 퀘스트 단계 let_go, 퀘스트 단계 tricked |
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | 퀘스트 단계 bors_dead |
| [재 망토](../05_Quest_Database/mq_ashcloak.md) | 퀘스트 단계 allied, 퀘스트 단계 asked, 퀘스트 단계 end_marok_dead (완료), 퀘스트 단계 forgave |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | 퀘스트 시작 |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 act3, 퀘스트 단계 anchors, 퀘스트 단계 bells, 퀘스트 단계 wick |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | 퀘스트 단계 end_left (완료), 퀘스트 단계 list, 퀘스트 단계 list_read, 퀘스트 단계 marok, 퀘스트 시작 |
| [일곱 번의 종](../05_Quest_Database/mq_seven_bells.md) | 퀘스트 단계 bells, 퀘스트 단계 end_gate (완료), 퀘스트 단계 gate, 퀘스트 단계 wick, 퀘스트 시작 |
| [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | 퀘스트 단계 crater, 퀘스트 단계 end_unused (완료), 퀘스트 단계 marok, 퀘스트 시작 |
| [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) | 퀘스트 단계 forged (완료), 퀘스트 단계 fought (완료), 퀘스트 단계 odric (완료), 퀘스트 단계 orso (완료) |
| [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) | 퀘스트 시작 |
| [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) | 퀘스트 시작 |
| [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) | 퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 seek, 퀘스트 시작 |
| [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) | 퀘스트 시작 |
| [우는 우물](../05_Quest_Database/sq_weeping_well.md) | 퀘스트 단계 done (완료) |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) | 물체·상자 `af_minotaurs_crate` |
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 시체 — 호박 망령 `crater_wraith_2`<br>품·시체 — 페란 `feran` |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 호박 망령 `crater_wraith_1`<br>품·시체 — 저녁의 집 수사 `debt_1` — 조건: `act1_odric_blackmailed`<br>증원 시체 — 늘어진 그림자(조우 `af_lamps`) |
| [거짓 광택의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_false_luster) | 이름 있는 전리품 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed` |
| [게살 말이](../07_Item_and_Equipment_Database/item_food.md#crab_rolls) | 시체 — 재망토 복수조 `rr_ashcloak_0` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [경계의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_vigilance) | 물체·상자 `af_circus_chest`(잠김 DC 10) |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 품·시체 — 저녁의 집 경비 2명(총 ×2)<br>증원 시체 — 영지 경비(조우 `af_debt`) 3명(총 ×3) |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 미오 `mio` — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 보르스 데일 `bors` — 조건: `act1_refugees_saved` 그리고 `torvan_captain_spared`<br>품·시체 — 간장독 할머니 `denna_mill` — 조건: `act1_refugees_saved` 그리고 `cr_done`<br>품·시체 — 페란 `feran`<br>품·시체 — 대장장이 욘 `gd_jon` — 조건: `gd_out_jon`<br>품·시체 — 루오 `gd_ruo` — 조건: `gd_out_ruo`<br>품·시체 — 할다 `halda` — 조건: `act1_refugees_saved` 그리고 꺼짐(`bell_5`)<br>품·시체 — 과부 이다 `ida` — 조건: `act1_refugees_saved`<br>품·시체 — 로완의 누이 리스 `lis_mill` — 조건: `act1_refugees_saved` 그리고 `wl_saved`<br>품·시체 — 피난민 2명(총 ×2)<br>품·시체 — 미오의 어머니 `mio_mother` — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)<br>품·시체 — 이웃 마타 `per_neighbor` — 조건: `met_rowena` 그리고 꺼짐(`per_in_camp`)<br>품·시체 — 로완 `rowan_mill` — 조건: `act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`)<br>품·시체 — 로웨나 마르로우 `rowena`<br>품·시체 — 고요골 사람 6명(총 ×6)<br>품·시체 — 치유사 유니 `yuni_mill` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| [곰팡이 핀 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#moulded_cheese_wedge) | 품·시체 — 저녁의 집 경비 `debt_2` — 조건: `act1_odric_blackmailed` |
| [교묘한 움직임의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_guileful_movement) | 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) |
| [구수한 맥주](../07_Item_and_Equipment_Database/item_food.md#malty_beer) | 품·시체 — 루오 `gd_ruo` — 조건: `gd_out_ruo` |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 깜빡개 `af_ring_6`<br>시체 — 호박 망령 3명(총 ×3)<br>시체 — 새참을 알리던 이 `field_wraith_a_2`<br>시체 — 늘어진 그림자 `lamp_shade_3`<br>증원 시체 — 호박 망령(조우 `af_crater`)<br>증원 시체 — 영지 경비(조우 `af_debt`)<br>증원 시체 — 사제 시종(조우 `af_debt`) |
| [궁정 스위트 와인](../07_Item_and_Equipment_Database/item_food.md#sweet_court_wine) | 품·시체 — 고요골 사람 `stillvale_2` |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 늘어진 그림자 `lamp_shade_1` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `af_medusa_chest`(잠김 DC 15) ×160<br>물체·상자 `af_minotaurs_crate` ×98<br>물체·상자 `af_circus_chest`(잠김 DC 10) ×105<br>물체·상자 `af_mammoth_crate` ×85<br>물체·상자 `af_giants_crate` ×130<br>물체·상자 `af_ring_crate` ×72<br>물체·상자 `af_basilisks_crate` ×90<br>물체·상자 `af_ember_crate` ×70<br>물체·상자 `ashcloak_chest`(잠김 DC 20) ×150<br>물체·상자 `house_offering_box`(잠김 DC 15) ×90<br>물체·상자 `debt_cart_box`(잠김 DC 15) ×120<br>물체·상자 `stillvale_cellar_box`(잠김 DC 10) ×40<br>물체·상자 `river_chest`(잠김 DC 15) ×85<br>물체·상자 `river_crate` ×14<br>시체 — 오우거 `af_giants_1` ×15<br>품·시체 — 재망토 기사 4명(총 ×82)<br>품·시체 — 보르스 데일 `bors` ×3 — 조건: `act1_refugees_saved` 그리고 `torvan_captain_spared`<br>품·시체 — 재망토 정찰병 2명(총 ×43)<br>시체 — 재망토 정찰병 2명(총 ×22)<br>품·시체 — 저녁의 집 수사 4명(총 ×45)<br>품·시체 — 저녁의 집 경비 2명(총 ×26)<br>품·시체 — 간장독 할머니 `denna_mill` ×3 — 조건: `act1_refugees_saved` 그리고 `cr_done`<br>품·시체 — 수금 수사 페넬 `fenel` ×17 — 조건: `act1_odric_blackmailed`<br>품·시체 — 페란 `feran` ×3<br>품·시체 — 대장장이 욘 `gd_jon` ×12 — 조건: `gd_out_jon`<br>품·시체 — 루오 `gd_ruo` ×6 — 조건: `gd_out_ruo`<br>품·시체 — 할다 `halda` ×16 — 조건: `act1_refugees_saved` 그리고 꺼짐(`bell_5`)<br>품·시체 — 재망토 복수조 5명(총 ×87)<br>품·시체 — 재망토 정찰대 3명(총 ×38)<br>품·시체 — 과부 이다 `ida` ×4 — 조건: `act1_refugees_saved`<br>품·시체 — 로완의 누이 리스 `lis_mill` ×3 — 조건: `act1_refugees_saved` 그리고 `wl_saved`<br>시체 — 마로크 엘스 `marok` ×6<br>품·시체 — 피난민 2명(총 ×4)<br>시체 — 미오 `mio` ×3 — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)<br>품·시체 — 미오의 어머니 `mio_mother` ×3 — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)<br>품·시체 — 오렐 수사 `orel` ×31 — 조건: `act1_refugees_given` 그리고 꺼짐(`dead_orel`)<br>품·시체 — 치유사 오세 `ose` ×2 — 조건: `act1_refugees_saved`<br>품·시체 — 이웃 마타 `per_neighbor` ×4 — 조건: `met_rowena` 그리고 꺼짐(`per_in_camp`)<br>품·시체 — 로완 `rowan_mill` ×3 — 조건: `act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`)<br>품·시체 — 로웨나 마르로우 `rowena` ×5<br>시체 — 재망토 복수조 6명(총 ×103)<br>시체 — 황혼 물든 마법사 `rr_house_0` ×8 — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>시체 — 사제 시종 `rr_house_2` ×12 — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>시체 — 저녁의 집 수사 2명(총 ×17)<br>품·시체 — 고요골 사람 6명(총 ×49)<br>품·시체 — 치유사 유니 `yuni_mill` ×10 — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`)<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) ×21<br>증원 시체 — 영지 경비(조우 `af_debt`) 3명(총 ×30)<br>증원 시체 — 사제 시종(조우 `af_debt`) ×12<br>증원 시체 — 황혼 물든 마법사(조우 `af_royal_road`) ×20<br>증원 시체 — 사제 시종(조우 `af_royal_road`) ×12 |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 시체 — 사제 시종 `rr_house_2` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>시체 — 저녁의 집 수사 2명(총 ×2)<br>증원 시체 — 사제 시종(조우 `af_royal_road`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `river_crate`<br>시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [기사의 인장 반지](../07_Item_and_Equipment_Database/item_material.md#knight_signet) | 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>시체 — 재망토 복수조 `rr_ashcloak_2` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) |
| [긴 행군의 정강이받이](../07_Item_and_Equipment_Database/magic_accessories.md#greaves_of_the_long_march) | 정해진 상자 `ashcloak_chest` |
| [깃털 낙하 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_feather_fall) | 시체 — 재망토 복수조 `rr_ashcloak_0` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [깨끗한 붕대](../07_Item_and_Equipment_Database/item_misc.md#bandage) | 품·시체 — 재망토 기사 `ashcloak_camp_1`<br>시체 — 호박 망령 `crater_wraith_3`<br>품·시체 — 재망토 복수조 `hunt_avenger_2` — 조건: `ashcloak_slain`<br>시체 — 늘어진 그림자 `lamp_shade_3`<br>품·시체 — 로완의 누이 리스 `lis_mill` — 조건: `act1_refugees_saved` 그리고 `wl_saved` |
| [꺼지지 않는 불씨](../07_Item_and_Equipment_Database/item_material.md#ember_core) | 시체 — 불 정령 `af_ember_0` |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `stillvale_larder` ×2 |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 품·시체 — 과부 이다 `ida` — 조건: `act1_refugees_saved`<br>시체 — 등불 끄던 이 `lamp_shade_2`<br>시체 — 저녁의 집 수사 `rr_house_3` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [냉기 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cold_resistance) | 시체 — 재망토 복수조 `rr_ashcloak_1` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 재망토 기사 `ashcloak_camp_2`<br>시체 — 호박 망령 `field_wraith_b_0` |
| [노움 로제](../07_Item_and_Equipment_Database/item_food.md#gnomish_blush) | 품·시체 — 재망토 복수조 `hunt_avenger_1` — 조건: `ashcloak_slain` |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 품·시체 — 저녁의 집 경비 `debt_3` — 조건: `act1_odric_blackmailed`<br>품·시체 — 재망토 정찰대 `hunt_scout_1` — 조건: `ashcloak_fled`<br>시체 — 재망토 복수조 `rr_ashcloak_5` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 품·시체 — 재망토 정찰병 `crater_ally_1` — 조건: (`ashcloak_truce` 또는 `ashcloak_allied`)<br>시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>품·시체 — 피난민 `mill_refugee_1` — 조건: `act1_refugees_saved`<br>품·시체 — 고요골 사람 `stillvale_2`<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 미오 `mio` — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`) |
| [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) | 품·시체 — 재망토 복수조 `hunt_avenger_2` — 조건: `ashcloak_slain`<br>시체 — 저녁의 집 수사 `rr_house_4` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [달걀](../07_Item_and_Equipment_Database/item_food.md#chicken_egg) | 품·시체 — 고요골 사람 `stillvale_1` |
| [대검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatsword) | 품·시체 — 재망토 기사 4명(총 ×4)<br>품·시체 — 재망토 정찰병 2명(총 ×2)<br>시체 — 재망토 정찰병 2명(총 ×2)<br>품·시체 — 재망토 복수조 5명(총 ×5)<br>품·시체 — 재망토 정찰대 3명(총 ×3)<br>시체 — 마로크 엘스 `marok`<br>시체 — 재망토 복수조 6명(총 ×6)<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) |
| [대곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatclub) | 물체·상자 `af_giants_crate`<br>시체 — 오우거 `af_giants_1` |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>시체 — 와이번 `field_wyvern`<br>증원 시체 — 황혼 물든 마법사(조우 `af_royal_road`) ×2 |
| [떠돌이 악사의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_wandering_minstrel) | 정해진 상자 `river_chest` |
| [레몬](../07_Item_and_Equipment_Database/item_food.md#lemon) | 품·시체 — 재망토 기사 `ashcloak_camp_1` |
| [마늘](../07_Item_and_Equipment_Database/item_food.md#garlic) | 증원 시체 — 영지 경비(조우 `af_debt`) |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 시체 — 새참을 알리던 이 `field_wraith_a_2`<br>품·시체 — 루오 `gd_ruo` — 조건: `gd_out_ruo`<br>시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)<br>시체 — 사제 시종 `rr_house_2` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>품·시체 — 고요골 사람 2명(총 ×2)<br>품·시체 — 치유사 유니 `yuni_mill` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 품·시체 — 저녁의 집 수사 `house_monk_0` — 조건: `act1_refugees_given` |
| [말린 소고기 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_beef_sausage) | 품·시체 — 고요골 사람 `stillvale_2` |
| [매운 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#spicy_sausage_links) | 증원 시체 — 사제 시종(조우 `af_debt`) |
| [멋진 도약 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_glorious_vaulting) | 물체·상자 `af_ring_crate`<br>시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 품·시체 — 저녁의 집 수사 4명(총 ×4)<br>품·시체 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed`<br>품·시체 — 오렐 수사 `orel` — 조건: `act1_refugees_given` 그리고 꺼짐(`dead_orel`)<br>품·시체 — 치유사 오세 `ose` — 조건: `act1_refugees_saved`<br>시체 — 사제 시종 `rr_house_2` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>시체 — 저녁의 집 수사 2명(총 ×2)<br>증원 시체 — 사제 시종(조우 `af_debt`)<br>증원 시체 — 사제 시종(조우 `af_royal_road`) |
| [모닝스타](../07_Item_and_Equipment_Database/basic_weapons_armor.md#morningstar) | 물체·상자 `af_basilisks_crate` |
| [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) | 대화 [sq_denna/whole](../04_Dialogue_Database/sq_denna.md#node-whole)<br>대화 [sq_denna/seed](../04_Dialogue_Database/sq_denna.md#node-seed)<br>대화 [sq_denna/mended](../04_Dialogue_Database/sq_denna.md#node-mended)<br>대화 [sq_rowan/keep](../04_Dialogue_Database/sq_rowan.md#node-keep) |
| [바르탄 급료표](../07_Item_and_Equipment_Database/item_material.md#vartan_scrip) | 증원 시체 — 영지 경비(조우 `af_debt`) |
| [바실리스크 기름](../07_Item_and_Equipment_Database/item_potion.md#basilisk_oil) | 물체·상자 `af_medusa_chest`(잠김 DC 15)<br>물체·상자 `af_basilisks_crate` ×2 |
| [번개 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_lightning_resistance) | 시체 — 재망토 복수조 `rr_ashcloak_4` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [병사의 허리띠 고리](../07_Item_and_Equipment_Database/item_material.md#soldier_buckle) | 시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>시체 — 재망토 복수조 5명(총 ×5)<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`)<br>증원 시체 — 영지 경비(조우 `af_debt`) 3명(총 ×3) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 시체 — 저녁의 집 수사 `rr_house_3` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`)<br>대화 [sq_denna/swap_ok](../04_Dialogue_Database/sq_denna.md#node-swap_ok) |
| [보라 포도](../07_Item_and_Equipment_Database/item_food.md#purple_grapes) | 증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 호박 망령 7명(총 ×11)<br>시체 — 새참을 알리던 이 `field_wraith_a_2`<br>시체 — 늘어진 그림자 3명(총 ×4)<br>증원 시체 — 호박 망령(조우 `af_crater`) 2명(총 ×4)<br>증원 시체 — 늘어진 그림자(조우 `af_lamps`) 2명(총 ×3)<br>증원 시체 — 깊은 그림자(조우 `af_lamps`)<br>증원 시체 — 호박 망령(조우 `af_wraiths_b`) ×2 |
| [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) | 물체·상자 `ashcloak_armory` ×4<br>대화 [marok_camp/tl_wind](../04_Dialogue_Database/marok_camp.md#node-tl_wind) ×4 |
| [비스킷](../07_Item_and_Equipment_Database/item_food.md#biscuit) | 시체 — 재망토 복수조 `rr_ashcloak_5` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [비켜 딛는 신](../07_Item_and_Equipment_Database/magic_accessories.md#sidestep_shoes) | 이름 있는 전리품 — 재망토 복수조 `rr_ashcloak_0` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [빛갓 버섯](../07_Item_and_Equipment_Database/item_food.md#glowcap_mushroom) | 증원 시체 — 영지 경비(조우 `af_debt`) |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 대장장이 욘 `gd_jon` — 조건: `gd_out_jon`<br>품·시체 — 할다 `halda` ×2 — 조건: `act1_refugees_saved` 그리고 꺼짐(`bell_5`)<br>품·시체 — 고요골 사람 2명(총 ×2)<br>품·시체 — 치유사 유니 `yuni_mill` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| [사령 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_necrotic_resistance) | 시체 — 재망토 복수조 `rr_ashcloak_2` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [산 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_acid_resistance) | 물체·상자 `af_ember_crate` |
| [살라미](../07_Item_and_Equipment_Database/item_food.md#salami) | 시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `ashcloak_chest`(잠김 DC 20) ×2<br>물체·상자 `stillvale_cellar_box`(잠김 DC 10)<br>물체·상자 `river_chest`(잠김 DC 15)<br>대화 [nh_yuni_mill/salve](../04_Dialogue_Database/nh_yuni_mill.md#node-salve) 선택지 1 |
| [새벽 조각](../07_Item_and_Equipment_Database/item_misc.md#dawn_shard) | 살펴보기 「유리 흙」 성공<br>대화 [marok_camp/truce](../04_Dialogue_Database/marok_camp.md#node-truce) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 품·시체 — 저녁의 집 수사 2명(총 ×2)<br>품·시체 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed`<br>시체 — 저녁의 집 수사 `rr_house_3` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [손수 구운 쿠키](../07_Item_and_Equipment_Database/item_food.md#homemade_cookies) | 물체·상자 `af_circus_chest`(잠김 DC 10) ×3 |
| [수면 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_sleep) | 물체·상자 `house_offering_box`(잠김 DC 15) ×2<br>품·시체 — 오렐 수사 `orel` — 조건: `act1_refugees_given` 그리고 꺼짐(`dead_orel`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 호박 망령 5명(총 ×5)<br>증원 시체 — 호박 망령(조우 `af_crater`) 2명(총 ×2)<br>증원 시체 — 늘어진 그림자(조우 `af_lamps`) 2명(총 ×2)<br>증원 시체 — 깊은 그림자(조우 `af_lamps`) |
| [순무](../07_Item_and_Equipment_Database/item_food.md#turnip) | 증원 시체 — 영지 경비(조우 `af_debt`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 재망토 복수조 `rr_ashcloak_4` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)<br>증원 시체 — 사제 시종(조우 `af_royal_road`) |
| [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) | 물체·상자 `af_mammoth_crate` ×3 |
| [양 다리](../07_Item_and_Equipment_Database/item_food.md#leg_of_mutton) | 품·시체 — 재망토 정찰대 `hunt_scout_2` — 조건: `ashcloak_fled` |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 호박 망령 8명(총 ×8)<br>시체 — 황혼 사냥개 4명(총 ×4)<br>증원 시체 — 호박 망령(조우 `af_crater`)<br>증원 시체 — 늘어진 그림자(조우 `af_lamps`)<br>증원 시체 — 황혼 사냥개(조우 `af_royal_road`)<br>증원 시체 — 호박 망령(조우 `af_wraiths_b`) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 저녁의 집 수사 `rr_house_4` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>품·시체 — 고요골 사람 2명(총 ×2)<br>증원 시체 — 깊은 그림자(조우 `af_lamps`) |
| [언덕 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_hill_giant_strength) | 물체·상자 `af_giants_crate`<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) |
| [연어 파이](../07_Item_and_Equipment_Database/item_food.md#salmon_pie) | 시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) |
| [예리한 집중의 로브](../07_Item_and_Equipment_Database/magic_armor.md#robe_of_keen_focus) | 이름 있는 전리품 — 황혼 물든 마법사 `rr_house_0` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [예순 해 된 간장 한 병](../07_Item_and_Equipment_Database/item_food.md#soy_bottle) | 대화 [sq_denna/whole](../04_Dialogue_Database/sq_denna.md#node-whole) |
| [오래 묵힌 와인](../07_Item_and_Equipment_Database/item_food.md#old_reserve_wine) | 물체·상자 `af_ring_crate`<br>시체 — 재망토 정찰병 `crater_scout_1` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>시체 — 재망토 복수조 `rr_ashcloak_1` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 시체 — 와이번 `field_wyvern` |
| [원소 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_elemental_slaying) | 물체·상자 `af_ember_crate` ×2 |
| [으깬 감자](../07_Item_and_Equipment_Database/item_food.md#mashed_potatoes) | 품·시체 — 재망토 복수조 `hunt_avenger_4` — 조건: `ashcloak_slain`<br>증원 시체 — 영지 경비(조우 `af_debt`) |
| [이상한 남은 음식](../07_Item_and_Equipment_Database/item_food.md#odd_leftovers) | 품·시체 — 재망토 정찰병 `crater_ally_1` — 조건: (`ashcloak_truce` 또는 `ashcloak_allied`) |
| [일렁이는 몸의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_the_wavering_form) | 이름 있는 전리품 — 와이번 `field_wyvern` |
| [잊힌 명장의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#forgotten_masterwork_gauntlets) | 이름 있는 전리품 — 재망토 복수조 `hunt_avenger_0` — 조건: `ashcloak_slain` |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 품·시체 — 재망토 기사 4명(총 ×4)<br>품·시체 — 재망토 정찰병 2명(총 ×2)<br>시체 — 재망토 정찰병 2명(총 ×2)<br>품·시체 — 재망토 복수조 5명(총 ×5)<br>품·시체 — 재망토 정찰대 3명(총 ×3)<br>시체 — 재망토 복수조 6명(총 ×6)<br>증원 시체 — 재망토 고참 기사(조우 `af_ashcloak_hunt`) |
| [재기수의 장궁](../07_Item_and_Equipment_Database/magic_weapons.md#ashrider_longbow) | 이름 있는 전리품 — 재망토 기사 `ashcloak_camp_0` |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 증원 시체 — 사제 시종(조우 `af_debt`)<br>증원 시체 — 사제 시종(조우 `af_royal_road`) |
| [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) | 대화 [nh_yuni_mill/salve](../04_Dialogue_Database/nh_yuni_mill.md#node-salve) 선택지 1 ×3 |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 재망토 복수조 `rr_ashcloak_2` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)<br>증원 시체 — 영지 경비(조우 `af_debt`) 2명(총 ×2)<br>증원 시체 — 늘어진 그림자(조우 `af_lamps`) |
| [주문 두루마리: 독 보호](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_protection_from_poison) | 시체 — 황혼 물든 마법사 `rr_house_0` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [주문 두루마리: 동물과 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_animals) | 물체·상자 `af_circus_chest`(잠김 DC 10) |
| [주문 두루마리: 분쇄의 파동](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sundering_wave) | 시체 — 와이번 `field_wyvern` |
| [주문 두루마리: 상급 투명](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_invisibility) | 물체·상자 `af_medusa_chest`(잠김 DC 15) |
| [주문 두루마리: 요정불](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_faerie_fire) | 물체·상자 `af_ring_crate` |
| [주문 두루마리: 침묵](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_silence) | 시체 — 황혼 물든 마법사 `rr_house_1` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [주문서 낱장](../07_Item_and_Equipment_Database/item_material.md#loose_pages) | 시체 — 황혼 물든 마법사 `rr_house_0` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`)<br>증원 시체 — 황혼 물든 마법사(조우 `af_royal_road`) |
| [중쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#heavy_crossbow) | 시체 — 마로크 엘스 `marok` |
| [쥐 꼬치 튀김](../07_Item_and_Equipment_Database/item_food.md#fried_rat_skewer) | 품·시체 — 페란 `feran`<br>시체 — 재망토 복수조 `rr_ashcloak_3` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)<br>시체 — 저녁의 집 수사 `rr_house_4` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 오우거 `af_giants_1`<br>시체 — 와이번 `field_wyvern` ×3 |
| [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear) | 품·시체 — 저녁의 집 경비 2명(총 ×2)<br>증원 시체 — 영지 경비(조우 `af_debt`) 3명(총 ×3) |
| [채소 수프](../07_Item_and_Equipment_Database/item_food.md#vegetable_soup) | 품·시체 — 재망토 기사 `ashcloak_camp_3`<br>시체 — 재망토 복수조 `rr_ashcloak_0` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [청포도](../07_Item_and_Equipment_Database/item_food.md#green_grapes) | 품·시체 — 재망토 정찰대 `hunt_scout_1` — 조건: `ashcloak_fled` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `ashcloak_armory`<br>품·시체 — 재망토 기사 2명(총 ×2)<br>품·시체 — 재망토 정찰병 2명(총 ×2)<br>시체 — 재망토 정찰병 `crater_scout_0` — 조건: 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`)<br>품·시체 — 저녁의 집 수사 2명(총 ×2)<br>품·시체 — 저녁의 집 경비 2명(총 ×2)<br>품·시체 — 재망토 복수조 3명(총 ×3)<br>품·시체 — 재망토 정찰대 2명(총 ×2)<br>시체 — 재망토 복수조 3명(총 ×3) |
| [치유의 단어 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#amulet_of_mending_words) | 이름 있는 전리품 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed` |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 보르스 데일 `bors` — 조건: `act1_refugees_saved` 그리고 `torvan_captain_spared`<br>품·시체 — 피난민 `mill_refugee_0` — 조건: `act1_refugees_saved` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 호박 망령 `field_wraith_b_0`<br>시체 — 저녁의 집 수사 `rr_house_4` — 조건: `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [토마토](../07_Item_and_Equipment_Database/item_food.md#tomato) | 품·시체 — 재망토 정찰병 `crater_ally_0` — 조건: (`ashcloak_truce` 또는 `ashcloak_allied`) |
| [통닭](../07_Item_and_Equipment_Database/item_food.md#whole_chicken) | 물체·상자 `af_giants_crate` ×3 |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 시체 — 오우거 `af_giants_1` |
| [핼버드](../07_Item_and_Equipment_Database/basic_weapons_armor.md#halberd) | 물체·상자 `af_minotaurs_crate`<br>물체·상자 `af_mammoth_crate` |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 품·시체 — 치유사 오세 `ose` — 조건: `act1_refugees_saved` |
| [호두](../07_Item_and_Equipment_Database/item_food.md#walnut) | 품·시체 — 저녁의 집 수사 `house_monk_0` — 조건: `act1_refugees_given` |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 늘어진 그림자 `lamp_shade_0`<br>증원 시체 — 영지 경비(조우 `af_debt`) |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 재망토 기사 `ashcloak_camp_3`<br>시체 — 재망토 복수조 `rr_ashcloak_1` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `stillvale_larder` ×3<br>품·시체 — 간장독 할머니 `denna_mill` — 조건: `act1_refugees_saved` 그리고 `cr_done`<br>품·시체 — 로완의 누이 리스 `lis_mill` — 조건: `act1_refugees_saved` 그리고 `wl_saved`<br>품·시체 — 피난민 `mill_refugee_0` — 조건: `act1_refugees_saved`<br>품·시체 — 미오의 어머니 `mio_mother` — 조건: `bell_3` 그리고 `act1_refugees_saved` 그리고 (`bruna_voice_answered` 또는 `bruna_voice_refused`)<br>품·시체 — 치유사 오세 `ose` — 조건: `act1_refugees_saved`<br>품·시체 — 이웃 마타 `per_neighbor` — 조건: `met_rowena` 그리고 꺼짐(`per_in_camp`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_amber_fields_4 | 조건 없음(항상) | 피난민: 오늘이 며칠째죠?<br>치유사 오세: 아직 첫날이에요. 여기서는. |
| 마을 사람 말 | gossip_amber_fields_5 | 조건 없음(항상) | 치유사 오세: 저울이 또 기울었어요.<br>할다: 내 손가락이 올라가 있어서 그래. 돌려주는 쪽으로. |
| 마을 사람 말 | gossip_amber_fields_6 | `bell_3` | 피난민: 고요골 사람이 물을 얻으러 왔었는데, 아직 문간에 서 있어요.<br>치유사 오세: 담요를 덮어 줘요. 춥진 않겠지만. |
| 마을 사람 말 | gossip_amber_fields_7 | 조건 없음(항상) | 고요골 사람: 인사는 어제 했나?<br>고요골 사람: 지금 하고 있어요. |
| 마을 사람 말 | gossip_amber_fields_8 | [수배: any] | 할다: 누가 남의 물건을 들고 다닌다던데.<br>치유사 오세: 할다. 바로 저기 있어요.<br>할다: 알아. 그러니까 하는 말이야. |
| 동료끼리의 말 | banter_wheat | `act2_started` | 브루나 오스케: 15년째 같은 밀밭이에요. 질리지도 않나.<br>이세른 몰라스: 밀은 질리지 않아요.<br>브루나 오스케: 그건 증명했어요?<br>이세른 몰라스: …아니요. 가설이에요. |
