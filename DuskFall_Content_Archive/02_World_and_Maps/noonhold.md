# 한낮 수도원 (noonhold)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Noonhold |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 187×92칸(층·굴 자리 포함, 바깥 80×92) |
| 권장 레벨 | 4(진행표 레벨 4, 경험치 배율 0.9) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/noonhold.json` |
| 기획 메모(원본 note_ko) | 월드 확장 R6(80×92) — 천 계단 들머리(높이 2) → 순례자 처마(5, 거점) → 무너진 아랫계단(5→11, 문지기) → 거울 뜰(11, 일곱 거울 차례) → 본당(12, 1층 회중석·2층 숙사·3층 정오의 방 = 보스 하룬, 지하 재 창고 = 옛 원장). 다른 길 둘: 서쪽 마른 폭포 협곡(2→5→8→11 밧줄, 재 떨어지는 구멍으로 지하에 바로) · 동쪽 벼랑길(5→9 미끼 터→14 와이번 둥지). 거울 빛이 비치는 뜰은 환해서 숨을 수 없다 |

## 배치도

![한낮 수도원 배치도](images/noonhold.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 언덕길로 [39, 90] | [언덕길](../02_World_and_Maps/ember_road.md) | `noonhold_entry` | 조건 없음(항상) | `data/maps/noonhold.json:78` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md) | 천 계단으로 | 조건 없음(항상) |

## 안의 장소

### 해바라기하는 짐승들

`nh_lions` · 구역 · `data/maps/noonhold.json:12`

- 적: 사자 ×3
- 살펴볼 것: 닳은 바위(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`nh_lions_crate`)
- 사건: 조우 `nh_lions`

### 녹가루 쌓인 비탈

`nh_scorpion` · 구역 · `data/maps/noonhold.json:13`

- 적: 큰도마뱀 ×2; 녹먹이 ×1; 큰전갈 ×1
- 살펴볼 것: 붉은 가루가 된 칼(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`nh_scorpion_crate`)
- 사건: 조우 `nh_scorpion`

### 해가 세 든 방

`noon_vault` · 층·지하·굴 · 어두움 · `data/maps/noonhold.json:14`

- 물체·장치: 문(잠김) 1개(`noon_vault_door`); 상자·담긴 물건 1개(`noon_coffer`)
- 드나드는 길: 거울 뒤 바위틈으로

### 순례자 처마

`pilgrim_eaves` · 구역 · 이동 지점 순례자 처마 · `data/maps/noonhold.json:15`

- 사람: [헤스타 하른](../03_NPC_Database/hesta_harn.md) (꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`)); [사냥꾼 게르트](../03_NPC_Database/nh_gert.md) 2명 (조건에 따라); [처마지기 노나](../03_NPC_Database/nh_nona.md) 2명 (조건에 따라); [욜 하른](../03_NPC_Database/yol_harn.md) (`nh_yol_free` 그리고 꺼짐(`dead_yol_harn`)); [치유사 유니](../03_NPC_Database/nh_yuni.md) (`nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`))
- 살펴볼 것: 처마의 우물(자연 DC 9)
- 물체·장치: 상자·담긴 물건 1개(`eaves_crate`)

### 무너진 아랫계단

`broken_stairs` · 구역 · `data/maps/noonhold.json:16`

- 사람: [문지기 수사 가브](../03_NPC_Database/gav.md) (꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)); [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md) 2명 (꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`))
- 사건: 대화 [nh_gav](../04_Dialogue_Database/nh_gav.md)

### 마른 폭포 협곡

`dry_gorge` · 구역 · `data/maps/noonhold.json:17`

- 사람: [재가 되라고 말하던 이](../03_NPC_Database/_groups.md#noonholdgorge_ash_3)
- 적: 재가 된 순례자 ×2
- 살펴볼 것: 협곡에 쌓인 재(조사 DC 11)
- 물체·장치: 상자·담긴 물건 1개(`gorge_crate`); 상자·담긴 물건(잠김) 1개(`ledge_chest`)
- 함정: `gorge_rockfall`
- 드나드는 길: 순례 밧줄로 첫 턱에; 삭은 사다리로 둘째 턱에; 두레박 줄로 거울 뜰에; 재 떨어지는 구멍으로 기어들기
- 사건: 조우 `nh_gorge`

### 거울 뜰

`mirror_court` · 구역 · 이동 지점 거울 뜰 · `data/maps/noonhold.json:18`

- 사람: [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) (`nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`)); [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md) (꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)); [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md) (꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)); [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) 2명 ((`nh_mirrors_dark` 또는 `nh_mirror_broken`))
- 살펴볼 것: 뜰 어귀의 비문(종교 DC 10)
- 물체·장치: 장치 7개(`mirror_rooster`, `mirror_dew`, `mirror_plough`, `mirror_well`, `mirror_roof`, `mirror_shade`, `mirror_bell`)
- 드나드는 길: 두레박 줄로 거울 뜰에; 거울 뒤 바위틈으로; 바윗등을 타고 거울 뜰로

### 미끼 터

`bait_shelf` · 구역 · `data/maps/noonhold.json:19`

- 적: 벼랑의 푸른 어미 ×1 (`nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`))
- 살펴볼 것: 부러진 활(조사 DC 10)
- 물체·장치: 장치 1개(`bait_stake`); 상자·담긴 물건 1개(`shelf_crate`)
- 사건: 조우 `nh_bait`

### 와이번 둥지

`wyvern_nest` · 구역 · `data/maps/noonhold.json:20`

- 사람: [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) (꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`))
- 살펴볼 것: 빈 둥지(동물 조련 DC 11)
- 물체·장치: 굴릴 수 있는 바위 2개(`bait_boulder_a`, `bait_boulder_b`); 부수면 일이 생기는 물체 2개(`bait_wedge_a`, `bait_wedge_b`)
- 사건: 대화 [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md); 조우 `nh_nest`

### 한낮 본당

`noon_nave` · 구역 · `data/maps/noonhold.json:188`

- 사람: [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md) 2명 (꺼짐(`nh_mirror_broken`))
- 살펴볼 것: 강론대의 두루마리(종교 DC 11)
- 드나드는 길: 위층으로 올라가기

### (이름 없는 구역 noon_dorm)

`noon_dorm` · 구역 · `data/maps/noonhold.json:211`

- 사람: [치유사 유니](../03_NPC_Database/nh_yuni.md) (꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`)); [욜 하른](../03_NPC_Database/yol_harn.md) (꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`)); [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md) (꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`))
- 살펴볼 것: 순례 명부(조사 DC 11), 신발 선반(통찰 DC 9)
- 물체·장치: 문(잠김) 1개(`penance_door`); 장치 1개(`egg_cradle`); 상자·담긴 물건 1개(`dorm_crate`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 정오의 방

`noon_room` · 구역 · `data/maps/noonhold.json:189`

- 사람: [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) (`nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`)); [원장 하룬 벨](../03_NPC_Database/harun_vell.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`)); [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)); [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)); [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`))
- 살펴볼 것: 정오의 단(의학 DC 12)
- 물체·장치: 장치 3개(`noon_glass_a`, `noon_glass_b`, `noon_great_mirror`)
- 드나드는 길: 위층으로 올라가기
- 사건: 대화 [nh_harun](../04_Dialogue_Database/nh_harun.md); 조우 `nh_noon`

### 재 창고

`ash_cellar` · 구역 · `data/maps/noonhold.json:190`

- 적: 재가 된 순례자 ×4
- 살펴볼 것: 재 더미(의학 DC 11)
- 물체·장치: 장치 1개(`cellar_mirror`)
- 함정: `cellar_noon_glass`
- 드나드는 길: 재 떨어지는 구멍으로 기어들기; 위층으로 올라가기
- 사건: 조우 `nh_cellar`

### 수사 숙사

`hall_f2` · 층·지하·굴 · `data/maps/noonhold.json:1`

- 사람: [치유사 유니](../03_NPC_Database/nh_yuni.md) (꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`)); [욜 하른](../03_NPC_Database/yol_harn.md) (꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`)); [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md) (꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`))
- 살펴볼 것: 순례 명부(조사 DC 11), 신발 선반(통찰 DC 9)
- 물체·장치: 문(잠김) 1개(`penance_door`); 장치 1개(`egg_cradle`); 상자·담긴 물건 1개(`dorm_crate`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 정오의 방

`hall_f3` · 층·지하·굴 · `data/maps/noonhold.json:1`

- 사람: [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) (`nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`)); [원장 하룬 벨](../03_NPC_Database/harun_vell.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`)); [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)); [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)); [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md) (꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`))
- 살펴볼 것: 정오의 단(의학 DC 12)
- 물체·장치: 장치 3개(`noon_glass_a`, `noon_glass_b`, `noon_great_mirror`)
- 드나드는 길: 위층으로 올라가기

