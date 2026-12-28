# 일곱째 관문 (seventh_gate)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Seventh Gate |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 167×80칸(층·굴 자리 포함, 바깥 80×80) |
| 권장 레벨 | 7(진행표 레벨 7, 경험치 배율 2.5) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/seventh_gate.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 2막 6절(80×80) — 호박 평원 남동 길 끝. 북쪽 들머리 → 위 마을(높이 8) → 큰 계단·매달린 집·벽 속 통로 → 관문 광장(높이 2 — 굳은 리네, sg_square 호박 망령 5, 등잔 셋) → 관문 탑 4층(sg_tower_stair 늘어진 그림자 4 — 덧문 셋, 꼭대기 닻 카스) 또는 쇠사슬 타고 권양기 방. 굳은 사람은 figures(생물 아님). seventh_anchor_cut이면 마을이 깨어난다. tools/maps/seventh_wall.py가 고친다. |

## 배치도

![일곱째 관문 배치도](images/seventh_gate.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 고갯길로 [39, 1] | [고갯길](../02_World_and_Maps/high_pass.md) | `gate_entry` | 조건 없음(항상) | `data/maps/seventh_gate.json:938` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [고갯길](../02_World_and_Maps/high_pass.md) | 일곱째 관문으로 | 조건 없음(항상) |

## 안의 장소

### 덧창 닫힌 집터

`sg_vampires` · 구역 · `data/maps/seventh_gate.json:774`

- 적: 큰박쥐 ×3; 흡혈귀 수하 ×1
- 살펴볼 것: 두 사람분 식탁(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`sg_vampires_chest`)
- 사건: 조우 `sg_vampires`

### 길을 잘못 가르치는 불빛

`sg_mummies` · 구역 · `data/maps/seventh_gate.json:775`

- 적: 도깨비불 ×2; 미라 ×1
- 살펴볼 것: 맞은편을 가리키는 이정표(감지 DC 12), 마을 돌비(역사 DC 8)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`sg_mummies_chest`)
- 사건: 조우 `sg_mummies`

### 주인 없는 짐

`sg_mimics` · 구역 · `data/maps/seventh_gate.json:776`

- 적: 미믹 ×2
- 살펴볼 것: 숨 쉬는 짐 꼬리표(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sg_mimics_crate`)
- 드나드는 길: 쇠사슬 타고 탑으로 건너기 🔒
- 사건: 조우 `sg_mimics`

### 마구간지기의 밤

`sg_stable` · 구역 · `data/maps/seventh_gate.json:777`

- 적: 유령 ×1; 미노타우로스 해골 ×1; 해골 군마 ×2
- 살펴볼 것: 빗겨진 갈기(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sg_stable_crate`)
- 사건: 조우 `sg_stable`

### 발소리 없는 행렬

`sg_wraith` · 구역 · `data/maps/seventh_gate.json:778`

