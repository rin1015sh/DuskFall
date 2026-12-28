# 잿개울 골짜기 (ashbrook_vale)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Ashbrook Vale |
| 상태 | **구현 완료** |
| 위치 | 1막 |
| 크기 | 254×140칸(층·굴 자리 포함, 바깥 160×140) |
| 권장 레벨 | 2(진행표 레벨 2, 경험치 배율 1.3) |
| 빛 | bright |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk이(가) 지나감 |
| 원본 | `data/maps/ashbrook_vale.json` |
| 기획 메모(원본 note_ko) | 맵 전면 개편 시범(2026-12-19): 160×140 골짜기 — 북쪽 산줄기(봉우리 14~16) 아래 감시탑 대지(10), 서쪽 바위 능선 속 고블린 분지(2)와 좁은 협곡 몰래 길, 잿개울이 흐르는 골짜기 바닥(1~2), 동쪽 고원(7) 위 거미 숲과 그 뒤 거미 굴(층), 남동 바위 봉우리(9), 남쪽 숲 비탈에서 시작. 불탄 농가 밑 지하실(층). 전투 5곳(불탄 농가·다리 통행소·고블린 분지·감시탑·거미 숲), 곳마다 접근로 셋. 층 구역은 x 204~ (world_rect 밖). |

## 배치도

![잿개울 골짜기 배치도](images/ashbrook_vale.png)

밝을수록 높은 땅이다. 테두리 색은 장소마다 다르다. 바깥 오른쪽에 따로 떨어진 칸은 층·지하·굴이다.

## 이어진 맵

| 나가는 곳 | 도착 | 도착 자리 | 조건 | 원본 |
|---|---|---|---|---|
| 언덕길로 [158, 71] | [언덕길](../02_World_and_Maps/ember_road.md) | `ashbrook_entry` | 조건 없음(항상) | `data/maps/ashbrook_vale.json:829` |
| 종골로 [1, 85] | [종골](../02_World_and_Maps/drowned_bells.md) | `vale_entry` | 조건 없음(항상) | `data/maps/ashbrook_vale.json:832` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 잿개울 골짜기로 | 조건 없음(항상) |
| [언덕길](../02_World_and_Maps/ember_road.md) | 잿개울 골짜기로 | 조건 없음(항상) |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 계단을 올라 밖으로 | 조건 없음(항상) |

## 안의 장소

### 매가 도는 바위

`av_hawks` · 구역 · `data/maps/ashbrook_vale.json:854`

- 적: 붉은매 ×3; 큰수리 ×1
- 살펴볼 것: 반짝이는 것들(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`av_hawks_crate`)
- 사건: 조우 `av_hawks`

### 윙윙거리는 덤불

`av_nest` · 구역 · `data/maps/ashbrook_vale.json:855`

- 적: 큰지네 ×2; 큰말벌 ×2
- 살펴볼 것: 종이 같은 둥지(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`av_nest_crate`)
- 사건: 조우 `av_nest`

### 밀렵꾼 야영지

`av_poachers` · 구역 · `data/maps/ashbrook_vale.json:856`

- 적: 왈패 ×1; 척후 ×2
- 살펴볼 것: 걸어 둔 가죽들(생존 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`av_poachers_chest`)
- 사건: 조우 `av_poachers`

### 멧돼지 진창

`av_boar` · 구역 · `data/maps/ashbrook_vale.json:857`

- 적: 큰멧돼지 ×1
- 살펴볼 것: 껍질이 벗겨진 떡갈나무(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`av_boar_crate`)
- 사건: 조우 `av_boar`

### 벌통을 엎은 곰

`av_bears` · 구역 · `data/maps/ashbrook_vale.json:858`

- 적: 흑곰 ×2
- 살펴볼 것: 엎어진 벌통(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`av_bears_crate`)
- 사건: 조우 `av_bears`

### 코볼트 굴 앞

`av_kobolds` · 구역 · `data/maps/ashbrook_vale.json:859`

- 적: 코볼트 전사 ×4
- 살펴볼 것: 파다 만 굴(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`av_kobolds_crate`)
- 사건: 조우 `av_kobolds`

### 빨간 문 집

`red_door` · 구역 · `data/maps/ashbrook_vale.json:860`

- 사람: [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md) (꺼짐(`wn_shrine`)); [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md) (`wn_mother` 그리고 `wn_done`); [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) (`wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`))
- 살펴볼 것: 빨간 문(조사 DC 10)
- 사건: 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md)

### 골짜기 남쪽 길목

`south_road` · 구역 · 이동 지점 골짜기 남쪽 길목 · `data/maps/ashbrook_vale.json:861`

- 사람: [토르방 하르크](../03_NPC_Database/torvan.md) (꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`)); [회색귀 두목 그루샥](../03_NPC_Database/grushak.md); [쓰러진 상인 하몬](../03_NPC_Database/hamon.md); [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) 2명 (`bruna_fight_together` 그리고 꺼짐(`bruna_recruited`))
- 적: 고블린 졸개 ×3
- 살펴볼 것: 마차에 꽂힌 쪽지(판정 없음), 쓰러진 행렬(의학 DC 10), 행렬 짐 더미(조사 DC 5), 발자국(생존 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`wagon_chest`); 쏟아지는 통 1개(`oil_barrel`)

### 불탄 농가

`farm` · 구역 · `data/maps/ashbrook_vale.json:852`

- 사람: [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md) (`goblins_resettled`); [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_b.md) (`goblins_resettled`); [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md) (`goblins_resettled`)
- 적: 늑대 ×2
- 살펴볼 것: 식은 잿더미(생존 DC 11), 농가 지하실 입구(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`farm_crate`); 쏟아지는 통 3개(`oil_barrel`, `farm_water_a`, `farm_water_b`); 떨어뜨릴 수 있는 물체 1개(`farm_hayhoist`)
- 드나드는 길: 지하실로 내려가기
- 사건: 조우 `av_farm`

### 다리 통행소

`toll` · 구역 · `data/maps/ashbrook_vale.json:863`

- 사람: [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md); [티스 마르로우](../03_NPC_Database/tis.md) (꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`))
- 적: 산적 칼잡이 ×1
- 살펴볼 것: 통행세 판(감지 DC 0), 다리 위의 집(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`toll_chest`); 쏟아지는 통 2개(`oil_barrel`, `toll_water`); 떨어뜨릴 수 있는 물체 1개(`toll_gate_load`); 터지는 물체 1개(`toll_keg`)
- 사건: 조우 `av_toll`

### 고블린 움푹 땅

`hollow` · 구역 · `data/maps/ashbrook_vale.json:852`

- 사람: [이야기꾼 니브](../03_NPC_Database/hollow_boss.md)
- 적: 고블린 검사 ×2
- 살펴볼 것: 능선 끝 바위(감지 DC 11), 갈비뼈 집(자연 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`hollow_stash`); 쏟아지는 통 1개(`oil_barrel`); 굴릴 수 있는 바위 1개(`hollow_boulder`); 부수면 일이 생기는 물체 1개(`hollow_wedge`); 터지는 물체 1개(`hollow_keg`); 떨어뜨릴 수 있는 물체 1개(`hollow_rocknet`)
- 사건: 컷신 `vale_hollow`([잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)); 조우 `av_hollow`

### 무너진 감시탑

`tower` · 구역 · `data/maps/ashbrook_vale.json:852`

- 사람: [두목 하르트 벤](../03_NPC_Database/tower_captain.md)
- 적: 산적 칼잡이 ×1
- 살펴볼 것: 머리 없는 석상(역사 DC 12), 꺼진 마루(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`tower_chest`); 굴릴 수 있는 바위 1개(`tower_boulder`); 부수면 일이 생기는 물체 1개(`tower_wedge`); 상자·담긴 물건 1개(`undercroft_cache`)
- 드나드는 길: 탑 밑 굴로 내려가기 🔒
- 사건: 조우 `av_tower`

### 거미 숲

`grove` · 구역 · `data/maps/ashbrook_vale.json:852`

- 적: 거대 거미 ×2
- 살펴볼 것: 늑대 시체(자연 DC 12), 덫꾼 표시(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`lost_pack`); 떨어뜨릴 수 있는 물체 2개(`grove_cocoon_a`, `grove_cocoon_b`); 쏟아지는 통 1개(`trapper_oil`)
- 함정: `grove_snare`, `trapper_trap_a`, `trapper_trap_b`
- 사건: 조우 `av_grove`

### 길가 사당

`shrine` · 구역 · `data/maps/ashbrook_vale.json:867`

- 사람: [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md) (`wn_shrine`); [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) (`wn_shrine`); [브루나 오스케](../03_NPC_Database/bruna.md) (꺼짐(`bruna_at_march`)); [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) 6명 (`bruna_fight_together` 그리고 꺼짐(`bruna_recruited`))
- 살펴볼 것: 글자가 있는 디딤돌(판정 없음), 장례 기록장(판정 없음)
- 물체·장치: 쏟아지는 통 3개(`shrine_lamp_a`, `shrine_lamp_b`, `shrine_lamp_c`)

### 매바위 고원

`hawk_rock` · 구역 · `data/maps/ashbrook_vale.json:868`

- 살펴볼 것: 돌무지(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`hawk_cache`)

### 거미 굴

`spider_den` · 층·지하·굴 · 어두움 · `data/maps/ashbrook_vale.json:1792`

- 살펴볼 것: 거미줄에 싸인 사람(조사 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`den_egg_cache`); 떨어뜨릴 수 있는 물체 1개(`den_cocoon`)
- 함정: `den_web_snare`
- 드나드는 길: 거미 굴로 들어가기; 탑 밑 굴로 내려가기 🔒

### 농가 지하실

`farm_cellar` · 층·지하·굴 · 어두움 · `data/maps/ashbrook_vale.json:1352`

- 사람: [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md) (`wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`))
- 살펴볼 것: 지하실 버섯(자연 DC 11)
- 물체·장치: 상자·담긴 물건 1개(`cellar_shelf`)
- 드나드는 길: 지하실로 내려가기

### 위니의 집

`red_door_house` · 건물 1층 · `data/maps/ashbrook_vale.json:4`

도면 메모: 위니의 집 — 식탁(쪽지)과 할아버지 방(빨간 페인트)

- 사람: [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) (`wn_latched`)
- 살펴볼 것: 할아버지 방(역사 DC 8)

### 그 밖의 자리

`_outside` · 나머지

