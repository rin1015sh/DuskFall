# 하루장터 (lent_market)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Lent Market |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 197×84칸(층·굴 자리 포함, 바깥 84×84) |
| 권장 레벨 | 6(진행표 레벨 6, 경험치 배율 0.6) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/lent_market.json` |
| 기획 메모(원본 note_ko) | 월드 확장 R4(84×84) — 북쪽 밀밭 길 → 북문 앞마당(높이 4) → 장마당(3, 거점) → 동쪽 단(5)의 저울 회관(2층 + 금고 지하) · 서쪽 빚꾼 여인숙 · 남서 모래 투기장(관중석 4, 바닥 1) · 남동 뒷골목(2, 등이 꺼져 발이 느려짐) → 숨은 체질장(굴). 숨은 길: 뒷골목 사다리 → 창고 지붕(8) → 회관 2층 창. 고유 규칙: 모래등이 깨지거나 꺼진 자리는 느린 시간(slow_time — 어려운 지형). |

## 배치도

![하루장터 배치도](images/lent_market.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [41, 1] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `lent_market_entry` | 조건 없음(항상) | `data/maps/lent_market.json:728` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 하루장터로 | 조건 없음(항상) |

## 안의 장소

### 투기장에서 쫓겨난 자들

`lm_gladiator` · 구역 · `data/maps/lent_market.json:11`

- 적: 왈패 ×2; 버그베어 추적자 ×1; 검투사 ×1
- 살펴볼 것: 찢은 계약서(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`lm_gladiator_chest`)
- 사건: 조우 `lm_gladiator`

### 장터 구정물 웅덩이

`lm_slops` · 구역 · `data/maps/lent_market.json:12`

- 적: 회색 점액 ×1; 젤라틴 큐브 ×1; 황토 젤리 ×1
- 살펴볼 것: 떠 있는 숟가락(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`lm_slops_crate`)
- 사건: 조우 `lm_slops`

### 체질장

`sift_hall` · 층·지하·굴 · 어두움 · `data/maps/lent_market.json:13`

- 적: 조합장 살로메 바인 ×1 (`lm_sand_burned` 그리고 꺼짐(`lm_market_freed`)); 모래시계 조합 경비 ×3 (`lm_sand_burned` 그리고 꺼짐(`lm_market_freed`)); 모래 재는 이 ×1 (`lm_sand_burned` 그리고 꺼짐(`lm_market_freed`))
- 살펴볼 것: 체질하는 상(조사 DC 10)
- 물체·장치: 쏟아지는 통 2개(`lamp_sift_a`, `lamp_sift_b`); 장치 1개(`sift_furnace`); 상자·담긴 물건(잠김) 1개(`sift_chest`)
- 드나드는 길: 벽 뒤 모래 미끄럼길로; 모래 묻은 뚜껑문 아래로
- 사건: 조우 `lm_sift`

### 하루장터 북쪽 길

`wheat_road` · 구역 · 이동 지점 하루장터 북문 · `data/maps/lent_market.json:14`

- 배치된 콘텐츠 없음

### 북문 앞마당

`yard` · 구역 · `data/maps/lent_market.json:15`

- 사람: [까망이](../03_NPC_Database/lent_market__cat_soot.md) (꺼짐(`ct_cruel`)); [펠릭](../03_NPC_Database/lent_market__felik_market.md) (`bt_met`); [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md) ((`lm_market_freed` 또는 꺼짐(`lm_uprising`))); [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md) 2명 (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`))
- 살펴볼 것: 장터 시세판(역사 DC 9)
- 물체·장치: 쏟아지는 통 2개(`lamp_yard_a`, `lamp_yard_b`)

### 하루장터

`plaza` · 구역 · 이동 지점 장마당, 빚꾼 여인숙 · `data/maps/lent_market.json:16`

- 사람: [그릇 장수 밀라](../03_NPC_Database/mila.md); [세모](../03_NPC_Database/lent_market__cat_patch.md) (꺼짐(`ct_cruel`)); [반장갑](../03_NPC_Database/lent_market__cat_mittens.md) (꺼짐(`ct_cruel`)); [버터](../03_NPC_Database/lent_market__cat_butter.md) (꺼짐(`ct_cruel`)); [콩이](../03_NPC_Database/lent_market__bean_market.md) (꺼짐(`wn_mother_left`)); [위니](../03_NPC_Database/lent_market__winny_market.md) (`wn_done`); [마리엘](../03_NPC_Database/lent_market__mariel_market.md) (꺼짐(`wn_mother_left`)); [돌 놓는 페코](../03_NPC_Database/lent_market__peco.md); [감독 바스코](../03_NPC_Database/lent_market__vasco.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)); [느린 일꾼](../03_NPC_Database/duncan.md); [오데트](../03_NPC_Database/lent_market__odette.md); [다리야](../03_NPC_Database/dariya.md) (꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)); [유스](../03_NPC_Database/yus.md) (`lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`)); [여인숙 주인 오르벤](../03_NPC_Database/orven.md); [뱃사공 핌](../03_NPC_Database/pim.md) (`db_pim_leaves` 그리고 꺼짐(`dead_pim`)); [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md) ((`lm_market_freed` 또는 꺼짐(`lm_uprising`))); [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) ((`lm_market_freed` 또는 꺼짐(`lm_uprising`))); [짐꾼](../03_NPC_Database/lent_market__folk_2.md) ((`lm_market_freed` 또는 꺼짐(`lm_uprising`))); [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)); [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md) (`lm_market_freed`); [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) 3명 (`lm_crowd_won`); [우편꾼 델](../03_NPC_Database/lent_market__gd_dell.md) (`gd_out_dell`); [산파 넬라](../03_NPC_Database/lent_market__gd_nella.md) (`gd_out_nella`); [하를](../03_NPC_Database/lent_market__sd_harl.md) (`sd_sold`); [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md) (`sd_sold`); [보미](../03_NPC_Database/lent_market__sd_bomi.md) (`sd_sold`); [저울추 깎는 놀](../03_NPC_Database/lent_market__lm_weigher.md); [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md); [늙은 시계공 하르](../03_NPC_Database/lent_market__lm_clockmaker.md); [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md)
- 적: 조합장 살로메 바인 ×1 (`lm_uprising` 그리고 꺼짐(`lm_market_freed`)); 모래시계 조합 경비 ×4 (`lm_uprising` 그리고 꺼짐(`lm_market_freed`)); 모래 재는 이 ×1 (`lm_uprising` 그리고 꺼짐(`lm_market_freed`))
- 살펴볼 것: 추 한 벌(조사 DC 10), 벽에 걸린 시계들(감지 DC 10)
- 물체·장치: 상자·담긴 물건 3개(`vasco_desk`, `lm_lamp_crate`, `lm_eatery_shelf`); 쏟아지는 통 4개(`lamp_plaza_a`, `lamp_plaza_b`, `lamp_plaza_c`, `lamp_plaza_d`); 장치 1개(`market_bell`)
- 사건: 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md); 조우 `lm_plaza`

### (이름 없는 구역 hall_terrace)

`hall_terrace` · 구역 · `data/maps/lent_market.json:17`

- 사람: [저울지기 벨로](../03_NPC_Database/vello.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)); [조합장 살로메 바인](../03_NPC_Database/salome.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)); [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`))
- 물체·장치: 쏟아지는 통 2개(`lamp_hall_a`, `lamp_hall_b`)
- 드나드는 길: 지붕에서 문서고 창으로; 위층으로 올라가기; 위층으로 올라가기

### 등 꺼진 골목

`back_alley` · 구역 · 이동 지점 등 꺼진 골목 · `data/maps/lent_market.json:18`

- 사람: [할멈](../03_NPC_Database/lent_market__cat_granny.md) (꺼짐(`ct_cruel`)); [거간꾼 트릭](../03_NPC_Database/trick.md) (꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)); [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md) 2명 (꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)); [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md)
- 살펴볼 것: 깨진 모래등(의학 DC 13), 벽의 신발 자국(감지 DC 12), 문에 붙은 딱지(조사 DC 10), 벽의 분필 글씨(감지 DC 5), 침대에 그은 분필 줄(통찰 DC 10), 바닥의 모래(생존 DC 10)
- 물체·장치: 상자·담긴 물건 3개(`alley_crate`, `lm_empty_box`, `lm_ruin_box`)

### (이름 없는 구역 sift_yard)

`sift_yard` · 구역 · `data/maps/lent_market.json:19`

- 사람: [체질꾼 베른](../03_NPC_Database/bern_sifter.md) (꺼짐(`dead_bern_sifter`))
- 물체·장치: 문(잠김) 1개(`sift_yard_door`); 상자·담긴 물건 1개(`yard_goods`)
- 드나드는 길: 모래 묻은 뚜껑문 아래로; 창고 벽 사다리 오르기

### 모래 투기장

`arena_stands` · 구역 · 이동 지점 모래 투기장 · `data/maps/lent_market.json:20`

- 사람: [잠꾸러기](../03_NPC_Database/lent_market__cat_dozy.md) (꺼짐(`ct_cruel`)); [투기장 주인 베르게](../03_NPC_Database/berge.md)

### 모래 투기장

`arena` · 구역 · `data/maps/lent_market.json:21`

- 적: 개 부리는 이 오슬로 ×1 (`lm_bout1` 그리고 꺼짐(`lm_bout1_won`)); 유리 사냥개 ×4 (`lm_bout1` 그리고 꺼짐(`lm_bout1_won`)); 저울 골렘 ×1 (`lm_bout2` 그리고 꺼짐(`lm_bout2_won`)); 유리 사냥개 ×4 (`lm_bout2` 그리고 꺼짐(`lm_bout2_won`)); 느린 칼 하단 ×1 (`lm_bout3` 그리고 꺼짐(`lm_bout3_won`)); 모래시계 조합 경비 ×2 (`lm_bout3` 그리고 꺼짐(`lm_bout3_won`)); 모래 재는 이 ×1 (`lm_bout3` 그리고 꺼짐(`lm_bout3_won`))
- 물체·장치: 쏟아지는 통 4개(`lamp_pit_a`, `lamp_pit_b`, `lamp_pit_c`, `lamp_pit_d`); 장치 3개(`gong_one`, `gong_two`, `gong_three`)
- 사건: 조우 `lm_pit`

### 지붕길

`rooftops` · 구역 · `data/maps/lent_market.json:22`

- 사람: [후추](../03_NPC_Database/lent_market__cat_pepper.md)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`roof_chest`)
- 드나드는 길: 창고 벽 사다리 오르기

### (이름 없는 구역 hall_floor)

`hall_floor` · 구역 · `data/maps/lent_market.json:1559`

- 사람: [저울지기 벨로](../03_NPC_Database/vello.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)); [조합장 살로메 바인](../03_NPC_Database/salome.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`))
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 회관 문서고

`hall_upper` · 구역 · `data/maps/lent_market.json:1241`

- 사람: [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) 2명 (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)); [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`))
- 살펴볼 것: 빌린 하루의 계약서(조사 DC 13), 조합의 신조 액자(역사 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`archive_chest`)
- 드나드는 길: 지붕에서 문서고 창으로; 위층으로 올라가기
- 사건: 조우 `lm_hall`

### (이름 없는 구역 vault_front)

`vault_front` · 구역 · `data/maps/lent_market.json:1249`

- 사람: [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`))
- 적: 저울 골렘 ×1 (`lm_alarm` 그리고 꺼짐(`lm_golem_down`)); 유리 사냥개 ×2 (`lm_alarm` 그리고 꺼짐(`lm_golem_down`))
- 물체·장치: 장치 3개(`glass_black`, `glass_red`, `glass_white`)
- 함정: `vault_spring`
- 드나드는 길: 위층으로 올라가기
- 사건: 조우 `lm_vault`

### 시간 금고

`hall_vault` · 구역 · `data/maps/lent_market.json:1240`

- 살펴볼 것: 먼지 위의 네모 자국(조사 DC 10), 빚 장부(조사 DC 10)
- 물체·장치: 장치 1개(`first_hour_stand`); 상자·담긴 물건(잠김) 1개(`hours_chest`)
- 드나드는 길: 벽 뒤 모래 미끄럼길로

### (이름 없는 구역 debtor_inn)

`debtor_inn` · 구역 · `data/maps/lent_market.json:723`

- 사람: [다리야](../03_NPC_Database/dariya.md) (꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)); [유스](../03_NPC_Database/yus.md) (`lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`)); [여인숙 주인 오르벤](../03_NPC_Database/orven.md); [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) ((`lm_market_freed` 또는 꺼짐(`lm_uprising`)))

### 회관 위층 문서고

`hall_f2` · 층·지하·굴 · `data/maps/lent_market.json:1`

- 사람: [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) 2명 (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)); [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`))
- 살펴볼 것: 빌린 하루의 계약서(조사 DC 13), 조합의 신조 액자(역사 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`archive_chest`)
- 드나드는 길: 지붕에서 문서고 창으로; 위층으로 올라가기

### 시간 금고

`hall_cellar` · 층·지하·굴 · 어두움 · `data/maps/lent_market.json:1`

- 사람: [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`))
- 적: 저울 골렘 ×1 (`lm_alarm` 그리고 꺼짐(`lm_golem_down`)); 유리 사냥개 ×2 (`lm_alarm` 그리고 꺼짐(`lm_golem_down`))
- 살펴볼 것: 먼지 위의 네모 자국(조사 DC 10), 빚 장부(조사 DC 10)
- 물체·장치: 장치 4개(`glass_black`, `glass_red`, `glass_white`, `first_hour_stand`); 문(잠김) 1개(`hours_door`); 상자·담긴 물건(잠김) 1개(`hours_chest`)
- 함정: `vault_spring`
- 드나드는 길: 벽 뒤 모래 미끄럼길로; 위층으로 올라가기