- 적: 그림자 ×2; 망령 ×3; 악령 ×1
- 살펴볼 것: 꺼진 등불 여섯(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sg_wraith_crate`)
- 사건: 조우 `sg_wraith`

### (이름 없는 구역 village_lane)

`village_lane` · 구역 · `data/maps/seventh_gate.json:779`

- 드나드는 길: 위층으로 올라가기
- 사건: 대화 [torvan_faces](../04_Dialogue_Database/torvan_faces.md)

### 일곱째 관문 광장

`square` · 구역 · 이동 지점 관문 광장 · `data/maps/seventh_gate.json:780`

- 사람: [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4) (꺼짐(`seventh_anchor_cut`)); [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) 4명 (`seventh_anchor_cut`); [토르방 하르크](../03_NPC_Database/torvan.md) (`torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`))
- 적: 호박 망령 ×4 (꺼짐(`seventh_anchor_cut`))
- 살펴볼 것: 손을 뻗은 아이(통찰 DC 8), 미라(감지 DC 5), 오스크 영감(감지 DC 5), 루오(감지 DC 5), 대장간 욘(감지 DC 5), 산파 넬라(감지 DC 5), 우편꾼 델(감지 DC 5), 병사 테오(감지 DC 5)
- 물체·장치: 장치 3개(`square_lamp_w`, `square_lamp_e`, `square_lamp_s`)
- 함정: `gate_counterweight`
- 사건: 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md); 대화 [torvan_rine](../04_Dialogue_Database/torvan_rine.md); 조우 `sg_square`

### (이름 없는 구역 rine_spot)

`rine_spot` · 구역 · `data/maps/seventh_gate.json:781`

- 사람: [토르방 하르크](../03_NPC_Database/torvan.md) (`torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`))
- 살펴볼 것: 손을 뻗은 아이(통찰 DC 8), 미라(감지 DC 5), 오스크 영감(감지 DC 5), 대장간 욘(감지 DC 5), 산파 넬라(감지 DC 5), 병사 테오(감지 DC 5)
- 사건: 대화 [sayra_gate](../04_Dialogue_Database/sayra_gate.md); 컷신 `seventh_rine`([일곱째 관문](../02_World_and_Maps/seventh_gate.md))

### 열린 관문

`gate` · 구역 · `data/maps/seventh_gate.json:782`

- 살펴볼 것: 일곱째 관문(감지 DC 10), 경계의 빛(비전학 DC 12)

### (이름 없는 구역 tower_foot)

`tower_foot` · 구역 · `data/maps/seventh_gate.json:196`

- 살펴볼 것: 관문 폐쇄 명령(역사 DC 5)
- 물체·장치: 상자·담긴 물건 1개(`tower_stores`)
- 드나드는 길: 위층으로 올라가기
- 사건: 대화 [sky_sinks](../04_Dialogue_Database/sky_sinks.md)

### (이름 없는 구역 tower_stair)

`tower_stair` · 구역 · `data/maps/seventh_gate.json:244`

- 적: 늘어진 그림자 ×4
- 물체·장치: 장치 3개(`shutter_a`, `shutter_b`, `shutter_c`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기
- 사건: 조우 `sg_tower_stair`

### (이름 없는 구역 tower_winch)

`tower_winch` · 구역 · `data/maps/seventh_gate.json:323`

- 살펴볼 것: 카스의 책상(통찰 DC 8)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`kas_chest`)
- 드나드는 길: 쇠사슬 타고 탑으로 건너기 🔒; 위층으로 올라가기; 위층으로 올라가기

### 관문 탑 꼭대기

`anchor_top` · 구역 · `data/maps/seventh_gate.json:382`

- 사람: [카스 엘스](../03_NPC_Database/kas.md) (꺼짐(`seventh_anchor_cut`))
- 살펴볼 것: 해까지 이어진 빛(통찰 DC 5)
- 드나드는 길: 위층으로 올라가기

### 사슬지기네

`chain_house` · 건물 1층 · `data/maps/seventh_gate.json:631`

도면 메모: 사슬지기네 — 성벽 위 권양기 집. 지하가 벽 속 통로로 이어진다

- 살펴볼 것: 사슬지기의 장부(역사 DC 10)
- 드나드는 길: 위층으로 올라가기

### 벽 속 통로

`wall_passage` · 구역 · `data/maps/seventh_gate.json:676`

- 살펴볼 것: 벽 속의 키 눈금(조사 DC 10)
- 물체·장치: 장치 1개(`chain_brake`); 상자·담긴 물건(잠김) 1개(`wall_chest`)
- 드나드는 길: 벽 속 통로로 들어가기; 위층으로 올라가기

### 매달린 집들

`nest_walk` · 구역 · `data/maps/seventh_gate.json:729`

- 살펴볼 것: 차려 둔 저녁(통찰 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`nest_crate`)
- 드나드는 길: 매달린 집들로 내려가기; 벽 밑으로 내려가기

### 탑 계단

`gate_tower_f2` · 층·지하·굴 · `data/maps/seventh_gate.json:1`

- 적: 늘어진 그림자 ×4
- 물체·장치: 장치 3개(`shutter_a`, `shutter_b`, `shutter_c`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 권양기 방

`gate_tower_f3` · 층·지하·굴 · `data/maps/seventh_gate.json:1`

- 살펴볼 것: 카스의 책상(통찰 DC 8)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`kas_chest`)
- 드나드는 길: 쇠사슬 타고 탑으로 건너기 🔒; 위층으로 올라가기; 위층으로 올라가기

### 탑 꼭대기

`gate_tower_f4` · 층·지하·굴 · `data/maps/seventh_gate.json:1`

- 사람: [카스 엘스](../03_NPC_Database/kas.md) (꺼짐(`seventh_anchor_cut`))
- 살펴볼 것: 해까지 이어진 빛(통찰 DC 5)
- 드나드는 길: 위층으로 올라가기

### 빵집 2층

`bakery_f2` · 층·지하·굴 · `data/maps/seventh_gate.json:1`

- 드나드는 길: 위층으로 올라가기

### 야경꾼네 2층

`watch_house_f2` · 층·지하·굴 · `data/maps/seventh_gate.json:1`

- 드나드는 길: 위층으로 올라가기

### 벽 속 통로

`chain_house_cellar` · 층·지하·굴 · 어두움 · `data/maps/seventh_gate.json:1`

- 살펴볼 것: 벽 속의 키 눈금(조사 DC 10)
- 물체·장치: 장치 1개(`chain_brake`); 상자·담긴 물건(잠김) 1개(`wall_chest`)
- 드나드는 길: 벽 속 통로로 들어가기; 위층으로 올라가기

### 매달린 집들

`nest_walk_f2` · 층·지하·굴 · `data/maps/seventh_gate.json:1`

- 살펴볼 것: 차려 둔 저녁(통찰 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`nest_crate`)
- 드나드는 길: 매달린 집들로 내려가기; 벽 밑으로 내려가기

### 관문 탑

`gate_tower` · 건물 1층 · `data/maps/seventh_gate.json:182`

도면 메모: 관문 탑 — 1층 경비실(진입 대화 sky_sinks), 2층 그늘진 계단(sg_tower_stair — 덧문 셋), 3층 권양기 방(카스의 방), 꼭대기 닻 카스

- 살펴볼 것: 관문 폐쇄 명령(역사 DC 5)
- 물체·장치: 상자·담긴 물건 1개(`tower_stores`)
- 드나드는 길: 위층으로 올라가기

### 빵집 헨네

`bakery` · 건물 1층 · `data/maps/seventh_gate.json:446`

도면 메모: 빵집 헨네 — 2층집

- 드나드는 길: 위층으로 올라가기

### 야경꾼네

`watch_house` · 건물 1층 · `data/maps/seventh_gate.json:471`

도면 메모: 야경꾼네 — 붉은 기와 2층

- 드나드는 길: 위층으로 올라가기

### 베 짜는 집

`weaver_house` · 건물 1층 · `data/maps/seventh_gate.json:496`

도면 메모: 베 짜는 집 — 초가 박공, 다락

- 배치된 콘텐츠 없음

### 하르크네

`hark_house` · 건물 1층 · `data/maps/seventh_gate.json:514`

도면 메모: 하르크네(토르방의 옛집) — 식탁·침상·작은 침대, 문설주의 키 눈금

- 살펴볼 것: 문설주의 눈금(감지 DC 8), 깎다 만 나무(조사 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`hark_chest`)

### 벨네

`bell_house` · 건물 1층 · `data/maps/seventh_gate.json:582`

도면 메모: 벨네(사이라의 옛집) — 하르크네 옆집

- 살펴볼 것: 아이용 활(감지 DC 8)

### 그 밖의 자리

`_outside` · 나머지

- 살펴볼 것: 굳은 보르스(통찰 DC 8), 빈 술병(통찰 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`baker_crate`)
- 드나드는 길: 매달린 집들로 내려가기; 벽 밑으로 내려가기; 벽 속 통로로 들어가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | 일곱째 관문 광장 | 38,55 | gate_village | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `823` |
| [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | 일곱째 관문 광장 | 42,53 | gate_village | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `835` |
| [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | 일곱째 관문 광장 | 33,46 | gate_village | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `847` |
| [관문 마을 사람](../03_NPC_Database/seventh_gate__awake_0.md) | 일곱째 관문 광장 | 47,46 | gate_village | `seventh_anchor_cut` | [gate_villager](../04_Dialogue_Database/gate_villager.md) | `859` |
| [토르방 하르크](../03_NPC_Database/torvan.md) | (이름 없는 구역 `rine_spot`) | 41,58 | — | `torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`) | [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md) | `871` |
| [카스 엘스](../03_NPC_Database/kas.md) | 관문 탑 꼭대기 | 129,54 | — | 꺼짐(`seventh_anchor_cut`) | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) | `429` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `rine` | 손을 뻗은 아이 | (이름 없는 구역 `rine_spot`) | 40,59 | 꺼짐(`seventh_anchor_cut`) 그리고 꺼짐(`torvan_daughter_woken`) |
| `rine_awake` | 손을 뻗은 아이 | (이름 없는 구역 `rine_spot`) | 40,59 | `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`) |
| `runner_0` | 산파 넬라 | (이름 없는 구역 `rine_spot`) | 38,56 | 꺼짐(`seventh_anchor_cut`) |
| `runner_1` | — | 일곱째 관문 광장 | 42,54 | 꺼짐(`seventh_anchor_cut`) |
| `runner_2` | — | (이름 없는 구역 `rine_spot`) | 43,60 | 꺼짐(`seventh_anchor_cut`) |
| `runner_3` | 미라 | (이름 없는 구역 `rine_spot`) | 37,59 | 꺼짐(`seventh_anchor_cut`) |
| `mother` | — | 일곱째 관문 광장 | 36,53 | 꺼짐(`seventh_anchor_cut`) |
| `carter` | — | 구역 밖 | 36,37 | 꺼짐(`seventh_anchor_cut`) |
| `baker` | — | 일곱째 관문 광장 | 33,45 | 꺼짐(`seventh_anchor_cut`) |
| `clothseller` | — | 일곱째 관문 광장 | 47,45 | 꺼짐(`seventh_anchor_cut`) |
| `guard_w` | 병사 테오 | 일곱째 관문 광장 | 36,61 | 꺼짐(`seventh_anchor_cut`) |
| `guard_e` | — | 일곱째 관문 광장 | 45,61 | 꺼짐(`seventh_anchor_cut`) |
| `bors` | 굳은 보르스 | 구역 밖 | 43,13 | `torvan_captain_given` |
| `sleeper_0` | 루오 | 일곱째 관문 광장 | 36,56 | `seventh_anchor_cut` |
| `sleeper_1` | 오스크 영감 | 일곱째 관문 광장 | 44,58 | `seventh_anchor_cut` |
| `sleeper_2` | — | 일곱째 관문 광장 | 34,54 | `seventh_anchor_cut` |
| `gd_still_mira` | 미라 | (이름 없는 구역 `rine_spot`) | 38,59 | `gate_day_done` 그리고 꺼짐(`gd_out_mira`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `gd_still_osk` | 오스크 영감 | (이름 없는 구역 `rine_spot`) | 43,58 | `gate_day_done` 그리고 꺼짐(`gd_out_osk`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `gd_still_ruo` | 루오 | 일곱째 관문 광장 | 36,57 | `gate_day_done` 그리고 꺼짐(`gd_out_ruo`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `gd_still_jon` | 손을 뻗은 아이 | (이름 없는 구역 `rine_spot`) | 41,57 | `gate_day_done` 그리고 꺼짐(`gd_out_jon`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `gd_still_nella` | 산파 넬라 | (이름 없는 구역 `rine_spot`) | 39,56 | `gate_day_done` 그리고 꺼짐(`gd_out_nella`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `gd_still_dell` | 우편꾼 델 | 일곱째 관문 광장 | 45,57 | `gate_day_done` 그리고 꺼짐(`gd_out_dell`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `gd_still_teo` | 병사 테오 | (이름 없는 구역 `rine_spot`) | 37,61 | `gate_day_done` 그리고 꺼짐(`gd_out_teo`) 그리고 꺼짐(`seventh_anchor_cut`) |
| `kas_beam` | — | 관문 탑 꼭대기 | 129,54 | 꺼짐(`seventh_anchor_cut`) |
| `kas_rest` | — | 관문 탑 꼭대기 | 129,54 | `seventh_anchor_cut` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 덧창 닫힌 집터 | 큰박쥐 (`giant_bat`) | 3 | 항상 | — | `785` |
| 덧창 닫힌 집터 | 흡혈귀 수하 (`vampire_spawn`) | 1 | 항상 | — | `788` |
| 길을 잘못 가르치는 불빛 | 도깨비불 (`will_o_wisp`) | 2 | 항상 | — | `789` |
| 길을 잘못 가르치는 불빛 | 미라 (`mummy`) | 1 | 항상 | — | `791` |
| 주인 없는 짐 | 미믹 (`mimic`) | 2 | 항상 | 매복 | `792` |
| 마구간지기의 밤 | 유령 (`ghost`) | 1 | 항상 | — | `794` |
| 마구간지기의 밤 | 미노타우로스 해골 (`minotaur_skeleton`) | 1 | 항상 | — | `795` |
| 마구간지기의 밤 | 해골 군마 (`warhorse_skeleton`) | 2 | 항상 | — | `796` |
| 발소리 없는 행렬 | 그림자 (`shadow`) | 2 | 항상 | — | `798` |
| 발소리 없는 행렬 | 망령 (`specter`) | 3 | 항상 | — | `800` |
| 발소리 없는 행렬 | 악령 (`wraith`) | 1 | 항상 | — | `803` |
| 일곱째 관문 광장 | 호박 망령 (`amber_wraith`) | 4 | 꺼짐(`seventh_anchor_cut`) | — | `809` |
| 일곱째 관문 광장 | [성문 밑에서 굶던 이](../03_NPC_Database/_groups.md#seventh_gatesquare_wraith_4) (`ghoul`) | 1 | 꺼짐(`seventh_anchor_cut`) | — | `814` |
| (이름 없는 구역 `tower_stair`) | 늘어진 그림자 (`long_shadow`) | 4 | 항상 | — | `311` |

### 조우 덧붙임(증원·정예·전리품)

**sg_square** 구역 「일곱째 관문 광장」 `data/content/encounters.json:124`

- 어려운 난이도 정예 배율 {"hp": 1.7, "dmg": 2.45, "hit": 3}
- 2라운드 증원(난이도 normal 이상): 호박 망령 ×2 — 예고 「광장으로 난 골목마다 발 끄는 소리가 들립니다」 → 「골목에서 망령들이 나옵니다」
- 3라운드 증원(난이도 hard 이상): 호박 망령 ×2 — 예고 「광장으로 난 골목마다 발 끄는 소리가 들립니다」 → 「망령 둘이 더 광장으로 들어섭니다」

**sg_tower_stair** 구역 「tower_stair」 `data/content/encounters.json:130`

- 어려운 난이도 정예 배율 {"hp": 1.7, "dmg": 2.45, "hit": 3}
- 2라운드 증원(난이도 normal 이상): 늘어진 그림자 ×2 — 예고 「계단이 위에서부터 한 단씩 어두워집니다」 → 「계단 아래로 그림자들이 흘러내립니다」
- 2라운드 증원(난이도 hard 이상): 깊은 그림자 ×1 — 예고 「계단이 위에서부터 한 단씩 어두워집니다」 → 「가장 깊은 그림자가 일어섭니다」

**sg_wraith** 구역 「발소리 없는 행렬」 `data/content/regions/wild_more_encounters.json:227`


**sg_stable** 구역 「마구간지기의 밤」 `data/content/regions/wild_more_encounters.json:233`


**sg_mimics** 구역 「주인 없는 짐」 `data/content/regions/wild_more_encounters.json:239`


**sg_mummies** 구역 「길을 잘못 가르치는 불빛」 `data/content/regions/wild_more_encounters.json:245`


**sg_vampires** 구역 「덧창 닫힌 집터」 `data/content/regions/wild_more_encounters.json:251`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 덧창 닫힌 집터(`sg_vampires`), 길을 잘못 가르치는 불빛(`sg_mummies`), 주인 없는 짐(`sg_mimics`), 마구간지기의 밤(`sg_stable`), 발소리 없는 행렬(`sg_wraith`), 일곱째 관문 광장(`square`), (이름 없는 구역 `tower_stair`)(`tower_stair`)

## 살펴보기

**두 사람분 식탁** `sg_vampires_sign` — 감지 DC 12 · 칸 4,36 · 덧창 닫힌 집터 · `data/maps/seventh_gate.json:1005`

- 성공: 접시에 먼지가 앉았는데 잔은 깨끗합니다. 잔 바닥에 굳은 것은 포도주가 아닙니다.
- 실패: 차려 놓은 식탁입니다. 먹을 것은 없습니다.

**맞은편을 가리키는 이정표** `sg_mummies_sign` — 감지 DC 12 · 칸 27,18 · 길을 잘못 가르치는 불빛 · `data/maps/seventh_gate.json:1006`

- 성공: 이정표를 억지로 돌린 자국이 있습니다. 붕대 올이 못에 걸려 있습니다.
- 실패: 이정표입니다. 글자는 지워졌습니다.

**숨 쉬는 짐 꼬리표** `sg_mimics_sign` — 감지 DC 12 · 칸 56,45 · 주인 없는 짐 · `data/maps/seventh_gate.json:1007`

- 성공: 「찾아가실 분: 아무나」 꼬리표가 아주 조금씩 부풀었다 꺼집니다.
- 실패: 짐 꼬리표입니다. 주인 이름은 없습니다.

**빗겨진 갈기** `sg_stable_sign` — 감지 DC 12 · 칸 63,65 · 마구간지기의 밤 · `data/maps/seventh_gate.json:1008`

- 성공: 뼈만 남은 말의 갈기가 곱게 땋여 있습니다. 오늘 땋은 것처럼 리본이 빳빳합니다.
- 실패: 말뼈입니다.

**꺼진 등불 여섯** `sg_wraith_sign` — 감지 DC 12 · 칸 19,36 · 발소리 없는 행렬 · `data/maps/seventh_gate.json:1009`

- 성공: 등불이 길을 따라 일정한 간격으로 놓였습니다. 유리 안쪽에 서리가 끼었습니다. 맨 앞자리는 비어 있습니다.
- 실패: 빈 등불들입니다.

**손을 뻗은 아이** `rine_frozen` — 통찰 DC 8 · 칸 40,58 · (이름 없는 구역 `rine_spot`) · 조건 꺼짐(`seventh_anchor_cut`) 그리고 꺼짐(`torvan_daughter_woken`) · `data/maps/seventh_gate.json:1011`

- 성공: 다섯 살쯤 된 아이가 문을 향해 손을 뻗은 채 호박빛으로 굳어 있습니다. 손바닥은 비었는데 손가락이 조금 굽어 있습니다.
- 실패: 다섯 살이나 되었을까 싶은 아이가 굳어 있습니다. 뻗은 손을 눈으로 좇으면 관문이 나옵니다. 거기 무엇이 있었는지는 이제 보이지 않습니다.

**일곱째 관문** `gate_marks` — 감지 DC 10 · 칸 40,65 · 열린 관문 · `data/maps/seventh_gate.json:1032`

- 성공: 관문은 활짝 열려 있습니다. 적어도 안에서 보면 그렇습니다. 그런데 문짝 안쪽에 [red]어른과 아이의 손톱자국, 손바닥 자국[/red]이 겹겹입니다. 밖에서는 닫은 문이, 안에서는 해가 멈춘 순간 닫히지 않은 채로 남은 겁니다.
- 실패: 커다란 문짝이 열린 채 서 있는데 안쪽 면이 거칩니다. 비바람에 삭은 것 같지는 않습니다. 그늘이 져서 더 자세히는 보이지 않습니다.

**경계의 빛** `border_light` — 비전학 DC 12 · 칸 40,71 · 열린 관문 · `data/maps/seventh_gate.json:1052`

- 성공: 관문에서 서른 걸음 앞에 호박빛이 벽처럼 서 있습니다. 토르방이 15년을 서 있던 자리가 바로 저 너머입니다. 안에서 밖으로는 나갈 수 없습니다. 해가 움직여야 저 문도 다시 문 구실을 할 겁니다.
- 실패: 관문 앞에 호박빛이 벽처럼 서 있습니다. 손을 대자 손이 물속에 든 것처럼 느려집니다.

**굳은 보르스** `bors_frozen` — 통찰 DC 8 · 칸 42,13 · 구역 밖 · 조건 `torvan_captain_given` · `data/maps/seventh_gate.json:1067`

- 성공: 보르스가 굳어 있습니다. 저녁의 집 사람들이 약속한 '쉼'이 이것이었습니다. 얼굴은 관문을 향해 있습니다.
- 실패: 보르스입니다. 부르면 욕부터 튀어나올 것 같은 얼굴입니다. 그런데 불러도 대답이 없습니다.

**빈 술병** `empty_bottles` — 통찰 DC 8 · 칸 45,13 · 구역 밖 · 조건 꺼짐(`torvan_captain_given`) · `data/maps/seventh_gate.json:1083`

- 성공: 관문이 보이는 자리에 빈 술병이 여섯 개 있습니다. 발자국은 관문 쪽으로 몇 걸음 갔다가 되돌아 나갑니다.
- 실패: 빈 술병이 나뒹구는데 마신 사람은 없습니다. 술 마실 데가 여기만은 아닐 텐데, 하필 왜 여기였을까요?

**마을 돌비** `festival_board` — 역사 DC 8 · 칸 36,11 · 길을 잘못 가르치는 불빛 · `data/maps/seventh_gate.json:1104`

- 성공: 마을 돌비에 새긴 글이 또렷하게 읽힙니다. 「일곱째 관문 마을. 해가 마지막으로 닿는 문. 저녁마다 등잔 셋을 켠다. 돌아오는 이가 길을 잃지 않게.」
- 실패: 마을 돌비입니다. '일곱째 관문 마을'까지는 또렷하게 읽힙니다. 그 밑은 해가 비스듬히 들어 획마다 그늘이 지는 바람에 알아볼 수가 없습니다.

**미라** `gd_look_mira` — 감지 DC 5 · 칸 38,59 · (이름 없는 구역 `rine_spot`) · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_mira`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1123`

- 성공: 여자가 업은 아이의 신발 한 짝이 벗겨지다 만 채 멎어 있습니다. 양손의 보따리는 놓지 않았습니다.
- 실패: 보따리를 든 여자가 아이를 업고 서 있습니다. 문 쪽으로 몸이 기울어 있습니다.

**오스크 영감** `gd_look_osk` — 감지 DC 5 · 칸 43,58 · (이름 없는 구역 `rine_spot`) · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_osk`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1124`

- 성공: 노인의 지팡이가 땅에 닿기 한 뼘 전에 멎어 있습니다. 노인은 지팡이가 아니라 앞사람 등을 봅니다.
- 실패: 지팡이 짚은 노인이 문을 향해 한 발을 내밀고 굳어 있습니다.

**루오** `gd_look_ruo` — 감지 DC 5 · 칸 36,57 · 일곱째 관문 광장 · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_ruo`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1125`

- 성공: 남자아이가 뒤를 돌아보고 있습니다. 입 모양이 '할머니'입니다.
- 실패: 예닐곱 살 먹은 남자아이입니다. 혼자만 문을 등지고 있습니다.

**대장간 욘** `gd_look_jon` — 감지 DC 5 · 칸 41,57 · (이름 없는 구역 `rine_spot`) · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_jon`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1126`

- 성공: 젊은 남자는 두 발이 다 땅에서 떨어져 있습니다. 문까지 다섯 걸음 남았습니다.
- 실패: 달리던 젊은 남자입니다. 앞치마에 불똥 자국이 있습니다.

**산파 넬라** `gd_look_nella` — 감지 DC 5 · 칸 39,56 · (이름 없는 구역 `rine_spot`) · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_nella`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1127`

- 성공: 여자의 소매가 걷혀 있고 손끝에 물방울이 맺혀 있습니다. 물방울은 떨어지지 않습니다.
- 실패: 소매를 걷은 여자가 사람들 사이에 끼어 있습니다.

**우편꾼 델** `gd_look_dell` — 감지 DC 5 · 칸 45,57 · 일곱째 관문 광장 · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_dell`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1128`

- 성공: 자루에서 편지 한 통이 반쯤 삐져나와 있습니다. 받는 사람은 칼레단의 빵집입니다.
- 실패: 우편 자루를 멘 남자가 자루 끈을 두 손으로 쥐고 있습니다.

**병사 테오** `gd_look_teo` — 감지 DC 5 · 칸 37,61 · (이름 없는 구역 `rine_spot`) · 조건 `gate_day_done` 그리고 꺼짐(`gd_out_teo`) 그리고 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:1129`

- 성공: 병사가 창대를 가로로 들고 사람들을 막고 있습니다. 등은 문 쪽입니다. 돌아보지 않습니다.
- 실패: 관문 병사 하나가 사람들 앞을 막고 서 있습니다.

**관문 폐쇄 명령** `gate_order` — 역사 DC 5 · 칸 63,48 · (이름 없는 구역 `tower_foot`) · `data/maps/seventh_gate.json:217`

- 성공: 왕명을 적은 문서입니다. 「[letter]관문은 해가 지는 순간 닫는다. 안에 누가 있든 다시 열지 않는다. — 왕명. 전달: 왕실 기사 마로크 엘스.[/letter]」 그 아래에 다른 사람이 작은 글씨로 덧붙였습니다. 「아버지, 저는 위에 있겠습니다. 문은 누가 닫든, 위는 제가 봅니다. — 카스」
- 실패: 왕의 인장이 찍힌 명령서입니다. 「관문은 해가 지는 순간 닫는다.」 그 뒤는 접힌 자리에서 닳았습니다. 밑에 다른 사람 글씨가 있는데 너무 작아 읽을 수 없습니다.

**카스의 책상** `kas_desk` — 통찰 DC 8 · 칸 128,26 · (이름 없는 구역 `tower_winch`) · `data/maps/seventh_gate.json:355`

- 성공: 책상 위에 쓰다 만 편지가 있습니다. 「[letter]아버지께. 자원한 건 접니다. 왕명이어서가 아니라, 누군가 하나는 문 닫는 쪽 말고 해를 드는 쪽에 있어야 할 것 같아서요. [fade]내일 저녁은 집에서—[/fade][/letter]」 편지는 거기서 끊겼습니다.
- 실패: 쓰다 만 편지인데, 15년이 지났는데도 잉크가 젖어 있습니다. 번질까 봐 손대지 못하고 첫마디만 읽었습니다. 「아버지께.」

**해까지 이어진 빛** `anchor_sun` — 통찰 DC 5 · 칸 129,51 · 관문 탑 꼭대기 · 조건 꺼짐(`seventh_anchor_cut`) · `data/maps/seventh_gate.json:394`

- 성공: 기사의 가슴에서 나온 빛줄기가 서쪽 하늘의 해까지 이어져 있습니다. 줄이 팽팽합니다.
- 실패: 기사에게서 빛 한 줄기가 서쪽으로 뻗어 있습니다. 그를 꿰뚫은 것도 같고, 그가 쥔 것도 같습니다. 가까이 서니 이가 웅웅 울립니다.

**문설주의 눈금** `hark_doorpost` — 감지 DC 8 · 칸 19,50 · 하르크네 · `data/maps/seventh_gate.json:543`

- 성공: 문설주에 칼로 새긴 키 눈금이 다섯 줄 있습니다. 맨 위 줄 옆에 '리네, 다섯 살'이라고 적혀 있습니다. 그 위로 여섯 살 자리도 미리 그어 두었는데, 거기는 비어 있습니다.
- 실패: 문설주에 칼자국이 몇 줄 나 있습니다. 문틀을 고치려던 것이라면 자리가 너무 낮습니다.

**깎다 만 나무** `hark_whittling` — 조사 DC 8 · 칸 19,47 · 하르크네 · `data/maps/seventh_gate.json:558`

- 성공: 작업대에 손가락만 한 나무 다리가 하나 놓여 있습니다. 깎고 있던 것은 말입니다. 나머지 다리 셋은 여기 없습니다.
- 실패: 작업대에 나무 부스러기가 그대로 있습니다. 깎다 만 것도 하나 있는데, 너무 작아서 무엇이 되려던 것인지 모르겠습니다.

**아이용 활** `bell_bow` — 감지 DC 8 · 칸 17,59 · 벨네 · `data/maps/seventh_gate.json:607`

- 성공: 벽에 아이용 활이 걸려 있고, 손잡이에는 서툰 글씨로 '사이라'라고 새겨져 있습니다. 화살통이 걸렸을 자리는 비어 있습니다.
- 실패: 벽에 작은 활이 걸려 있는데, 어른이 당길 만한 크기가 아닙니다. 손잡이에 글씨가 있지만 손때에 묻혀 읽을 수 없습니다.

**사슬지기의 장부** `chain_ledger` — 역사 DC 10 · 칸 56,34 · (이름 없는 구역 `chain_house`) · `data/maps/seventh_gate.json:649`

- 성공: 사슬지기는 추 두 개와 사슬 넷을 날마다 해 질 녘에 한 번씩 감았습니다. 마지막 줄은 열다섯 해 전 가을에 쓴 것입니다. 「[letter]탑 쪽 사슬이 저절로 당겨진다. 추를 더 달았다. 위에서 뭔가가 끌어올리는 것 같다.[/letter]」
- 실패: 사슬과 추를 감은 기록입니다. 끝으로 갈수록 글씨가 커지고 줄이 비뚤어지는데, 정작 마지막 장은 녹물이 먹어 읽을 수 없습니다.

**벽 속의 키 눈금** `wall_marks` — 조사 DC 10 · 칸 152,44 · 벽 속 통로 · `data/maps/seventh_gate.json:706`

- 성공: 통로 벽에 숯으로 그은 금이 줄지어 있고, 옆에는 아이들 이름이 여럿 적혀 있습니다. 매달린 집에는 문설주가 없습니다.
- 실패: 통로 벽에 숯 자국이 있는데, 등불 그을음과 섞여 어디까지가 그린 것인지 모르겠습니다. 다만 모두 어른 가슴보다 낮은 데 있습니다.

**차려 둔 저녁** `nest_tables` — 통찰 DC 10 · 칸 159,62 · 매달린 집들 · `data/maps/seventh_gate.json:749`

- 성공: 집마다 문이 열려 있고 상이 차려져 있는데, 수저가 꼭 하나씩 모자랍니다. 아직 안 온 사람이 있는 것이 아닙니다. 누군가 먼저 뛰어나간 겁니다.
- 실패: 문이 모두 열려 있고 상에는 저녁이 차려져 있습니다. 집마다 뭔가 하나씩 어긋난 것 같은데, 아무리 들여다봐도 짚이지 않습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `sg_vampires_chest` | 상자·담긴 물건(잠김) | 덧창 닫힌 집터 | 10,36 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×165, [보물창고 레드](../07_Item_and_Equipment_Database/item_food.md#hoard_red) ×1, [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×3, [주문 두루마리: 흡혈의 손길](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_vampiric_touch) ×1<br>내구 12 · AC 15 | `943` |
| `sg_mummies_chest` | 상자·담긴 물건(잠김) | 길을 잘못 가르치는 불빛 | 35,18 | 잠김 DC 15<br>안에 든 것: [사령 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_necrotic_resistance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×145, [주문 두루마리: 저주 해제](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_remove_curse) ×1<br>내구 12 · AC 15 | `944` |
| `sg_mimics_crate` | 상자·담긴 물건 | 주인 없는 짐 | 64,45 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [고리 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#ring_mail) ×1, [주문 두루마리: 생각 탐지](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_detect_thoughts) ×1<br>내구 8 · AC 15 | `945` |
| `sg_stable_crate` | 상자·담긴 물건 | 마구간지기의 밤 | 69,65 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×128, [대도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greataxe) ×1, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>내구 8 · AC 15 | `946` |
| `sg_wraith_crate` | 상자·담긴 물건 | 발소리 없는 행렬 | 27,36 | 안에 든 것: [언데드 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_undead_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×150, [주문 두루마리: 죽음 방비](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_death_ward) ×1<br>내구 8 · AC 15 | `947` |
| `square_lamp_w` | 장치 | 일곱째 관문 광장 | 34,48 | 판정 손재주 DC 12<br>작동 → 빛 square_lamp_w<br>내구 20 · AC 19 | `949` |
| `square_lamp_e` | 장치 | 일곱째 관문 광장 | 47,48 | 판정 손재주 DC 12<br>작동 → 빛 square_lamp_e<br>내구 20 · AC 19 | `967` |
| `square_lamp_s` | 장치 | 일곱째 관문 광장 | 46,56 | 판정 손재주 DC 12<br>작동 → 빛 square_lamp_s<br>내구 20 · AC 19 | `985` |
| `baker_crate` | 상자·담긴 물건 | 구역 밖 | 31,42 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×9, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×4<br>내구 8 · AC 15 | `1002` |
| `tower_stores` | 상자·담긴 물건 | (이름 없는 구역 `tower_foot`) | 55,53 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×2, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 8 · AC 15 | `214` |
| `shutter_a` | 장치 | (이름 없는 구역 `tower_stair`) | 133,3 | 판정 손재주 DC 10<br>작동 → 빛 shutter_light_b<br>내구 15 · AC 15 | `255` |
| `shutter_b` | 장치 | (이름 없는 구역 `tower_stair`) | 129,7 | 판정 손재주 DC 10<br>작동 → 빛 shutter_light_a<br>내구 15 · AC 15 | `273` |
| `shutter_c` | 장치 | (이름 없는 구역 `tower_stair`) | 131,10 | 판정 손재주 DC 10<br>작동 → 빛 shutter_light_c<br>내구 15 · AC 15 | `291` |
| `kas_chest` | 상자·담긴 물건(잠김) | (이름 없는 구역 `tower_winch`) | 130,29 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×180, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [주문 두루마리: 하급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lesser_restoration) ×1<br>정해진 전리품: [서리 장막 방패](../07_Item_and_Equipment_Database/magic_armor.md#frostveil_shield)<br>내구 12 · AC 15 | `342` |
| `hark_chest` | 상자·담긴 물건 | 하르크네 | 17,47 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×12, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×1, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `540` |
| `chain_brake` | 장치 | 벽 속 통로 | 157,45 | 작동 → 깃발 `sg_chain_down` 켬<br>내구 40 · AC 19 | `682` |
| `wall_chest` | 상자·담긴 물건(잠김) | 벽 속 통로 | 160,46 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) ×1, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>정해진 전리품: [생기 흐름의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_vital_current)<br>내구 12 · AC 15 | `693` |
| `nest_crate` | 상자·담긴 물건 | 매달린 집들 | 164,62 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×22, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×2<br>내구 8 · AC 15 | `746` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 매달린 집들로 내려가기 | 성벽 위로 올라가기 | 사다리 | 구역 밖 30,37 | 매달린 집들 162,62 | 항상 |
| 벽 밑으로 내려가기 | 매달린 집들로 올라가기 | 사다리 | 매달린 집들 150,63 | 구역 밖 17,41 | 항상 |
| 벽 속 통로로 들어가기 | 벽 밑으로 나가기 | 굴 입구 | 구역 밖 50,38 | 벽 속 통로 154,46 | 항상 |
| 쇠사슬 타고 탑으로 건너기 | 쇠사슬 타고 성벽 위로 건너기 | 밧줄 | 주인 없는 짐 60,37 | (이름 없는 구역 `tower_winch`) 125,31 | 이쪽 끝에서만 열 수 있음 → [`sg_chain_down`](../10_World_State_and_Flags/flags_stuv.md#sg_chain_down)<br>막힌 쪽 글: 「탑으로 가는 쇠사슬이 팽팽하게 당겨져 있어 손이 닿지 않습니다. 어디선가 풀어 주어야 늘어질 겁니다.」<br>열릴 때: 「」 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `tower_foot`) 65,48 | (이름 없는 구역 `tower_stair`) 135,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `tower_stair`) 125,10 | (이름 없는 구역 `tower_winch`) 125,34 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `tower_winch`) 135,26 | 관문 탑 꼭대기 135,50 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 빵집 헨네 27,21 | 빵집 2층 155,2 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 야경꾼네 56,23 | 야경꾼네 2층 158,24 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 벽 속 통로 151,44 | (이름 없는 구역 `chain_house`) 47,32 | 항상 |

## 숨은 것과 함정

- 함정 `gate_counterweight` 칸 40,52 — 발견 DC 15, 해체 DC 15, 내성 민첩 DC 15, 4d8 bludgeoning
- 한쪽에서만 열리는 지름길: 쇠사슬 타고 탑으로 건너기

## 상태 변화

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `seventh_anchor_cut` | 맵 전체의 빛·색이 바뀜, 소리 `far_bell` |
| 꺼짐(`seventh_anchor_cut`) | 칸 [0, 38, 80, 30]의 빛·색이 바뀜 |
| 꺼짐(`seventh_anchor_cut`) | 배경 `weight_w`(custom) — 이 나타남 |
| 꺼짐(`seventh_anchor_cut`) | 배경 `weight_chain_w`(custom) — 이 나타남 |
| `seventh_anchor_cut` | 배경 `weight_down_w`(custom) — 이 나타남 |
| 꺼짐(`seventh_anchor_cut`) | 배경 `weight_e`(custom) — 이 나타남 |
| 꺼짐(`seventh_anchor_cut`) | 배경 `weight_chain_e`(custom) — 이 나타남 |
| `seventh_anchor_cut` | 배경 `weight_down_e`(custom) — 이 나타남 |
| 꺼짐(`seventh_anchor_cut`) | 배경 `chain_square`(custom) — 이 나타남 |
| `seventh_anchor_cut` | 배경 `heap_a`(custom) — 이 나타남 |
| `seventh_anchor_cut` | 배경 `heap_b`(custom) — 이 나타남 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`gate_day_done`](../10_World_State_and_Flags/flags_ghij.md#gate_day_done) | 나타남: 장면 인물 미라; 나타남: 장면 인물 오스크 영감; 나타남: 장면 인물 루오; 나타남: 장면 인물 손을 뻗은 아이; 나타남: 장면 인물 산파 넬라; 나타남: 장면 인물 우편꾼 델; 나타남: 장면 인물 병사 테오 |
| [`gd_out_dell`](../10_World_State_and_Flags/flags_ghij.md#gd_out_dell) | 사라짐: 장면 인물 우편꾼 델 |
| [`gd_out_jon`](../10_World_State_and_Flags/flags_ghij.md#gd_out_jon) | 사라짐: 장면 인물 손을 뻗은 아이 |
| [`gd_out_mira`](../10_World_State_and_Flags/flags_ghij.md#gd_out_mira) | 사라짐: 장면 인물 미라 |
| [`gd_out_nella`](../10_World_State_and_Flags/flags_ghij.md#gd_out_nella) | 사라짐: 장면 인물 산파 넬라 |
| [`gd_out_osk`](../10_World_State_and_Flags/flags_ghij.md#gd_out_osk) | 사라짐: 장면 인물 오스크 영감 |
| [`gd_out_ruo`](../10_World_State_and_Flags/flags_ghij.md#gd_out_ruo) | 사라짐: 장면 인물 루오 |
| [`gd_out_teo`](../10_World_State_and_Flags/flags_ghij.md#gd_out_teo) | 사라짐: 장면 인물 병사 테오 |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | 나타남: 관문 마을 사람 ×4; 사라짐: 토르방 하르크; 사라짐: 카스 엘스; 사라짐: 호박 망령 ×4; 사라짐: 성문 밑에서 굶던 이; 사라짐: 장면 인물 손을 뻗은 아이 ×2; 나타남: 장면 인물 손을 뻗은 아이; 사라짐: 장면 인물 산파 넬라 ×2; 사라짐: 장면 인물 runner_1; 사라짐: 장면 인물 runner_2; 사라짐: 장면 인물 미라 ×2; 사라짐: 장면 인물 mother; 사라짐: 장면 인물 carter; 사라짐: 장면 인물 baker; 사라짐: 장면 인물 clothseller; 사라짐: 장면 인물 병사 테오 ×2; 사라짐: 장면 인물 guard_e; 나타남: 장면 인물 루오; 나타남: 장면 인물 오스크 영감; 나타남: 장면 인물 sleeper_2; 사라짐: 장면 인물 오스크 영감; 사라짐: 장면 인물 루오; 사라짐: 장면 인물 우편꾼 델; 사라짐: 장면 인물 kas_beam; 나타남: 장면 인물 kas_rest |
| [`torvan_captain_given`](../10_World_State_and_Flags/flags_stuv.md#torvan_captain_given) | 나타남: 장면 인물 굳은 보르스 |
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | 사라짐: 토르방 하르크; 사라짐: 장면 인물 손을 뻗은 아이 ×2 |
| [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) | 나타남: 토르방 하르크 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [gate_villager](../04_Dialogue_Database/gate_villager.md) | 의 관문 마을 사람에게 말 걸기(칸 38,55) — `seventh_anchor_cut`; 의 관문 마을 사람에게 말 걸기(칸 42,53) — `seventh_anchor_cut`; 의 관문 마을 사람에게 말 걸기(칸 33,46) — `seventh_anchor_cut`; 의 관문 마을 사람에게 말 걸기(칸 47,46) — `seventh_anchor_cut` |
| 대화 | [sayra_gate](../04_Dialogue_Database/sayra_gate.md) | 구역 진입:  구역 「rine_spot」(`rine_spot`) · 필요한 인물 `sayra` — [동행: sayra] 그리고 꺼짐(`sayra_let_go_revealed`) |
| 대화 | [seventh_anchor](../04_Dialogue_Database/seventh_anchor.md) | 의 카스 엘스에게 말 걸기(칸 129,54) — 꺼짐(`seventh_anchor_cut`) |
| 대화 | [sky_sinks](../04_Dialogue_Database/sky_sinks.md) | 구역 진입:  구역 「tower_foot」(`tower_foot`) · 우선순위 8 — `seventh_anchor_cut` |
| 대화 | [st_rine_awake](../04_Dialogue_Database/st_rine_awake.md) | 그 자리의 사람에게 말 걸기(칸 40,59) — `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`) |
| 대화 | [torvan_faces](../04_Dialogue_Database/torvan_faces.md) | 구역 진입:  구역 「village_lane」(`village_lane`) · 필요한 인물 `torvan` — [동행: torvan] 그리고 꺼짐(`seventh_anchor_cut`) |
| 대화 | [torvan_rine](../04_Dialogue_Database/torvan_rine.md) | 구역 진입:  구역 「 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 5 — [동행: torvan] 그리고 `act2_started` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`torvan_daughter_left`); 구역 진입:  구역 「 광장」(`square`) · 필요한 인물 `torvan` · 조건이 맞는 동안 되풀이 · 우선순위 6 — [동행: torvan] 그리고 `seventh_anchor_cut` 그리고 꺼짐(`torvan_daughter_woken`) |
| 대화 | [torvan_rine_alone](../04_Dialogue_Database/torvan_rine_alone.md) | 의 토르방 하르크에게 말 걸기(칸 41,58) — `torvan_left` 그리고 꺼짐(`torvan_daughter_woken`) 그리고 꺼짐(`seventh_anchor_cut`) |
| 컷신 | [seventh_arrive](../06_Event_Database/cutscenes.md#seventh_arrive) | {"arrive": true} |
| 컷신 | [seventh_falls](../06_Event_Database/cutscenes.md#seventh_falls) | {"flags": true} — `seventh_anchor_cut` |
| 컷신 | [seventh_rine](../06_Event_Database/cutscenes.md#seventh_rine) | {"zone": "rine_spot"} — 꺼짐(`seventh_anchor_cut`) 그리고 꺼짐(`torvan_daughter_woken`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [놓은 손](../05_Quest_Database/cq_sayra.md) | 퀘스트 단계 forgiven, 퀘스트 단계 kept_rine, 퀘스트 단계 let_go, 퀘스트 단계 told_me, 퀘스트 단계 told_torvan |
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | 퀘스트 단계 knows, 퀘스트 단계 waiting, 퀘스트 단계 woken |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 hastens |
| [일곱 닻](../05_Quest_Database/mq_seven_anchors.md) | 퀘스트 단계 cut, 퀘스트 단계 end_cut (완료), 퀘스트 단계 hastens, 퀘스트 단계 kept |
| [새벽 조각](../05_Quest_Database/sq_dawn_shard.md) | 퀘스트 단계 used (완료) |
| [서쪽 망루의 닻](../05_Quest_Database/sq_first_anchor.md) | 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 관문 마을 사람 `awake_1` — 조건: `seventh_anchor_cut` |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 증원 시체 — 호박 망령(조우 `sg_square`) |
| [고리 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#ring_mail) | 물체·상자 `sg_mimics_crate` |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 관문 마을 사람 4명(총 ×4)<br>품·시체 — 카스 엘스 `kas` — 조건: 꺼짐(`seventh_anchor_cut`) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 해골 군마 `sg_stable_1`<br>시체 — 유령 `sg_stable_3`<br>시체 — 호박 망령 `square_wraith_3` — 조건: 꺼짐(`seventh_anchor_cut`)<br>시체 — 늘어진 그림자 `stair_shade_3`<br>증원 시체 — 호박 망령(조우 `sg_square`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `sg_vampires_chest`(잠김 DC 15) ×165<br>물체·상자 `sg_mummies_chest`(잠김 DC 15) ×145<br>물체·상자 `sg_mimics_crate` ×120<br>물체·상자 `sg_stable_crate` ×128<br>물체·상자 `sg_wraith_crate` ×150<br>물체·상자 `baker_crate` ×9<br>물체·상자 `tower_stores` ×18<br>물체·상자 `kas_chest`(잠김 DC 15) ×180<br>물체·상자 `hark_chest` ×12<br>물체·상자 `wall_chest`(잠김 DC 15) ×120<br>물체·상자 `nest_crate` ×22<br>품·시체 — 관문 마을 사람 4명(총 ×38)<br>품·시체 — 카스 엘스 `kas` ×11 — 조건: 꺼짐(`seventh_anchor_cut`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 물체·상자 `tower_stores` ×2<br>물체·상자 `wall_chest`(잠김 DC 15) |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `hark_chest` |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 품·시체 — 관문 마을 사람 2명(총 ×2) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 시체 — 망령 `sg_wraith_1`<br>시체 — 그림자 `sg_wraith_5` |
| [대도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greataxe) | 물체·상자 `sg_stable_crate` |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 시체 — 해골 군마 `sg_stable_1`<br>시체 — 악령 `sg_wraith_0` |
| [보물창고 레드](../07_Item_and_Equipment_Database/item_food.md#hoard_red) | 물체·상자 `sg_vampires_chest`(잠김 DC 15) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 미라 `sg_mummies_0`<br>시체 — 도깨비불 `sg_mummies_2` ×2<br>시체 — 해골 군마 `sg_stable_0` ×2<br>시체 — 미노타우로스 해골 `sg_stable_2`<br>시체 — 유령 `sg_stable_3`<br>시체 — 그림자 `sg_wraith_5` ×2<br>시체 — 호박 망령 2명(총 ×4)<br>시체 — 성문 밑에서 굶던 이 `square_wraith_4` ×2 — 조건: 꺼짐(`seventh_anchor_cut`)<br>시체 — 늘어진 그림자 2명(총 ×2)<br>증원 시체 — 호박 망령(조우 `sg_square`) 2명(총 ×3)<br>증원 시체 — 늘어진 그림자(조우 `sg_tower_stair`) 2명(총 ×3) |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 카스 엘스 `kas` — 조건: 꺼짐(`seventh_anchor_cut`) |
| [사령 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_necrotic_resistance) | 물체·상자 `sg_mummies_chest`(잠김 DC 15) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `kas_chest`(잠김 DC 15)<br>물체·상자 `wall_chest`(잠김 DC 15) |
| [생기 흐름의 장화](../07_Item_and_Equipment_Database/magic_accessories.md#boots_of_the_vital_current) | 정해진 상자 `wall_chest` |
| [서리 장막 방패](../07_Item_and_Equipment_Database/magic_armor.md#frostveil_shield) | 정해진 상자 `kas_chest` |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `sg_vampires_chest`(잠김 DC 15) ×3 |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 품·시체 — 카스 엘스 `kas` — 조건: 꺼짐(`seventh_anchor_cut`) |
| [수상한 고기](../07_Item_and_Equipment_Database/item_food.md#suspicious_meat) | 품·시체 — 카스 엘스 `kas` — 조건: 꺼짐(`seventh_anchor_cut`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 미라 `sg_mummies_0`<br>시체 — 도깨비불 `sg_mummies_1`<br>시체 — 해골 군마 `sg_stable_0`<br>시체 — 유령 `sg_stable_3`<br>시체 — 악령 `sg_wraith_0`<br>시체 — 망령 `sg_wraith_1`<br>시체 — 그림자 `sg_wraith_5`<br>시체 — 호박 망령 2명(총 ×2)<br>시체 — 성문 밑에서 굶던 이 `square_wraith_4` — 조건: 꺼짐(`seventh_anchor_cut`)<br>시체 — 늘어진 그림자 `stair_shade_2`<br>증원 시체 — 호박 망령(조우 `sg_square`)<br>증원 시체 — 깊은 그림자(조우 `sg_tower_stair`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 늘어진 그림자 `stair_shade_2` |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 호박 망령 `square_wraith_1` — 조건: 꺼짐(`seventh_anchor_cut`)<br>시체 — 늘어진 그림자 2명(총 ×2)<br>증원 시체 — 늘어진 그림자(조우 `sg_tower_stair`) |
| [언데드 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_undead_slaying) | 물체·상자 `sg_wraith_crate` ×2 |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 증원 시체 — 깊은 그림자(조우 `sg_tower_stair`) |
| [주문 두루마리: 생각 탐지](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_detect_thoughts) | 물체·상자 `sg_mimics_crate` |
| [주문 두루마리: 저주 해제](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_remove_curse) | 물체·상자 `sg_mummies_chest`(잠김 DC 15) |
| [주문 두루마리: 죽음 방비](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_death_ward) | 물체·상자 `sg_wraith_crate` |
| [주문 두루마리: 하급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lesser_restoration) | 물체·상자 `kas_chest`(잠김 DC 15) |
| [주문 두루마리: 흡혈의 손길](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_vampiric_touch) | 물체·상자 `sg_vampires_chest`(잠김 DC 15) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `sg_stable_crate` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `hark_chest`<br>물체·상자 `nest_crate` |
| [호박 수프](../07_Item_and_Equipment_Database/item_food.md#pumpkin_soup) | 품·시체 — 관문 마을 사람 `awake_1` — 조건: `seventh_anchor_cut` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `baker_crate` ×4<br>물체·상자 `tower_stores` ×2<br>물체·상자 `nest_crate` ×2 |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_seventh_gate_17 | 조건 없음(항상) | 관문 마을 사람: 우리 애가 나보다 나이가 많아졌어.<br>관문 마을 사람: 인사는 했고?<br>관문 마을 사람: 존댓말이 나오더라고. |
| 마을 사람 말 | gossip_seventh_gate_18 | `bell_5` | 관문 마을 사람: 바르탄 쪽에서 아무도 안 와.<br>관문 마을 사람: 올 사람이 다 온 거겠지. |
| 동료끼리의 말 | banter_wheat | `act2_started` | 브루나 오스케: 15년째 같은 밀밭이에요. 질리지도 않나.<br>이세른 몰라스: 밀은 질리지 않아요.<br>브루나 오스케: 그건 증명했어요?<br>이세른 몰라스: …아니요. 가설이에요. |