### 재 창고

`hall_cellar` · 층·지하·굴 · 어두움 · `data/maps/noonhold.json:1`

- 사람: [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) (꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`))
- 적: 재가 된 순례자 ×4
- 살펴볼 것: 재 더미(의학 DC 11)
- 물체·장치: 문(잠김) 1개(`edwin_door`); 장치 1개(`cellar_mirror`); 상자·담긴 물건(잠김) 1개(`cellar_chest`)
- 함정: `cellar_noon_glass`
- 드나드는 길: 재 떨어지는 구멍으로 기어들기; 위층으로 올라가기

### 한낮 본당

`hall` · 건물 1층 · `data/maps/noonhold.json:420`

도면 메모: 한낮 본당 — 1층 회중석, 2층 숙사(참회방 = 유니·욜, 순례 명부, 알 부화실), 3층 정오의 방(하룬, 거울 둘), 지하 재 창고(옛 원장, 재 된 순례자, 협곡으로 난 재 구멍)

- 사람: [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md) 2명 (꺼짐(`nh_mirror_broken`))
- 살펴볼 것: 강론대의 두루마리(종교 DC 11)
- 물체·장치: 상자·담긴 물건 1개(`nave_pantry`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 그 밖의 자리

`_outside` · 나머지

- 살펴볼 것: 계단에 놓인 신발(통찰 DC 10), 피 묻은 벼랑길(생존 DC 11)
- 드나드는 길: 바윗등을 타고 거울 뜰로

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [헤스타 하른](../03_NPC_Database/hesta_harn.md) | 순례자 처마 | 45,66 | eaves | 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`) | [nh_hesta](../04_Dialogue_Database/nh_hesta.md) | `35` |
| [사냥꾼 게르트](../03_NPC_Database/nh_gert.md) | 순례자 처마 | 50,69 | eaves | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`) | [nh_gert](../04_Dialogue_Database/nh_gert.md) | `36` |
| [사냥꾼 게르트](../03_NPC_Database/nh_gert.md) | 순례자 처마 | 50,69 | eaves | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`) | [nh_gert](../04_Dialogue_Database/nh_gert.md) | `37` |
| [처마지기 노나](../03_NPC_Database/nh_nona.md) | 순례자 처마 | 33,68 | eaves | 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`) | [nh_nona](../04_Dialogue_Database/nh_nona.md) | `38` |
| [처마지기 노나](../03_NPC_Database/nh_nona.md) | 순례자 처마 | 33,68 | eaves | `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`) | [nh_nona](../04_Dialogue_Database/nh_nona.md) | `39` |
| [욜 하른](../03_NPC_Database/yol_harn.md) | 순례자 처마 | 46,67 | eaves | `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`) | [nh_yol](../04_Dialogue_Database/nh_yol.md) | `40` |
| [치유사 유니](../03_NPC_Database/nh_yuni.md) | 순례자 처마 | 35,70 | eaves | `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) | [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | `41` |
| [치유사 유니](../03_NPC_Database/nh_yuni.md) | (이름 없는 구역 `noon_dorm`) | 180,8 | noon_kept | 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) | [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | `42` |
| [욜 하른](../03_NPC_Database/yol_harn.md) | (이름 없는 구역 `noon_dorm`) | 182,9 | noon_kept | 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`) | [nh_yol](../04_Dialogue_Database/nh_yol.md) | `43` |
| [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | 재 창고 | 182,60 | noon_kept | 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) | [nh_edwin](../04_Dialogue_Database/nh_edwin.md) | `44` |
| [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | 정오의 방 | 172,37 | noon_kept | `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) | [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) | `45` |
| [옛 원장 에드빈](../03_NPC_Database/edwin_sorel.md) | 거울 뜰 | 40,30 | noon_kept | `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`) | [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) | `46` |
| [문지기 수사 가브](../03_NPC_Database/gav.md) | 무너진 아랫계단 | 38,50 | noon_gate | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | [nh_gav](../04_Dialogue_Database/nh_gav.md) | `47` |
| [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md) | 무너진 아랫계단 | 35,50 | noon_gate | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `48` |
| [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md) | 무너진 아랫계단 | 41,50 | noon_gate | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `49` |
| [한낮의 파수 수사](../03_NPC_Database/noonhold__gate_warden_0.md) | 거울 뜰 | 36,48 | noon_gate | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `50` |
| [한낮의 수사](../03_NPC_Database/noonhold__gate_warden_3.md) | 거울 뜰 | 42,47 | noon_gate | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `51` |
| [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md) | 한낮 본당 | 35,17 | noon_monks | 꺼짐(`nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `52` |
| [한낮의 수사](../03_NPC_Database/noonhold__nave_monk_0.md) | 한낮 본당 | 47,19 | noon_monks | 꺼짐(`nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `53` |
| [숙사 지기 수사](../03_NPC_Database/noonhold__dorm_monk.md) | (이름 없는 구역 `noon_dorm`) | 172,7 | noon_monks | 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `54` |
| [원장 하룬 벨](../03_NPC_Database/harun_vell.md) | 정오의 방 | 174,35 | noon_abbot | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) | [nh_harun](../04_Dialogue_Database/nh_harun.md) | `55` |
| [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_0.md) | 정오의 방 | 171,32 | noon_abbot | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | [st_abbot_guard_a](../04_Dialogue_Database/st_abbot_guard_a.md) | `56` |
| [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_1.md) | 정오의 방 | 177,32 | noon_abbot | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | [st_abbot_guard_b](../04_Dialogue_Database/st_abbot_guard_b.md) | `57` |
| [원장의 호위 수사](../03_NPC_Database/noonhold__abbot_guard_2.md) | 정오의 방 | 168,37 | noon_abbot | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | [st_abbot_guard_c](../04_Dialogue_Database/st_abbot_guard_c.md) | `58` |
| [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) | 거울 뜰 | 41,43 | noon_monks | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `59` |
| [저녁을 보는 수사](../03_NPC_Database/noonhold__dusk_monk_0.md) | 거울 뜰 | 37,41 | noon_monks | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | [nh_monk](../04_Dialogue_Database/nh_monk.md) | `60` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 해바라기하는 짐승들 | 사자 (`lion`) | 3 | 항상 | — | `23` |
| 녹가루 쌓인 비탈 | 큰도마뱀 (`giant_lizard`) | 2 | 항상 | — | `26` |
| 녹가루 쌓인 비탈 | 녹먹이 (`rust_monster`) | 1 | 항상 | — | `28` |
| 녹가루 쌓인 비탈 | 큰전갈 (`giant_scorpion`) | 1 | 항상 | — | `29` |
| 마른 폭포 협곡 | 재가 된 순례자 (`ash_pilgrim`) | 2 | 항상 | — | `61` |
| 마른 폭포 협곡 | [재가 되라고 말하던 이](../03_NPC_Database/_groups.md#noonholdgorge_ash_3) (`cultist_fanatic`) | 1 | 항상 | — | `63` |
| 재 창고 | 재가 된 순례자 (`ash_pilgrim`) | 4 | 항상 | — | `64` |
| 와이번 둥지 | [벼랑의 푸른 어미](../03_NPC_Database/noonhold__wyvern_mother.md) (`noonhold_wyvern`) | 1 | 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) | — | `68` |
| 미끼 터 | 벼랑의 푸른 어미 (`noonhold_wyvern`) | 1 | `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`) | — | `69` |

