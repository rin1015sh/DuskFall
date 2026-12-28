# 바르탄 영지 (vartan_march)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Vartan March |
| 상태 | **구현 완료** |
| 위치 | 1막 |
| 크기 | 287×140칸(층·굴 자리 포함, 바깥 160×140) |
| 권장 레벨 | 4(진행표 레벨 4, 경험치 배율 4.8) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/vartan_march.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 1막 5절(160×140): 경계 앞 바르탄 영지. 남서 들머리(언덕길) → 피난민 캠프(천막 30여·장례 천막·배급대·우물) → 서쪽 저녁의 집 출장소 → 북쪽 장원(높이 3 언덕·돌담·정문·하인 문·북쪽 담 틈·2층 서고·지하 창고) → 북동 광산 입구 → 동쪽 바위 능선(높이 4)의 동문 협로 = 헌납 집결지(경계로 가는 유일한 길) → 버려진 초소(등잔·호박 망령) → 황혼 경계(빛의 벽). 장원은 무단 침입 구역(private_zones — 레오닉 동행이면 허락). |

## 배치도

![바르탄 영지 배치도](images/vartan_march.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 언덕길로 [2, 136] | [언덕길](../02_World_and_Maps/ember_road.md) | `vartan_entry` | 조건 없음(항상) | `data/maps/vartan_march.json:477` |
| 대화로 넘어감 | [호박 평원](../02_World_and_Maps/amber_fields.md) | `border_entry` | 대화 `border_threshold/cross`에 도착 | `data/dialogues/border_threshold.json:82` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md) | 바르탄 영지로 | 조건 없음(항상) |

## 안의 장소

### 깃발 없는 부대

`vm_deserters` · 구역 · `data/maps/vartan_march.json:484`

- 적: 고블린 졸개 ×3; 홉고블린 대장 ×1
- 살펴볼 것: 접어 둔 깃발(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`vm_deserters_chest`)
- 사건: 조우 `vm_deserters`

### 하얀 나무들

`vm_webs` · 구역 · `data/maps/vartan_march.json:485`

- 적: 거대 거미 ×1; 거미사람 ×2
- 살펴볼 것: 거미줄에 싸인 새집(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vm_webs_crate`)
- 사건: 조우 `vm_webs`

### 파헤쳐진 묘

`vm_graves` · 구역 · `data/maps/vartan_march.json:486`

- 적: 가스트 ×1; 오우거 좀비 ×1
- 살펴볼 것: 안에서 열린 관(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`vm_graves_chest`)
- 사건: 조우 `vm_graves`

### 단추가 떨어진 길

`vm_werewolf` · 구역 · `data/maps/vartan_march.json:487`

- 적: 다이어 울프 ×1; 늑대인간 ×1
- 살펴볼 것: 찢어진 외투(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vm_werewolf_crate`)
- 사건: 조우 `vm_werewolf`

### 곡식 훔치는 자들

`vm_wererats` · 구역 · `data/maps/vartan_march.json:488`

- 적: 큰쥐 ×3; 쥐인간 ×2
- 살펴볼 것: 자루마다 적힌 이름(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`vm_wererats_chest`)
- 사건: 조우 `vm_wererats`

### 말이 사라지는 풀밭

`vm_griffons` · 구역 · `data/maps/vartan_march.json:489`

- 적: 그리폰 ×2
- 살펴볼 것: 편자 다섯 개(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vm_griffons_crate`)
- 사건: 조우 `vm_griffons`

### 꺼진 밭고랑

`vm_ankheg` · 구역 · `data/maps/vartan_march.json:490`

- 적: 땅굴벌레 ×2
- 살펴볼 것: 녹은 쟁기날(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vm_ankheg_crate`)
- 사건: 조우 `vm_ankheg`

### 저녁을 부르는 모임

`vm_cult` · 구역 · `data/maps/vartan_march.json:491`

- 적: 광신도 지도자 ×1; 광신도 ×4
- 살펴볼 것: 땅에 그은 원(생존 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`vm_cult_chest`)
- 사건: 조우 `vm_cult`

### (이름 없는 구역 old_well)

`old_well` · 구역 · `data/maps/vartan_march.json:492`

- 사건: 대화 [sq_well](../04_Dialogue_Database/sq_well.md)

### (이름 없는 구역 camp_night)

`camp_night` · 구역 · `data/maps/vartan_march.json:482`

- 적: 늘어진 그림자 ×3 (`vm_night_raid`); 호박 망령 ×1 (`vm_night_raid`)
- 사건: 조우 `vm_camp_night`

### 피난민 캠프

`camp` · 구역 · 이동 지점 피난민 캠프, 캠프 동문 · `data/maps/vartan_march.json:494`

- 사람: [로완](../03_NPC_Database/vartan_march__rowan_boy.md) (`wl_out`); [간장독 할머니](../03_NPC_Database/denna.md); [하다](../03_NPC_Database/vartan_march__hada.md) (`tc_rebels_free`); [오빈](../03_NPC_Database/vartan_march__obin.md) (`tc_rebels_free`); [젠트](../03_NPC_Database/vartan_march__jent.md) (`tc_rebels_free`); [레오닉 바르탄](../03_NPC_Database/leonic.md) (꺼짐(`leonic_recruited`)); [과부 이다](../03_NPC_Database/ida.md); [티스 마르로우](../03_NPC_Database/tis.md) (꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`)); [보르스 데일](../03_NPC_Database/bors.md) (꺼짐(`torvan_captain_killed`)); [미오의 어머니](../03_NPC_Database/mio_mother.md); [토르방 하르크](../03_NPC_Database/torvan.md) (꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`)); [브루나 오스케](../03_NPC_Database/bruna.md) (꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`)); [피난민](../03_NPC_Database/vartan_march__refugee_0.md); [피난민](../03_NPC_Database/vartan_march__refugee_1.md); [피난민](../03_NPC_Database/vartan_march__refugee_2.md); [피난민](../03_NPC_Database/vartan_march__refugee_3.md); [피난민](../03_NPC_Database/vartan_march__refugee_4.md); [피난민](../03_NPC_Database/vartan_march__refugee_5.md); [피난민](../03_NPC_Database/vartan_march__refugee_6.md); [피난민](../03_NPC_Database/vartan_march__refugee_7.md)
- 적: 늘어진 그림자 ×3 (`vm_night_raid`); 호박 망령 ×1 (`vm_night_raid`)
- 살펴볼 것: 아이들 그림(통찰 DC 8), 피난민 명단(조사 DC 10)
- 물체·장치: 상자·담긴 물건 3개(`camp_crock`, `ration_sacks`, `camp_medicine`); 장치 1개(`cistern_tap`); 쏟아지는 통 2개(`camp_water_a`, `camp_water_b`)

### 저녁의 집 출장소

`outpost` · 구역 · 이동 지점 저녁의 집 출장소 · `data/maps/vartan_march.json:471`

- 사람: [오렐 수사](../03_NPC_Database/orel.md); [저녁의 집 수사](../03_NPC_Database/vartan_march__house_monk.md)

### 바르탄 장원

`manor` · 구역 · `data/maps/vartan_march.json:496`

- 사람: [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_2.md); [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_3.md); [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_4.md); [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md); [오르소 케인](../03_NPC_Database/orso.md) (`act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`))
- 살펴볼 것: 영주의 장부(조사 DC 14), 맨 아래 서랍(조사 DC 5), 마구간 건초(감지 DC 15), 영주 일가 초상(역사 DC 12), 빈 방(조사 DC 10), 값이 매겨진 살림(역사 DC 10)
- 물체·장치: 문 1개(`manor_door`); 문(잠김) 1개(`cellar_door`); 상자·담긴 물건(잠김) 3개(`relic_chest`, `manor_strongbox`, `east_wing_chest`); 떨어뜨릴 수 있는 물체 1개(`hall_chandelier`); 쏟아지는 통 2개(`kitchen_oil_a`, `kitchen_oil_b`); 상자·담긴 물건 1개(`manor_linen`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 천장 뚜껑문으로 올라가기 🔒; 위층으로 올라가기; 위층으로 올라가기
- 사건: 조우 `vm_manor`

### (이름 없는 구역 relic_vault)

`relic_vault` · 구역 · `data/maps/vartan_march.json:497`

- 사건: 대화 [orso_relics](../04_Dialogue_Database/orso_relics.md)

### 바르탄 광산

`mine` · 구역 · `data/maps/vartan_march.json:498`

- 사람: [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md) (`goblins_sold`); [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_1.md) (`goblins_sold`); [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_2.md) (`goblins_sold`)
- 살펴볼 것: 사슬에 묶인 회색귀(통찰 DC 8), 갱도 벽 눈금(조사 DC 12)
- 물체·장치: 터지는 물체 3개(`mine_keg_0`, `mine_keg_1`, `mine_keg_2`); 떨어뜨릴 수 있는 물체 1개(`mine_bucket`)
- 드나드는 길: 갱도로 들어가기

### (이름 없는 구역 tithe_gate)

`tithe_gate` · 구역 · `data/maps/vartan_march.json:499`

- 사람: [오드릭 바르탄](../03_NPC_Database/odric.md) (꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)); [이렌 콜](../03_NPC_Database/iren.md) (꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`)); [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md) (꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)); [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md) 2명 (꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)); [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md) 2명 (꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)); [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md) 2명 (꺼짐(`act1_refugees_given`)); [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md) 2명 (꺼짐(`act1_refugees_given`)); [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md) 2명 (꺼짐(`act1_refugees_given`)); [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md) 2명 (꺼짐(`act1_refugees_given`)); [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md) 2명 (꺼짐(`act1_refugees_given`)); [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md) 2명 (꺼짐(`act1_refugees_given`))
- 살펴볼 것: 묶인 줄(북쪽)(손재주 DC 12), 묶인 줄(가운데)(손재주 DC 12), 묶인 줄(남쪽)(손재주 DC 12), 능선 위 괸 바위(감지 DC 12)
- 물체·장치: 쏟아지는 통 3개(`tithe_oil_a`, `tithe_oil_b`, `tithe_oil_c`); 굴릴 수 있는 바위 1개(`gate_boulder_s`); 부수면 일이 생기는 물체 1개(`gate_wedge_s`)
- 함정: `gate_trip_a`, `gate_trip_b`
- 사건: 대화 [tithe_night](../04_Dialogue_Database/tithe_night.md); 컷신 `vartan_tithe`([바르탄 영지](../02_World_and_Maps/vartan_march.md)); 조우 `vm_tithe`

### 버려진 초소

`border_watch` · 구역 · `data/maps/vartan_march.json:500`