### 저울 회관

`hall` · 건물 1층 · `data/maps/lent_market.json:1518`

도면 메모: 저울 회관 — 1층 창구(조합장 살로메), 2층 문서고(계약서·신조), 지하 금고(모래시계 셋 = 차례, 따기 20)

- 사람: [저울지기 벨로](../03_NPC_Database/vello.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)); [조합장 살로메 바인](../03_NPC_Database/salome.md) (꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`))
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 빚꾼 여인숙

`inn` · 건물 1층 · `data/maps/lent_market.json:1840`

도면 메모: 빚꾼 여인숙 — 다리야와 유스가 묵는 방, 쉼터

- 사람: [다리야](../03_NPC_Database/dariya.md) (꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)); [유스](../03_NPC_Database/yus.md) (`lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`)); [여인숙 주인 오르벤](../03_NPC_Database/orven.md); [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) ((`lm_market_freed` 또는 꺼짐(`lm_uprising`)))

### 저울추 가게

`lm_h_weights` · 건물 1층 · `data/maps/lent_market.json:1887`

도면 메모: 저울추 가게

- 사람: [저울추 깎는 놀](../03_NPC_Database/lent_market__lm_weigher.md)
- 살펴볼 것: 추 한 벌(조사 DC 10)

### 등잔 가게

`lm_h_lamps` · 건물 1층 · `data/maps/lent_market.json:1942`

도면 메모: 등잔 가게

- 사람: [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md)
- 물체·장치: 상자·담긴 물건 1개(`lm_lamp_crate`)

### 늙은 시계공 집

`lm_h_clock` · 건물 1층 · `data/maps/lent_market.json:1985`

도면 메모: 늙은 시계공 집

- 사람: [늙은 시계공 하르](../03_NPC_Database/lent_market__lm_clockmaker.md)
- 살펴볼 것: 벽에 걸린 시계들(감지 DC 10)

### 밥집

`lm_h_eatery` · 건물 1층 · `data/maps/lent_market.json:2048`

도면 메모: 밥집

- 사람: [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md)
- 물체·장치: 상자·담긴 물건 1개(`lm_eatery_shelf`)

### 빈 쪽방

`lm_h_empty` · 건물 1층 · `data/maps/lent_market.json:2091`

도면 메모: 빈 쪽방

- 살펴볼 것: 문에 붙은 딱지(조사 DC 10), 벽의 분필 글씨(감지 DC 5)
- 물체·장치: 상자·담긴 물건 1개(`lm_empty_box`)

### 겹친 쪽방

`lm_h_double` · 건물 1층 · `data/maps/lent_market.json:2093`

도면 메모: 겹친 쪽방

- 사람: [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md)
- 살펴볼 것: 침대에 그은 분필 줄(통찰 DC 10)

### 무너져 가는 쪽방

`lm_h_ruin` · 건물 1층 · `data/maps/lent_market.json:2144`

도면 메모: 무너져 가는 쪽방

- 살펴볼 것: 바닥의 모래(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`lm_ruin_box`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [그릇 장수 밀라](../03_NPC_Database/mila.md) | 하루장터 | 42,44 | lm_small | 항상 | [sq_mila](../04_Dialogue_Database/sq_mila.md) | `33` |
| [후추](../03_NPC_Database/lent_market__cat_pepper.md) | 지붕길 | 66,48 | lm_cats | 항상 | [sq_pepper](../04_Dialogue_Database/sq_pepper.md) | `44` |
| [할멈](../03_NPC_Database/lent_market__cat_granny.md) | 등 꺼진 골목 | 44,61 | lm_cats | 꺼짐(`ct_cruel`) | [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md) | `55` |
| [잠꾸러기](../03_NPC_Database/lent_market__cat_dozy.md) | 모래 투기장 | 12,54 | lm_cats | 꺼짐(`ct_cruel`) | [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md) | `67` |
| [세모](../03_NPC_Database/lent_market__cat_patch.md) | 하루장터 | 51,47 | lm_cats | 꺼짐(`ct_cruel`) | [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md) | `79` |
| [반장갑](../03_NPC_Database/lent_market__cat_mittens.md) | 하루장터 | 10,38 | lm_cats | 꺼짐(`ct_cruel`) | [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md) | `91` |
| [버터](../03_NPC_Database/lent_market__cat_butter.md) | 하루장터 | 23,48 | lm_cats | 꺼짐(`ct_cruel`) | [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md) | `103` |
| [까망이](../03_NPC_Database/lent_market__cat_soot.md) | 북문 앞마당 | 14,23 | lm_cats | 꺼짐(`ct_cruel`) | [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md) | `115` |
| [펠릭](../03_NPC_Database/lent_market__felik_market.md) | 북문 앞마당 | 28,23 | farmer | `bt_met` | [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) | `127` |
| [콩이](../03_NPC_Database/lent_market__bean_market.md) | 하루장터 | 46,34 | red_door | 꺼짐(`wn_mother_left`) | [sq_bean](../04_Dialogue_Database/sq_bean.md) | `139` |
| [위니](../03_NPC_Database/lent_market__winny_market.md) | 하루장터 | 44,34 | red_door | `wn_done` | [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) | `151` |
| [마리엘](../03_NPC_Database/lent_market__mariel_market.md) | 하루장터 | 45,33 | red_door | 꺼짐(`wn_mother_left`) | [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) | `163` |
| [돌 놓는 페코](../03_NPC_Database/lent_market__peco.md) | 하루장터 | 29,46 | lm_small | 항상 | [sq_peco](../04_Dialogue_Database/sq_peco.md) | `175` |
| [감독 바스코](../03_NPC_Database/lent_market__vasco.md) | 하루장터 | 48,38 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | [sq_vasco](../04_Dialogue_Database/sq_vasco.md) | `186` |
| [느린 일꾼](../03_NPC_Database/duncan.md) | 하루장터 | 33,38 | lm_small | 항상 | [sq_duncan](../04_Dialogue_Database/sq_duncan.md) | `198` |
| [오데트](../03_NPC_Database/lent_market__odette.md) | 하루장터 | 23,38 | lm_small | 항상 | [sq_odette](../04_Dialogue_Database/sq_odette.md) | `209` |
| [저울지기 벨로](../03_NPC_Database/vello.md) | (이름 없는 구역 `hall_floor`) | 61,35 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_vello](../04_Dialogue_Database/lm_vello.md) | `225` |
| [조합장 살로메 바인](../03_NPC_Database/salome.md) | (이름 없는 구역 `hall_floor`) | 67,30 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | [lm_salome](../04_Dialogue_Database/lm_salome.md) | `238` |
| [다리야](../03_NPC_Database/dariya.md) | (이름 없는 구역 `debtor_inn`) | 23,29 | lm_folk | 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) | [lm_dariya](../04_Dialogue_Database/lm_dariya.md) | `251` |
| [유스](../03_NPC_Database/yus.md) | (이름 없는 구역 `debtor_inn`) | 25,30 | lm_folk | `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`) | [lm_yus](../04_Dialogue_Database/lm_yus.md) | `264` |
| [여인숙 주인 오르벤](../03_NPC_Database/orven.md) | (이름 없는 구역 `debtor_inn`) | 15,34 | lm_folk | 항상 | [lm_orven](../04_Dialogue_Database/lm_orven.md) | `277` |
| [거간꾼 트릭](../03_NPC_Database/trick.md) | 등 꺼진 골목 | 49,61 | lm_trick | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | [lm_trick](../04_Dialogue_Database/lm_trick.md) | `289` |
| [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md) | 등 꺼진 골목 | 51,60 | lm_trick | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | [lm_knife](../04_Dialogue_Database/lm_knife.md) | `303` |
| [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md) | 등 꺼진 골목 | 48,62 | lm_trick | 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) | [lm_knife](../04_Dialogue_Database/lm_knife.md) | `314` |
| [체질꾼 베른](../03_NPC_Database/bern_sifter.md) | (이름 없는 구역 `sift_yard`) | 67,59 | lm_folk | 꺼짐(`dead_bern_sifter`) | [lm_bern](../04_Dialogue_Database/lm_bern.md) | `325` |
| [투기장 주인 베르게](../03_NPC_Database/berge.md) | 모래 투기장 | 26,52 | lm_pit | 항상 | [lm_berge](../04_Dialogue_Database/lm_berge.md) | `338` |
| [뱃사공 핌](../03_NPC_Database/pim.md) | 하루장터 | 40,32 | lm_folk | `db_pim_leaves` 그리고 꺼짐(`dead_pim`) | [lm_pim](../04_Dialogue_Database/lm_pim.md) | `350` |
| [밀을 파는 사람](../03_NPC_Database/lent_market__folk_0.md) | 하루장터 | 34,40 | lm_folk | (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) | `363` |
| [하루를 사는 노인](../03_NPC_Database/lent_market__folk_1.md) | (이름 없는 구역 `debtor_inn`) | 22,35 | lm_folk | (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) | `375` |
| [짐꾼](../03_NPC_Database/lent_market__folk_2.md) | 하루장터 | 47,46 | lm_folk | (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) | `387` |
| [줄 선 여행자](../03_NPC_Database/lent_market__folk_3.md) | 북문 앞마당 | 30,22 | lm_folk | (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) | [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) | `399` |
| [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md) | 하루장터 | 40,41 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | [lm_stall](../04_Dialogue_Database/lm_stall.md) | `411` |
| [빚꾼 장사꾼](../03_NPC_Database/lent_market__stall_folk.md) | 하루장터 | 40,41 | lm_folk | `lm_market_freed` | [lm_stall_folk](../04_Dialogue_Database/lm_stall_folk.md) | `423` |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md) | 북문 앞마당 | 38,19 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `435` |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md) | 북문 앞마당 | 47,19 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `445` |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__gate_guard_0.md) | (이름 없는 구역 `hall_terrace`) | 56,34 | lm_guild | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `455` |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) | 회관 문서고 | 191,6 | lm_hall_guard | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `465` |
| [모래 재는 이](../03_NPC_Database/lent_market__hall_guard_1.md) | 회관 문서고 | 192,9 | lm_hall_guard | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `475` |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) | 회관 문서고 | 186,9 | lm_hall_guard | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `485` |
| [모래시계 조합 경비](../03_NPC_Database/lent_market__hall_guard_0.md) | (이름 없는 구역 `vault_front`) | 193,27 | lm_hall_guard | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) | [lm_guard](../04_Dialogue_Database/lm_guard.md) | `495` |
| [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) | 하루장터 | 32,43 | lm_debtors | `lm_crowd_won` | [lm_riser](../04_Dialogue_Database/lm_riser.md) | `581` |
| [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) | 하루장터 | 37,44 | lm_debtors | `lm_crowd_won` | [lm_riser](../04_Dialogue_Database/lm_riser.md) | `592` |
| [일어선 빚꾼](../03_NPC_Database/lent_market__riser_0.md) | 하루장터 | 40,45 | lm_debtors | `lm_crowd_won` | [lm_riser](../04_Dialogue_Database/lm_riser.md) | `603` |
| [우편꾼 델](../03_NPC_Database/lent_market__gd_dell.md) | 하루장터 | 38,35 | gate_out | `gd_out_dell` | [gd_dell](../04_Dialogue_Database/gd_dell.md) | `613` |
| [산파 넬라](../03_NPC_Database/lent_market__gd_nella.md) | 하루장터 | 36,40 | gate_out | `gd_out_nella` | [gd_nella](../04_Dialogue_Database/gd_nella.md) | `614` |
| [하를](../03_NPC_Database/lent_market__sd_harl.md) | 하루장터 | 40,30 | lm_folk | `sd_sold` | [sd_harl](../04_Dialogue_Database/sd_harl.md) | `615` |
| [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md) | 하루장터 | 27,48 | lm_folk | `sd_sold` | [sd_ama](../04_Dialogue_Database/sd_ama.md) | `616` |
| [보미](../03_NPC_Database/lent_market__sd_bomi.md) | 하루장터 | 37,45 | lm_folk | `sd_sold` | [sd_bomi](../04_Dialogue_Database/sd_bomi.md) | `617` |
| [저울추 깎는 놀](../03_NPC_Database/lent_market__lm_weigher.md) | 저울추 가게 | 32,28 | folk | 항상 | [st_weigher](../04_Dialogue_Database/st_weigher.md) | `1926` |
| [등잔 가게 미라](../03_NPC_Database/lent_market__lm_lamplighter.md) | 등잔 가게 | 46,28 | folk | 항상 | [st_lamplighter](../04_Dialogue_Database/st_lamplighter.md) | `1970` |
| [늙은 시계공 하르](../03_NPC_Database/lent_market__lm_clockmaker.md) | 늙은 시계공 집 | 14,45 | folk | 항상 | [st_clockmaker](../04_Dialogue_Database/st_clockmaker.md) | `2032` |
| [밥집 도나](../03_NPC_Database/lent_market__lm_cook.md) | 밥집 | 24,44 | folk | 항상 | [st_market_cook](../04_Dialogue_Database/st_market_cook.md) | `2076` |
| [낮에 자는 로브](../03_NPC_Database/lent_market__lm_shift_day.md) | 겹친 쪽방 | 58,58 | folk | 항상 | [st_shift_day](../04_Dialogue_Database/st_shift_day.md) | `2128` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `yus_slow` | — | (이름 없는 구역 `debtor_inn`) | 25,30 | 꺼짐(`lm_dariya_free`) 그리고 꺼짐(`lm_dariya_lost`) |
| `yus_still` | — | (이름 없는 구역 `debtor_inn`) | 25,30 | `lm_dariya_free` 그리고 `lm_sand_burned` 그리고 꺼짐(`lm_dariya_lost`) |
| `reaper_0` | — | 하루장터 북쪽 길 | 36,6 | 항상 |
| `reaper_1` | — | 하루장터 북쪽 길 | 49,9 | 항상 |
| `reaper_2` | — | 하루장터 북쪽 길 | 53,5 | 항상 |
| `sifted_0` | — | 체질장 | 145,15 | 꺼짐(`lm_market_freed`) |
| `sifted_1` | — | 체질장 | 149,15 | 꺼짐(`lm_market_freed`) |
| `sifted_2` | — | 체질장 | 153,15 | 꺼짐(`lm_market_freed`) |
| `sifted_3` | — | 체질장 | 145,20 | 꺼짐(`lm_market_freed`) |
| `sifted_4` | — | 체질장 | 149,20 | 꺼짐(`lm_market_freed`) |
| `sifted_5` | — | 체질장 | 154,20 | 꺼짐(`lm_market_freed`) |
| `sifted_6` | — | 체질장 | 143,24 | 꺼짐(`lm_market_freed`) |
| `sifted_7` | — | 체질장 | 148,25 | 꺼짐(`lm_market_freed`) |
| `returned_0` | — | 하루장터 북쪽 길 | 33,5 | `lm_market_freed` |
| `returned_1` | — | 하루장터 북쪽 길 | 34,11 | `lm_market_freed` |
| `returned_2` | — | 하루장터 북쪽 길 | 39,10 | `lm_market_freed` |
| `returned_3` | — | 하루장터 북쪽 길 | 47,4 | `lm_market_freed` |
| `returned_4` | — | 하루장터 북쪽 길 | 52,11 | `lm_market_freed` |
| `returned_5` | — | 하루장터 북쪽 길 | 55,8 | `lm_market_freed` |
| `dariya_taken` | — | 체질장 | 156,23 | `lm_dariya_lost` |
| `sd_kaya_still` | — | 하루장터 | 38,45 | `sd_sold` 그리고 꺼짐(`sd_given_kaya`) |
| `sd_kaya` | — | 하루장터 | 38,45 | `sd_given_kaya` |
| `lm_sand_tenant` | 바닥의 모래 | 무너져 가는 쪽방 | 48,67 | 항상 |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 투기장에서 쫓겨난 자들 | 왈패 (`tough`) | 2 | 항상 | — | `25` |
| 투기장에서 쫓겨난 자들 | 버그베어 추적자 (`bugbear_stalker`) | 1 | 항상 | — | `27` |
| 투기장에서 쫓겨난 자들 | 검투사 (`gladiator`) | 1 | 항상 | — | `28` |
| 장터 구정물 웅덩이 | 회색 점액 (`gray_ooze`) | 1 | 항상 | — | `29` |
| 장터 구정물 웅덩이 | 젤라틴 큐브 (`gelatinous_cube`) | 1 | 항상 | — | `30` |
| 장터 구정물 웅덩이 | 황토 젤리 (`ochre_jelly`) | 1 | 항상 | — | `31` |
| (이름 없는 구역 `vault_front`) | 저울 골렘 (`sand_golem`) | 1 | `lm_alarm` 그리고 꺼짐(`lm_golem_down`) | — | `504` |
| (이름 없는 구역 `vault_front`) | 유리 사냥개 (`glass_hound`) | 2 | `lm_alarm` 그리고 꺼짐(`lm_golem_down`) | — | `505` |
| 모래 투기장 | 개 부리는 이 오슬로 (`pit_houndmaster`) | 1 | `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) | HP 0%에 물러남 | `508` |
| 모래 투기장 | 유리 사냥개 (`glass_hound`) | 4 | `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) | — | `517` |
| 모래 투기장 | 저울 골렘 (`sand_golem`) | 1 | `lm_bout2` 그리고 꺼짐(`lm_bout2_won`) | — | `521` |
| 모래 투기장 | 유리 사냥개 (`glass_hound`) | 4 | `lm_bout2` 그리고 꺼짐(`lm_bout2_won`) | — | `522` |
| 모래 투기장 | 느린 칼 하단 (`hadan_slowblade`) | 1 | `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) | HP 25%에 물러남 | `527` |
| 모래 투기장 | 모래시계 조합 경비 (`hourglass_guard`) | 2 | `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) | — | `536` |
| 모래 투기장 | 모래 재는 이 (`sand_weigher`) | 1 | `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) | — | `538` |
| 하루장터 | 조합장 살로메 바인 (`salome_vayne`) | 1 | `lm_uprising` 그리고 꺼짐(`lm_market_freed`) | HP 20%에 물러남 | `540` |
| 하루장터 | 모래시계 조합 경비 (`hourglass_guard`) | 4 | `lm_uprising` 그리고 꺼짐(`lm_market_freed`) | — | `555` |
| 하루장터 | 모래 재는 이 (`sand_weigher`) | 1 | `lm_uprising` 그리고 꺼짐(`lm_market_freed`) | — | `557` |
| 체질장 | 조합장 살로메 바인 (`salome_vayne`) | 1 | `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) | HP 20%에 물러남 | `561` |
| 체질장 | 모래시계 조합 경비 (`hourglass_guard`) | 3 | `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) | — | `576` |
| 체질장 | 모래 재는 이 (`sand_weigher`) | 1 | `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) | — | `578` |

### 조우 덧붙임(증원·정예·전리품)

**lm_plaza** 구역 「하루장터」 `data/content/regions/lent_market_encounters.json:5`

- 3라운드 증원(난이도 hard 이상, `salome_plaza`가 살아 있으면): 모래시계 조합 경비 ×1 — 예고 「북문 쪽에서 미늘창 부딪는 소리가 들립니다. 살로메를 쓰러뜨리지 않으면 그쪽 경비가 옵니다」 → 「북문을 지키던 경비가 달려옵니다」

**lm_sift** 구역 「체질장」 `data/content/regions/lent_market_encounters.json:6`


**lm_vault** 구역 「vault_front」 `data/content/regions/lent_market_encounters.json:7`


**lm_hall** 구역 「회관 문서고」 `data/content/regions/lent_market_encounters.json:8`

- 2라운드 증원(난이도 normal 이상): 모래시계 쇠뇌병 ×1, 모래시계 조합 경비 ×1 — 예고 「계단 밑에서 호루라기 소리가 울립니다」 → 「아래층 경비 둘이 계단을 뛰어 올라옵니다」
- 3라운드 증원(난이도 hard 이상): 모래 재는 이 ×1 — 예고 「계단에서 모래 쏟아지는 소리가 들립니다」 → 「저울꾼이 자루를 끌고 올라옵니다」

**lm_pit** 구역 「모래 투기장」 `data/content/regions/lent_market_encounters.json:9`


**lm_slops** 구역 「장터 구정물 웅덩이」 `data/content/regions/wild_more_encounters.json:185`


**lm_gladiator** 구역 「투기장에서 쫓겨난 자들」 `data/content/regions/wild_more_encounters.json:191`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 투기장에서 쫓겨난 자들(`lm_gladiator`), 장터 구정물 웅덩이(`lm_slops`), 하루장터(`plaza`), 모래 투기장(`arena`), 체질장(`sift_hall`), (이름 없는 구역 `vault_front`)(`vault_front`)

## 살펴보기

**찢은 계약서** `lm_gladiator_sign` — 감지 DC 12 · 칸 11,13 · 투기장에서 쫓겨난 자들 · `data/maps/lent_market.json:1026`

- 성공: 조각을 맞춰 보니 「일곱 번 지기로 한다」까지 읽힙니다. 이름 자리에는 주먹으로 친 자국이 있습니다.
- 실패: 찢긴 종이가 흩어져 있습니다.

**떠 있는 숟가락** `lm_slops_sign` — 감지 DC 12 · 칸 72,12 · 장터 구정물 웅덩이 · `data/maps/lent_market.json:1027`

- 성공: 숟가락이 허공에 떠 있습니다. 자세히 보니 떠 있는 게 아니라 무언가 속에 박혀 있습니다. 그 무언가가 이쪽으로 옵니다.
- 실패: 공중에 숟가락이 있습니다. 장터 마술인가 봅니다.

**장터 시세판** `gate_prices` — 역사 DC 9 · 칸 38,18 · 북문 앞마당 · `data/maps/lent_market.json:1029`

- 성공: 시세판에는 시간의 값이 적혀 있습니다. 「한 시간 — 은화 여덟. 하루 — 금화 스물. 한 해 — 조합과 상의.」 맨 밑에는 작은 글씨로 한 줄이 더 있습니다. 「모래는 어디서도 나지 않음. 조합만 가지고 있음.」 어디서도 나지 않는 것을, 조합은 어떻게 이만큼 갖고 있을까요?
- 실패: 한 시간, 하루, 한 해의 값을 적어 놓은 판입니다. 맨 밑의 글씨만 유난히 작은데, 하필 거기에 모래 먼지가 앉아 읽을 수가 없습니다.

**깨진 모래등** `broken_lamp` — 의학 DC 13 · 칸 53,52 · 등 꺼진 골목 · `data/maps/lent_market.json:1049`

- 성공: 쏟아진 모래를 손끝으로 헤치자 호박빛 알갱이 사이에서 얇고 둥근 조각이 나옵니다. [red]아이의 손톱입니다.[/red] — 켜지는 태그 [`lm_nail`](../10_World_State_and_Flags/flags_klmn.md#lm_nail)
- 실패: 호박빛 모래가 쏟아져 있습니다. 발을 들이자 다리가 무릎까지 무거워집니다.

**체질하는 상** `sift_tables` — 조사 DC 10 · 칸 147,17 · 체질장 · `data/maps/lent_market.json:1070`

- 성공: 상 위에 굳은 사람이 누워 있는데, 어깨부터 손목까지 피 한 방울 없이 곱게 갈려 나갔습니다. 옆에는 꼬리표가 달려 있습니다. 「추수꾼, 고요골 길. 넉 달치.」 이런 상이 열두 개이고, 그 가운데 셋은 비어 있습니다. — 켜지는 태그 [`lm_sift_seen`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_seen)
- 실패: 상 위에 굳은 사람이 누워 있습니다. 한쪽 팔이 사포로 민 것처럼 매끈하게 줄었는데 피는 없습니다. 꼬리표는 누가 뒤집어 놓았습니다. — 켜지는 태그 [`lm_sift_seen`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_seen)

**벽의 신발 자국** `roof_scuffs` — 감지 DC 12 · 칸 60,52 · 등 꺼진 골목 · `data/maps/lent_market.json:1092`

- 성공: 창고 벽을 따라 신발 자국이 줄지어 올라갑니다. 동쪽 모퉁이에 낡은 사다리가 있고, 지붕은 회관 뒤까지 이어져 있습니다. 마침 그쪽 문서고 창에는 창살이 없습니다. — 켜지는 태그 [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known)
- 실패: 창고 벽에 신발 자국이 나 있는데, 벽을 걸어 올라가기라도 한 것 같은 높이입니다. 이 길로 다니는 사람이 분명 장터 어딘가에 있을 겁니다.

**먼지 위의 네모 자국** `fenel_note` — 조사 DC 10 · 칸 182,31 · 시간 금고 · `data/maps/lent_market.json:1113`

- 성공: 먼지 위에 네모난 자국이 남아 있습니다. 장부 한 권이 있던 자리입니다. 여기 있던 쪽지는 당신이 이미 읽었습니다.
- 실패: 선반의 먼지가 딱 책 한 권 크기로 네모나게 비어 있습니다. 둘레를 더듬어 봐도 손에 잡히는 것이 없습니다.

**빌린 하루의 계약서** `lent_contract` — 조사 DC 13 · 칸 184,5 · 회관 문서고 · `data/maps/lent_market.json:1604`

- 성공: 계약서에는 갚는 날이 이렇게 정해져 있습니다. 「[letter]빌린 하루는 [gold]그 하루가 저물 때[/gold] 갚는다. 갚지 못하면 하루에 하루를 더한다.[/letter]」 그런데 이 땅에서는 열다섯 해 동안 하루도 저문 적이 없습니다. 갚을 날이 온 적도, 이자가 붙은 적도 없습니다. — 켜지는 태그 [`lm_loophole`](../10_World_State_and_Flags/flags_klmn.md#lm_loophole)
- 실패: 글자는 작고 줄은 끝도 없이 많은데, 갚는 날을 정한 줄로 자꾸 눈이 돌아갑니다. 어딘가 이상합니다. 하지만 그게 어디인지는 짚어 낼 수가 없습니다.

**조합의 신조 액자** `vault_motto` — 역사 DC 12 · 칸 191,4 · 회관 문서고 · `data/maps/lent_market.json:1625`

- 성공: 액자에는 조합의 신조가 적혀 있습니다. 「한낮부터 팔아라. 밤은 덤으로 주어라. 저녁은 맨 끝에, 가장 비싸게 팔아라.」 뒤집어 보니 흰 것, 검은 것, 붉은 것, 모래시계 셋이 차례로 그려져 있습니다. 이것이 금고의 차례입니다.
- 실패: 액자에는 조합의 신조가 적혀 있습니다. 「한낮부터 팔아라. 밤은 덤으로 주어라. 저녁은 맨 끝에, 가장 비싸게 팔아라.」 과연 장사꾼다운 말입니다. 그런데 액자가 벽에서 조금 떠 있네요.

**빚 장부** `debt_ledger` — 조사 DC 10 · 칸 184,33 · 시간 금고 · `data/maps/lent_market.json:1815`

- 성공: 이름마다 빌린 하루와 갚을 하루가 적혀 있습니다. 다리야는 하루를 빌렸는데 갚을 것이 삼천 하루이고, 그 밑에 작은 글씨가 있습니다. 「동생 쪽이 모래가 더 나온다.」 당신은 장부를 통째로 품에 넣습니다. — 켜지는 태그 [`lm_ledger`](../10_World_State_and_Flags/flags_klmn.md#lm_ledger)
- 실패: 장부에는 이름마다 빌린 날과 갚을 날이 적혀 있습니다. 다리야는 하루를 빌려 삼천 하루를 갚아야 한답니다. 작은 글씨까지 볼 틈이 없어, 당신은 장부를 통째로 품에 넣습니다. — 켜지는 태그 [`lm_ledger`](../10_World_State_and_Flags/flags_klmn.md#lm_ledger)

**추 한 벌** `ch_weight_set` — 조사 DC 10 · 칸 33,28 · 저울추 가게 · `data/maps/lent_market.json:1912`

- 성공: '한 시간'이라고 새긴 추가 둘입니다. 하나가 조금 가볍습니다. 가벼운 쪽에 '회관 납품'이라는 꼬리표가 달려 있습니다.
- 실패: 놋쇠 추가 크기대로 늘어서 있습니다.

**벽에 걸린 시계들** `ch_clock_wall` — 감지 DC 10 · 칸 15,44 · 늙은 시계공 집 · `data/maps/lent_market.json:2015`

- 성공: 시계 열셋이 저마다 다른 때를 가리킵니다. 귀를 기울이니 하나만 소리가 나지 않습니다. 멈춘 게 아닙니다. 그 하나만 다른 것들보다 아주 느리게 갑니다.
- 실패: 똑딱 소리가 겹쳐서 빗소리처럼 들립니다.

**문에 붙은 딱지** `ch_empty_bill` — 조사 DC 10 · 칸 47,57 · 빈 쪽방 · `data/maps/lent_market.json:2091`

- 성공: 「[letter]세 들어 살던 이 — 이레치 밀림. 이레 가져감.[/letter]」 이 방에 살던 사람은 방세 대신 한 주를 냈습니다. 침대의 이불은 반듯이 개어져 있습니다.
- 실패: 조합 도장이 찍힌 딱지입니다. 반은 뜯겨 나갔습니다.

**벽의 분필 글씨** `sd_wall` — 감지 DC 5 · 칸 46,55 · 빈 쪽방 · 조건 `sd_sold` · `data/maps/lent_market.json:2091`

- 성공: 이름 넷이 적혀 있던 자리입니다. 문질러 지운 분필 가루가 바닥에 떨어져 있습니다.
- 실패: 벽에 분필 가루가 허옇게 번져 있습니다.

**침대에 그은 분필 줄** `ch_double_bed` — 통찰 DC 10 · 칸 60,57 · 겹친 쪽방 · `data/maps/lent_market.json:2111`

- 성공: 분필 줄로 침대를 반 갈라 놓았습니다. 한쪽에 '낮', 다른 쪽에 '밤'. 줄 위에 사탕이 하나 놓여 있고 '밤 사람 먹어요'라고 적혀 있습니다.
- 실패: 침대 한가운데 분필 줄이 그어져 있습니다.

**바닥의 모래** `ch_sand_floor` — 생존 DC 10 · 칸 47,67 · 무너져 가는 쪽방 · `data/maps/lent_market.json:2163`

- 성공: 모래 위에 비질한 자국이 있습니다. 문가에 모래 한 무더기가 단정하게 쌓여 있습니다.
- 실패: 바닥이 온통 모래입니다. 발이 빠집니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `lm_gladiator_chest` | 상자·담긴 물건(잠김) | 투기장에서 쫓겨난 자들 | 19,13 | 잠김 DC 15<br>안에 든 것: [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×125, [삼지창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#trident) ×1, [와인](../07_Item_and_Equipment_Database/item_food.md#wine) ×2<br>내구 12 · AC 15 | `733` |
| `lm_slops_crate` | 상자·담긴 물건 | 장터 구정물 웅덩이 | 77,12 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×88, [황토 젤리 점액](../07_Item_and_Equipment_Database/item_gear.md#ochre_jelly_slime) ×2, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 8 · AC 15 | `734` |
| `vasco_desk` | 상자·담긴 물건 | 하루장터 | 49,38 | 안에 든 것: [감독의 품삯 장부](../07_Item_and_Equipment_Database/item_misc.md#foreman_ledger) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12<br>주인: `lm_guild`(훔치면 범죄)<br>내구 10 · AC 14 | `736` |
| `lamp_plaza_a` | 쏟아지는 통 | 하루장터 | 33,35 | 부수면 → 빛 sand_plaza_a<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `738` |
| `lamp_plaza_b` | 쏟아지는 통 | 하루장터 | 44,38 | 부수면 → 빛 sand_plaza_b<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `749` |
| `lamp_plaza_c` | 쏟아지는 통 | 하루장터 | 24,38 | 부수면 → 빛 sand_plaza_c<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `760` |
| `lamp_plaza_d` | 쏟아지는 통 | 하루장터 | 36,47 | 부수면 → 빛 sand_plaza_d<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `771` |
| `lamp_yard_a` | 쏟아지는 통 | 북문 앞마당 | 35,21 | 부수면 → 빛 sand_yard_a<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `782` |
| `lamp_yard_b` | 쏟아지는 통 | 북문 앞마당 | 50,21 | 부수면 → 빛 sand_yard_b<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `793` |
| `lamp_hall_a` | 쏟아지는 통 | (이름 없는 구역 `hall_terrace`) | 55,32 | 부수면 → 빛 sand_hall_a<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `804` |
| `lamp_hall_b` | 쏟아지는 통 | (이름 없는 구역 `hall_terrace`) | 55,42 | 부수면 → 빛 sand_hall_b<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `815` |
| `lamp_pit_a` | 쏟아지는 통 | 모래 투기장 | 19,57 | 부수면 → 빛 sand_pit_a<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `826` |
| `lamp_pit_b` | 쏟아지는 통 | 모래 투기장 | 33,57 | 부수면 → 빛 sand_pit_b<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `837` |
| `lamp_pit_c` | 쏟아지는 통 | 모래 투기장 | 19,65 | 부수면 → 빛 sand_pit_c<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `848` |
| `lamp_pit_d` | 쏟아지는 통 | 모래 투기장 | 33,65 | 부수면 → 빛 sand_pit_d<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `859` |
| `lamp_sift_a` | 쏟아지는 통 | 체질장 | 140,18 | 부수면 → 빛 sift_lamp_a<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `870` |
| `lamp_sift_b` | 쏟아지는 통 | 체질장 | 152,24 | 부수면 → 빛 sift_lamp_b<br>쏟아지는 표면: 느린 시간 반경 2칸<br>내구 6 · AC 12 | `881` |
| `sift_yard_door` | 문(잠김) | (이름 없는 구역 `sift_yard`) | 69,62 | 잠김 DC 20<br>내구 35 · AC 19 | `892` |
| `gong_one` | 장치 | 모래 투기장 | 24,58 | 쓸 수 있는 조건: `lm_pit_one`<br>작동 → 깃발 `lm_bout1` 켬 · note {"en": "The cage gate goes up", "ko": "우리 문이 올라갑니다"}<br>내구 30 · AC 19 | `903` |
| `gong_two` | 장치 | 모래 투기장 | 26,58 | 쓸 수 있는 조건: `lm_pit_two`<br>작동 → 깃발 `lm_bout2` 켬 · note {"en": "The great hourglass is turned over", "ko": "큰 모래시계가 뒤집힙니다"}<br>내구 30 · AC 19 | `921` |
| `gong_three` | 장치 | 모래 투기장 | 28,58 | 쓸 수 있는 조건: `lm_pit_three`<br>작동 → 표면 slow_time<br>작동 → 표면 slow_time<br>작동 → 표면 slow_time<br>작동 → 표면 slow_time<br>작동 → 깃발 `lm_bout3` 켬 · note {"en": "Four sand lamps shatter, and sand runs across the floor", "ko": "모래등 넷이 깨지고, 바닥에 모래가 흐릅니다"}<br>내구 30 · AC 19 | `939` |
| `market_bell` | 장치 | 하루장터 | 31,40 | 쓸 수 있는 조건: (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) 그리고 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_share`)<br>작동 → 깃발 `lm_rally` 켬 · note {"en": "The haggling stops dead", "ko": "흥정하던 소리가 뚝 그칩니다"}<br>내구 30 · AC 19 | `963` |
| `sift_furnace` | 장치 | 체질장 | 157,16 | 쓸 수 있는 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_share`)<br>작동 → 깃발 `lm_sand_burned` 켬 · note {"en": "The sand cries out. Above, the lamps burst one by one", "ko": "모래가 웁니다. 위에서 등이 하나씩 터집니다"}<br>내구 30 · AC 19 | `981` |
| `yard_goods` | 상자·담긴 물건 | (이름 없는 구역 `sift_yard`) | 71,65 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×25, [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `998` |
| `alley_crate` | 상자·담긴 물건 | 등 꺼진 골목 | 43,70 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 8 · AC 15 | `999` |
| `roof_chest` | 상자·담긴 물건(잠김) | 지붕길 | 62,47 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [정확의 기름](../07_Item_and_Equipment_Database/item_gear.md#oil_of_accuracy) ×1, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>정해진 전리품: [곡예꾼의 덧신](../07_Item_and_Equipment_Database/magic_accessories.md#tumblers_slippers)<br>내구 12 · AC 15 | `1002` |
| `sift_chest` | 상자·담긴 물건(잠김) | 체질장 | 139,26 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×1, [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) ×2<br>정해진 전리품: [꿰뚫는 눈치의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_keen_insight)<br>내구 12 · AC 15 | `1014` |
| `archive_chest` | 상자·담긴 물건(잠김) | 회관 문서고 | 194,6 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) ×1<br>내구 12 · AC 15 | `1648` |
| `glass_black` | 장치 | (이름 없는 구역 `vault_front`) | 186,27 | 쓸 수 있는 조건: 꺼짐(`lm_vault_open`)<br>작동 → 깃발 `lm_vault_open` 켬(순서 2.0/3.0) · note {"en": "The sand stops halfway", "ko": "모래가 떨어지다 말고 멈춥니다"} · 순서가 틀리면 → 깃발 `lm_alarm` 켬, note {"en": "The great scale in the alcove unfolds its arms. A bell rings", "ko": "벽감에 서 있던 저울이 팔을 뻗습니다. 종이 웁니다"}<br>내구 30 · AC 19 | `1695` |
| `glass_red` | 장치 | (이름 없는 구역 `vault_front`) | 188,27 | 쓸 수 있는 조건: 꺼짐(`lm_vault_open`)<br>작동 → 깃발 `lm_vault_open` 켬(순서 3.0/3.0) · note {"en": "The sand stops halfway", "ko": "모래가 떨어지다 말고 멈춥니다"} · 순서가 틀리면 → 깃발 `lm_alarm` 켬, note {"en": "The great scale in the alcove unfolds its arms. A bell rings", "ko": "벽감에 서 있던 저울이 팔을 뻗습니다. 종이 웁니다"}<br>내구 30 · AC 19 | `1721` |
| `glass_white` | 장치 | (이름 없는 구역 `vault_front`) | 190,27 | 쓸 수 있는 조건: 꺼짐(`lm_vault_open`)<br>작동 → 깃발 `lm_vault_open` 켬(순서 1.0/3.0) · note {"en": "The sand stops halfway", "ko": "모래가 떨어지다 말고 멈춥니다"} · 순서가 틀리면 → 깃발 `lm_alarm` 켬, note {"en": "The great scale in the alcove unfolds its arms. A bell rings", "ko": "벽감에 서 있던 저울이 팔을 뻗습니다. 종이 웁니다"}<br>내구 30 · AC 19 | `1747` |
| `hours_door` | 문(잠김) | 시간 금고 | 187,30 | 잠김 DC 20<br>내구 60 · AC 19 | `1773` |
| `first_hour_stand` | 장치 | 시간 금고 | 188,32 | 작동 → 깃발 `lm_first_hour` 켬 · note {"en": "A single grain rolls inside the ring", "ko": "반지 안쪽에서 모래 한 알이 구릅니다"}<br>내구 30 · AC 19 | `1784` |
| `hours_chest` | 상자·담긴 물건(잠김) | 시간 금고 | 192,33 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) ×2<br>내구 12 · AC 15 | `1802` |
| `lm_lamp_crate` | 상자·담긴 물건 | 등잔 가게 | 43,28 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×10, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2<br>내구 12 · AC 15 | `1967` |
| `lm_eatery_shelf` | 상자·담긴 물건 | 밥집 | 26,44 | 안에 든 것: [흑맥주 스튜](../07_Item_and_Equipment_Database/item_food.md#stout_stew) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 12 · AC 15 | `2073` |
| `lm_empty_box` | 상자·담긴 물건 | 빈 쪽방 | 49,56 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×6<br>내구 12 · AC 15 | `2091` |
| `lm_ruin_box` | 상자·담긴 물건 | 무너져 가는 쪽방 | 49,66 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×11<br>내구 12 · AC 15 | `2160` |

그 밖에 부술 수 있기만 한 물체 1개(목록은 maps.json).

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 벽 뒤 모래 미끄럼길로 | 금고로 기어오르기 | 굴 입구 | 시간 금고 194,32 | 체질장 164,16 | 항상 |
| 모래 묻은 뚜껑문 아래로 | 야적장으로 | 굴 입구 | (이름 없는 구역 `sift_yard`) 70,69 | 체질장 132,16 | 항상 |
| 창고 벽 사다리 오르기 | 뒷골목으로 | 사다리 | (이름 없는 구역 `sift_yard`) 68,52 | 지붕길 68,49 | 항상 |
| 지붕에서 문서고 창으로 | 창밖 지붕으로 | 밧줄 | (이름 없는 구역 `hall_terrace`) 73,34 | 회관 문서고 193,3 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | (이름 없는 구역 `vault_front`) 182,26 | (이름 없는 구역 `hall_floor`) 58,29 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `hall_floor`) 70,29 | 회관 문서고 194,2 | 항상 |

## 숨은 것과 함정

- 함정 `vault_spring` 칸 189,28 — 발견 DC 14, 해체 DC 15, 내성 민첩 DC 14, 4d6 piercing · 해체하면 [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) ×3
- 판정으로만 드러나는 단서: 깨진 모래등(의학 DC 13) → `lm_nail`
- 판정으로만 드러나는 단서: 체질하는 상(조사 DC 10) → `lm_sift_seen`
- 판정으로만 드러나는 단서: 벽의 신발 자국(감지 DC 12) → `lm_roof_known`
- 판정으로만 드러나는 단서: 빌린 하루의 계약서(조사 DC 13) → `lm_loophole`
- 판정으로만 드러나는 단서: 빚 장부(조사 DC 10) → `lm_ledger`

### 출입 제한 구역

| 구역 | 세력 | 허락 조건 | 경고 |
|---|---|---|---|
| 회관 문서고 | lm_hall_guard | (`lm_hall_pass` 또는 `lm_share` 또는 `lm_market_freed`) | 거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라. |
| vault_front | lm_hall_guard | (`lm_hall_pass` 또는 `lm_share` 또는 `lm_market_freed`) | 거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라. |
| 시간 금고 | lm_hall_guard | (`lm_hall_pass` 또는 `lm_share` 또는 `lm_market_freed`) | 거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라. |

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`lm_bout3`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3) | break | {"object": "lamp_pit_a"} | `data/maps/lent_market.json:1309` |
| 깃발이 켜지면 [`lm_bout3`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3) | break | {"object": "lamp_pit_b"} | `data/maps/lent_market.json:1309` |
| 깃발이 켜지면 [`lm_bout3`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3) | break | {"object": "lamp_pit_c"} | `data/maps/lent_market.json:1309` |
| 깃발이 켜지면 [`lm_bout3`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3) | break | {"object": "lamp_pit_d"} | `data/maps/lent_market.json:1309` |
| 깃발이 켜지면 [`lm_sift_known`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_known) | 자물쇠 열림 | {"object": "sift_yard_door"} | `data/maps/lent_market.json:1313` |
| 깃발이 켜지면 [`lm_sift_known`](../10_World_State_and_Flags/flags_klmn.md#lm_sift_known) | 지도 표시 | 체질장으로 가는 야적장 문 {"object": "sift_yard_door"} | `data/maps/lent_market.json:1313` |
| 깃발이 켜지면 [`lm_vault_open`](../10_World_State_and_Flags/flags_klmn.md#lm_vault_open) | 자물쇠 열림 | {"object": "hours_door"} | `data/maps/lent_market.json:1317` |
| 깃발이 켜지면 [`lm_roof_known`](../10_World_State_and_Flags/flags_klmn.md#lm_roof_known) | 지도 표시 | 지붕으로 오르는 사다리 {"cell": [68.0, 52.0]} | `data/maps/lent_market.json:1318` |
| 깃발이 켜지면 [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met) | 지도 표시 | 조합장 — 다리야의 빚 {"spawn": "salome"} | `data/maps/lent_market.json:1319` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_plaza_a"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_plaza_b"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_plaza_c"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_plaza_d"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_yard_a"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_yard_b"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_hall_a"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | break | {"object": "lamp_hall_b"} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | 장치 | {"link": {"cell": [33.0, 37.0], "radius": 2.0, "surface": "slow_time"}} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | 장치 | {"link": {"cell": [44.0, 40.0], "radius": 2.0, "surface": "slow_time"}} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | 장치 | {"link": {"cell": [22.0, 36.0], "radius": 2.0, "surface": "slow_time"}} | `data/maps/lent_market.json:1320` |
| 깃발이 켜지면 [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | 장치 | {"link": {"cell": [47.0, 23.0], "radius": 2.0, "surface": "slow_time"}} | `data/maps/lent_market.json:1320` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `bell_3` | 맵 전체의 빛·색이 바뀜 |
| `bell_4` | 맵 전체의 빛·색이 바뀜 |
| `bell_5` | 맵 전체의 빛·색이 바뀜 |
| `lm_sand_burned` | 구역 `plaza`의 빛·색이 바뀜 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`bt_met`](../10_World_State_and_Flags/flags_abc.md#bt_met) | 나타남: 펠릭 |
| [`ct_cruel`](../10_World_State_and_Flags/flags_abc.md#ct_cruel) | 사라짐: 할멈; 사라짐: 잠꾸러기; 사라짐: 세모; 사라짐: 반장갑; 사라짐: 버터; 사라짐: 까망이 |
| [`db_pim_leaves`](../10_World_State_and_Flags/flags_def.md#db_pim_leaves) | 나타남: 심부름꾼 핌 |
| [`dead_bern_sifter`](../10_World_State_and_Flags/flags_def.md#dead_bern_sifter) | 사라짐: 체질꾼 베른 |
| [`dead_dariya`](../10_World_State_and_Flags/flags_def.md#dead_dariya) | 사라짐: 빚꾼 다리야 |
| [`dead_pim`](../10_World_State_and_Flags/flags_def.md#dead_pim) | 사라짐: 심부름꾼 핌 |
| [`dead_yus`](../10_World_State_and_Flags/flags_def.md#dead_yus) | 사라짐: 유스 |
| [`gd_out_dell`](../10_World_State_and_Flags/flags_ghij.md#gd_out_dell) | 나타남: 우편꾼 델 |
| [`gd_out_nella`](../10_World_State_and_Flags/flags_ghij.md#gd_out_nella) | 나타남: 산파 넬라 |
| [`lm_alarm`](../10_World_State_and_Flags/flags_klmn.md#lm_alarm) | 나타남: 저울 골렘; 나타남: 유리 사냥개 ×2 |
| [`lm_bout1`](../10_World_State_and_Flags/flags_klmn.md#lm_bout1) | 나타남: 개 부리는 이 오슬로; 나타남: 유리 사냥개 ×4 |
| [`lm_bout1_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout1_won) | 사라짐: 개 부리는 이 오슬로; 사라짐: 유리 사냥개 ×4 |
| [`lm_bout2`](../10_World_State_and_Flags/flags_klmn.md#lm_bout2) | 나타남: 저울 골렘; 나타남: 유리 사냥개 ×4 |
| [`lm_bout2_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout2_won) | 사라짐: 저울 골렘; 사라짐: 유리 사냥개 ×4 |
| [`lm_bout3`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3) | 나타남: 느린 칼 하단; 나타남: 모래시계 조합 경비 ×2; 나타남: 모래 재는 이 |
| [`lm_bout3_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout3_won) | 사라짐: 느린 칼 하단; 사라짐: 모래시계 조합 경비 ×2; 사라짐: 모래 재는 이 |
| [`lm_crowd_won`](../10_World_State_and_Flags/flags_klmn.md#lm_crowd_won) | 나타남: 일어선 빚꾼 ×3 |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | 나타남: 유스; 사라짐: 장면 인물 yus_slow; 나타남: 장면 인물 yus_still |
| [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) | 사라짐: 빚꾼 다리야; 사라짐: 유스; 사라짐: 장면 인물 yus_slow; 사라짐: 장면 인물 yus_still; 나타남: 장면 인물 dariya_taken |
| [`lm_golem_down`](../10_World_State_and_Flags/flags_klmn.md#lm_golem_down) | 사라짐: 저울 골렘; 사라짐: 유리 사냥개 ×2 |
| [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) | 사라짐: 거간꾼 트릭; 사라짐: 트릭의 칼잡이 ×2 |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | 사라짐: 감독 바스코; 사라짐: 저울지기 벨로; 사라짐: 조합장 살로메 바인 ×3; 나타남: 밀을 파는 사람; 나타남: 하루를 사는 노인; 나타남: 짐꾼; 나타남: 줄 선 여행자; 사라짐: 조합 가게 점원; 나타남: 빚꾼 장사꾼; 사라짐: 모래시계 조합 경비 ×13; 사라짐: 모래 재는 이 ×3; 사라짐: 장면 인물 sifted_0; 사라짐: 장면 인물 sifted_1; 사라짐: 장면 인물 sifted_2; 사라짐: 장면 인물 sifted_3; 사라짐: 장면 인물 sifted_4; 사라짐: 장면 인물 sifted_5; 사라짐: 장면 인물 sifted_6; 사라짐: 장면 인물 sifted_7; 나타남: 장면 인물 returned_0; 나타남: 장면 인물 returned_1; 나타남: 장면 인물 returned_2; 나타남: 장면 인물 returned_3; 나타남: 장면 인물 returned_4; 나타남: 장면 인물 returned_5 |
| [`lm_sand_burned`](../10_World_State_and_Flags/flags_klmn.md#lm_sand_burned) | 사라짐: 감독 바스코; 사라짐: 저울지기 벨로; 사라짐: 조합장 살로메 바인; 사라짐: 유스; 사라짐: 조합 가게 점원; 사라짐: 모래시계 조합 경비 ×6; 사라짐: 모래 재는 이; 나타남: 조합장 살로메 바인; 나타남: 모래시계 조합 경비 ×3; 나타남: 모래 재는 이; 나타남: 장면 인물 yus_still |
| [`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) | 사라짐: 거간꾼 트릭; 사라짐: 트릭의 칼잡이 ×2 |
| [`lm_uprising`](../10_World_State_and_Flags/flags_klmn.md#lm_uprising) | 사라짐: 감독 바스코; 사라짐: 조합장 살로메 바인; 사라짐: 밀을 파는 사람; 사라짐: 하루를 사는 노인; 사라짐: 짐꾼; 사라짐: 줄 선 여행자; 사라짐: 조합 가게 점원; 사라짐: 모래시계 조합 경비 ×3; 나타남: 조합장 살로메 바인; 나타남: 모래시계 조합 경비 ×4; 나타남: 모래 재는 이 |
| [`sd_given_kaya`](../10_World_State_and_Flags/flags_stuv.md#sd_given_kaya) | 사라짐: 장면 인물 sd_kaya_still; 나타남: 장면 인물 sd_kaya |
| [`sd_sold`](../10_World_State_and_Flags/flags_stuv.md#sd_sold) | 나타남: 하를; 나타남: 밥집 주인; 나타남: 보미; 나타남: 장면 인물 sd_kaya_still |
| [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) | 나타남: 위니 |
| [`wn_mother_left`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother_left) | 사라짐: 콩이; 사라짐: 마리엘 |

- 버티기 전투(구역 「모래 투기장」): 4라운드. 조건 `lm_bout2`. 예고 「둘째 판 — 모래시계가 다 떨어질 때까지 네 라운드를 서 있어라」 → 끝 「모래가 다 떨어졌습니다. 유리로 된 것들이 멈춥니다」 → 켜지는 깃발 [`lm_bout2_won`](../10_World_State_and_Flags/flags_klmn.md#lm_bout2_won)
- 함께 싸우는 아군: 세력 `lm_debtors`, 구역 「하루장터」, 조건 `lm_crowd_won`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [fenel_note](../04_Dialogue_Database/fenel_note.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `fenel_note` — 꺼짐(`fenel_trail_1`) 그리고 (`spared_fenel` 또는 꺼짐(`dead_fenel`)) |
| 대화 | [gd_dell](../04_Dialogue_Database/gd_dell.md) | 의 우편꾼 델에게 말 걸기(칸 38,35) — `gd_out_dell` |
| 대화 | [gd_nella](../04_Dialogue_Database/gd_nella.md) | 의 산파 넬라에게 말 걸기(칸 36,40) — `gd_out_nella` |
| 대화 | [lm_after](../04_Dialogue_Database/lm_after.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 20 — `lm_market_freed` |
| 대화 | [lm_arrive](../04_Dialogue_Database/lm_arrive.md) | 구역 진입:  구역 「」(`plaza`) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_met`) |
| 대화 | [lm_berge](../04_Dialogue_Database/lm_berge.md) | 의 투기장 주인 베르게에게 말 걸기(칸 26,52) |
| 대화 | [lm_bern](../04_Dialogue_Database/lm_bern.md) | 의 체질꾼 베른에게 말 걸기(칸 67,59) — 꺼짐(`dead_bern_sifter`) |
| 대화 | [lm_dariya](../04_Dialogue_Database/lm_dariya.md) | 의 빚꾼 다리야에게 말 걸기(칸 23,29) — 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) |
| 대화 | [lm_folk_0](../04_Dialogue_Database/lm_folk_0.md) | 의 밀을 파는 사람에게 말 걸기(칸 34,40) — (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) |
| 대화 | [lm_folk_1](../04_Dialogue_Database/lm_folk_1.md) | 의 하루를 사는 노인에게 말 걸기(칸 22,35) — (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) |
| 대화 | [lm_folk_2](../04_Dialogue_Database/lm_folk_2.md) | 의 짐꾼에게 말 걸기(칸 47,46) — (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) |
| 대화 | [lm_folk_3](../04_Dialogue_Database/lm_folk_3.md) | 의 줄 선 여행자에게 말 걸기(칸 30,22) — (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) |
| 대화 | [lm_guard](../04_Dialogue_Database/lm_guard.md) | 의 모래시계 조합 경비에게 말 걸기(칸 38,19) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`); 의 모래시계 조합 경비에게 말 걸기(칸 47,19) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`); 의 모래시계 조합 경비에게 말 걸기(칸 56,34) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`); 의 모래시계 조합 경비에게 말 걸기(칸 191,6) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); 의 모래 재는 이에게 말 걸기(칸 192,9) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); 의 모래시계 조합 경비에게 말 걸기(칸 186,9) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`); 의 모래시계 조합 경비에게 말 걸기(칸 193,27) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) |
| 대화 | [lm_knife](../04_Dialogue_Database/lm_knife.md) | 의 트릭의 칼잡이에게 말 걸기(칸 51,60) — 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`); 의 트릭의 칼잡이에게 말 걸기(칸 48,62) — 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) |
| 대화 | [lm_orven](../04_Dialogue_Database/lm_orven.md) | 의 여인숙 주인 오르벤에게 말 걸기(칸 15,34) |
| 대화 | [lm_pim](../04_Dialogue_Database/lm_pim.md) | 의 심부름꾼 핌에게 말 걸기(칸 40,32) — `db_pim_leaves` 그리고 꺼짐(`dead_pim`) |
| 대화 | [lm_rally_talk](../04_Dialogue_Database/lm_rally_talk.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 30 — `lm_rally` 그리고 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) |
| 대화 | [lm_ring_talk](../04_Dialogue_Database/lm_ring_talk.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 40 — `lm_first_hour` |
| 대화 | [lm_riser](../04_Dialogue_Database/lm_riser.md) | 의 일어선 빚꾼에게 말 걸기(칸 32,43) — `lm_crowd_won`; 의 일어선 빚꾼에게 말 걸기(칸 37,44) — `lm_crowd_won`; 의 일어선 빚꾼에게 말 걸기(칸 40,45) — `lm_crowd_won` |
| 대화 | [lm_salome](../04_Dialogue_Database/lm_salome.md) | 의 조합장 살로메 바인에게 말 걸기(칸 67,30) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| 대화 | [lm_stall](../04_Dialogue_Database/lm_stall.md) | 의 조합 가게 점원에게 말 걸기(칸 40,41) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| 대화 | [lm_stall_folk](../04_Dialogue_Database/lm_stall_folk.md) | 의 빚꾼 장사꾼에게 말 걸기(칸 40,41) — `lm_market_freed` |
| 대화 | [lm_trick](../04_Dialogue_Database/lm_trick.md) | 의 거간꾼 트릭에게 말 걸기(칸 49,61) — 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`) |
| 대화 | [lm_vello](../04_Dialogue_Database/lm_vello.md) | 의 저울지기 벨로에게 말 걸기(칸 61,35) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) |
| 대화 | [lm_yus](../04_Dialogue_Database/lm_yus.md) | 의 유스에게 말 걸기(칸 25,30) — `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`) |
| 대화 | [sd_ama](../04_Dialogue_Database/sd_ama.md) | 의 밥집 주인에게 말 걸기(칸 27,48) — `sd_sold` |
| 대화 | [sd_bomi](../04_Dialogue_Database/sd_bomi.md) | 의 보미에게 말 걸기(칸 37,45) — `sd_sold`; 그 자리의 사람에게 말 걸기(칸 38,45) — `sd_sold` 그리고 꺼짐(`sd_given_kaya`); 그 자리의 사람에게 말 걸기(칸 38,45) — `sd_given_kaya` |
| 대화 | [sd_harl](../04_Dialogue_Database/sd_harl.md) | 의 하를에게 말 걸기(칸 40,30) — `sd_sold` |
| 대화 | [sd_wake](../04_Dialogue_Database/sd_wake.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 50 — `sd_sold` |
| 대화 | [sd_wall](../04_Dialogue_Database/sd_wall.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `sd_wall` — `sd_sold` 그리고 꺼짐(`sd_done`) 그리고 꺼짐(`sd_bottle`) |
| 대화 | [sq_bean](../04_Dialogue_Database/sq_bean.md) | 의 콩이에게 말 걸기(칸 46,34) — 꺼짐(`wn_mother_left`) |
| 대화 | [sq_cat_butter](../04_Dialogue_Database/sq_cat_butter.md) | 의 버터에게 말 걸기(칸 23,48) — 꺼짐(`ct_cruel`) |
| 대화 | [sq_cat_dozy](../04_Dialogue_Database/sq_cat_dozy.md) | 의 잠꾸러기에게 말 걸기(칸 12,54) — 꺼짐(`ct_cruel`) |
| 대화 | [sq_cat_granny](../04_Dialogue_Database/sq_cat_granny.md) | 의 할멈에게 말 걸기(칸 44,61) — 꺼짐(`ct_cruel`) |
| 대화 | [sq_cat_mittens](../04_Dialogue_Database/sq_cat_mittens.md) | 의 반장갑에게 말 걸기(칸 10,38) — 꺼짐(`ct_cruel`) |
| 대화 | [sq_cat_patch](../04_Dialogue_Database/sq_cat_patch.md) | 의 세모에게 말 걸기(칸 51,47) — 꺼짐(`ct_cruel`) |
| 대화 | [sq_cat_soot](../04_Dialogue_Database/sq_cat_soot.md) | 의 까망이에게 말 걸기(칸 14,23) — 꺼짐(`ct_cruel`) |
| 대화 | [sq_duncan](../04_Dialogue_Database/sq_duncan.md) | 의 느린 일꾼에게 말 걸기(칸 33,38) |
| 대화 | [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) | 의 펠릭에게 말 걸기(칸 28,23) — `bt_met` |
| 대화 | [sq_mila](../04_Dialogue_Database/sq_mila.md) | 의 그릇 장수 밀라에게 말 걸기(칸 42,44) |
| 대화 | [sq_odette](../04_Dialogue_Database/sq_odette.md) | 의 오데트에게 말 걸기(칸 23,38) |
| 대화 | [sq_peco](../04_Dialogue_Database/sq_peco.md) | 의 돌 놓는 페코에게 말 걸기(칸 29,46) |
| 대화 | [sq_pepper](../04_Dialogue_Database/sq_pepper.md) | 의 후추에게 말 걸기(칸 66,48) |
| 대화 | [sq_vasco](../04_Dialogue_Database/sq_vasco.md) | 의 감독 바스코에게 말 걸기(칸 48,38) — 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| 대화 | [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) | 의 위니에게 말 걸기(칸 44,34) — `wn_done`; 의 마리엘에게 말 걸기(칸 45,33) — 꺼짐(`wn_mother_left`) |
| 대화 | [st_clockmaker](../04_Dialogue_Database/st_clockmaker.md) | 의 늙은 시계공 하르에게 말 걸기(칸 14,45) |
| 대화 | [st_lamplighter](../04_Dialogue_Database/st_lamplighter.md) | 의 등잔 가게 미라에게 말 걸기(칸 46,28) |
| 대화 | [st_market_cook](../04_Dialogue_Database/st_market_cook.md) | 의 밥집 도나에게 말 걸기(칸 24,44) |
| 대화 | [st_returned_a](../04_Dialogue_Database/st_returned_a.md) | 그 자리의 사람에게 말 걸기(칸 33,5) — `lm_market_freed` |
| 대화 | [st_returned_b](../04_Dialogue_Database/st_returned_b.md) | 그 자리의 사람에게 말 걸기(칸 34,11) — `lm_market_freed` |
| 대화 | [st_returned_c](../04_Dialogue_Database/st_returned_c.md) | 그 자리의 사람에게 말 걸기(칸 39,10) — `lm_market_freed` |
| 대화 | [st_returned_d](../04_Dialogue_Database/st_returned_d.md) | 그 자리의 사람에게 말 걸기(칸 47,4) — `lm_market_freed` |
| 대화 | [st_returned_e](../04_Dialogue_Database/st_returned_e.md) | 그 자리의 사람에게 말 걸기(칸 52,11) — `lm_market_freed` |
| 대화 | [st_returned_f](../04_Dialogue_Database/st_returned_f.md) | 그 자리의 사람에게 말 걸기(칸 55,8) — `lm_market_freed` |
| 대화 | [st_shift_day](../04_Dialogue_Database/st_shift_day.md) | 의 낮에 자는 로브에게 말 걸기(칸 58,58) |
| 대화 | [st_weigher](../04_Dialogue_Database/st_weigher.md) | 의 저울추 깎는 놀에게 말 걸기(칸 32,28) |
| 컷신 | [lent_market_arrive](../06_Event_Database/cutscenes.md#lent_market_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [물 밑의 종](../05_Quest_Database/sq_bell_below.md) | 퀘스트 단계 lost (실패) |
| [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) | 퀘스트 단계 carry, 퀘스트 단계 dead_dariya (실패), 퀘스트 단계 ledger, 퀘스트 단계 loop, 퀘스트 단계 loophole (완료), 퀘스트 단계 lost (완료), 퀘스트 단계 met, 퀘스트 단계 paid (완료), 퀘스트 단계 stolen (완료), 퀘스트 단계 voided (완료), 퀘스트 단계 won (완료), 퀘스트 시작 |
| [고양이 회의](../05_Quest_Database/sq_cat_council.md) | 퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 roof, 퀘스트 단계 truth, 퀘스트 시작 |
| [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | 퀘스트 단계 sent, 퀘스트 단계 shut (실패), 퀘스트 단계 sold |
| [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 퀘스트 단계 clue, 퀘스트 단계 dog, 퀘스트 시작 |
| [모래의 출처](../05_Quest_Database/sq_sand_source.md) | 퀘스트 단계 bern, 퀘스트 단계 burned (완료), 퀘스트 단계 carts, 퀘스트 단계 crowd, 퀘스트 단계 exposed (완료), 퀘스트 단계 nail, 퀘스트 단계 seen, 퀘스트 단계 share (완료), 퀘스트 단계 witness, 퀘스트 시작 |
| [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) | 퀘스트 단계 ama, 퀘스트 단계 bomi, 퀘스트 단계 bottle, 퀘스트 단계 guild (완료), 퀘스트 단계 harl, 퀘스트 단계 harl_end (완료), 퀘스트 단계 kaya (완료), 퀘스트 단계 vello, 퀘스트 단계 wake, 퀘스트 시작 |
| [시간 금고](../05_Quest_Database/sq_vault.md) | 퀘스트 단계 alarm, 퀘스트 단계 golem, 퀘스트 단계 gone (완료), 퀘스트 단계 kept (완료), 퀘스트 단계 open, 퀘스트 단계 returned (완료), 퀘스트 단계 ring, 퀘스트 단계 sold (완료), 퀘스트 단계 ways, 퀘스트 시작 |
| [받지 못한 품삯](../05_Quest_Database/sq_wages.md) | 퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 단계 won, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) | 대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1 ×3 |
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 낮에 자는 로브 `lm_shift_day`<br>시체 — 모래 재는 이 `rise_guard_2` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`)<br>시체 — 모래시계 조합 경비 `sift_guard_3` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [감독의 품삯 장부](../07_Item_and_Equipment_Database/item_misc.md#foreman_ledger) | 물체·상자 `vasco_desk` |
| [개 부리는 이의 두건](../07_Item_and_Equipment_Database/magic_accessories.md#houndmasters_hood) | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 3 |
| [거미줄 수류탄](../07_Item_and_Equipment_Database/item_gear.md#web_grenade) | 시체 — 모래 재는 이 `rise_guard_2` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`)<br>시체 — 모래시계 조합 경비 `rise_guard_4` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 품·시체 — 산파 넬라 `gd_nella` — 조건: `gd_out_nella`<br>품·시체 — 늙은 시계공 하르 `lm_clockmaker`<br>시체 — 모래 재는 이 `sift_guard_2` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 모래시계 조합 경비 9명(총 ×9)<br>품·시체 — 모래시계 조합 경비 6명(총 ×6)<br>품·시체 — 트릭의 칼잡이 2명(총 ×2)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) 2명(총 ×2)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [곡예꾼의 덧신](../07_Item_and_Equipment_Database/magic_accessories.md#tumblers_slippers) | 정해진 상자 `roof_chest` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 투기장 주인 베르게 `berge`<br>품·시체 — 체질꾼 베른 `bern` — 조건: 꺼짐(`dead_bern_sifter`)<br>품·시체 — 빚꾼 다리야 `dariya` — 조건: 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)<br>품·시체 — 느린 일꾼 `duncan`<br>품·시체 — 펠릭 `felik_market` — 조건: `bt_met`<br>품·시체 — 밀을 파는 사람 `folk_0` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 하루를 사는 노인 `folk_1` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 줄 선 여행자 `folk_3` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 우편꾼 델 `gd_dell` — 조건: `gd_out_dell`<br>품·시체 — 산파 넬라 `gd_nella` — 조건: `gd_out_nella`<br>품·시체 — 늙은 시계공 하르 `lm_clockmaker`<br>품·시체 — 밥집 도나 `lm_cook`<br>품·시체 — 등잔 가게 미라 `lm_lamplighter`<br>품·시체 — 낮에 자는 로브 `lm_shift_day`<br>품·시체 — 저울추 깎는 놀 `lm_weigher`<br>품·시체 — 마리엘 `mariel_market` — 조건: 꺼짐(`wn_mother_left`)<br>품·시체 — 그릇 장수 밀라 `mila`<br>품·시체 — 오데트 `odette`<br>품·시체 — 여인숙 주인 오르벤 `orven`<br>품·시체 — 돌 놓는 페코 `peco`<br>품·시체 — 심부름꾼 핌 `pim_runner` — 조건: `db_pim_leaves` 그리고 꺼짐(`dead_pim`)<br>품·시체 — 조합장 살로메 바인 `salome` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 밥집 주인 `sd_ama` — 조건: `sd_sold`<br>품·시체 — 보미 `sd_bomi` — 조건: `sd_sold`<br>품·시체 — 하를 `sd_harl` — 조건: `sd_sold`<br>품·시체 — 빚꾼 장사꾼 `stall_folk` — 조건: `lm_market_freed`<br>품·시체 — 조합 가게 점원 `stall_guild` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 감독 바스코 `vasco` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 저울지기 벨로 `vello` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>품·시체 — 위니 `winny_market` — 조건: `wn_done`<br>품·시체 — 유스 `yus_well` — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`) |
| [관문 셰리](../07_Item_and_Equipment_Database/item_food.md#portal_sherry) | 시체 — 모래시계 조합 경비 `rise_guard_4` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [괴수 사냥 글레이브](../07_Item_and_Equipment_Database/magic_weapons.md#beasthunter_glaive) | 이름 있는 전리품 — 개 부리는 이 오슬로 `houndmaster` — 조건: `lm_bout1` 그리고 꺼짐(`lm_bout1_won`) |
| [교묘한 움직임의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_guileful_movement) | 시체 — 모래시계 조합 경비 `rise_guard_1` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [구수한 맥주](../07_Item_and_Equipment_Database/item_food.md#malty_beer) | 시체 — 모래 재는 이 `rise_guard_2` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 품·시체 — 늙은 시계공 하르 `lm_clockmaker`<br>품·시체 — 밥집 도나 `lm_cook`<br>품·시체 — 마리엘 `mariel_market` — 조건: 꺼짐(`wn_mother_left`) |
| [귀부 와인](../07_Item_and_Equipment_Database/item_food.md#noble_rot_wine) | 시체 — 모래시계 조합 경비 `sift_guard_0` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [그레이비 감자튀김](../07_Item_and_Equipment_Database/item_food.md#gravy_fries) | 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `lm_gladiator_chest`(잠김 DC 15) ×125<br>물체·상자 `lm_slops_crate` ×88<br>물체·상자 `vasco_desk` ×12<br>물체·상자 `yard_goods` ×25<br>물체·상자 `alley_crate` ×18<br>물체·상자 `roof_chest`(잠김 DC 15) ×90<br>물체·상자 `sift_chest`(잠김 DC 15) ×80<br>물체·상자 `archive_chest`(잠김 DC 15) ×70<br>물체·상자 `hours_chest`(잠김 DC 15) ×140<br>물체·상자 `lm_lamp_crate` ×10<br>물체·상자 `lm_empty_box` ×6<br>물체·상자 `lm_ruin_box` ×11<br>품·시체 — 투기장 주인 베르게 `berge` ×59<br>품·시체 — 체질꾼 베른 `bern` ×18 — 조건: 꺼짐(`dead_bern_sifter`)<br>시체 — 모래시계 조합 경비 9명(총 ×169)<br>시체 — 모래 재는 이 3명(총 ×83)<br>품·시체 — 빚꾼 다리야 `dariya` ×29 — 조건: 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`)<br>품·시체 — 느린 일꾼 `duncan` ×7<br>품·시체 — 펠릭 `felik_market` ×3 — 조건: `bt_met`<br>품·시체 — 밀을 파는 사람 `folk_0` ×56 — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 하루를 사는 노인 `folk_1` ×15 — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 짐꾼 `folk_2` ×52 — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 줄 선 여행자 `folk_3` ×48 — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 모래시계 조합 경비 6명(총 ×210)<br>품·시체 — 우편꾼 델 `gd_dell` ×4 — 조건: `gd_out_dell`<br>품·시체 — 산파 넬라 `gd_nella` ×10 — 조건: `gd_out_nella`<br>시체 — 느린 칼 하단 `hadan` ×16 — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`)<br>품·시체 — 모래 재는 이 `hall_guard_1` ×20 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>시체 — 개 부리는 이 오슬로 `houndmaster` ×20 — 조건: `lm_bout1` 그리고 꺼짐(`lm_bout1_won`)<br>품·시체 — 늙은 시계공 하르 `lm_clockmaker` ×12<br>품·시체 — 밥집 도나 `lm_cook` ×9<br>품·시체 — 등잔 가게 미라 `lm_lamplighter` ×11<br>품·시체 — 낮에 자는 로브 `lm_shift_day` ×14<br>품·시체 — 저울추 깎는 놀 `lm_weigher` ×10<br>품·시체 — 마리엘 `mariel_market` ×3 — 조건: 꺼짐(`wn_mother_left`)<br>품·시체 — 그릇 장수 밀라 `mila` ×3<br>품·시체 — 오데트 `odette` ×14<br>품·시체 — 여인숙 주인 오르벤 `orven` ×37<br>품·시체 — 돌 놓는 페코 `peco` ×13<br>품·시체 — 심부름꾼 핌 `pim_runner` ×35 — 조건: `db_pim_leaves` 그리고 꺼짐(`dead_pim`)<br>품·시체 — 일어선 빚꾼 3명(총 ×154)<br>품·시체 — 조합장 살로메 바인 `salome` ×24 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>시체 — 조합장 살로메 바인 2명(총 ×43)<br>품·시체 — 밥집 주인 `sd_ama` ×16 — 조건: `sd_sold`<br>품·시체 — 보미 `sd_bomi` ×18 — 조건: `sd_sold`<br>품·시체 — 하를 `sd_harl` ×55 — 조건: `sd_sold`<br>품·시체 — 빚꾼 장사꾼 `stall_folk` ×20 — 조건: `lm_market_freed`<br>품·시체 — 조합 가게 점원 `stall_guild` ×19 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 거간꾼 트릭 `trick` ×85 — 조건: 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)<br>품·시체 — 트릭의 칼잡이 2명(총 ×120)<br>품·시체 — 감독 바스코 `vasco` ×29 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 저울지기 벨로 `vello` ×96 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>품·시체 — 위니 `winny_market` ×9 — 조건: `wn_done`<br>품·시체 — 유스 `yus_well` ×44 — 조건: `lm_dariya_free` 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_yus`)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) 2명(총 ×25)<br>증원 시체 — 모래 재는 이(조우 `lm_hall`) ×22<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) ×26 |
| [기름때 병](../07_Item_and_Equipment_Database/item_gear.md#grease_bottle) | 시체 — 모래시계 조합 경비 `rise_guard_3` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `lm_lamp_crate` ×2 |
| [기본 독](../07_Item_and_Equipment_Database/item_gear.md#basic_poison) | 품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`)) |
| [기품 있는 레이피어](../07_Item_and_Equipment_Database/magic_weapons.md#gallant_rapier) | 이름 있는 전리품 — 느린 칼 하단 `hadan` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) |
| [꿰뚫는 눈치의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#ring_of_keen_insight) | 정해진 상자 `sift_chest` |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 시체 — 검투사 `lm_gladiator_0` |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 줄 선 여행자 `folk_3` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 조합장 살로메 바인 `salome` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [노름꾼의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#gamblers_ring) | 이름 있는 전리품 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [노움 로제](../07_Item_and_Equipment_Database/item_food.md#gnomish_blush) | 시체 — 모래시계 조합 경비 `rise_guard_3` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [녹슨 고리쇠](../07_Item_and_Equipment_Database/item_misc.md#rusty_buckle) | 품·시체 — 모래 재는 이 `hall_guard_1` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>증원 시체 — 모래 재는 이(조우 `lm_hall`) |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 시체 — 개 부리는 이 오슬로 `houndmaster` — 조건: `lm_bout1` 그리고 꺼짐(`lm_bout1_won`)<br>품·시체 — 오데트 `odette`<br>시체 — 모래시계 조합 경비 2명(총 ×2)<br>시체 — 모래 재는 이 `sift_guard_2` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [놋쇠 독주](../07_Item_and_Equipment_Database/item_food.md#brass_scrangle) | 품·시체 — 모래시계 조합 경비 `gate_guard_0` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`)<br>시체 — 모래 재는 이 `sift_guard_2` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [느린 칼의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#slowblade_boots) | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 2 |
| [늙은 호박](../07_Item_and_Equipment_Database/item_food.md#pumpkin) | 품·시체 — 투기장 주인 베르게 `berge` |
| [단단한 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#hard_cheese_wedge) | 품·시체 — 위니 `winny_market` — 조건: `wn_done` |
| [도둑 도구](../07_Item_and_Equipment_Database/item_tool.md#thieves_tools) | 품·시체 — 거간꾼 트릭 `trick` — 조건: 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)<br>품·시체 — 트릭의 칼잡이 2명(총 ×2) |
| [독 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_poison_resistance) | 증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [돼지 다리 구이](../07_Item_and_Equipment_Database/item_food.md#grilled_pork_leg) | 시체 — 모래시계 조합 경비 `bout_second_1` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) |
| [돼지 머리](../07_Item_and_Equipment_Database/item_food.md#pigs_head) | 품·시체 — 산파 넬라 `gd_nella` — 조건: `gd_out_nella` |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 품·시체 — 펠릭 `felik_market` — 조건: `bt_met` |
| [맥주 한 주전자](../07_Item_and_Equipment_Database/item_food.md#pitcher_of_beer) | 품·시체 — 밥집 도나 `lm_cook` |
| [멋진 도약 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_glorious_vaulting) | 시체 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 시체 — 왈패 2명(총 ×2) |
| [모닝스타](../07_Item_and_Equipment_Database/basic_weapons_armor.md#morningstar) | 시체 — 버그베어 추적자 `lm_gladiator_1` |
| [모래시계 조합 인장](../07_Item_and_Equipment_Database/magic_accessories.md#guild_seal) | 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1 |
| [버섯 수프](../07_Item_and_Equipment_Database/item_food.md#mushroom_soup) | 품·시체 — 등잔 가게 미라 `lm_lamplighter` |
| [별쇠 부스러기](../07_Item_and_Equipment_Database/item_material.md#star_iron_crumb) | 시체 — 유리 사냥개 `vault_glass_1` — 조건: `lm_alarm` 그리고 꺼짐(`lm_golem_down`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `yard_goods`<br>대화 [lm_orven/greet](../04_Dialogue_Database/lm_orven.md#node-greet) 선택지 2 |
| [보물창고 레드](../07_Item_and_Equipment_Database/item_food.md#hoard_red) | 품·시체 — 모래시계 조합 경비 `hall_guard_2` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) |
| [붉은 피망](../07_Item_and_Equipment_Database/item_food.md#red_pepper) | 시체 — 모래시계 조합 경비 `rise_guard_4` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [빌린 하루](../07_Item_and_Equipment_Database/item_potion.md#lent_day) | 대화 [lm_dariya/thanks](../04_Dialogue_Database/lm_dariya.md#node-thanks) 선택지 1 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 느린 일꾼 `duncan`<br>품·시체 — 펠릭 `felik_market` — 조건: `bt_met`<br>품·시체 — 저울추 깎는 놀 `lm_weigher`<br>품·시체 — 그릇 장수 밀라 `mila`<br>대화 [sq_felik_market/buried](../04_Dialogue_Database/sq_felik_market.md#node-buried) ×3 |
| [산골 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#mountain_cheese_wedge) | 품·시체 — 늙은 시계공 하르 `lm_clockmaker` |
| [삶은 눈자루](../07_Item_and_Equipment_Database/item_food.md#boiled_eyestalks) | 대화 [sq_mila/buy](../04_Dialogue_Database/sq_mila.md#node-buy)<br>대화 [sq_mila/void](../04_Dialogue_Database/sq_mila.md#node-void)<br>대화 [sq_mila/sorry](../04_Dialogue_Database/sq_mila.md#node-sorry) |
| [삼겹살 구이](../07_Item_and_Equipment_Database/item_food.md#grilled_pork_belly) | 시체 — 모래 재는 이 `sift_guard_2` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [삼지창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#trident) | 물체·상자 `lm_gladiator_chest`(잠김 DC 15) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `alley_crate`<br>물체·상자 `roof_chest`(잠김 DC 15)<br>시체 — 조합장 살로메 바인 `salome_plaza` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`)<br>증원 시체 — 모래 재는 이(조우 `lm_hall`) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `sift_chest`(잠김 DC 15) |
| [수도원 불와인](../07_Item_and_Equipment_Database/item_food.md#monastery_firewine) | 품·시체 — 낮에 자는 로브 `lm_shift_day` |
| [수사슴 토닉](../07_Item_and_Equipment_Database/item_food.md#stag_tonic) | 품·시체 — 조합 가게 점원 `stall_guild` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 품·시체 — 우편꾼 델 `gd_dell` — 조건: `gd_out_dell`<br>시체 — 모래시계 조합 경비 `sift_guard_1` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [시간 모래 한 줌](../07_Item_and_Equipment_Database/item_gear.md#hourglass_sand) | 물체·상자 `yard_goods`<br>물체·상자 `sift_chest`(잠김 DC 15) ×2<br>물체·상자 `archive_chest`(잠김 DC 15)<br>물체·상자 `hours_chest`(잠김 DC 15) ×2<br>품·시체 — 밀을 파는 사람 `folk_0` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 짐꾼 `folk_2` — 조건: (`lm_market_freed` 또는 꺼짐(`lm_uprising`))<br>품·시체 — 모래시계 조합 경비 `gate_guard_2` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`)<br>품·시체 — 심부름꾼 핌 `pim_runner` — 조건: `db_pim_leaves` 그리고 꺼짐(`dead_pim`)<br>품·시체 — 조합장 살로메 바인 `salome` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 하를 `sd_harl` — 조건: `sd_sold`<br>품·시체 — 빚꾼 장사꾼 `stall_folk` — 조건: `lm_market_freed`<br>품·시체 — 감독 바스코 `vasco` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`)<br>품·시체 — 저울지기 벨로 `vello` ×3 — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 품·시체 — 트릭의 칼잡이 2명(총 ×2) |
| [시큼한 빵](../07_Item_and_Equipment_Database/item_food.md#sourdough_bread) | 시체 — 모래시계 조합 경비 `bout_second_0` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) |
| [어둠 엘프 독](../07_Item_and_Equipment_Database/item_gear.md#dark_elf_poison) | 시체 — 모래시계 조합 경비 `bout_second_1` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 품·시체 — 모래시계 조합 경비 `gate_guard_0` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`) |
| [어치 고기](../07_Item_and_Equipment_Database/item_food.md#bluejay) | 시체 — 모래시계 조합 경비 `rise_guard_0` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [언덕 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_hill_giant_strength) | 품·시체 — 투기장 주인 베르게 `berge`<br>품·시체 — 일어선 빚꾼 3명(총 ×3) |
| [엘프 레드 와인](../07_Item_and_Equipment_Database/item_food.md#elven_red) | 품·시체 — 조합장 살로메 바인 `salome` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 시체 — 모래시계 조합 경비 `rise_guard_1` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) |
| [연기 화약 폭탄](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_bomb) | 품·시체 — 거간꾼 트릭 `trick` — 조건: 꺼짐(`lm_heist_returned`) 그리고 꺼짐(`lm_trick_gone`)<br>품·시체 — 트릭의 칼잡이 2명(총 ×2)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) | 대화 [sq_odette/own](../04_Dialogue_Database/sq_odette.md#node-own)<br>대화 [sq_odette/told](../04_Dialogue_Database/sq_odette.md#node-told)<br>대화 [sq_odette/pay](../04_Dialogue_Database/sq_odette.md#node-pay)<br>대화 [sq_odette/sold](../04_Dialogue_Database/sq_odette.md#node-sold)<br>대화 [sq_odette/gave](../04_Dialogue_Database/sq_odette.md#node-gave) |
| [와인](../07_Item_and_Equipment_Database/item_food.md#wine) | 물체·상자 `lm_gladiator_chest`(잠김 DC 15) ×2 |
| [와인 한 병](../07_Item_and_Equipment_Database/item_food.md#carafe_of_wine) | 품·시체 — 심부름꾼 핌 `pim_runner` — 조건: `db_pim_leaves` 그리고 꺼짐(`dead_pim`) |
| [우유](../07_Item_and_Equipment_Database/item_food.md#milk) | 품·시체 — 체질꾼 베른 `bern` — 조건: 꺼짐(`dead_bern_sifter`) |
| [우유 한 사발](../07_Item_and_Equipment_Database/item_food.md#milk_bowl) | 품·시체 — 감독 바스코 `vasco` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) | 대화 [sq_vasco/give](../04_Dialogue_Database/sq_vasco.md#node-give)<br>대화 [sq_vasco/all](../04_Dialogue_Database/sq_vasco.md#node-all)<br>대화 [sq_vasco/bribe](../04_Dialogue_Database/sq_vasco.md#node-bribe) |
| [이상한 남은 음식](../07_Item_and_Equipment_Database/item_food.md#odd_leftovers) | 시체 — 모래시계 조합 경비 `bout_second_1` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`) |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 시체 — 유리 사냥개 8명(총 ×8)<br>시체 — 저울 골렘 `bout_golem` — 조건: `lm_bout2` 그리고 꺼짐(`lm_bout2_won`) |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 시체 — 모래시계 조합 경비 6명(총 ×6)<br>시체 — 모래 재는 이 2명(총 ×2)<br>시체 — 조합장 살로메 바인 `salome_plaza` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`)<br>증원 시체 — 모래 재는 이(조우 `lm_hall`) |
| [정글 불술](../07_Item_and_Equipment_Database/item_food.md#jungle_fireswill) | 품·시체 — 모래시계 조합 경비 `gate_guard_2` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_uprising`) 그리고 꺼짐(`lm_sand_burned`)<br>품·시체 — 하를 `sd_harl` — 조건: `sd_sold`<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [정신 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_psychic_resistance) | 대화 [sq_mila/buy](../04_Dialogue_Database/sq_mila.md#node-buy)<br>대화 [sq_mila/void](../04_Dialogue_Database/sq_mila.md#node-void) |
| [정확의 기름](../07_Item_and_Equipment_Database/item_gear.md#oil_of_accuracy) | 물체·상자 `roof_chest`(잠김 DC 15) |
| [조합장의 셈 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#vayne_cane) | 대화 [lm_after/fought](../04_Dialogue_Database/lm_after.md#node-fought) 선택지 1<br>대화 [lm_after/burned](../04_Dialogue_Database/lm_after.md#node-burned) 선택지 1 |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 느린 칼 하단 `hadan` — 조건: `lm_bout3` 그리고 꺼짐(`lm_bout3_won`)<br>시체 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) |
| [중쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#heavy_crossbow) | 시체 — 왈패 2명(총 ×2) |
| [쥐 꼬치 튀김](../07_Item_and_Equipment_Database/item_food.md#fried_rat_skewer) | 품·시체 — 낮에 자는 로브 `lm_shift_day` |
| [지팡이 브랜디](../07_Item_and_Equipment_Database/item_food.md#staff_brandy) | 품·시체 — 모래 재는 이 `hall_guard_1` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) |
| [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear) | 시체 — 검투사 `lm_gladiator_0` |
| [첫 시간](../07_Item_and_Equipment_Database/magic_accessories.md#first_hour) | 대화 [lm_ring_talk/start](../04_Dialogue_Database/lm_ring_talk.md#node-start) 선택지 1 |
| [체질꾼의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#sifters_gloves) | 대화 [lm_bern/gloves](../04_Dialogue_Database/lm_bern.md#node-gloves) 선택지 1 |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `lm_slops_crate`<br>대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1 ×2 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 시체 — 모래시계 조합 경비 5명(총 ×5)<br>품·시체 — 모래시계 조합 경비 `hall_guard_0` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>품·시체 — 모래 재는 이 `hall_guard_1` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>시체 — 모래 재는 이 `rise_guard_2` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`)<br>증원 시체 — 모래 재는 이(조우 `lm_hall`) |
| [커피](../07_Item_and_Equipment_Database/item_food.md#coffee) | 시체 — 모래시계 조합 경비 `rise_guard_1` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 느린 일꾼 `duncan`<br>시체 — 왈패 `lm_gladiator_2`<br>품·시체 — 돌 놓는 페코 `peco`<br>품·시체 — 보미 `sd_bomi` — 조건: `sd_sold`<br>품·시체 — 하를 `sd_harl` — 조건: `sd_sold`<br>품·시체 — 조합 가게 점원 `stall_guild` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 함정 `vault_spring` 해체(DC 15) ×3<br>시체 — 유리 사냥개 4명(총 ×4)<br>시체 — 저울 골렘 `vault_golem` — 조건: `lm_alarm` 그리고 꺼짐(`lm_golem_down`) |
| [토마토](../07_Item_and_Equipment_Database/item_food.md#tomato) | 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) |
| [토막 낸 돼지고기](../07_Item_and_Equipment_Database/item_food.md#chopped_up_pig) | 시체 — 왈패 `lm_gladiator_2` |
| [통숙성 브랜디](../07_Item_and_Equipment_Database/item_food.md#barrel_aged_brandy) | 시체 — 모래시계 조합 경비 `rise_guard_3` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [투기장 유리 곡도](../07_Item_and_Equipment_Database/magic_weapons.md#pit_glass_scimitar) | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 1 |
| [투석구](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sling) | 품·시체 — 일어선 빚꾼 3명(총 ×3) |
| [투창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#javelin) | 시체 — 버그베어 추적자 `lm_gladiator_1` |
| [해기스](../07_Item_and_Equipment_Database/item_food.md#haggis) | 시체 — 모래시계 조합 경비 `rise_guard_4` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [해독제](../07_Item_and_Equipment_Database/item_potion.md#antidote) | 증원 시체 — 모래 재는 이(조우 `lm_hall`) |
| [핼버드](../07_Item_and_Equipment_Database/basic_weapons_armor.md#halberd) | 시체 — 모래시계 조합 경비 9명(총 ×9)<br>품·시체 — 모래시계 조합 경비 6명(총 ×6)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) 2명(총 ×2)<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [햄스터 구이](../07_Item_and_Equipment_Database/item_food.md#grilled_hamster) | 증원 시체 — 모래시계 조합 경비(조우 `lm_hall`) |
| [햇 진판델](../07_Item_and_Equipment_Database/item_food.md#young_zinfandel) | 시체 — 모래시계 조합 경비 `sift_guard_1` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [호박 수프](../07_Item_and_Equipment_Database/item_food.md#pumpkin_soup) | 품·시체 — 돌 놓는 페코 `peco`<br>시체 — 모래시계 조합 경비 `sift_guard_0` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 품·시체 — 마리엘 `mariel_market` — 조건: 꺼짐(`wn_mother_left`) |
| [황토 젤리 점액](../07_Item_and_Equipment_Database/item_gear.md#ochre_jelly_slime) | 물체·상자 `lm_slops_crate` ×2 |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 산파 넬라 `gd_nella` — 조건: `gd_out_nella`<br>품·시체 — 모래시계 조합 경비 `hall_guard_3` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>품·시체 — 위니 `winny_market` — 조건: `wn_done` |
| [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) | 물체·상자 `lm_gladiator_chest`(잠김 DC 15) |
| [흑맥주 스튜](../07_Item_and_Equipment_Database/item_food.md#stout_stew) | 물체·상자 `lm_eatery_shelf` |
| [흔들리는 갑판 럼](../07_Item_and_Equipment_Database/item_food.md#rolling_deck_rum) | 시체 — 모래시계 조합 경비 `rise_guard_0` — 조건: `lm_uprising` 그리고 꺼짐(`lm_market_freed`) |
| [흘린 한 시간](../07_Item_and_Equipment_Database/item_material.md#lost_hour) | 시체 — 유리 사냥개 2명(총 ×2)<br>시체 — 모래시계 조합 경비 4명(총 ×4)<br>시체 — 회색 점액 `lm_slops_2`<br>증원 시체 — 모래시계 조합 경비(조우 `lm_plaza`) |
| [흰 버섯](../07_Item_and_Equipment_Database/item_food.md#white_mushroom) | 품·시체 — 모래시계 조합 경비 `hall_guard_0` — 조건: 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`)<br>시체 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `lm_eatery_shelf` ×2 |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_lent_market_12 | 꺼짐(`lm_market_freed`) | 밀을 파는 사람: 외상 되나?<br>여인숙 주인 오르벤: 여긴 외상밖에 안 돼. |
| 마을 사람 말 | gossip_lent_market_13 | `lm_market_freed` | 여인숙 주인 오르벤: 방값은 뭐로 받지?<br>밀을 파는 사람: 돈으로 받게.<br>여인숙 주인 오르벤: 그게 얼만데? |
