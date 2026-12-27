# 해시계탑 (gnomon)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Gnomon |
| 상태 | **구현 완료** |
| 위치 | 3막 |
| 크기 | 256×62칸(층·굴 자리 포함, 바깥 56×62) |
| 권장 레벨 | 11(진행표 레벨 10, 경험치 배율 5.0) |
| 빛 | dim |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/gnomon.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 3막 3~4절(10~12레벨) — 칼레단 정문 또는 하수로(지하)에서 들어온다. 앞뜰 → 1층 홀(망령 4 — 덧문 넷) → 2층 회랑(궁정 마법사 3 + 시종 골렘 — 왕명 패) → 3층 왕의 방 → 4층 예배당(브루나 갈래) → 5층 닻의 방 → 6층 계산의 방 → 마지막 계단(gnomon_threshold) → 꼭대기(베스페론 — 거울 넷). 왕과의 일이 끝나면 on_flags로 이렌 → 브루나 → 사이라 → 마지막 종이 이어지고, 결말 플래그가 서면 에필로그 화면. 전체 no_camp. |

## 배치도

![해시계탑 배치도](images/gnomon.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 해시계탑 정문 광장으로 [27, 55] | [왕도 칼레단](../02_World_and_Maps/calledan.md) | `gnomon_back_entry` | 조건 없음(항상) | `data/maps/gnomon.json:1398` |
| 하수로로 [227, 18] | [왕도 칼레단](../02_World_and_Maps/calledan.md) | `sewer_back_entry` | 조건 없음(항상) | `data/maps/gnomon.json:1399` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 해시계탑으로 | `gate_open` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 해시계탑 지하로 | (`greyear_tunnel_map` 또는 `sewer_way_found`) |

## 안의 장소

### 해시계탑 앞뜰

`gnomon_yard` · 구역 · 이동 지점 해시계탑 앞뜰 · `data/maps/gnomon.json:1388`

- 드나드는 길: 비계 오르기

### (이름 없는 구역 hall)

`hall` · 구역 · `data/maps/gnomon.json:101`

- 적: 호박 망령 ×4
- 살펴볼 것: 왕의 상(역사 DC 10)
- 물체·장치: 장치 4개(`hall_shutter_a`, `hall_shutter_b`, `hall_shutter_c`, `hall_shutter_d`)
- 사건: 컷신 `gnomon_hall`([해시계탑](../02_World_and_Maps/gnomon.md)); 조우 `gn_floor1`

### (이름 없는 구역 gallery)

`gallery` · 구역 · `data/maps/gnomon.json:292`

- 적: 궁정 마법사 ×3; 왕의 시종 골렘 ×1 (꺼짐(`kings_order`))
- 살펴볼 것: 왕실의 초상(역사 DC 10)
- 사건: 조우 `gn_floor2`

### 왕의 방

`kings_rooms` · 구역 · `data/maps/gnomon.json:423`

- 살펴볼 것: 왕의 침대(통찰 DC 10), 왕의 책상(조사 DC 12), 아이들의 방(통찰 DC 8), 시종의 자리(통찰 DC 5)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`king_chest`)
- 숨은 문: `servant_door`
- 드나드는 길: 열린 창으로 들어가기(3층); 위층으로 올라가기; 위층으로 올라가기; 벽 속 사다리 오르기

### (이름 없는 구역 chapel)

`chapel` · 구역 · `data/maps/gnomon.json:574`

- 사람: [브루나 오스케](../03_NPC_Database/bruna.md) (`bruna_voice_embraced`); [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md) (`bruna_voice_embraced`); [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md) (`bruna_voice_embraced`); [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md) (`bruna_voice_embraced`)
- 살펴볼 것: 종이 걸려 있던 자리(종교 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`chapel_crate`)
- 드나드는 길: 추 승강기 타기(4층으로) 🔒
- 사건: 대화 [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md); 조우 `gn_chapel`

### 닻의 방

`anchor_chamber` · 구역 · `data/maps/gnomon.json:701`

- 살펴볼 것: 바닥의 이름들(역사 DC 12)
- 사건: 대화 [spare_anchor](../04_Dialogue_Database/spare_anchor.md); 컷신 `gnomon_anchors`([해시계탑](../02_World_and_Maps/gnomon.md))

### 계산의 방

`calc_chamber` · 구역 · `data/maps/gnomon.json:790`

- 사람: [마렌](../03_NPC_Database/maren.md) (꺼짐(`maren_freed`))
- 사건: 대화 [isern_maren](../04_Dialogue_Database/isern_maren.md)

### (이름 없는 구역 last_stair)

`last_stair` · 구역 · `data/maps/gnomon.json:790`

- 드나드는 길: 위층으로 올라가기
- 사건: 대화 [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md)

### (이름 없는 구역 gnomon_top)

`gnomon_top` · 구역 · `data/maps/gnomon.json:884`

- 사람: [베스페론](../03_NPC_Database/vesperon.md); [이렌 콜](../03_NPC_Database/iren.md) (`iren_fought_last`); [사이라 벨](../03_NPC_Database/sayra.md) (`sayra_fought_last`)
- 살펴볼 것: 해(감지 DC 5), 해시계판(조사 DC 5)
- 물체·장치: 장치 4개(`mirror_a`, `mirror_b`, `mirror_c`, `mirror_d`)
- 사건: 대화 [vesperon_last](../04_Dialogue_Database/vesperon_last.md); 컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)); 조우 `gn_top`; 조우 `gn_top_echoes`

### (이름 없는 구역 gnomon_cellar)

`gnomon_cellar` · 구역 · `data/maps/gnomon.json:1274`

- 살펴볼 것: 누가 자던 자리(통찰 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`cellar_crate`)
- 드나드는 길: 위층으로 올라가기; 추 승강기 타기(4층으로) 🔒

### 2층 — 왕궁 회랑

