# 별배 무덤 (starwreck)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Starwreck |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 175×48칸(층·굴 자리 포함, 바깥 62×48) |
| 권장 레벨 | 8(진행표 레벨 8, 경험치 배율 0.8) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 side, side_fight이(가) 지나감 |
| 원본 | `data/maps/starwreck.json` |
| 기획 메모(원본 note_ko) | 월드 확장 R3(62×48 + 배 세 층·뱃머리·분화구 굴) — 남쪽 벼랑 야영지(8) → 돌계단 턱(5)·밧줄 → 파편밭(2, 전투) → 갈라진 선체로 별심장 방(1층, 우두머리) → 선실(2층, 되풀이의 단서) → 기운 갑판(3층, 되풀이하는 선원들). 떠 있는 파편 다리(8, 끊긴 곳은 뛰어넘기) → 갑판 뒤쪽. 부러진 뱃머리(서쪽), 살아남은 이들의 분화구 굴(북서). 차례 맞추기 sw_hour: 별판 → 종 → 돛 → 심장 덮개. |

## 배치도

![별배 무덤 배치도](images/starwreck.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [29, 46] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `starwreck_entry` | 조건 없음(항상) | `data/maps/starwreck.json:176` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 별배 무덤으로 | 조건 없음(항상) |

## 안의 장소

### 따라 움직이는 돌기둥

`sw_roper` · 구역 · `data/maps/starwreck.json:11`

- 적: 녹먹이 ×1; 바위촉수 ×1
- 살펴볼 것: 돌기둥 스케치(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sw_roper_crate`)
- 드나드는 길: 위층으로 올라가기
- 사건: 조우 `sw_roper`

### 검게 녹은 갑판

`sw_pudding` · 구역 · `data/maps/starwreck.json:12`

- 적: 검은 푸딩 ×2
- 살펴볼 것: 반쯤 녹은 닻(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sw_pudding_crate`); 상자·담긴 물건(잠김) 1개(`hold_locker`)
- 사건: 조우 `sw_pudding`

### 동전 냄새를 맡는 돌

`sw_xorn` · 구역 · `data/maps/starwreck.json:13`

- 적: 녹먹이 ×1; 조른 ×1
- 살펴볼 것: 씹힌 돈주머니(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`sw_xorn_crate`)
- 사건: 조우 `sw_xorn`

### 돌이 돌아앉는 자리

`sw_earth` · 구역 · `data/maps/starwreck.json:14`

- 적: 흙 정령 ×1
- 살펴볼 것: 밀려난 고랑(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`sw_earth_crate`)
- 사건: 조우 `sw_earth`

### 분화구 아래

`first_camp` · 층·지하·굴 · `data/maps/starwreck.json:15`

- 살펴볼 것: 돌무더기 여덟(종교 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`camp_cache`)
- 드나드는 길: 갈라진 바위틈으로

### 벼랑 야영지

`wreck_camp` · 구역 · 이동 지점 벼랑 야영지 · `data/maps/starwreck.json:16`

- 사람: [별 줍는 노인](../03_NPC_Database/osk.md); [시계지기 유그](../03_NPC_Database/yug.md) (꺼짐(`dead_yug`)); [유리 줍는 마디](../03_NPC_Database/madi.md) (꺼짐(`dead_madi`)); [항해사 아인](../03_NPC_Database/ain.md) (`sw_ain_ashore` 그리고 꺼짐(`dead_ain`))
- 살펴볼 것: 떨어지는 불빛(감지 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`camp_crate`)
- 드나드는 길: 밧줄로 골짜기에 내려가기

### 파편밭

`wreck_field` · 구역 · `data/maps/starwreck.json:17`

- 적: 별벌레 ×3; 별쇠 파수병 ×1
- 살펴볼 것: 뱃머리 조각(역사 DC 11)
- 물체·장치: 상자·담긴 물건 3개(`star_rivet_1`, `star_rivet_0`, `field_crate`); 상자·담긴 물건(잠김) 2개(`bridge_pack`, `prow_chest`)
- 함정: `wreck_coil`
- 드나드는 길: 부러진 갑판으로 건너가기; 갈라진 바위틈으로

### 갈라진 선체

`wreck_field_east` · 구역 · 이동 지점 갈라진 선체 · `data/maps/starwreck.json:18`

- 적: 별벌레 ×2; 별쇠 파수병 ×1
- 살펴볼 것: 그을린 골(자연 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`star_rivet_2`)
- 드나드는 길: 밧줄로 골짜기에 내려가기

### (이름 없는 구역 debris_bridge)

`debris_bridge` · 구역 · `data/maps/starwreck.json:19`

- 물체·장치: 상자·담긴 물건(잠김) 1개(`bridge_pack`)
- 함정: `wreck_coil`
- 드나드는 길: 부러진 갑판으로 건너가기

### 별심장 방

`heart_hold` · 구역 · `data/maps/starwreck.json:337`

- 사람: [별심장 파수](../03_NPC_Database/heart_warden.md)
- 적: 녹먹이 ×1; 바위촉수 ×1
- 살펴볼 것: 돌기둥 스케치(감지 DC 12), 반쯤 녹은 닻(감지 DC 12), 별심장(비전학 DC 14)
- 물체·장치: 상자·담긴 물건 3개(`sw_roper_crate`, `star_rivet_4`, `starheart`); 장치 2개(`ward_pylon_a`, `ward_pylon_b`); 상자·담긴 물건(잠김) 1개(`hold_locker`)
- 드나드는 길: 위층으로 올라가기
- 사건: 대화 [sw_warden](../04_Dialogue_Database/sw_warden.md); 조우 `sw_heart`

### 기운 선실

`ship_cabins` · 구역 · `data/maps/starwreck.json:338`

- 살펴볼 것: 항해 일지(조사 DC 10), 복도의 당직 수칙(조사 DC 8), 별판의 셈(비전학 DC 17)
- 물체·장치: 장치 3개(`hour_table`, `hour_heart`, `loop_cut`); 상자·담긴 물건(잠김) 1개(`captain_chest`)
- 드나드는 길: 위층으로 올라가기; 갑판으로 오르기

### 기운 갑판

`ship_deck` · 구역 · `data/maps/starwreck.json:339`

- 사람: [항해사 아인](../03_NPC_Database/ain.md) (`sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`)); [선장 오르마](../03_NPC_Database/starwreck__echo_0.md) (꺼짐(`sw_loop_broken`))
- 적: 되풀이하는 선원 ×2 (꺼짐(`sw_loop_broken`)); 되풀이하는 포수 ×2 (꺼짐(`sw_loop_broken`))
- 살펴볼 것: 난간의 세 자리(감지 DC 11)
- 물체·장치: 장치 2개(`hour_bell`, `hour_sail`)
- 드나드는 길: 부러진 갑판으로 건너가기; 갑판으로 오르기
- 사건: 대화 [sw_captain](../04_Dialogue_Database/sw_captain.md); 조우 `sw_deck`

