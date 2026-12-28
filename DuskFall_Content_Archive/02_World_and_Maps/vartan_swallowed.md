# 바르탄, 먹힌 뒤 (vartan_swallowed)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Vartan, After |
| 상태 | **구현 완료** |
| 위치 | 곁가지 지역 |
| 크기 | 287×140칸(층·굴 자리 포함, 바깥 131×140) |
| 권장 레벨 | 8(진행표 레벨 8, 경험치 배율 0.7) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션이 들르지 않음(맵 짓기는 엔진에서 확인) |
| 원본 | `data/maps/vartan_swallowed.json` |
| 기획 메모(원본 note_ko) | 다섯째 종 뒤 경계가 삼킨 바르탄(기획서 7-2 ⑤) — tools/story/vartan_swallowed.py가 vartan_march에서 굽는다. 1막의 선택(보냄·살림·미룸)에 따라 굳어 있는 사람이 다르다. 전투 둘: 헌납 집결지의 사냥개, 장원 홀의 호박 망령(등불을 켜거나 등을 들고 들어가면 싸우지 않는다). |

## 배치도

![바르탄, 먹힌 뒤 배치도](images/vartan_swallowed.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 호박 평원으로 [153, 91] | [호박 평원](../02_World_and_Maps/amber_fields.md) | `vartan_after_entry` | 조건 없음(항상) | `data/maps/vartan_swallowed.json:59` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 먹힌 바르탄으로 | `bell_5` |

## 안의 장소

### 그림자가 먼저 온 밭

`vs_shadows` · 구역 · `data/maps/vartan_swallowed.json:66`

- 적: 그림자 ×4; 악령 ×1
- 살펴볼 것: 허수아비의 그림자(감지 DC 12), 길가 제단(통찰 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vs_shadows_crate`)
- 사건: 조우 `vs_shadows`

### 영주의 마구간

`vs_nightmares` · 구역 · `data/maps/vartan_swallowed.json:67`

- 적: 임프 ×2; 나이트메어 ×2
- 살펴볼 것: 불에 탄 여물통(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`vs_nightmares_chest`); 상자·담긴 물건 1개(`bf_camp_pack`)
- 사건: 조우 `vs_nightmares`

### 재가 되는 발자국

`vs_hounds` · 구역 · `data/maps/vartan_swallowed.json:68`

- 적: 지옥견 ×3
- 살펴볼 것: 그을린 사냥 뿔피리(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vs_hounds_crate`)
- 사건: 조우 `vs_hounds`

### 깃털이 내리는 밭

`vs_vrock` · 구역 · `data/maps/vartan_swallowed.json:69`

- 적: 드레치 ×3; 쿼짓 ×2; 브록 ×1
- 살펴볼 것: 검은 깃털로 만든 둥지(감지 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`vs_vrock_crate`)
- 사건: 조우 `vs_vrock`

### 멈춘 캠프

`camp` · 구역 · 이동 지점 헌납 동문 · `data/maps/vartan_swallowed.json:70`

- 살펴볼 것: 빈 캠프(감지 DC 10), 빈 캠프(감지 DC 10), 멈춘 저녁(감지 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`vs_camp_box`)

### 등을 켜 둔 장원

`manor` · 구역 · `data/maps/vartan_swallowed.json:71`

- 사람: [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md) (꺼짐(`vs_steward_rested`))
- 적: 호박 망령 ×5 (꺼짐(`vs_lamp_carried`)); 깊은 그림자 ×1
- 살펴볼 것: 마지막 장(조사 DC 5), 마지막 장(조사 DC 5), 마지막 장(조사 DC 5), 영주 일가 초상(감지 DC 10), 난로 불(감지 DC 10), 요람(감지 DC 10)
- 물체·장치: 문 1개(`manor_door`); 떨어뜨릴 수 있는 물체 1개(`hall_chandelier`); 장치 1개(`vs_hall_lever`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 천장 뚜껑문으로 올라가기 🔒; 위층으로 올라가기; 위층으로 올라가기

### (이름 없는 구역 tithe_gate)

`tithe_gate` · 구역 · `data/maps/vartan_swallowed.json:72`

- 적: 황혼 사냥개 ×3; 와이트 ×1
- 살펴볼 것: 집결지의 밧줄(감지 DC 10)
- 물체·장치: 쏟아지는 통 3개(`tithe_oil_a`, `tithe_oil_b`, `tithe_oil_c`); 굴릴 수 있는 바위 1개(`gate_boulder_s`); 부수면 일이 생기는 물체 1개(`gate_wedge_s`)

### (이름 없는 구역 border)

`border` · 구역 · `data/maps/vartan_swallowed.json:73`

- 살펴볼 것: 넘어진 표지석(감지 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`bf_quiver`)

### 바르탄 갱도

`mine_gallery` · 층·지하·굴 · 어두움 · `data/maps/vartan_swallowed.json:74`

- 드나드는 길: 갱도로 들어가기; 포도주 선반 뒤로 나가기

### 장원 2층

`vartan_manor_f2` · 층·지하·굴 · `data/maps/vartan_swallowed.json:1`

- 살펴볼 것: 부치지 않은 편지(조사 DC 5)
- 물체·장치: 상자·담긴 물건 1개(`vs_cradle_box`)
- 숨은 문: `manor_hidden_room`
- 드나드는 길: 위층으로 올라가기

### 장원 지하

`vartan_manor_cellar` · 층·지하·굴 · 어두움 · `data/maps/vartan_swallowed.json:1`

- 드나드는 길: 포도주 선반 뒤로 나가기; 온실 난로 굴로 내려가기; 위층으로 올라가기; 천장 뚜껑문으로 올라가기 🔒

### 서쪽 날개 2층

`manor_west_f2` · 층·지하·굴 · `data/maps/vartan_swallowed.json:1`

- 드나드는 길: 위층으로 올라가기

### 동쪽 날개 2층

`manor_east_f2` · 층·지하·굴 · `data/maps/vartan_swallowed.json:1`

- 드나드는 길: 위층으로 올라가기

### 바르탄 장원 본채

`vartan_manor` · 건물 1층 · `data/maps/vartan_swallowed.json:396`

도면 메모: 바르탄 장원 본채 — 지하(포도주·식료·무기·빨래·땔감), 1층(유물 보관실·계단 방·서재·홀·주방·집사 방·식당), 2층(숨은 방·영주 침실·도서실·복도·레오닉 방·응접실·하녀 방)

- 적: 호박 망령 ×5 (꺼짐(`vs_lamp_carried`)); 깊은 그림자 ×1
- 살펴볼 것: 마지막 장(조사 DC 5), 마지막 장(조사 DC 5), 마지막 장(조사 DC 5), 영주 일가 초상(감지 DC 10), 난로 불(감지 DC 10)
- 물체·장치: 문 1개(`manor_door`); 떨어뜨릴 수 있는 물체 1개(`hall_chandelier`); 장치 1개(`vs_hall_lever`)
- 드나드는 길: 위층으로 올라가기; 위층으로 올라가기; 천장 뚜껑문으로 올라가기 🔒

### 서쪽 날개

`manor_west` · 건물 1층 · `data/maps/vartan_swallowed.json:668`

도면 메모: 서쪽 날개 — 손님맞이 방. 앞에서 보이는 데만 꾸몄다

- 드나드는 길: 위층으로 올라가기

### 동쪽 날개

`manor_east` · 건물 1층 · `data/maps/vartan_swallowed.json:701`

도면 메모: 동쪽 날개 — 팔려고 덮어 둔 살림

- 살펴볼 것: 요람(감지 DC 10)
- 드나드는 길: 위층으로 올라가기

### 그 밖의 자리

`_outside` · 나머지

- 살펴볼 것: 굳은 경비병(감지 DC 10), 기마상(역사 DC 13), 깃발 언덕(역사 DC 14), 쓰러진 방첨탑(운동 DC 13)
- 물체·장치: 문(잠김) 1개(`servant_door`); 굴릴 수 있는 바위 1개(`gate_boulder_n`); 부수면 일이 생기는 물체 1개(`gate_wedge_n`); 상자·담긴 물건(잠김) 1개(`bf_plinth_chest`)
- 드나드는 길: 갱도로 들어가기; 온실 난로 굴로 내려가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [집사 엠릭](../03_NPC_Database/vartan_swallowed__emric.md) | 등을 켜 둔 장원 | 70,38 | vartan_after | 꺼짐(`vs_steward_rested`) | [vartan_steward](../04_Dialogue_Database/vartan_steward.md) | `45` |

### 굳은 사람·장면 인물(그림. 대화가 달린 사람은 말을 걸 수 있다)

| id | 곁의 살펴보기 | 자리 | 칸 | 등장 조건 |
|---|---|---|---|---|
| `vs_guard_0` | 굳은 경비병 | 구역 밖 | 65,48 | 항상 |
| `vs_guard_1` | — | 구역 밖 | 73,52 | 항상 |
| `vs_guard_2` | — | 구역 밖 | 70,60 | 항상 |
| `vs_steward` | — | 등을 켜 둔 장원 | 70,38 | `vs_steward_rested` |
| `vs_cook` | — | 바르탄 장원 본채 | 59,36 | 항상 |
| `vs_maid` | — | 등을 켜 둔 장원 | 65,40 | 항상 |
| `vs_wraith_0f` | — | 바르탄 장원 본채 | 66,34 | `vs_lamp_carried` |
| `vs_wraith_1f` | — | 바르탄 장원 본채 | 70,34 | `vs_lamp_carried` |
| `vs_wraith_2f` | 영주 일가 초상 | 바르탄 장원 본채 | 70,31 | `vs_lamp_carried` |
| `vs_wraith_3f` | — | 바르탄 장원 본채 | 58,35 | `vs_lamp_carried` |
| `vs_wraith_4f` | — | 바르탄 장원 본채 | 76,34 | `vs_lamp_carried` |
| `vs_home_0` | 멈춘 저녁 | 멈춘 캠프 | 64,96 | `act1_odric_blackmailed` |
| `vs_home_1` | — | 멈춘 캠프 | 67,98 | `act1_odric_blackmailed` |
| `vs_home_2` | — | 멈춘 캠프 | 59,104 | `act1_odric_blackmailed` |
| `vs_home_3` | — | 멈춘 캠프 | 74,99 | `act1_odric_blackmailed` |
| `vs_home_4` | — | 멈춘 캠프 | 71,105 | `act1_odric_blackmailed` |
| `vs_home_5` | — | 멈춘 캠프 | 62,92 | `act1_odric_blackmailed` |
| `vs_home_6` | — | 멈춘 캠프 | 78,95 | `act1_odric_blackmailed` |
| `vs_home_7` | — | 멈춘 캠프 | 56,98 | `act1_odric_blackmailed` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 그림자가 먼저 온 밭 | 그림자 (`shadow`) | 4 | 항상 | — | `11` |
| 그림자가 먼저 온 밭 | 악령 (`wraith`) | 1 | 항상 | — | `15` |
| 영주의 마구간 | 임프 (`imp`) | 2 | 항상 | — | `16` |
| 영주의 마구간 | 나이트메어 (`nightmare`) | 2 | 항상 | — | `18` |
| 재가 되는 발자국 | 지옥견 (`hell_hound`) | 3 | 항상 | — | `20` |
| 깃털이 내리는 밭 | 드레치 (`dretch`) | 3 | 항상 | — | `23` |
| 깃털이 내리는 밭 | 쿼짓 (`quasit`) | 2 | 항상 | — | `26` |
| 깃털이 내리는 밭 | 브록 (`vrock`) | 1 | 항상 | — | `28` |
| (이름 없는 구역 `tithe_gate`) | 황혼 사냥개 (`dusk_hound`) | 3 | 항상 | — | `34` |
| (이름 없는 구역 `tithe_gate`) | 와이트 (`wight`) | 1 | 항상 | — | `37` |
| 바르탄 장원 본채 | 호박 망령 (`amber_wraith`) | 5 | 꺼짐(`vs_lamp_carried`) | — | `38` |
| 바르탄 장원 본채 | 깊은 그림자 (`deep_shadow`) | 1 | 항상 | — | `43` |

### 조우 덧붙임(증원·정예·전리품)

**vs_vrock** 구역 「깃털이 내리는 밭」 `data/content/regions/wild_more_encounters.json:317`


**vs_hounds** 구역 「재가 되는 발자국」 `data/content/regions/wild_more_encounters.json:323`


**vs_nightmares** 구역 「영주의 마구간」 `data/content/regions/wild_more_encounters.json:329`


**vs_shadows** 구역 「그림자가 먼저 온 밭」 `data/content/regions/wild_more_encounters.json:335`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 그림자가 먼저 온 밭(`vs_shadows`), 영주의 마구간(`vs_nightmares`), 재가 되는 발자국(`vs_hounds`), 깃털이 내리는 밭(`vs_vrock`), (이름 없는 구역 `tithe_gate`)(`tithe_gate`), 등을 켜 둔 장원(`manor`)

## 살펴보기

**허수아비의 그림자** `vs_shadows_sign` — 감지 DC 12 · 칸 134,99 · 그림자가 먼저 온 밭 · `data/maps/vartan_swallowed.json:812`

- 성공: 허수아비는 쓰러졌는데 그림자는 서 있습니다. 당신이 움직이자 그것도 이쪽을 봅니다.
- 실패: 쓰러진 허수아비입니다.

**불에 탄 여물통** `vs_nightmares_sign` — 감지 DC 12 · 칸 135,71 · 영주의 마구간 · `data/maps/vartan_swallowed.json:813`

- 성공: 여물통에 건초 대신 편지가 가득합니다. 부치지 못한 편지들입니다. 한 귀퉁이씩 먹힌 자국이 있습니다.
- 실패: 까맣게 탄 여물통입니다.

**그을린 사냥 뿔피리** `vs_hounds_sign` — 감지 DC 12 · 칸 121,131 · 재가 되는 발자국 · `data/maps/vartan_swallowed.json:814`

- 성공: 불어 보면 소리 대신 연기가 납니다. 멀리서 개 세 마리가 고개를 듭니다.
- 실패: 탄 뿔피리입니다. 소리가 나지 않습니다.

**검은 깃털로 만든 둥지** `vs_vrock_sign` — 감지 DC 12 · 칸 135,121 · 깃털이 내리는 밭 · `data/maps/vartan_swallowed.json:815`

- 성공: 둥지 바닥에 마을 간판이 깔렸습니다. 「어서 오세요」만 위로 보이게 놓았습니다. 우연은 아닙니다.
- 실패: 더러운 깃털 더미입니다.

**마지막 장** `vs_page_given` — 조사 DC 5 · 칸 76,25 · 바르탄 장원 본채 · 조건 `act1_refugees_given` · `data/maps/vartan_swallowed.json:816`

- 성공: 영주의 장부는 이 장에서 끝납니다. 「[letter]11년째: 70명. 경계 멈춤 확인. (그 줄을 그었다) 종이 다섯 번 울리고 왔다. 일흔으로 종 셋을 샀다. (줄이 하나 비어 있다) 레오닉에게 말할 것.[/letter]」 마지막 줄에만 밑줄이 두 번 그어져 있습니다. — 켜지는 태그 [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page)
- 실패: 글씨가 떨려서 띄엄띄엄 읽힙니다. 「11년째: 70명. …종이 다섯 번 울리고 왔다. 일흔으로 종 셋을 샀다.」 한 줄은 그어졌고 한 줄은 비었습니다. 맨 끝에는 이렇게 적혀 있습니다. 「레오닉에게 말할 것.」 — 켜지는 태그 [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page)

**마지막 장** `vs_page_home` — 조사 DC 5 · 칸 76,25 · 바르탄 장원 본채 · 조건 `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`) · `data/maps/vartan_swallowed.json:816`

- 성공: 영주의 장부는 이 장에서 끝납니다. 「[letter]11년째: 0명. (0을 여러 번 덧썼다) 경계가 하루에 석 달 치를 왔다. 캠프에 여덟이 남아 있었다. 이름은 엠릭이 안다. [slow]나는 모른다.[/slow][/letter]」 — 켜지는 태그 [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page)
- 실패: 글씨가 떨려서 띄엄띄엄 읽힙니다. '11년째' 옆의 숫자는 여러 번 덧써서 뭉개졌습니다. 「캠프에 여덟이 남아 있었다. 이름은 엠릭이 안다. 나는 모른다.」 — 켜지는 태그 [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page)

**마지막 장** `vs_page_saved` — 조사 DC 5 · 칸 76,25 · 바르탄 장원 본채 · 조건 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`act1_refugees_given`) · `data/maps/vartan_swallowed.json:816`

