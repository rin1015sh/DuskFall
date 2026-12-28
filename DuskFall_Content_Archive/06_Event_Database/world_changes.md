# 맵 변화·종·낙인·결말

256개. 원본 JSON: [events.json](events.json)

## 초소 지하 감방

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `tc_cell_open`이(가) 켜지면 | `tc_cell_open` | 자물쇠 열림 cell_a; 지도 표시 「열린 감방 문」 | — | — | `data/maps/tithe_cells.json:199` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「어… 어? 야, 너 어떻게 나왔어. 들어가. 얼른 들어가!」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/tithe_cells.json:197` |

## 잿개울 골짜기

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `knows_wagon_chest`이(가) 켜지면 | `knows_wagon_chest` | 지도 표시 「식량 궤짝(잠김)」 | — | — | `data/maps/ashbrook_vale.json:823` |
| 맵 변화 | 깃발 `wagon_latch_known`이(가) 켜지면 | `wagon_latch_known` | 자물쇠 열림 wagon_chest | — | — | `data/maps/ashbrook_vale.json:824` |
| 맵 변화 | 깃발 `knows_brush_goblin`이(가) 켜지면 | `knows_brush_goblin` | 지도 표시 「덤불에 숨은 고블린」 | — | — | `data/maps/ashbrook_vale.json:825` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `torvan_met` | 이야기 장면 `refugee_grave` 칸 [83, 102] | — | — | `data/maps/ashbrook_vale.json:846` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `torvan_graves_done` | 이야기 장면 `refugee_grave` 칸 [86, 102] | — | — | `data/maps/ashbrook_vale.json:847` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [75, 105] | — | — | `data/maps/ashbrook_vale.json:848` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [75, 105] | — | — | `data/maps/ashbrook_vale.json:849` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [78, 104] | — | — | `data/maps/ashbrook_vale.json:850` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [78, 104] | — | — | `data/maps/ashbrook_vale.json:851` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [81, 106] | — | — | `data/maps/ashbrook_vale.json:852` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [81, 106] | — | — | `data/maps/ashbrook_vale.json:853` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [75, 114] | — | — | `data/maps/ashbrook_vale.json:854` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [75, 114] | — | — | `data/maps/ashbrook_vale.json:855` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [78, 115] | — | — | `data/maps/ashbrook_vale.json:856` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [78, 115] | — | — | `data/maps/ashbrook_vale.json:857` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [81, 113] | — | — | `data/maps/ashbrook_vale.json:858` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [81, 113] | — | — | `data/maps/ashbrook_vale.json:859` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `goblins_resettled` | 이야기 장면 `settled_in` 칸 [19, 116] | — | — | `data/maps/ashbrook_vale.json:867` |

## 언덕길

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_0`(custom) — 이 나타남 | — | — | `data/maps/ember_road.json:1480` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_1`(custom) — 이 나타남 | — | — | `data/maps/ember_road.json:1481` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_2`(custom) — 이 나타남 | — | — | `data/maps/ember_road.json:1482` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`cut_ember_ashcloaks`) | 배경 `ash_heap_3`(custom) — 이 나타남 | — | — | `data/maps/ember_road.json:1483` |