### 조우 덧붙임(증원·정예·전리품)

**nh_gorge** 구역 「마른 폭포 협곡」 `data/content/regions/noonhold_encounters.json:5`

- 3라운드 증원(난이도 hard 이상): 재가 된 순례자 ×1 — 예고 「위쪽 구멍에서 재가 쏟아집니다」 → 「쏟아진 재가 일어섭니다」

**nh_cellar** 구역 「재 창고」 `data/content/regions/noonhold_encounters.json:6`


**nh_nest** 구역 「와이번 둥지」 `data/content/regions/noonhold_encounters.json:7`


**nh_bait** 구역 「미끼 터」 `data/content/regions/noonhold_encounters.json:8`


**nh_noon** 구역 「정오의 방」 `data/content/regions/noonhold_encounters.json:9`


**nh_scorpion** 구역 「녹가루 쌓인 비탈」 `data/content/regions/wild_more_encounters.json:119`


**nh_lions** 구역 「해바라기하는 짐승들」 `data/content/regions/wild_more_encounters.json:125`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 해바라기하는 짐승들(`nh_lions`), 녹가루 쌓인 비탈(`nh_scorpion`), 해가 세 든 방(`noon_vault`), 무너진 아랫계단(`broken_stairs`), 마른 폭포 협곡(`dry_gorge`), 와이번 둥지(`wyvern_nest`), 정오의 방(`noon_room`), 재 창고(`ash_cellar`)

## 살펴보기

**닳은 바위** `nh_lions_sign` — 감지 DC 12 · 칸 15,87 · 해바라기하는 짐승들 · `data/maps/noonhold.json:105`

- 성공: 바위 윗면이 반들반들합니다. 오래 누워 있던 자리입니다. 옆에 순례자 지팡이가 이쑤시개처럼 씹혀 있습니다.
- 실패: 볕이 잘 드는 바위입니다.

**붉은 가루가 된 칼** `nh_scorpion_sign` — 감지 DC 12 · 칸 64,79 · 녹가루 쌓인 비탈 · `data/maps/noonhold.json:106`

- 성공: 자루와 가죽끈은 멀쩡한데 날이 있던 자리에 붉은 가루만 칼 모양으로 남았습니다.
- 실패: 칼자루 하나가 떨어져 있습니다.

**계단에 놓인 신발** `stair_shoes` — 통찰 DC 10 · 칸 42,61 · 구역 밖 · `data/maps/noonhold.json:107`

- 성공: 계단 끝에 아이 신 한 켤레가 앞코를 아래로 두고 놓여 있습니다. 올라가던 아이가 벗었다면 반대로 놓였을 겁니다. 누군가 위에서 가지고 내려와, 돌아가라고 놓아 둔 겁니다. — 켜지는 태그 [`nh_shoes_stair`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes_stair)
- 실패: 계단 끝에 아이 신 한 켤레가 가지런합니다. 벗어 던진 것이 아니라 누가 놓아 둔 모양새입니다. 그런데 신 주인은 보이지 않습니다. — 켜지는 태그 [`nh_shoes_stair`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes_stair)

**뜰 어귀의 비문** `mirror_verse` — 종교 DC 10 · 칸 40,46 · 거울 뜰 · `data/maps/noonhold.json:108`

- 성공: 뜰 어귀의 비문은 해 뜰 때부터 정오까지의 하루를 읊고 있습니다. 「먼저 우는 것은 볏이 붉다. 그 눈물이 풀잎에서 마르면 쇠가 흙을 연다. 목마른 이들이 줄을 서고, 고양이가 뜨거워서 내려온다. 발이 저를 밟으면, 쇠가 열두 번 운다.」 거울 등에는 그림이 하나씩 새겨져 있습니다. 수탉, 이슬, 쟁기, 두레박, 기와, 그림자, 종입니다.
- 실패: 뜰 어귀에 비문이 있습니다. 「먼저 우는 것은 볏이 붉다. 그 눈물이 풀잎에서 마르면 쇠가 흙을 연다. 목마른 이들이 줄을 서고, 고양이가 뜨거워서 내려온다. 발이 저를 밟으면, 쇠가 열두 번 운다.」 거울 등마다 다른 그림이 새겨져 있는데, 비문과 무슨 사이인지는 모르겠습니다.

**협곡에 쌓인 재** `gorge_ash` — 조사 DC 11 · 칸 15,68 · 마른 폭포 협곡 · `data/maps/noonhold.json:109`

- 성공: 불 피운 흔적도 없는 협곡 바닥에 재가 무릎까지 쌓여 있습니다. 모두 위쪽 바위 구멍에서 떨어진 겁니다. 사람 하나는 기어들 만한 구멍이고, 밧줄 고리도 아직 박혀 있습니다. 재를 헤치자 [red]허리띠 죔쇠[/red]가 나옵니다. — 켜지는 태그 [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen)
- 실패: 협곡 바닥에 재가 무릎까지 쌓였는데, 여기서 불을 피운 자국은 없습니다. 위쪽 바위에는 시커먼 구멍이 하나 보입니다. — 켜지는 태그 [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen)

**피 묻은 벼랑길** `blood_steps` — 생존 DC 11 · 칸 66,69 · 구역 밖 · `data/maps/noonhold.json:110`

- 성공: 염소를 끌고 간 자국 옆에 두 발짜리 발톱 자국이 여섯 걸음 사이로 찍혀 있습니다. 날개 달린 큰 것이 내려앉았다가 위로 돌아간 겁니다. 새끼 있는 짐승은 멀리 사냥 가지 않으니, 가까이에 말뚝 하나만 세워도 내려올 겁니다. — 켜지는 태그 [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen)
- 실패: 염소 털과 피가 이어지다가 벼랑에서 뚝 끊깁니다. 발톱 자국 하나가 어른 팔뚝만 합니다. 여기서 어디로 갔는지는 길만 봐서는 알 수 없습니다. — 켜지는 태그 [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen)

**부러진 활** `broken_bow` — 조사 DC 10 · 칸 74,60 · 미끼 터 · `data/maps/noonhold.json:111`