- 성공: 영주의 장부는 이 장에서 끝납니다. 「[letter]11년째: 일흔이 걸어서 나갔다. 헌납 없음. 경계가 왔다. 이천이 나갔다. 장원에 여섯이 남았다. 내가 부르면 나올 사람들이었다. (줄 끝에서 펜이 오래 멈춘 자국) 부르지 않고 나왔다.[/letter]」 — 켜지는 태그 [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page)
- 실패: 글씨가 떨려서 띄엄띄엄 읽힙니다. 「일흔이 걸어서 나갔다. …장원에 여섯이 남았다.」 그 뒤에는 잉크가 크게 고여 있고, 한 줄이 더 있습니다. 「부르지 않고 나왔다.」 — 켜지는 태그 [`vartan_last_page`](../10_World_State_and_Flags/flags_stuv.md#vartan_last_page)

**영주 일가 초상** `vs_portrait` — 감지 DC 10 · 칸 70,30 · 바르탄 장원 본채 · `data/maps/vartan_swallowed.json:816`

- 성공: 칼로 그은 얼굴 위에 종이를 덧대고, 누가 서툰 솜씨로 얼굴을 다시 그려 놓았습니다. 눈은 짝짝이입니다. 풀이 아직 마르지 않은 것을 보니 바로 얼마 전 일입니다.
- 실패: 누가 초상의 얼굴 하나를 종이로 가려 놓아 자꾸 눈이 갑니다. 불을 가져다 대면 종이가 번들거려 오히려 더 안 보입니다.

**난로 불** `vs_flame` — 감지 DC 10 · 칸 64,31 · 바르탄 장원 본채 · `data/maps/vartan_swallowed.json:816`

- 성공: 불꽃이 꼼짝하지 않고 서 있습니다. 손을 대면 따뜻하기는 한데 장작이 줄지 않습니다. 그 위의 주전자는 막 끓기 직전입니다. 아마 앞으로도 그럴 겁니다.
- 실패: 난로에 불이 있는데 장작 타는 소리가 나지 않습니다. 가만히 보고 있으면 이쪽 눈이 먼저 깜빡입니다.

**굳은 경비병** `vs_guard` — 감지 DC 10 · 칸 66,49 · 구역 밖 · `data/maps/vartan_swallowed.json:816`

- 성공: 경비병은 정문 쪽으로 뛰다가 굳었습니다. 왼손에는 투구를, 오른손에는 남의 아이 신발 한 짝을 들고 있습니다. 신발 주인은 여기 없습니다.
- 실패: 경비병이 뛰다가 굳었습니다. 투구를 쓸 새도 없었습니다. 다른 손에도 뭔가 쥐고 있는데 몸에 가려 보이지 않습니다.

**빈 캠프** `vs_camp_saved` — 감지 DC 10 · 칸 62,100 · 멈춘 캠프 · 조건 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) · `data/maps/vartan_swallowed.json:816`