## 바르탄 영지

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `act1_odric_blackmailed`이(가) 켜지면 | `act1_odric_blackmailed` | 자물쇠 열림 cellar_door; 지도 표시 「서고 열쇠 — 지하 창고」 | — | — | `data/maps/vartan_march.json:1521` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `act1_odric_blackmailed` | 이야기 장면 `tithe_taken` 칸 [72, 31] | — | — | `data/maps/vartan_march.json:976` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「거기 서! 장원은 손님 아니면 못 들어온다. 당장 나가.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/vartan_march.json:1519` |

## 호박 평원

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `dream3_seen`이(가) 켜지면 | `dream3_seen` | 지도 표시 「꽃잎이 떠 있는 곳」 | — | — | `data/maps/amber_fields.json:1495` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_3` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/amber_fields.json:2457` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_4` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/amber_fields.json:2458` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_5` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/amber_fields.json:2459` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `dream3_seen` | 이야기 장면 `still_petals` 칸 [154, 95] — 호박 정원으로 드는 자리(2026-12-24) | — | — | `data/maps/amber_fields.json:1896` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `act1_refugees_saved` | 이야기 장면 `settled_in` 칸 [23, 106] | — | — | `data/maps/amber_fields.json:1899` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`act1_refugees_saved`) | 이야기 장면 `family_fled` 칸 [23, 106] | — | — | `data/maps/amber_fields.json:1900` |

## 저녁의 집 본원

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `house_cure_offered`이(가) 켜지면 | `house_cure_offered` | 자물쇠 열림 main_gate | — | — | `data/maps/house_of_evening.json:1519` |
| 맵 변화 | 깃발 `iren_recruited`이(가) 켜지면 | `iren_recruited` | 자물쇠 열림 main_gate | — | — | `data/maps/house_of_evening.json:1520` |
| 맵 변화 | 깃발 `sewer_grate_forced`이(가) 켜지면 | `sewer_grate_forced` | 자물쇠 열림 sewer_grate | — | — | `data/maps/house_of_evening.json:1521` |
| 맵 변화 | 깃발 `evening_lamp_broken`이(가) 켜지면 | `evening_lamp_broken` | 물체 부서짐 evening_lamp | — | — | `data/maps/house_of_evening.json:1522` |
| 맵 변화 | 깃발 `shelter_ledger_taken`이(가) 켜지면 | `shelter_ledger_taken` | 지도 표시 「명부를 원장 앞에」 | — | — | `data/maps/house_of_evening.json:1523` |
| 맵 변화 | 깃발 `house_kept_freed`이(가) 켜지면 | `house_kept_freed` | 장치 {"do": "off", "light": "evening_lamp"} | — | — | `data/maps/house_of_evening.json:1524` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_4` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/house_of_evening.json:1470` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_5` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/house_of_evening.json:1471` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`evening_lamp_broken`) 그리고 꺼짐(`house_kept_freed`) | 칸 [76, 9, 13, 45]의 빛·색이 바뀜 | — | — | `data/maps/house_of_evening.json:1475` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 칸 [43, 9, 79, 45]의 빛·색이 바뀜 | — | — | `data/maps/house_of_evening.json:1476` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `evening_lamp_broken` | 이야기 장면 `quiet_prayer` 칸 [84, 35] | — | — | `data/maps/house_of_evening.json:723` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_w0`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3062` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_w1`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3063` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_w2`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3064` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_w3`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3065` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_w4`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3066` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_w5`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3067` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_e0`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3068` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_e1`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3069` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_e2`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3070` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_e3`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3071` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_e4`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3072` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `house_kept_freed` | 배경 `wake_e5`(shaft) — 이 나타남 | — | — | `data/maps/house_of_evening.json:3073` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/house_of_evening.json:1493` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/house_of_evening.json:1499` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/house_of_evening.json:1505` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/house_of_evening.json:1511` |

## 옛 천문관

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `act1_odric_blackmailed`이(가) 켜지면 | `act1_odric_blackmailed` | 자물쇠 열림 observatory_door; 지도 표시 「오드릭의 서고 열쇠가 맞는다」 | — | — | `data/maps/old_observatory.json:793` |
| 맵 변화 | 깃발 `observatory_sealed_open`이(가) 켜지면 | `observatory_sealed_open` | 자물쇠 열림 observatory_door | — | — | `data/maps/old_observatory.json:797` |
| 맵 변화 | 조건 `ob_ring_a` | — | 물이 빠짐 바깥 고리 다리 | — | — | `data/maps/old_observatory.json:941` |
| 맵 변화 | 조건 `ob_ring_b` | — | 물이 빠짐 안쪽 고리 다리 | — | — | `data/maps/old_observatory.json:942` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`ob_dome_open`) | 배경 `dome_w`(custom) — 이 나타남 | — | — | `data/maps/old_observatory.json:946` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ob_dome_open` | 배경 `dome_open_w`(custom) — 이 나타남 | — | — | `data/maps/old_observatory.json:947` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`ob_dome_open`) | 배경 `dome_e`(custom) — 이 나타남 | — | — | `data/maps/old_observatory.json:948` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ob_dome_open` | 배경 `dome_open_e`(custom) — 이 나타남 | — | — | `data/maps/old_observatory.json:949` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ob_dome_open` | 배경 `dome_beam`(shaft) — 이 나타남 | — | — | `data/maps/old_observatory.json:950` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ob_ring_a` | 배경 `ring_walk`(custom) 건물 `observatory` — 이 돌아감 | — | — | `data/maps/old_observatory.json:611` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ob_ring_b` | 배경 `ring_heart`(custom) 건물 `observatory` — 이 돌아감 | — | — | `data/maps/old_observatory.json:621` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ob_dome_open` | 배경 `top_beam`(shaft) 건물 `observatory` — 이 나타남 | — | — | `data/maps/old_observatory.json:622` |

## 일곱째 관문

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 화면 변화(그림만) | 조건이 맞는 동안 | `seventh_anchor_cut` | 맵 전체의 빛·색이 바뀜, 소리 `far_bell` | — | — | `data/maps/seventh_gate.json:1242` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`seventh_anchor_cut`) | 칸 [0, 38, 80, 30]의 빛·색이 바뀜 | — | — | `data/maps/seventh_gate.json:1243` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`seventh_anchor_cut`) | 배경 `weight_w`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1362` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`seventh_anchor_cut`) | 배경 `weight_chain_w`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1363` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `seventh_anchor_cut` | 배경 `weight_down_w`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1364` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`seventh_anchor_cut`) | 배경 `weight_e`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1367` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`seventh_anchor_cut`) | 배경 `weight_chain_e`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1368` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `seventh_anchor_cut` | 배경 `weight_down_e`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1369` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`seventh_anchor_cut`) | 배경 `chain_square`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1372` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `seventh_anchor_cut` | 배경 `heap_a`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1373` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `seventh_anchor_cut` | 배경 `heap_b`(custom) — 이 나타남 | — | — | `data/maps/seventh_gate.json:1374` |

## 올루네 사원

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 조건 `os_bell_w` | — | 물이 빠짐 서쪽 정원 — 서쪽 종 | — | — | `data/maps/olune_sanctum.json:1279` |
| 맵 변화 | 조건 `os_bell_e` | — | 물이 빠짐 동쪽 정원 — 동쪽 종 | — | — | `data/maps/olune_sanctum.json:1633` |
| 맵 변화 | 조건 `os_bell_n` | — | 물이 빠짐 납골당 안쪽 방 — 북쪽 종 | — | — | `data/maps/olune_sanctum.json:1957` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`bruna_goddess_released` 또는 `olune_released`) | 맵 전체의 빛·색이 바뀜, 소리 `far_bell` | — | — | `data/maps/olune_sanctum.json:1107` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 | — | — | `data/maps/olune_sanctum.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`olune_watching`) | 배경 `olune_closed`(custom) 건물 `sanctum` — 이 나타남 | — | — | `data/maps/olune_sanctum.json:343` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `olune_watching` 그리고 모두 꺼짐(`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king`) | 배경 `olune_open`(custom) 건물 `sanctum` — 이 나타남 | — | — | `data/maps/olune_sanctum.json:345` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `olune_watching` 그리고 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king`) | 배경 `olune_after`(custom) 건물 `sanctum` — 이 나타남 | — | — | `data/maps/olune_sanctum.json:356` |

## 호박 정원

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 화면 변화(그림만) | 조건이 맞는 동안 | `garden_awake` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/amber_garden.json:1152` |