- 성공: 활은 한 번에 꺾였습니다. 통에 하나 남은 화살의 촉에는 파란 비늘이 박혀 있는데, 비늘 밑의 살이 무릅니다. 누군가 그놈의 배를 맞힌 겁니다. — 켜지는 태그 [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen)
- 실패: 활이 두 동강 났는데, 사람 힘으로 한 짓은 아닙니다. 임자는 없고 통에 화살 하나가 남았습니다. 촉이 너무 지저분해서 뭐가 묻었는지는 알아보기 어렵습니다. — 켜지는 태그 [`nh_blood_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_blood_seen)

**빈 둥지** `nest_scrape` — 동물 조련 DC 11 · 칸 68,26 · 와이번 둥지 · `data/maps/noonhold.json:112`

- 성공: 알자리가 둘인데 알은 없습니다. 하나는 오래전에 깨졌고, 다른 하나에는 눌린 자국이 아직 남아 있습니다. 둘레에는 수사들이 신는 샌들 자국이 있습니다. 어미는 도둑맞은 알을 찾느라 계단을 뒤지고 다닌 겁니다. — 켜지는 태그 [`nh_egg_stolen`](../10_World_State_and_Flags/flags_klmn.md#nh_egg_stolen)
- 실패: 둥지는 비었고, 알이 놓였던 자리만 움푹합니다. 둘레에 사람 발자국이 있으니 누가 가져간 것이 분명합니다. 하지만 발자국은 바위에서 끊깁니다. — 켜지는 태그 [`nh_egg_stolen`](../10_World_State_and_Flags/flags_klmn.md#nh_egg_stolen)

**처마의 우물** `dry_well` — 자연 DC 9 · 칸 54,68 · 순례자 처마 · `data/maps/noonhold.json:113`

- 성공: 돌벽의 물때가 지금 물보다 두 뼘은 위에 있습니다. 위쪽 거울이 바위를 데우면서 샘이 마르고 있습니다. 거울이 더 밝아지면 이 우물은 끝입니다.
- 실패: 돌멩이를 떨어뜨리니 물소리가 한참 만에 올라옵니다. 수도원 사람들이 마시는 우물치고는 두레박 줄이 너무 깁니다.

**강론대의 두루마리** `nave_sermon` — 종교 DC 11 · 칸 38,13 · 한낮 본당 · `data/maps/noonhold.json:465`

- 성공: 강론대에는 새 원장의 글씨가 펼쳐져 있습니다. 「해는 지지 않는다. 우리가 눈을 돌릴 뿐이다.」 그런데 그 밑으로 누가 긁어 지운 옛 강론이 비칩니다. 「일을 마쳤으면 그늘에 앉아라. 브란께서는 저녁밥 냄새를 좋아하신다.」 — 켜지는 태그 [`nh_old_sermon`](../10_World_State_and_Flags/flags_klmn.md#nh_old_sermon)
- 실패: 강론대에 두루마리가 펼쳐져 있습니다. 「해는 지지 않는다. 우리가 눈을 돌릴 뿐이다.」 양피지가 여기만 얇습니다. 그늘에서 비춰 보면 다를 것 같은데, 이 방에는 그늘이 없네요.

**순례 명부** `pilgrim_register` — 조사 DC 11 · 칸 181,4 · (이름 없는 구역 `noon_dorm`) · `data/maps/noonhold.json:515`

- 성공: 해가 흔들린 밤부터 스물세 명이 이름을 올렸고, 이름마다 손등의 반쪽 해와 작은 원이 그려져 있습니다. 스물두 원은 채워져 '정오에 듦'이라 적혔는데, 나간 날을 적는 칸은 하나도 쓰지 않았습니다. 마지막 이름 욜 하른의 원만 아직 비어 있습니다. — 켜지는 태그 [`nh_register`](../10_World_State_and_Flags/flags_klmn.md#nh_register)
- 실패: 해가 흔들린 밤부터 스물세 명이 들어왔고, '정오에 듦'이라는 글이 줄줄이 이어집니다. 나간 사람을 찾아 넘겨 보지만 볕에 바랜 칸뿐입니다. — 켜지는 태그 [`nh_register`](../10_World_State_and_Flags/flags_klmn.md#nh_register)

**신발 선반** `shoe_shelf` — 통찰 DC 9 · 칸 170,3 · (이름 없는 구역 `noon_dorm`) · `data/maps/noonhold.json:516`

- 성공: 순례자들은 신을 벗고 본당에 듭니다. 선반에는 신 스물두 켤레가 나갈 때 신기 좋게 놓여 있습니다. 가장 오래된 것에도 거미줄이 없습니다. — 켜지는 태그 [`nh_shoes`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes)
- 실패: 신이 스물두 켤레 놓여 있습니다. 나갈 때 신기 좋으라고 누가 앞코를 모두 문 쪽으로 돌려놓았습니다. — 켜지는 태그 [`nh_shoes`](../10_World_State_and_Flags/flags_klmn.md#nh_shoes)

**정오의 단** `noon_altar` — 의학 DC 12 · 칸 174,34 · 정오의 방 · `data/maps/noonhold.json:558`

- 성공: 돌판에 [red]손 모양이 스물두 번[/red] 겹쳐 탔습니다. 모두 왼손이고, 손등이 위를 향했습니다. 표식은 정말 사라졌지만 손도 함께 사라졌습니다. 빛이 표식에서 멈춘 자국은 하나도 없습니다. — 켜지는 태그 [`nh_altar_hands`](../10_World_State_and_Flags/flags_klmn.md#nh_altar_hands)
- 실패: 돌판에 손 모양이 몇 번이고 겹쳐 탔습니다. 돌 사이 줄눈마다 재가 끼어 있습니다. — 켜지는 태그 [`nh_altar_hands`](../10_World_State_and_Flags/flags_klmn.md#nh_altar_hands)

**재 더미** `ash_heap` — 의학 DC 11 · 칸 171,59 · 재 창고 · `data/maps/noonhold.json:560`

- 성공: 이것은 장작을 태운 재가 아닙니다. 단추와 죔쇠가 있고, 녹아서 유리에 엉긴 반지와 아이 신발의 징도 있습니다. 누군가 쇠붙이를 체로 골라내고, 버리지 않고 항아리에 담아 두었습니다. — 켜지는 태그 [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen)
- 실패: 장작을 태운 재라기에는 너무 곱습니다. 재를 헤치던 손끝에 단추 하나가 걸립니다. 손이 거기서 멎습니다. — 켜지는 태그 [`nh_ash_seen`](../10_World_State_and_Flags/flags_klmn.md#nh_ash_seen)

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `nh_lions_crate` | 상자·담긴 물건 | 해바라기하는 짐승들 | 21,88 | 안에 든 것: [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×49, [생 스테이크](../07_Item_and_Equipment_Database/item_food.md#raw_steak) ×2<br>내구 8 · AC 15 | `83` |
| `nh_scorpion_crate` | 상자·담긴 물건 | 녹가루 쌓인 비탈 | 70,79 | 안에 든 것: [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×57, [육척봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#quarterstaff) ×1<br>내구 8 · AC 15 | `84` |
| `mirror_rooster` | 장치 | 거울 뜰 | 31,44 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 1.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `85` |
| `mirror_dew` | 장치 | 거울 뜰 | 49,36 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 2.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `86` |
| `mirror_plough` | 장치 | 거울 뜰 | 31,36 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 3.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `87` |
| `mirror_well` | 장치 | 거울 뜰 | 49,44 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 4.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `88` |
| `mirror_roof` | 장치 | 거울 뜰 | 35,31 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 5.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `89` |
| `mirror_shade` | 장치 | 거울 뜰 | 45,31 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 6.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `90` |
| `mirror_bell` | 장치 | 거울 뜰 | 40,34 | 작동 → 깃발 `nh_mirrors_aligned` 켬(순서 7.0/7.0) · note {"en": "Seven beams meet at one point in the cleft. Inside, a bar melts and drops", "ko": "일곱 빛이 바위틈 한 점에 모입니다. 안쪽에서 빗장이 녹아 떨어집니다"} · 순서가 틀리면 → 표면 fire<br>내구 30 · AC 19 | `91` |
| `noon_vault_door` | 문(잠김) | 해가 세 든 방 | 137,12 | 잠김 DC 20<br>내구 45 · AC 19 | `92` |
| `noon_coffer` | 상자·담긴 물건 | 해가 세 든 방 | 142,9 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [해를 세 든 렌즈](../07_Item_and_Equipment_Database/magic_accessories.md#noon_lens) ×1, [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) ×2<br>내구 12 · AC 15 | `93` |
| `bait_stake` | 장치 | 미끼 터 | 69,55 | 쓸 수 있는 조건: `nh_bait_known` 그리고 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`)<br>작동 → 깃발 `nh_bait_set` 켬 · note {"en": "Above, the rustle of wings goes still. A shadow comes", "ko": "벼랑 위에서 날개 접는 소리가 멎습니다. 그림자가 다가옵니다"}<br>내구 30 · AC 19 | `94` |
| `bait_boulder_a` | 굴릴 수 있는 바위 | 와이번 둥지 | 66,46 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `95` |
| `bait_wedge_a` | 부수면 일이 생기는 물체 | 와이번 둥지 | 67,46 | 부수면 → 굴러가는 바위 bait_boulder_a<br>내구 6 · AC 12 | `96` |
| `bait_boulder_b` | 굴릴 수 있는 바위 | 와이번 둥지 | 73,46 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `97` |
| `bait_wedge_b` | 부수면 일이 생기는 물체 | 와이번 둥지 | 74,46 | 부수면 → 굴러가는 바위 bait_boulder_b<br>내구 6 · AC 12 | `98` |
| `gorge_crate` | 상자·담긴 물건 | 마른 폭포 협곡 | 7,74 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×9, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `99` |
| `ledge_chest` | 상자·담긴 물건(잠김) | 마른 폭포 협곡 | 9,52 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×38, [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) ×1, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>정해진 전리품: [희미한 빛의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_pale_glow)<br>내구 12 · AC 15 | `100` |
| `shelf_crate` | 상자·담긴 물건 | 미끼 터 | 77,51 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×13, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `101` |
| `eaves_crate` | 상자·담긴 물건 | 순례자 처마 | 59,75 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×8, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 8 · AC 15 | `102` |
| `nave_pantry` | 상자·담긴 물건 | 한낮 본당 | 49,13 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×3<br>내구 8 · AC 15 | `467` |
| `penance_door` | 문(잠김) | (이름 없는 구역 `noon_dorm`) | 176,9 | 잠김 DC 15<br>내구 22 · AC 15 | `511` |
| `egg_cradle` | 장치 | (이름 없는 구역 `noon_dorm`) | 183,13 | 작동 → 깃발 `nh_has_egg` 켬 · note {"en": "The egg turns over once in your arms", "ko": "알이 품 안에서 한 번 뒤척입니다"}<br>내구 30 · AC 19 | `512` |
| `dorm_crate` | 상자·담긴 물건 | (이름 없는 구역 `noon_dorm`) | 164,5 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×11, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `513` |
| `noon_glass_a` | 장치 | 정오의 방 | 165,35 | 판정 운동 DC 11<br>작동 → action noon_mace · dim abbot_harun · note {"en": "The light on the mace sinks", "ko": "철퇴의 빛이 사그라듭니다"}<br>작동 → action noon_brand · dim abbot_harun · note {"en": "The glow on the brand cools", "ko": "달군 쇠의 빛이 식습니다"}<br>작동 → action noon_ray · dim abbot_harun · note {"en": "The beam grows thin", "ko": "빛줄기가 가늘어집니다"}<br>내구 30 · AC 19 | `554` |
| `noon_glass_b` | 장치 | 정오의 방 | 183,35 | 판정 운동 DC 11<br>작동 → action noon_mace · dim abbot_harun · note {"en": "The light on the mace sinks", "ko": "철퇴의 빛이 사그라듭니다"}<br>작동 → action noon_brand · dim abbot_harun · note {"en": "The glow on the brand cools", "ko": "달군 쇠의 빛이 식습니다"}<br>작동 → action noon_ray · dim abbot_harun · note {"en": "The beam grows thin", "ko": "빛줄기가 가늘어집니다"}<br>내구 30 · AC 19 | `555` |
| `noon_great_mirror` | 장치 | 정오의 방 | 174,31 | 쓸 수 있는 조건: `nh_harun_down` 그리고 `dead_edwin_sorel` 그리고 꺼짐(`nh_mirrors_dark`)<br>작동 → 깃발 `nh_mirror_broken` 켬 · note {"en": "The light spills across the floor and soaks away", "ko": "빛이 바닥에 쏟아졌다가 스며듭니다"}<br>내구 30 · AC 19 | `556` |
| `edwin_door` | 문(잠김) | 재 창고 | 179,60 | 잠김 DC 15<br>내구 35 · AC 18 | `560` |
| `cellar_mirror` | 장치 | 재 창고 | 167,66 | 판정 감지 DC 11<br>작동 → 빛 cellar_mirror_l<br>작동 → note {"en": "one of the ash-figures settles in the light", "ko": "재 하나가 빛 속에서 가라앉습니다"} · vanish ash_pilgrim<br>내구 30 · AC 19 | `560` |
| `cellar_chest` | 상자·담긴 물건(잠김) | 재 창고 | 183,70 | 잠김 DC 15<br>안에 든 것: [재 유리구슬](../07_Item_and_Equipment_Database/item_gear.md#ash_glass_beads) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×52, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `560` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 순례 밧줄로 첫 턱에 | 협곡 바닥으로 | 밧줄 | 마른 폭포 협곡 15,62 | 마른 폭포 협곡 11,57 | 항상 |
| 삭은 사다리로 둘째 턱에 | 첫 턱으로 | 사다리 | 마른 폭포 협곡 13,52 | 마른 폭포 협곡 17,50 | 항상 |
| 두레박 줄로 거울 뜰에 | 두레박 줄로 협곡에 | 밧줄 | 마른 폭포 협곡 20,45 | 거울 뜰 28,44 | 항상 |
| 재 떨어지는 구멍으로 기어들기 | 재 구멍으로 협곡에 | 밧줄 | 마른 폭포 협곡 17,45 | 재 창고 165,70 | 항상 |
| 거울 뒤 바위틈으로 | 거울 뜰로 | 굴 입구 | 거울 뜰 51,29 | 해가 세 든 방 128,12 | 항상 |
| 바윗등을 타고 거울 뜰로 | 바윗등을 타고 둥지로 | 사다리 | 구역 밖 57,40 | 거울 뜰 53,40 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 재 창고 164,58 | 한낮 본당 30,20 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 한낮 본당 50,11 | (이름 없는 구역 `noon_dorm`) 184,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `noon_dorm`) 164,12 | 정오의 방 165,40 | 항상 |