`gnomon_tower_f2` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 적: 궁정 마법사 ×3; 왕의 시종 골렘 ×1 (꺼짐(`kings_order`))
- 살펴볼 것: 굳은 시종장(감지 DC 8), 왕실의 초상(역사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`gal_crate`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 3층 — 왕의 방

`gnomon_tower_f3` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 살펴볼 것: 왕의 침대(통찰 DC 10), 왕의 책상(조사 DC 12), 아이들의 방(통찰 DC 8), 시종의 자리(통찰 DC 5)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`king_chest`)
- 숨은 문: `servant_door`
- 드나드는 길: 열린 창으로 들어가기(3층); 위층으로 올라가기; 위층으로 올라가기; 벽 속 사다리 오르기

### 4층 — 종 없는 예배당

`gnomon_tower_f4` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 사람: [브루나 오스케](../03_NPC_Database/bruna.md) (`bruna_voice_embraced`); [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md) (`bruna_voice_embraced`); [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md) (`bruna_voice_embraced`); [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md) (`bruna_voice_embraced`)
- 살펴볼 것: 종이 걸려 있던 자리(종교 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`chapel_crate`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 벽 속 사다리 오르기; 벽 속 사다리 오르기; 추 승강기 타기(4층으로) 🔒

### 5층 — 닻의 방

`gnomon_tower_f5` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 살펴볼 것: 바닥의 이름들(역사 DC 12)
- 숨은 문: `servant_door_up`
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 벽 속 사다리 오르기

### 6층 — 계산의 방

`gnomon_tower_f6` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 사람: [마렌](../03_NPC_Database/maren.md) (꺼짐(`maren_freed`))
- 살펴볼 것: 벽의 계산식(비전학 DC 14)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 꼭대기 — 해시계 바늘 끝

`gnomon_tower_f7` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 사람: [베스페론](../03_NPC_Database/vesperon.md); [이렌 콜](../03_NPC_Database/iren.md) (`iren_fought_last`); [사이라 벨](../03_NPC_Database/sayra.md) (`sayra_fought_last`)
- 살펴볼 것: 해(감지 DC 5), 해시계판(조사 DC 5)
- 물체·장치: 장치 4개(`mirror_a`, `mirror_b`, `mirror_c`, `mirror_d`)
- 드나드는 길: 위층으로 올라가기

### 해시계탑 지하

`gnomon_tower_cellar` · 층·지하·굴 · 어두움 · `data/maps/gnomon.json:1`

- 살펴볼 것: 누가 자던 자리(통찰 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`cellar_crate`)
- 드나드는 길: 위층으로 올라가기; 추 승강기 타기(4층으로) 🔒

### 바깥 비계 — 아래 발판

`scaffold_f2` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 드나드는 길: 비계 오르기; 위 발판으로 오르기

### 바깥 비계 — 위 발판

`scaffold_f3` · 층·지하·굴 · `data/maps/gnomon.json:1`

- 살펴볼 것: 비계 널(생존 DC 10)
- 드나드는 길: 열린 창으로 들어가기(3층); 위 발판으로 오르기

### 해시계탑

`gnomon_tower` · 건물 1층 · `data/maps/gnomon.json:35`

도면 메모: 해시계탑 — 지하(하수로 출구) · 1층 홀(gn_floor1) · 2층 회랑(gn_floor2, 왕명 패) · 3층 왕의 방 · 4층 예배당(gn_floor4 — 브루나 갈래) · 5층 닻의 방 · 6층 계산의 방 · 꼭대기 해시계판(top_vesperon)

- 적: 호박 망령 ×4
- 살펴볼 것: 왕의 상(역사 DC 10), 경비 근무표(통찰 DC 8)
- 물체·장치: 장치 4개(`hall_shutter_a`, `hall_shutter_b`, `hall_shutter_c`, `hall_shutter_d`); 상자·담긴 물건 1개(`guard_crate`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [브루나 오스케](../03_NPC_Database/bruna.md) | (이름 없는 구역 `chapel`) | 147,8 | gn_chapel | `bruna_voice_embraced` | [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) | `621` |
| [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_0.md) | (이름 없는 구역 `chapel`) | 144,9 | gn_chapel | `bruna_voice_embraced` | [st_gnomon_brother_a](../04_Dialogue_Database/st_gnomon_brother_a.md) | `632` |
| [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_1.md) | (이름 없는 구역 `chapel`) | 150,9 | gn_chapel | `bruna_voice_embraced` | [st_gnomon_brother_b](../04_Dialogue_Database/st_gnomon_brother_b.md) | `642` |
| [저녁의 수사](../03_NPC_Database/gnomon__chapel_brother_2.md) | (이름 없는 구역 `chapel`) | 152,10 | gn_chapel | `bruna_voice_embraced` | [st_gnomon_brother_c](../04_Dialogue_Database/st_gnomon_brother_c.md) | `652` |
| [마렌](../03_NPC_Database/maren.md) | 계산의 방 | 183,15 | — | 꺼짐(`maren_freed`) | [isern_maren](../04_Dialogue_Database/isern_maren.md) | `837` |
| [베스페론](../03_NPC_Database/vesperon.md) | (이름 없는 구역 `gnomon_top`) | 183,43 | gn_top | 항상 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) | `1221` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `chamberlain` | 굳은 시종장 | 2층 — 왕궁 회랑 | 118,5 | 항상 |
| `courtier_0` | — | (이름 없는 구역 `gallery`) | 103,14 | 항상 |
| `courtier_1` | — | (이름 없는 구역 `gallery`) | 106,19 | 항상 |
| `courtier_2` | — | (이름 없는 구역 `gallery`) | 119,14 | 항상 |
| `courtier_3` | — | (이름 없는 구역 `gallery`) | 116,19 | 항상 |
| `courtier_4` | — | (이름 없는 구역 `gallery`) | 110,5 | 항상 |
| `courtier_5` | — | (이름 없는 구역 `gallery`) | 112,5 | 항상 |
| `golem_rest` | — | (이름 없는 구역 `gallery`) | 111,8 | `kings_order` |
| `anchor_man_0` | — | 닻의 방 | 143,45 | 항상 |
| `anchor_beam_0` | — | 닻의 방 | 143,45 | 항상 |
| `anchor_man_1` | — | 닻의 방 | 151,45 | 항상 |
| `anchor_beam_1` | — | 닻의 방 | 151,45 | 항상 |
| `anchor_man_2` | — | 닻의 방 | 145,53 | 항상 |
| `anchor_beam_2` | — | 닻의 방 | 145,53 | 항상 |
| `anchor_man_3` | — | 닻의 방 | 152,51 | 항상 |
| `anchor_beam_3` | — | 닻의 방 | 152,51 | 항상 |
| `spare_beam` | — | 닻의 방 | 147,48 | `anchors_given` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| (이름 없는 구역 `hall`) | 호박 망령 (`amber_wraith`) | 4 | 항상 | — | `247` |
| (이름 없는 구역 `gallery`) | 궁정 마법사 (`court_mage`) | 3 | 항상 | — | `379` |
| (이름 없는 구역 `gallery`) | 왕의 시종 골렘 (`king_golem`) | 1 | 꺼짐(`kings_order`) | — | `382` |
| (이름 없는 구역 `gnomon_top`) | [이렌 콜](../03_NPC_Database/iren.md) (`iren_foe`) | 1 | `iren_fought_last` | — | `1232` |
| (이름 없는 구역 `gnomon_top`) | [사이라 벨](../03_NPC_Database/sayra.md) (`sayra_foe`) | 1 | `sayra_fought_last` | — | `1233` |

### 조우 덧붙임(증원·정예·전리품)

**gn_floor1** 구역 「hall」 `data/content/encounters.json:181`

- 어려운 난이도 정예 배율 {"hp": 1.55, "dmg": 2.1, "hit": 2}
- 2라운드 증원(난이도 normal 이상): 호박 망령 ×3 — 예고 「홀 기둥 뒤마다 호박빛이 하나씩 켜집니다」 → 「홀의 기둥 뒤에서 망령들이 나옵니다」
- 3라운드 증원(난이도 hard 이상): 깊은 그림자 ×1, 호박 망령 ×1 — 예고 「홀 기둥 뒤마다 호박빛이 하나씩 켜집니다」 → 「홀이 더 어두워지더니, 그 어둠이 걸어 나옵니다」

**gn_floor2** 구역 「gallery」 `data/content/encounters.json:187`

- 어려운 난이도 정예 배율 {"hp": 1.15, "dmg": 1.3, "hit": 1}
- 3라운드 증원(난이도 normal 이상, `court_mage_0`가 살아 있으면): 궁정 마법사 ×1 — 예고 「궁정 마법사 하나가 벽의 설렁줄을 당깁니다. 그자를 쓰러뜨리지 않으면 하나가 더 옵니다」 → 「회랑 끝에서 궁정 마법사가 옵니다」
- 전리품: [깜박이는 반지](../07_Item_and_Equipment_Database/magic_accessories.md#flickering_ring) — `court_mage_0`가 지님

**gn_chapel** 구역 「chapel」 `data/content/encounters.json:193`

- 어려운 난이도 정예 배율 {"hp": 1.25, "dmg": 1.5, "hit": 1}
- 3라운드 증원(난이도 normal 이상, `high_priest_bruna`가 살아 있으면): 사제 ×1 — 예고 「사제들이 저녁 기도를 부릅니다. 브루나가 서 있는 동안 신도가 계속 모입니다」 → 「신도들이 예배당으로 들어옵니다」
- 전리품: [맹세지기 반지](../07_Item_and_Equipment_Database/magic_accessories.md#vowkeeper_ring) — `chapel_brother_0`가 지님

**gn_top** 구역 「gnomon_top」 `data/content/encounters.json:213`

- 어려운 난이도 정예 배율 {"hp": 1.35, "dmg": 1.7, "hit": 1}

**gn_top_echoes** 구역 「gnomon_top」 `data/content/regions/act3_echoes_encounters.json:5`

- 2라운드 증원(난이도 normal 이상, `vesperon`가 있으면, `db_bell_right`): dim vesperon · action sun_blade · note {"ko": "해의 칼이 흐려졌다", "en": "The Sun Blade dims"} — 예고 「서쪽 끝에서 종 줄이 팽팽하게 당겨집니다」 → 「종골의 종이 한 번 울립니다. 끝난 것은 끝났다고 알리는 소리입니다」
- 3라운드 증원(난이도 normal 이상, `vesperon`가 있으면, `sw_line_lit`): dim vesperon · action sun_blade · note {"ko": "해의 칼이 흐려졌다", "en": "The Sun Blade dims"} — 예고 「하늘에 걸린 별빛 한 가닥이 떨립니다」 → 「아인이 별빛 닻줄을 당기자, 해가 한 뼘 기웁니다」

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: (이름 없는 구역 `hall`)(`hall`), (이름 없는 구역 `gallery`)(`gallery`)

## 살펴보기

**왕의 상** `hall_king` — 역사 DC 10 · 칸 27,17 · (이름 없는 구역 `hall`) · `data/maps/gnomon.json:217`

- 성공: 책을 든 왕의 상이고, 받침에 해마다 새긴 금이 140개 있습니다. 마지막 금 옆에는 누가 손톱으로 「이제 그만 새겨도 되겠지.」라고 써 놓았습니다.
- 실패: 책을 든 왕의 상입니다. 받침에 금이 촘촘한데, 당신은 세다가 자꾸 틀립니다. 끝 쪽에 손톱자국 같은 것도 있지만 너무 얕아서 읽히지 않습니다.

**경비 근무표** `hall_roster` — 통찰 DC 8 · 칸 20,19 · 해시계탑 · `data/maps/gnomon.json:232`

- 성공: 마지막 해넘이제 날의 경비 근무표입니다. 저녁 교대 칸에 이름이 넷 있습니다. 저녁이 오지 않았으니, 그 넷은 아직도 교대하지 못한 겁니다.
- 실패: 경비 근무표에 이름과 시각이 빽빽합니다. 어느 줄에선가 자꾸 눈이 걸리는데, 무엇이 이상한지는 짚어 내지 못하겠습니다.

**굳은 시종장** `chamberlain_ex` — 감지 DC 8 · 칸 117,5 · 2층 — 왕궁 회랑 · `data/maps/gnomon.json:342`

- 성공: 계단 앞에 굳은 시종장이 「왕명」이라고 새긴 쇠 패를 들고 있습니다. 회랑의 쇠 골렘에게 보이면 길을 비키라는 표입니다. 당신이 손가락을 하나씩 펴서 패를 꺼내자, 멀리서 쇳소리가 한 번 나더니 멎습니다. — 켜지는 태그 [`kings_order`](../10_World_State_and_Flags/flags_klmn.md#kings_order)
- 실패: 시종장이 쇠 패를 꽉 쥔 채 굳어 있습니다. 당신이 아무리 애를 써도 손가락이 펴지지 않습니다.

**왕실의 초상** `gallery_painting` — 역사 DC 10 · 칸 110,3 · (이름 없는 구역 `gallery`) · `data/maps/gnomon.json:358`

- 성공: 왕과 왕비, 아이 셋, 손자를 그린 초상입니다. 왕만 빼고 모두 얼굴에 흰 꽃이 한 송이씩 붙어 있고, 꽃마다 날짜가 적혀 있습니다.
- 실패: 왕실 식구를 그린 큰 그림입니다. 화가 말고 다른 사람이 손을 댄 데가 있는 것 같은데, 높이 걸려 있어 자세히 보이지 않습니다.

**왕의 침대** `king_bed` — 통찰 DC 10 · 칸 116,41 · 왕의 방 · `data/maps/gnomon.json:475`

- 성공: 이불에 접힌 자국이 그대로인 것을 보니 15년 동안 아무도 눕지 않았습니다. 그런데 베개 옆에 개켜 둔 여자 옷 한 벌은 다릅니다. 매일 새로 개킨 자국이 있거든요.
- 실패: 왕의 침대는 이불 주름이 자로 잰 듯 반듯합니다. 온 방에 먼지가 앉았는데 딱 한 군데만 먼지가 없군요.

**왕의 책상** `king_desk` — 조사 DC 12 · 칸 106,54 · 왕의 방 · `data/maps/gnomon.json:490`

- 성공: 편지 초안이 백 장 넘게 쌓여 있는데, 모두 첫 줄이 똑같습니다. 「백성들에게. 미안하다.」 둘째 줄이 있는 것은 한 장도 없습니다.
- 실패: 쓰다 만 편지가 수북이 쌓여 있습니다. 어느 것이나 첫 줄만 쓰고 그 뒤로는 비워 두었습니다.

**아이들의 방** `children_room` — 통찰 DC 8 · 칸 118,54 · 왕의 방 · `data/maps/gnomon.json:502`

- 성공: 작은 침대가 두 개 있고, 벽에는 아이들 키를 잰 금이 있습니다. 셋의 금이 모두 같은 높이에서 멈췄습니다.
- 실패: 작은 침대와 낮은 문고리가 있는 방입니다. 벽에 누가 금을 그어 두었는데, 벽지 무늬와 섞여 잘 알아볼 수 없습니다.

**시종의 자리** `servant_niche` — 통찰 DC 5 · 칸 102,45 · 왕의 방 · `data/maps/gnomon.json:512`

- 성공: 벽 속에 한 사람이 지날 만한 길이 있고, 등잔 옆에는 「전하께서 오늘도 식사를 물리셨다.」라는 쪽지가 겹겹이 붙어 있습니다. 날짜만 모두 다릅니다. 사다리는 위로 이어져, 예배당 벽 뒤를 지나 5층까지 올라갑니다.
- 실패: 벽 속에 틈이 하나 있습니다. 쪽지가 하도 겹겹이 붙어서 읽을 수가 없습니다. 머리 위 어두운 데서 찬 바람이 내려옵니다.

**종이 걸려 있던 자리** `no_bell` — 종교 DC 8 · 칸 149,4 · (이름 없는 구역 `chapel`) · `data/maps/gnomon.json:604`

- 성공: 종은 없고 틀만 남았는데, 놋쇠 판에 「여기에 종을 걸지 말 것 — 왕명.」이라고 적혀 있습니다. 판을 뒤집어 보니 누가 작게 새겨 놓았군요. 「그래도 매일 줄을 당겨 봅니다.」
- 실패: 종이 걸려 있던 틀입니다. 놋쇠 판의 글은 하도 닦여서 희미합니다. 판을 박은 못 하나가 헐거워져 있네요.

**바닥의 이름들** `anchor_names` — 역사 DC 12 · 칸 147,50 · 닻의 방 · `data/maps/gnomon.json:738`

- 성공: 원 둘레에 일곱 이름이 있습니다. 첫째는 테반 루크, 일곱째는 카스 엘스, 가운데 넷은 왕의 신하들입니다. 이름마다 옆에 같은 글씨로 「자원함.」이라고 적혀 있는데, 하나만 다릅니다. 「[slow]내가 부탁함.[/slow]」
- 실패: 원 둘레에 일곱 이름이 새겨져 있습니다. 많이 닳아서 다 읽을 수는 없습니다. 당신은 몇 글자를 더듬다가 손을 뗍니다.

**벽의 계산식** `calc_wall` — 비전학 DC 14 · 칸 183,4 · 6층 — 계산의 방 · `data/maps/gnomon.json:820`

- 성공: 일곱 점을 잇는 계산식인데, 한 군데도 틀리지 않았습니다. 맨 아래에 작은 글씨가 있습니다. 「검산 — 마렌. 맞음. 근데 이거 사람 숫자야?」 거기에 대답은 적혀 있지 않습니다.
- 실패: 벽이 온통 계산식입니다. 일곱 점을 잇는 것 같기는 한데, 무엇을 구하려던 것인지는 따라갈 수가 없습니다.

**해** `top_sun_ex` — 감지 DC 5 · 칸 183,40 · (이름 없는 구역 `gnomon_top`) · `data/maps/gnomon.json:1179`

- 성공: 해가 손을 뻗으면 닿을 듯 가까운데 뜨겁지는 않습니다. 가까이서 보니 [gold][tremble]가장자리가 떨리고 있습니다.[/tremble][/gold]
- 실패: 당신이 손으로 해를 가리자 손가락 사이가 붉게 비칩니다. 이렇게 가까운데도 얼굴이 익지 않는군요. 눈이 시려서 더는 볼 수가 없습니다.

**해시계판** `top_dial_ex` — 조사 DC 5 · 칸 184,50 · (이름 없는 구역 `gnomon_top`) · `data/maps/gnomon.json:1199`

- 성공: 이 바닥 전체가 해시계이고, 바늘의 그림자가 시계 방향으로 돕니다. 그림자 안은 서늘해서 해의 빛이 닿지 않는데, 아마 왕의 빛도 마찬가지일 겁니다. 바깥 고리에는 이음매를 따라 금이 가 있어서 큰 충격이 오면 버티지 못하겠습니다.
- 실패: 바닥 전체가 해시계판이고, 바늘의 그림자가 천천히 돕니다. 그림자가 당신의 발등을 스치고 지나갈 때는 잠깐 눈이 편합니다.

**누가 자던 자리** `cellar_beds` — 통찰 DC 8 · 칸 225,6 · (이름 없는 구역 `gnomon_cellar`) · `data/maps/gnomon.json:1301`

- 성공: 담요가 두 장 있고 벽에는 날을 센 금이 있습니다. 서른까지 세고는, 그 뒤로 금 대신 해를 그렸군요. 똑같은 해를 줄줄이 그려 놓았습니다.
- 실패: 누가 자던 자리입니다. 벽에 금을 긋다가, 도중부터 동그라미로 바뀝니다.

**비계 널** `scaffold_ex` — 생존 DC 10 · 칸 252,2 · 바깥 비계 — 위 발판 · `data/maps/gnomon.json:1362`

- 성공: 안쪽 널은 단단합니다. 바깥쪽 널 넷은 색이 다른데, 밟으면 꺼질 만큼 썩었습니다. 탑 벽에 붙어 걸으면 괜찮겠습니다.
- 실패: 널이 군데군데 낡아서, 디딜 때마다 어느 쪽에선가 삐걱 소리가 납니다. 탑 벽 쪽은 조용한 편이네요.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `hall_shutter_a` | 장치 | (이름 없는 구역 `hall`) | 24,21 | 판정 손재주 DC 12<br>작동 → 빛 hall_win_a<br>내구 15 · AC 15 | `133` |
| `hall_shutter_b` | 장치 | (이름 없는 구역 `hall`) | 30,21 | 판정 손재주 DC 12<br>작동 → 빛 hall_win_b<br>내구 15 · AC 15 | `151` |
| `hall_shutter_c` | 장치 | (이름 없는 구역 `hall`) | 17,25 | 판정 손재주 DC 12<br>작동 → 빛 hall_win_c<br>내구 15 · AC 15 | `169` |
| `hall_shutter_d` | 장치 | (이름 없는 구역 `hall`) | 37,25 | 판정 손재주 DC 12<br>작동 → 빛 hall_win_d<br>내구 15 · AC 15 | `187` |
| `guard_crate` | 상자·담긴 물건 | 해시계탑 | 34,19 | 안에 든 것: [여러 표적 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_many_targets) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2<br>정해진 전리품: [아다만틴 부목 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#adamantine_splint_mail)<br>내구 8 · AC 15 | `206` |
| `gal_crate` | 상자·담긴 물건 | 2층 — 왕궁 회랑 | 107,4 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>정해진 전리품: [숨 돌려주는 손](../07_Item_and_Equipment_Database/magic_accessories.md#hands_of_returning_breath)<br>내구 8 · AC 15 | `339` |
| `king_chest` | 상자·담긴 물건(잠김) | 왕의 방 | 118,42 | 잠김 DC 20<br>안에 든 것: [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×260, [궁극 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_supreme_healing) ×1, [주문 두루마리: 상급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_restoration) ×1<br>정해진 전리품: [무지개 대지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#prismatic_archstaff)<br>내구 12 · AC 15 | `462` |
| `chapel_crate` | 상자·담긴 물건 | (이름 없는 구역 `chapel`) | 156,10 | 안에 든 것: [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) ×2, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×2<br>정해진 전리품: [새벽 피 철퇴](../07_Item_and_Equipment_Database/magic_weapons.md#dawnblood_mace)<br>내구 8 · AC 15 | `601` |
| `mirror_a` | 장치 | (이름 없는 구역 `gnomon_top`) | 179,45 | 쓸 수 있는 조건: `vesperon_fight`<br>판정 손재주 DC 15<br>작동 → action sun_blade · dim vesperon · note {"en": "The Sun Blade dims", "ko": "해의 칼이 흐려졌습니다"}<br>작동 → 빛 top_a<br>작동 → 깃발 `act3_vesperon_fell` 켬(top_mirrors 4.0개를 모두 하면)<br>작동 → note {"en": "Vesperon falls to his knees", "ko": "베스페론이 무릎을 꿇었습니다"} · 세력 진정 gn_top · 조건 `act3_vesperon_fell`<br>내구 40 · AC 15 | `1081` |
| `mirror_b` | 장치 | (이름 없는 구역 `gnomon_top`) | 187,45 | 쓸 수 있는 조건: `vesperon_fight`<br>판정 손재주 DC 15<br>작동 → action sun_blade · dim vesperon · note {"en": "The Sun Blade dims", "ko": "해의 칼이 흐려졌습니다"}<br>작동 → 빛 top_b<br>작동 → 깃발 `act3_vesperon_fell` 켬(top_mirrors 4.0개를 모두 하면)<br>작동 → note {"en": "Vesperon falls to his knees", "ko": "베스페론이 무릎을 꿇었습니다"} · 세력 진정 gn_top · 조건 `act3_vesperon_fell`<br>내구 40 · AC 15 | `1105` |
| `mirror_c` | 장치 | (이름 없는 구역 `gnomon_top`) | 179,52 | 쓸 수 있는 조건: `vesperon_fight`<br>판정 손재주 DC 15<br>작동 → action sun_blade · dim vesperon · note {"en": "The Sun Blade dims", "ko": "해의 칼이 흐려졌습니다"}<br>작동 → 빛 top_c<br>작동 → 깃발 `act3_vesperon_fell` 켬(top_mirrors 4.0개를 모두 하면)<br>작동 → note {"en": "Vesperon falls to his knees", "ko": "베스페론이 무릎을 꿇었습니다"} · 세력 진정 gn_top · 조건 `act3_vesperon_fell`<br>내구 40 · AC 15 | `1129` |
| `mirror_d` | 장치 | (이름 없는 구역 `gnomon_top`) | 187,52 | 쓸 수 있는 조건: `vesperon_fight`<br>판정 손재주 DC 15<br>작동 → action sun_blade · dim vesperon · note {"en": "The Sun Blade dims", "ko": "해의 칼이 흐려졌습니다"}<br>작동 → 빛 top_d<br>작동 → 깃발 `act3_vesperon_fell` 켬(top_mirrors 4.0개를 모두 하면)<br>작동 → note {"en": "Vesperon falls to his knees", "ko": "베스페론이 무릎을 꿇었습니다"} · 세력 진정 gn_top · 조건 `act3_vesperon_fell`<br>내구 40 · AC 15 | `1153` |
| `cellar_crate` | 상자·담긴 물건 | (이름 없는 구역 `gnomon_cellar`) | 228,8 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×48, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `1297` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 열린 창으로 들어가기(3층) | 창밖 비계로 나가기 | 밧줄 | 바깥 비계 — 위 발판 247,6 | 왕의 방 117,54 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | (이름 없는 구역 `gnomon_cellar`) 213,4 | 해시계탑 21,17 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 해시계탑 33,17 | 2층 — 왕궁 회랑 117,4 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 2층 — 왕궁 회랑 105,4 | 왕의 방 105,40 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 왕의 방 118,52 | 4층 — 종 없는 예배당 154,16 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 4층 — 종 없는 예배당 140,16 | 5층 — 닻의 방 140,52 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 5층 — 닻의 방 153,40 | 6층 — 계산의 방 189,4 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `last_stair`) 177,4 | 꼭대기 — 해시계 바늘 끝 177,40 | 항상 |
| 벽 속 사다리 오르기 | 벽 속 사다리 내려가기 | 사다리 | 왕의 방 102,46 | 4층 — 종 없는 예배당 138,10 | 항상 |
| 벽 속 사다리 오르기 | 벽 속 사다리 내려가기 | 사다리 | 4층 — 종 없는 예배당 138,12 | 5층 — 닻의 방 138,48 | 항상 |
| 추 승강기 타기(4층으로) | 추 승강기 타기(지하로) | lift | (이름 없는 구역 `gnomon_cellar`) 223,12 | (이름 없는 구역 `chapel`) 151,12 | 이쪽 끝에서만 열 수 있음 → [`gnomon_lift_free`](../10_World_State_and_Flags/flags_ghij.md#gnomon_lift_free)<br>막힌 쪽 글: 「승강기가 위에서 묶여 있습니다. 4층에서 고리를 풀어야 내려옵니다」<br>열릴 때: 「당신은 승강기 고리를 풀었습니다. 이제 지하와 4층을 오갈 수 있습니다」 |
| 비계 오르기 | 비계 내려가기 | 사다리 | 해시계탑 앞뜰 33,38 | 바깥 비계 — 아래 발판 210,44 | 항상 |
| 위 발판으로 오르기 | 아래 발판으로 내려가기 | 사다리 | 바깥 비계 — 아래 발판 217,38 | 바깥 비계 — 위 발판 253,2 | 항상 |

## 숨은 것과 함정

- 숨은 문 `servant_door` 칸 104,47 — 감지·조사 DC 15(왕의 방)
- 숨은 문 `servant_door_up` 칸 140,47 — 감지·조사 DC 15(5층 — 닻의 방)
- 한쪽에서만 열리는 지름길: 추 승강기 타기(4층으로)
- 판정으로만 드러나는 단서: 굳은 시종장(감지 DC 8) → `kings_order`

## 상태 변화

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`anchors_given`](../10_World_State_and_Flags/flags_abc.md#anchors_given) | 나타남: 장면 인물 spare_beam |
| [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) | 나타남: 저녁의 대사제 브루나; 나타남: 저녁의 수사 ×3 |
| [`iren_fought_last`](../10_World_State_and_Flags/flags_ghij.md#iren_fought_last) | 나타남: 이렌 콜 |
| [`kings_order`](../10_World_State_and_Flags/flags_klmn.md#kings_order) | 사라짐: 왕의 시종 골렘; 나타남: 장면 인물 golem_rest |
| [`maren_freed`](../10_World_State_and_Flags/flags_klmn.md#maren_freed) | 사라짐: 마렌 |
| [`sayra_fought_last`](../10_World_State_and_Flags/flags_stuv.md#sayra_fought_last) | 나타남: 사이라 벨 |

- 싸움터 장치 `gnomon_top`: {"break": {"collapse": "top_ring", "count": {"id": "top_mirrors", "need": 2.0}, "flag": "top_shaking", "hp": 0.5}, "of": "vesperon", "shade": {"action": "sun_ray", "at": [183.0, 48.0], "from": 180.0, "half": 1.3, "len": 10.0, "step": 45.0}}
- 무너지는 바닥 2곳: `top_ring`, `scaffold_rot`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [bruna_bell](../04_Dialogue_Database/bruna_bell.md) | 이어지는 장면(깃발이 켜지면 자동):  · 필요한 인물 `bruna` · 우선순위 30 — (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: bruna] |
| 대화 | [bruna_high_priest](../04_Dialogue_Database/bruna_high_priest.md) | 의 저녁의 대사제 브루나에게 말 걸기(칸 147,8) — `bruna_voice_embraced`; 구역 진입:  구역 「chapel」(`chapel`) · 필요한 인물 `high_priest_bruna` — `bruna_voice_embraced` |
| 대화 | [gnomon_threshold](../04_Dialogue_Database/gnomon_threshold.md) | 구역 진입:  구역 「last_stair」(`last_stair`) · 조건이 맞는 동안 되풀이 — 꺼짐(`gnomon_climbed`) |
| 대화 | [iren_last](../04_Dialogue_Database/iren_last.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 40 — (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: iren] |
| 대화 | [isern_maren](../04_Dialogue_Database/isern_maren.md) | 의 마렌에게 말 걸기(칸 183,15) — 꺼짐(`maren_freed`); 구역 진입:  구역 「계산의 방」(`calc_chamber`) · 필요한 인물 `maren` — 꺼짐(`isern_reversed_calc`) 그리고 꺼짐(`isern_took_heir`) 그리고 꺼짐(`isern_fled_with_maren`) |
| 대화 | [last_bell](../04_Dialogue_Database/last_bell.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 10 — (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) |
| 대화 | [sayra_last](../04_Dialogue_Database/sayra_last.md) | 이어지는 장면(깃발이 켜지면 자동):  · 우선순위 20 — `act3_claimed_seat` 그리고 `sayra_took_oath` 그리고 [동행: sayra] |
| 대화 | [spare_anchor](../04_Dialogue_Database/spare_anchor.md) | 구역 진입:  구역 「닻의 방」(`anchor_chamber`) — 꺼짐(`anchors_given`) 그리고 꺼짐(`anchors_left`) |
| 대화 | [st_gnomon_brother_a](../04_Dialogue_Database/st_gnomon_brother_a.md) | 의 저녁의 수사에게 말 걸기(칸 144,9) — `bruna_voice_embraced` |
| 대화 | [st_gnomon_brother_b](../04_Dialogue_Database/st_gnomon_brother_b.md) | 의 저녁의 수사에게 말 걸기(칸 150,9) — `bruna_voice_embraced` |
| 대화 | [st_gnomon_brother_c](../04_Dialogue_Database/st_gnomon_brother_c.md) | 의 저녁의 수사에게 말 걸기(칸 152,10) — `bruna_voice_embraced` |
| 대화 | [vesperon_last](../04_Dialogue_Database/vesperon_last.md) | 의 베스페론에게 말 걸기(칸 183,43); 구역 진입:  구역 「gnomon_top」(`gnomon_top`) · 필요한 인물 `vesperon` · 조건이 맞는 동안 되풀이 — 꺼짐(`vesperon_fight`) 그리고 꺼짐(`act3_vesperon_fell`) 그리고 꺼짐(`act3_vesperon_yielded`) 그리고 꺼짐(`act3_sided_with_vesperon`) 그리고 꺼짐(`act3_claimed_seat`) |
| 컷신 | [gnomon_anchors](../06_Event_Database/cutscenes.md#gnomon_anchors) | {"zone": "anchor_chamber"} |
| 컷신 | [gnomon_arrive](../06_Event_Database/cutscenes.md#gnomon_arrive) | {"arrive": true} — 꺼짐(`gnomon_climbed`) |
| 컷신 | [gnomon_endless](../06_Event_Database/cutscenes.md#gnomon_endless) | {"flags": true} — `world_endless` |
| 컷신 | [gnomon_hall](../06_Event_Database/cutscenes.md#gnomon_hall) | {"zone": "hall"} |
| 컷신 | [gnomon_king](../06_Event_Database/cutscenes.md#gnomon_king) | {"zone": "gnomon_top"} — 꺼짐(`vesperon_fight`) 그리고 꺼짐(`act3_vesperon_fell`) 그리고 꺼짐(`act3_vesperon_yielded`) 그리고 꺼짐(`act3_sided_with_vesperon`) 그리고 꺼짐(`act3_claimed_seat`) |
| 컷신 | [gnomon_last_light](../06_Event_Database/cutscenes.md#gnomon_last_light) | {"flags": true} — `world_sun_set` |
| 컷신 | [gnomon_ring](../06_Event_Database/cutscenes.md#gnomon_ring) | {"combat": true} — `top_shaking` |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | 퀘스트 단계 end_bruna_put_down_bell (완료), 퀘스트 단계 end_hp_fought (완료), 퀘스트 단계 putdown, 퀘스트 단계 rang (완료), 퀘스트 단계 silent (완료) |
| [멈춘 숨](../05_Quest_Database/cq_iren.md) | 퀘스트 단계 anchor, 퀘스트 단계 begged (완료), 퀘스트 단계 end (완료), 퀘스트 단계 end_iren_made_anchor (완료), 퀘스트 단계 fought, 퀘스트 단계 king (완료) |
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | 퀘스트 단계 anchor, 퀘스트 단계 end_isern_made_anchor (완료), 퀘스트 단계 fled (완료), 퀘스트 단계 heir (완료), 퀘스트 단계 holds, 퀘스트 단계 maren_freed, 퀘스트 단계 maren_met, 퀘스트 단계 reversed (완료) |
| [입장료](../05_Quest_Database/cq_orso.md) | 퀘스트 단계 end_unvisited (완료) |
| [놓은 손](../05_Quest_Database/cq_sayra.md) | 퀘스트 단계 end_oath_endless (완료), 퀘스트 단계 end_oath_set (완료), 퀘스트 단계 fought (완료), 퀘스트 단계 lowered (완료) |
| [정원의 노인](../05_Quest_Database/mq_dream_garden.md) | 퀘스트 단계 end_away (완료) |
| [해시계탑](../05_Quest_Database/mq_gnomon.md) | 퀘스트 단계 ash, 퀘스트 단계 claimed, 퀘스트 단계 end_away (완료), 퀘스트 단계 end_free (완료), 퀘스트 단계 end_king (완료), 퀘스트 단계 end_player (완료), 퀘스트 단계 end_rewrite (완료), 퀘스트 단계 end_shatter (완료), 퀘스트 단계 fell, 퀘스트 단계 no_spare, 퀘스트 단계 sided, 퀘스트 단계 spare, 퀘스트 단계 yielded |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 away (완료), 퀘스트 단계 caught (완료), 퀘스트 단계 cost, 퀘스트 단계 free (완료), 퀘스트 단계 king (완료), 퀘스트 단계 rewritten (완료), 퀘스트 단계 shattered (완료) |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [걸어 다니는 성채](../07_Item_and_Equipment_Database/magic_armor.md#walking_bastion) | 이름 있는 전리품 — 왕의 시종 골렘 `king_golem` — 조건: 꺼짐(`kings_order`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 마렌 `maren` — 조건: 꺼짐(`maren_freed`) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 궁정 마법사 2명(총 ×4)<br>품·시체 — 마렌 `maren` — 조건: 꺼짐(`maren_freed`) |
| [궁극 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_supreme_healing) | 물체·상자 `king_chest`(잠김 DC 20) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `guard_crate` ×70<br>물체·상자 `gal_crate` ×90<br>물체·상자 `king_chest`(잠김 DC 20) ×260<br>물체·상자 `cellar_crate` ×48<br>품·시체 — 저녁의 수사 3명(총 ×33)<br>시체 — 궁정 마법사 3명(총 ×54)<br>품·시체 — 마렌 `maren` ×7 — 조건: 꺼짐(`maren_freed`)<br>증원 시체 — 사제(조우 `gn_chapel`) ×13<br>증원 시체 — 궁정 마법사(조우 `gn_floor2`) ×25 |
| [기도 패](../07_Item_and_Equipment_Database/item_material.md#prayer_tag) | 증원 시체 — 사제(조우 `gn_chapel`) |
| [깜박이는 반지](../07_Item_and_Equipment_Database/magic_accessories.md#flickering_ring) | 이름 있는 전리품 — 궁정 마법사 `court_mage_0` |
| [대검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatsword) | 시체 — 이렌 콜 `iren_foe` — 조건: `iren_fought_last` |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 궁정 마법사 `court_mage_1` ×2<br>증원 시체 — 사제(조우 `gn_chapel`) |
| [돼지 머리](../07_Item_and_Equipment_Database/item_food.md#pigs_head) | 시체 — 궁정 마법사 `court_mage_0` |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 시체 — 궁정 마법사 `court_mage_1` |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 시체 — 궁정 마법사 `court_mage_1` |
| [맹세지기 반지](../07_Item_and_Equipment_Database/magic_accessories.md#vowkeeper_ring) | 이름 있는 전리품 — 저녁의 수사 `chapel_brother_0` — 조건: `bruna_voice_embraced` |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 품·시체 — 저녁의 수사 3명(총 ×3)<br>증원 시체 — 사제(조우 `gn_chapel`) |
| [무지개 대지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#prismatic_archstaff) | 정해진 상자 `king_chest` |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `cellar_crate` |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 이렌 콜 `iren_foe` — 조건: `iren_fought_last` |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 호박 망령 3명(총 ×3)<br>증원 시체 — 호박 망령(조우 `gn_floor1`) 2명(총 ×4)<br>증원 시체 — 깊은 그림자(조우 `gn_floor1`) ×2 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `cellar_crate` ×2 |
| [새벽 피 철퇴](../07_Item_and_Equipment_Database/magic_weapons.md#dawnblood_mace) | 정해진 상자 `chapel_crate` |
| [섬 진판델](../07_Item_and_Equipment_Database/item_food.md#island_zinfandel) | 품·시체 — 마렌 `maren` — 조건: 꺼짐(`maren_freed`) |
| [성수](../07_Item_and_Equipment_Database/item_gear.md#holy_water) | 물체·상자 `chapel_crate` ×2<br>품·시체 — 저녁의 수사 3명(총 ×3) |
| [소검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortsword) | 시체 — 사이라 벨 `sayra_foe` — 조건: `sayra_fought_last` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 사이라 벨 `sayra_foe` — 조건: `sayra_fought_last` |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 호박 망령 3명(총 ×3)<br>시체 — 베스페론 `vesperon` |
| [숨 돌려주는 손](../07_Item_and_Equipment_Database/magic_accessories.md#hands_of_returning_breath) | 정해진 상자 `gal_crate` |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 증원 시체 — 사제(조우 `gn_chapel`) |
| [아다만틴 부목 갑옷](../07_Item_and_Equipment_Database/magic_armor.md#adamantine_splint_mail) | 정해진 상자 `guard_crate` |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 호박 망령 2명(총 ×2) |
| [여러 표적 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_many_targets) | 물체·상자 `guard_crate` ×3 |
| [영웅의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_heroism) | 물체·상자 `king_chest`(잠김 DC 20) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 시체 — 사이라 벨 `sayra_foe` — 조건: `sayra_fought_last` |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 증원 시체 — 사제(조우 `gn_chapel`) |
| [주문 두루마리: 가시 세례](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_thorn_volley) | 시체 — 궁정 마법사 `court_mage_0` |
| [주문 두루마리: 그늘의 손아귀](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_umbral_grasp) | 시체 — 궁정 마법사 `court_mage_1` |
| [주문 두루마리: 방패](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_shield) | 시체 — 궁정 마법사 2명(총 ×2) |
| [주문 두루마리: 상급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_greater_restoration) | 물체·상자 `king_chest`(잠김 DC 20) |
| [주문 두루마리: 원소 무기화](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_elemental_edge) | 증원 시체 — 궁정 마법사(조우 `gn_floor2`) |
| [주문 두루마리: 전염병](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_contagion) | 증원 시체 — 궁정 마법사(조우 `gn_floor2`) |
| [주문 두루마리: 휘감기](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_entangle) | 증원 시체 — 궁정 마법사(조우 `gn_floor2`) |
| [주문서 낱장](../07_Item_and_Equipment_Database/item_material.md#loose_pages) | 시체 — 궁정 마법사 `court_mage_0`<br>증원 시체 — 궁정 마법사(조우 `gn_floor2`) |
| [청포도](../07_Item_and_Equipment_Database/item_food.md#green_grapes) | 품·시체 — 저녁의 수사 `chapel_brother_0` — 조건: `bruna_voice_embraced` |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `guard_crate` ×2<br>물체·상자 `gal_crate`<br>물체·상자 `chapel_crate` ×2 |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 품·시체 — 저녁의 수사 2명(총 ×2) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 증원 시체 — 궁정 마법사(조우 `gn_floor2`) ×2 |
| [해시계 조각](../07_Item_and_Equipment_Database/item_material.md#sundial_splinter) | 시체 — 궁정 마법사 `court_mage_2`<br>시체 — 호박 망령 `hall_wraith_3`<br>시체 — 베스페론 `vesperon` |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 시체 — 호박 망령 `hall_wraith_1`<br>시체 — 저녁의 대사제 브루나 `high_priest_bruna` — 조건: `bruna_voice_embraced`<br>증원 시체 — 호박 망령(조우 `gn_floor1`) |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 마렌 `maren` — 조건: 꺼짐(`maren_freed`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 동료끼리의 말 | banter_calledan_shadow | `act3_started` | 이세른 몰라스: 15년 전에 이 성문의 그림자를 쟀어요.<br>토르방 하르크: 몇이었나.<br>이세른 몰라스: 지금하고 같아요. 그게 문제죠. |
