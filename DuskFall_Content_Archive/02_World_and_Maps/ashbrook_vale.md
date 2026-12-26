# 잿개울 골짜기 (ashbrook_vale)

| 항목 | 내용 |
|---|---|
| 영어 이름 | Ashbrook Vale |
| 상태 | **구현 완료** |
| 위치 | 1막 |
| 크기 | 244×140칸(층·굴 자리 포함, 바깥 160×140) |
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
| 언덕길로 [158, 71] | [언덕길](../02_World_and_Maps/ember_road.md) | `ashbrook_entry` | 조건 없음(항상) | `data/maps/ashbrook_vale.json:99` |
| 무너진 감시탑으로 [78, 138] | [무너진 초소](../02_World_and_Maps/fallen_watch.md) | `ashbrook_entry` | 조건 없음(항상) | `data/maps/ashbrook_vale.json:102` |
| 종골로 [1, 85] | [종골](../02_World_and_Maps/drowned_bells.md) | `vale_entry` | 조건 없음(항상) | `data/maps/ashbrook_vale.json:105` |

| 들어오는 곳 | 이름 | 조건 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 잿개울 골짜기로 | 조건 없음(항상) |
| [언덕길](../02_World_and_Maps/ember_road.md) | 잿개울 골짜기로 | 조건 없음(항상) |
| [무너진 초소](../02_World_and_Maps/fallen_watch.md) | 잿개울 골짜기로 | 조건 없음(항상) |

## 안의 장소

### 불탄 농가

`farm` · 구역 · `data/maps/ashbrook_vale.json:681`

- 사람: [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a) 3명 (`goblins_resettled`)
- 적: 늑대 ×2
- 살펴볼 것: 식은 잿더미(생존 DC 11), 농가 지하실 입구(생존 DC 10)
- 물체·장치: 상자·담긴 물건 1개(`farm_crate`); 쏟아지는 통 3개(`oil_barrel`, `farm_water_a`, `farm_water_b`); 떨어뜨릴 수 있는 물체 1개(`farm_hayhoist`)
- 드나드는 길: 지하실로 내려가기
- 사건: 조우 `av_farm`

### 다리 통행소

`toll` · 구역 · `data/maps/ashbrook_vale.json:687`

- 사람: [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md); [티스 마르로우](../03_NPC_Database/tis.md) (꺼짐(`tis_fled_toll`))
- 적: 산적 ×2
- 살펴볼 것: 통행세 판(감지 DC 0), 다리 위의 집(조사 DC 10)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`toll_chest`); 쏟아지는 통 2개(`oil_barrel`, `toll_water`); 떨어뜨릴 수 있는 물체 1개(`toll_gate_load`); 터지는 물체 1개(`toll_keg`)
- 사건: 조우 `av_toll`

### 고블린 움푹 땅

`hollow` · 구역 · `data/maps/ashbrook_vale.json:679`

- 사람: [이야기꾼 니브](../03_NPC_Database/hollow_boss.md)
- 적: 고블린 전사 ×2
- 살펴볼 것: 능선 끝 바위(감지 DC 11), 갈비뼈 집(자연 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`hollow_stash`); 쏟아지는 통 1개(`oil_barrel`); 굴릴 수 있는 바위 1개(`hollow_boulder`); 부수면 일이 생기는 물체 1개(`hollow_wedge`); 터지는 물체 1개(`hollow_keg`); 떨어뜨릴 수 있는 물체 1개(`hollow_rocknet`)
- 사건: 컷신 `vale_hollow`([잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)); 조우 `av_hollow`

### 무너진 감시탑

`tower` · 구역 · `data/maps/ashbrook_vale.json:682`

- 사람: [두목 하르트 벤](../03_NPC_Database/tower_captain.md)
- 적: 산적 ×1
- 살펴볼 것: 머리 없는 석상(역사 DC 12), 꺼진 마루(감지 DC 12)
- 물체·장치: 상자·담긴 물건(잠김) 1개(`tower_chest`); 굴릴 수 있는 바위 1개(`tower_boulder`); 부수면 일이 생기는 물체 1개(`tower_wedge`); 상자·담긴 물건 1개(`undercroft_cache`)
- 드나드는 길: 탑 밑 굴로 내려가기 🔒
- 사건: 조우 `av_tower`

### 거미 숲

`grove` · 구역 · `data/maps/ashbrook_vale.json:680`

- 적: 거대 거미 ×2
- 살펴볼 것: 늑대 시체(자연 DC 12), 덫꾼 표시(생존 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`lost_pack`); 떨어뜨릴 수 있는 물체 2개(`grove_cocoon_a`, `grove_cocoon_b`); 쏟아지는 통 1개(`trapper_oil`)
- 함정: `grove_snare`, `trapper_trap_a`, `trapper_trap_b`
- 사건: 조우 `av_grove`

### 거미 굴

`spider_den` · 층·지하·굴 · 어두움 · `data/maps/ashbrook_vale.json:1115`

- 살펴볼 것: 거미줄에 싸인 사람(조사 DC 12)
- 물체·장치: 상자·담긴 물건 1개(`den_egg_cache`); 떨어뜨릴 수 있는 물체 1개(`den_cocoon`)
- 함정: `den_web_snare`
- 드나드는 길: 거미 굴로 들어가기; 탑 밑 굴로 내려가기 🔒

