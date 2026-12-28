# 올루네 사원 (olune_sanctum)

| 항목 | 내용 |
|---|---|
| 영어 이름 | The Temple of Olune |
| 상태 | **구현 완료** |
| 위치 | 2막 |
| 크기 | 176×80칸(층·굴 자리 포함, 바깥 80×80) |
| 권장 레벨 | 8(진행표 레벨 8, 경험치 배율 2.0) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/olune_sanctum.json` |
| 기획 메모(원본 note_ko) | 황혼낙하 2막 7절(80×80) — 호박 평원 북동 길 끝. 남쪽 들머리 → 장례 정원(빈 무덤, 높이 2) → 회랑 안뜰(일어선 사제 = 호박 망령 6 — 브루나와 장례 노래 cloister_song이면 전투 없음, 떨어진 종 셋을 세우면 하나씩 눕는다) → 지성소(높이 5 — 올루네 olune_last). 동쪽 종탑 4층(2층은 회랑 위 복도에서 다리로, 꼭대기 종 지기 — 선택), 서쪽 무너진 담, 정원 묘당 → 납골당 → 지성소 뒷길. 생성 스크립트 없이 JSON이 원본. |

## 배치도

![올루네 사원 배치도](images/olune_sanctum.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [39, 78] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `temple_entry` | 조건 없음(항상) | `data/maps/olune_sanctum.json:140` |
| 우는 석상 뒤 계단으로 내려가기 [133, 3] | [해 없는 시험](../02_World_and_Maps/sunless_trial.md) | `crypt_entry` | 조건 없음(항상) | `data/maps/olune_sanctum.json:143` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 올루네 사원으로 | 조건 없음(항상) |
| [해 없는 시험](../02_World_and_Maps/sunless_trial.md) | 납골당으로 올라가기 | 조건 없음(항상) |

## 안의 장소

### 머리 수를 세지 마라

`os_hydra` · 구역 · `data/maps/olune_sanctum.json:41`

- 적: 히드라 ×1
- 살펴볼 것: 잘린 머리 하나(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`os_hydra_crate`)
- 사건: 조우 `os_hydra`

### 아이를 세는 집

`os_oni` · 구역 · `data/maps/olune_sanctum.json:42`

- 적: 광전사 ×2; 오니 ×1
- 살펴볼 것: 작은 신발 한 줄(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`os_oni_chest`)
- 사건: 조우 `os_oni`

### 나무가 비켜서지 않는 숲

`os_grove` · 구역 · `data/maps/olune_sanctum.json:43`

- 적: 깨어난 나무 ×2; 나무지기 ×1
- 살펴볼 것: 도낏자루만 남은 그루터기(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`os_grove_crate`)
- 사건: 조우 `os_grove`

### 담 밖의 풀밭

`os_chimera` · 구역 · `data/maps/olune_sanctum.json:44`

- 적: 키메라 ×1
- 살펴볼 것: 세 갈래로 물린 자국(생존 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`os_chimera_chest`)
- 사건: 조우 `os_chimera`

### 장례 정원

`garden` · 구역 · 이동 지점 사원 들머리, 회랑 남문 · `data/maps/olune_sanctum.json:45`

- 살펴볼 것: 빈 무덤들(감지 DC 10), 잠긴 무덤(감지 DC 10)
- 드나드는 길: 묘당 계단으로 납골당에 내려가기; 물 빠진 계단으로 내려가기

### (이름 없는 구역 cloister_gate)

`cloister_gate` · 구역 · `data/maps/olune_sanctum.json:46`

- 사건: 대화 [cloister_song](../04_Dialogue_Database/cloister_song.md)

### (이름 없는 구역 cloister)

`cloister` · 구역 · `data/maps/olune_sanctum.json:47`

- 사람: [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0) 6명 (꺼짐(`os_priests_rest`))
- 살펴볼 것: 떨어진 종(종교 DC 10)
- 물체·장치: 장치 3개(`court_bell_w`, `court_bell_n`, `court_bell_e`)
- 함정: `cloister_chime`
- 사건: 조우 `os_cloister`

### 지성소

`sanctum` · 건물 1층 · `data/maps/olune_sanctum.json:11`

도면 메모: 지성소 — 제단에 누운 올루네(figures, olune_last), 서쪽 제의실, 동쪽 계단방 → 지하 납골당(정원 묘당 뒷길과 이어짐)

- 살펴볼 것: 저녁 기도 기록(종교 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`vestry_stores`)
- 드나드는 길: 위층으로 올라가기
- 사건: 컷신 `olune_goddess`([올루네 사원](../02_World_and_Maps/olune_sanctum.md))

### (이름 없는 구역 sanctum_heart)

`sanctum_heart` · 구역 · `data/maps/olune_sanctum.json:11`

- 사건: 대화 [olune_last](../04_Dialogue_Database/olune_last.md)

### (이름 없는 구역 trial_stair)

`trial_stair` · 구역 · `data/maps/olune_sanctum.json:11`

- 사건: 대화 [trial_stair](../04_Dialogue_Database/trial_stair.md)

### 납골당

`crypt` · 구역 · `data/maps/olune_sanctum.json:11`

- 살펴볼 것: 빈 석관(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`crypt_chest`)
- 드나드는 길: 묘당 계단으로 납골당에 내려가기; 위층으로 올라가기

### (이름 없는 구역 tower_foot)

`tower_foot` · 구역 · `data/maps/olune_sanctum.json:11`

- 살펴볼 것: 닦는 아이들의 벽(감지 DC 8)
- 드나드는 길: 바닥 뚜껑을 열고 내려가기 🔒; 위층으로 올라가기

### (이름 없는 구역 rope_room)

`rope_room` · 구역 · `data/maps/olune_sanctum.json:11`

- 드나드는 길: 다리에서 종탑으로; 위층으로 올라가기; 위층으로 올라가기

### (이름 없는 구역 ringer_room)

`ringer_room` · 구역 · `data/maps/olune_sanctum.json:11`

- 살펴볼 것: 종지기의 수첩(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ringer_stores`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 종탑