- 성공: 천막은 다 걷었거나 그냥 두었거나 둘 중 하나이고, 걷다 만 것은 없습니다. 우물가에는 분필로 쓴 글이 있습니다. 「물 맛있었음. 우리 감.」 옆에 다른 사람이 '고맙'까지 써 놓았습니다.
- 실패: 천막이 듬성듬성 비었는데, 쫓겨 나간 자리 같지는 않습니다. 우물가에는 분필 가루가 떨어져 있습니다.

**빈 캠프** `vs_camp_given` — 감지 DC 10 · 칸 62,100 · 멈춘 캠프 · 조건 `act1_refugees_given` · `data/maps/vartan_swallowed.json:816`

- 성공: 빈자리가 일흔 개인데, 이불이 모두 개켜져 있습니다. 베개 하나 위에는 동전이 놓여 있습니다. 방세입니다.
- 실패: 빈자리가 줄지어 있습니다. 급히 떠난 것 같지는 않습니다. 물건 하나 흘린 것이 없습니다.

**멈춘 저녁** `vs_camp_home` — 감지 DC 10 · 칸 65,97 · 멈춘 캠프 · 조건 `act1_odric_blackmailed` 그리고 꺼짐(`act1_refugees_given`) · `data/maps/vartan_swallowed.json:816`