## 왕도 칼레단

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `march_lamp_1`이(가) 켜지면 | `march_lamp_1` | 장치 {"do": "on", "light": "march_lamp_1"} | — | — | `data/maps/calledan.json:4026` |
| 맵 변화 | 깃발 `march_lamp_2`이(가) 켜지면 | `march_lamp_2` | 장치 {"do": "on", "light": "march_lamp_2"} | — | — | `data/maps/calledan.json:4027` |
| 맵 변화 | 깃발 `march_lamp_3`이(가) 켜지면 | `march_lamp_3` | 장치 {"do": "on", "light": "march_lamp_3"} | — | — | `data/maps/calledan.json:4028` |
| 맵 변화 | 깃발 `march_lamp_4`이(가) 켜지면 | `march_lamp_4` | 장치 {"do": "on", "light": "march_lamp_4"} | — | — | `data/maps/calledan.json:4029` |
| 맵 변화 | 깃발 `march_lamp_5`이(가) 켜지면 | `march_lamp_5` | 장치 {"do": "on", "light": "march_lamp_5"} | — | — | `data/maps/calledan.json:4030` |
| 맵 변화 | 깃발 `march_lamp_6`이(가) 켜지면 | `march_lamp_6` | 장치 {"do": "on", "light": "march_lamp_6"} | — | — | `data/maps/calledan.json:4031` |
| 맵 변화 | 깃발 `seventh_anchor_kept`이(가) 켜지면 | `seventh_anchor_kept` | 물체 부서짐 tower_rubble | — | — | `data/maps/calledan.json:4032` |
| 맵 변화 | 깃발 `sewer_way_found`이(가) 켜지면 | `sewer_way_found` | 지도 표시 「해시계탑 지하」 | — | — | `data/maps/calledan.json:4033` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_6` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4909` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`act3_alone` 또는 `act3_with_ashcloak` 또는 `act3_with_house`) | 맵 전체의 빛·색이 바뀜, 소리 `far_bell` | — | — | `data/maps/calledan.json:4910` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `march_lamp_1` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4911` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `march_lamp_2` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4911` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `march_lamp_3` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4911` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `march_lamp_4` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4911` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `march_lamp_5` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4911` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `march_lamp_6` | 칸 [58, 49, 37, 33]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4911` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_a` | 칸 [113, 57, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4915` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_b` | 칸 [113, 66, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4916` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_c` | 칸 [113, 77, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4917` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_d` | 칸 [120, 80, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4918` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_e` | 칸 [131, 80, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4919` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_f` | 칸 [140, 74, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4920` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ca_lit_g` | 칸 [140, 58, 17, 17]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4921` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `gate_open` | 칸 [113, 57, 41, 37]의 빛·색이 바뀜 | — | — | `data/maps/calledan.json:4922` |

## 종골

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `db_vault_open`이(가) 켜지면 | `db_vault_open` | 자물쇠 열림 vault_door | — | — | `data/maps/drowned_bells.json:655` |
| 맵 변화 | 깃발 `db_bell_heard`이(가) 켜지면 | `db_bell_heard` | 지도 표시 「둑마루의 수문 감개」 | — | — | `data/maps/drowned_bells.json:656` |
| 맵 변화 | 깃발 `db_salvage_known`이(가) 켜지면 | `db_salvage_known` | 지도 표시 「수문 손잡이를 가져간 인양꾼」 | — | — | `data/maps/drowned_bells.json:657` |
| 맵 변화 | 깃발 `db_pit_dry`이(가) 켜지면 | `db_pit_dry` | 지도 표시 「드러난 종 구덩이」 | — | — | `data/maps/drowned_bells.json:658` |
| 맵 변화 | 조건 `db_lower_dry` | — | 물이 빠짐 아랫마을 — 첫째 수문 | — | — | `data/maps/drowned_bells.json:641` |
| 맵 변화 | 조건 `db_pit_dry` | — | 물이 빠짐 종 구덩이 어귀 — 둘째 수문 | — | — | `data/maps/drowned_bells.json:642` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_3` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/drowned_bells.json:675` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_4` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/drowned_bells.json:676` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_5` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/drowned_bells.json:677` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `db_lower_dry` | 구역 `lower_town`의 빛·색이 바뀜, 소리 `far_bell` | — | — | `data/maps/drowned_bells.json:681` |