`bell_tower` · 건물 1층 · `data/maps/olune_sanctum.json:11`

도면 메모: 종탑 — 1층 줄 방, 2층 종줄 방(남쪽 벽 문 = 회랑 위 복도로 이어진 다리), 3층 종지기의 방, 4층 종루(선택 전투 종 지기 + 사제 3)

- 사람: [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumbelfry_priest_0) 3명
- 적: 종 지기 ×1
- 살펴볼 것: 닦는 아이들의 벽(감지 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`ringer_chest`)
- 드나드는 길: 바닥 뚜껑을 열고 내려가기 🔒; 위층으로 올라가기; 위층으로 올라가기
- 사건: 조우 `os_bell_tower`

### 잠긴 예배실

`drowned_chapel` · 구역 · `data/maps/olune_sanctum.json:11`

- 살펴볼 것: 젖은 이름표들(종교 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`chapel_chest`)
- 드나드는 길: 물 빠진 계단으로 내려가기; 바닥 뚜껑을 열고 내려가기 🔒

### 납골당

`sanctum_cellar` · 층·지하·굴 · 어두움 · `data/maps/olune_sanctum.json:1`

- 살펴볼 것: 빈 석관(통찰 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`crypt_chest`)
- 드나드는 길: 묘당 계단으로 납골당에 내려가기; 위층으로 올라가기

### 종줄 방

`bell_tower_f2` · 층·지하·굴 · `data/maps/olune_sanctum.json:1`

- 드나드는 길: 다리에서 종탑으로; 위층으로 올라가기; 위층으로 올라가기

### 종지기의 방

`bell_tower_f3` · 층·지하·굴 · `data/maps/olune_sanctum.json:1`