- 성공: 한 사람은 국을 뜨고 한 사람은 그릇을 내민 채로 굳었습니다. 국물이 국자와 그릇 사이에 걸려 있습니다. 둘 다 웃고 있네요. 올해는 아무도 이름이 불리지 않았으니까요.
- 실패: 두 사람이 저녁을 나누다 굳었습니다. 김이 오르는 것 같은데 냄새는 나지 않습니다. 무슨 이야기를 하던 참인지 입이 벌어져 있습니다.

**집결지의 밧줄** `vs_roll` — 감지 DC 10 · 칸 100,90 · (이름 없는 구역 `tithe_gate`) · `data/maps/vartan_swallowed.json:816`

- 성공: 줄에 사슬 고리 일흔 개가 꿰여 있고, 고리에는 짐승의 이빨 자국이 있습니다.
- 실패: 줄에 쇠고리가 잔뜩 꿰여 있는데, 고리마다 찌그러진 데가 있습니다. 망치로 친 자국은 아닙니다.

**넘어진 표지석** `vs_stone` — 감지 DC 10 · 칸 151,90 · (이름 없는 구역 `border`) · `data/maps/vartan_swallowed.json:816`

- 성공: 쓰러진 표지석에 '여기부터 경계'라고 적혀 있습니다. 경계는 이미 이 돌을 지나갔으니, 이제는 틀린 말입니다.
- 실패: 글을 새긴 돌이 넘어져 있습니다. 반이 흙에 묻혀서 '여기부터'라는 말만 보입니다.