## 한낮 수도원

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `nh_mirrors_aligned`이(가) 켜지면 | `nh_mirrors_aligned` | 자물쇠 열림 noon_vault_door | — | — | `data/maps/noonhold.json:833` |
| 맵 변화 | 깃발 `nh_monks_told`이(가) 켜지면 | `nh_monks_told` | 자물쇠 열림 penance_door; 자물쇠 열림 edwin_door | — | — | `data/maps/noonhold.json:834` |
| 맵 변화 | 깃발 `nh_harun_down`이(가) 켜지면 | `nh_harun_down` | 자물쇠 열림 penance_door; 자물쇠 열림 edwin_door | — | — | `data/maps/noonhold.json:835` |
| 맵 변화 | 깃발 `nh_hesta_met`이(가) 켜지면 | `nh_hesta_met` | 지도 표시 「욜이 올라간 본당」 | — | — | `data/maps/noonhold.json:836` |
| 맵 변화 | 깃발 `nh_bait_known`이(가) 켜지면 | `nh_bait_known` | 지도 표시 「게르트의 미끼 말뚝」 | — | — | `data/maps/noonhold.json:837` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`nh_mirrors_dark`) 그리고 꺼짐(`nh_mirror_broken`) | 구역 `mirror_court`의 빛·색이 바뀜 | — | — | `data/maps/noonhold.json:855` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`nh_mirrors_dark` 또는 `nh_mirror_broken`) | 구역 `mirror_court`의 빛·색이 바뀜 | — | — | `data/maps/noonhold.json:856` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「숙사입니다. 순례자는 아래층까지만 드십시오.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/noonhold.json:825` |

## 하루장터

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `lm_bout3`이(가) 켜지면 | `lm_bout3` | 물체 부서짐 lamp_pit_a; 물체 부서짐 lamp_pit_b; 물체 부서짐 lamp_pit_c; 물체 부서짐 lamp_pit_d | — | — | `data/maps/lent_market.json:1292` |
| 맵 변화 | 깃발 `lm_sift_known`이(가) 켜지면 | `lm_sift_known` | 자물쇠 열림 sift_yard_door; 지도 표시 「체질장으로 가는 야적장 문」 | — | — | `data/maps/lent_market.json:1296` |
| 맵 변화 | 깃발 `lm_vault_open`이(가) 켜지면 | `lm_vault_open` | 자물쇠 열림 hours_door | — | — | `data/maps/lent_market.json:1300` |
| 맵 변화 | 깃발 `lm_roof_known`이(가) 켜지면 | `lm_roof_known` | 지도 표시 「지붕으로 오르는 사다리」 | — | — | `data/maps/lent_market.json:1301` |
| 맵 변화 | 깃발 `lm_dariya_met`이(가) 켜지면 | `lm_dariya_met` | 지도 표시 「조합장 — 다리야의 빚」 | — | — | `data/maps/lent_market.json:1302` |
| 맵 변화 | 깃발 `lm_sand_burned`이(가) 켜지면 | `lm_sand_burned` | 물체 부서짐 lamp_plaza_a; 물체 부서짐 lamp_plaza_b; 물체 부서짐 lamp_plaza_c; 물체 부서짐 lamp_plaza_d; 물체 부서짐 lamp_yard_a; 물체 부서짐 lamp_yard_b; 물체 부서짐 lamp_hall_a; 물체 부서짐 lamp_hall_b; 장치 {"cell": [33.0, 37.0], "radius": 2.0, "surface": "slow_time"}; 장치 {"cell": [44.0, 40.0], "radius": 2.0, "surface": "slow_time"}; 장치 {"cell": [22.0, 36.0], "radius": 2.0, "surface": "slow_time"}; 장치 {"cell": [47.0, 23.0], "radius": 2.0, "surface": "slow_time"} | — | — | `data/maps/lent_market.json:1303` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_3` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/lent_market.json:1336` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_4` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/lent_market.json:1337` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `bell_5` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/lent_market.json:1338` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `lm_sand_burned` | 구역 `plaza`의 빛·색이 바뀜 | — | — | `data/maps/lent_market.json:1342` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lent_market.json:1268` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lent_market.json:1275` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lent_market.json:1282` |

## 회색귀 옛 굴

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `gw_shortcut_open`이(가) 켜지면 | `gw_shortcut_open` | 물체 부서짐 shortcut_boulder | — | — | `data/maps/greyear_warren.json:766` |
| 맵 변화 | 깃발 `gw_heard_mother`이(가) 켜지면 | `gw_heard_mother` | 지도 표시 「어미버섯」 | — | — | `data/maps/greyear_warren.json:767` |
| 맵 변화 | 깃발 `gw_know_kids`이(가) 켜지면 | `gw_know_kids` | 지도 표시 「굳은 새끼들」 | — | — | `data/maps/greyear_warren.json:768` |

## 별배 무덤

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `sw_loop_broken`이(가) 켜지면 | `sw_loop_broken` | 지도 표시 「항해사 아인」 | — | — | `data/maps/starwreck.json:338` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `sw_line_lit` | 배경 `star_line`(shaft) — 이 나타남 | — | — | `data/maps/starwreck.json:335` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`sw_heart_broken`) 그리고 꺼짐(`sw_signal_off`) | 배경 `heart_beam`(shaft) 건물 `starship` — 이 나타남 | — | — | `data/maps/starwreck.json:584` |

## 빛 없는 옥

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `lg_gate_up`이(가) 켜지면 | `lg_gate_up` | 지도 표시 「열린 수문」 | — | — | `data/maps/lightless_gaol.json:817` |
| 맵 변화 | 깃발 `lg_vault_open`이(가) 켜지면 | `lg_vault_open` | 자물쇠 열림 vault_door | — | — | `data/maps/lightless_gaol.json:818` |
| 맵 변화 | 깃발 `lg_dealt`이(가) 켜지면 | `lg_dealt` | 자물쇠 열림 cell_havel; 자물쇠 열림 cell_siena; 자물쇠 열림 cell_empty; 자물쇠 열림 cell_pavel; 자물쇠 열림 cell_miro; 자물쇠 열림 store_door; 자물쇠 열림 question_door; 자물쇠 열림 deep_door; 자물쇠 열림 drain_wicket | — | — | `data/maps/lightless_gaol.json:819` |
| 맵 변화 | 깃발 `lg_gate_up`이(가) 켜지면 | `lg_gate_up` | 자물쇠 열림 storm_gate | — | — | `data/maps/lightless_gaol.json:833` |
| 맵 변화 | 깃발 `lg_register`이(가) 켜지면 | `lg_register` | 지도 표시 「심문실 — 도르나」; 지도 표시 「물 감옥 — 베라」 | — | — | `data/maps/lightless_gaol.json:834` |
| 맵 변화 | 깃발 `lg_drain_known`이(가) 켜지면 | `lg_drain_known` | 지도 표시 「배수로 수문 감개」 | — | — | `data/maps/lightless_gaol.json:838` |
| 맵 변화 | 조건 `lg_water_dry` | — | 물이 빠짐 물 감옥 — 감방 바닥 | — | — | `data/maps/lightless_gaol.json:675` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「…어둠이 움직였다. 거기 누구냐. 등불을 들어라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lightless_gaol.json:801` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「…어둠이 움직였다. 거기 누구냐. 등불을 들어라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lightless_gaol.json:802` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「…어둠이 움직였다. 거기 누구냐. 등불을 들어라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lightless_gaol.json:803` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「…어둠이 움직였다. 거기 누구냐. 등불을 들어라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lightless_gaol.json:804` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「…어둠이 움직였다. 거기 누구냐. 등불을 들어라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lightless_gaol.json:805` |
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「…어둠이 움직였다. 거기 누구냐. 등불을 들어라.」 뒤 유예 2.0, 계속 있으면 범죄 | — | — | `data/maps/lightless_gaol.json:806` |