### 부러진 뱃머리

`broken_prow` · 구역 · `data/maps/starwreck.json:340`

- 적: 별벌레 ×2
- 살펴볼 것: 뱃머리 조각(역사 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`prow_chest`)

### 기운 선실

`starship_f2` · 층·지하·굴 · `data/maps/starwreck.json:1`

- 살펴볼 것: 항해 일지(조사 DC 10), 복도의 당직 수칙(조사 DC 8), 별판의 셈(비전학 DC 17)
- 물체·장치: 장치 3개(`hour_table`, `hour_heart`, `loop_cut`); 상자·담긴 물건(잠김) 1개(`captain_chest`)
- 드나드는 길: 위층으로 올라가기; 갑판으로 오르기

### 기운 갑판

`starship_f3` · 층·지하·굴 · `data/maps/starwreck.json:1`

- 사람: [항해사 아인](../03_NPC_Database/ain.md) (`sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`)); [선장 오르마](../03_NPC_Database/starwreck__echo_0.md) (꺼짐(`sw_loop_broken`))
- 적: 되풀이하는 선원 ×2 (꺼짐(`sw_loop_broken`)); 되풀이하는 포수 ×2 (꺼짐(`sw_loop_broken`))
- 살펴볼 것: 난간의 세 자리(감지 DC 11)
- 물체·장치: 장치 2개(`hour_bell`, `hour_sail`)
- 드나드는 길: 부러진 갑판으로 건너가기; 갑판으로 오르기

### 별배

`starship` · 건물 1층 · `data/maps/starwreck.json:359`

도면 메모: 별배 — 1층 별심장 방(부러진 옆구리로 들어감), 2층 선실, 3층 기운 갑판

- 사람: [별심장 파수](../03_NPC_Database/heart_warden.md)
- 적: 녹먹이 ×1; 바위촉수 ×1
- 살펴볼 것: 돌기둥 스케치(감지 DC 12), 반쯤 녹은 닻(감지 DC 12), 별심장(비전학 DC 14)
- 물체·장치: 상자·담긴 물건 3개(`sw_roper_crate`, `star_rivet_4`, `starheart`); 장치 2개(`ward_pylon_a`, `ward_pylon_b`); 상자·담긴 물건(잠김) 1개(`hold_locker`)
- 드나드는 길: 위층으로 올라가기

### 부러진 뱃머리

`prow` · 건물 1층 · `data/maps/starwreck.json:359`

도면 메모: 부러진 뱃머리 — 안쪽 상자·배 이름

- 적: 별벌레 ×2
- 살펴볼 것: 뱃머리 조각(역사 DC 11)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`prow_chest`)

### 그 밖의 자리

`_outside` · 나머지