**기마상** `bf_rider` — 역사 DC 13 · 칸 140,25 · 구역 밖 · `data/maps/vartan_swallowed.json:758`

- 성공: 첫 바르탄 영주입니다. 창끝이 가리키는 쪽은 원래 늪이었는데, 지금은 빛의 벽입니다. 받침 뒤쪽에 누가 최근에 상자를 밀어 넣었습니다.
- 실패: 창이 중간에서 부러졌습니다. 부러진 자리만 반짝입니다.

**길가 제단** `bf_shrine` — 통찰 DC 12 · 칸 138,91 · 그림자가 먼저 온 밭 · `data/maps/vartan_swallowed.json:758`

- 성공: 신발이 아홉 켤레. 전부 빛의 벽 쪽을 보고 놓여 있습니다. 맨발로 걸어 들어간 사람들입니다.
- 실패: 촛농이 아직 말랑합니다.

**깃발 언덕** `bf_banners` — 역사 DC 14 · 칸 133,125 · 구역 밖 · `data/maps/vartan_swallowed.json:816`

- 성공: 부대 깃발 열하나. 아래 무덤은 여덟입니다. 셋은 묻을 것이 돌아오지 않았습니다.
- 실패: 바람이 없는데 깃발이 한쪽으로만 굳어 있습니다.