## 숯굽는 숲

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 출입 제한 구역 침입 | 허락 없이 들어가 들킨다 | — | 경고 「거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다.」 뒤 유예 기본, 계속 있으면 범죄 | — | — | `data/maps/charcoal_wood.json:656` |

## 얼어붙은 여울

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 조건 꺼짐(`ff_thaw`) | — | 물이 빠짐 river | — | — | `data/maps/frozen_ford.json:701` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`ff_thaw`) | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/frozen_ford.json:791` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `ff_thaw` | 맵 전체의 빛·색이 바뀜 | — | — | `data/maps/frozen_ford.json:792` |

## 거인의 돌계단

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 조건 `gs_laid` | — | 물이 빠짐 last_three | — | — | `data/maps/giant_stair.json:345` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [28, 26] — 밀려 떨어진 단 | — | — | `data/maps/giant_stair.json:363` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [31, 25] — 밀려 떨어진 단 | — | — | `data/maps/giant_stair.json:364` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [29, 23] — 밀려 떨어진 단 | — | — | `data/maps/giant_stair.json:365` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [32, 22] — 밀려 떨어진 단 | — | — | `data/maps/giant_stair.json:366` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`gs_laid`) | 이야기 장면 `fallen_step` 칸 [27, 21] — 밀려 떨어진 단 | — | — | `data/maps/giant_stair.json:367` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `gs_met` | 이야기 장면 `sat_together` 칸 [31, 13] — 둘이 앉은 자리 | — | — | `data/maps/giant_stair.json:368` |

## 해 없는 시험

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `tl_open`이(가) 켜지면 | `tl_open` | 장치 {"do": "open", "door": [23.0, 14.0]}; 장치 {"do": "open", "door": [24.0, 14.0]}; 지도 표시 「열린 북쪽 문」 | — | — | `data/maps/sunless_trial.json:267` |
| 맵 변화 | 깃발 `tl_pressed`이(가) 켜지면 | `tl_pressed` | 장치 {"do": "open", "door": [8.0, 33.0]} | — | — | `data/maps/sunless_trial.json:275` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`tl_lamp_a`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_a_pool`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:224` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`tl_lamp_a`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_a`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:53` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`tl_lamp_b`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_b_pool`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:226` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`tl_lamp_b`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_b`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:54` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`tl_lamp_c`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_c_pool`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:228` |
| 화면 변화(그림만) | 조건이 맞는 동안 | 꺼짐(`tl_lamp_c`) 그리고 꺼짐(`tl_shade`) | 배경 `tl_lamp_c`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:55` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_34_23` 또는 `tl_star`) | 배경 `tl_step_33_22`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:241` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_34_22` 또는 `tl_star`) | 배경 `tl_step_33_21`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:242` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_35_21` 또는 `tl_star`) | 배경 `tl_step_34_20`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:243` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_36_21` 또는 `tl_star`) | 배경 `tl_step_35_20`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:244` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_37_20` 또는 `tl_star`) | 배경 `tl_step_36_19`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:245` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_38_20` 또는 `tl_star`) | 배경 `tl_step_37_19`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:246` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_39_21` 또는 `tl_star`) | 배경 `tl_step_38_20`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:247` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_40_21` 또는 `tl_star`) | 배경 `tl_step_39_20`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:248` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_41_20` 또는 `tl_star`) | 배경 `tl_step_40_19`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:249` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_41_19` 또는 `tl_star`) | 배경 `tl_step_40_18`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:250` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_40_18` 또는 `tl_star`) | 배경 `tl_step_39_17`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:251` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_39_18` 또는 `tl_star`) | 배경 `tl_step_38_17`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:252` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_38_17` 또는 `tl_star`) | 배경 `tl_step_37_16`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:253` |
| 화면 변화(그림만) | 조건이 맞는 동안 | (`veil_tl_38_16` 또는 `tl_star`) | 배경 `tl_step_37_15`(custom) — 이 나타남 | — | — | `data/maps/sunless_trial.json:254` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `tl_shade` | 배경 `halo`(halo) — 이 나타남 | — | — | `data/maps/sunless_trial.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `tl_star` | 배경 `halo`(halo) — 이 나타남 | — | — | `data/maps/sunless_trial.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `tl_heavy` | 배경 `halo`(halo) — 이 나타남 | — | — | `data/maps/sunless_trial.json:3` |
| 화면 변화(그림만) | 조건이 맞는 동안 | `tl_self` | 배경 `halo`(halo) — 이 나타남 | — | — | `data/maps/sunless_trial.json:3` |