- 사람: [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md); [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md); [맨발의 농부](../03_NPC_Database/felik.md) (꺼짐(`bt_done`)); [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md) (꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`)); [이세른 몰라스](../03_NPC_Database/isern.md) (꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`)); [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md)
- 살펴볼 것: 멀리서 나는 개 소리(감지 DC 9), 국경 표석(역사 DC 12), 농가 울타리의 고임돌(판정 없음), 다리 옆 빨랫돌(판정 없음), 기울어진 이정표(역사 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`overlook_cache`)
- 함정: `switchback_rockfall`
- 드나드는 길: 거미 굴로 들어가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [까치](../03_NPC_Database/ashbrook_vale__magpie_mother.md) | 구역 밖 | 9,50 | magpie | 항상 | [sq_magpie](../04_Dialogue_Database/sq_magpie.md) | `564` |
| [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md) | 구역 밖 | 6,58 | goblin_child | 항상 | [sq_midge](../04_Dialogue_Database/sq_midge.md) | `575` |
| [맨발의 농부](../03_NPC_Database/felik.md) | 구역 밖 | 56,101 | farmer | 꺼짐(`bt_done`) | [sq_felik](../04_Dialogue_Database/sq_felik.md) | `586` |
| [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md) | 길가 사당 | 62,111 | red_door | `wn_shrine` | [sq_bean](../04_Dialogue_Database/sq_bean.md) | `598` |
| [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md) | 빨간 문 집 | 49,84 | red_door | 꺼짐(`wn_shrine`) | [sq_bean](../04_Dialogue_Database/sq_bean.md) | `610` |
| [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md) | 빨간 문 집 | 43,84 | red_door | `wn_mother` 그리고 `wn_done` | [sq_mariel](../04_Dialogue_Database/sq_mariel.md) | `622` |
| [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md) | 농가 지하실 | 222,59 | red_door | `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`) | [sq_mariel](../04_Dialogue_Database/sq_mariel.md) | `634` |
| [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) | 길가 사당 | 63,110 | red_door | `wn_shrine` | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | `646` |
| [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) | 위니의 집 | 47,80 | red_door | `wn_latched` | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | `658` |
| [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) | 빨간 문 집 | 45,83 | red_door | `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`) | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | `670` |
| [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md) | 구역 밖 | 66,88 | red_door | 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`) | [sq_winny](../04_Dialogue_Database/sq_winny.md) | `682` |
| [토르방 하르크](../03_NPC_Database/torvan.md) | 골짜기 남쪽 길목 | 79,125 | hark | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) | `701` |
| [이세른 몰라스](../03_NPC_Database/isern.md) | 구역 밖 | 75,90 | — | 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`) | [recruit_isern](../04_Dialogue_Database/recruit_isern.md) | `713` |
| [쓰러진 상인 하몬](../03_NPC_Database/hamon.md) | 골짜기 남쪽 길목 | 82,128 | — | 항상 | [dying_merchant](../04_Dialogue_Database/dying_merchant.md) | `735` |
| [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md) | 불탄 농가 | 22,112 | settled_goblins | `goblins_resettled` | [st_settler_a](../04_Dialogue_Database/st_settler_a.md) | `737` |
| [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_b.md) | 불탄 농가 | 24,114 | settled_goblins | `goblins_resettled` | [st_settler_b](../04_Dialogue_Database/st_settler_b.md) | `738` |
| [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md) | 불탄 농가 | 36,110 | settled_goblins | `goblins_resettled` | [st_settler_c](../04_Dialogue_Database/st_settler_c.md) | `739` |
| [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md) | 구역 밖 | 44,88 | vartan | 항상 | [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) | `749` |
| [티스 마르로우](../03_NPC_Database/tis.md) | 다리 통행소 | 76,75 | — | 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) | [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | `751` |
| [브루나 오스케](../03_NPC_Database/bruna.md) | 길가 사당 | 64,112 | olune_shrine | 꺼짐(`bruna_at_march`) | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) | `762` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 매가 도는 바위 | 붉은매 (`blood_hawk`) | 3 | 항상 | — | `545` |
| 매가 도는 바위 | 큰수리 (`giant_eagle`) | 1 | 항상 | — | `548` |
| 윙윙거리는 덤불 | 큰지네 (`giant_centipede`) | 2 | 항상 | — | `549` |
| 윙윙거리는 덤불 | 큰말벌 (`giant_wasp`) | 2 | 항상 | — | `551` |
| 밀렵꾼 야영지 | 왈패 (`tough`) | 1 | 항상 | — | `553` |
| 밀렵꾼 야영지 | 척후 (`scout`) | 2 | 항상 | — | `554` |
| 멧돼지 진창 | 큰멧돼지 (`giant_boar`) | 1 | 항상 | — | `556` |
| 벌통을 엎은 곰 | 흑곰 (`black_bear`) | 2 | 항상 | — | `557` |
| 코볼트 굴 앞 | 코볼트 전사 (`kobold_warrior`) | 4 | 항상 | — | `559` |
| 불탄 농가 | 늑대 (`wolf`) | 2 | 항상 | 순찰 | `699` |
| 골짜기 남쪽 길목 | [회색귀 두목 그루샥](../03_NPC_Database/grushak.md) (`goblin_boss`) | 1 | 항상 | HP 50%에 물러남 | `723` |
| 골짜기 남쪽 길목 | 고블린 졸개 (`goblin_minion`) | 3 | 항상 | — | `732` |
| 다리 통행소 | [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md) (`bandit`) | 1 | 항상 | — | `740` |
| 다리 통행소 | 산적 칼잡이 (`bandit`) | 1 | 항상 | — | `741` |
| 고블린 움푹 땅 | [이야기꾼 니브](../03_NPC_Database/hollow_boss.md) (`goblin_boss`) | 1 | 항상 | — | `742` |
| 고블린 움푹 땅 | 고블린 검사 (`goblin_warrior`) | 2 | 항상 | — | `743` |
| 무너진 감시탑 | [두목 하르트 벤](../03_NPC_Database/tower_captain.md) (`bandit_captain`) | 1 | 항상 | — | `745` |
| 무너진 감시탑 | 산적 칼잡이 (`bandit`) | 1 | 항상 | 순찰 | `746` |
| 거미 숲 | 거대 거미 (`giant_spider`) | 2 | 항상 | — | `747` |
| 길가 사당 | [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) (`zombie`) | 3 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `773` |
| 길가 사당 | [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) (`skeleton`) | 1 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `782` |
| 골짜기 남쪽 길목 | [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) (`zombie`) | 1 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `800` |
| 골짜기 남쪽 길목 | [일어선 피난민](../03_NPC_Database/_groups.md#ashbrook_valeshrine_dead_a) (`skeleton`) | 1 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `809` |

### 조우 덧붙임(증원·정예·전리품)

**av_farm** 구역 「불탄 농가」 `data/content/encounters.json:5`

- 3라운드 증원(난이도 normal 이상, 파티가 3명 이상): 늑대 ×1 — 예고 「담 너머에서 늑대가 길게 웁니다. 무리가 더 있는 모양입니다」 → 「늑대 한 마리가 더 밭을 가로질러 옵니다」
- 4라운드 증원(난이도 hard 이상, 파티가 3명 이상): 늑대 ×1 — 예고 「담 너머에서 늑대가 길게 웁니다. 무리가 더 있는 모양입니다」 → 「무리의 마지막 늑대가 담을 넘어옵니다」

**av_toll** 구역 「다리 통행소」 `data/content/encounters.json:11`

- 2라운드 증원(난이도 normal 이상, `toll_boss`가 살아 있으면, 파티가 2명 이상): 산적 칼잡이 ×1 — 예고 「산적 하나가 뿔피리를 붑니다. 그자를 쓰러뜨리지 않으면 다리 건너에서 더 옵니다」 → 「순찰 돌던 산적이 뛰어 돌아옵니다」
- 3라운드 증원(난이도 normal 이상, `toll_boss`가 살아 있으면, 파티가 3명 이상): 산적 쇠뇌잡이 ×1 — 예고 「산적 하나가 뿔피리를 붑니다. 그자를 쓰러뜨리지 않으면 다리 건너에서 더 옵니다」 → 「다리 건너에서 산적이 달려옵니다」
- 3라운드 증원(난이도 hard 이상, `toll_boss`가 살아 있으면, 파티가 3명 이상): 산적 칼잡이 ×1 — 예고 「산적 하나가 뿔피리를 붑니다. 그자를 쓰러뜨리지 않으면 다리 건너에서 더 옵니다」 → 「망을 보던 산적도 뒤따라옵니다」
- 전리품: [나그네의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#wayfarers_ring) — `toll_boss`가 지님

**av_hollow** 구역 「고블린 움푹 땅」 `data/content/encounters.json:18`

- 3라운드 증원(난이도 normal 이상, `hollow_boss`가 살아 있으면, 파티가 4명 이상): 고블린 검사 ×1 — 예고 「고블린 두목이 냄비 뚜껑을 두드립니다. 두목을 쓰러뜨리지 않으면 숨은 고블린이 더 나옵니다」 → 「움푹 꺼진 땅 뒤에서 고블린이 기어 나옵니다」
- 3라운드 증원(난이도 hard 이상, `hollow_boss`가 살아 있으면, 파티가 4명 이상): 고블린 궁수 ×1 — 예고 「고블린 두목이 냄비 뚜껑을 두드립니다. 두목을 쓰러뜨리지 않으면 숨은 고블린이 더 나옵니다」 → 「숨어 있던 고블린이 하나 더 뛰어듭니다」
- 전리품: [가시덤불 사수의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_bramble_archer) — `hollow_boss`가 지님

**av_tower** 구역 「무너진 감시탑」 `data/content/encounters.json:25`

- 2라운드 증원(난이도 normal 이상, `tower_captain`가 살아 있으면, 파티가 4명 이상): 산적 쇠뇌잡이 ×1 — 예고 「산적 두목이 탑에 대고 다 나오라고 고함칩니다. 두목이 서 있는 한 안에서 더 나옵니다」 → 「탑 안에서 산적 하나가 뛰어나옵니다」
- 전리품: [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) — `tower_captain`가 지님

**av_grove** 구역 「거미 숲」 `data/content/encounters.json:31`

- 3라운드 증원(난이도 normal 이상, 파티가 3명 이상): 거대 거미 ×1 — 예고 「멀리서부터 거미줄이 떨려 옵니다」 → 「나무 위에서 거미가 내려옵니다」
- 3라운드 증원(난이도 hard 이상, 파티가 3명 이상): 거대 거미 ×1 — 예고 「멀리서부터 거미줄이 떨려 옵니다」 → 「거미가 한 마리 더 내려옵니다」

**av_kobolds** 구역 「코볼트 굴 앞」 `data/content/regions/wild_encounters.json:5`


**av_bears** 구역 「벌통을 엎은 곰」 `data/content/regions/wild_more_encounters.json:17`


**av_boar** 구역 「멧돼지 진창」 `data/content/regions/wild_more_encounters.json:23`


**av_poachers** 구역 「밀렵꾼 야영지」 `data/content/regions/wild_more_encounters.json:29`


**av_nest** 구역 「윙윙거리는 덤불」 `data/content/regions/wild_more_encounters.json:35`


**av_hawks** 구역 「매가 도는 바위」 `data/content/regions/wild_more_encounters.json:41`


전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 매가 도는 바위(`av_hawks`), 윙윙거리는 덤불(`av_nest`), 밀렵꾼 야영지(`av_poachers`), 멧돼지 진창(`av_boar`), 벌통을 엎은 곰(`av_bears`), 코볼트 굴 앞(`av_kobolds`), 골짜기 남쪽 길목(`south_road`), 불탄 농가(`farm`), 다리 통행소(`toll`), 고블린 움푹 땅(`hollow`), 무너진 감시탑(`tower`), 거미 숲(`grove`), 길가 사당(`shrine`)

## 살펴보기

**반짝이는 것들** `av_hawks_sign` — 생존 DC 10 · 칸 111,52 · 매가 도는 바위 · `data/maps/ashbrook_vale.json:1137`

- 성공: 단추, 숟가락, 유리알. 새들이 물어다 모은 것입니다. 결혼반지도 하나 있는데, 손가락뼈에 끼워져 있습니다.
- 실패: 새똥으로 하얗게 된 바위입니다.

**종이 같은 둥지** `av_nest_sign` — 생존 DC 10 · 칸 82,96 · 윙윙거리는 덤불 · `data/maps/ashbrook_vale.json:1138`

- 성공: 말벌이 씹어 만든 종이에 글자가 남아 있습니다. 누군가의 일기장을 씹어 지은 집입니다. 「…오늘도 답장이 없…」
- 실패: 커다란 말벌 집입니다. 가까이 가고 싶지 않습니다.

**걸어 둔 가죽들** `av_poachers_sign` — 생존 DC 10 · 칸 112,93 · 밀렵꾼 야영지 · `data/maps/ashbrook_vale.json:1139`

- 성공: 늑대 가죽 사이에 개 목줄이 하나 걸려 있습니다. 이름표에 「누룽지」라고 새겨져 있습니다.
- 실패: 가죽 여러 장이 마르고 있습니다.

**껍질이 벗겨진 떡갈나무** `av_boar_sign` — 생존 DC 10 · 칸 139,30 · 멧돼지 진창 · `data/maps/ashbrook_vale.json:1140`

- 성공: 허리 높이까지 껍질이 없습니다. 멧돼지가 등을 비빈 자리입니다. 부러진 사냥창 날 하나가 나무에 박힌 채 녹슬었습니다.
- 실패: 껍질이 벗겨진 나무입니다.

**엎어진 벌통** `av_bears_sign` — 생존 DC 10 · 칸 140,102 · 벌통을 엎은 곰 · `data/maps/ashbrook_vale.json:1141`

- 성공: 벌통 바닥에 숯으로 적은 글이 있습니다. 「브렌네 벌. 훔치면 안다.」 곰은 글을 못 읽습니다.
- 실패: 벌통이 엎어져 있습니다. 벌은 다 떠났습니다.

**파다 만 굴** `av_kobolds_sign` — 생존 DC 10 · 칸 131,121 · 코볼트 굴 앞 · `data/maps/ashbrook_vale.json:1142`

- 성공: 삽날 자국이 촘촘합니다. 굴은 세 뼘쯤 들어가다 바위에 막혔고, 바위 위에는 작은 손바닥들이 분풀이하듯 찍혀 있습니다.
- 실패: 삽이 아니라 손으로 판 데가 더 많습니다. 굴은 얼마 못 가 바위에 막혀 있습니다.

**할아버지 방** `haslow_room` — 역사 DC 8 · 칸 48,79 · 위니의 집 · `data/maps/ashbrook_vale.json:1144`

- 성공: 벽에 간판 밑그림이 가득합니다. 빵집, 대장간, 배 만드는 집. 책상 위에는 편지 한 장이 놓여 있습니다. 칼레단의 술집에서 온 주문서입니다. '간판 하나. 이름은 마지막 잔. 큰 해넘이제 전까지.' 침대는 아주 오래전에 정리된 그대로입니다.
- 실패: 벽에 간판 밑그림이 가득합니다. 침대는 아주 오래전에 정리된 그대로입니다.

**빨간 문** `red_door_look` — 조사 DC 10 · 칸 46,83 · 빨간 문 집 · `data/maps/ashbrook_vale.json:1159`

- 성공: 빨간 칠이 세 겹입니다. 맨 밑의 칠은 붓질이 곧고, 위의 두 겹은 점점 솜씨가 나아집니다. 문 아래쪽에는 손바닥만 한 높이에 아주 작은 손자국이 하나 찍혀 있습니다.
- 실패: 문을 빨갛게 칠해 놓았습니다. 여러 번 덧칠한 것 같습니다. 이 근처에서 이렇게 눈에 띄는 것은 이 문뿐입니다.

**멀리서 나는 개 소리** `bean_barking` — 감지 DC 9 · 칸 58,86 · 구역 밖 · `data/maps/ashbrook_vale.json:1176`

- 성공: 서쪽 개울가에서 개가 짖습니다. 짖고, 멈추고, 다시 짖습니다. 누군가 대답해 주기를 기다리는 것처럼 들립니다. 오솔길 끝에 빨간 것이 하나 보입니다.
- 실패: 어디선가 개가 짖고 있습니다. 물소리가 섞여서 방향을 잡기 어렵습니다.

**마차에 꽂힌 쪽지** `hamon_note` — 판정 없음 · 칸 83,129 · 골짜기 남쪽 길목 · `data/maps/ashbrook_vale.json:1191`

- 성공: 마차 옆구리에 쪽지가 한 장 꽂혀 있습니다. 「잿개울 사당 사제에게 약값 외상 남음 — 하몬」 — 켜지는 태그 [`heard_ashbrook_healer`](../10_World_State_and_Flags/flags_ghij.md#heard_ashbrook_healer)
- 실패: 마차에 꽂힌 쪽지가 빗물에 번져 「잿개울」과 「외상」만 읽힙니다.

**쓰러진 행렬** `caravan_wreck` — 의학 DC 10 · 칸 76,130 · 골짜기 남쪽 길목 · `data/maps/ashbrook_vale.json:1202`

- 성공: 죽은 이들의 손등에도 당신과 같은 반원이 있습니다. 낙인이 있는 사람만 쓰러진 뒤에도 숨이 붙어 있었습니다. 고블린의 칼에 [red]숨이 끊기기 전까지는[/red] 말입니다.
- 실패: 시신들이 하나같이 손등을 움켜쥐고 있습니다. 당신이 손가락을 떼어 보려 해도 이미 뻣뻣하게 굳었습니다.

**행렬 짐 더미** `caravan_packs` — 조사 DC 5 · 칸 74,128 · 골짜기 남쪽 길목 · `data/maps/ashbrook_vale.json:1219`

- 성공: 식량은 다 털렸는데, 고블린도 안 가져간 작은 나무 말이 하나 남아 있습니다. 다리 하나는 아직 깎다 만 나무토막입니다. 바닥에는 서툰 글씨로 '리네'라고 새겨져 있네요. — 켜지는 태그 [`found_wooden_horse`](../10_World_State_and_Flags/flags_def.md#found_wooden_horse)
- 실패: 찢어진 짐 자루들인데 식량은 부스러기까지 털렸습니다. 자루 하나에서 딱딱한 것이 만져집니다. 아무래도 장작 토막 같습니다.

**발자국** `road_tracks` — 생존 DC 12 · 칸 73,124 · 골짜기 남쪽 길목 · `data/maps/ashbrook_vale.json:1240`

- 성공: 고블린 넷이 숲에서 나와 북쪽 길을 막고 섰습니다. 한 놈은 동쪽 덤불로 들어가서 나오지 않았습니다. 서쪽 나무 그늘로 돌면 눈에 덜 띄겠습니다. — 켜지는 태그 [`knows_brush_goblin`](../10_World_State_and_Flags/flags_klmn.md#knows_brush_goblin)
- 실패: 고블린 발자국이 잔뜩 엉켜 있어서, 몇인지 세다가 번번이 놓칩니다.

**국경 표석** `border_stone` — 역사 DC 12 · 칸 76,91 · 구역 밖 · `data/maps/ashbrook_vale.json:1256`

- 성공: 옛 순찰대가 세운 표석입니다. 「일곱째 순찰. 해 기우는 쪽을 지켜라. ─── ─── ───」 그 아래 석 줄은 누가 글자째 떼어 갔습니다. 떼어 낸 자리의 정 자국이 아직 하얗습니다. 끝에는 반원 하나와 그 아래 줄 다섯이 덧새겨져 있습니다. — 켜지는 태그 [`border_stone_read`](../10_World_State_and_Flags/flags_abc.md#border_stone_read)
- 실패: 오래된 순찰 기록인데 닳아서 읽기가 어렵습니다. 아래쪽 석 줄은 아예 떼어 낸 것처럼 우묵합니다.

**글자가 있는 디딤돌** `isern_line_a` — 판정 없음 · 칸 63,109 · 길가 사당 · `data/maps/ashbrook_vale.json:1277`

- 성공: 사당 문턱에 깐 돌 하나가 뒤집혀 놓였습니다. 모서리를 들어 보니 안쪽에 글자가 있습니다. 「저녁이 오면 문을 닫고」 — 켜지는 태그 [`isern_line_shrine`](../10_World_State_and_Flags/flags_ghij.md#isern_line_shrine)
- 실패: 사당 문턱에 깐 돌입니다.

**농가 울타리의 고임돌** `isern_line_b` — 판정 없음 · 칸 56,101 · 구역 밖 · `data/maps/ashbrook_vale.json:1291`

- 성공: 울타리 기둥을 괴어 둔 돌에 이끼가 끼어 있습니다. 문질러 보니 글자가 나옵니다. 「종이 울리면 열어라」 — 켜지는 태그 [`isern_line_farm`](../10_World_State_and_Flags/flags_ghij.md#isern_line_farm)
- 실패: 울타리 기둥을 괸 돌입니다.

**다리 옆 빨랫돌** `isern_line_c` — 판정 없음 · 칸 73,86 · 구역 밖 · `data/maps/ashbrook_vale.json:1305`

- 성공: 물가의 빨랫돌이 유난히 반듯합니다. 물을 끼얹자 닳은 글자가 도드라집니다. 「닫는 손은 안쪽에 남는다」 — 켜지는 태그 [`isern_line_bridge`](../10_World_State_and_Flags/flags_ghij.md#isern_line_bridge)
- 실패: 물가에 놓인 빨랫돌입니다.

**머리 없는 석상** `tower_statue` — 역사 DC 12 · 칸 77,27 · 무너진 감시탑 · `data/maps/ashbrook_vale.json:1319`

- 성공: 머리는 없어졌지만, 옛 골짜기 수비대를 기리는 석상입니다. 받침에 「뒤쪽 바위에 사다리를 걸었다」고 새겨져 있습니다. — 배경 목표 `decipher_text`
- 실패: 받침의 글은 이끼가 다 파먹고 「뒤쪽」이라는 한마디만 남았습니다. 그래도 뒤로 돌아가 볼 까닭은 되겠군요.

**식은 잿더미** `farm_ashes` — 생존 DC 11 · 칸 30,112 · 불탄 농가 · `data/maps/ashbrook_vale.json:1337`

- 성공: 잿더미 위로 늑대 발자국이 지나갔습니다. 북쪽 강가에서 내려왔고, 두 마리입니다.
- 실패: 재가 한쪽으로 쓸려 있습니다. 바람이 그랬는지 발이 그랬는지, 비가 한 번 지나간 뒤라 가려낼 수가 없습니다.

**농가 지하실 입구** `farm_cellar` — 생존 DC 10 · 칸 22,100 · 불탄 농가 · `data/maps/ashbrook_vale.json:1352`

- 성공: 지하실에서 서늘하고 축축한 공기가 올라옵니다. 안을 들여다보니 버섯이 저절로 자라고 있군요. — 켜지는 태그 [`farm_cellar_known`](../10_World_State_and_Flags/flags_def.md#farm_cellar_known)
- 실패: 지하실 안은 어둡고 눅눅합니다. 흙냄새 사이로 먹을 만한 냄새가 섞여 있는데, 무엇인지는 내려가 봐야 알겠습니다.

**늑대 시체** `dusk_wolf_corpse` — 자연 DC 12 · 칸 128,52 · 거미 숲 · `data/maps/ashbrook_vale.json:1370`

- 성공: 늑대의 털끝이 호박빛으로 굳어 있습니다. 쓰러진 지 오래인데도 썩은 데가 없습니다. 해는 움직이지 않는데, 그림자가 몸보다 한 뼘 더 깁니다. — 켜지는 태그 [`saw_dusk_wolf`](../10_World_State_and_Flags/flags_stuv.md#saw_dusk_wolf)
- 실패: 죽은 늑대인데 파리 한 마리 붙지 않았고 냄새도 없습니다. 옆에 서 있으면 자꾸 발밑으로 눈이 갑니다.

**장례 기록장** `shrine_register` — 판정 없음 · 칸 66,112 · 길가 사당 · `data/maps/ashbrook_vale.json:1391`

- 성공: 사당에서 묻은 사람들을 적은 기록장입니다. 「[letter]…올해 묻은 이: 열하나. 그중 넷은 손등에 잿빛 반원. 경계 쪽 사람들은 이걸 '저녁 손자국'이라 부른다. 고칠 줄 아는 이는 없다. 서쪽 흰 천막의 수사들이 고친다고들 하는데, 거긴 돌아온 사람이 없다. — B. O.[/letter]」 — 켜지는 태그 [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint)
- 실패: 이 사당의 사제가 묻은 이의 이름과 날짜를 적어 둔 것입니다. 뒤로 갈수록 같은 말이 되풀이되는데, 하필 그 자리마다 촛농이 덮여 있습니다.

**능선 끝 바위** `hollow_boulder_look` — 감지 DC 11 · 칸 27,28 · 고블린 움푹 땅 · `data/maps/ashbrook_vale.json:1410`

- 성공: 고블린들이 '손님맞이'로 쌓아 둔 바위인데, 쐐기가 제 야영지 쪽을 보고 박혀 있습니다. 이게 내려가면 모닥불까지 굴러가겠네요.
- 실패: 고블린들이 능선 위에 큰 바위를 올려 두었습니다. 길을 막으려던 것 같은데, 놓은 자리가 영 엉뚱합니다.

**꺼진 마루** `tower_undercroft_look` — 감지 DC 12 · 칸 85,26 · 무너진 감시탑 · `data/maps/ashbrook_vale.json:1430`

- 성공: 돌바닥 사이로 마루가 내려앉아 있습니다. 밑은 비어 있습니다. 옛 수비대가 쓰던 지하입니다. 한 사람이면 몰라도 둘이 올라서면 버티지 못할 겁니다.
- 실패: 당신이 디디자 마루가 발밑에서 조금 가라앉습니다. 한 발 물러서니 천천히 도로 올라오는군요.

**통행세 판** `toll_board` — 감지 DC 0 · 칸 70,77 · 다리 통행소 · `data/maps/ashbrook_vale.json:1445`

- 성공: 판에 「다리 하나 — 은화 다섯. 짐수레 — 열. 군말 — 스물.」이라고 적혀 있습니다. 그 아래에는 누가 「강 하류에 여울 있음.」이라고 긁어 놓았네요. 판 뒤쪽에는 외상 장부가 있습니다. 「[letter]돈 없음, 신발로 받음: 메르타. 콜. 하니. 늙은 도브. 윈. 윈 동생.[/letter]」 여섯 사람 모두 사당 쪽으로 간 것으로 되어 있습니다. — 켜지는 태그 [`bruna_names_found`](../10_World_State_and_Flags/flags_abc.md#bruna_names_found)
- 실패: 통행세를 적어 둔 판입니다. 맨 밑에 누가 칼끝으로 뭔가 긁어 놓았는데, 또 누가 그걸 문질러 지우려 했군요.

**덫꾼 표시** `trapper_mark` — 생존 DC 12 · 칸 124,59 · 거미 숲 · `data/maps/ashbrook_vale.json:1466`

- 성공: 나무껍질에 칼집이 셋 나 있습니다. 근처에 곰덫을 묻어 두었다는 덫꾼들의 표시입니다. 숲으로 들어가는 길 양옆을 조심하는 게 좋겠습니다.
- 실패: 나무껍질에 칼집이 나 있는데, 껍질을 벗기려던 자국은 아닙니다. 아무래도 아는 사람만 읽으라고 낸 표시 같습니다.

**거미줄에 싸인 사람** `den_victim` — 조사 DC 12 · 칸 226,34 · 거미 굴 · `data/maps/ashbrook_vale.json:1486`

- 성공: 허리춤 칼집에 금이 셋 새겨진 것을 보니, 숲 어귀에 표시를 남긴 그 덫꾼입니다. 품에서 쪽지가 나옵니다. 안쪽 굴에 짐을 숨겨 두었다는군요.
- 실패: 누군가 거미줄에 단단히 싸여 있습니다. 허리춤에 종이 귀퉁이가 나와 있는데, 거미줄이 자꾸 들러붙어 당신의 손이 닿지 않습니다.

**지하실 버섯** `cellar_mushrooms` — 자연 DC 11 · 칸 214,61 · 농가 지하실 · `data/maps/ashbrook_vale.json:1506`

- 성공: 먹을 수 있는 갓버섯입니다. 그런데 불이 난 뒤에도 누군가 여기서 버섯을 따 갔습니다. 작은 발자국을 보니 고블린입니다.
- 실패: 축축한 흙에 버섯이 돋아 있는데, 몇 군데는 밑동만 남았습니다. 벌레라면 이렇게 깨끗이 먹지 않습니다.

**다리 위의 집** `toll_loot` — 조사 DC 10 · 칸 72,83 · 다리 통행소 · `data/maps/ashbrook_vale.json:1526`

- 성공: 다리를 지나려면 저 집 밑으로 가야 합니다. 처마에 국자와 말편자, 아이 신발이 매달려 있습니다. 하나마다 값을 적은 꼬리표가 붙었습니다. 다 통행세만큼입니다.
- 실패: 다리를 건너려면 저 집 밑을 지나야 합니다. 처마에 잡동사니가 주렁주렁 매달렸는데, 장사하는 집 같지는 않습니다.

**갈비뼈 집** `rib_hall_look` — 자연 DC 12 · 칸 33,41 · 고블린 움푹 땅 · `data/maps/ashbrook_vale.json:1546`

- 성공: 이 집의 기둥은 산만 한 짐승의 갈비뼈입니다. 고블린이 잡은 게 아니라, 저녁이 처음 내려온 날 골짜기를 건너다 그대로 누운 짐승입니다. 그 안에 고블린들이 살고, 걸어 놓은 천은 모두 잿개울 사람들의 이불입니다.
- 실패: 기둥인 줄 알았더니 뼈입니다. 바닥부터 지붕까지 전부 한 마리네요. 이만한 짐승이 왜 여기 누웠는지는 짐작이 가지 않습니다.

**기울어진 이정표** `bellhollow_sign` — 역사 DC 8 · 칸 16,84 · 구역 밖 · `data/maps/ashbrook_vale.json:1566`

- 성공: 이정표에 「종골 — 저녁 종 짓는 곳.」이라고 적혀 있고, 그 밑에 누가 칼로 「세지 마라.」라고 덧새겼습니다. 상류에서 물을 타고 [wave]낮은 소리[/wave]가 한 번 들려옵니다. 한참 뒤에 또 한 번 들립니다. — 켜지는 태그 [`db_heard_road`](../10_World_State_and_Flags/flags_def.md#db_heard_road)
- 실패: 「종골」 두 글자는 남았는데, 그 밑에 새긴 칼자국은 이끼에 먹혔습니다. 개울물은 이정표가 가리키는 쪽에서 내려옵니다.

**돌무지** `hawk_cairn` — 생존 DC 10 · 칸 117,20 · 매바위 고원 · `data/maps/ashbrook_vale.json:1587`

- 성공: 돌 밑에 끈이 여럿 묶여 있습니다. 색이 바랜 것부터 아직 푸른 것까지, 해마다 하나씩입니다. 올해 끈은 없습니다.
- 실패: 누가 쌓은 돌무지입니다. 바람에 끈이 흔들립니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `av_hawks_crate` | 상자·담긴 물건 | 매가 도는 바위 | 119,52 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×15, [깃털 낙하 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_feather_fall) ×1<br>내구 8 · AC 15 | `871` |
| `av_nest_crate` | 상자·담긴 물건 | 윙윙거리는 덤불 | 90,96 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×13, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1, [간단한 독소](../07_Item_and_Equipment_Database/item_gear.md#simple_toxin) ×1<br>내구 8 · AC 15 | `872` |
| `av_poachers_chest` | 상자·담긴 물건(잠김) | 밀렵꾼 야영지 | 120,93 | 잠김 DC 10<br>안에 든 것: [미늘 화살](../07_Item_and_Equipment_Database/item_gear.md#barbed_arrow) ×3, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×32, [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) ×1, [생 스테이크](../07_Item_and_Equipment_Database/item_food.md#raw_steak) ×2<br>내구 12 · AC 15 | `873` |
| `av_boar_crate` | 상자·담긴 물건 | 멧돼지 진창 | 147,30 | 안에 든 것: [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) ×2, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×16, [돼지 등심](../07_Item_and_Equipment_Database/item_food.md#pork_loin) ×1<br>내구 8 · AC 15 | `874` |
| `av_bears_crate` | 상자·담긴 물건 | 벌통을 엎은 곰 | 148,102 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×14, [벌집 꿀](../07_Item_and_Equipment_Database/item_food.md#honeycomb) ×3, [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear) ×1<br>내구 8 · AC 15 | `875` |
| `av_kobolds_crate` | 상자·담긴 물건 | 코볼트 굴 앞 | 134,120 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×18, [생가죽 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#hide_armor) ×1, [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) ×1, [주문 두루마리: 불타는 손길](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_burning_hands) ×1<br>내구 8 · AC 15 | `876` |
| `wagon_chest` | 상자·담긴 물건(잠김) | 골짜기 남쪽 길목 | 84,125 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×50, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×4, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `879` |
| `oil_barrel` | 쏟아지는 통 | 골짜기 남쪽 길목 | 74,126 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `889` |
| `shrine_lamp_a` | 쏟아지는 통 | 길가 사당 | 77,107 | 쏟아지는 표면: 화염 반경 1칸<br>내구 2 · AC 13 | `890` |
| `shrine_lamp_b` | 쏟아지는 통 | 길가 사당 | 77,112 | 쏟아지는 표면: 화염 반경 1칸<br>내구 2 · AC 13 | `891` |
| `shrine_lamp_c` | 쏟아지는 통 | 길가 사당 | 73,109 | 쏟아지는 표면: 화염 반경 1칸<br>내구 2 · AC 13 | `892` |
| `farm_crate` | 상자·담긴 물건 | 불탄 농가 | 20,104 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 8 · AC 15 | `893` |
| `oil_barrel` | 쏟아지는 통 | 불탄 농가 | 34,112 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `889` |
| `toll_chest` | 상자·담긴 물건(잠김) | 다리 통행소 | 86,66 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `897` |
| `oil_barrel` | 쏟아지는 통 | 다리 통행소 | 63,71 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `889` |
| `hollow_stash` | 상자·담긴 물건 | 고블린 움푹 땅 | 40,42 | 안에 든 것: [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×30, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 12 · AC 15 | `910` |
| `oil_barrel` | 쏟아지는 통 | 고블린 움푹 땅 | 32,44 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `889` |
| `tower_chest` | 상자·담긴 물건(잠김) | 무너진 감시탑 | 88,20 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [쇼트소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#shortsword_plus_1) ×1<br>정해진 전리품: [망꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#lookouts_shield)<br>내구 12 · AC 15 | `922` |
| `lost_pack` | 상자·담긴 물건 | 거미 숲 | 141,56 | 안에 든 것: [보호의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#cloak_of_protection) ×1, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>내구 4 · AC 10 | `932` |
| `overlook_cache` | 상자·담긴 물건 | 구역 밖 | 129,100 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>정해진 전리품: [맑은 눈 반지](../07_Item_and_Equipment_Database/magic_accessories.md#clear_eye_ring)<br>내구 8 · AC 15 | `933` |
| `hollow_boulder` | 굴릴 수 있는 바위 | 고블린 움푹 땅 | 28,27 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 16칸)<br>내구 60 · AC 17 | `935` |
| `hollow_wedge` | 부수면 일이 생기는 물체 | 고블린 움푹 땅 | 28,26 | 부수면 → 굴러가는 바위 hollow_boulder<br>내구 6 · AC 12 | `944` |
| `hollow_keg` | 터지는 물체 | 고블린 움푹 땅 | 36,41 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `946` |
| `hollow_rocknet` | 떨어뜨릴 수 있는 물체 | 고블린 움푹 땅 | 33,48 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `957` |
| `tower_boulder` | 굴릴 수 있는 바위 | 무너진 감시탑 | 81,28 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `968` |
| `tower_wedge` | 부수면 일이 생기는 물체 | 무너진 감시탑 | 81,27 | 부수면 → 굴러가는 바위 tower_boulder<br>내구 6 · AC 12 | `977` |
| `undercroft_cache` | 상자·담긴 물건 | 무너진 감시탑 | 87,25 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×3, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>정해진 전리품: [고무의 전투판](../07_Item_and_Equipment_Database/magic_armor.md#rallying_warboard)<br>내구 4 · AC 10 | `978` |
| `toll_gate_load` | 떨어뜨릴 수 있는 물체 | 다리 통행소 | 73,75 | 부서지면 반경 1칸 2d8 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `980` |
| `toll_keg` | 터지는 물체 | 다리 통행소 | 80,67 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `991` |
| `toll_water` | 쏟아지는 통 | 다리 통행소 | 67,73 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `1001` |
| `farm_water_a` | 쏟아지는 통 | 불탄 농가 | 31,105 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `1002` |
| `farm_water_b` | 쏟아지는 통 | 불탄 농가 | 25,104 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `1003` |
| `farm_hayhoist` | 떨어뜨릴 수 있는 물체 | 불탄 농가 | 39,104 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `1005` |
| `grove_cocoon_a` | 떨어뜨릴 수 있는 물체 | 거미 숲 | 139,51 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `1016` |
| `grove_cocoon_b` | 떨어뜨릴 수 있는 물체 | 거미 숲 | 144,57 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `1027` |
| `trapper_oil` | 쏟아지는 통 | 거미 숲 | 125,57 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `1037` |
| `den_egg_cache` | 상자·담긴 물건 | 거미 굴 | 211,38 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×4, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>정해진 전리품: [조용한 손끝 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_quiet_fingers)<br>내구 4 · AC 10 | `1040` |
| `den_cocoon` | 떨어뜨릴 수 있는 물체 | 거미 굴 | 230,30 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 고치가 떨어졌다<br>내구 2 · AC 12 | `1050` |
| `cellar_shelf` | 상자·담긴 물건 | 농가 지하실 | 223,56 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×3, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `1059` |
| `hawk_cache` | 상자·담긴 물건 | 매바위 고원 | 127,12 | 안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×22, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `1060` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 거미 굴로 들어가기 | — | 굴 입구 | 구역 밖 143,40 | 거미 굴 213,11 | 항상 |
| 지하실로 내려가기 | — | hatch | 불탄 농가 23,100 | 농가 지하실 210,56 | 항상 |
| 탑 밑 굴로 내려가기 | 감시탑 대지로 올라가기 | hatch | 무너진 감시탑 91,22 | 거미 굴 210,33 | 이쪽 끝에서만 열 수 있음 → [`av_den_hatch`](../10_World_State_and_Flags/flags_abc.md#av_den_hatch)<br>막힌 쪽 글: 「돌 뚜껑이 꿈쩍도 하지 않습니다. 아래쪽에서 거미줄과 쐐기가 꽉 물고 있습니다.」<br>열릴 때: 「」 |

## 숨은 것과 함정

- 함정 `switchback_rockfall` 칸 74,42 — 발견 DC 14, 해체 DC 14, 내성 민첩 DC 13, 2d8 bludgeoning
- 함정 `grove_snare` 칸 128,58 — 발견 DC 13, 해체 DC 12, 내성 민첩 DC 12, 1d6 piercing
- 함정 `trapper_trap_a` 칸 131,64 — 발견 DC 14, 해체 DC 13, 내성 민첩 DC 13, 2d6 piercing
- 함정 `trapper_trap_b` 칸 146,66 — 발견 DC 14, 해체 DC 13, 내성 민첩 DC 13, 2d6 piercing
- 함정 `den_web_snare` 칸 221,19 — 발견 DC 13, 해체 DC 12, 내성 민첩 DC 12, 1d6 piercing
- 한쪽에서만 열리는 지름길: 탑 밑 굴로 내려가기
- 판정으로만 드러나는 단서: 마차에 꽂힌 쪽지(판정 없음) → `heard_ashbrook_healer`
- 판정으로만 드러나는 단서: 행렬 짐 더미(조사 DC 5) → `found_wooden_horse`
- 판정으로만 드러나는 단서: 발자국(생존 DC 12) → `knows_brush_goblin`
- 판정으로만 드러나는 단서: 국경 표석(역사 DC 12) → `border_stone_read`
- 판정으로만 드러나는 단서: 글자가 있는 디딤돌(판정 없음) → `isern_line_shrine`
- 판정으로만 드러나는 단서: 농가 울타리의 고임돌(판정 없음) → `isern_line_farm`
- 판정으로만 드러나는 단서: 다리 옆 빨랫돌(판정 없음) → `isern_line_bridge`
- 판정으로만 드러나는 단서: 농가 지하실 입구(생존 DC 10) → `farm_cellar_known`
- 판정으로만 드러나는 단서: 늑대 시체(자연 DC 12) → `saw_dusk_wolf`
- 판정으로만 드러나는 단서: 장례 기록장(판정 없음) → `knows_dusk_handprint`
- 판정으로만 드러나는 단서: 통행세 판(감지 DC 0) → `bruna_names_found`
- 판정으로만 드러나는 단서: 기울어진 이정표(역사 DC 8) → `db_heard_road`

## 상태 변화

| 언제 | 무엇 | 내용 | 원본 |
|---|---|---|---|
| 깃발이 켜지면 [`knows_wagon_chest`](../10_World_State_and_Flags/flags_klmn.md#knows_wagon_chest) | 지도 표시 | 식량 궤짝(잠김) {"object": "wagon_chest"} | `data/maps/ashbrook_vale.json:837` |
| 깃발이 켜지면 [`wagon_latch_known`](../10_World_State_and_Flags/flags_wxyz.md#wagon_latch_known) | 자물쇠 열림 | {"object": "wagon_chest"} | `data/maps/ashbrook_vale.json:838` |
| 깃발이 켜지면 [`knows_brush_goblin`](../10_World_State_and_Flags/flags_klmn.md#knows_brush_goblin) | 지도 표시 | 덤불에 숨은 고블린 {"spawn": "road_gob_c"} | `data/maps/ashbrook_vale.json:839` |

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `torvan_met` | 이야기 장면 `refugee_grave` 칸 [83, 102] |
| `torvan_graves_done` | 이야기 장면 `refugee_grave` 칸 [86, 102] |
| 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [75, 105] |
| `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [75, 105] |
| 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [78, 104] |
| `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [78, 104] |
| 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [81, 106] |
| `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [81, 106] |
| 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [75, 114] |
| `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [75, 114] |
| 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [78, 115] |
| `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [78, 115] |
| 꺼짐(`bruna_fight_together`) | 이야기 장면 `refugee_grave` 칸 [81, 113] |
| `bruna_fight_together` | 이야기 장면 `opened_grave` 칸 [81, 113] |
| `goblins_resettled` | 이야기 장면 `settled_in` 칸 [19, 116] |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`bruna_at_march`](../10_World_State_and_Flags/flags_abc.md#bruna_at_march) | 사라짐: 브루나 오스케 |
| [`bruna_fight_together`](../10_World_State_and_Flags/flags_abc.md#bruna_fight_together) | 나타남: 일어선 피난민 ×6 |
| [`bruna_recruited`](../10_World_State_and_Flags/flags_abc.md#bruna_recruited) | 사라짐: 일어선 피난민 ×6 |
| [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) | 사라짐: 맨발의 농부 |
| [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) | 나타남: 고블린 검사 ×3 |
| [`isern_at_wagon`](../10_World_State_and_Flags/flags_ghij.md#isern_at_wagon) | 사라짐: 이세른 몰라스 |
| [`isern_recruited`](../10_World_State_and_Flags/flags_ghij.md#isern_recruited) | 사라짐: 이세른 몰라스 |
| [`tis_at_march`](../10_World_State_and_Flags/flags_stuv.md#tis_at_march) | 사라짐: 티스 마르로우 |
| [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) | 사라짐: 티스 마르로우 |
| [`tis_recruited`](../10_World_State_and_Flags/flags_stuv.md#tis_recruited) | 사라짐: 티스 마르로우 |
| [`torvan_at_march`](../10_World_State_and_Flags/flags_stuv.md#torvan_at_march) | 사라짐: 토르방 하르크 |
| [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) | 사라짐: 토르방 하르크 |
| [`wn_alone`](../10_World_State_and_Flags/flags_wxyz.md#wn_alone) | 사라짐: 숨어 있는 여자; 사라짐: 길 잃은 아이 |
| [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) | 나타남: 마리엘; 사라짐: 숨어 있는 여자 |
| [`wn_latched`](../10_World_State_and_Flags/flags_wxyz.md#wn_latched) | 나타남: 위니; 사라짐: 위니 |
| [`wn_met`](../10_World_State_and_Flags/flags_wxyz.md#wn_met) | 나타남: 숨어 있는 여자 |
| [`wn_mother`](../10_World_State_and_Flags/flags_wxyz.md#wn_mother) | 나타남: 마리엘; 사라짐: 숨어 있는 여자 |
| [`wn_shrine`](../10_World_State_and_Flags/flags_wxyz.md#wn_shrine) | 나타남: 콩이; 사라짐: 콩이; 나타남: 위니; 사라짐: 위니 |
| [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) | 나타남: 위니; 사라짐: 길 잃은 아이 |

- 함께 싸우는 아군: 세력 `hark`, 구역 「south_road」, 조건 조건 없음(항상)
- 함께 싸우는 아군: 세력 `hark`, 구역 「길가 사당」, 조건 `bruna_fight_together`
- 함께 싸우는 아군: 세력 `olune_shrine`, 구역 「길가 사당」, 조건 `bruna_fight_together`
- 무너지는 바닥 1곳: `tower_undercroft`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md) | 의 산적 칼잡이에게 말 걸기(칸 73,72) |
| 대화 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md) | 자리·물건에 말 걸기(살펴보기):  세력 `vale_wolves` — (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger]) |
| 대화 | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md) | 자리·물건에 말 걸기(살펴보기):  세력 `grove_spiders` — `animals` |
| 대화 | [dead_caravan](../04_Dialogue_Database/dead_caravan.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `caravan_wreck` — `corpse` 그리고 꺼짐(`dead_caravan_done`) |
| 대화 | [dead_trapper](../04_Dialogue_Database/dead_trapper.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `den_victim` — `corpse` 그리고 꺼짐(`dead_trapper_done`) |
| 대화 | [dying_merchant](../04_Dialogue_Database/dying_merchant.md) | 의 산적 칼잡이에게 말 걸기(칸 82,128) |
| 대화 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md) | 의 고블린 두목에게 말 걸기(칸 78,120) |
| 대화 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) | 의 고블린 두목에게 말 걸기(칸 30,41) |
| 대화 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) | 의 브루나 오스케에게 말 걸기(칸 64,112) — 꺼짐(`bruna_at_march`) |
| 대화 | [recruit_isern](../04_Dialogue_Database/recruit_isern.md) | 의 이세른 몰라스에게 말 걸기(칸 75,90) — 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`) |
| 대화 | [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | 의 티스 마르로우에게 말 걸기(칸 76,75) — 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) |
| 대화 | [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) | 의 토르방 하르크에게 말 걸기(칸 79,125) — 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) |
| 대화 | [sq_bean](../04_Dialogue_Database/sq_bean.md) | 의 콩이에게 말 걸기(칸 62,111) — `wn_shrine`; 의 콩이에게 말 걸기(칸 49,84) — 꺼짐(`wn_shrine`) |
| 대화 | [sq_felik](../04_Dialogue_Database/sq_felik.md) | 의 맨발의 농부에게 말 걸기(칸 56,101) — 꺼짐(`bt_done`) |
| 대화 | [sq_magpie](../04_Dialogue_Database/sq_magpie.md) | 의 까치에게 말 걸기(칸 9,50) |
| 대화 | [sq_mariel](../04_Dialogue_Database/sq_mariel.md) | 의 마리엘에게 말 걸기(칸 43,84) — `wn_mother` 그리고 `wn_done`; 의 숨어 있는 여자에게 말 걸기(칸 222,59) — `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`) |
| 대화 | [sq_midge](../04_Dialogue_Database/sq_midge.md) | 의 꼬마 고블린 모기에게 말 걸기(칸 6,58) |
| 대화 | [sq_winny](../04_Dialogue_Database/sq_winny.md) | 의 길 잃은 아이에게 말 걸기(칸 66,88) — 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`) |
| 대화 | [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) | 의 위니에게 말 걸기(칸 63,110) — `wn_shrine`; 의 위니에게 말 걸기(칸 47,80) — `wn_latched`; 의 위니에게 말 걸기(칸 45,83) — `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`); 구역 진입:  구역 「빨간 문 집」(`red_door`) · 필요한 인물 `winny_door` — `wn_walk` 그리고 꺼짐(`wn_home`) |
| 대화 | [st_settler_a](../04_Dialogue_Database/st_settler_a.md) | 의 고블린 검사에게 말 걸기(칸 22,112) — `goblins_resettled` |
| 대화 | [st_settler_b](../04_Dialogue_Database/st_settler_b.md) | 의 고블린 검사에게 말 걸기(칸 24,114) — `goblins_resettled` |
| 대화 | [st_settler_c](../04_Dialogue_Database/st_settler_c.md) | 의 고블린 검사에게 말 걸기(칸 36,110) — `goblins_resettled` |
| 대화 | [tis_road](../04_Dialogue_Database/tis_road.md) | 의 티스 마르로우에게 말 걸기(칸 147,74) — 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) 그리고 `tis_owes` |
| 대화 | [torvan_graves](../04_Dialogue_Database/torvan_graves.md) | 의 토르방 하르크에게 말 걸기(칸 85,104) — 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) 그리고 `torvan_met` |
| 대화 | [tower_captain](../04_Dialogue_Database/tower_captain.md) | 의 산적 두목에게 말 걸기(칸 82,21) |
| 대화 | [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) | 의 산적 칼잡이에게 말 걸기(칸 44,88) |
| 컷신 | [vale_arrive](../06_Event_Database/cutscenes.md#vale_arrive) | {"arrive": true} — 꺼짐(`tc_prisoner`) |
| 컷신 | [vale_from_below](../06_Event_Database/cutscenes.md#vale_from_below) | {"arrive": true} — `tc_prisoner` |
| 컷신 | [vale_hollow](../06_Event_Database/cutscenes.md#vale_hollow) | {"zone": "hollow"} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) | 퀘스트 단계 dusk_wolf, 퀘스트 단계 farm, 퀘스트 단계 farm_spared, 퀘스트 단계 grove (완료), 퀘스트 단계 grove_spared, 퀘스트 시작 |
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | 퀘스트 단계 buyer, 퀘스트 단계 cleared (완료), 퀘스트 단계 resettled (완료), 퀘스트 단계 scattered (완료), 퀘스트 단계 slain, 퀘스트 단계 sold (완료), 퀘스트 단계 story, 퀘스트 시작 |
| [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | 퀘스트 단계 bluff, 퀘스트 단계 passed, 퀘스트 단계 seer, 퀘스트 단계 tis, 퀘스트 단계 tis_fled, 퀘스트 단계 toll_cleared, 퀘스트 단계 tower (완료), 퀘스트 단계 tower_dismissed, 퀘스트 단계 tower_paid, 퀘스트 단계 tower_ran, 퀘스트 시작 |
| [여섯 사람의 이름](../05_Quest_Database/bruna_six.md) | 퀘스트 단계 found, 퀘스트 단계 joined (완료), 퀘스트 단계 minded, 퀘스트 단계 named, 퀘스트 시작 |
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | 퀘스트 시작 |
| [부치지 못한 편지](../05_Quest_Database/cq_isern.md) | 퀘스트 시작 |
| [마지막 인사](../05_Quest_Database/cq_tis.md) | 퀘스트 시작 |
| [일곱째 관문](../05_Quest_Database/cq_torvan.md) | 퀘스트 시작 |
| [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md) | 퀘스트 단계 out (완료) |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 handprint, 퀘스트 단계 handprint_record, 퀘스트 단계 healer_hint, 퀘스트 단계 marked, 퀘스트 단계 rumor, 퀘스트 시작 |
| [잿개울의 치유사](../05_Quest_Database/mq_healer.md) | 퀘스트 단계 go, 퀘스트 단계 met (완료), 퀘스트 단계 met_record (완료), 퀘스트 시작 |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | 퀘스트 단계 rumor, 퀘스트 시작 |
| [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) | 퀘스트 단계 chest, 퀘스트 단계 clear (완료), 퀘스트 단계 fed, 퀘스트 단계 ledge, 퀘스트 단계 peace (완료), 퀘스트 단계 toll, 퀘스트 시작 |
| [사당의 무덤](../05_Quest_Database/shrine_graves.md) | 퀘스트 단계 fight, 퀘스트 단계 laid (완료), 퀘스트 단계 song (완료), 퀘스트 시작 |
| [왼짝 장화](../05_Quest_Database/sq_left_boot.md) | 퀘스트 단계 ask, 퀘스트 단계 buried (완료), 퀘스트 단계 done (완료), 퀘스트 단계 doubt, 퀘스트 단계 got, 퀘스트 단계 kid, 퀘스트 단계 lost (실패), 퀘스트 단계 nest, 퀘스트 단계 truth, 퀘스트 시작 |
| [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) | 퀘스트 단계 alone (실패), 퀘스트 단계 clue, 퀘스트 단계 dog, 퀘스트 단계 done_all (완료), 퀘스트 단계 done_latch (완료), 퀘스트 단계 done_shrine (완료), 퀘스트 단계 home, 퀘스트 단계 lost, 퀘스트 단계 mother, 퀘스트 단계 walk, 퀘스트 시작 |
| [열셋](../05_Quest_Database/torvan_thirteen.md) | 퀘스트 단계 asked, 퀘스트 단계 cargo, 퀘스트 단계 graves, 퀘스트 단계 joined (완료), 퀘스트 단계 unsure, 퀘스트 시작 |
| [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md) | 퀘스트 단계 asked, 퀘스트 단계 done (완료), 퀘스트 단계 line_bridge, 퀘스트 단계 line_farm, 퀘스트 단계 line_shrine, 퀘스트 단계 rune, 퀘스트 단계 scholar, 퀘스트 단계 wagon (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가시덤불 사수의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_bramble_archer) | 이름 있는 전리품 — 고블린 두목 `hollow_boss` |
| [가장자리를 깎은 은화](../07_Item_and_Equipment_Database/item_misc.md#clipped_coin) | 품·시체 — 위니 `winny_shrine` — 조건: `wn_shrine` |
| [간단한 독소](../07_Item_and_Equipment_Database/item_gear.md#simple_toxin) | 물체·상자 `av_nest_crate` |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 거대 거미 2명(총 ×2)<br>증원 시체 — 거대 거미(조우 `av_grove`) 2명(총 ×2) |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 산적 칼잡이 5명(총 ×5)<br>시체 — 산적 두목 `tower_captain`<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) 3명(총 ×3)<br>증원 시체 — 산적 칼잡이(조우 `av_tower`) |
| [고구마](../07_Item_and_Equipment_Database/item_food.md#sweet_potato) | 증원 시체 — 고블린 검사(조우 `av_hollow`) |
| [고무의 전투판](../07_Item_and_Equipment_Database/magic_armor.md#rallying_warboard) | 정해진 상자 `undercroft_cache` |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 시체 — 코볼트 전사 3명(총 ×3)<br>시체 — 고블린 검사 2명(총 ×2)<br>시체 — 고블린 두목 2명(총 ×2)<br>시체 — 고블린 졸개 2명(총 ×2)<br>증원 시체 — 고블린 검사(조우 `av_hollow`) 2명(총 ×2) |
| [곤봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#club) | 품·시체 — 맨발의 농부 `felik` — 조건: 꺼짐(`bt_done`)<br>품·시체 — 숨어 있는 여자 `mariel_cellar` — 조건: `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`)<br>품·시체 — 마리엘 `mariel_home` — 조건: `wn_mother` 그리고 `wn_done`<br>품·시체 — 길 잃은 아이 `winny` — 조건: 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`)<br>품·시체 — 위니 3명(총 ×3) |
| [굳은 꽃잎](../07_Item_and_Equipment_Database/item_material.md#amber_petal) | 증원 시체 — 산적 칼잡이(조우 `av_tower`) |
| [귀 접힌 책](../07_Item_and_Equipment_Database/item_misc.md#dog_eared_book) | 시체 — 산적 칼잡이 `hamon`<br>시체 — 고블린 졸개 `road_gob_b`<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `av_hawks_crate` ×15<br>물체·상자 `av_nest_crate` ×13<br>물체·상자 `av_poachers_chest`(잠김 DC 10) ×32<br>물체·상자 `av_boar_crate` ×16<br>물체·상자 `av_bears_crate` ×14<br>물체·상자 `av_kobolds_crate` ×18<br>물체·상자 `wagon_chest`(잠김 DC 15) ×50<br>물체·상자 `toll_chest`(잠김 DC 10) ×40<br>물체·상자 `hollow_stash` ×30<br>물체·상자 `tower_chest`(잠김 DC 15) ×80<br>물체·상자 `hawk_cache` ×22<br>시체 — 코볼트 전사 3명(총 ×18)<br>시체 — 산적 칼잡이 5명(총 ×43)<br>시체 — 고블린 검사 5명(총 ×33)<br>품·시체 — 맨발의 농부 `felik` ×14 — 조건: 꺼짐(`bt_done`)<br>시체 — 고블린 두목 2명(총 ×13)<br>품·시체 — 숨어 있는 여자 `mariel_cellar` ×11 — 조건: `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`)<br>품·시체 — 마리엘 `mariel_home` ×5 — 조건: `wn_mother` 그리고 `wn_done`<br>시체 — 꼬마 고블린 모기 `midge` ×9<br>시체 — 고블린 졸개 3명(총 ×15)<br>시체 — 산적 두목 `tower_captain` ×18<br>품·시체 — 길 잃은 아이 `winny` ×13 — 조건: 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`)<br>품·시체 — 위니 3명(총 ×18)<br>증원 시체 — 고블린 검사(조우 `av_hollow`) ×9<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) 3명(총 ×37)<br>증원 시체 — 산적 칼잡이(조우 `av_tower`) ×14 |
| [깃털 낙하 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_feather_fall) | 물체·상자 `av_hawks_crate` |
| [까치 새끼](../07_Item_and_Equipment_Database/item_misc.md#magpie_chick) | 대화 [sq_midge/nest](../04_Dialogue_Database/sq_midge.md#node-nest) |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `wagon_chest`(잠김 DC 15) ×4<br>물체·상자 `farm_crate` ×2<br>물체·상자 `hollow_stash` ×2<br>물체·상자 `lost_pack` ×2<br>물체·상자 `overlook_cache` ×2<br>물체·상자 `cellar_shelf` ×3 |
| [나그네의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#wayfarers_ring) | 이름 있는 전리품 — 산적 칼잡이 `toll_boss` |
| [낡은 허리띠](../07_Item_and_Equipment_Database/item_misc.md#leather_belt) | 시체 — 고블린 검사 `farm_settler_a` — 조건: `goblins_resettled` |
| [낫](../07_Item_and_Equipment_Database/basic_weapons_armor.md#sickle) | 물체·상자 `av_kobolds_crate` |
| [노끈 타래](../07_Item_and_Equipment_Database/item_misc.md#twine) | 품·시체 — 숨어 있는 여자 `mariel_cellar` — 조건: `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`)<br>시체 — 산적 칼잡이 `toll_bandit_a`<br>증원 시체 — 고블린 검사(조우 `av_hollow`) |
| [녹슨 못 한 줌](../07_Item_and_Equipment_Database/item_misc.md#rusty_nails) | 품·시체 — 길 잃은 아이 `winny` — 조건: 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`) |
| [농가 안주인의 은반지](../07_Item_and_Equipment_Database/item_misc.md#farm_ring) | 대화 [sq_felik/ring](../04_Dialogue_Database/sq_felik.md#node-ring) |
| [늑대 가죽](../07_Item_and_Equipment_Database/item_material.md#wolf_pelt) | 시체 — 늑대 2명(총 ×2)<br>증원 시체 — 늑대(조우 `av_farm`) |
| [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 시체 — 코볼트 전사 4명(총 ×4)<br>시체 — 꼬마 고블린 모기 `midge`<br>시체 — 고블린 졸개 3명(총 ×3) |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 고블린 검사 5명(총 ×5)<br>시체 — 고블린 두목 2명(총 ×2)<br>시체 — 일어선 피난민 2명(총 ×2)<br>증원 시체 — 고블린 검사(조우 `av_hollow`) 2명(총 ×2) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 증원 시체 — 거대 거미(조우 `av_grove`) 2명(총 ×2) |
| [돼지 등심](../07_Item_and_Equipment_Database/item_food.md#pork_loin) | 물체·상자 `av_boar_crate` |
| [라즈베리](../07_Item_and_Equipment_Database/item_food.md#raspberry) | 시체 — 산적 칼잡이 `hamon` |
| [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) | 이름 있는 전리품 — 산적 두목 `tower_captain`<br>대화 [tower_captain/stand_down](../04_Dialogue_Database/tower_captain.md#node-stand_down) |
| [마른 잉크병](../07_Item_and_Equipment_Database/item_misc.md#ink_pot) | 시체 — 코볼트 전사 `av_kobolds_1`<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) |
| [말린 소시지 꿰미](../07_Item_and_Equipment_Database/item_food.md#dried_sausage_links) | 증원 시체 — 산적 칼잡이(조우 `av_toll`)<br>증원 시체 — 산적 칼잡이(조우 `av_tower`) |
| [맑은 눈 반지](../07_Item_and_Equipment_Database/magic_accessories.md#clear_eye_ring) | 정해진 상자 `overlook_cache` |
| [망꾼의 방패](../07_Item_and_Equipment_Database/magic_armor.md#lookouts_shield) | 정해진 상자 `tower_chest` |
| [머리 없는 물고기](../07_Item_and_Equipment_Database/item_food.md#headless_fish) | 시체 — 왈패 `av_poachers_2` |
| [메이스](../07_Item_and_Equipment_Database/basic_weapons_armor.md#mace) | 시체 — 왈패 `av_poachers_2` |
| [물고기](../07_Item_and_Equipment_Database/item_food.md#fish) | 시체 — 산적 두목 `tower_captain` |
| [미늘 화살](../07_Item_and_Equipment_Database/item_gear.md#barbed_arrow) | 물체·상자 `av_poachers_chest`(잠김 DC 10) ×3 |
| [벌집 꿀](../07_Item_and_Equipment_Database/item_food.md#honeycomb) | 물체·상자 `av_bears_crate` ×3 |
| [보호의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#cloak_of_protection) | 물체·상자 `lost_pack` |
| [부러진 칼날](../07_Item_and_Equipment_Database/item_misc.md#broken_blade) | 시체 — 코볼트 전사 `av_kobolds_2`<br>시체 — 일어선 피난민 `shrine_dead_c` — 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`)<br>품·시체 — 위니 `winny_door` — 조건: `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`) |
| [부장 은화](../07_Item_and_Equipment_Database/item_material.md#grave_silver) | 시체 — 일어선 피난민 4명(총 ×7)<br>대화 [sq_magpie/spoon](../04_Dialogue_Database/sq_magpie.md#node-spoon) |
| [분홍 행운 와인](../07_Item_and_Equipment_Database/item_food.md#pink_fortune_wine) | 시체 — 산적 칼잡이 `toll_boss` |
| [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) | 물체·상자 `av_hawks_crate` ×2<br>물체·상자 `undercroft_cache` ×3<br>물체·상자 `den_egg_cache` ×4 |
| [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) | 품·시체 — 숨어 있는 여자 `mariel_cellar` — 조건: `wn_met` 그리고 꺼짐(`wn_mother`) 그리고 꺼짐(`wn_done`) 그리고 꺼짐(`wn_alone`)<br>품·시체 — 마리엘 `mariel_home` — 조건: `wn_mother` 그리고 `wn_done`<br>품·시체 — 길 잃은 아이 `winny` — 조건: 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`)<br>품·시체 — 위니 3명(총 ×3) |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 시체 — 산적 칼잡이 `brek`<br>시체 — 고블린 검사 2명(총 ×2)<br>시체 — 일어선 피난민 `shrine_dead_a` — 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`)<br>시체 — 산적 두목 `tower_captain` |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `tower_chest`(잠김 DC 15) |
| [생 스테이크](../07_Item_and_Equipment_Database/item_food.md#raw_steak) | 물체·상자 `av_poachers_chest`(잠김 DC 10) ×2 |
| [생가죽 갑옷](../07_Item_and_Equipment_Database/basic_weapons_armor.md#hide_armor) | 물체·상자 `av_kobolds_crate` |
| [소검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortsword) | 시체 — 척후 2명(총 ×2)<br>시체 — 일어선 피난민 2명(총 ×2) |
| [쇳조각](../07_Item_and_Equipment_Database/item_misc.md#iron_scrap) | 시체 — 척후 `av_poachers_0`<br>품·시체 — 마리엘 `mariel_home` — 조건: `wn_mother` 그리고 `wn_done`<br>시체 — 산적 칼잡이 `tower_bandit_a`<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) |
| [쇼트소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#shortsword_plus_1) | 물체·상자 `tower_chest`(잠김 DC 15) |
| [수상한 고기](../07_Item_and_Equipment_Database/item_food.md#suspicious_meat) | 시체 — 고블린 검사 `farm_settler_c` — 조건: `goblins_resettled` |
| [수의 조각](../07_Item_and_Equipment_Database/item_material.md#shroud_scrap) | 시체 — 일어선 피난민 2명(총 ×2) |
| [숫돌](../07_Item_and_Equipment_Database/item_misc.md#whetstone) | 시체 — 왈패 `av_poachers_2` |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 산적 칼잡이 5명(총 ×5)<br>시체 — 고블린 검사 5명(총 ×5)<br>시체 — 고블린 두목 2명(총 ×2)<br>시체 — 산적 두목 `tower_captain`<br>증원 시체 — 고블린 검사(조우 `av_hollow`) 2명(총 ×2)<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) 3명(총 ×3)<br>증원 시체 — 산적 칼잡이(조우 `av_tower`) |
| [시큼한 빵](../07_Item_and_Equipment_Database/item_food.md#sourdough_bread) | 품·시체 — 위니 `winny_door` — 조건: `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`) |
| [엎지른 으깬 감자](../07_Item_and_Equipment_Database/item_food.md#spilled_mashed_potatoes) | 증원 시체 — 고블린 검사(조우 `av_hollow`) |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 물체·상자 `hollow_stash` |
| [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) | 대화 [sq_midge/trade](../04_Dialogue_Database/sq_midge.md#node-trade)<br>대화 [sq_midge/ankle](../04_Dialogue_Database/sq_midge.md#node-ankle)<br>대화 [sq_midge/hat](../04_Dialogue_Database/sq_midge.md#node-hat)<br>대화 [sq_midge/coin](../04_Dialogue_Database/sq_midge.md#node-coin)<br>대화 [sq_midge/food](../04_Dialogue_Database/sq_midge.md#node-food)<br>대화 [sq_midge/scare](../04_Dialogue_Database/sq_midge.md#node-scare) |
| [우유 한 사발](../07_Item_and_Equipment_Database/item_food.md#milk_bowl) | 품·시체 — 길 잃은 아이 `winny` — 조건: 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`) |
| [장궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#longbow) | 물체·상자 `av_poachers_chest`(잠김 DC 10)<br>시체 — 척후 2명(총 ×2) |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 시체 — 산적 칼잡이 `toll_bandit_a`<br>증원 시체 — 산적 칼잡이(조우 `av_toll`) 2명(총 ×2) |
| [조용한 손끝 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_quiet_fingers) | 정해진 상자 `den_egg_cache` |
| [주머니 속 빵 껍질](../07_Item_and_Equipment_Database/item_misc.md#stale_crust) | 시체 — 일어선 피난민 `shrine_dead_b` — 조건: `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) |
| [주문 두루마리: 불타는 손길](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_burning_hands) | 물체·상자 `av_kobolds_crate` |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 물체·상자 `lost_pack`<br>물체·상자 `den_egg_cache` |
| [주문 두루마리: 얼음 폭풍](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_ice_storm) | 시체 — 고블린 두목 `grushak` |
| [중쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#heavy_crossbow) | 시체 — 왈패 `av_poachers_2` |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 물체·상자 `av_boar_crate` ×2<br>시체 — 코볼트 전사 `av_kobolds_1`<br>시체 — 늑대 `farm_wolf_c`<br>시체 — 고블린 두목 `hollow_boss`<br>증원 시체 — 늑대(조우 `av_farm`)<br>증원 시체 — 고블린 검사(조우 `av_hollow`) 2명(총 ×2) |
| [찢어진 현상 전단](../07_Item_and_Equipment_Database/item_material.md#torn_bounty) | 시체 — 산적 칼잡이 2명(총 ×2)<br>증원 시체 — 산적 칼잡이(조우 `av_tower`) |
| [차](../07_Item_and_Equipment_Database/item_food.md#tea) | 증원 시체 — 산적 칼잡이(조우 `av_toll`) |
| [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear) | 물체·상자 `av_bears_crate` |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `av_nest_crate`<br>물체·상자 `wagon_chest`(잠김 DC 15)<br>물체·상자 `toll_chest`(잠김 DC 10)<br>물체·상자 `overlook_cache`<br>물체·상자 `undercroft_cache`<br>물체·상자 `den_egg_cache` ×2<br>물체·상자 `cellar_shelf`<br>물체·상자 `hawk_cache`<br>시체 — 산적 칼잡이 3명(총 ×3)<br>증원 시체 — 산적 칼잡이(조우 `av_toll`)<br>대화 [dying_merchant/tl_stay](../04_Dialogue_Database/dying_merchant.md#node-tl_stay) |
| [푸른곰팡이 치즈 조각](../07_Item_and_Equipment_Database/item_food.md#blue_cheese_wedge) | 품·시체 — 맨발의 농부 `felik` — 조건: 꺼짐(`bt_done`) |
| [해바라기씨 빵](../07_Item_and_Equipment_Database/item_food.md#sunflower_seed_bun) | 시체 — 산적 칼잡이 `brek` |
| [향 몇 자루](../07_Item_and_Equipment_Database/item_misc.md#incense_stick) | 시체 — 코볼트 전사 `av_kobolds_3` |
| [홀씨 갓](../07_Item_and_Equipment_Database/item_material.md#spore_cap) | 시체 — 산적 칼잡이 `tower_bandit_a` |
| [횃불 밑동](../07_Item_and_Equipment_Database/item_misc.md#torch_stub) | 품·시체 — 맨발의 농부 `felik` — 조건: 꺼짐(`bt_done`) |
| [흰 버섯](../07_Item_and_Equipment_Database/item_food.md#white_mushroom) | 시체 — 고블린 두목 `grushak`<br>시체 — 고블린 검사 `hollow_lookout`<br>시체 — 고블린 졸개 `road_gob_a` |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 시체 — 고블린 검사 `farm_settler_c` — 조건: `goblins_resettled`<br>시체 — 고블린 두목 `hollow_boss`<br>시체 — 고블린 졸개 `road_gob_c`<br>증원 시체 — 고블린 검사(조우 `av_hollow`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_ashbrook_vale_1 | 조건 없음(항상) | 고블린 검사: 밀은 언제 익어?<br>고블린 검사: 해가 지면.<br>고블린 검사: …그럼 밀 말고. |
| 동료끼리의 말 | banter_mourner | 조건 없음(항상) | 브루나 오스케: 너 지난번 그 과부 장례식에 있었지.<br>티스 마르로우: …조문객이었어요. 아주 진심인.<br>브루나 오스케: 부조는 얼마 했는데.<br>티스 마르로우: … |