- 사람: [돌아오지 못한 말몰이](../03_NPC_Database/_groups.md#vartan_marchamber_wraith_2)
- 적: 호박 망령 ×2
- 살펴볼 것: 초소 일지(조사 DC 8), 초소 등잔(감지 DC 10)
- 물체·장치: 장치 1개(`watch_lamp_lever`); 상자·담긴 물건 2개(`watch_locker`, `watch_pack`)
- 사건: 조우 `vm_border_watch`

### 황혼 경계

`border` · 구역 · `data/maps/vartan_march.json:501`

- 살펴볼 것: 경계 앞 표지석(비전학 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`bf_quiver`)
- 사건: 대화 [border_threshold](../04_Dialogue_Database/border_threshold.md); 대화 [iren_convoy](../04_Dialogue_Database/iren_convoy.md); 컷신 `vartan_border`([바르탄 영지](../02_World_and_Maps/vartan_march.md))

### 바르탄 갱도

`mine_gallery` · 층·지하·굴 · 어두움 · `data/maps/vartan_march.json:502`

- 살펴볼 것: 캐다 만 벽(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`gallery_crate`); 상자·담긴 물건(잠김) 1개(`gallery_chest`)
- 드나드는 길: 갱도로 들어가기; 포도주 선반 뒤로 나가기

### 유리 온실

`greenhouse` · 구역 · `data/maps/vartan_march.json:503`

- 살펴볼 것: 유리 값 청구서(조사 DC 10)
- 드나드는 길: 온실 난로 굴로 내려가기

### 장원 2층

`vartan_manor_f2` · 층·지하·굴 · `data/maps/vartan_march.json:1`

- 숨은 문: `manor_hidden_room`
- 드나드는 길: 위층으로 올라가기

### 장원 지하

`vartan_manor_cellar` · 층·지하·굴 · 어두움 · `data/maps/vartan_march.json:1`

- 드나드는 길: 포도주 선반 뒤로 나가기; 온실 난로 굴로 내려가기; 위층으로 올라가기; 천장 뚜껑문으로 올라가기 🔒

### 서쪽 날개 2층

`manor_west_f2` · 층·지하·굴 · `data/maps/vartan_march.json:1`

- 살펴볼 것: 빈 방(조사 DC 10)
- 드나드는 길: 위층으로 올라가기

### 동쪽 날개 2층

`manor_east_f2` · 층·지하·굴 · `data/maps/vartan_march.json:1`

- 물체·장치: 상자·담긴 물건(잠김) 1개(`east_wing_chest`)
- 드나드는 길: 위층으로 올라가기

### 바르탄 장원 본채

`vartan_manor` · 건물 1층 · `data/maps/vartan_march.json:896`

도면 메모: 바르탄 장원 본채 — 지하(포도주·식료·무기·빨래·땔감), 1층(유물 보관실·계단 방·서재·홀·주방·집사 방·식당), 2층(숨은 방·영주 침실·도서실·복도·레오닉 방·응접실·하녀 방)

- 사람: [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md); [오르소 케인](../03_NPC_Database/orso.md) (`act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`))
- 살펴볼 것: 영주의 장부(조사 DC 14), 맨 아래 서랍(조사 DC 5), 영주 일가 초상(역사 DC 12)
- 물체·장치: 문 1개(`manor_door`); 문(잠김) 1개(`cellar_door`); 상자·담긴 물건(잠김) 2개(`relic_chest`, `manor_strongbox`); 떨어뜨릴 수 있는 물체 1개(`hall_chandelier`); 쏟아지는 통 2개(`kitchen_oil_a`, `kitchen_oil_b`); 상자·담긴 물건 1개(`manor_linen`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 천장 뚜껑문으로 올라가기 🔒

### 서쪽 날개

`manor_west` · 건물 1층 · `data/maps/vartan_march.json:1145`

도면 메모: 서쪽 날개 — 손님맞이 방. 앞에서 보이는 데만 꾸몄다

- 드나드는 길: 위층으로 올라가기

### 동쪽 날개

`manor_east` · 건물 1층 · `data/maps/vartan_march.json:1202`

도면 메모: 동쪽 날개 — 팔려고 덮어 둔 살림

- 살펴볼 것: 값이 매겨진 살림(역사 DC 10)
- 드나드는 길: 위층으로 올라가기

### 그 밖의 자리

`_outside` · 나머지

- 사람: [넬](../03_NPC_Database/vartan_march__manor_nell.md); [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_0.md); [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_1.md)
- 살펴볼 것: 기마상(역사 DC 13), 길가 제단(통찰 DC 12), 깃발 언덕(역사 DC 14), 쓰러진 방첨탑(운동 DC 13)
- 물체·장치: 상자·담긴 물건 2개(`denna_crock`, `bf_camp_pack`); 문(잠김) 1개(`servant_door`); 굴릴 수 있는 바위 1개(`gate_boulder_n`); 부수면 일이 생기는 물체 1개(`gate_wedge_n`); 상자·담긴 물건(잠김) 1개(`bf_plinth_chest`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [로완](../03_NPC_Database/vartan_march__rowan_boy.md) | 피난민 캠프 | 50,106 | refugees | `wl_out` | [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | `37` |
| [간장독 할머니](../03_NPC_Database/denna.md) | 피난민 캠프 | 48,106 | refugees | 항상 | [sq_denna](../04_Dialogue_Database/sq_denna.md) | `49` |
| [하다](../03_NPC_Database/vartan_march__hada.md) | 피난민 캠프 | 68,95 | refugees | `tc_rebels_free` | [hada_march](../04_Dialogue_Database/hada_march.md) | `60` |
| [오빈](../03_NPC_Database/vartan_march__obin.md) | 피난민 캠프 | 71,95 | refugees | `tc_rebels_free` | [st_obin_march](../04_Dialogue_Database/st_obin_march.md) | `72` |
| [젠트](../03_NPC_Database/vartan_march__jent.md) | 피난민 캠프 | 69,93 | refugees | `tc_rebels_free` | [st_jent_march](../04_Dialogue_Database/st_jent_march.md) | `84` |
| [넬](../03_NPC_Database/vartan_march__manor_nell.md) | 구역 밖 | 48,35 | vartan_kitchen | 항상 | [manor_servant](../04_Dialogue_Database/manor_servant.md) | `105` |
| [레오닉 바르탄](../03_NPC_Database/leonic.md) | 피난민 캠프 | 71,92 | — | 꺼짐(`leonic_recruited`) | [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) | `107` |
| [과부 이다](../03_NPC_Database/ida.md) | 피난민 캠프 | 58,104 | refugees | 항상 | [tis_ida](../04_Dialogue_Database/tis_ida.md) | `116` |
| [티스 마르로우](../03_NPC_Database/tis.md) | 피난민 캠프 | 59,105 | — | 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) | [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) | `127` |
| [보르스 데일](../03_NPC_Database/bors.md) | 피난민 캠프 | 49,101 | refugees | 꺼짐(`torvan_captain_killed`) | [torvan_bors](../04_Dialogue_Database/torvan_bors.md) | `136` |
| [미오의 어머니](../03_NPC_Database/mio_mother.md) | 피난민 캠프 | 62,87 | refugees | 항상 | [bruna_mio](../04_Dialogue_Database/bruna_mio.md) | `148` |
| [토르방 하르크](../03_NPC_Database/torvan.md) | 피난민 캠프 | 86,105 | — | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`) | [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) | `159` |
| [브루나 오스케](../03_NPC_Database/bruna.md) | 피난민 캠프 | 52,95 | — | 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`) | [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md) | `168` |
| [피난민](../03_NPC_Database/vartan_march__refugee_0.md) | 피난민 캠프 | 66,92 | refugees | 항상 | [st_refugee_0](../04_Dialogue_Database/st_refugee_0.md) | `176` |
| [피난민](../03_NPC_Database/vartan_march__refugee_1.md) | 피난민 캠프 | 74,93 | refugees | 항상 | [st_refugee_1](../04_Dialogue_Database/st_refugee_1.md) | `177` |
| [피난민](../03_NPC_Database/vartan_march__refugee_2.md) | 피난민 캠프 | 57,90 | refugees | 항상 | [st_refugee_2](../04_Dialogue_Database/st_refugee_2.md) | `178` |
| [피난민](../03_NPC_Database/vartan_march__refugee_3.md) | 피난민 캠프 | 80,95 | refugees | 항상 | [st_refugee_3](../04_Dialogue_Database/st_refugee_3.md) | `179` |
| [피난민](../03_NPC_Database/vartan_march__refugee_4.md) | 피난민 캠프 | 62,108 | refugees | 항상 | [st_refugee_4](../04_Dialogue_Database/st_refugee_4.md) | `180` |
| [피난민](../03_NPC_Database/vartan_march__refugee_5.md) | 피난민 캠프 | 88,88 | refugees | 항상 | [st_refugee_5](../04_Dialogue_Database/st_refugee_5.md) | `181` |
| [피난민](../03_NPC_Database/vartan_march__refugee_6.md) | 피난민 캠프 | 53,86 | refugees | 항상 | [st_refugee_6](../04_Dialogue_Database/st_refugee_6.md) | `182` |
| [피난민](../03_NPC_Database/vartan_march__refugee_7.md) | 피난민 캠프 | 77,112 | refugees | 항상 | [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) | `183` |
| [오렐 수사](../03_NPC_Database/orel.md) | 저녁의 집 출장소 | 24,70 | house | 항상 | [house_outpost](../04_Dialogue_Database/house_outpost.md) | `185` |
| [저녁의 집 수사](../03_NPC_Database/vartan_march__house_monk.md) | 저녁의 집 출장소 | 28,73 | house | 항상 | [st_march_monk](../04_Dialogue_Database/st_march_monk.md) | `196` |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_0.md) | 구역 밖 | 65,48 | vartan_manor | 항상 | [st_manor_guard_0](../04_Dialogue_Database/st_manor_guard_0.md) | `205` |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_1.md) | 구역 밖 | 71,48 | vartan_manor | 항상 | [st_manor_guard_1](../04_Dialogue_Database/st_manor_guard_1.md) | `206` |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_2.md) | 바르탄 장원 | 53,42 | vartan_manor | 항상 | [st_manor_guard_2](../04_Dialogue_Database/st_manor_guard_2.md) | `207` |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_3.md) | 바르탄 장원 | 84,30 | vartan_manor | 항상 | [st_manor_guard_3](../04_Dialogue_Database/st_manor_guard_3.md) | `208` |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_4.md) | 바르탄 장원 | 76,18 | vartan_manor | 항상 | [st_manor_guard_4](../04_Dialogue_Database/st_manor_guard_4.md) | `209` |
| [바르탄 병사](../03_NPC_Database/vartan_march__manor_guard_5.md) | 바르탄 장원 본채 | 64,34 | vartan_manor | 항상 | [st_manor_guard_5](../04_Dialogue_Database/st_manor_guard_5.md) | `210` |
| [오르소 케인](../03_NPC_Database/orso.md) | 바르탄 장원 본채 | 60,23 | — | `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`) | [recruit_orso](../04_Dialogue_Database/recruit_orso.md) | `212` |
| [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md) | 바르탄 광산 | 102,22 | greyears | `goblins_sold` | [st_greyear_0](../04_Dialogue_Database/st_greyear_0.md) | `221` |
| [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_1.md) | 바르탄 광산 | 100,21 | greyears | `goblins_sold` | [st_greyear_1](../04_Dialogue_Database/st_greyear_1.md) | `232` |
| [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_2.md) | 바르탄 광산 | 101,20 | greyears | `goblins_sold` | [st_greyear_2](../04_Dialogue_Database/st_greyear_2.md) | `243` |
| [오드릭 바르탄](../03_NPC_Database/odric.md) | (이름 없는 구역 `tithe_gate`) | 108,94 | vartan | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [tithe_night](../04_Dialogue_Database/tithe_night.md) | `254` |
| [이렌 콜](../03_NPC_Database/iren.md) | (이름 없는 구역 `tithe_gate`) | 110,97 | vartan | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`) | [iren_tithe](../04_Dialogue_Database/iren_tithe.md) | `271` |
| [저녁의 집 수사](../03_NPC_Database/vartan_march__tithe_monk_0.md) | (이름 없는 구역 `tithe_gate`) | 113,92 | vartan | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_monk](../04_Dialogue_Database/st_tithe_monk.md) | `282` |
| [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md) | (이름 없는 구역 `tithe_gate`) | 105,90 | vartan | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md) | `293` |
| [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md) | (이름 없는 구역 `tithe_gate`) | 105,98 | vartan | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_guard_b](../04_Dialogue_Database/st_tithe_guard_b.md) | `303` |
| [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_0.md) | (이름 없는 구역 `tithe_gate`) | 111,89 | vartan | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md) | `313` |
| [바르탄 병사](../03_NPC_Database/vartan_march__tithe_guard_1.md) | (이름 없는 구역 `tithe_gate`) | 111,100 | vartan | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | [st_tithe_guard_b](../04_Dialogue_Database/st_tithe_guard_b.md) | `323` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md) | (이름 없는 구역 `tithe_gate`) | 119,87 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_a](../04_Dialogue_Database/st_bound_a.md) | `333` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md) | (이름 없는 구역 `tithe_gate`) | 120,88 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_b](../04_Dialogue_Database/st_bound_b.md) | `344` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md) | (이름 없는 구역 `tithe_gate`) | 119,89 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_c](../04_Dialogue_Database/st_bound_c.md) | `355` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md) | (이름 없는 구역 `tithe_gate`) | 121,90 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_d](../04_Dialogue_Database/st_bound_d.md) | `366` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md) | (이름 없는 구역 `tithe_gate`) | 119,92 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_e](../04_Dialogue_Database/st_bound_e.md) | `377` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md) | (이름 없는 구역 `tithe_gate`) | 120,93 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_f](../04_Dialogue_Database/st_bound_f.md) | `388` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_5.md) | (이름 없는 구역 `tithe_gate`) | 121,95 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_f](../04_Dialogue_Database/st_bound_f.md) | `399` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_0.md) | (이름 없는 구역 `tithe_gate`) | 119,96 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_a](../04_Dialogue_Database/st_bound_a.md) | `410` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_1.md) | (이름 없는 구역 `tithe_gate`) | 120,98 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_b](../04_Dialogue_Database/st_bound_b.md) | `421` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_2.md) | (이름 없는 구역 `tithe_gate`) | 119,99 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_c](../04_Dialogue_Database/st_bound_c.md) | `432` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_3.md) | (이름 없는 구역 `tithe_gate`) | 121,100 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_d](../04_Dialogue_Database/st_bound_d.md) | `443` |
| [묶인 피난민](../03_NPC_Database/vartan_march__bound_refugee_4.md) | (이름 없는 구역 `tithe_gate`) | 120,101 | bound_refugees | 꺼짐(`act1_refugees_given`) | [st_bound_e](../04_Dialogue_Database/st_bound_e.md) | `454` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 깃발 없는 부대 | 고블린 졸개 (`goblin_minion`) | 3 | 항상 | — | `11` |
| 깃발 없는 부대 | 홉고블린 대장 (`hobgoblin_captain`) | 1 | 항상 | — | `14` |
| 하얀 나무들 | 거대 거미 (`giant_spider`) | 1 | 항상 | 매복 | `15` |
| 하얀 나무들 | 거미사람 (`ettercap`) | 2 | 항상 | 매복 | `16` |
| 파헤쳐진 묘 | 가스트 (`ghast`) | 1 | 항상 | — | `18` |
| 파헤쳐진 묘 | 오우거 좀비 (`ogre_zombie`) | 1 | 항상 | — | `19` |
| 단추가 떨어진 길 | 다이어 울프 (`dire_wolf`) | 1 | 항상 | — | `20` |
| 단추가 떨어진 길 | 늑대인간 (`werewolf`) | 1 | 항상 | — | `21` |
| 곡식 훔치는 자들 | 큰쥐 (`giant_rat`) | 3 | 항상 | — | `22` |
| 곡식 훔치는 자들 | 쥐인간 (`wererat`) | 2 | 항상 | — | `25` |
| 말이 사라지는 풀밭 | 그리폰 (`griffon`) | 2 | 항상 | — | `27` |
| 꺼진 밭고랑 | 땅굴벌레 (`ankheg`) | 2 | 항상 | — | `29` |
| 저녁을 부르는 모임 | 광신도 지도자 (`cultist_fanatic`) | 1 | 항상 | — | `31` |
| 저녁을 부르는 모임 | 광신도 (`cultist`) | 4 | 항상 | — | `32` |
| (이름 없는 구역 `camp_night`) | 늘어진 그림자 (`long_shadow`) | 3 | `vm_night_raid` | — | `101` |
| (이름 없는 구역 `camp_night`) | 호박 망령 (`amber_wraith`) | 1 | `vm_night_raid` | — | `104` |
| 버려진 초소 | 호박 망령 (`amber_wraith`) | 2 | 항상 | — | `464` |
| 버려진 초소 | [돌아오지 못한 말몰이](../03_NPC_Database/_groups.md#vartan_marchamber_wraith_2) (`ghoul`) | 1 | 항상 | — | `466` |

### 조우 덧붙임(증원·정예·전리품)

**vm_manor** 구역 「바르탄 장원」 `data/content/encounters.json:55`

- 어려운 난이도 정예 배율 {"hp": 1.3, "dmg": 1.6, "hit": 1}
- 2라운드 증원(난이도 normal 이상, `manor_guard_5`가 살아 있으면): 영지 경비 ×2, 바르탄 쇠뇌병 ×1 — 예고 「경비 하나가 마당 종을 칩니다. 그자를 쓰러뜨리지 않으면 숙소에서 더 뛰어옵니다」 → 「숙소에서 경비 셋이 뛰어옵니다」
- 4라운드 증원(난이도 hard 이상, `manor_guard_5`가 살아 있으면): 바르탄 쇠뇌병 ×1, 사제 시종 ×1 — 예고 「경비 하나가 마당 종을 칩니다. 그자를 쓰러뜨리지 않으면 숙소에서 더 뛰어옵니다」 → 「안채에서 경비와 수사가 나옵니다」
- 전리품: [파수꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#sentinel_shield) — `manor_guard_5`가 지님

**vm_tithe** 구역 「tithe_gate」 `data/content/encounters.json:62`

- 전리품: [스며드는 그늘의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlets_of_creeping_shade) — `tithe_guard_0`가 지님

**vm_camp_night** 구역 「camp_night」 `data/content/encounters.json:65`


**vm_border_watch** 구역 「버려진 초소」 `data/content/encounters.json:66`

- 어려운 난이도 정예 배율 {"hp": 1.2, "dmg": 1.4, "hit": 1}
- 2라운드 증원(난이도 normal 이상): 호박 망령 ×2 — 예고 「초소 밖에서 빈 고삐 끄는 소리가 다가옵니다」 → 「초소 밖에서 망령들이 걸어 들어옵니다」
- 3라운드 증원(난이도 hard 이상): 호박 망령 ×1 — 예고 「초소 밖에서 빈 고삐 끄는 소리가 다가옵니다」 → 「망령이 하나 더 문턱을 넘어옵니다」

**vm_cult** 구역 「저녁을 부르는 모임」 `data/content/regions/wild_encounters.json:17`


**vm_ankheg** 구역 「꺼진 밭고랑」 `data/content/regions/wild_more_encounters.json:77`


**vm_griffons** 구역 「말이 사라지는 풀밭」 `data/content/regions/wild_more_encounters.json:83`


**vm_wererats** 구역 「곡식 훔치는 자들」 `data/content/regions/wild_more_encounters.json:89`


**vm_werewolf** 구역 「단추가 떨어진 길」 `data/content/regions/wild_more_encounters.json:95`


**vm_graves** 구역 「파헤쳐진 묘」 `data/content/regions/wild_more_encounters.json:101`


**vm_webs** 구역 「하얀 나무들」 `data/content/regions/wild_more_encounters.json:107`


**vm_deserters** 구역 「깃발 없는 부대」 `data/content/regions/wild_more_encounters.json:113`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 깃발 없는 부대(`vm_deserters`), 하얀 나무들(`vm_webs`), 파헤쳐진 묘(`vm_graves`), 단추가 떨어진 길(`vm_werewolf`), 곡식 훔치는 자들(`vm_wererats`), 말이 사라지는 풀밭(`vm_griffons`), 꺼진 밭고랑(`vm_ankheg`), 저녁을 부르는 모임(`vm_cult`), 바르탄 장원(`manor`), (이름 없는 구역 `tithe_gate`)(`tithe_gate`), 버려진 초소(`border_watch`), (이름 없는 구역 `camp_night`)(`camp_night`)

## 살펴보기

**접어 둔 깃발** `vm_deserters_sign` — 감지 DC 12 · 칸 97,12 · 깃발 없는 부대 · `data/maps/vartan_march.json:555`

- 성공: 검은 손의 깃발을 네모반듯하게 접어 돌로 눌러 두었습니다. 버린 것도 아니고 든 것도 아닙니다.
- 실패: 접힌 천입니다.

**거미줄에 싸인 새집** `vm_webs_sign` — 감지 DC 12 · 칸 42,76 · 하얀 나무들 · `data/maps/vartan_march.json:556`

- 성공: 누가 매단 새집입니다. 새 대신 새끼 거미가 드나듭니다. 문 앞을 쓸어 둔 자국이 있습니다.
- 실패: 거미줄투성이입니다.

**안에서 열린 관** `vm_graves_sign` — 감지 DC 12 · 칸 76,76 · 파헤쳐진 묘 · `data/maps/vartan_march.json:557`

- 성공: 뚜껑의 못이 전부 바깥으로 휘었습니다. 안쪽 판자에는 손톱 자국이 줄지어 있는데, 날짜를 센 것 같습니다.
- 실패: 부서진 관입니다.

**찢어진 외투** `vm_werewolf_sign` — 감지 DC 12 · 칸 61,13 · 단추가 떨어진 길 · `data/maps/vartan_march.json:558`

- 성공: 솔기가 안에서 밖으로 터졌습니다. 주머니에 쪽지가 있습니다. 「보름에는 문을 잠가 줘. 내가 뭐라고 해도 열지 마.」
- 실패: 누가 버린 찢어진 외투입니다.

**자루마다 적힌 이름** `vm_wererats_sign` — 감지 DC 12 · 칸 47,12 · 곡식 훔치는 자들 · `data/maps/vartan_march.json:559`

- 성공: 훔친 곡식 자루마다 마을 이름이 적혀 있습니다. 자루 수를 센 글씨가 아주 꼼꼼합니다. 장부를 쓰던 사람 손입니다.
- 실패: 곡식 자루들입니다. 쥐 냄새가 납니다.

**편자 다섯 개** `vm_griffons_sign` — 감지 DC 12 · 칸 135,86 · 말이 사라지는 풀밭 · `data/maps/vartan_march.json:560`

- 성공: 편자 다섯 개가 한자리에 떨어져 있습니다. 높은 데서 떨어져 흙에 깊이 박혔습니다.
- 실패: 녹슨 편자들입니다.

**녹은 쟁기날** `vm_ankheg_sign` — 감지 DC 12 · 칸 135,108 · 꺼진 밭고랑 · `data/maps/vartan_march.json:561`

- 성공: 쇠가 엿처럼 흘렀습니다. 소는 멍에만 남았습니다. 구멍은 밭 밑으로 비스듬히 내려갑니다.
- 실패: 망가진 쟁기입니다.

**땅에 그은 원** `vm_cult_sign` — 생존 DC 10 · 칸 90,67 · 저녁을 부르는 모임 · `data/maps/vartan_march.json:562`

- 성공: 뗏장을 걷어 원을 그렸습니다. 한가운데 말뚝에는 물방울무늬 손수건이 묶여 있습니다. 오래 묶어 둔 것은 아닙니다.
- 실패: 누가 풀밭을 둥글게 벗겨 놓았습니다. 발자국이 너무 많아 몇이 다녀갔는지는 모르겠습니다.

**영주의 장부** `tithe_ledger` — 조사 DC 14 · 칸 76,25 · 바르탄 장원 본채 · `data/maps/vartan_march.json:562`

- 성공: 한 권만 책등이 유난히 닳아 있어 펼쳐 보니, 영주가 [red]사람[/red]을 센 장부입니다. 「[letter]바르탄 영지 — 올해의 헌납. 4년째: 72명. 경계 멈춤 확인. 저녁의 집 담 수사에게 인계. 5년째: 68명. 그중 아이 셋 — 수사가 아이는 받지 않겠다 함. 다른 마을로 보냄. … 11년째: 70명 예정. 잿개울 피난민으로 채울 것. 레오닉에게는 말하지 말 것. 그 애는 이걸로 경계가 멈춘 줄 안다. 그렇게 두는 게 낫다.[/letter]」 — 켜지는 태그 [`tithe_ledger_found`](../10_World_State_and_Flags/flags_stuv.md#tithe_ledger_found)
- 실패: 지붕 값, 종자 값, 말 먹이 값이 줄 맞춘 글씨로 끝없이 이어집니다. 한 권만 책등이 유난히 닳았습니다. 그런데 하필 복도에서 발소리가 납니다.

**맨 아래 서랍** `tithe_ledger_leonic` — 조사 DC 5 · 칸 74,26 · 바르탄 장원 본채 · 조건 [동행: leonic] 그리고 꺼짐(`tithe_ledger_found`) · `data/maps/vartan_march.json:562`

- 성공: 레오닉이 맨 아래 서랍을 엽니다. 「아버지는 중요한 건 늘 여기 두셨습니다.」 장부를 펴던 손이 멈추더니, 한 줄을 소리 내어 읽습니다. 「[tremble]…‘레오닉에게는 말하지 말 것.’[/tremble]」 — 켜지는 태그 [`tithe_ledger_found`](../10_World_State_and_Flags/flags_stuv.md#tithe_ledger_found)
- 실패: 레오닉이 맨 아래 서랍에서 장부를 꺼내 폅니다. 한 줄에서 눈이 멎고, 장부를 덮으려다 맙니다. 거기에는 이렇게 적혀 있습니다. 「레오닉에게는 말하지 말 것.」 — 켜지는 태그 [`tithe_ledger_found`](../10_World_State_and_Flags/flags_stuv.md#tithe_ledger_found)

**초소 일지** `watch_log` — 조사 DC 8 · 칸 140,44 · 버려진 초소 · `data/maps/vartan_march.json:562`

- 성공: 초소 일지에는 경비병이 그날 본 일이 적혀 있습니다. 「[letter]경계가 오늘 아침 이백 걸음 왔다. 대장은 영주님이 막으실 거라 했다. 점심때 멈췄다. 저녁에 동쪽 천막 사람들이 안 보였다. 대장은 묻지 말라 했다.[/letter]」
- 실패: 일지의 마지막 장이 호박빛으로 굳어 넘어가지 않습니다. '…묻지 말라'라는 말만 읽힙니다.

**초소 등잔** `watch_lamp_note` — 감지 DC 10 · 칸 135,49 · 버려진 초소 · `data/maps/vartan_march.json:562`

- 성공: 등잔 옆 지렛대에 손때가 짙은 것을 보니 자주 당기던 물건입니다. 그리고 굳은 경비병들은 모두 [gold]등잔 불빛이 닿지 않는 자리[/gold]에 서 있습니다.
- 실패: 등잔은 꺼졌고 옆에 지렛대가 있습니다. 굳은 경비병들은 다들 한쪽으로 치우쳐 서 있네요. 왜 하필 거기였을까요?

**묶인 줄(북쪽)** `rope_north` — 손재주 DC 12 · 칸 118,88 · (이름 없는 구역 `tithe_gate`) · 조건 꺼짐(`act1_refugees_given`) · `data/maps/vartan_march.json:562`

- 성공: 밧줄이 소리 없이 풀립니다. 묶여 있던 사람은 숨을 멈추고 있다가, 당신에게 고개를 끄덕입니다. — 켜지는 태그 [`rope_cut_north`](../10_World_State_and_Flags/flags_opqr.md#rope_cut_north)
- 실패: 매듭이 단단해서 풀리지 않습니다. 그러는 사이 경비 하나가 이쪽을 돌아봅니다.

**묶인 줄(가운데)** `rope_middle` — 손재주 DC 12 · 칸 118,94 · (이름 없는 구역 `tithe_gate`) · 조건 꺼짐(`act1_refugees_given`) · `data/maps/vartan_march.json:562`

- 성공: 밧줄이 풀립니다. 아이를 안은 여자가 소리 없이 줄 뒤로 물러섭니다. — 켜지는 태그 [`rope_cut_middle`](../10_World_State_and_Flags/flags_opqr.md#rope_cut_middle)
- 실패: 밧줄이 삐걱 소리를 냅니다. 그 소리를 들었는지 경비 하나가 이쪽으로 걸어옵니다.

**묶인 줄(남쪽)** `rope_south` — 손재주 DC 12 · 칸 118,100 · (이름 없는 구역 `tithe_gate`) · 조건 꺼짐(`act1_refugees_given`) · `data/maps/vartan_march.json:562`

- 성공: 마지막 매듭까지 풀렸습니다. 줄 끝에 있던 노인이 손목을 문지릅니다. — 켜지는 태그 [`rope_cut_south`](../10_World_State_and_Flags/flags_opqr.md#rope_cut_south)
- 실패: 매듭을 잡은 손이 미끄러집니다. 바로 그때 누군가 기침을 합니다.

**사슬에 묶인 회색귀** `chained_greyears` — 통찰 DC 8 · 칸 99,23 · 바르탄 광산 · 조건 `goblins_sold` · `data/maps/vartan_march.json:562`

- 성공: 사슬에 묶인 회색귀들은 모두 낯익은 얼굴인데, 아무도 당신을 보지 않습니다. 늙은 니브만이 고개를 들었다가 다시 숙입니다.
- 실패: 사슬 끄는 소리와 곡괭이 소리가 들립니다. 고개를 드는 사람이 없어 얼굴은 보이지 않습니다.

**경계 앞 표지석** `border_stone` — 비전학 DC 12 · 칸 151,92 · 황혼 경계 · `data/maps/vartan_march.json:562`

- 성공: 돌 위의 빛이 아주 천천히, 꼭 해가 지는 속도로 움직입니다. 저 너머 들판은 같은 저녁에 멈춰 있습니다.
- 실패: 돌이 따뜻합니다. 손을 대고 있으면 어디선가 저녁 냄새가 납니다.

**능선 위 괸 바위** `gate_boulders_look` — 감지 DC 12 · 칸 100,90 · (이름 없는 구역 `tithe_gate`) · `data/maps/vartan_march.json:562`

- 성공: 양쪽 능선 끝에 큰 바위를 쐐기로 괴어 놓았습니다. 아마 길을 막으려던 것 같습니다. 쐐기를 맞히면 바위가 굴러 내려와 협로를 쓸어 버릴 겁니다.
- 실패: 능선 양쪽에 바위가 솟아 있습니다. 산이 저 혼자 저렇게 짝을 맞춰 놓지는 않을 텐데요.

**갱도 벽 눈금** `mine_tally` — 조사 DC 12 · 칸 105,20 · 바르탄 광산 · `data/maps/vartan_march.json:562`

- 성공: 광부들은 갱도 벽에 하루에 하나씩 눈금을 그었습니다. 마지막 줄 옆에 글이 새겨져 있습니다. 「해가 안 진다 — 오늘도」
- 실패: 갱도 벽에 빗금이 빽빽한데, 수레를 센 것인지 날을 센 것인지 모르겠습니다. 끝에 글이 있지만 돌가루가 덮여 읽히지 않습니다.

**마구간 건초** `stable_hay` — 감지 DC 15 · 칸 55,20 · 바르탄 장원 · `data/maps/vartan_march.json:562`

- 성공: 건초 속에서 마부가 감춰 둔 주머니가 나옵니다. 영주 몰래 모은 돈과 함께 편지 한 장이 들어 있습니다. 「아이들은 보내지 마십시오.」 — 얻는 것 [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing), [말린 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#dried_sausage_links)
- 실패: 아무리 뒤져도 건초뿐입니다. 한쪽이 유난히 눌린 것을 보니, 누가 자주 앉아 쉬던 자리인가 봅니다.

**영주 일가 초상** `lord_portrait` — 역사 DC 12 · 칸 70,30 · 바르탄 장원 본채 · `data/maps/vartan_march.json:562`

- 성공: 젊은 오드릭과 아내, 어린 레오닉을 그린 초상입니다. 그런데 아내의 얼굴만 칼로 그어져 있습니다.
- 실패: 영주 일가의 초상인데 볕을 받아 번들거립니다. 이리저리 비켜서서 봐도 얼굴 하나가 끝내 보이지 않습니다.

**아이들 그림** `camp_drawings` — 통찰 DC 8 · 칸 74,108 · 피난민 캠프 · `data/maps/vartan_march.json:562`

- 성공: 분필로 그린 해 가운데에 사람이 둘 있는데, 하나는 누워 있고 하나는 손을 흔듭니다. 그림 옆에 아이가 쓴 글이 있습니다. 「엄마 돌아와」
- 실패: 바닥에 분필 그림이 있습니다. 해는 알아보겠는데, 그 밑의 선은 사람인지 산인지 모르겠습니다. 글씨는 사람들 발에 쓸려 지워졌습니다.

**피난민 명단** `camp_roll` — 조사 DC 10 · 칸 62,100 · 피난민 캠프 · `data/maps/vartan_march.json:562`

- 성공: 영지 서기가 어떤 이름 옆에는 점을 찍어 두었습니다. 세어 보니 점 찍힌 이름이 일흔 개입니다. — 켜지는 태그 [`camp_roll_seen`](../10_World_State_and_Flags/flags_abc.md#camp_roll_seen)
- 실패: 피난민의 이름이 길게 이어지고, 군데군데 잉크가 튀었습니다. 그런데 튄 자리가 하나같이 이름 옆입니다.

**캐다 만 벽** `gallery_wall` — 조사 DC 10 · 칸 218,16 · 무너진 갱도 · `data/maps/vartan_march.json:562`

- 성공: 은맥은 스무 해 전에 끊겼는데 곡괭이 자국은 서쪽으로 계속 이어집니다. 은을 찾던 것이 아닙니다. 채권자 몰래 드나들려고 저택 포도주 방까지 길을 판 겁니다.
- 실패: 은이 비치는 데가 하나도 없는데 곡괭이질은 멀리까지 이어졌습니다. 안쪽에서 시큼한 냄새가 흘러옵니다.

**유리 값 청구서** `glass_bill` — 조사 DC 10 · 칸 43,27 · 유리 온실 · `data/maps/vartan_march.json:562`

- 성공: 못에 청구서가 열두 장 꽂혀 있는데, 유리 값이 저택 값과 맞먹습니다. 그렇게 지은 온실에 화분마다 이름표만 있고, 이름표에 적힌 꽃은 하나도 피어 있지 않습니다.
- 실패: 못에 꽂힌 청구서는 습기에 번져 숫자를 읽을 수 없습니다. 화분이 이렇게 많은데 꽃 냄새가 나지 않네요.

**기마상** `bf_rider` — 역사 DC 13 · 칸 140,25 · 구역 밖 · `data/maps/vartan_march.json:562`

- 성공: 첫 바르탄 영주입니다. 창끝이 가리키는 쪽은 원래 늪이었는데, 지금은 빛의 벽입니다. 받침 뒤쪽에 누가 최근에 상자를 밀어 넣었습니다.
- 실패: 창이 중간에서 부러졌습니다. 부러진 자리만 반짝입니다.

**길가 제단** `bf_shrine` — 통찰 DC 12 · 칸 138,91 · 구역 밖 · `data/maps/vartan_march.json:562`

- 성공: 신발이 아홉 켤레. 전부 빛의 벽 쪽을 보고 놓여 있습니다. 맨발로 걸어 들어간 사람들입니다.
- 실패: 촛농이 아직 말랑합니다.

**깃발 언덕** `bf_banners` — 역사 DC 14 · 칸 133,125 · 구역 밖 · `data/maps/vartan_march.json:562`

- 성공: 부대 깃발 열하나. 아래 무덤은 여덟입니다. 셋은 묻을 것이 돌아오지 않았습니다.
- 실패: 바람이 없는데 깃발이 한쪽으로만 굳어 있습니다.

**쓰러진 방첨탑** `bf_obelisk` — 운동 DC 13 · 칸 130,15 · 구역 밖 · `data/maps/vartan_march.json:562`

- 성공: 윗동을 밀어 굴리자 글이 드러납니다. '여기부터 바르탄의 저녁.' 뒷면에는 누가 칼로 '저녁뿐'이라고 새겼습니다.
- 실패: 세 토막 다 꿈쩍하지 않습니다.

**빈 방** `west_empty` — 조사 DC 10 · 칸 264,66 · 서쪽 날개 2층 · `data/maps/vartan_march.json:1178`

- 성공: 창가에 휘장만 걸렸을 뿐 방은 텅 비었습니다. 벽지도 밖에서 창으로 보이는 높이까지만 발랐습니다. 바닥에는 가구를 끌고 나간 자국이 겹겹입니다.
- 실패: 휘장이 걸린 방인데 발소리가 유난히 크게 울립니다. 밖에서 창을 올려다봤을 때는 이런 방인 줄 몰랐습니다.

**값이 매겨진 살림** `east_tags` — 역사 DC 10 · 칸 75,41 · 동쪽 날개 · `data/maps/vartan_march.json:1219`

- 성공: 은식기에도, 그림에도, 요람에도 칼레단 전당포의 딱지가 붙어 있습니다. 그런데 요람의 딱지만 누가 떼려다 만 흔적이 있습니다.
- 실패: 물건마다 작은 종이가 달려 있습니다. 작은 글씨 사이에 숫자가 섞여 있습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `vm_deserters_chest` | 상자·담긴 물건(잠김) | 깃발 없는 부대 | 105,12 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×110, [대검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatsword) ×1, [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) ×1, [돼지고기 구이](../07_Item_and_Equipment_Database/item_food.md#roast_pork) ×2<br>내구 12 · AC 15 | `514` |
| `vm_webs_crate` | 상자·담긴 물건 | 하얀 나무들 | 50,76 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×64, [주문 두루마리: 거미줄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_web) ×1, [거미줄 수류탄](../07_Item_and_Equipment_Database/item_gear.md#web_grenade) ×2<br>내구 8 · AC 15 | `515` |
| `vm_graves_chest` | 상자·담긴 물건(잠김) | 파헤쳐진 묘 | 84,76 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×95, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×2, [주문 두루마리: 망자와 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_dead) ×1<br>내구 12 · AC 15 | `516` |
| `vm_werewolf_crate` | 상자·담긴 물건 | 단추가 떨어진 길 | 69,13 | 안에 든 것: [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) ×3, [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80<br>내구 8 · AC 15 | `517` |
| `vm_wererats_chest` | 상자·담긴 물건(잠김) | 곡식 훔치는 자들 | 55,12 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×71, [손쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#hand_crossbow) ×1, [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) ×1<br>내구 12 · AC 15 | `518` |
| `vm_griffons_crate` | 상자·담긴 물건 | 말이 사라지는 풀밭 | 140,86 | 안에 든 것: [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×62<br>내구 8 · AC 15 | `519` |
| `vm_ankheg_crate` | 상자·담긴 물건 | 꺼진 밭고랑 | 140,108 | 안에 든 것: [산 약병](../07_Item_and_Equipment_Database/item_gear.md#acid_vial) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×58, [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) ×1<br>내구 8 · AC 15 | `520` |
| `vm_cult_chest` | 상자·담긴 물건(잠김) | 저녁을 부르는 모임 | 96,65 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [주문 두루마리: 액운](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bane) ×1, [주문 두루마리: 명령](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_command) ×1, [주문 두루마리: 상처 유발](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_inflict_wounds) ×1<br>내구 12 · AC 15 | `521` |
| `camp_crock` | 상자·담긴 물건 | 피난민 캠프 | 57,109 | 안에 든 것: [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) ×1<br>내구 12 · AC 13 | `521` |
| `denna_crock` | 상자·담긴 물건 | 구역 밖 | 19,121 | 안에 든 것: [예순 해 된 간장독](../07_Item_and_Equipment_Database/item_misc.md#soy_crock) ×1<br>내구 12 · AC 13 | `521` |
| `servant_door` | 문(잠김) | 구역 밖 | 50,34 | 잠김 DC 15<br>내구 18 · AC 15 | `521` |
| `manor_door` | 문 | 바르탄 장원 본채 | 68,37 | 내구 18 · AC 15 | `521` |
| `cellar_door` | 문(잠김) | 바르탄 장원 본채 | 61,29 | 잠김 DC 25<br>내구 30 · AC 19 | `521` |
| `watch_lamp_lever` | 장치 | 버려진 초소 | 134,50 | 작동 → 빛 watch_lamp<br>내구 20 · AC 19 | `521` |
| `tithe_oil_a` | 쏟아지는 통 | (이름 없는 구역 `tithe_gate`) | 104,86 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `521` |
| `tithe_oil_b` | 쏟아지는 통 | (이름 없는 구역 `tithe_gate`) | 104,102 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `521` |
| `tithe_oil_c` | 쏟아지는 통 | (이름 없는 구역 `tithe_gate`) | 110,103 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `521` |
| `relic_chest` | 상자·담긴 물건(잠김) | 바르탄 장원 본채 | 62,27 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>내구 12 · AC 15 | `521` |
| `manor_strongbox` | 상자·담긴 물건(잠김) | 바르탄 장원 본채 | 77,31 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>내구 12 · AC 15 | `521` |
| `watch_locker` | 상자·담긴 물건 | 버려진 초소 | 136,42 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>정해진 전리품: [수호 고리 반지](../07_Item_and_Equipment_Database/magic_accessories.md#warding_loop_ring)<br>내구 8 · AC 15 | `521` |
| `ration_sacks` | 상자·담긴 물건 | 피난민 캠프 | 72,88 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>주인: `refugees`(훔치면 범죄)<br>내구 4 · AC 10 | `521` |
| `gate_boulder_n` | 굴릴 수 있는 바위 | 구역 밖 | 111,81 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 22칸)<br>내구 60 · AC 17 | `521` |
| `gate_wedge_n` | 부수면 일이 생기는 물체 | 구역 밖 | 110,81 | 부수면 → 굴러가는 바위 gate_boulder_n<br>내구 6 · AC 12 | `521` |
| `gate_boulder_s` | 굴릴 수 있는 바위 | (이름 없는 구역 `tithe_gate`) | 113,105 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 22칸)<br>내구 60 · AC 17 | `521` |
| `gate_wedge_s` | 부수면 일이 생기는 물체 | (이름 없는 구역 `tithe_gate`) | 114,105 | 부수면 → 굴러가는 바위 gate_boulder_s<br>내구 6 · AC 12 | `521` |
| `mine_keg_0` | 터지는 물체 | 바르탄 광산 | 99,27 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `521` |
| `mine_keg_1` | 터지는 물체 | 바르탄 광산 | 100,28 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `521` |
| `mine_keg_2` | 터지는 물체 | 바르탄 광산 | 106,27 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `521` |
| `mine_bucket` | 떨어뜨릴 수 있는 물체 | 바르탄 광산 | 103,23 | 부서지면 반경 1칸 3d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `521` |
| `hall_chandelier` | 떨어뜨릴 수 있는 물체 | 바르탄 장원 본채 | 66,33 | 부서지면 반경 1칸 3d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `521` |
| `kitchen_oil_a` | 쏟아지는 통 | 바르탄 장원 본채 | 58,34 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `521` |
| `kitchen_oil_b` | 쏟아지는 통 | 바르탄 장원 본채 | 59,35 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `521` |
| `manor_linen` | 상자·담긴 물건 | 바르탄 장원 본채 | 79,32 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×30, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>주인: `vartan_manor`(훔치면 범죄)<br>내구 12 · AC 15 | `521` |
| `cistern_tap` | 장치 | 피난민 캠프 | 63,97 | 작동 → 표면 water<br>내구 10 · AC 15 | `521` |
| `camp_water_a` | 쏟아지는 통 | 피난민 캠프 | 57,88 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `521` |
| `camp_water_b` | 쏟아지는 통 | 피난민 캠프 | 88,110 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `521` |
| `camp_medicine` | 상자·담긴 물건 | 피난민 캠프 | 80,92 | 안에 든 것: [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) ×1, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>주인: `refugees`(훔치면 범죄)<br>내구 8 · AC 15 | `521` |
| `watch_pack` | 상자·담긴 물건 | 버려진 초소 | 138,54 | 안에 든 것: [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) ×4, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12<br>내구 4 · AC 10 | `521` |
| `gallery_crate` | 상자·담긴 물건 | 무너진 갱도 | 218,9 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2<br>내구 8 · AC 15 | `521` |
| `gallery_chest` | 상자·담긴 물건(잠김) | 무너진 갱도 | 218,14 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2<br>정해진 전리품: [자유 의지의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_free_will)<br>내구 12 · AC 15 | `521` |
| `bf_plinth_chest` | 상자·담긴 물건(잠김) | 구역 밖 | 143,24 | 잠김 DC 15<br>안에 든 것: [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×110, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 12 · AC 15 | `521` |
| `bf_quiver` | 상자·담긴 물건 | 황혼 경계 | 148,112 | 안에 든 것: [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) ×5, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18<br>내구 8 · AC 12 | `521` |
| `bf_camp_pack` | 상자·담긴 물건 | 구역 밖 | 137,73 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×23, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 4 · AC 10 | `521` |
| `east_wing_chest` | 상자·담긴 물건(잠김) | 동쪽 날개 2층 | 266,86 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×65, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `1244` |

그 밖에 부술 수 있기만 한 물체 2개(목록은 maps.json).

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 갱도로 들어가기 | 갱도 밖으로 나가기 | 굴 입구 | 바르탄 광산 103,17 | 무너진 갱도 243,11 | 항상 |
| 포도주 선반 뒤로 나가기 | 포도주 선반 뒤 갱도로 | 계단 | 무너진 갱도 210,22 | 장원 지하 263,36 | 항상 |
| 온실 난로 굴로 내려가기 | 온실로 올라가기 | hatch | 유리 온실 43,22 | 장원 지하 283,44 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 장원 지하 273,32 | 바르탄 장원 본채 68,22 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 바르탄 장원 본채 66,22 | 장원 2층 271,2 | 항상 |
| 천장 뚜껑문으로 올라가기 | 바닥 뚜껑문으로 내려가기 | hatch | 장원 지하 266,37 | 바르탄 장원 본채 58,22 | 이쪽 끝에서만 열 수 있음 → [`vm_vault_hatch`](../10_World_State_and_Flags/flags_stuv.md#vm_vault_hatch)<br>막힌 쪽 글: 「뚜껑문이 위에서 걸려 있습니다. 틈으로 촛불 빛이 새어 나옵니다.」<br>열릴 때: 「」 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 서쪽 날개 61,39 | 서쪽 날개 2층 266,62 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 동쪽 날개 79,39 | 동쪽 날개 2층 266,82 | 항상 |

## 숨은 것과 함정

- 숨은 통로 `manor_hidden_room` 칸 264,4 — 감지·조사 DC 15(장원 2층)
- 함정 `gate_trip_a` 칸 100,93 — 발견 DC 13, 해체 DC 12, 내성 민첩 DC 12,  prone
- 함정 `gate_trip_b` 칸 101,94 — 발견 DC 14, 해체 DC 12, 내성 민첩 DC 12,  prone
- 한쪽에서만 열리는 지름길: 천장 뚜껑문으로 올라가기
- 판정으로만 드러나는 단서: 영주의 장부(조사 DC 14) → `tithe_ledger_found`
- 판정으로만 드러나는 단서: 맨 아래 서랍(조사 DC 5) → `tithe_ledger_found`
- 판정으로만 드러나는 단서: 묶인 줄(북쪽)(손재주 DC 12) → `rope_cut_north`
- 판정으로만 드러나는 단서: 묶인 줄(가운데)(손재주 DC 12) → `rope_cut_middle`
- 판정으로만 드러나는 단서: 묶인 줄(남쪽)(손재주 DC 12) → `rope_cut_south`
- 판정으로만 드러나는 단서: 피난민 명단(조사 DC 10) → `camp_roll_seen`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| 바르탄 장원 | vartan_manor | [동행: leonic] 그리고 `vm_apron` | 거기 서! 장원은 손님 아니면 못 들어온다. 당장 나가. |

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`vm_servant_let_in`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_let_in) | 자물쇠 열림 | {"object": "servant_door"} | `data/maps/vartan_march.json:507` |
| 깃발이 켜지면 [`vm_servant_let_in`](../10_World_State_and_Flags/flags_stuv.md#vm_servant_let_in) | 지도 표시 | 넬이 열어 준 하인 문 {"object": "servant_door"} | `data/maps/vartan_march.json:507` |
| 깃발이 켜지면 [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 자물쇠 열림 | {"object": "cellar_door"} | `data/maps/vartan_march.json:508` |
| 깃발이 켜지면 [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 지도 표시 | 서고 열쇠 — 지하 창고 {"object": "cellar_door"} | `data/maps/vartan_march.json:508` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `vm_night_raid` 그리고 꺼짐(`vm_night_saved`) | 구역 `camp_night`의 빛·색이 바뀜 |
| `act1_odric_blackmailed` | 이야기 장면 `tithe_taken` 칸 [72, 31] |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 나타남: 오르소 케인; 사라짐: 오드릭 바르탄; 사라짐: 이렌 콜; 사라짐: 저녁의 집 수사; 사라짐: 영지 경비 ×4 |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | 사라짐: 오드릭 바르탄; 사라짐: 저녁의 집 수사; 사라짐: 영지 경비 ×4; 사라짐: 묶인 피난민 ×12 |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 사라짐: 오드릭 바르탄; 사라짐: 이렌 콜; 사라짐: 저녁의 집 수사; 사라짐: 영지 경비 ×4 |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | 사라짐: 브루나 오스케 |
| [`dead_bruna`](../10_World_State_and_Flags/flags_def.md#dead_bruna) | 사라짐: 브루나 오스케 |
| [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis) | 사라짐: 티스 마르로우 |
| [`dead_torvan`](../10_World_State_and_Flags/flags_def.md#dead_torvan) | 사라짐: 토르방 하르크 |
| [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) | 나타남: 사슬에 묶인 회색귀 ×3 |
| [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) | 사라짐: 이렌 콜 |
| [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) | 사라짐: 이렌 콜 |
| [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | 사라짐: 이렌 콜 |
| [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) | 사라짐: 이렌 콜; 사라짐: 저녁의 집 수사 |
| [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) | 사라짐: 레오닉 바르탄 |
| [`orso_came`](../10_World_State_and_Flags/flags_opqr.md#orso_came) | 사라짐: 오르소 케인 |
| [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) | 사라짐: 오르소 케인 |
| [`tc_rebels_free`](../10_World_State_and_Flags/flags_stuv.md#tc_rebels_free) | 나타남: 하다; 나타남: 오빈; 나타남: 젠트 |
| [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) | 사라짐: 티스 마르로우 |
| [`torvan_captain_killed`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_killed) | 사라짐: 보르스 데일 |
| [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) | 사라짐: 토르방 하르크 |
| [`vm_night_raid`](../10_World_State_and_Flags/flags_stuv.md#vm_night_raid) | 나타남: 늘어진 그림자 ×3; 나타남: 호박 망령 |
| [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) | 나타남: 로완 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [border_threshold](../04_Dialogue_Database/border_threshold.md) | 구역 진입:  구역 「황혼 경계」(`border`) · 조건이 맞는 동안 되풀이 — 꺼짐(`act2_started`) 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) |
| 대화 | [bruna_mio](../04_Dialogue_Database/bruna_mio.md) | 의 미오의 어머니에게 말 걸기(칸 62,87) |
| 대화 | [hada_march](../04_Dialogue_Database/hada_march.md) | 의 하다에게 말 걸기(칸 68,95) — `tc_rebels_free` |
| 대화 | [house_outpost](../04_Dialogue_Database/house_outpost.md) | 의 오렐 수사에게 말 걸기(칸 24,70) |
| 대화 | [iren_convoy](../04_Dialogue_Database/iren_convoy.md) | 구역 진입:  구역 「황혼 경계」(`border`) · 필요한 인물 `iren` · 우선순위 10 — `act1_refugees_given` 그리고 꺼짐(`iren_convoy_complete`) 그리고 꺼짐(`iren_let_one_go`) |
| 대화 | [iren_tithe](../04_Dialogue_Database/iren_tithe.md) | 의 이렌 콜에게 말 걸기(칸 110,97) — 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`) |
| 대화 | [manor_servant](../04_Dialogue_Database/manor_servant.md) | 의 넬에게 말 걸기(칸 48,35) |
| 대화 | [orso_relics](../04_Dialogue_Database/orso_relics.md) | 구역 진입:  구역 「relic_vault」(`relic_vault`) · 필요한 인물 `orso` — ([동행: orso] 또는 `orso_freed`) |
| 대화 | [recruit_bruna_camp](../04_Dialogue_Database/recruit_bruna_camp.md) | 의 브루나 오스케에게 말 걸기(칸 52,95) — 꺼짐(`bruna_recruited`) 그리고 꺼짐(`dead_bruna`) |
| 대화 | [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) | 의 레오닉 바르탄에게 말 걸기(칸 71,92) — 꺼짐(`leonic_recruited`) |
| 대화 | [recruit_orso](../04_Dialogue_Database/recruit_orso.md) | 의 오르소 케인에게 말 걸기(칸 60,23) — `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`) |
| 대화 | [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) | 의 티스 마르로우에게 말 걸기(칸 59,105) — 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) |
| 대화 | [recruit_torvan_march](../04_Dialogue_Database/recruit_torvan_march.md) | 의 토르방 하르크에게 말 걸기(칸 86,105) — 꺼짐(`torvan_recruited`) 그리고 꺼짐(`dead_torvan`) |
| 대화 | [sq_denna](../04_Dialogue_Database/sq_denna.md) | 의 간장독 할머니에게 말 걸기(칸 48,106) |
| 대화 | [sq_rowan](../04_Dialogue_Database/sq_rowan.md) | 의 로완에게 말 걸기(칸 50,106) — `wl_out` |
| 대화 | [sq_well](../04_Dialogue_Database/sq_well.md) | 구역 진입:  구역 「old_well」(`old_well`) · 조건이 맞는 동안 되풀이 · 우선순위 15 — 꺼짐(`wl_done`) 그리고 꺼짐(`wl_out`) |
| 대화 | [st_bound_a](../04_Dialogue_Database/st_bound_a.md) | 의 묶인 피난민에게 말 걸기(칸 119,87) — 꺼짐(`act1_refugees_given`); 의 묶인 피난민에게 말 걸기(칸 119,96) — 꺼짐(`act1_refugees_given`) |
| 대화 | [st_bound_b](../04_Dialogue_Database/st_bound_b.md) | 의 묶인 피난민에게 말 걸기(칸 120,88) — 꺼짐(`act1_refugees_given`); 의 묶인 피난민에게 말 걸기(칸 120,98) — 꺼짐(`act1_refugees_given`) |
| 대화 | [st_bound_c](../04_Dialogue_Database/st_bound_c.md) | 의 묶인 피난민에게 말 걸기(칸 119,89) — 꺼짐(`act1_refugees_given`); 의 묶인 피난민에게 말 걸기(칸 119,99) — 꺼짐(`act1_refugees_given`) |
| 대화 | [st_bound_d](../04_Dialogue_Database/st_bound_d.md) | 의 묶인 피난민에게 말 걸기(칸 121,90) — 꺼짐(`act1_refugees_given`); 의 묶인 피난민에게 말 걸기(칸 121,100) — 꺼짐(`act1_refugees_given`) |
| 대화 | [st_bound_e](../04_Dialogue_Database/st_bound_e.md) | 의 묶인 피난민에게 말 걸기(칸 119,92) — 꺼짐(`act1_refugees_given`); 의 묶인 피난민에게 말 걸기(칸 120,101) — 꺼짐(`act1_refugees_given`) |
| 대화 | [st_bound_f](../04_Dialogue_Database/st_bound_f.md) | 의 묶인 피난민에게 말 걸기(칸 120,93) — 꺼짐(`act1_refugees_given`); 의 묶인 피난민에게 말 걸기(칸 121,95) — 꺼짐(`act1_refugees_given`) |
| 대화 | [st_greyear_0](../04_Dialogue_Database/st_greyear_0.md) | 의 사슬에 묶인 회색귀에게 말 걸기(칸 102,22) — `goblins_sold` |
| 대화 | [st_greyear_1](../04_Dialogue_Database/st_greyear_1.md) | 의 사슬에 묶인 회색귀에게 말 걸기(칸 100,21) — `goblins_sold` |
| 대화 | [st_greyear_2](../04_Dialogue_Database/st_greyear_2.md) | 의 사슬에 묶인 회색귀에게 말 걸기(칸 101,20) — `goblins_sold` |
| 대화 | [st_jent_march](../04_Dialogue_Database/st_jent_march.md) | 의 젠트에게 말 걸기(칸 69,93) — `tc_rebels_free` |
| 대화 | [st_manor_guard_0](../04_Dialogue_Database/st_manor_guard_0.md) | 의 영지 경비에게 말 걸기(칸 65,48) |
| 대화 | [st_manor_guard_1](../04_Dialogue_Database/st_manor_guard_1.md) | 의 영지 경비에게 말 걸기(칸 71,48) |
| 대화 | [st_manor_guard_2](../04_Dialogue_Database/st_manor_guard_2.md) | 의 영지 경비에게 말 걸기(칸 53,42) |
| 대화 | [st_manor_guard_3](../04_Dialogue_Database/st_manor_guard_3.md) | 의 영지 경비에게 말 걸기(칸 84,30) |
| 대화 | [st_manor_guard_4](../04_Dialogue_Database/st_manor_guard_4.md) | 의 영지 경비에게 말 걸기(칸 76,18) |
| 대화 | [st_manor_guard_5](../04_Dialogue_Database/st_manor_guard_5.md) | 의 영지 경비에게 말 걸기(칸 64,34) |
| 대화 | [st_march_monk](../04_Dialogue_Database/st_march_monk.md) | 의 저녁의 집 수사에게 말 걸기(칸 28,73) |
| 대화 | [st_obin_march](../04_Dialogue_Database/st_obin_march.md) | 의 오빈에게 말 걸기(칸 71,95) — `tc_rebels_free` |
| 대화 | [st_refugee_0](../04_Dialogue_Database/st_refugee_0.md) | 의 피난민에게 말 걸기(칸 66,92) |
| 대화 | [st_refugee_1](../04_Dialogue_Database/st_refugee_1.md) | 의 피난민에게 말 걸기(칸 74,93) |
| 대화 | [st_refugee_2](../04_Dialogue_Database/st_refugee_2.md) | 의 피난민에게 말 걸기(칸 57,90) |
| 대화 | [st_refugee_3](../04_Dialogue_Database/st_refugee_3.md) | 의 피난민에게 말 걸기(칸 80,95) |
| 대화 | [st_refugee_4](../04_Dialogue_Database/st_refugee_4.md) | 의 피난민에게 말 걸기(칸 62,108) |
| 대화 | [st_refugee_5](../04_Dialogue_Database/st_refugee_5.md) | 의 피난민에게 말 걸기(칸 88,88) |
| 대화 | [st_refugee_6](../04_Dialogue_Database/st_refugee_6.md) | 의 피난민에게 말 걸기(칸 53,86) |
| 대화 | [st_refugee_7](../04_Dialogue_Database/st_refugee_7.md) | 의 피난민에게 말 걸기(칸 77,112) |
| 대화 | [st_tithe_guard_a](../04_Dialogue_Database/st_tithe_guard_a.md) | 의 영지 경비에게 말 걸기(칸 105,90) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); 의 영지 경비에게 말 걸기(칸 111,89) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| 대화 | [st_tithe_guard_b](../04_Dialogue_Database/st_tithe_guard_b.md) | 의 영지 경비에게 말 걸기(칸 105,98) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); 의 영지 경비에게 말 걸기(칸 111,100) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| 대화 | [st_tithe_monk](../04_Dialogue_Database/st_tithe_monk.md) | 의 저녁의 집 수사에게 말 걸기(칸 113,92) — 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| 대화 | [tis_ida](../04_Dialogue_Database/tis_ida.md) | 의 과부 이다에게 말 걸기(칸 58,104) |
| 대화 | [tithe_night](../04_Dialogue_Database/tithe_night.md) | 의 오드릭 바르탄에게 말 걸기(칸 108,94) — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`); 구역 진입:  구역 「tithe_gate」(`tithe_gate`) · 필요한 인물 `odric` · 우선순위 5 — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| 대화 | [torvan_bors](../04_Dialogue_Database/torvan_bors.md) | 의 보르스 데일에게 말 걸기(칸 49,101) — 꺼짐(`torvan_captain_killed`) |
| 컷신 | [vartan_arrive](../06_Event_Database/cutscenes.md#vartan_arrive) | {"arrive": true} |
| 컷신 | [vartan_border](../06_Event_Database/cutscenes.md#vartan_border) | {"zone": "border"} |
| 컷신 | [vartan_tithe](../06_Event_Database/cutscenes.md#vartan_tithe) | {"zone": "tithe_gate"} — 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | 퀘스트 단계 tis |
| [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) | 퀘스트 단계 joined (완료), 퀘스트 단계 march, 퀘스트 단계 named |
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | 퀘스트 단계 answered, 퀘스트 단계 refused, 퀘스트 시작 |
| [멈춘 숨](../05_Quest_Database/cq_iren.md) | 퀘스트 단계 complete, 퀘스트 단계 illness, 퀘스트 단계 let_one, 퀘스트 단계 withdrew, 퀘스트 시작 |
| [등불 값](../05_Quest_Database/cq_leonic.md) | 퀘스트 단계 defied, 퀘스트 단계 shadow, 퀘스트 단계 stood, 퀘스트 시작 |
| [입장료](../05_Quest_Database/cq_orso.md) | 퀘스트 단계 left, 퀘스트 단계 returned, 퀘스트 단계 took, 퀘스트 단계 trade |
| [마지막 인사](../05_Quest_Database/cq_tis.md) | 퀘스트 단계 told, 퀘스트 단계 voiced, 퀘스트 시작 |
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | 퀘스트 단계 bors_dead, 퀘스트 단계 given, 퀘스트 단계 killed, 퀘스트 단계 order, 퀘스트 단계 spared, 퀘스트 시작 |
| [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) | 퀘스트 단계 joined (완료), 퀘스트 단계 ledger, 퀘스트 단계 roll, 퀘스트 단계 secret, 퀘스트 단계 told, 퀘스트 시작 |
| [경계를 넘어](../05_Quest_Database/mq_crossing.md) | 퀘스트 단계 crossed (완료), 퀘스트 시작 |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 crossed, 퀘스트 단계 cure, 퀘스트 단계 handprint, 퀘스트 단계 handprint_record, 퀘스트 단계 rumor |
| [잿개울의 치유사](../05_Quest_Database/mq_healer.md) | 퀘스트 단계 met (완료), 퀘스트 단계 met_record (완료), 퀘스트 시작 |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | 퀘스트 단계 iren, 퀘스트 단계 lord, 퀘스트 단계 offer, 퀘스트 단계 rumor, 퀘스트 시작 |
| [바르탄의 헌납](../05_Quest_Database/mq_vartan_tithe.md) | 퀘스트 단계 blackmail (완료), 퀘스트 단계 given (완료), 퀘스트 단계 ledger, 퀘스트 단계 saved (완료), 퀘스트 단계 sends, 퀘스트 시작 |
| [사당의 무덤](../05_Quest_Database/shrine_graves.md) | 퀘스트 단계 laid (완료), 퀘스트 단계 moved (완료), 퀘스트 시작 |
| [미뤄진 헌납](../05_Quest_Database/sq_deferred_tithe.md) | 퀘스트 시작 |
| [할머니의 간장독](../05_Quest_Database/sq_soy_crock.md) | 퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 seek, 퀘스트 시작 |
| [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) | 퀘스트 단계 hall, 퀘스트 단계 lost (실패) |
| [우는 우물](../05_Quest_Database/sq_weeping_well.md) | 퀘스트 단계 done (완료), 퀘스트 단계 fed, 퀘스트 단계 heard, 퀘스트 단계 out, 퀘스트 단계 taken, 퀘스트 시작 |
| [열셋](../05_Quest_Database/torvan_thirteen.md) | 퀘스트 단계 cargo, 퀘스트 단계 joined (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 묶인 피난민 2명(총 ×2)<br>품·시체 — 피난민 `refugee_5` |
| [거미줄 수류탄](../07_Item_and_Equipment_Database/item_gear.md#web_grenade) | 물체·상자 `vm_webs_crate` ×2 |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 거대 거미 `vm_webs_2` |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 품·시체 — 영지 경비 10명(총 ×10)<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)<br>증원 시체 — 영지 경비(조우 `vm_manor`) 4명(총 ×4) |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 사슬에 묶인 회색귀 `chained_greyear_0` — 조건: `goblins_sold`<br>시체 — 고블린 졸개 3명(총 ×3) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 보르스 데일 `bors` — 조건: 꺼짐(`torvan_captain_killed`)<br>품·시체 — 묶인 피난민 12명(총 ×12)<br>품·시체 — 간장독 할머니 `denna`<br>품·시체 — 하다 `hada` — 조건: `tc_rebels_free`<br>품·시체 — 과부 이다 `ida`<br>품·시체 — 젠트 `jent` — 조건: `tc_rebels_free`<br>품·시체 — 넬 `manor_nell`<br>품·시체 — 미오의 어머니 `mio_mother`<br>품·시체 — 오빈 `obin` — 조건: `tc_rebels_free`<br>품·시체 — 피난민 8명(총 ×8)<br>품·시체 — 로완 `rowan_boy` — 조건: `wl_out` |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 품·시체 — 묶인 피난민 2명(총 ×2)<br>시체 — 고블린 졸개 `vm_deserters_2` |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `vm_deserters_chest`(잠김 DC 15) ×110<br>물체·상자 `vm_webs_crate` ×64<br>물체·상자 `vm_graves_chest`(잠김 DC 15) ×95<br>물체·상자 `vm_werewolf_crate` ×80<br>물체·상자 `vm_wererats_chest`(잠김 DC 10) ×71<br>물체·상자 `vm_griffons_crate` ×62<br>물체·상자 `vm_ankheg_crate` ×58<br>물체·상자 `vm_cult_chest`(잠김 DC 15) ×60<br>물체·상자 `relic_chest`(잠김 DC 20) ×80<br>물체·상자 `manor_strongbox`(잠김 DC 15) ×120<br>물체·상자 `watch_locker` ×40<br>물체·상자 `manor_linen` ×30<br>물체·상자 `watch_pack` ×12<br>물체·상자 `gallery_crate` ×18<br>물체·상자 `gallery_chest`(잠김 DC 15) ×90<br>물체·상자 `bf_plinth_chest`(잠김 DC 15) ×110<br>물체·상자 `bf_quiver` ×18<br>물체·상자 `bf_camp_pack` ×23<br>물체·상자 `east_wing_chest`(잠김 DC 15) ×65<br>품·시체 — 보르스 데일 `bors` ×3 — 조건: 꺼짐(`torvan_captain_killed`)<br>품·시체 — 묶인 피난민 12명(총 ×103)<br>시체 — 사슬에 묶인 회색귀 2명(총 ×4)<br>품·시체 — 간장독 할머니 `denna` ×4<br>품·시체 — 하다 `hada` ×3 — 조건: `tc_rebels_free`<br>품·시체 — 저녁의 집 수사 2명(총 ×22)<br>품·시체 — 과부 이다 `ida` ×4<br>품·시체 — 젠트 `jent` ×4 — 조건: `tc_rebels_free`<br>품·시체 — 영지 경비 10명(총 ×255)<br>품·시체 — 넬 `manor_nell` ×12<br>품·시체 — 미오의 어머니 `mio_mother` ×3<br>품·시체 — 오빈 `obin` ×3 — 조건: `tc_rebels_free`<br>품·시체 — 오렐 수사 `orel` ×31<br>품·시체 — 피난민 8명(총 ×21)<br>품·시체 — 로완 `rowan_boy` — 조건: `wl_out`<br>시체 — 광신도 3명(총 ×27)<br>시체 — 고블린 졸개 2명(총 ×6)<br>증원 시체 — 영지 경비(조우 `vm_manor`) 4명(총 ×41)<br>증원 시체 — 사제 시종(조우 `vm_manor`) ×14 |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 시체 — 광신도 2명(총 ×2)<br>증원 시체 — 사제 시종(조우 `vm_manor`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `gallery_crate` ×2 |
| [깨끗한 붕대](../07_Item_and_Equipment_Database/item_misc.md#bandage) | 품·시체 — 넬 `manor_nell`<br>시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)<br>품·시체 — 영지 경비 2명(총 ×2) |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `ration_sacks` ×2 |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 품·시체 — 묶인 피난민 `bound_refugee_7` — 조건: 꺼짐(`act1_refugees_given`)<br>품·시체 — 과부 이다 `ida`<br>품·시체 — 피난민 2명(총 ×2) |
| [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) | 물체·상자 `vm_ankheg_crate` |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 간장독 할머니 `denna`<br>증원 시체 — 호박 망령(조우 `vm_border_watch`) |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 시체 — 늘어진 그림자 `vm_night_1` — 조건: `vm_night_raid` |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 품·시체 — 영지 경비 `manor_guard_0` |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 사슬에 묶인 회색귀 3명(총 ×3)<br>시체 — 고블린 졸개 3명(총 ×3) |
| [단단한 치즈 덩이](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wheel) | 물체·상자 `vm_wererats_chest`(잠김 DC 10) |
| [당근](../07_Item_and_Equipment_Database/item_food.md#carrot) | 품·시체 — 묶인 피난민 `bound_refugee_4` — 조건: 꺼짐(`act1_refugees_given`) |
| [대검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatsword) | 물체·상자 `vm_deserters_chest`(잠김 DC 15)<br>시체 — 홉고블린 대장 `vm_deserters_0` |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 증원 시체 — 사제 시종(조우 `vm_manor`) |
| [돼지 등심](../07_Item_and_Equipment_Database/item_food.md#pork_loin) | 품·시체 — 묶인 피난민 `bound_refugee_7` — 조건: 꺼짐(`act1_refugees_given`) |
| [돼지고기 구이](../07_Item_and_Equipment_Database/item_food.md#roast_pork) | 물체·상자 `vm_deserters_chest`(잠김 DC 15) ×2 |
| [땋은 페이스트리](../07_Item_and_Equipment_Database/item_food.md#puff_pastry_braid) | 품·시체 — 묶인 피난민 `bound_refugee_11` — 조건: 꺼짐(`act1_refugees_given`) |
| [마늘](../07_Item_and_Equipment_Database/item_food.md#garlic) | 시체 — 사슬에 묶인 회색귀 `chained_greyear_0` — 조건: `goblins_sold` |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 품·시체 — 묶인 피난민 `bound_refugee_6` — 조건: 꺼짐(`act1_refugees_given`)<br>시체 — 광신도 `vm_cult_0` |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 시체 — 광신도 `vm_cult_2` |
| [말린 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#dried_sausage_links) | 살펴보기 「마구간 건초」 성공 |
| [말린 줄 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_rope_sausage) | 품·시체 — 저녁의 집 수사 `tithe_monk_0` — 조건: 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 품·시체 — 저녁의 집 수사 2명(총 ×2)<br>품·시체 — 오렐 수사 `orel`<br>증원 시체 — 사제 시종(조우 `vm_manor`) |
| [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) | 시체 — 광신도 `vm_cult_3` |
| [바르탄 급료표](../07_Item_and_Equipment_Database/item_material.md#vartan_scrip) | 증원 시체 — 영지 경비(조우 `vm_manor`) 3명(총 ×3) |
| [반판금 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#half_plate_armor) | 물체·상자 `vm_deserters_chest`(잠김 DC 15) |
| [병사의 허리띠 고리](../07_Item_and_Equipment_Database/item_material.md#soldier_buckle) | 시체 — 광신도 `vm_cult_1`<br>시체 — 고블린 졸개 `vm_deserters_3`<br>시체 — 오우거 좀비 `vm_graves_0`<br>시체 — 가스트 `vm_graves_1`<br>시체 — 호박 망령 `vm_night_3` — 조건: `vm_night_raid`<br>시체 — 거미사람 `vm_webs_0`<br>시체 — 늑대인간 `vm_werewolf_0`<br>증원 시체 — 호박 망령(조우 `vm_border_watch`)<br>증원 시체 — 영지 경비(조우 `vm_manor`) 4명(총 ×4)<br>증원 시체 — 사제 시종(조우 `vm_manor`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 증원 시체 — 영지 경비(조우 `vm_manor`) |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 품·시체 — 묶인 피난민 `bound_refugee_1` — 조건: 꺼짐(`act1_refugees_given`)<br>품·시체 — 피난민 `refugee_0`<br>품·시체 — 영지 경비 `tithe_guard_1` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)<br>증원 시체 — 호박 망령(조우 `vm_border_watch`)<br>증원 시체 — 영지 경비(조우 `vm_manor`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 호박 망령 `amber_wraith_0` ×2<br>시체 — 돌아오지 못한 말몰이 `amber_wraith_2`<br>시체 — 늘어진 그림자 2명(총 ×3)<br>증원 시체 — 호박 망령(조우 `vm_border_watch`) 2명(총 ×4) |
| [붉은갓 버섯](../07_Item_and_Equipment_Database/item_food.md#blushcap_mushroom) | 품·시체 — 영지 경비 `manor_guard_3` |
| [빈 독](../07_Item_and_Equipment_Database/item_misc.md#plain_crock) | 물체·상자 `camp_crock` |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 묶인 피난민 5명(총 ×5)<br>품·시체 — 넬 `manor_nell` |
| [산 약병](../07_Item_and_Equipment_Database/item_gear.md#acid_vial) | 물체·상자 `vm_ankheg_crate` ×2 |
| [삶은 감자](../07_Item_and_Equipment_Database/item_food.md#boiled_potato) | 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `bf_plinth_chest`(잠김 DC 15) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `vm_graves_chest`(잠김 DC 15) ×2 |
| [손쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#hand_crossbow) | 물체·상자 `vm_wererats_chest`(잠김 DC 10)<br>시체 — 쥐인간 2명(총 ×2) |
| [수면 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_sleep) | 품·시체 — 오렐 수사 `orel` |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 호박 망령 2명(총 ×2)<br>시체 — 오우거 좀비 `vm_graves_0`<br>시체 — 가스트 `vm_graves_1`<br>시체 — 늘어진 그림자 `vm_night_0` — 조건: `vm_night_raid`<br>증원 시체 — 호박 망령(조우 `vm_border_watch`) |
| [수호 고리 반지](../07_Item_and_Equipment_Database/magic_accessories.md#warding_loop_ring) | 정해진 상자 `watch_locker` |
| [순무](../07_Item_and_Equipment_Database/item_food.md#turnip) | 시체 — 광신도 `vm_cult_2`<br>증원 시체 — 영지 경비(조우 `vm_manor`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 품·시체 — 피난민 `refugee_6`<br>시체 — 늘어진 그림자 `vm_night_0` — 조건: `vm_night_raid` |
| [스며드는 그늘의 건틀릿](../07_Item_and_Equipment_Database/magic_accessories.md#gauntlets_of_creeping_shade) | 이름 있는 전리품 — 영지 경비 `tithe_guard_0` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [식탁 와인](../07_Item_and_Equipment_Database/item_food.md#table_wine) | 품·시체 — 영지 경비 `tithe_guard_3` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) | 물체·상자 `vm_griffons_crate` ×2 |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 호박 망령 `amber_wraith_0`<br>증원 시체 — 호박 망령(조우 `vm_border_watch`) |
| [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) | 물체·상자 `watch_pack` ×4<br>물체·상자 `bf_plinth_chest`(잠김 DC 15) ×3<br>물체·상자 `bf_quiver` ×5<br>증원 시체 — 영지 경비(조우 `vm_manor`) |
| [예순 해 된 간장독](../07_Item_and_Equipment_Database/item_misc.md#soy_crock) | 물체·상자 `denna_crock` |
| [오렌지](../07_Item_and_Equipment_Database/item_food.md#orange) | 품·시체 — 묶인 피난민 `bound_refugee_10` — 조건: 꺼짐(`act1_refugees_given`) |
| [웨지 감자](../07_Item_and_Equipment_Database/item_food.md#potato_wedges) | 품·시체 — 영지 경비 `tithe_guard_2` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [자유 의지의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_free_will) | 정해진 상자 `gallery_chest` |
| [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) | 시체 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 시체 — 홉고블린 대장 `vm_deserters_0` |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 품·시체 — 묶인 피난민 `bound_refugee_10` — 조건: 꺼짐(`act1_refugees_given`)<br>시체 — 광신도 `vm_cult_2` |
| [정글 불술](../07_Item_and_Equipment_Database/item_food.md#jungle_fireswill) | 품·시체 — 묶인 피난민 `bound_refugee_5` — 조건: 꺼짐(`act1_refugees_given`) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 사슬에 묶인 회색귀 `chained_greyear_0` — 조건: `goblins_sold` |
| [주문 두루마리: 거미줄](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_web) | 물체·상자 `vm_webs_crate` |
| [주문 두루마리: 동물과 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_animals) | 시체 — 광신도 `vm_cult_1` |
| [주문 두루마리: 망자와 대화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_speak_with_dead) | 물체·상자 `vm_graves_chest`(잠김 DC 15) |
| [주문 두루마리: 명령](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_command) | 물체·상자 `vm_cult_chest`(잠김 DC 15) |
| [주문 두루마리: 상처 유발](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_inflict_wounds) | 물체·상자 `vm_cult_chest`(잠김 DC 15) |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 물체·상자 `manor_strongbox`(잠김 DC 15) |
| [주문 두루마리: 액운](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_bane) | 물체·상자 `vm_cult_chest`(잠김 DC 15) |
| [주문 두루마리: 요정불](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_faerie_fire) | 증원 시체 — 사제 시종(조우 `vm_manor`) |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 물체·상자 `vm_werewolf_crate` ×3<br>시체 — 고블린 졸개 2명(총 ×2)<br>시체 — 다이어 울프 `vm_werewolf_1` |
| [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear) | 품·시체 — 영지 경비 10명(총 ×10)<br>증원 시체 — 영지 경비(조우 `vm_manor`) 4명(총 ×4) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `relic_chest`(잠김 DC 20) ×2<br>물체·상자 `watch_locker` ×2<br>물체·상자 `manor_linen`<br>물체·상자 `camp_medicine`<br>물체·상자 `gallery_chest`(잠김 DC 15) ×2<br>물체·상자 `bf_camp_pack`<br>물체·상자 `east_wing_chest`(잠김 DC 15)<br>살펴보기 「마구간 건초」 성공<br>품·시체 — 영지 경비 5명(총 ×5)<br>품·시체 — 저녁의 집 수사 `tithe_monk_0` — 조건: 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)<br>대화 [hada_march/seal](../04_Dialogue_Database/hada_march.md#node-seal) |
| [커피](../07_Item_and_Equipment_Database/item_food.md#coffee) | 품·시체 — 영지 경비 `manor_guard_2` |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 보르스 데일 `bors` — 조건: 꺼짐(`torvan_captain_killed`)<br>시체 — 사슬에 묶인 회색귀 `chained_greyear_2` — 조건: `goblins_sold` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 품·시체 — 묶인 피난민 2명(총 ×2)<br>시체 — 광신도 `vm_cult_3` |
| [파수꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#sentinel_shield) | 이름 있는 전리품 — 영지 경비 `manor_guard_5` |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 물체·상자 `camp_medicine` |
| [햇살 멜론 반쪽](../07_Item_and_Equipment_Database/item_food.md#sunmelon_half) | 품·시체 — 묶인 피난민 `bound_refugee_9` — 조건: 꺼짐(`act1_refugees_given`) |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 증원 시체 — 영지 경비(조우 `vm_manor`) |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 영지 경비 `manor_guard_2`<br>증원 시체 — 영지 경비(조우 `vm_manor`) |
| [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) | 물체·상자 `vm_werewolf_crate` |
| [흥정꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#hagglers_ring) | 이름 있는 전리품 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 품·시체 — 간장독 할머니 `denna`<br>품·시체 — 미오의 어머니 `mio_mother`<br>품·시체 — 오빈 `obin` — 조건: `tc_rebels_free`<br>품·시체 — 피난민 3명(총 ×3)<br>시체 — 고블린 졸개 `vm_deserters_1` |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_vartan_march_2 | 꺼짐(`act1_refugees_saved`) | 피난민: 명단에 이름이 두 번 적힌 사람도 있대.<br>피난민: 그럼 두 번 가?<br>피난민: 밥은 한 번 주고. |
| 마을 사람 말 | gossip_vartan_march_3 | `heard_house_rumor` | 피난민: 저녁의 집에 다녀온 사람을 봤어?<br>피난민: 다녀올 사람은 많이 봤지. |
| 동료끼리의 말 | banter_mourner | 조건 없음(항상) | 브루나 오스케: 너 지난번 그 과부 장례식에 있었지.<br>티스 마르로우: …조문객이었어요. 아주 진심인.<br>브루나 오스케: 부조는 얼마 했는데.<br>티스 마르로우: … |