## 숨은 것과 함정

- 함정 `gorge_rockfall` 칸 13,67 — 발견 DC 14, 해체 DC 14, 내성 민첩 DC 14, 3d8 bludgeoning,  prone
- 함정 `cellar_noon_glass` 칸 174,62 — 발견 DC 15, 해체 DC 15, 내성 건강 DC 14, 4d6 radiant · 해체하면 [한낮 유리](../07_Item_and_Equipment_Database/item_material.md#noon_glass) ×3
- 판정으로만 드러나는 단서: 계단에 놓인 신발(통찰 DC 10) → `nh_shoes_stair`
- 판정으로만 드러나는 단서: 협곡에 쌓인 재(조사 DC 11) → `nh_ash_seen`
- 판정으로만 드러나는 단서: 피 묻은 벼랑길(생존 DC 11) → `nh_blood_seen`
- 판정으로만 드러나는 단서: 부러진 활(조사 DC 10) → `nh_blood_seen`
- 판정으로만 드러나는 단서: 빈 둥지(동물 조련 DC 11) → `nh_egg_stolen`
- 판정으로만 드러나는 단서: 강론대의 두루마리(종교 DC 11) → `nh_old_sermon`
- 판정으로만 드러나는 단서: 순례 명부(조사 DC 11) → `nh_register`
- 판정으로만 드러나는 단서: 신발 선반(통찰 DC 9) → `nh_shoes`
- 판정으로만 드러나는 단서: 정오의 단(의학 DC 12) → `nh_altar_hands`
- 판정으로만 드러나는 단서: 재 더미(의학 DC 11) → `nh_ash_seen`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| noon_dorm | noon_monks | (`nh_admitted` 또는 `nh_monks_told` 또는 `nh_harun_down` 또는 `nh_harun_kept`) | 숙사입니다. 순례자는 아래층까지만 드십시오. |

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`nh_mirrors_aligned`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_aligned) | 자물쇠 열림 | {"object": "noon_vault_door"} | `data/maps/noonhold.json:214` |
| 깃발이 켜지면 [`nh_monks_told`](../10_World_State_and_Flags/flags_klmn.md#nh_monks_told) | 자물쇠 열림 | {"object": "penance_door"} | `data/maps/noonhold.json:215` |
| 깃발이 켜지면 [`nh_monks_told`](../10_World_State_and_Flags/flags_klmn.md#nh_monks_told) | 자물쇠 열림 | {"object": "edwin_door"} | `data/maps/noonhold.json:215` |
| 깃발이 켜지면 [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | 자물쇠 열림 | {"object": "penance_door"} | `data/maps/noonhold.json:216` |
| 깃발이 켜지면 [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | 자물쇠 열림 | {"object": "edwin_door"} | `data/maps/noonhold.json:216` |
| 깃발이 켜지면 [`nh_hesta_met`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_met) | 지도 표시 | 욜이 올라간 본당 {"cell": [40.0, 22.0]} | `data/maps/noonhold.json:217` |
| 깃발이 켜지면 [`nh_bait_known`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_known) | 지도 표시 | 게르트의 미끼 말뚝 {"object": "bait_stake"} | `data/maps/noonhold.json:218` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | 구역 `mirror_court`의 빛·색이 바뀜 |
| (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | 구역 `mirror_court`의 빛·색이 바뀜 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_edwin_sorel`](../10_World_State_and_Flags/flags_def.md#dead_edwin_sorel) | 사라짐: 옛 원장 에드빈 ×2; 사라짐: 원장 에드빈 |
| [`dead_harun_vell`](../10_World_State_and_Flags/flags_def.md#dead_harun_vell) | 사라짐: 원장 하룬 벨 |
| [`dead_hesta_harn`](../10_World_State_and_Flags/flags_def.md#dead_hesta_harn) | 사라짐: 헤스타 하른 |
| [`dead_nh_gert`](../10_World_State_and_Flags/flags_def.md#dead_nh_gert) | 사라짐: 사냥꾼 게르트 ×2 |
| [`dead_nh_nona`](../10_World_State_and_Flags/flags_def.md#dead_nh_nona) | 사라짐: 처마지기 노나 ×2 |
| [`dead_nh_yuni`](../10_World_State_and_Flags/flags_def.md#dead_nh_yuni) | 사라짐: 견습 수사 유니 ×2 |
| [`dead_yol_harn`](../10_World_State_and_Flags/flags_def.md#dead_yol_harn) | 사라짐: 욜 하른 ×2 |
| [`nh_bait_set`](../10_World_State_and_Flags/flags_klmn.md#nh_bait_set) | 사라짐: 벼랑의 푸른 어미; 나타남: 벼랑의 푸른 어미 |
| [`nh_edwin_free`](../10_World_State_and_Flags/flags_klmn.md#nh_edwin_free) | 사라짐: 옛 원장 에드빈; 나타남: 옛 원장 에드빈 |
| [`nh_harun_down`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_down) | 나타남: 옛 원장 에드빈; 사라짐: 원장 하룬 벨; 사라짐: 한낮의 파수 수사 ×2; 사라짐: 한낮의 수사 |
| [`nh_hesta_lie`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_lie) | 사라짐: 헤스타 하른 |
| [`nh_mirror_broken`](../10_World_State_and_Flags/flags_klmn.md#nh_mirror_broken) | 나타남: 사냥꾼 게르트; 나타남: 처마지기 노나; 사라짐: 옛 원장 에드빈; 사라짐: 문지기 수사 가브; 사라짐: 한낮의 파수 수사 ×3; 사라짐: 한낮의 수사 ×3; 사라짐: 숙사 지기 수사; 나타남: 저녁을 보는 수사 ×2 |
| [`nh_mirrors_bright`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_bright) | 사라짐: 사냥꾼 게르트; 나타남: 사냥꾼 게르트; 사라짐: 처마지기 노나; 나타남: 처마지기 노나 |
| [`nh_mirrors_dark`](../10_World_State_and_Flags/flags_klmn.md#nh_mirrors_dark) | 나타남: 사냥꾼 게르트; 나타남: 처마지기 노나; 사라짐: 옛 원장 에드빈; 나타남: 원장 에드빈; 사라짐: 문지기 수사 가브; 사라짐: 한낮의 파수 수사 ×3; 사라짐: 한낮의 수사; 나타남: 저녁을 보는 수사 ×2 |
| [`nh_monks_told`](../10_World_State_and_Flags/flags_klmn.md#nh_monks_told) | 사라짐: 숙사 지기 수사; 사라짐: 한낮의 파수 수사 ×2; 사라짐: 한낮의 수사 |
| [`nh_wyvern_left`](../10_World_State_and_Flags/flags_klmn.md#nh_wyvern_left) | 사라짐: 벼랑의 푸른 어미 ×2 |
| [`nh_yol_burned`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_burned) | 사라짐: 욜 하른 |
| [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) | 나타남: 욜 하른; 사라짐: 욜 하른 |
| [`nh_yuni_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yuni_free) | 나타남: 견습 수사 유니; 사라짐: 견습 수사 유니 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [nh_edwin](../04_Dialogue_Database/nh_edwin.md) | 의 옛 원장 에드빈에게 말 걸기(칸 182,60) — 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) |
| 대화 | [nh_edwin_after](../04_Dialogue_Database/nh_edwin_after.md) | 의 원장 에드빈에게 말 걸기(칸 40,30) — `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`) |
| 대화 | [nh_edwin_noon](../04_Dialogue_Database/nh_edwin_noon.md) | 의 옛 원장 에드빈에게 말 걸기(칸 172,37) — `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) |
| 대화 | [nh_gav](../04_Dialogue_Database/nh_gav.md) | 의 문지기 수사 가브에게 말 걸기(칸 38,50) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); 구역 진입:  구역 「무너진 아랫계단」(`broken_stairs`) · 필요한 인물 `gav` — 꺼짐(`nh_gate_open`) |
| 대화 | [nh_gert](../04_Dialogue_Database/nh_gert.md) | 의 사냥꾼 게르트에게 말 걸기(칸 50,69) — 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`); 의 사냥꾼 게르트에게 말 걸기(칸 50,69) — `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`) |
| 대화 | [nh_harun](../04_Dialogue_Database/nh_harun.md) | 의 원장 하룬 벨에게 말 걸기(칸 174,35) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`); 구역 진입:  구역 「정오의 방」(`noon_room`) · 필요한 인물 `abbot_harun` — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_harun_kept`) |
| 대화 | [nh_hesta](../04_Dialogue_Database/nh_hesta.md) | 의 헤스타 하른에게 말 걸기(칸 45,66) — 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`) |
| 대화 | [nh_monk](../04_Dialogue_Database/nh_monk.md) | 의 한낮의 파수 수사에게 말 걸기(칸 35,50) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); 의 한낮의 파수 수사에게 말 걸기(칸 41,50) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); 의 한낮의 파수 수사에게 말 걸기(칸 36,48) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); 의 한낮의 수사에게 말 걸기(칸 42,47) — 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`); 의 한낮의 수사에게 말 걸기(칸 35,17) — 꺼짐(`nh_mirror_broken`); 의 한낮의 수사에게 말 걸기(칸 47,19) — 꺼짐(`nh_mirror_broken`); 의 숙사 지기 수사에게 말 걸기(칸 172,7) — 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`); 의 저녁을 보는 수사에게 말 걸기(칸 41,43) — (`nh_mirrors_dark` 또는 `nh_mirror_broken`); 의 저녁을 보는 수사에게 말 걸기(칸 37,41) — (`nh_mirrors_dark` 또는 `nh_mirror_broken`) |
| 대화 | [nh_nona](../04_Dialogue_Database/nh_nona.md) | 의 처마지기 노나에게 말 걸기(칸 33,68) — 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`); 의 처마지기 노나에게 말 걸기(칸 33,68) — `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`) |
| 대화 | [nh_wyvern](../04_Dialogue_Database/nh_wyvern.md) | 의 벼랑의 푸른 어미에게 말 걸기(칸 67,31) — 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`); 구역 진입:  구역 「와이번 둥지」(`wyvern_nest`) · 필요한 인물 `wyvern_mother` — 꺼짐(`nh_wyvern_slain`) 그리고 꺼짐(`nh_wyvern_left`) |
| 대화 | [nh_yol](../04_Dialogue_Database/nh_yol.md) | 의 욜 하른에게 말 걸기(칸 46,67) — `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`); 의 욜 하른에게 말 걸기(칸 182,9) — 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`) |
| 대화 | [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | 의 견습 수사 유니에게 말 걸기(칸 35,70) — `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`); 의 견습 수사 유니에게 말 걸기(칸 180,8) — 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) |
| 대화 | [st_abbot_guard_a](../04_Dialogue_Database/st_abbot_guard_a.md) | 의 한낮의 파수 수사에게 말 걸기(칸 171,32) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| 대화 | [st_abbot_guard_b](../04_Dialogue_Database/st_abbot_guard_b.md) | 의 한낮의 파수 수사에게 말 걸기(칸 177,32) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| 대화 | [st_abbot_guard_c](../04_Dialogue_Database/st_abbot_guard_c.md) | 의 한낮의 수사에게 말 걸기(칸 168,37) — 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| 컷신 | [noonhold_arrive](../06_Event_Database/cutscenes.md#noonhold_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [사라진 순례자](../05_Quest_Database/sq_pilgrims.md) | 퀘스트 단계 ash, 퀘스트 단계 dead_hesta (실패), 퀘스트 단계 lied (완료), 퀘스트 단계 register, 퀘스트 단계 reunited (완료), 퀘스트 단계 shoes, 퀘스트 단계 told, 퀘스트 단계 told_truth (완료), 퀘스트 단계 truth, 퀘스트 단계 yol, 퀘스트 단계 yol_free, 퀘스트 단계 yuni, 퀘스트 시작 |
| [두 원장](../05_Quest_Database/sq_two_abbots.md) | 퀘스트 단계 bright (완료), 퀘스트 단계 broken (완료), 퀘스트 단계 choose, 퀘스트 단계 dark (완료), 퀘스트 단계 edwin, 퀘스트 단계 sermon, 퀘스트 단계 slain, 퀘스트 단계 yielded, 퀘스트 시작 |
| [벼랑의 그림자](../05_Quest_Database/sq_wyvern.md) | 퀘스트 단계 bait, 퀘스트 단계 egg, 퀘스트 단계 left (완료), 퀘스트 단계 lured, 퀘스트 단계 slain_bait (완료), 퀘스트 단계 slain_nest (완료), 퀘스트 단계 stolen, 퀘스트 단계 trail, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 사냥꾼 게르트 `gert` — 조건: 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 저녁을 보는 수사 2명(총 ×2)<br>품·시체 — 옛 원장 에드빈 2명(총 ×2)<br>품·시체 — 원장 에드빈 `edwin_court` — 조건: `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`)<br>품·시체 — 사냥꾼 게르트 2명(총 ×2)<br>품·시체 — 헤스타 하른 `hesta` — 조건: 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`)<br>품·시체 — 처마지기 노나 2명(총 ×2)<br>품·시체 — 욜 하른 2명(총 ×2)<br>품·시체 — 견습 수사 유니 2명(총 ×2) |
| [궁정 스위트 와인](../07_Item_and_Equipment_Database/item_food.md#sweet_court_wine) | 품·시체 — 옛 원장 에드빈 `edwin` — 조건: 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `nh_lions_crate` ×49<br>물체·상자 `nh_scorpion_crate` ×57<br>물체·상자 `noon_coffer` ×70<br>물체·상자 `gorge_crate` ×9<br>물체·상자 `ledge_chest`(잠김 DC 15) ×38<br>물체·상자 `shelf_crate` ×13<br>물체·상자 `eaves_crate` ×8<br>물체·상자 `nave_pantry` ×14<br>물체·상자 `dorm_crate` ×11<br>물체·상자 `cellar_chest`(잠김 DC 15) ×52<br>시체 — 한낮의 파수 수사 `abbot_guard_1` ×7 — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>시체 — 한낮의 수사 `abbot_guard_2` ×6 — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>시체 — 원장 하룬 벨 `abbot_harun` ×4 — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`)<br>품·시체 — 숙사 지기 수사 `dorm_monk` ×7 — 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`)<br>품·시체 — 저녁을 보는 수사 2명(총 ×18)<br>품·시체 — 옛 원장 에드빈 2명(총 ×15)<br>품·시체 — 원장 에드빈 `edwin_court` ×3 — 조건: `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`)<br>품·시체 — 한낮의 파수 수사 3명(총 ×23)<br>품·시체 — 한낮의 수사 3명(총 ×19)<br>품·시체 — 문지기 수사 가브 `gav` ×7 — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)<br>품·시체 — 사냥꾼 게르트 2명(총 ×4)<br>품·시체 — 헤스타 하른 `hesta` — 조건: 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`)<br>품·시체 — 처마지기 노나 2명(총 ×5)<br>품·시체 — 욜 하른 2명(총 ×7)<br>품·시체 — 견습 수사 유니 2명(총 ×12) |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 시체 — 한낮의 파수 수사 2명(총 ×2)<br>시체 — 한낮의 수사 `abbot_guard_2` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `gorge_crate` |
| [깨끗한 붕대](../07_Item_and_Equipment_Database/item_misc.md#bandage) | 시체 — 재가 된 순례자 `cellar_ash_1` |
| [깨진 정오](../07_Item_and_Equipment_Database/magic_weapons.md#shard_of_noon) | 대화 [nh_edwin_noon/smash](../04_Dialogue_Database/nh_edwin_noon.md#node-smash) 선택지 1 |
| [날개의 부적](../07_Item_and_Equipment_Database/magic_accessories.md#wing_charm) | 대화 [nh_wyvern/calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) 선택지 1 |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 한낮의 수사 `abbot_guard_2` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>품·시체 — 욜 하른 `yol_eaves` — 조건: `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`) |
| [달걀](../07_Item_and_Equipment_Database/item_food.md#chicken_egg) | 품·시체 — 한낮의 파수 수사 `gate_warden_1` — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 품·시체 — 한낮의 파수 수사 `gate_warden_2` — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)<br>시체 — 벼랑의 푸른 어미 `wyvern_baited` — 조건: `nh_bait_set` 그리고 꺼짐(`nh_wyvern_left`) |
| [딱딱해진 빵](../07_Item_and_Equipment_Database/item_food.md#stale_bread) | 품·시체 — 문지기 수사 가브 `gav` — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 품·시체 — 견습 수사 유니 `yuni_cell` — 조건: 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 품·시체 — 옛 원장 에드빈 `edwin_noon` — 조건: `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`) |
| [매운 돼지고기 소시지](../07_Item_and_Equipment_Database/item_food.md#spicy_pork_sausage) | 품·시체 — 저녁을 보는 수사 `dusk_monk_1` — 조건: (`nh_mirrors_dark` 또는 `nh_mirror_broken`)<br>품·시체 — 견습 수사 유니 `yuni_cell` — 조건: 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 시체 — 한낮의 수사 `abbot_guard_2` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>품·시체 — 한낮의 수사 3명(총 ×3) |
| [배](../07_Item_and_Equipment_Database/item_food.md#pear) | 시체 — 한낮의 수사 `abbot_guard_2` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `gorge_crate`<br>물체·상자 `shelf_crate`<br>물체·상자 `dorm_crate` |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 품·시체 — 처마지기 노나 `nona_back` — 조건: `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_nona`)<br>품·시체 — 견습 수사 유니 `yuni_eaves` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 재가 된 순례자 `cellar_ash_1` ×2<br>증원 시체 — 재가 된 순례자(조우 `nh_gorge`) |
| [비스킷](../07_Item_and_Equipment_Database/item_food.md#biscuit) | 품·시체 — 한낮의 수사 `nave_monk_1` — 조건: 꺼짐(`nh_mirror_broken`) |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 원장 에드빈 `edwin_court` — 조건: `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`)<br>품·시체 — 옛 원장 에드빈 `edwin_noon` — 조건: `nh_edwin_free` 그리고 `nh_harun_down` 그리고 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`dead_edwin_sorel`)<br>품·시체 — 욜 하른 `yol_cell` — 조건: 꺼짐(`nh_yol_free`) 그리고 꺼짐(`nh_yol_burned`) 그리고 꺼짐(`dead_yol_harn`)<br>품·시체 — 견습 수사 유니 `yuni_cell` — 조건: 꺼짐(`nh_yuni_free`) 그리고 꺼짐(`dead_nh_yuni`) |
| [사뿐한 낙하의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_drifting_descent) | 이름 있는 전리품 — 벼랑의 푸른 어미 `wyvern_mother` — 조건: 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) |
| [생 스테이크](../07_Item_and_Equipment_Database/item_food.md#raw_steak) | 물체·상자 `nh_lions_crate` ×2 |
| [생선 머리](../07_Item_and_Equipment_Database/item_food.md#fish_head) | 시체 — 한낮의 파수 수사 `abbot_guard_0` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `nave_pantry`<br>시체 — 한낮의 파수 수사 `abbot_guard_0` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>품·시체 — 숙사 지기 수사 `dorm_monk` — 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`)<br>품·시체 — 저녁을 보는 수사 2명(총 ×2)<br>품·시체 — 한낮의 파수 수사 `gate_warden_2` — 조건: 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`)<br>품·시체 — 한낮의 수사 `nave_monk_0` — 조건: 꺼짐(`nh_mirror_broken`) |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 품·시체 — 옛 원장 에드빈 `edwin` — 조건: 꺼짐(`nh_edwin_free`) 그리고 꺼짐(`dead_edwin_sorel`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 재가 된 순례자 4명(총 ×4) |
| [시큼한 빵](../07_Item_and_Equipment_Database/item_food.md#sourdough_bread) | 품·시체 — 저녁을 보는 수사 `dusk_monk_0` — 조건: (`nh_mirrors_dark` 또는 `nh_mirror_broken`) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) |
| [엄한 심판자의 가면](../07_Item_and_Equipment_Database/magic_accessories.md#stern_judges_mask) | 이름 있는 전리품 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) |
| [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) | 물체·상자 `nh_lions_crate` |
| [와이번의 목깃](../07_Item_and_Equipment_Database/item_material.md#wyvern_plume) | 시체 — 벼랑의 푸른 어미 2명(총 ×2) |
| [완두콩 수프](../07_Item_and_Equipment_Database/item_food.md#split_pea_soup) | 시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| [원장의 볕 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#abbots_sun_gloves) | 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1<br>대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1 |
| [육척봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#quarterstaff) | 물체·상자 `nh_scorpion_crate` |
| [으깬 감자](../07_Item_and_Equipment_Database/item_food.md#mashed_potatoes) | 품·시체 — 한낮의 수사 `nave_monk_0` — 조건: 꺼짐(`nh_mirror_broken`) |
| [재 유리구슬](../07_Item_and_Equipment_Database/item_gear.md#ash_glass_beads) | 물체·상자 `cellar_chest`(잠김 DC 15)<br>대화 [nh_hesta/truth](../04_Dialogue_Database/nh_hesta.md#node-truth) 선택지 1 |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 시체 — 한낮의 파수 수사 `abbot_guard_0` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`)<br>품·시체 — 저녁을 보는 수사 `dusk_monk_0` — 조건: (`nh_mirrors_dark` 또는 `nh_mirror_broken`)<br>품·시체 — 한낮의 수사 `nave_monk_1` — 조건: 꺼짐(`nh_mirror_broken`) |
| [저녁밥 전곤](../07_Item_and_Equipment_Database/magic_weapons.md#supper_mace) | 대화 [nh_edwin_noon/cover](../04_Dialogue_Database/nh_edwin_noon.md#node-cover) 선택지 1 |
| [정오의 연고](../07_Item_and_Equipment_Database/item_potion.md#noon_salve) | 물체·상자 `noon_coffer` ×2<br>물체·상자 `ledge_chest`(잠김 DC 15)<br>대화 [nh_yuni/eaves](../04_Dialogue_Database/nh_yuni.md#node-eaves) 선택지 1 ×2 |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 품·시체 — 사냥꾼 게르트 `gert_back` — 조건: `nh_mirrors_bright` 그리고 (`nh_mirrors_dark` 또는 `nh_mirror_broken`) 그리고 꺼짐(`dead_nh_gert`) |
| [주문 두루마리: 냉기 분사](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cone_of_cold) | 시체 — 벼랑의 푸른 어미 `wyvern_mother` — 조건: 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`) |
| [주문 두루마리: 독 광선](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ray_of_sickness) | 시체 — 한낮의 파수 수사 `abbot_guard_0` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) |
| [주문 두루마리: 성역](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sanctuary) | 시체 — 재가 되라고 말하던 이 `gorge_ash_3` |
| [쥐 꼬치 튀김](../07_Item_and_Equipment_Database/item_food.md#fried_rat_skewer) | 시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 벼랑의 푸른 어미 2명(총 ×5) |
| [채소 수프](../07_Item_and_Equipment_Database/item_food.md#vegetable_soup) | 품·시체 — 숙사 지기 수사 `dorm_monk` — 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`) |
| [천 계단 샌들](../07_Item_and_Equipment_Database/magic_accessories.md#thousand_step_sandals) | 대화 [nh_hesta/home](../04_Dialogue_Database/nh_hesta.md#node-home) 선택지 1 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `ledge_chest`(잠김 DC 15)<br>물체·상자 `dorm_crate`<br>물체·상자 `cellar_chest`(잠김 DC 15)<br>대화 [nh_gert/left](../04_Dialogue_Database/nh_gert.md#node-left) 선택지 1 ×2 |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>시체 — 재가 되라고 말하던 이 `gorge_ash_3`<br>품·시체 — 처마지기 노나 `nona` — 조건: 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`) |
| [푸른 비늘 망토](../07_Item_and_Equipment_Database/magic_accessories.md#blue_scale_cloak) | 대화 [nh_gert/slain](../04_Dialogue_Database/nh_gert.md#node-slain) 선택지 1 |
| [한낮 유리](../07_Item_and_Equipment_Database/item_material.md#noon_glass) | 함정 `cellar_noon_glass` 해체(DC 15) ×3<br>시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>시체 — 재가 된 순례자 `cellar_ash_1`<br>시체 — 재가 되라고 말하던 이 `gorge_ash_3`<br>증원 시체 — 재가 된 순례자(조우 `nh_gorge`) |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 물체·상자 `nh_scorpion_crate` ×2<br>대화 [nh_gert/left](../04_Dialogue_Database/nh_gert.md#node-left) 선택지 1 |
| [해를 세 든 렌즈](../07_Item_and_Equipment_Database/magic_accessories.md#noon_lens) | 물체·상자 `noon_coffer` |
| [햇살 멜론 반쪽](../07_Item_and_Equipment_Database/item_food.md#sunmelon_half) | 품·시체 — 원장 에드빈 `edwin_court` — 조건: `nh_mirrors_dark` 그리고 꺼짐(`dead_edwin_sorel`) |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 한낮의 파수 수사 `abbot_guard_1` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`)<br>품·시체 — 숙사 지기 수사 `dorm_monk` — 조건: 꺼짐(`nh_mirror_broken`) 그리고 꺼짐(`nh_monks_told`) |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 헤스타 하른 `hesta` — 조건: 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`) |
| [희미한 빛의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_pale_glow) | 정해진 상자 `ledge_chest` |
| [흰 버섯](../07_Item_and_Equipment_Database/item_food.md#white_mushroom) | 시체 — 재가 되라고 말하던 이 `gorge_ash_3` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `eaves_crate` ×2<br>물체·상자 `nave_pantry` ×3<br>품·시체 — 사냥꾼 게르트 `gert` — 조건: 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_gert`)<br>품·시체 — 헤스타 하른 `hesta` — 조건: 꺼짐(`nh_hesta_lie`) 그리고 꺼짐(`dead_hesta_harn`)<br>품·시체 — 처마지기 노나 `nona` — 조건: 꺼짐(`nh_mirrors_bright`) 그리고 꺼짐(`dead_nh_nona`)<br>품·시체 — 욜 하른 `yol_eaves` — 조건: `nh_yol_free` 그리고 꺼짐(`dead_yol_harn`)<br>품·시체 — 견습 수사 유니 `yuni_eaves` — 조건: `nh_yuni_free` 그리고 꺼짐(`dead_nh_yuni`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_noonhold_14 | 꺼짐(`nh_mirrors_dark`) | 처마지기 노나: 나으러 간 사람 신발이 또 하나 늘었어요.<br>헤스타 하른: 세지 마세요. 세면 많아져요. |
| 마을 사람 말 | gossip_noonhold_15 | `nh_mirrors_dark` | 헤스타 하른: 그늘이 이렇게 시원했나요?<br>처마지기 노나: 그늘은 그대로예요. 우리가 뜨거웠지. |