- 살펴볼 것: 종지기의 수첩(조사 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`ringer_stores`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기

### 종루

`bell_tower_f4` · 층·지하·굴 · `data/maps/olune_sanctum.json:1`

- 사람: [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumbelfry_priest_0) 3명
- 적: 종 지기 ×1
- 물체·장치: 상자·담긴 물건 1개(`ringer_chest`)
- 드나드는 길: 위층으로 올라가기

### 잠긴 예배실

`drowned_chapel_cellar` · 층·지하·굴 · 어두움 · `data/maps/olune_sanctum.json:1`

- 살펴볼 것: 젖은 이름표들(종교 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`chapel_chest`)
- 드나드는 길: 물 빠진 계단으로 내려가기; 바닥 뚜껑을 열고 내려가기 🔒

### 그 밖의 자리

`_outside` · 나머지

- 사람: [원장 세레이](../03_NPC_Database/serei.md) (`serei_met_bruna` 그리고 꺼짐(`dead_serei`))
- 드나드는 길: 다리에서 종탑으로

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [원장 세레이](../03_NPC_Database/serei.md) | 구역 밖 | 43,28 | house | `serei_met_bruna` 그리고 꺼짐(`dead_serei`) | [serei_olune](../04_Dialogue_Database/serei_olune.md) | `69` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `rest_0` | — | (이름 없는 구역 `cloister`) | 35,38 | `os_priests_rest` |
| `rest_1` | — | (이름 없는 구역 `cloister`) | 38,39 | `os_priests_rest` |
| `rest_2` | — | (이름 없는 구역 `cloister`) | 43,39 | `os_priests_rest` |
| `rest_3` | — | (이름 없는 구역 `cloister`) | 34,41 | `os_priests_rest` |
| `rest_4` | — | (이름 없는 구역 `cloister`) | 38,42 | `os_priests_rest` |
| `rest_5` | — | (이름 없는 구역 `cloister`) | 43,42 | `os_priests_rest` |
| `olune` | — | (이름 없는 구역 `sanctum_heart`) | 40,12 | 꺼짐(`bruna_goddess_released`) 그리고 꺼짐(`bruna_mantle_taken`) 그리고 꺼짐(`bruna_voice_embraced`) 그리고 꺼짐(`olune_released`) 그리고 꺼짐(`olune_given_to_king`) |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 머리 수를 세지 마라 | 히드라 (`hydra`) | 1 | 항상 | — | `50` |
| 아이를 세는 집 | 광전사 (`berserker`) | 2 | 항상 | — | `51` |
| 아이를 세는 집 | 오니 (`oni`) | 1 | 항상 | — | `53` |
| 나무가 비켜서지 않는 숲 | 깨어난 나무 (`awakened_tree`) | 2 | 항상 | — | `54` |
| 나무가 비켜서지 않는 숲 | 나무지기 (`treant`) | 1 | 항상 | — | `56` |
| 담 밖의 풀밭 | 키메라 (`chimera`) | 1 | 항상 | — | `57` |
| (이름 없는 구역 `cloister`) | [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumcourt_priest_0) (`amber_wraith`) | 6 | 꺼짐(`os_priests_rest`) | — | `63` |
| 종루 | 종 지기 (`bell_keeper`) | 1 | 항상 | — | `11` |
| 종루 | [일어선 사제](../03_NPC_Database/_groups.md#olune_sanctumbelfry_priest_0) (`amber_wraith`) | 3 | 항상 | — | `11` |

### 조우 덧붙임(증원·정예·전리품)

**os_cloister** 구역 「cloister」 `data/content/encounters.json:136`

- 어려운 난이도 정예 배율 {"hp": 1.5, "dmg": 1.95, "hit": 2}
- 3라운드 증원(난이도 normal 이상): 호박 망령 ×2 — 예고 「회랑 바닥에 놓인 사제복들이 들썩입니다」 → 「회랑 끝에서 사제 둘이 더 일어섭니다」
- 4라운드 증원(난이도 hard 이상): 호박 망령 ×1 — 예고 「회랑 바닥에 놓인 사제복들이 들썩입니다」 → 「마지막 사제가 일어섭니다」

**os_bell_tower** 구역 「종루」 `data/content/encounters.json:142`

- 어려운 난이도 정예 배율 {"hp": 1.05, "dmg": 1.1, "hit": 0}
- 3라운드 증원(난이도 normal 이상, `bell_keeper`가 살아 있으면): 호박 망령 ×2 — 예고 「종지기가 종줄을 잡습니다. 종지기를 쓰러뜨리지 않으면 종이 사제들을 부릅니다」 → 「종소리를 듣고 사제들이 일어섭니다」
- 4라운드 증원(난이도 hard 이상, `bell_keeper`가 살아 있으면): 호박 망령 ×2 — 예고 「종지기가 종줄을 잡습니다. 종지기를 쓰러뜨리지 않으면 종이 사제들을 부릅니다」 → 「종이 다시 울립니다. 사제가 둘 더 옵니다」

**os_chimera** 구역 「담 밖의 풀밭」 `data/content/regions/wild_encounters.json:47`


**os_grove** 구역 「나무가 비켜서지 않는 숲」 `data/content/regions/wild_more_encounters.json:275`


**os_oni** 구역 「아이를 세는 집」 `data/content/regions/wild_more_encounters.json:281`


**os_hydra** 구역 「머리 수를 세지 마라」 `data/content/regions/wild_more_encounters.json:287`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 머리 수를 세지 마라(`os_hydra`), 아이를 세는 집(`os_oni`), 나무가 비켜서지 않는 숲(`os_grove`), 담 밖의 풀밭(`os_chimera`), (이름 없는 구역 `cloister`)(`cloister`), 종탑(`bell_tower`)

## 살펴보기

**잘린 머리 하나** `os_hydra_sign` — 감지 DC 12 · 칸 9,53 · 머리 수를 세지 마라 · `data/maps/olune_sanctum.json:206`

- 성공: 잘린 자리를 불로 지진 자국이 있습니다. 옆에 새긴 글은 짧습니다. 「하나 됐다. 넷 남았」
- 실패: 커다란 뱀 머리입니다. 죽은 지 오래됐습니다.

**작은 신발 한 줄** `os_oni_sign` — 감지 DC 12 · 칸 19,29 · 아이를 세는 집 · `data/maps/olune_sanctum.json:207`

- 성공: 짝이 모두 맞습니다. 맨 끝 한 짝은 아직 따뜻합니다. 발자국은 집 쪽이 아니라 숲 쪽으로 났습니다. 이 아이는 도망쳤습니다.
- 실패: 아이 신발들이 놓여 있습니다.

**도낏자루만 남은 그루터기** `os_grove_sign` — 감지 DC 12 · 칸 65,23 · 나무가 비켜서지 않는 숲 · `data/maps/olune_sanctum.json:208`

- 성공: 도끼는 날이 없습니다. 날은 옆 나무 줄기에 박혀 있고, 그 나무는 어제 여기 없었습니다.
- 실패: 오래된 그루터기입니다.

**세 갈래로 물린 자국** `os_chimera_sign` — 생존 DC 10 · 칸 71,52 · 담 밖의 풀밭 · `data/maps/olune_sanctum.json:209`

- 성공: 암염소 한 마리에 물린 자국이 셋입니다. 서로 먼저 먹겠다고 다툰 모양인데, 발자국은 한 마리 것입니다.
- 실패: 암염소가 물려 죽었습니다. 늑대 짓이라기에는 자국이 너무 큽니다.

**빈 무덤들** `empty_graves` — 감지 DC 10 · 칸 37,66 · 장례 정원 · `data/maps/olune_sanctum.json:211`

- 성공: 정원의 무덤이 모두 열려 있는데, 흙이 바깥쪽으로 밀려나 있습니다. 누가 판 것이 아니라 [b]안에서 걸어 나온[/b] 겁니다. 발자국은 전부 북쪽 회랑으로 갑니다.
- 실패: 무덤이 하나같이 비었습니다. 둔덕 모양이 삽으로 판 것과는 다른데, 바닥이 어지러워 그다음은 알아볼 수가 없습니다.

**떨어진 종** `fallen_bell` — 종교 DC 10 · 칸 31,46 · (이름 없는 구역 `cloister`) · `data/maps/olune_sanctum.json:226`

- 성공: 종루의 종 일곱 가운데 셋이 안뜰로 떨어졌습니다. 종에는 지평선에 반쯤 걸린 해와 '하루 닫음'이라는 글이 새겨져 있습니다. 금이 가지 않아 바로 세우면 울릴 겁니다. 저 사제들이 평생 하루를 끝내던 소리입니다.
- 실패: 종루에서 떨어진 큰 종입니다. 기울어 있을 뿐, 어디 깨진 데는 없습니다.

**잠긴 무덤** `still_water` — 감지 DC 10 · 칸 38,62 · 장례 정원 · `data/maps/olune_sanctum.json:241`

- 성공: 물은 발목이 아니라 허리까지 옵니다. 비석 끝만 줄지어 나와 있고, 그 사이로 장례 등이 떠다닙니다. 고인 물인데도 종이 울려야 할 시각마다 아주 작게 떨립니다. 종을 바로 세우면 이 물도 갈 곳을 찾을지 모릅니다.
- 실패: 물 위로 비석 끝만 나와 있고, 떠다니던 등이 거기에 부딪힙니다. 분명 고인 물인데 수면이 이따금 저 혼자 떨립니다.

**저녁 기도 기록** `vespers_book` — 종교 DC 8 · 칸 32,13 · 지성소 · `data/maps/olune_sanctum.json:11`

- 성공: 하루에 한 줄씩 적은 기록이 모두 '하루 닫음'으로 끝나는데, 마지막 줄만 쓰다가 끊겼습니다. 「해 질 녘. 종을 칠 [fade]차례는 세[/fade]」 앞쪽 여백에는 아이 글씨로 같은 말이 여러 번 적혀 있습니다. 「오늘 종 브루나가 닦음」
- 실패: 날마다 '하루 닫음'으로 끝나는 기록입니다. 그런데 마지막 줄만 끝을 맺지 못했습니다.

**빈 석관** `empty_niches` — 통찰 DC 10 · 칸 133,9 · 납골당 · `data/maps/olune_sanctum.json:11`

- 성공: 석관 뚜껑이 모두 안에서 밀려 있습니다. 먼지 위의 맨발 자국은 줄을 지어 계단으로 이어지는데, 뛰거나 헤맨 흔적이 없습니다.
- 실패: 석관이 모두 비었는데 깨진 뚜껑은 하나도 없습니다. 도둑이 들었다기에는 너무 얌전합니다.

**닦는 아이들의 벽** `polish_wall` — 감지 DC 8 · 칸 62,31 · (이름 없는 구역 `tower_foot`) · `data/maps/olune_sanctum.json:11`

- 성공: 종을 닦던 아이들이 벽에 제 이름을 수십 개나 새겨 놓았습니다. 가장 낮은 곳에 삐뚤빼뚤한 글씨로 '브루나'가 있습니다. 그보다 한 뼘 위에는 반듯하고 훨씬 오래된 글씨로 '세레이'가 있습니다.
- 실패: 벽에 작은 이름들이 빼곡한데, 낮은 데일수록 글씨가 삐뚤빼뚤합니다. 아는 이름이 있을 것도 같은데 빛이 모자랍니다.

**종지기의 수첩** `ringer_log` — 조사 DC 10 · 칸 133,64 · (이름 없는 구역 `ringer_room`) · `data/maps/olune_sanctum.json:11`

- 성공: 종지기의 수첩에는 종이 울리지 않는 날들이 적혀 있습니다. 「종이 안 울린 지 사흘. 줄을 당기면 기울기만 한다.」 「스무날. 정원 쪽이 시끄럽다.」 「[letter]헤아릴 수 없음. 나라도 쳐야겠다. 줄이 안 되면 손으로, [shake]손이 안 되면 종추로.[/shake][/letter]」 뒤에는 아무것도 없습니다. 마지막 글씨는 어찌나 힘을 주었는지 종이가 찢어졌습니다.
- 실패: 수첩에는 종이 울리지 않는다는 말만 되풀이됩니다. 뒤로 갈수록 글씨가 거칠어집니다.

**젖은 이름표들** `chapel_names` — 종교 DC 12 · 칸 166,30 · 잠긴 예배실 · `data/maps/olune_sanctum.json:11`

- 성공: 해가 멎던 날 장례를 치르려던 이들의 나무 이름표가 제단에 쌓여 있습니다. 다 물에 불어 번졌는데 한 장만 말라 있습니다. 이름 자리는 비었고, 뒤에 이렇게 적혀 있습니다. 「[gold]여신님 것.[/gold] 끝나시면 쓸 것.」
- 실패: 제단에 나무 이름표가 쌓여 있는데, 글씨가 번져 읽을 수 없습니다. 그런데 방금 손에 닿은 하나가 다른 것과 느낌이 달랐습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `os_hydra_crate` | 상자·담긴 물건 | 머리 수를 세지 마라 | 17,53 | 안에 든 것: [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) ×3, [독 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_poison_resistance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×200, [비늘 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scale_mail) ×1<br>내구 8 · AC 15 | `146` |
| `os_oni_chest` | 상자·담긴 물건(잠김) | 아이를 세는 집 | 27,29 | 잠김 DC 20<br>안에 든 것: [글레이브](../07_Item_and_Equipment_Database/basic_weapons_armor.md#glaive) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×190, [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) ×1, [주문 두루마리: 수면](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sleep) ×1<br>내구 12 · AC 15 | `147` |
| `os_grove_crate` | 상자·담긴 물건 | 나무가 비켜서지 않는 숲 | 73,20 | 안에 든 것: [나무껍질의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_barkskin) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×175, [대곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatclub) ×1<br>내구 8 · AC 15 | `148` |
| `os_chimera_chest` | 상자·담긴 물건(잠김) | 담 밖의 풀밭 | 76,53 | 잠김 DC 15<br>안에 든 것: [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) ×3, [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×120, [주문 두루마리: 공포](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fear) ×1<br>내구 12 · AC 15 | `149` |
| `court_bell_w` | 장치 | (이름 없는 구역 `cloister`) | 31,45 | 판정 운동 DC 14<br>작동 → note {"en": "lay down at the sound of the bell", "ko": "종소리에 누웠습니다"} · vanish amber_wraith<br>작동 → 깃발 `os_bell_w` 켬<br>내구 30 · AC 19 | `151` |
| `court_bell_n` | 장치 | (이름 없는 구역 `cloister`) | 38,35 | 판정 운동 DC 14<br>작동 → note {"en": "lay down at the sound of the bell", "ko": "종소리에 누웠습니다"} · vanish amber_wraith<br>작동 → 깃발 `os_bell_n` 켬<br>내구 30 · AC 19 | `169` |
| `court_bell_e` | 장치 | (이름 없는 구역 `cloister`) | 48,51 | 판정 운동 DC 14<br>작동 → note {"en": "lay down at the sound of the bell", "ko": "종소리에 누웠습니다"} · vanish amber_wraith<br>작동 → 깃발 `os_bell_e` 켬<br>내구 30 · AC 19 | `187` |
| `vestry_stores` | 상자·담긴 물건 | 지성소 | 48,15 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×35, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1<br>내구 8 · AC 15 | `11` |
| `crypt_chest` | 상자·담긴 물건(잠김) | 납골당 | 142,15 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×140, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2, [주문 두루마리: 하급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lesser_restoration) ×1<br>정해진 전리품: [독실한 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#pious_pendant)<br>내구 12 · AC 15 | `11` |
| `ringer_stores` | 상자·담긴 물건 | (이름 없는 구역 `ringer_room`) | 125,62 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×22, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×4<br>내구 8 · AC 15 | `11` |
| `ringer_chest` | 상자·담긴 물건 | 종루 | 164,2 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×90, [올루네의 작은 종](../07_Item_and_Equipment_Database/magic_accessories.md#olunes_little_bell) ×1<br>정해진 전리품: [노래꾼의 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#songweaver_amulet)<br>내구 12 · AC 15 | `11` |
| `chapel_chest` | 상자·담긴 물건(잠김) | 잠긴 예배실 | 160,27 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×160, [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) ×1<br>정해진 전리품: [달빛 밤의 창](../07_Item_and_Equipment_Database/magic_weapons.md#moonlit_night_spear)<br>내구 12 · AC 15 | `11` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 다리에서 종탑으로 | 다리로 나가기 | 계단 | 구역 밖 60,37 | (이름 없는 구역 `rope_room`) 126,41 | 항상 |
| 묘당 계단으로 납골당에 내려가기 | 정원 묘당으로 올라가기 | 계단 | 장례 정원 20,60 | 납골당 127,16 | 항상 |
| 물 빠진 계단으로 내려가기 | 동쪽 정원으로 올라가기 | 계단 | 장례 정원 58,66 | 잠긴 예배실 161,34 | 항상 |
| 바닥 뚜껑을 열고 내려가기 | 사다리로 종탑에 오르기 | 사다리 | (이름 없는 구역 `tower_foot`) 60,27 | 잠긴 예배실 172,27 | 이쪽 끝에서만 열 수 있음 → [`os_tower_hatch`](../10_World_State_and_Flags/flags_opqr.md#os_tower_hatch)<br>막힌 쪽 글: 「뚜껑 아래쪽에 빗장이 걸려 있습니다. 틈으로 고인 물 냄새가 올라옵니다.」<br>열릴 때: 「」 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 납골당 143,2 | 지성소 49,11 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `tower_foot`) 69,26 | (이름 없는 구역 `rope_room`) 135,32 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `rope_room`) 125,32 | (이름 없는 구역 `ringer_room`) 125,57 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | (이름 없는 구역 `ringer_room`) 135,66 | 종루 169,11 | 항상 |

## 숨은 것과 함정

- 함정 `cloister_chime` 칸 45,47 — 발견 DC 15, 해체 DC 15, 내성 건강 DC 15, 4d6 thunder · 해체하면 [젖은 종 부스러기](../07_Item_and_Equipment_Database/item_material.md#bell_chip) ×3
- 한쪽에서만 열리는 지름길: 바닥 뚜껑을 열고 내려가기

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 물이 빠짐 `os_bell_w` | 물 | {"note": "서쪽 정원 — 서쪽 종"} | `data/maps/olune_sanctum.json:354` |
| 물이 빠짐 `os_bell_e` | 물 | {"note": "동쪽 정원 — 동쪽 종"} | `data/maps/olune_sanctum.json:708` |
| 물이 빠짐 `os_bell_n` | 물 | {"note": "납골당 안쪽 방 — 북쪽 종"} | `data/maps/olune_sanctum.json:1032` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| (`bruna_goddess_released` 또는 `olune_released`) | 맵 전체의 빛·색이 바뀜, 소리 `far_bell` |
| 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_w`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`os_bell_e`) | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_w` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 |
| `os_bell_e` | 배경 `lantern`(lantern) — 이 나타남 |
| 꺼짐(`olune_watching`) | 배경 `olune_closed`(custom) 건물 `sanctum` — 이 나타남 |
| `olune_watching` 그리고 모두 꺼짐(`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king`) | 배경 `olune_open`(custom) 건물 `sanctum` — 이 나타남 |
| `olune_watching` 그리고 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king`) | 배경 `olune_after`(custom) 건물 `sanctum` — 이 나타남 |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) | 사라짐: 장면 인물 olune |
| [`bruna_mantle_taken`](../10_World_State_and_Flags/flags_abc.md#bruna_mantle_taken) | 사라짐: 장면 인물 olune |
| [`bruna_voice_embraced`](../10_World_State_and_Flags/flags_abc.md#bruna_voice_embraced) | 사라짐: 장면 인물 olune |
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | 사라짐: 원장 세레이 담 |
| [`olune_given_to_king`](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king) | 사라짐: 장면 인물 olune |
| [`olune_released`](../10_World_State_and_Flags/flags_opqr.md#olune_released) | 사라짐: 장면 인물 olune |
| [`os_priests_rest`](../10_World_State_and_Flags/flags_opqr.md#os_priests_rest) | 사라짐: 일어선 사제 ×6; 나타남: 장면 인물 rest_0; 나타남: 장면 인물 rest_1; 나타남: 장면 인물 rest_2; 나타남: 장면 인물 rest_3; 나타남: 장면 인물 rest_4; 나타남: 장면 인물 rest_5 |
| [`serei_met_bruna`](../10_World_State_and_Flags/flags_stuv.md#serei_met_bruna) | 나타남: 원장 세레이 담 |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [cloister_song](../04_Dialogue_Database/cloister_song.md) | 구역 진입:  구역 「cloister_gate」(`cloister_gate`) · 필요한 인물 `bruna` · 우선순위 5 — [동행: bruna] 그리고 꺼짐(`os_priests_rest`) |
| 대화 | [olune_last](../04_Dialogue_Database/olune_last.md) | 구역 진입:  구역 「sanctum_heart」(`sanctum_heart`) · 조건이 맞는 동안 되풀이 · 우선순위 9 — 꺼짐(`bruna_goddess_released`) 그리고 꺼짐(`bruna_mantle_taken`) 그리고 꺼짐(`bruna_voice_embraced`) 그리고 꺼짐(`olune_released`) 그리고 꺼짐(`olune_given_to_king`) |
| 대화 | [serei_olune](../04_Dialogue_Database/serei_olune.md) | 의 원장 세레이 담에게 말 걸기(칸 43,28) — `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| 대화 | [trial_stair](../04_Dialogue_Database/trial_stair.md) | 구역 진입:  구역 「trial_stair」(`trial_stair`) · 우선순위 10 — 꺼짐(`tl_told`) |
| 컷신 | [olune_arrive](../06_Event_Database/cutscenes.md#olune_arrive) | {"arrive": true} |
| 컷신 | [olune_goddess](../06_Event_Database/cutscenes.md#olune_goddess) | {"zone": "sanctum"} — 모두 꺼짐(`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king`) |
| 컷신 | [olune_rest](../06_Event_Database/cutscenes.md#olune_rest) | {"flags": true} — `olune_watching` 그리고 (`bruna_goddess_released` 또는 `olune_released`) |
| 컷신 | [olune_water_e](../06_Event_Database/cutscenes.md#olune_water_e) | {"flags": true} — `os_bell_e` |
| 컷신 | [olune_water_w](../06_Event_Database/cutscenes.md#olune_water_w) | {"flags": true} — `os_bell_w` |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | 퀘스트 단계 mantle, 퀘스트 단계 released, 퀘스트 단계 voice |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 cost, 퀘스트 단계 goal |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | 퀘스트 단계 end_serei_dead (완료) |
| [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) | 퀘스트 단계 stair, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가속 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_speed) | 물체·상자 `os_oni_chest`(잠김 DC 20) |
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 시체 — 일어선 사제 `court_priest_3` — 조건: 꺼짐(`os_priests_rest`) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 시체 — 일어선 사제 2명(총 ×2)<br>시체 — 오니 `os_oni_0`<br>시체 — 광전사 `os_oni_2`<br>증원 시체 — 호박 망령(조우 `os_bell_tower`)<br>증원 시체 — 호박 망령(조우 `os_cloister`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| [글레이브](../07_Item_and_Equipment_Database/basic_weapons_armor.md#glaive) | 물체·상자 `os_oni_chest`(잠김 DC 20) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `os_hydra_crate` ×200<br>물체·상자 `os_oni_chest`(잠김 DC 20) ×190<br>물체·상자 `os_grove_crate` ×175<br>물체·상자 `os_chimera_chest`(잠김 DC 15) ×120<br>물체·상자 `vestry_stores` ×35<br>물체·상자 `crypt_chest`(잠김 DC 15) ×140<br>물체·상자 `ringer_stores` ×22<br>물체·상자 `ringer_chest` ×90<br>물체·상자 `chapel_chest`(잠김 DC 15) ×160<br>시체 — 원장 세레이 담 `serei` ×9 — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `ringer_stores` ×2 |
| [나무껍질의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_barkskin) | 물체·상자 `os_grove_crate` ×2 |
| [노래꾼의 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#songweaver_amulet) | 정해진 상자 `ringer_chest` |
| [달빛 밤의 창](../07_Item_and_Equipment_Database/magic_weapons.md#moonlit_night_spear) | 정해진 상자 `chapel_chest` |
| [대곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greatclub) | 물체·상자 `os_grove_crate` |
| [대도끼](../07_Item_and_Equipment_Database/basic_weapons_armor.md#greataxe) | 시체 — 광전사 2명(총 ×2) |
| [독 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_poison_resistance) | 물체·상자 `os_hydra_crate` |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 증원 시체 — 호박 망령(조우 `os_cloister`) |
| [독실한 펜던트](../07_Item_and_Equipment_Database/magic_accessories.md#pious_pendant) | 정해진 상자 `crypt_chest` |
| [마법사의 잉크](../07_Item_and_Equipment_Database/item_material.md#star_ink) | 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`)<br>증원 시체 — 호박 망령(조우 `os_bell_tower`) |
| [만가 전쟁 망치](../07_Item_and_Equipment_Database/magic_weapons.md#dirge_warhammer) | 이름 있는 전리품 — 종 지기 `bell_keeper` |
| [머리 없는 물고기](../07_Item_and_Equipment_Database/item_food.md#headless_fish) | 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) | 물체·상자 `vestry_stores`<br>시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 일어선 사제 5명(총 ×7)<br>증원 시체 — 호박 망령(조우 `os_bell_tower`) 2명(총 ×4)<br>증원 시체 — 호박 망령(조우 `os_cloister`) |
| [비늘 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scale_mail) | 물체·상자 `os_hydra_crate` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `vestry_stores` |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 일어선 사제 6명(총 ×6)<br>증원 시체 — 호박 망령(조우 `os_bell_tower`) 2명(총 ×2)<br>증원 시체 — 호박 망령(조우 `os_cloister`) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 일어선 사제 2명(총 ×2) |
| [야수 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_beast_slaying) | 물체·상자 `os_chimera_chest`(잠김 DC 15) ×3 |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 일어선 사제 3명(총 ×3)<br>증원 시체 — 호박 망령(조우 `os_bell_tower`)<br>증원 시체 — 호박 망령(조우 `os_cloister`) 2명(총 ×2) |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 물체·상자 `os_hydra_crate` ×3 |
| [올루네의 작은 종](../07_Item_and_Equipment_Database/magic_accessories.md#olunes_little_bell) | 물체·상자 `ringer_chest` |
| [저녁 향](../07_Item_and_Equipment_Database/item_material.md#evening_incense) | 시체 — 원장 세레이 담 `serei` — 조건: `serei_met_bruna` 그리고 꺼짐(`dead_serei`) |
| [젖은 종 부스러기](../07_Item_and_Equipment_Database/item_material.md#bell_chip) | 함정 `cloister_chime` 해체(DC 15) ×3 |
| [주문 두루마리: 공포](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fear) | 물체·상자 `os_chimera_chest`(잠김 DC 15) |
| [주문 두루마리: 수면](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_sleep) | 물체·상자 `os_oni_chest`(잠김 DC 20) |
| [주문 두루마리: 하급 회복](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_lesser_restoration) | 물체·상자 `crypt_chest`(잠김 DC 15) |
| [최상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_superior_healing) | 물체·상자 `chapel_chest`(잠김 DC 15) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `crypt_chest`(잠김 DC 15) ×2 |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 시체 — 광전사 `os_oni_1`<br>증원 시체 — 호박 망령(조우 `os_cloister`) |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 나무지기 `os_grove_0` ×2<br>시체 — 깨어난 나무 2명(총 ×2)<br>시체 — 광전사 `os_oni_2`<br>증원 시체 — 호박 망령(조우 `os_bell_tower`) |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 시체 — 광전사 `os_oni_2` |
| [흉갑](../07_Item_and_Equipment_Database/basic_weapons_armor.md#breastplate) | 물체·상자 `os_chimera_chest`(잠김 DC 15) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 물체·상자 `ringer_stores` ×4 |