**쓰러진 방첨탑** `bf_obelisk` — 운동 DC 13 · 칸 130,15 · 구역 밖 · `data/maps/vartan_swallowed.json:758`

- 성공: 윗동을 밀어 굴리자 글이 드러납니다. '여기부터 바르탄의 저녁.' 뒷면에는 누가 칼로 '저녁뿐'이라고 새겼습니다.
- 실패: 세 토막 다 꿈쩍하지 않습니다.

**부치지 않은 편지** `vs_mother_letter` — 조사 DC 5 · 칸 264,3 · 장원 2층 · `data/maps/vartan_swallowed.json:553`

- 성공: 부인이 레오닉에게 쓰고 부치지 않은 편지입니다. 「[letter]레오닉에게. 네 아버지가 첫 명단을 만들었다. 첫 줄이 비어 있기에 내 이름을 적었다. 남의 이름으로 시작하는 명단은 끝나지 않을 것 같아서. 그이가 내 얼굴을 미워하게 되면, 그건 그래야 다음 줄을 쓸 수 있어서다. 셈을 배우거든 1부터 세지 말고 [slow]하나부터 세라.[/slow][/letter]」 — 켜지는 태그 [`vartan_mother_letter`](../10_World_State_and_Flags/flags_stuv.md#vartan_mother_letter)
- 실패: 부인의 글씨로 '레오닉에게'라고 시작하는 편지입니다. 첫 명단의 빈 첫 줄에 제 이름을 적었다고 합니다. 가운데는 번졌지만 끝은 또렷합니다. 「1부터 세지 말고 하나부터 세라.」 — 켜지는 태그 [`vartan_mother_letter`](../10_World_State_and_Flags/flags_stuv.md#vartan_mother_letter)

**요람** `vs_cradle` — 감지 DC 10 · 칸 75,41 · 동쪽 날개 · `data/maps/vartan_swallowed.json:717`

- 성공: 다른 물건에는 다 딱지가 그대로인데 요람의 것만 떼어 냈습니다. 뗀 딱지는 반으로 접혀 요람 안에 있고, 뒷면에 '팔지 않음'이라고 적혀 있습니다.
- 실패: 저택 물건마다 딱지가 달렸는데 이 요람에는 없습니다. 바닥을 살펴봐도 떨어진 것이 없습니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `vs_shadows_crate` | 상자·담긴 물건 | 그림자가 먼저 온 밭 | 143,99 | 안에 든 것: [사령 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_necrotic_resistance) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×156, [주문 두루마리: 햇빛](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_daylight) ×1<br>내구 8 · AC 15 | `77` |
| `vs_nightmares_chest` | 상자·담긴 물건(잠김) | 영주의 마구간 | 140,71 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×152, [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) ×1, [주문 두루마리: 가속](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_haste) ×1<br>내구 12 · AC 15 | `78` |
| `vs_hounds_crate` | 상자·담긴 물건 | 재가 되는 발자국 | 129,131 | 안에 든 것: [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×148, [주문 두루마리: 화염구](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fireball) ×1<br>내구 8 · AC 15 | `79` |
| `vs_vrock_crate` | 상자·담긴 물건 | 깃털이 내리는 밭 | 143,121 | 안에 든 것: [악마 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fiend_slaying) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×160, [주문 두루마리: 선악 보호](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_protection_from_evil_and_good) ×1<br>내구 8 · AC 15 | `80` |
| `servant_door` | 문(잠김) | 구역 밖 | 50,34 | 잠김 DC 15<br>내구 18 · AC 15 | `81` |
| `manor_door` | 문 | 바르탄 장원 본채 | 68,37 | 내구 18 · AC 15 | `81` |
| `tithe_oil_a` | 쏟아지는 통 | (이름 없는 구역 `tithe_gate`) | 104,86 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `81` |
| `tithe_oil_b` | 쏟아지는 통 | (이름 없는 구역 `tithe_gate`) | 104,102 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `81` |
| `tithe_oil_c` | 쏟아지는 통 | (이름 없는 구역 `tithe_gate`) | 110,103 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `81` |
| `gate_boulder_n` | 굴릴 수 있는 바위 | 구역 밖 | 111,81 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 22칸)<br>내구 60 · AC 17 | `81` |
| `gate_wedge_n` | 부수면 일이 생기는 물체 | 구역 밖 | 110,81 | 부수면 → 굴러가는 바위 gate_boulder_n<br>내구 6 · AC 12 | `81` |
| `gate_boulder_s` | 굴릴 수 있는 바위 | (이름 없는 구역 `tithe_gate`) | 113,105 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 22칸)<br>내구 60 · AC 17 | `81` |
| `gate_wedge_s` | 부수면 일이 생기는 물체 | (이름 없는 구역 `tithe_gate`) | 114,105 | 부수면 → 굴러가는 바위 gate_boulder_s<br>내구 6 · AC 12 | `81` |
| `hall_chandelier` | 떨어뜨릴 수 있는 물체 | 바르탄 장원 본채 | 66,33 | 부서지면 반경 1칸 3d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `81` |
| `vs_hall_lever` | 장치 | 바르탄 장원 본채 | 66,31 | 작동 → 빛 vs_hall_lamp<br>내구 20 · AC 19 | `81` |
| `vs_camp_box` | 상자·담긴 물건 | 멈춘 캠프 | 58,100 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×60, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×2<br>내구 12 · AC 15 | `81` |
| `vs_cradle_box` | 상자·담긴 물건 | 장원 2층 | 269,3 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40<br>정해진 전리품: [맹세지기 반지](../07_Item_and_Equipment_Database/magic_accessories.md#vowkeeper_ring)<br>내구 12 · AC 15 | `81` |
| `bf_plinth_chest` | 상자·담긴 물건(잠김) | 구역 밖 | 143,24 | 잠김 DC 15<br>안에 든 것: [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×110, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1<br>내구 12 · AC 15 | `81` |
| `bf_quiver` | 상자·담긴 물건 | (이름 없는 구역 `border`) | 148,112 | 안에 든 것: [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) ×5, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18<br>내구 8 · AC 12 | `81` |
| `bf_camp_pack` | 상자·담긴 물건 | 영주의 마구간 | 137,73 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×23, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 4 · AC 10 | `81` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 갱도로 들어가기 | 갱도 밖으로 나가기 | 굴 입구 | 구역 밖 103,17 | (이름 없는 구역 `mine_gallery`) 243,11 | 항상 |
| 포도주 선반 뒤로 나가기 | 포도주 선반 뒤 갱도로 | 계단 | (이름 없는 구역 `mine_gallery`) 210,22 | 장원 지하 263,36 | 항상 |
| 온실 난로 굴로 내려가기 | 온실로 올라가기 | hatch | 구역 밖 43,22 | 장원 지하 283,44 | 항상 |
| 위층으로 올라가기 | 지하로 내려가기 | 계단 | 장원 지하 273,32 | 바르탄 장원 본채 68,22 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 바르탄 장원 본채 66,22 | 장원 2층 271,2 | 항상 |
| 천장 뚜껑문으로 올라가기 | 바닥 뚜껑문으로 내려가기 | hatch | 장원 지하 266,37 | 바르탄 장원 본채 58,22 | 이쪽 끝에서만 열 수 있음 → [`vm_vault_hatch`](../10_World_State_and_Flags/flags_stuv.md#vm_vault_hatch)<br>막힌 쪽 글: 「뚜껑문이 위에서 걸려 있습니다. 틈으로 촛불 빛이 새어 나옵니다.」<br>열릴 때: 「」 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 서쪽 날개 61,39 | 서쪽 날개 2층 266,62 | 항상 |
| 위층으로 올라가기 | 아래층으로 내려가기 | 계단 | 동쪽 날개 79,39 | 동쪽 날개 2층 266,82 | 항상 |

## 숨은 것과 함정

- 숨은 통로 `manor_hidden_room` 칸 264,4 — 감지·조사 DC 15(장원 2층)
- 한쪽에서만 열리는 지름길: 천장 뚜껑문으로 올라가기
- 판정으로만 드러나는 단서: 마지막 장(조사 DC 5) → `vartan_last_page`
- 판정으로만 드러나는 단서: 마지막 장(조사 DC 5) → `vartan_last_page`
- 판정으로만 드러나는 단서: 마지막 장(조사 DC 5) → `vartan_last_page`
- 판정으로만 드러나는 단서: 부치지 않은 편지(조사 DC 5) → `vartan_mother_letter`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) | 장치 | {"link": {"do": "off", "light": "vs_porch_lamp"}} | `data/maps/vartan_swallowed.json:773` |
| 깃발이 켜지면 [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) | 장치 | {"link": {"do": "on", "light": "vs_hall_lamp"}} | `data/maps/vartan_swallowed.json:773` |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 나타남: 장면 인물 멈춘 저녁; 나타남: 장면 인물 vs_home_1; 나타남: 장면 인물 vs_home_2; 나타남: 장면 인물 vs_home_3; 나타남: 장면 인물 vs_home_4; 나타남: 장면 인물 vs_home_5; 나타남: 장면 인물 vs_home_6; 나타남: 장면 인물 vs_home_7 |
| [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) | 사라짐: 호박 망령 ×5; 나타남: 장면 인물 vs_wraith_0f; 나타남: 장면 인물 vs_wraith_1f; 나타남: 장면 인물 영주 일가 초상; 나타남: 장면 인물 vs_wraith_3f; 나타남: 장면 인물 vs_wraith_4f |
| [`vs_steward_rested`](../10_World_State_and_Flags/flags_stuv.md#vs_steward_rested) | 사라짐: 집사 엠릭; 나타남: 장면 인물 vs_steward |


처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [leonic_mother_letter](../04_Dialogue_Database/leonic_mother_letter.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `vs_mother_letter` — [동행: leonic] 그리고 꺼짐(`leonic_read_letter`) |
| 대화 | [vartan_steward](../04_Dialogue_Database/vartan_steward.md) | 의 집사 엠릭에게 말 걸기(칸 70,38) — 꺼짐(`vs_steward_rested`) |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) | 퀘스트 단계 hall, 퀘스트 단계 lamp, 퀘스트 단계 letter, 퀘스트 단계 page, 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`) |
| [구수한 맥주](../07_Item_and_Equipment_Database/item_food.md#malty_beer) | 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`)<br>시체 — 호박 망령 `vs_wraith_3` — 조건: 꺼짐(`vs_lamp_carried`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `vs_shadows_crate` ×156<br>물체·상자 `vs_nightmares_chest`(잠김 DC 15) ×152<br>물체·상자 `vs_hounds_crate` ×148<br>물체·상자 `vs_vrock_crate` ×160<br>물체·상자 `vs_camp_box` ×60<br>물체·상자 `vs_cradle_box` ×40<br>물체·상자 `bf_plinth_chest`(잠김 DC 15) ×110<br>물체·상자 `bf_quiver` ×18<br>물체·상자 `bf_camp_pack` ×23<br>품·시체 — 집사 엠릭 `emric` ×13 — 조건: 꺼짐(`vs_steward_rested`) |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 시체 — 호박 망령 `vs_wraith_1` — 조건: 꺼짐(`vs_lamp_carried`) |
| [맹세지기 반지](../07_Item_and_Equipment_Database/magic_accessories.md#vowkeeper_ring) | 정해진 상자 `vs_cradle_box` |
| [베이글](../07_Item_and_Equipment_Database/item_food.md#bagel) | 품·시체 — 집사 엠릭 `emric` — 조건: 꺼짐(`vs_steward_rested`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 깊은 그림자 `vs_shadow` ×2<br>시체 — 그림자 2명(총 ×2)<br>시체 — 호박 망령 3명(총 ×5) |
| [사령 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_necrotic_resistance) | 물체·상자 `vs_shadows_crate` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `vs_camp_box` ×2<br>물체·상자 `bf_plinth_chest`(잠김 DC 15) |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 깊은 그림자 `vs_shadow`<br>시체 — 그림자 `vs_shadows_4`<br>시체 — 호박 망령 2명(총 ×2) |
| [악마 처치 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fiend_slaying) | 물체·상자 `vs_vrock_crate` ×2 |
| [어둠 조각](../07_Item_and_Equipment_Database/item_material.md#dusk_shard) | 시체 — 황혼 사냥개 2명(총 ×2)<br>시체 — 호박 망령 `vs_wraith_1` — 조건: 꺼짐(`vs_lamp_carried`) |
| [얼음 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_ice) | 물체·상자 `bf_plinth_chest`(잠김 DC 15) ×3<br>물체·상자 `bf_quiver` ×5 |
| [장검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longsword) | 물체·상자 `vs_nightmares_chest`(잠김 DC 15) |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 호박 망령 `vs_wraith_1` — 조건: 꺼짐(`vs_lamp_carried`) |
| [주문 두루마리: 가속](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_haste) | 물체·상자 `vs_nightmares_chest`(잠김 DC 15) |
| [주문 두루마리: 선악 보호](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_protection_from_evil_and_good) | 물체·상자 `vs_vrock_crate` |
| [주문 두루마리: 햇빛](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_daylight) | 물체·상자 `vs_shadows_crate` |
| [주문 두루마리: 화염구](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_fireball) | 물체·상자 `vs_hounds_crate` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `bf_camp_pack` |
| [타다 남은 초](../07_Item_and_Equipment_Database/item_misc.md#candle_stub) | 시체 — 깊은 그림자 `vs_shadow` |
| [태엽 부스러기](../07_Item_and_Equipment_Database/item_material.md#clear_spring) | 시체 — 황혼 사냥개 `vs_hound_2` |
| [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) | 물체·상자 `vs_hounds_crate` ×2 |