### 농가 지하실

`farm_cellar` · 층·지하·굴 · 어두움 · `data/maps/ashbrook_vale.json:935`

- 살펴볼 것: 지하실 버섯(자연 DC 11)
- 물체·장치: 상자·담긴 물건 1개(`cellar_shelf`)
- 드나드는 길: 지하실로 내려가기

### 그 밖의 자리

`_outside` · 나머지

- 사람: [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md); [브루나 오스케](../03_NPC_Database/bruna.md)
- 살펴볼 것: 장례 기록장(판정 없음), 기울어진 이정표(역사 DC 8)
- 물체·장치: 상자·담긴 물건 1개(`overlook_cache`)
- 함정: `switchback_rockfall`
- 드나드는 길: 거미 굴로 들어가기

## 등장 인물

| 인물 | 자리 | 칸 | 세력 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|
| [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a) | 불탄 농가 | 22,112 | settled_goblins | `goblins_resettled` | — | `80` |
| [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a) | 불탄 농가 | 24,114 | settled_goblins | `goblins_resettled` | — | `81` |
| [고블린 전사](../03_NPC_Database/_groups.md#ashbrook_valefarm_settler_a) | 불탄 농가 | 36,110 | settled_goblins | `goblins_resettled` | — | `82` |
| [감독관 브렉](../03_NPC_Database/ashbrook_vale__brek.md) | 구역 밖 | 44,88 | vartan | 항상 | [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) | `93` |
| [티스 마르로우](../03_NPC_Database/tis.md) | 다리 통행소 | 76,75 | — | 꺼짐(`tis_fled_toll`) | [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | `94` |
| [브루나 오스케](../03_NPC_Database/bruna.md) | 구역 밖 | 64,112 | — | 항상 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) | `95` |

## 적

| 자리 | 적 | 수 | 등장 조건 | 특징 | 원본 |
|---|---|---|---|---|---|
| 불탄 농가 | 늑대 (`wolf`) | 2 | 항상 | 순찰 | `78` |
| 다리 통행소 | [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md) (`bandit`) | 1 | 항상 | — | `83` |
| 다리 통행소 | 산적 (`bandit`) | 2 | 항상 | 순찰 | `84` |
| 고블린 움푹 땅 | [이야기꾼 니브](../03_NPC_Database/hollow_boss.md) (`goblin_boss`) | 1 | 항상 | — | `86` |
| 고블린 움푹 땅 | 고블린 전사 (`goblin_warrior`) | 2 | 항상 | — | `87` |
| 무너진 감시탑 | [두목 하르트 벤](../03_NPC_Database/tower_captain.md) (`bandit_captain`) | 1 | 항상 | — | `89` |
| 무너진 감시탑 | 산적 (`bandit`) | 1 | 항상 | 순찰 | `90` |
| 거미 숲 | 거대 거미 (`giant_spider`) | 2 | 항상 | — | `91` |

### 조우 덧붙임(증원·정예·전리품)

**av_farm** 구역 「불탄 농가」 `data/content/encounters.json:8`

- 3라운드 증원(난이도 normal 이상): 늑대 ×1 — 예고 「담 너머에서 늑대가 길게 웁니다. 무리가 더 있는 모양입니다」 → 「늑대 한 마리가 더 밭을 가로질러 옵니다」
- 4라운드 증원(난이도 hard 이상): 늑대 ×1 — 예고 「담 너머에서 늑대가 길게 웁니다. 무리가 더 있는 모양입니다」 → 「무리의 마지막 늑대가 담을 넘어옵니다」

**av_toll** 구역 「다리 통행소」 `data/content/encounters.json:14`

- 3라운드 증원(난이도 normal 이상, `toll_boss`가 살아 있으면): 산적 ×1 — 예고 「산적 하나가 뿔피리를 붑니다. 그자를 쓰러뜨리지 않으면 다리 건너에서 더 옵니다」 → 「다리 건너에서 산적이 달려옵니다」
- 3라운드 증원(난이도 hard 이상, `toll_boss`가 살아 있으면): 산적 ×1 — 예고 「산적 하나가 뿔피리를 붑니다. 그자를 쓰러뜨리지 않으면 다리 건너에서 더 옵니다」 → 「망을 보던 산적도 뒤따라옵니다」
- 전리품: [나그네의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#wayfarers_ring) — `toll_boss`가 지님

**av_hollow** 구역 「고블린 움푹 땅」 `data/content/encounters.json:21`

- 3라운드 증원(난이도 normal 이상, `hollow_boss`가 살아 있으면): 고블린 전사 ×1 — 예고 「고블린 두목이 냄비 뚜껑을 두드립니다. 두목을 쓰러뜨리지 않으면 숨은 고블린이 더 나옵니다」 → 「움푹 꺼진 땅 뒤에서 고블린이 기어 나옵니다」
- 3라운드 증원(난이도 hard 이상, `hollow_boss`가 살아 있으면): 고블린 전사 ×1 — 예고 「고블린 두목이 냄비 뚜껑을 두드립니다. 두목을 쓰러뜨리지 않으면 숨은 고블린이 더 나옵니다」 → 「숨어 있던 고블린이 하나 더 뛰어듭니다」
- 전리품: [가시덤불 사수의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_bramble_archer) — `hollow_boss`가 지님

**av_tower** 구역 「무너진 감시탑」 `data/content/encounters.json:28`

- 2라운드 증원(난이도 normal 이상, `tower_captain`가 살아 있으면): 산적 ×1 — 예고 「산적 두목이 탑에 대고 다 나오라고 고함칩니다. 두목이 서 있는 한 안에서 더 나옵니다」 → 「탑 안에서 산적 하나가 뛰어나옵니다」
- 전리품: [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) — `tower_captain`가 지님

**av_grove** 구역 「거미 숲」 `data/content/encounters.json:34`

- 3라운드 증원(난이도 normal 이상): 거대 거미 ×1 — 예고 「멀리서부터 거미줄이 떨려 옵니다」 → 「나무 위에서 거미가 내려옵니다」
- 3라운드 증원(난이도 hard 이상): 거대 거미 ×1 — 예고 「멀리서부터 거미줄이 떨려 옵니다」 → 「거미가 한 마리 더 내려옵니다」

전투 구역을 정리하면 경험치와 「구역 정리」 기록이 남는 곳: 불탄 농가(`farm`), 다리 통행소(`toll`), 고블린 움푹 땅(`hollow`), 무너진 감시탑(`tower`), 거미 숲(`grove`)

## 살펴보기

**머리 없는 석상** `tower_statue` — 역사 DC 12 · 칸 77,27 · 무너진 감시탑 · `data/maps/ashbrook_vale.json:933`

- 성공: 머리는 없어졌지만, 옛 골짜기 수비대를 기리는 석상입니다. 받침에 「뒤쪽 바위에 사다리를 걸었다」고 새겨져 있습니다. — 배경 목표 `decipher_text`
- 실패: 받침의 글은 이끼가 다 파먹고 「뒤쪽」이라는 한마디만 남았습니다. 그래도 뒤로 돌아가 볼 까닭은 되겠군요.

**식은 잿더미** `farm_ashes` — 생존 DC 11 · 칸 30,112 · 불탄 농가 · `data/maps/ashbrook_vale.json:934`

- 성공: 잿더미 위로 늑대 발자국이 지나갔습니다. 북쪽 강가에서 내려왔고, 두 마리입니다.
- 실패: 재가 한쪽으로 쓸려 있습니다. 바람이 그랬는지 발이 그랬는지, 비가 한 번 지나간 뒤라 가려낼 수가 없습니다.

**농가 지하실 입구** `farm_cellar` — 생존 DC 10 · 칸 22,100 · 불탄 농가 · `data/maps/ashbrook_vale.json:935`

- 성공: 지하실에서 서늘하고 축축한 공기가 올라옵니다. 안을 들여다보니 버섯이 저절로 자라고 있군요. — 켜지는 태그 [`farm_cellar_known`](../10_World_State_and_Flags/flags_def.md#farm_cellar_known)
- 실패: 지하실 안은 어둡고 눅눅합니다. 흙냄새 사이로 먹을 만한 냄새가 섞여 있는데, 무엇인지는 내려가 봐야 알겠습니다.

**늑대 시체** `dusk_wolf_corpse` — 자연 DC 12 · 칸 128,52 · 거미 숲 · `data/maps/ashbrook_vale.json:936`

- 성공: 늑대의 털끝이 호박빛으로 굳어 있습니다. 쓰러진 지 오래인데도 썩은 데가 없습니다. 해는 움직이지 않는데, [slow]그림자가 몸보다 한 뼘 더 깁니다.[/slow] — 켜지는 태그 [`saw_dusk_wolf`](../10_World_State_and_Flags/flags_stuv.md#saw_dusk_wolf)
- 실패: 죽은 늑대인데 파리 한 마리 붙지 않았고 냄새도 없습니다. 옆에 서 있으면 자꾸 발밑으로 눈이 갑니다.

**장례 기록장** `shrine_register` — 판정 없음 · 칸 66,112 · 구역 밖 · `data/maps/ashbrook_vale.json:937`

- 성공: 사당에서 묻은 사람들을 적은 기록장입니다. 「[letter]…올해 묻은 이: 열하나. 그중 넷은 손등에 잿빛 반원. 경계 쪽 사람들은 이걸 '저녁 손자국'이라 부른다. 고칠 줄 아는 이는 없다. 서쪽 흰 천막의 수사들이 고친다고들 하는데, 거긴 돌아온 사람이 없다. — B. O.[/letter]」 — 켜지는 태그 [`knows_dusk_handprint`](../10_World_State_and_Flags/flags_klmn.md#knows_dusk_handprint)
- 실패: 이 사당의 사제가 묻은 이의 이름과 날짜를 적어 둔 것입니다. 뒤로 갈수록 같은 말이 되풀이되는데, 하필 그 자리마다 촛농이 덮여 있습니다.

**능선 끝 바위** `hollow_boulder_look` — 감지 DC 11 · 칸 27,28 · 고블린 움푹 땅 · `data/maps/ashbrook_vale.json:938`

- 성공: 고블린들이 '손님맞이'로 쌓아 둔 바위인데, 쐐기가 제 야영지 쪽을 보고 박혀 있습니다. 이게 내려가면 모닥불까지 굴러가겠네요.
- 실패: 고블린들이 능선 위에 큰 바위를 올려 두었습니다. 길을 막으려던 것 같은데, 놓은 자리가 영 엉뚱합니다.

**꺼진 마루** `tower_undercroft_look` — 감지 DC 12 · 칸 85,26 · 무너진 감시탑 · `data/maps/ashbrook_vale.json:939`

- 성공: 돌바닥 사이로 마루가 내려앉아 있습니다. 밑은 비어 있는데, 옛 수비대가 쓰던 지하인 모양입니다. 한 사람이면 몰라도 둘이 올라서면 버티지 못할 겁니다.
- 실패: 당신이 디디자 마루가 발밑에서 조금 가라앉습니다. 한 발 물러서니 천천히 도로 올라오는군요.

**통행세 판** `toll_board` — 감지 DC 0 · 칸 70,77 · 다리 통행소 · `data/maps/ashbrook_vale.json:940`

- 성공: 판에 「다리 하나 — 은화 다섯. 짐수레 — 열. 군말 — 스물.」이라고 적혀 있습니다. 그 아래에는 누가 「강 하류에 여울 있음.」이라고 긁어 놓았네요.
- 실패: 통행세를 적어 둔 판입니다. 맨 밑에 누가 칼끝으로 뭔가 긁어 놓았는데, 또 누가 그걸 문질러 지우려 했군요.

**덫꾼 표시** `trapper_mark` — 생존 DC 12 · 칸 124,59 · 거미 숲 · `data/maps/ashbrook_vale.json:941`

- 성공: 나무껍질에 칼집이 셋 나 있습니다. 근처에 곰덫을 묻어 두었다는 덫꾼들의 표시입니다. 숲으로 들어가는 길 양옆을 조심하는 게 좋겠습니다.
- 실패: 나무껍질에 칼집이 나 있는데, 껍질을 벗기려던 자국은 아닙니다. 아무래도 아는 사람만 읽으라고 낸 표시 같습니다.

**거미줄에 싸인 사람** `den_victim` — 조사 DC 12 · 칸 226,34 · 거미 굴 · `data/maps/ashbrook_vale.json:942`

- 성공: 허리춤 칼집에 금이 셋 새겨진 것을 보니, 숲 어귀에 표시를 남긴 그 덫꾼입니다. 품에서 쪽지가 나옵니다. 안쪽 굴에 짐을 숨겨 두었다는군요.
- 실패: 누군가 거미줄에 단단히 싸여 있습니다. 허리춤에 종이 귀퉁이가 나와 있는데, 거미줄이 자꾸 들러붙어 당신의 손이 닿지 않습니다.

**지하실 버섯** `cellar_mushrooms` — 자연 DC 11 · 칸 214,61 · 농가 지하실 · `data/maps/ashbrook_vale.json:943`

- 성공: 먹을 수 있는 갓버섯입니다. 그런데 불이 난 뒤에도 누군가 여기서 버섯을 따 갔습니다. 작은 발자국을 보니 고블린입니다.
- 실패: 축축한 흙에 버섯이 돋아 있는데, 몇 군데는 밑동만 남았습니다. 벌레라면 이렇게 깨끗이 먹지 않습니다.

**다리 위의 집** `toll_loot` — 조사 DC 10 · 칸 72,83 · 다리 통행소 · `data/maps/ashbrook_vale.json:944`

- 성공: 다리를 지나려면 저 집 밑으로 가야 합니다. 처마에 매달린 것은 간판이 아니라 국자와 말편자, 그리고 아이 신발입니다. 돈이 없는 사람한테서 통행세 대신 받은 것이겠지요.
- 실패: 다리를 건너려면 저 집 밑을 지나야 합니다. 처마에 잡동사니가 주렁주렁 매달렸는데, 장사하는 집 같지는 않습니다.

**갈비뼈 집** `rib_hall_look` — 자연 DC 12 · 칸 33,41 · 고블린 움푹 땅 · `data/maps/ashbrook_vale.json:945`

- 성공: 이 집의 기둥은 산만 한 짐승의 갈비뼈입니다. 고블린이 잡은 게 아니라, 저녁이 처음 내려온 날 골짜기를 건너다 그대로 누운 짐승입니다. 그 안에 고블린들이 살고, 걸어 놓은 천은 모두 잿개울 사람들의 이불입니다.
- 실패: 기둥인 줄 알았더니 뼈입니다. 바닥부터 지붕까지 전부 한 마리네요. 이만한 짐승이 왜 여기 누웠는지는 짐작이 가지 않습니다.

**기울어진 이정표** `bellhollow_sign` — 역사 DC 8 · 칸 16,84 · 구역 밖 · `data/maps/ashbrook_vale.json:946`

- 성공: 이정표에 「종골 — 저녁 종 짓는 곳.」이라고 적혀 있고, 그 밑에 누가 칼로 「세지 마라.」라고 덧새겼습니다. 상류에서 물을 타고 [wave]낮은 소리[/wave]가 한 번 들려옵니다. 한참 뒤에 또 한 번 들립니다. — 켜지는 태그 [`db_heard_road`](../10_World_State_and_Flags/flags_def.md#db_heard_road)
- 실패: 「종골」 두 글자는 남았는데, 그 밑에 새긴 칼자국은 이끼에 먹혔습니다. 개울물은 이정표가 가리키는 쪽에서 내려옵니다.

## 물체·장치·상자

| id | 종류 | 자리 | 칸 | 내용 | 원본 |
|---|---|---|---|---|---|
| `farm_crate` | 상자·담긴 물건 | 불탄 농가 | 20,104 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 8 · AC 15 | `693` |
| `oil_barrel` | 쏟아지는 통 | 불탄 농가 | 34,112 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `694` |
| `toll_chest` | 상자·담긴 물건(잠김) | 다리 통행소 | 86,66 | 잠김 DC 10<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×40, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 12 · AC 15 | `697` |
| `oil_barrel` | 쏟아지는 통 | 다리 통행소 | 63,71 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `694` |
| `hollow_stash` | 상자·담긴 물건 | 고블린 움푹 땅 | 40,42 | 안에 든 것: [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) ×1, [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×30, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2<br>내구 12 · AC 15 | `710` |
| `oil_barrel` | 쏟아지는 통 | 고블린 움푹 땅 | 32,44 | 쏟아지는 표면: 기름 반경 1칸<br>내구 4 · AC 15 | `694` |
| `tower_chest` | 상자·담긴 물건(잠김) | 무너진 감시탑 | 88,20 | 잠김 DC 15<br>안에 든 것: [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) ×80, [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) ×1, [쇼트소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#shortsword_plus_1) ×1<br>내구 12 · AC 15 | `722` |
| `lost_pack` | 상자·담긴 물건 | 거미 숲 | 141,56 | 안에 든 것: [보호의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#cloak_of_protection) ×1, [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>내구 4 · AC 10 | `732` |
| `overlook_cache` | 상자·담긴 물건 | 구역 밖 | 129,100 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×2, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>정해진 전리품: [맑은 눈 반지](../07_Item_and_Equipment_Database/magic_accessories.md#clear_eye_ring)<br>내구 8 · AC 15 | `733` |
| `hollow_boulder` | 굴릴 수 있는 바위 | 고블린 움푹 땅 | 28,27 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 16칸)<br>내구 60 · AC 17 | `735` |
| `hollow_wedge` | 부수면 일이 생기는 물체 | 고블린 움푹 땅 | 28,26 | 부수면 → 굴러가는 바위 hollow_boulder<br>내구 6 · AC 12 | `744` |
| `hollow_keg` | 터지는 물체 | 고블린 움푹 땅 | 36,41 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `746` |
| `hollow_rocknet` | 떨어뜨릴 수 있는 물체 | 고블린 움푹 땅 | 33,48 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `757` |
| `tower_boulder` | 굴릴 수 있는 바위 | 무너진 감시탑 | 81,28 | 굴리면 3d6 bludgeoning(내성 민첩 DC 13, 최대 14칸)<br>내구 60 · AC 17 | `768` |
| `tower_wedge` | 부수면 일이 생기는 물체 | 무너진 감시탑 | 81,27 | 부수면 → 굴러가는 바위 tower_boulder<br>내구 6 · AC 12 | `777` |
| `undercroft_cache` | 상자·담긴 물건 | 무너진 감시탑 | 87,25 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×3, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>정해진 전리품: [고무의 전투판](../07_Item_and_Equipment_Database/magic_armor.md#rallying_warboard)<br>내구 4 · AC 10 | `778` |
| `toll_gate_load` | 떨어뜨릴 수 있는 물체 | 다리 통행소 | 73,75 | 부서지면 반경 1칸 2d8 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `780` |
| `toll_keg` | 터지는 물체 | 다리 통행소 | 80,67 | 부서지면 반경 2칸 3d6 fire(DC 13) — 화약통이 터졌다<br>쏟아지는 표면: 화염 반경 1칸<br>내구 3 · AC 13 | `791` |
| `toll_water` | 쏟아지는 통 | 다리 통행소 | 67,73 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `801` |
| `farm_water_a` | 쏟아지는 통 | 불탄 농가 | 31,105 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `802` |
| `farm_water_b` | 쏟아지는 통 | 불탄 농가 | 25,104 | 쏟아지는 표면: 물 반경 1칸<br>내구 4 · AC 15 | `803` |
| `farm_hayhoist` | 떨어뜨릴 수 있는 물체 | 불탄 농가 | 39,104 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `805` |
| `grove_cocoon_a` | 떨어뜨릴 수 있는 물체 | 거미 숲 | 139,51 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `816` |
| `grove_cocoon_b` | 떨어뜨릴 수 있는 물체 | 거미 숲 | 144,57 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 짐이 떨어졌다<br>내구 2 · AC 12 | `827` |
| `trapper_oil` | 쏟아지는 통 | 거미 숲 | 125,57 | 쏟아지는 표면: 기름 반경 1칸<br>내구 1 · AC 10 | `837` |
| `den_egg_cache` | 상자·담긴 물건 | 거미 굴 | 211,38 | 안에 든 것: [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) ×4, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2, [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) ×1<br>정해진 전리품: [조용한 손끝 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_quiet_fingers)<br>내구 4 · AC 10 | `840` |
| `den_cocoon` | 떨어뜨릴 수 있는 물체 | 거미 굴 | 230,30 | 부서지면 반경 1칸 2d6 bludgeoning(DC 13) — 매단 고치가 떨어졌다<br>내구 2 · AC 12 | `850` |
| `cellar_shelf` | 상자·담긴 물건 | 농가 지하실 | 223,56 | 안에 든 것: [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) ×3, [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1<br>내구 8 · AC 15 | `859` |

## 층·굴·지름길

| 길 | 되돌아오는 이름 | 종류 | 이쪽 | 저쪽 | 열리는 조건 |
|---|---|---|---|---|---|
| 거미 굴로 들어가기 | — | 굴 입구 | 구역 밖 143,40 | 거미 굴 213,11 | 항상 |
| 지하실로 내려가기 | — | hatch | 불탄 농가 23,100 | 농가 지하실 210,56 | 항상 |
| 탑 밑 굴로 내려가기 | 감시탑 대지로 올라가기 | hatch | 무너진 감시탑 91,22 | 거미 굴 210,33 | 이쪽 끝에서만 열 수 있음 → [`av_den_hatch`](../10_World_State_and_Flags/flags_abc.md#av_den_hatch)<br>막힌 쪽 글: 「돌 뚜껑이 꿈쩍도 하지 않습니다. 아래쪽에서 거미줄과 쐐기가 꽉 물고 있는 모양입니다.」<br>열릴 때: 「」 |

## 숨은 것과 함정

- 함정 `switchback_rockfall` 칸 74,42 — 발견 DC 14, 해체 DC 14, 내성 민첩 DC 13, 2d8 bludgeoning
- 함정 `grove_snare` 칸 128,58 — 발견 DC 13, 해체 DC 12, 내성 민첩 DC 12, 1d6 piercing
- 함정 `trapper_trap_a` 칸 131,64 — 발견 DC 14, 해체 DC 13, 내성 민첩 DC 13, 2d6 piercing
- 함정 `trapper_trap_b` 칸 146,66 — 발견 DC 14, 해체 DC 13, 내성 민첩 DC 13, 2d6 piercing
- 함정 `den_web_snare` 칸 221,19 — 발견 DC 13, 해체 DC 12, 내성 민첩 DC 12, 1d6 piercing
- 한쪽에서만 열리는 지름길: 탑 밑 굴로 내려가기
- 판정으로만 드러나는 단서: 농가 지하실 입구(생존 DC 10) → `farm_cellar_known`
- 판정으로만 드러나는 단서: 늑대 시체(자연 DC 12) → `saw_dusk_wolf`
- 판정으로만 드러나는 단서: 장례 기록장(판정 없음) → `knows_dusk_handprint`
- 판정으로만 드러나는 단서: 기울어진 이정표(역사 DC 8) → `db_heard_road`

## 상태 변화

화면이 바뀌는 것(규칙에는 영향 없음):

| 조건 | 바뀌는 것 |
|---|---|
| `goblins_resettled` | 이야기 장면 `settled_in` 칸 [19, 116] |

깃발에 따라 나타나거나 사라지는 인물:

| 깃발 | 바뀌는 인물 |
|---|---|
| [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) | 나타남: 고블린 전사 ×3 |
| [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) | 사라짐: 티스 마르로우 |

- 무너지는 바닥 1곳: `tower_undercroft`

처음 들어올 때와 다시 올 때: 맵을 떠나면 상태를 저장하고(`scripts/rules/travel.gd:18`), 돌아오면 쓰러뜨린 적·연 상자·해체한 함정·부서진 물체가 그대로다. 깃발 조건이 있는 인물은 돌아올 때 그때의 깃발로 다시 정해진다. story_id가 있는 인물은 죽으면 다른 맵에서도 나오지 않는다.

## 여기서 일어나는 일

| 종류 | 이름 | 언제 |
|---|---|---|
| 대화 | [bandit_toll](../04_Dialogue_Database/bandit_toll.md) | 의 산적에게 말 걸기(칸 73,72) |
| 대화 | [beast_farm_wolves](../04_Dialogue_Database/beast_farm_wolves.md) | 자리·물건에 말 걸기(살펴보기):  세력 `vale_wolves` — (`animals` 또는 [숙련: animal_handling] 또는 [직업: druid] 또는 [직업: ranger]) |
| 대화 | [beast_grove_spiders](../04_Dialogue_Database/beast_grove_spiders.md) | 자리·물건에 말 걸기(살펴보기):  세력 `grove_spiders` — `animals` |
| 대화 | [dead_trapper](../04_Dialogue_Database/dead_trapper.md) | 자리·물건에 말 걸기(살펴보기):  살펴보기 `den_victim` — `corpse` 그리고 꺼짐(`dead_trapper_done`) |
| 대화 | [greyear_hollow](../04_Dialogue_Database/greyear_hollow.md) | 의 고블린 두목에게 말 걸기(칸 30,41) |
| 대화 | [recruit_bruna](../04_Dialogue_Database/recruit_bruna.md) | 의 브루나 오스케에게 말 걸기(칸 64,112) |
| 대화 | [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | 의 티스 마르로우에게 말 걸기(칸 76,75) — 꺼짐(`tis_fled_toll`) |
| 대화 | [tower_captain](../04_Dialogue_Database/tower_captain.md) | 의 산적 두목에게 말 걸기(칸 82,21) |
| 대화 | [vartan_recruiter](../04_Dialogue_Database/vartan_recruiter.md) | 의 산적에게 말 걸기(칸 44,88) |
| 컷신 | [vale_arrive](../06_Event_Database/cutscenes.md#vale_arrive) | {"arrive": true} |
| 컷신 | [vale_hollow](../06_Event_Database/cutscenes.md#vale_hollow) | {"zone": "hollow"} |

## 관련 퀘스트

| 퀘스트 | 여기서 진행되는 단계 |
|---|---|
| [잿개울 골짜기의 짐승들](../05_Quest_Database/ashbrook_beasts.md) | 퀘스트 단계 dusk_wolf, 퀘스트 단계 farm, 퀘스트 단계 farm_spared, 퀘스트 단계 grove (완료), 퀘스트 단계 grove_spared, 퀘스트 시작 |
| [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) | 퀘스트 단계 buyer, 퀘스트 단계 cleared (완료), 퀘스트 단계 resettled (완료), 퀘스트 단계 scattered (완료), 퀘스트 단계 slain, 퀘스트 단계 sold (완료), 퀘스트 단계 story, 퀘스트 시작 |
| [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) | 퀘스트 단계 bluff, 퀘스트 단계 passed, 퀘스트 단계 seer, 퀘스트 단계 tis, 퀘스트 단계 tis_fled, 퀘스트 단계 toll_cleared, 퀘스트 단계 tower (완료), 퀘스트 단계 tower_dismissed, 퀘스트 단계 tower_paid, 퀘스트 단계 tower_ran, 퀘스트 시작 |
| [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) | 퀘스트 시작 |
| [마지막 인사](../05_Quest_Database/cq_tis.md) | 퀘스트 시작 |
| [반해 낙인](../05_Quest_Database/mq_halfsun.md) | 퀘스트 단계 handprint, 퀘스트 단계 handprint_record, 퀘스트 단계 rumor |
| [잿개울의 치유사](../05_Quest_Database/mq_healer.md) | 퀘스트 단계 met (완료), 퀘스트 단계 met_record (완료), 퀘스트 시작 |
| [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) | 퀘스트 단계 rumor, 퀘스트 시작 |
| [사당의 무덤](../05_Quest_Database/shrine_graves.md) | 퀘스트 단계 fight, 퀘스트 단계 laid (완료), 퀘스트 단계 song (완료), 퀘스트 시작 |

## 찾을 수 있는 아이템

| 아이템 | 어디서 |
|---|---|
| [가시덤불 사수의 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_the_bramble_archer) | 이름 있는 전리품 — 고블린 두목 `hollow_boss` |
| [거미줄 타래](../07_Item_and_Equipment_Database/item_material.md#spider_silk) | 시체 — 거대 거미 2명(총 ×2)<br>증원 시체 — 거대 거미(조우 `av_grove`) 2명(총 ×2) |
| [경쇠뇌](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_crossbow) | 시체 — 산적 5명(총 ×5)<br>시체 — 산적 두목 `tower_captain`<br>증원 시체 — 산적(조우 `av_toll`) 2명(총 ×2)<br>증원 시체 — 산적(조우 `av_tower`) |
| [고무의 전투판](../07_Item_and_Equipment_Database/magic_armor.md#rallying_warboard) | 정해진 상자 `undercroft_cache` |
| [고블린 노리개](../07_Item_and_Equipment_Database/item_material.md#goblin_trinket) | 증원 시체 — 고블린 전사(조우 `av_hollow`) 2명(총 ×2) |
| [금화](../07_Item_and_Equipment_Database/item_currency.md#gold) | 물체·상자 `toll_chest`(잠김 DC 10) ×40<br>물체·상자 `hollow_stash` ×30<br>물체·상자 `tower_chest`(잠김 DC 15) ×80<br>시체 — 산적 5명(총 ×29)<br>시체 — 고블린 전사 2명(총 ×4)<br>시체 — 산적 두목 `tower_captain` ×9<br>증원 시체 — 고블린 전사(조우 `av_hollow`) ×4<br>증원 시체 — 산적(조우 `av_toll`) 2명(총 ×11)<br>증원 시체 — 산적(조우 `av_tower`) ×4 |
| [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 물체·상자 `farm_crate` ×2<br>물체·상자 `hollow_stash` ×2<br>물체·상자 `lost_pack` ×2<br>물체·상자 `overlook_cache` ×2<br>물체·상자 `cellar_shelf` ×3 |
| [나그네의 반지](../07_Item_and_Equipment_Database/magic_accessories.md#wayfarers_ring) | 이름 있는 전리품 — 산적 `toll_boss` |
| [늑대 가죽](../07_Item_and_Equipment_Database/item_material.md#wolf_pelt) | 시체 — 늑대 2명(총 ×2)<br>증원 시체 — 늑대(조우 `av_farm`) |
| [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow) | 시체 — 고블린 전사 5명(총 ×5)<br>시체 — 고블린 두목 `hollow_boss`<br>증원 시체 — 고블린 전사(조우 `av_hollow`) 2명(총 ×2) |
| [독샘](../07_Item_and_Equipment_Database/item_material.md#venom_gland) | 증원 시체 — 거대 거미(조우 `av_grove`) 2명(총 ×2) |
| [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) | 이름 있는 전리품 — 산적 두목 `tower_captain`<br>대화 [tower_captain/stand_down](../04_Dialogue_Database/tower_captain.md#node-stand_down) |
| [맑은 눈 반지](../07_Item_and_Equipment_Database/magic_accessories.md#clear_eye_ring) | 정해진 상자 `overlook_cache` |
| [보호의 망토](../07_Item_and_Equipment_Database/magic_accessories.md#cloak_of_protection) | 물체·상자 `lost_pack` |
| [불의 화살](../07_Item_and_Equipment_Database/item_gear.md#arrow_of_fire) | 물체·상자 `undercroft_cache` ×3<br>물체·상자 `den_egg_cache` ×4 |
| [뼈 호루라기](../07_Item_and_Equipment_Database/item_material.md#bone_whistle) | 증원 시체 — 고블린 전사(조우 `av_hollow`)<br>증원 시체 — 산적(조우 `av_tower`) |
| [상급 치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_greater_healing) | 물체·상자 `tower_chest`(잠김 DC 15) |
| [쇼트소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#shortsword_plus_1) | 물체·상자 `tower_chest`(잠김 DC 15) |
| [시미터](../07_Item_and_Equipment_Database/basic_weapons_armor.md#scimitar) | 시체 — 산적 5명(총 ×5)<br>시체 — 고블린 전사 5명(총 ×5)<br>시체 — 고블린 두목 `hollow_boss`<br>시체 — 산적 두목 `tower_captain`<br>증원 시체 — 고블린 전사(조우 `av_hollow`) 2명(총 ×2)<br>증원 시체 — 산적(조우 `av_toll`) 2명(총 ×2)<br>증원 시체 — 산적(조우 `av_tower`) |
| [연금술사의 불](../07_Item_and_Equipment_Database/item_gear.md#alchemists_fire) | 물체·상자 `hollow_stash` |
| [저당 잡힌 반지](../07_Item_and_Equipment_Database/item_material.md#pawned_ring) | 시체 — 산적 `toll_bandit_a`<br>증원 시체 — 산적(조우 `av_toll`) |
| [조용한 손끝 장갑](../07_Item_and_Equipment_Database/magic_accessories.md#gloves_of_quiet_fingers) | 정해진 상자 `den_egg_cache` |
| [주문 두루마리: 상처 치료](../07_Item_and_Equipment_Database/item_scroll.md#spell_scroll_cure_wounds) | 물체·상자 `lost_pack`<br>물체·상자 `den_egg_cache` |
| [짐승 송곳니](../07_Item_and_Equipment_Database/item_material.md#beast_fang) | 시체 — 늑대 `farm_wolf_c`<br>증원 시체 — 늑대(조우 `av_farm`)<br>증원 시체 — 고블린 전사(조우 `av_hollow`) 2명(총 ×2) |
| [찢어진 현상 전단](../07_Item_and_Equipment_Database/item_material.md#torn_bounty) | 시체 — 산적 2명(총 ×2)<br>증원 시체 — 산적(조우 `av_tower`) |
| [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 물체·상자 `toll_chest`(잠김 DC 10)<br>물체·상자 `overlook_cache`<br>물체·상자 `undercroft_cache`<br>물체·상자 `den_egg_cache` ×2<br>물체·상자 `cellar_shelf`<br>시체 — 산적 3명(총 ×3)<br>증원 시체 — 산적(조우 `av_toll`) |
| [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) | 시체 — 고블린 전사 `farm_settler_b` — 조건: `goblins_resettled`<br>시체 — 고블린 두목 `hollow_boss`<br>증원 시체 — 고블린 전사(조우 `av_hollow`) |

## 지나가며 들리는 말

| 종류 | id | 조건 | 원문 |
|---|---|---|---|
| 마을 사람 말 | gossip_ashbrook_vale_1 | 조건 없음(항상) | 고블린 전사: 밀은 언제 익어?<br>고블린 전사: 해가 지면.<br>고블린 전사: …그럼 밀 말고. |
| 동료끼리의 말 | banter_mourner | 조건 없음(항상) | 브루나 오스케: 너 지난번 그 과부 장례식에 있었지.<br>티스 마르로우: …조문객이었어요. 아주 진심인.<br>브루나 오스케: 부조는 얼마 했는데.<br>티스 마르로우: … |