## 기억의 투기장

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `dead_ma_white`이(가) 켜지면 | `dead_ma_white` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:521` |
| 맵 변화 | 깃발 `dead_ma_black`이(가) 켜지면 | `dead_ma_black` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:529` |
| 맵 변화 | 깃발 `dead_ma_green`이(가) 켜지면 | `dead_ma_green` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:537` |
| 맵 변화 | 깃발 `dead_ma_blue`이(가) 켜지면 | `dead_ma_blue` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:545` |
| 맵 변화 | 깃발 `dead_ma_red`이(가) 켜지면 | `dead_ma_red` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:553` |
| 맵 변화 | 깃발 `dead_ma_balor`이(가) 켜지면 | `dead_ma_balor` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:561` |
| 맵 변화 | 깃발 `dead_ma_pit`이(가) 켜지면 | `dead_ma_pit` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:569` |
| 맵 변화 | 깃발 `dead_ma_fire_a`이(가) 켜지면 | `dead_ma_fire_a` | 장치 {"count": "ma_brothers", "flag": "ma_fire_done", "need": 2.0} | — | — | `data/maps/memory_arena.json:577` |
| 맵 변화 | 깃발 `dead_ma_fire_b`이(가) 켜지면 | `dead_ma_fire_b` | 장치 {"count": "ma_brothers", "flag": "ma_fire_done", "need": 2.0} | — | — | `data/maps/memory_arena.json:578` |
| 맵 변화 | 깃발 `ma_fire_done`이(가) 켜지면 | `ma_fire_done` | 장치 {"count": "ma_pages", "flag": "ma_won_3", "need": 3.0}; 장치 {"count": "ma_pages", "flag": "ma_won_5", "need": 5.0}; 장치 {"count": "ma_pages", "flag": "ma_won_8", "need": 8.0} | — | — | `data/maps/memory_arena.json:579` |
| 맵 변화 | 조건 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) | — | 물이 빠짐 ma_mire_0 | — | — | `data/maps/memory_arena.json:306` |
| 맵 변화 | 조건 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) | — | 물이 빠짐 ma_mire_1 | — | — | `data/maps/memory_arena.json:329` |
| 맵 변화 | 조건 (`dead_ma_black` 또는 꺼짐(`ma_call_black`)) | — | 물이 빠짐 ma_mire_2 | — | — | `data/maps/memory_arena.json:352` |
| 맵 변화 | 조건 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) | — | 물이 빠짐 ma_ice_0 | — | — | `data/maps/memory_arena.json:375` |
| 맵 변화 | 조건 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) | — | 물이 빠짐 ma_ice_1 | — | — | `data/maps/memory_arena.json:399` |
| 맵 변화 | 조건 (`dead_ma_white` 또는 꺼짐(`ma_call_white`)) | — | 물이 빠짐 ma_ice_2 | — | — | `data/maps/memory_arena.json:423` |
| 맵 변화 | 조건 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) | — | 물이 빠짐 ma_fire_0 | — | — | `data/maps/memory_arena.json:447` |
| 맵 변화 | 조건 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) | — | 물이 빠짐 ma_fire_1 | — | — | `data/maps/memory_arena.json:471` |
| 맵 변화 | 조건 (`dead_ma_red` 또는 꺼짐(`ma_call_red`)) | — | 물이 빠짐 ma_fire_2 | — | — | `data/maps/memory_arena.json:495` |

## 바르탄, 먹힌 뒤

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 맵 변화 | 깃발 `vs_lamp_carried`이(가) 켜지면 | `vs_lamp_carried` | 장치 {"do": "off", "light": "vs_porch_lamp"}; 장치 {"do": "on", "light": "vs_hall_lamp"} | — | — | `data/maps/vartan_swallowed.json:1692` |

## 맵을 가리지 않음

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 일곱 번의 종 | 게임 시작 | — | 게임이 시작되는 밤 — 셋째 닻이 끊어졌다 · 소식:  | 켜짐 `bell_1` | — | `data/content/bells.json:5` |
| 일곱 번의 종 | 조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때 | `act2_started` | 경계를 넘음 · 소식: 헌납 행렬에서 빠져나온 피난민들이 호박 평원의 낡은 방앗간에 자리를 잡았다. 바퀴는 안 돌지만 지붕은 있다고, 다들 같은 말을 한다.(`act1_refugees_saved`) / 바르탄에서 다음 행렬의 명단을 적기 시작했다. 이번에는 빈칸부터 만들어 두었다.(`act1_refugees_given`) / 오드릭 바르탄이 장부를 태웠다. 재를 센 사람이 있다고 한다.(`act1_odric_blackmailed`) / 옛 농가에 굴뚝 연기가 난다. 회색귀들이 빵 굽는 법을 두고 싸운다.(`goblins_resettled`) / 잿개울 언덕의 굴이 비었다. 지나는 사람마다 돌을 하나씩 얹어, 입구가 무덤처럼 보인다.((`goblins_sold` 또는 `goblins_slain`)) | 켜짐 `bell_2` | — | `data/content/bells.json:13` |
| 일곱 번의 종 | 조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때 | (`house_truth_seen` 또는 `house_protected` 또는 `house_seized` 또는 `house_kept_freed`) | 저녁의 집을 떠남 · 소식: 저녁의 집에서 풀려난 이들이 줄지어 동쪽으로 걷는다. 맨 앞의 사람은 자기 이름을 계속 중얼거린다.(`house_kept_freed`) / 저녁의 집 굴뚝에서 다시 연기가 난다. 오늘은 순례자를 받지 않는다고 써 붙였다. 내일은 받는다고.(`house_protected`) / 재망토들이 저녁의 집 지붕에 깃발을 꽂았다. 부엌에서는 아직 같은 수프를 끓인다.(`house_seized`) / 고요골이 한 줄 더 굳었다. 어제 말하던 사람이 말하던 입 모양 그대로다. | 켜짐 `bell_3` | [`bell_3`](../10_World_State_and_Flags/flags_abc.md#bell_3) → [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오의 어머니](../03_NPC_Database/mio_mother.md)(`mio_mother`); [호박 평원](../02_World_and_Maps/amber_fields.md)의 [미오](../03_NPC_Database/mio.md)(`mio`); [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `mood0`; [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood0` 등 6곳 | `data/content/bells.json:69` |
| 일곱 번의 종 | 조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때 | (`seventh_anchor_cut` 또는 `seventh_anchor_kept`) | 관문의 닻 · 소식: 일곱째 관문에서 사람들이 깨어났다. 첫날 한 일은 밀린 빨래를 걷는 것이었다.(`seventh_anchor_cut`) / 관문의 기사는 아직 해를 붙들고 있다. 순찰이 두 배로 늘었고, 아무도 까닭을 묻지 않는다.(꺼짐(`seventh_anchor_cut`) 그리고 `seventh_anchor_kept`) / 해가 손가락 한 마디 내려앉았다. 호박 평원의 그림자가 도랑 하나를 더 건넜다.(`seventh_anchor_cut`) / 첫 닻을 지키던 테반이 짐을 쌌다. 문은 잠그지 않았다.(꺼짐(`seventh_anchor_cut`) 그리고 `seventh_anchor_kept` 그리고 꺼짐(`dead_teven`) 그리고 `knows_teven_why`) | 켜짐 `bell_4` | [`bell_4`](../10_World_State_and_Flags/flags_abc.md#bell_4) → 대화 [gw_pib_after/greet](../04_Dialogue_Database/gw_pib_after.md#node-greet) 선택지 2; [호박 평원](../02_World_and_Maps/amber_fields.md) 화면 `mood1`; [종골](../02_World_and_Maps/drowned_bells.md) 화면 `mood1`; [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood0` 등 5곳 | `data/content/bells.json:114` |
| 일곱 번의 종 | 조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때 | (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king` 또는 `act3_started`) | 올루네의 결말 · 소식: 바르탄이 경계에 먹혔다. 영지의 깃발은 펄럭이던 모양대로 멈췄다. 빠져나온 이들은 칼레단 쪽으로 걷는다. / 신전마다 종이 저절로 한 번 울렸다. 어디서는 누가 처음으로 죽었고, 식구들은 울면서 고마워했다.((`bruna_goddess_released` 또는 `olune_released`)) / 올루네의 신상들이 눈을 감았다. 깎은 사람들은 원래 뜨고 있었다고 한다.((`olune_given_to_king` 또는 `bruna_voice_embraced`)) / 길에서 죽어 가던 사람들이 같은 꿈을 꾸었다. 브루나라는 사람이 손을 잡고 있었다고 한다.(`bruna_mantle_taken`) | 켜짐 `bell_5` | [`bell_5`](../10_World_State_and_Flags/flags_abc.md#bell_5) → 대화 [calledan_odric](../04_Dialogue_Database/calledan_odric.md); 대화 [ose_healer/greet](../04_Dialogue_Database/ose_healer.md#node-greet) 선택지 2; [호박 평원](../02_World_and_Maps/amber_fields.md)의 [할다](../03_NPC_Database/halda.md)(`halda`)(막힘); [호박 평원](../02_World_and_Maps/amber_fields.md) 살펴보기 경계가 서 있던 자리 `border_gone` 등 12곳 | `data/content/bells.json:165` |
| 일곱 번의 종 | 조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때 | `last_night_seen` | 마지막 야영 · 소식: 하루장터가 문을 닫았다. 빚꾼들이 마지막 모래를 나눠 갖고, 아무도 더 달라고 하지 않았다.(`lm_market_freed`) / 하루장터가 하루를 통째로 문 닫았다. 저울을 광장으로 옮긴다고 한다.(꺼짐(`lm_market_freed`)) / 칼레단 광장에 사람이 찬다. 서로 어디서 왔는지는 묻는데, 얼마나 있을 건지는 묻지 않는다. / 종골의 물이 빠진 자리에 누가 보리를 뿌렸다. 싹이 나려면 해가 져야 한다는 것을 아는 사람이다.((`db_bell_right` 또는 `db_bell_broken`)) | 켜짐 `bell_6` | [`bell_6`](../10_World_State_and_Flags/flags_abc.md#bell_6) → [왕도 칼레단](../02_World_and_Maps/calledan.md) 화면 `mood0` | `data/content/bells.json:209` |
| 일곱 번의 종 | 조건이 맞은 뒤 맵을 옮기거나 깃발이 바뀔 때 | (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat` 또는 `act3_walked_away`) | 해시계탑 꼭대기 · 소식:  | 켜짐 `bell_7` | — | `data/content/bells.json:253` |
| 낙인의 힘을 얻음 | 깃발이 켜지면 | `mark_spread_1` | 멈춘 숨 — 긴 휴식마다 한 번, 쓰러질 피해를 받아도 HP 1로 버틴다. 정원의 노인이 그 싸움을 안다. | — | — | `data/content/brand_powers.json:5` |
| 낙인의 힘을 얻음 | 깃발이 켜지면 | `mark_spread_2` | 저녁 걸음 — 보너스 행동. 짧은 휴식마다 한 번, 6칸 안의 밝지 않은 빈 칸으로 순간 이동한다. | — | — | `data/content/brand_powers.json:9` |
| 낙인의 힘을 얻음 | 깃발이 켜지면 | `mark_spread_3` | 호박 시선 — 보너스 행동. 긴 휴식마다 한 번, 12칸 안 적의 다음 한 턴을 빼앗는다(지혜 내성). | — | — | `data/content/brand_powers.json:13` |
| 낙인의 힘을 얻음 | 깃발이 켜지면 | `mark_refused_1` | 맑은 눈 — 정원의 손을 뿌리친 사람의 눈. 매혹과 공포에 버티는 내성 굴림이 유리하다. 한 번이라도 손을 잡으면 흐려진다. | — | — | `data/content/brand_powers.json:17` |
| 낙인의 힘을 얻음 | 깃발이 켜지면 | — | 맡긴 눈 — 점등인에게 눈 하나를 맡겼다. 어둠 속을 보지 못하고 지각 판정에 −2. 돌려받으면 사라진다. | — | — | `data/content/brand_powers.json:20` |
| 결말 | 깃발 `world_sun_set` 또는 `world_endless`이(가) 서고 대화·전투·이어질 장면이 모두 끝나면 | (`world_sun_set` 또는 `world_endless`) | 에필로그 묶음 20개에서 조건에 맞는 장면을 차례로 보여 준다 | — | — | `scripts/rules/epilogue.gd:9` |