- 물체·장치: 상자·담긴 물건 1개(`star_rivet_3`)

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [별 줍는 노인](../03_NPC_Database/osk.md) | 벼랑 야영지 | 28,40 | wreck_folk | 항상 | [sq_osk](../04_Dialogue_Database/sq_osk.md) | `29` |
| [시계지기 유그](../03_NPC_Database/yug.md) | 벼랑 야영지 | 35,39 | folk | 꺼짐(`dead_yug`) | [sw_yug](../04_Dialogue_Database/sw_yug.md) | `36` |
| [유리 줍는 마디](../03_NPC_Database/madi.md) | 벼랑 야영지 | 29,38 | folk | 꺼짐(`dead_madi`) | [sw_madi](../04_Dialogue_Database/sw_madi.md) | `60` |
| [항해사 아인](../03_NPC_Database/ain.md) | 기운 갑판 | 169,33 | folk | `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) | [sw_ain](../04_Dialogue_Database/sw_ain.md) | `83` |
| [항해사 아인](../03_NPC_Database/ain.md) | 벼랑 야영지 | 37,41 | folk | `sw_ain_ashore` 그리고 꺼짐(`dead_ain`) | [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md) | `107` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `ain_frozen` | — | 기운 갑판 | 169,33 | 꺼짐(`sw_loop_broken`) |
| `pio` | — | 기운 선실 | 169,10 | 꺼짐(`sw_loop_broken`) |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 따라 움직이는 돌기둥 | 녹먹이 (`rust_monster`) | 1 | 항상 | — | `22` |
| 따라 움직이는 돌기둥 | 바위촉수 (`roper`) | 1 | 항상 | 매복 | `23` |
| 검게 녹은 갑판 | 검은 푸딩 (`black_pudding`) | 2 | 항상 | — | `24` |
| 동전 냄새를 맡는 돌 | 녹먹이 (`rust_monster`) | 1 | 항상 | — | `26` |
| 동전 냄새를 맡는 돌 | 조른 (`xorn`) | 1 | 항상 | — | `27` |
| 돌이 돌아앉는 자리 | 흙 정령 (`earth_elemental`) | 1 | 항상 | — | `28` |
| 부러진 뱃머리 | 별벌레 (`star_mite`) | 2 | 항상 | — | `130` |
| 파편밭 | 별벌레 (`star_mite`) | 1 | 항상 | — | `131` |
| 갈라진 선체 | 별벌레 (`star_mite`) | 2 | 항상 | — | `133` |
| 파편밭 | 별쇠 파수병 (`star_sentry`) | 1 | 항상 | — | `135` |
| 갈라진 선체 | 별쇠 파수병 (`star_sentry`) | 1 | 항상 | — | `136` |
| 기운 갑판 | [선장 오르마](../03_NPC_Database/starwreck__echo_0.md) (`echo_captain`) | 1 | 꺼짐(`sw_loop_broken`) | — | `137` |
| 기운 갑판 | 되풀이하는 선원 (`echo_sailor`) | 2 | 꺼짐(`sw_loop_broken`) | — | `138` |
| 기운 갑판 | 되풀이하는 포수 (`echo_gunner`) | 2 | 꺼짐(`sw_loop_broken`) | — | `140` |
| 별심장 방 | [별심장 파수](../03_NPC_Database/heart_warden.md) (`heart_warden`) | 1 | 항상 | — | `142` |

### 조우 덧붙임(증원·정예·전리품)

**sw_heart** 구역 「별심장 방」 `data/content/regions/starwreck_encounters.json:5`

- 3라운드 증원(난이도 hard 이상, `heart_warden`가 살아 있으면): 별벌레 ×2 — 예고 「벽 속에서 유리 긁는 소리가 들립니다. 별심장 파수를 쓰러뜨리지 않으면 뚫고 나옵니다」 → 「별벌레들이 빛을 따라 나옵니다」
- 전리품: [별쇠 장검](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_blade) — `heart_warden`가 지님
- 전리품: [별쇠 활](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_bow) — `heart_warden`가 지님

**sw_deck** 구역 「기운 갑판」 `data/content/regions/starwreck_encounters.json:6`

- 2라운드 증원(난이도 hard 이상, `echo_0`가 살아 있으면): 되풀이하는 선원 ×1, 되풀이하는 포수 ×1 — 예고 「난간 너머에서 손이 올라옵니다. 선장 오르마를 쓰러뜨리지 않으면 떨어졌던 선원들이 돌아옵니다」 → 「떨어졌던 선원 둘이 다시 갑판에 섭니다」

**sw_earth** 구역 「돌이 돌아앉는 자리」 `data/content/regions/wild_encounters.json:41`


**sw_xorn** 구역 「동전 냄새를 맡는 돌」 `data/content/regions/wild_more_encounters.json:293`


**sw_pudding** 구역 「검게 녹은 갑판」 `data/content/regions/wild_more_encounters.json:299`


**sw_roper** 구역 「따라 움직이는 돌기둥」 `data/content/regions/wild_more_encounters.json:305`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 따라 움직이는 돌기둥(`sw_roper`), 검게 녹은 갑판(`sw_pudding`), 동전 냄새를 맡는 돌(`sw_xorn`), 돌이 돌아앉는 자리(`sw_earth`), 파편밭(`wreck_field`), 별심장 방(`heart_hold`), 기운 갑판(`ship_deck`)

## 살펴보기

**돌기둥 스케치** `sw_roper_sign` — 감지 DC 12 · 칸 25,21 · 따라 움직이는 돌기둥 · `data/maps/starwreck.json:218`

- 성공: 같은 돌기둥을 사흘 동안 그렸습니다. 날마다 조금씩 큽니다. 멀어서가 아니라 가까워져서 그렇습니다.
- 실패: 돌기둥을 그린 그림입니다.

**반쯤 녹은 닻** `sw_pudding_sign` — 감지 DC 12 · 칸 48,18 · 검게 녹은 갑판 · `data/maps/starwreck.json:219`

- 성공: 별배의 닻입니다. 아래쪽 반이 없습니다. 끊긴 자리가 아직 부글거립니다.
- 실패: 검게 삭은 쇳덩이입니다.

**씹힌 돈주머니** `sw_xorn_sign` — 감지 DC 12 · 칸 13,45 · 동전 냄새를 맡는 돌 · `data/maps/starwreck.json:220`

- 성공: 주머니는 땅에 뱉어 놓고 동전만 골라 먹었습니다. 구리는 싫어하는지 다섯 닢이 그대로입니다.
- 실패: 해진 돈주머니입니다.

**밀려난 고랑** `sw_earth_sign` — 생존 DC 10 · 칸 51,44 · 돌이 돌아앉는 자리 · `data/maps/starwreck.json:221`

- 성공: 무언가 큰 것이 제자리에서 돌며 흙을 밀어냈습니다. 고랑은 떨어진 배 쪽으로 가다가 번번이 되돌아옵니다.
- 실패: 흙이 큰 고랑으로 패어 있습니다. 배가 떨어질 때 생긴 자국 같기도 합니다.

**떨어지는 불빛** `falling_light` — 감지 DC 8 · 칸 33,38 · 벼랑 야영지 · `data/maps/starwreck.json:223`

- 성공: 하늘에서 불빛 하나가 떨어지다가 배에 닿기 직전에 멈칫하고 사라집니다. 그러고는 다시 맨 위에서 떨어집니다. 같은 자리에서 같은 모양으로 쪼개지고, 소리는 늘 한 박자 늦습니다. — 켜지는 태그 [`sw_fall_seen`](../10_World_State_and_Flags/flags_stuv.md#sw_fall_seen)
- 실패: 하늘에서 불빛이 떨어졌습니다. 고개를 숙였다 드니 또 떨어집니다. 당신은 세어 보려다가 몇 번째인지 놓치고 맙니다.

**돌무더기 여덟** `eleven_stones` — 종교 DC 10 · 칸 120,10 · 분화구 아래 · `data/maps/starwreck.json:244`

- 성공: 돌무더기 여덟에 별계 글자로 이름이 하나씩 적혀 있고, 아홉째 자리는 파다 말았습니다. 나무 표지에도 글이 있습니다. 「피오는 못 찾음. 아인은 아직 배에 있음. 부르면 대답하지 않음.」 마지막 줄은 다른 사람의 글씨입니다. 「북쪽 불빛으로 간다. 이렌 콜.」 — 켜지는 태그 [`sw_survivors`](../10_World_State_and_Flags/flags_stuv.md#sw_survivors)
- 실패: 돌무더기마다 별 모양 글자가 새겨져 있는데, 당신은 읽을 수가 없습니다. 맨 아래 한 줄만 공용어입니다. 「북쪽 불빛으로 간다. 이렌 콜.」

**그을린 골** `crash_scar` — 자연 DC 12 · 칸 24,28 · 갈라진 선체 · `data/maps/starwreck.json:260`

- 성공: 배가 땅을 긁은 자국은 동쪽에서 왔고, 마지막에 갑자기 휩니다. 누가 그 순간에 키를 꺾었습니다. 그러지 않았으면 이 배는 고요골에 떨어졌을 겁니다. — 켜지는 태그 [`sw_ain_turned`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_turned)
- 실패: 배가 땅을 길게 긁었는데, 곧게 오다가 끝에서 휩니다. 바위에 튕겼나 싶어 둘러봐도 바위가 없습니다.

**별심장** `heart_look` — 비전학 DC 14 · 칸 41,20 · 별심장 방 · `data/maps/starwreck.json:359`

- 성공: 이것은 [gold]살아 있는 별의 씨앗[/gold]입니다. 배를 밀던 힘이 스무 해째 갇혀 마지막 한 시간을 되감고 있습니다. 멈추려면 그날 하지 못한 일을 차례대로 해 주거나, 식을 고쳐 고리를 끊거나, 깨뜨려야 합니다. 다만 깨뜨리면 신호를 보낼 힘도 사라집니다. — 켜지는 태그 [`sw_heart_seen`](../10_World_State_and_Flags/flags_stuv.md#sw_heart_seen)
- 실패: 푸른 구슬이 심장처럼 뛰고, 그 박자마다 배가 조금씩 흔들립니다. 깨뜨릴 수는 있을 것 같습니다. 무엇이 함께 깨질지를 모르겠습니다.

**항해 일지** `ship_log` — 조사 DC 10 · 칸 165,4 · 기운 선실 · `data/maps/starwreck.json:359`

- 성공: 항해 일지의 마지막 쪽입니다. 「[letter]하늘이 비틀렸다. 별판이 거짓말을 한다. 아인이 맞추겠다고 했으나 기다리지 못했다. 종도 없이 돛을 접었고, 갑판에서 셋이 날아갔다. 순서가 틀렸다. [shake]모두 내 탓이다.[/shake] 선장 오르마.[/letter]」 같은 글을 스무 번쯤 겹쳐 적어 놓았습니다. — 켜지는 태그 [`sw_log_read`](../10_World_State_and_Flags/flags_stuv.md#sw_log_read)
- 실패: 항해 일지의 마지막 쪽인데, 같은 글을 자꾸 덧써서 새카맣습니다. '순서가 틀렸다'와 '선장 오르마'만 겨우 읽힙니다.

**복도의 당직 수칙** `crew_rules` — 조사 DC 8 · 칸 156,7 · 기운 선실 · `data/maps/starwreck.json:359`

- 성공: 복도에 당직 수칙이 붙어 있습니다. 「하늘이 비틀리면: 하나, 별판부터. 어디로 떨어지는지 모르면 나머지는 소용없다. 둘, 종. 사람이 먼저 붙잡게. 셋, 돛. 넷, 심장은 맨 마지막에 덮는다.」 그 밑에 누가 한 줄 적어 놓았습니다. 「외웠음. 진짜 외웠음. 피오.」 — 켜지는 태그 [`sw_order_known`](../10_World_State_and_Flags/flags_stuv.md#sw_order_known)
- 실패: 하늘이 비틀릴 때의 수칙입니다. 「하나, 별판부터. 둘, 종.」 셋째 줄은 손때에 묻혔고, 끝줄에서는 '심장'이라는 말만 보입니다. 밑에는 피오라는 사람의 낙서가 있습니다.

**별판의 셈** `star_math` — 비전학 DC 17 · 칸 152,7 · 기운 선실 · `data/maps/starwreck.json:359`

- 성공: 바늘은 한 시간을 갔다가 되돌아옵니다. [gold]해가 움직인다고 가정한 줄[/gold]이 틀렸는데, 스무 해 전 이 하늘에서 그 가정이 깨진 겁니다. 옆의 빈 석판에 그 한 줄만 고쳐 새기면 고리가 풀립니다. — 켜지는 태그 [`sw_loop_math`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_math)
- 실패: 바늘이 되돌아올 때마다 당신은 식을 처음부터 다시 짚습니다. 이 하늘에 맞지 않는 줄이 분명 있는데, 어느 줄인지 찾지 못하겠습니다.

**난간의 세 자리** `lost_three` — 감지 DC 11 · 칸 158,29 · 기운 갑판 · `data/maps/starwreck.json:359`

- 성공: 난간이 세 군데 바깥으로 휘었고, 휜 자리마다 손자국이 있습니다. 한 시간마다 손자국이 생겼다가 [fade]하나씩 놓칩니다.[/fade] 종이 먼저 울렸다면 셋 다 난간을 붙잡고 버텼을 겁니다.
- 실패: 난간이 군데군데 휘어 있습니다. 휜 데를 잡아 보니 방금까지 누가 쥐던 것처럼 미지근합니다. 그런데 갑판에는 다른 사람이 없습니다.

**뱃머리 조각** `figurehead` — 역사 DC 11 · 칸 9,26 · 부러진 뱃머리 · `data/maps/starwreck.json:359`

- 성공: 뱃머리에는 눈을 가린 사람이 두 팔을 벌리고 있고, 밑판에 배의 이름과 뜻이 적혀 있습니다. 「<대답하는 이>. 하늘이 부르면 간다.」 스무 해 전에 이 하늘이 불렀고, 이 배 한 척이 대답한 겁니다.
- 실패: 눈을 가린 사람이 두 팔을 벌리고 있습니다. 누구를 맞이하는 것 같기도 하고, 떨어지는 것 같기도 합니다. 밑판은 그을음에 덮여 읽을 수 없습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `sw_roper_crate` | 상자·담긴 물건 | 따라 움직이는 돌기둥 | 33,21 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×142, [연기 화약 폭탄](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_bomb) ×1, [주문 두루마리: 차원문](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_dimension_door) ×1<br>내구 8 · AC 15 | `181` |
| `sw_pudding_crate` | 상자·담긴 물건 | 검게 녹은 갑판 | 53,18 | 안에 든 것: [산 약병](../07_Item_and_Equipment_Database/item_gear.md#acid_vial) ×3, [산 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_acid_resistance) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×150<br>내구 8 · AC 15 | `182` |
| `sw_xorn_crate` | 상자·담긴 물건 | 동전 냄새를 맡는 돌 | 21,45 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [전쟁 곡괭이](../07_Item_and_Equipment_Database/basic_weapons_armor.md#war_pick) ×1<br>내구 8 · AC 15 | `183` |
| `sw_earth_crate` | 상자·담긴 물건 | 돌이 돌아앉는 자리 | 56,45 | 안에 든 것: [꿰뚫는 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_piercing) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [전쟁 곡괭이](../07_Item_and_Equipment_Database/basic_weapons_armor.md#war_pick) ×1<br>내구 8 · AC 15 | `184` |
| `star_rivet_4` | 상자·담긴 물건 | 별심장 방 | 28,24 | 안에 든 것: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×1<br>내구 12 · AC 13 | `185` |
| `star_rivet_3` | 상자·담긴 물건 | 구역 밖 | 50,27 | 안에 든 것: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×1<br>내구 12 · AC 13 | `186` |
| `star_rivet_2` | 상자·담긴 물건 | 갈라진 선체 | 36,29 | 안에 든 것: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×1<br>내구 12 · AC 13 | `187` |
| `star_rivet_1` | 상자·담긴 물건 | 파편밭 | 8,19 | 안에 든 것: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×1<br>내구 12 · AC 13 | `188` |
| `star_rivet_0` | 상자·담긴 물건 | 파편밭 | 13,11 | 안에 든 것: [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) ×1<br>내구 12 · AC 13 | `189` |
| `camp_crate` | 상자·담긴 물건 | 벼랑 야영지 | 40,42 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×2<br>내구 8 · AC 15 | `190` |
| `field_crate` | 상자·담긴 물건 | 파편밭 | 9,17 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×45, [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) ×1<br>내구 8 · AC 15 | `191` |
| `bridge_pack` | 상자·담긴 물건(잠김) | (이름 없는 구역 `debris_bridge`) | 17,23 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [별빛 갈고리칼](../07_Item_and_Equipment_Database/magic_weapons.md#star_cutter) ×1<br>정해진 전리품: [전투 집중의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_battle_focus)<br>내구 12 · AC 15 | `193` |
| `camp_cache` | 상자·담긴 물건(잠김) | 분화구 아래 | 125,10 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [이렌 콜의 쪽지](../07_Item_and_Equipment_Database/item_misc.md#kols_letter) ×1, [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) ×2<br>내구 12 · AC 15 | `206` |
| `starheart` | 상자·담긴 물건 | 별심장 방 | 43,20 | 안에 든 것: [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) ×1<br>부수면 → 깃발 `sw_heart_broken` 켬 · note {"en": "The starheart shatters. The whole ship lets out a long breath", "ko": "별심장이 깨졌습니다. 배 전체가 긴 숨을 내쉽니다"}<br>부수면 → 깃발 `sw_loop_broken` 켬<br>내구 70 · AC 17 | `359` |
| `ward_pylon_a` | 장치 | 별심장 방 | 36,18 | 판정 비전학 DC 14<br>작동 → action warden_slam · dim heart_warden · note {"en": "The light drains from the Warden's fists", "ko": "파수의 주먹에서 빛이 빠져나갑니다"}<br>작동 → action star_ray · dim heart_warden<br>내구 30 · AC 19 | `359` |
| `ward_pylon_b` | 장치 | 별심장 방 | 36,23 | 판정 비전학 DC 14<br>작동 → action warden_slam · dim heart_warden · note {"en": "The light drains from the Warden's fists", "ko": "파수의 주먹에서 빛이 빠져나갑니다"}<br>작동 → action star_ray · dim heart_warden<br>내구 30 · AC 19 | `359` |
| `hold_locker` | 상자·담긴 물건(잠김) | 검게 녹은 갑판 | 47,18 | 잠김 DC 20<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×160, [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) ×3<br>내구 12 · AC 15 | `359` |
| `hour_table` | 장치 | 기운 선실 | 150,7 | 쓸 수 있는 조건: 꺼짐(`sw_loop_broken`)<br>작동 → 깃발 `sw_loop_broken` 켬(순서 1.0/4.0)<br>내구 30 · AC 19 | `359` |
| `hour_heart` | 장치 | 기운 선실 | 170,7 | 쓸 수 있는 조건: 꺼짐(`sw_loop_broken`)<br>작동 → 깃발 `sw_loop_broken` 켬(순서 4.0/4.0) · note {"en": "For the first time the ship falls all the way. Then there is quiet, and after twenty years the next moment comes", "ko": "배가 처음으로 끝까지 떨어지고, 고요해집니다. 스무 해 만에 다음 순간이 옵니다"}<br>내구 30 · AC 19 | `359` |
| `loop_cut` | 장치 | 기운 선실 | 149,5 | 쓸 수 있는 조건: `sw_loop_math` 그리고 꺼짐(`sw_loop_broken`)<br>작동 → 깃발 `sw_loop_broken` 켬 · note {"en": "The loop comes undone. After twenty years the needle on the star table moves forward", "ko": "고리가 풀립니다. 별판의 바늘이 스무 해 만에 앞으로 갑니다"}<br>내구 30 · AC 19 | `359` |
| `captain_chest` | 상자·담긴 물건(잠김) | 기운 선실 | 163,4 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×95, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1, [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) ×2<br>내구 12 · AC 15 | `359` |
| `hour_bell` | 장치 | 기운 갑판 | 154,30 | 쓸 수 있는 조건: 꺼짐(`sw_loop_broken`)<br>작동 → 깃발 `sw_loop_broken` 켬(순서 2.0/4.0)<br>내구 30 · AC 19 | `359` |
| `hour_sail` | 장치 | 기운 갑판 | 160,36 | 쓸 수 있는 조건: 꺼짐(`sw_loop_broken`)<br>작동 → 깃발 `sw_loop_broken` 켬(순서 3.0/4.0)<br>내구 30 · AC 19 | `359` |
| `prow_chest` | 상자·담긴 물건(잠김) | 부러진 뱃머리 | 14,23 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×70, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2, [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) ×2<br>내구 12 · AC 15 | `359` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 밧줄로 골짜기에 내려가기 | 벼랑 위로 오르기 | 밧줄 | 벼랑 야영지 40,36 | 갈라진 선체 40,31 | 항상 |
| 부러진 갑판으로 건너가기 | 떠 있는 파편으로 건너가기 | 밧줄 | (이름 없는 구역 `debris_bridge`) 19,21 | 기운 갑판 146,33 | 항상 |
| 갈라진 바위틈으로 | 파편밭으로 | 굴 입구 | 파편밭 12,12 | 분화구 아래 114,14 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 따라 움직이는 돌기둥 24,16 | 기운 선실 147,3 | 항상 |
| 갑판으로 오르기 | 선실로 내려가기 | 사다리 | 기운 선실 152,11 | 기운 갑판 152,37 | 항상 |

## 숨은 것과 함정

- 함정 `wreck_coil` 칸 18,21 — 발견 DC 15, 해체 DC 16, 내성 건강 DC 15, 4d8 lightning
- 판정으로만 드러나는 단서: 떨어지는 불빛(감지 DC 8) → `sw_fall_seen`
- 판정으로만 드러나는 단서: 돌무더기 여덟(종교 DC 10) → `sw_survivors`
- 판정으로만 드러나는 단서: 그을린 골(자연 DC 12) → `sw_ain_turned`
- 판정으로만 드러나는 단서: 별심장(비전학 DC 14) → `sw_heart_seen`
- 판정으로만 드러나는 단서: 항해 일지(조사 DC 10) → `sw_log_read`
- 판정으로만 드러나는 단서: 복도의 당직 수칙(조사 DC 8) → `sw_order_known`
- 판정으로만 드러나는 단서: 별판의 셈(비전학 DC 17) → `sw_loop_math`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) | 지도 표시 | 항해사 아인 {"cell": [169.0, 33.0]} | `data/maps/starwreck.json:354` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `sw_line_lit` | 배경 `star_line`(shaft) — 이 나타남 |
| 꺼짐(`sw_heart_broken`) 그리고 꺼짐(`sw_signal_off`) | 배경 `heart_beam`(shaft) 건물 `starship` — 이 나타남 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`dead_ain`](../10_World_State_and_Flags/flags_def.md#dead_ain) | 사라짐: 항해사 아인 ×2 |
| [`dead_madi`](../10_World_State_and_Flags/flags_def.md#dead_madi) | 사라짐: 유리 줍는 마디 |
| [`dead_yug`](../10_World_State_and_Flags/flags_def.md#dead_yug) | 사라짐: 시계지기 유그 |
| [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) | 사라짐: 항해사 아인; 나타남: 항해사 아인 |
| [`sw_loop_broken`](../10_World_State_and_Flags/flags_stuv.md#sw_loop_broken) | 나타남: 항해사 아인; 사라짐: 선장 오르마; 사라짐: 되풀이하는 선원 ×2; 사라짐: 되풀이하는 포수 ×2; 사라짐: 장면 인물 ain_frozen; 사라짐: 장면 인물 pio |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [sq_osk](../04_Dialogue_Database/sq_osk.md) | 의 별 줍는 노인에게 말 걸기(칸 28,40) |
| 대화 | [sw_ain](../04_Dialogue_Database/sw_ain.md) | 의 항해사 아인에게 말 걸기(칸 169,33) — `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) |
| 대화 | [sw_ain_camp](../04_Dialogue_Database/sw_ain_camp.md) | 의 항해사 아인에게 말 걸기(칸 37,41) — `sw_ain_ashore` 그리고 꺼짐(`dead_ain`) |
| 대화 | [sw_captain](../04_Dialogue_Database/sw_captain.md) | 의 선장 오르마에게 말 걸기(칸 158,33) — 꺼짐(`sw_loop_broken`); 구역 진입:  구역 「기운 갑판」(`ship_deck`) · 필요한 인물 `echo_0` — 꺼짐(`sw_loop_broken`) 그리고 꺼짐(`sw_aboard`) |
| 대화 | [sw_madi](../04_Dialogue_Database/sw_madi.md) | 의 유리 줍는 마디에게 말 걸기(칸 29,38) — 꺼짐(`dead_madi`) |
| 대화 | [sw_warden](../04_Dialogue_Database/sw_warden.md) | 의 별심장 파수에게 말 걸기(칸 41,18); 구역 진입:  구역 「별심장 방」(`heart_hold`) · 필요한 인물 `heart_warden` — 꺼짐(`sw_warden_stood`) 그리고 꺼짐(`sw_warden_down`) |
| 대화 | [sw_yug](../04_Dialogue_Database/sw_yug.md) | 의 시계지기 유그에게 말 걸기(칸 35,39) — 꺼짐(`dead_yug`) |
| 컷신 | [starwreck_arrive](../06_Event_Database/cutscenes.md#starwreck_arrive) | {"arrive": true} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [스무 해째 추락](../05_Quest_Database/sq_long_fall.md) | 퀘스트 단계 aboard, 퀘스트 단계 landed (완료), 퀘스트 단계 log, 퀘스트 단계 math, 퀘스트 단계 order, 퀘스트 단계 shattered (완료), 퀘스트 단계 yug, 퀘스트 시작 |
| [마지막 항해사](../05_Quest_Database/sq_navigator.md) | 퀘스트 단계 ashore (완료), 퀘스트 단계 dead_ain (실패), 퀘스트 단계 iren, 퀘스트 단계 isern (완료), 퀘스트 단계 line (완료), 퀘스트 단계 survivors, 퀘스트 단계 word, 퀘스트 시작 |
| [별 줍는 사람](../05_Quest_Database/sq_star_picker.md) | 퀘스트 단계 ask, 퀘스트 단계 done (완료), 퀘스트 단계 lost (실패), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [고구마](../07_Item_and_Equipment_Database/item_food.md#sweet_potato) | 품·시체 — 항해사 아인 `ain` — 조건: `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 항해사 아인 2명(총 ×2)<br>품·시체 — 유리 줍는 마디 `madi` — 조건: 꺼짐(`dead_madi`)<br>품·시체 — 별 줍는 노인 `osk`<br>품·시체 — 시계지기 유그 `yug` — 조건: 꺼짐(`dead_yug`) |
| [구름 거인 힘의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_cloud_giant_strength) | 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth)<br>대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof)<br>대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `sw_roper_crate` ×142<br>물체·상자 `sw_pudding_crate` ×150<br>물체·상자 `sw_xorn_crate` ×40<br>물체·상자 `sw_earth_crate` ×90<br>물체·상자 `camp_crate` ×18<br>물체·상자 `field_crate` ×45<br>물체·상자 `bridge_pack`(잠김 DC 15) ×60<br>물체·상자 `camp_cache`(잠김 DC 15) ×80<br>물체·상자 `hold_locker`(잠김 DC 20) ×160<br>물체·상자 `captain_chest`(잠김 DC 15) ×95<br>물체·상자 `prow_chest`(잠김 DC 15) ×70<br>품·시체 — 항해사 아인 2명(총 ×9)<br>품·시체 — 유리 줍는 마디 `madi` ×27 — 조건: 꺼짐(`dead_madi`)<br>품·시체 — 별 줍는 노인 `osk` ×3<br>품·시체 — 시계지기 유그 `yug` ×13 — 조건: 꺼짐(`dead_yug`) |
| [기름병](../07_Item_and_Equipment_Database/item_gear.md#oil_flask) | 품·시체 — 유리 줍는 마디 `madi` — 조건: 꺼짐(`dead_madi`) |
| [꿰뚫는 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_piercing) | 물체·상자 `sw_earth_crate` ×3 |
| [두근거리는 돌](../07_Item_and_Equipment_Database/item_material.md#earth_core) | 시체 — 흙 정령 `sw_earth_0` |
| [별가루](../07_Item_and_Equipment_Database/item_gear.md#star_powder) | 물체·상자 `field_crate`<br>물체·상자 `camp_cache`(잠김 DC 15) ×2<br>물체·상자 `hold_locker`(잠김 DC 20) ×3<br>물체·상자 `captain_chest`(잠김 DC 15) ×2<br>물체·상자 `prow_chest`(잠김 DC 15) ×2 |
| [별빛 갈고리칼](../07_Item_and_Equipment_Database/magic_weapons.md#star_cutter) | 물체·상자 `bridge_pack`(잠김 DC 15) |
| [별빛 나침반](../07_Item_and_Equipment_Database/magic_accessories.md#star_compass) | 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1<br>대화 [sw_ain/ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) 선택지 1<br>대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 |
| [별빛 섄디](../07_Item_and_Equipment_Database/item_food.md#starburst_shandy) | 품·시체 — 항해사 아인 `ain` — 조건: `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`) |
| [별쇠 못](../07_Item_and_Equipment_Database/item_material.md#star_rivet) | 물체·상자 `star_rivet_4`<br>물체·상자 `star_rivet_3`<br>물체·상자 `star_rivet_2`<br>물체·상자 `star_rivet_1`<br>물체·상자 `star_rivet_0` |
| [별쇠 부스러기](../07_Item_and_Equipment_Database/item_material.md#star_iron_crumb) | 시체 — 되풀이하는 포수 `echo_4` — 조건: 꺼짐(`sw_loop_broken`)<br>시체 — 별심장 파수 `heart_warden`<br>시체 — 별벌레 `mite_1`<br>증원 시체 — 별벌레(조우 `sw_heart`) ×2 |
| [별쇠 장검](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_blade) | 이름 있는 전리품 — 별심장 파수 `heart_warden`<br>대화 [sw_warden/stand](../04_Dialogue_Database/sw_warden.md#node-stand) 선택지 1 |
| [별쇠 활](../07_Item_and_Equipment_Database/magic_weapons.md#star_iron_bow) | 이름 있는 전리품 — 별심장 파수 `heart_warden` |
| [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) | 물체·상자 `starheart`<br>대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1 |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `camp_crate` ×2<br>대화 [sw_yug/bread](../04_Dialogue_Database/sw_yug.md#node-bread) 선택지 1 ×2 |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 선장 오르마 `echo_0` ×2 — 조건: 꺼짐(`sw_loop_broken`)<br>시체 — 되풀이하는 선원 2명(총 ×2)<br>시체 — 되풀이하는 포수 `echo_4` ×2 — 조건: 꺼짐(`sw_loop_broken`) |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 항해사 아인 `ain` — 조건: `sw_loop_broken` 그리고 꺼짐(`sw_ain_ashore`) 그리고 꺼짐(`dead_ain`)<br>품·시체 — 시계지기 유그 `yug` — 조건: 꺼짐(`dead_yug`) |
| [산 약병](../07_Item_and_Equipment_Database/item_gear.md#acid_vial) | 물체·상자 `sw_pudding_crate` ×3 |
| [산 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_acid_resistance) | 물체·상자 `sw_pudding_crate` ×2 |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `prow_chest`(잠김 DC 15) ×2 |
| [새벽별 장궁](../07_Item_and_Equipment_Database/magic_weapons.md#dawnstar_longbow) | 이름 있는 전리품 — 별심장 파수 `heart_warden` |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 선장 오르마 `echo_0` — 조건: 꺼짐(`sw_loop_broken`) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 되풀이하는 포수 `echo_3` — 조건: 꺼짐(`sw_loop_broken`)<br>증원 시체 — 되풀이하는 선원(조우 `sw_deck`)<br>증원 시체 — 되풀이하는 포수(조우 `sw_deck`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 증원 시체 — 되풀이하는 선원(조우 `sw_deck`) |
| [어디 것인지 모를 열쇠](../07_Item_and_Equipment_Database/item_misc.md#rusted_trap_key) | 시체 — 되풀이하는 포수 `echo_3` — 조건: 꺼짐(`sw_loop_broken`) |
| [연기 화약 폭탄](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_bomb) | 물체·상자 `sw_roper_crate` |
| [연기 화약 화살](../07_Item_and_Equipment_Database/item_gear.md#smokepowder_arrow) | 대화 [sq_osk/truth](../04_Dialogue_Database/sq_osk.md#node-truth) ×3<br>대화 [sq_osk/proof](../04_Dialogue_Database/sq_osk.md#node-proof) ×3<br>대화 [sq_osk/lie](../04_Dialogue_Database/sq_osk.md#node-lie) ×3 |
| [이렌 콜의 쪽지](../07_Item_and_Equipment_Database/item_misc.md#kols_letter) | 물체·상자 `camp_cache`(잠김 DC 15) |
| [인형의 쇳조각](../07_Item_and_Equipment_Database/item_material.md#construct_plate) | 시체 — 별심장 파수 `heart_warden`<br>시체 — 별쇠 파수병 `sentry_a` |
| [잿빛 계약 레이피어](../07_Item_and_Equipment_Database/magic_weapons.md#cinderpact_rapier) | 이름 있는 전리품 — 되풀이하는 포수 `echo_4` — 조건: 꺼짐(`sw_loop_broken`) |
| [전쟁 곡괭이](../07_Item_and_Equipment_Database/basic_weapons_armor.md#war_pick) | 물체·상자 `sw_xorn_crate`<br>물체·상자 `sw_earth_crate` |
| [전투 집중의 투구](../07_Item_and_Equipment_Database/magic_accessories.md#helm_of_battle_focus) | 정해진 상자 `bridge_pack` |
| [주문 두루마리: 차원문](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_dimension_door) | 물체·상자 `sw_roper_crate` |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `sw_xorn_crate`<br>물체·상자 `captain_chest`(잠김 DC 15) |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 품·시체 — 시계지기 유그 `yug` — 조건: 꺼짐(`dead_yug`) |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 별쇠 파수병 2명(총 ×2) |
| [항해사의 외투](../07_Item_and_Equipment_Database/magic_accessories.md#navigators_coat) | 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1<br>대화 [sw_ain_camp/note](../04_Dialogue_Database/sw_ain_camp.md#node-note) 선택지 1 |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 별 줍는 노인 `osk`<br>증원 시체 — 되풀이하는 포수(조우 `sw_deck`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_starwreck_16 | 조건 없음(항상) | 시계지기 유그: 시계가 맞았어.<br>유리 줍는 마디: 언제?<br>시계지기 유그: 방금. 이제 또 틀려. |
