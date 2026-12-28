# 회색귀 두목 그루샥 (grushak)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고블린 두목, 회색귀 두목 그루샥 |
| 영어 이름 | Grushak of the Greyears |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `road_goblins`, `greyears` — 공동체 회색귀 |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md), [시험 동굴](../02_World_and_Maps/test_arena.md) |
| 처음 태도 | 적, 중립 |
| 전투 능력 | [고블린 두목](../08_Combat_and_Character_Database/monsters.md#goblin_boss) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak)이(가) 켜진다. |
| 관련 퀘스트 | [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md)(퀘스트 시작); [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md)(퀘스트 단계 chest, 퀘스트 단계 fed, 퀘스트 단계 ledge, 퀘스트 단계 peace (완료), 퀘스트 단계 toll, 퀘스트 시작); [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md)(퀘스트 단계 end_resettled (완료), 퀘스트 단계 grushak_waits, 퀘스트 단계 map, 퀘스트 단계 resettled); [어미버섯](../05_Quest_Database/sq_mother_cap.md)(퀘스트 단계 burned_safe (완료), 퀘스트 단계 kids, 퀘스트 단계 moved, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · **회색귀 고블린** (밀려난 자들) · 먹고 살 땅. 언젠가 옛 굴로 돌아가기 · 두목 그루샥(기존 goblin_boss 재해석), 늙은 이야기꾼 니브 · 1막 감시탑에서 통행세·식량으로 화해 → 잿개울 움푹 땅 무리 설득(`goblins_resettled`) · 감시탑·움푹 땅에서 몰살(`goblins_slain`), 바르탄에 노역으로 팔면(`goblins_sold`) · `docs/story/00_overview.md:205`
- · 3 · 1막 초 · 고블린들은 굶주린 피난민이다 — 그들 땅이 저녁에 삼켜졌다 · 고블린 두목·포로 고블린·흔적(옛 굴의 지도) · [1-05], [1-S02] · `docs/story/00_overview.md:144`
- 잿개울 산적 = 순수 지역 이야기(황혼과 무관 — 북쪽 탑 두목은 그냥 무서운 사람). 티스가 숨어 있다. 짐승들(ashbrook_beasts) = 경계에서 밀려난 짐승 — 숲(grove)에 황혼에 물든 늑대 한 마리가 섞여 있다(작은 떡밥). `docs/story/00_overview.md:210`
- 등장: 산적 두목 칼린 녹스(bandit_captain, hostile, 세력 `bandits`) — 기존 배치에 이름만 `docs/story/01_act1.md:289`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 골짜기 남쪽 길목 | 78,120 | `grushak` | 적 | 항상 | [goblin_toll](../04_Dialogue_Database/goblin_toll.md) | `data/maps/ashbrook_vale.json:723` |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 버섯 숲 | 34,18 | `grushak` | 중립 | `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`) | [gw_grushak](../04_Dialogue_Database/gw_grushak.md) | `data/maps/greyear_warren.json:29` |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 우물방 > 우물방 | 170,12 | `grushak_well` | 중립 | `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`) | [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) | `data/maps/greyear_warren.json:42` |

겉모습: 인형 설정 `{"accent": "#8a5a3a", "anatomy": {"feet": "bare", "hands": "claw", "skull": "goblin"}, "extras": ["ears_big"], "hair": "#4a4238", "outfit_parts": ["scarf"], "skin": "#7a8a5a", "tunic": "#5a4a34"}` · 그림 `res://assets/actors/monsters/goblin_trap_king.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_grushak`](../10_World_State_and_Flags/flags_def.md#dead_grushak) | 대화 [recruit_torvan](../04_Dialogue_Database/recruit_torvan.md) — 시작 노드 갈림(standoff)(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 시작<br>퀘스트 [남쪽 길의 고블린](../05_Quest_Database/road_goblins.md) — 퀘스트 단계 peace (완료)(꺼져 있어야 함)<br>에필로그 `byroads/grushak_home` — 에필로그 장면(꺼져 있어야 함)<br>이름의 책 `grushak` — 이름의 책에 적힘 |
| [`spared_grushak`](../10_World_State_and_Flags/flags_stuv.md#spared_grushak) | 이름의 책 `grushak` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [goblin_toll/deal](../04_Dialogue_Database/goblin_toll.md#node-deal) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/fed](../04_Dialogue_Database/goblin_toll.md#node-fed) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/flee](../04_Dialogue_Database/goblin_toll.md#node-flee) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/paid](../04_Dialogue_Database/goblin_toll.md#node-paid) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |
| [goblin_toll/angry](../04_Dialogue_Database/goblin_toll.md#node-angry) | **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력 |
| [goblin_toll/fight](../04_Dialogue_Database/goblin_toll.md#node-fight) | **전투 시작/적대**: 회색귀 두목 그루샥와 그 세력 |
| [goblin_toll/tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) | 평화: 회색귀 두목 그루샥이(가) 중립이 됨 |

## 상황별 대사 전문

### 대화 goblin_toll

전체 분기: [goblin_toll](../04_Dialogue_Database/goblin_toll.md) · 기획 메모: [1-02] 남쪽 길을 막은 회색귀 고블린 선발대 두목 그루샥. 통행세 → 굶주림 → 식량 약속 평화 해결. 마차 궤짝의 식량은 잠겨 있고 토르방이 막고 섰다(2026-12-26 무너진 초소에서 옮김).

- 언제: 잿개울 골짜기의 고블린 두목에게 말 걸기(칸 78,120) — 조건 없음(항상)
- 언제: 시험 동굴의 goblin_a에게 말 걸기(칸 12,3) — 조건 없음(항상)
- 언제: 시험 동굴 주인 있는 상자 `chest`를 건드림 — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `goblin_toll_passed`이면 → `settled`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/goblin_toll.md#node-greet) | `origin` 2번; `origin2` 1번; `hungry` 3번; `secret` 1번; `tl_short` 2번 | 「[shout]멈춰![/shout] 이 길 우리 거다. 지나가려면 금화 20닢. 없으면 신발.」<br>— 자동 판정 `goblin_bluffing`: 큰소리를 치는데 말끝이 떨립니다. 자꾸 덤불 쪽을 돌아보지만 거기서 대답하는 놈은 없습니다.<br>— 자동 판정 `goblin_starving`: 당신은 고블린의 갈비뼈가 그대로 드러난 것을 알아차립니다. 활을 쥔 손보다 배를 움켜쥔 손에 힘이 더 들어가 있습니다. 분명 며칠은 굶었을 겁니다. | `angry`, `fight`, `flee`, `hungry`, `let_pass`, `origin`, `paid`, `secret`, `tl_grave`, `tl_lift`, `tl_short` |
| [origin](../04_Dialogue_Database/goblin_toll.md#node-origin) | `greet` 5번 | 「[sad]해 지는 쪽. 거기 우리 굴이 있었다. 회색귀 굴. 저녁이 와서 먹었다. 굴도, 버섯밭도, 할매 동생도. 그래서 걸었다. 여기까지.[/sad]」 | `greet`, `origin2` |
| [origin2](../04_Dialogue_Database/goblin_toll.md#node-origin2) | `origin` 1번 | 「해 안 지는 저녁. 들어가면 안 나온다. 서서 굳는다. 니브 할매가 그랬다. 할매는 서쪽 움푹 땅에 있다. 나머지 애들이랑.」 | `greet` |
| [hungry](../04_Dialogue_Database/goblin_toll.md#node-hungry) | `greet` 3번; `tl_grave` 1번 | 「[sad][shake]…배고픈 게 죄냐.[/shake] 저 마차 궤짝에 먹을 거 있다. 냄새 난다. 안 열린다. 그리고 칼 든 놈이 앞에 섰다. 절뚝이는데 안 넘어진다. 넷이서 못 이긴다.[/sad]」 | `angry`, `deal`, `fed`, `greet` |
| [deal](../04_Dialogue_Database/goblin_toll.md#node-deal) | `hungry` 1번 성공 | 「[surprise]반? 진짜 반? …약속이다, 키 큰 것. 약속 깨면 우리가 네 신발을 먹는다.[/surprise]」 | 끝 |
| [fed](../04_Dialogue_Database/goblin_toll.md#node-fed) | `hungry` 2번 | 고블린들이 두 손으로 빵을 받아 듭니다. 그중 한 마리가 울음을 터뜨리자 그루샥이 녀석의 뒤통수를 때립니다. 「울지 마, 멍청아. …지나가라. 서쪽 움푹 땅에 가면 할매한테 그루샥이 보냈다고 해. 그럼 안 찌른다. 아마.」 | 끝 |
| [let_pass](../04_Dialogue_Database/goblin_toll.md#node-let_pass) | `greet` 1번 성공; `greet` 11번 | 「…좋다. 오늘만이다. 내일 오면 또 받는다.」 | 끝 |
| [flee](../04_Dialogue_Database/goblin_toll.md#node-flee) | `greet` 2번 성공; `tl_lift` 1번 | 고블린들이 슬금슬금 물러납니다. 그런데 한 놈이 동쪽 덤불을 힐끔 돌아보다가 그루샥에게 발등을 밟힙니다. 「[wary]안 봤다. 아무것도 안 봤다. 가라.[/wary]」 | 끝 |
| [secret](../04_Dialogue_Database/goblin_toll.md#node-secret) | `greet` 4번 | 고블린의 머릿속을 들여다보니 온통 한 가지 생각뿐입니다. 「[whisper]배고프다. 배고프다.[/whisper] 마차 궤짝에 먹을 거. 냄새가 난다. 안 열린다. [whisper]배고프다.[/whisper]」 | `greet` |
| [paid](../04_Dialogue_Database/goblin_toll.md#node-paid) | `greet` 6번 | 「[grin]히히. 진짜 금이다. 지나가라. 신발은 봐준다.[/grin]」 | 끝 |
| [angry](../04_Dialogue_Database/goblin_toll.md#node-angry) | `greet` 1번 실패; `greet` 2번 실패; `greet` 8번 실패; `hungry` 1번 실패 | 「말 많다! 말은 못 먹는다! [shout]쳐라![/shout]」 | 끝 |
| [fight](../04_Dialogue_Database/goblin_toll.md#node-fight) | `greet` 7번 | 「[grin]좋다! 이긴 쪽이 진 쪽 짐 다 먹는다![/grin]」 | 끝 |
| [settled](../04_Dialogue_Database/goblin_toll.md#node-settled) | 시작 | 「지나가라니까. 두 번 말하면 배고프다.」 | 끝 |
| [tl_lift](../04_Dialogue_Database/goblin_toll.md#node-tl_lift) | `greet` 8번 성공 | 고블린 셋이 상자를 봤다가 당신 팔을 봤다가 합니다. 그루샥은 침을 꿀꺽 삼킵니다. 「[surprise]…셋이서. 쉬면서.[/surprise]」 | `flee` |
| [tl_grave](../04_Dialogue_Database/goblin_toll.md#node-tl_grave) | `greet` 9번 | 그루샥이 들고 있던 활을 내립니다. 「피크. 빵 제일 작은 거 먹던 놈.」 당신이 돌무더기 앞에서 그 이름을 불러 주자, 고블린들이 하나둘 귀를 접습니다. 「[sad][slow]…그놈 배고파서 죽었다.[/slow] 우리도 배고프다.[/sad]」 | `hungry` |
| [tl_short](../04_Dialogue_Database/goblin_toll.md#node-tl_short) | `greet` 10번 | 그루샥이 당신을 위아래로 훑어봅니다. 그러더니 손가락을 꼽아 셈을 하는데, 두 번이나 틀립니다. 「[wary]…너도냐. 목 아프지. 반값. 키 작은 값. 열 닢.[/wary]」 | `greet`, `tl_short_paid` |
| [tl_short_paid](../04_Dialogue_Database/goblin_toll.md#node-tl_short_paid) | `tl_short` 1번 | 「[grin]히히. 키 작은 것끼리는 속이는 거 아니다. 한 닢은 도로 가져가라.[/grin]」 | 끝 |

### 대화 gw_grushak

전체 분기: [gw_grushak](../04_Dialogue_Database/gw_grushak.md) · 기획 메모: 1막에서 회색귀를 정착시켰을 때만. 지름길을 열어 준다.

- 언제: 회색귀 옛 굴의 회색귀 두목 그루샥에게 말 걸기(칸 34,18) — `goblins_resettled` 그리고 꺼짐(`gw_grushak_guides`) 그리고 꺼짐(`dead_grushak`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gw_grushak.md#node-greet) | 시작 | 덤불 위로 귀 두 개가 먼저 쑥 올라옵니다. 낯익은 회색 귀입니다. 「[grin]키 큰 친구. 할매가 그랬다. 너희가 이쪽으로 갈 거라고. 할매는 다 안다. 나는 이틀만 있다 간다. 발이 벌써 무겁다.[/grin]」 | `home`, `stay`, `way` |
| [home](../04_Dialogue_Database/gw_grushak.md#node-home) | `greet` 1번 | 「[sad]열다섯 해 전 우리 집. 버섯밭 여섯 단, 우물 하나, 새끼방 하나. 할매는 앞서 뛰었고 타브 할배는 우물에 남았다. 물 한 동이만 더 긷고 간다고.[/sad]」 그루샥이 손등으로 코를 훔칩니다. 「[sad]새끼 여덟도 남았다. 술래잡기하느라 안 들었다. 부르는 소리를.[/sad]」 | `way` |
| [way](../04_Dialogue_Database/gw_grushak.md#node-way) | `greet` 2번; `home` 1번; `stay` 1번 | 「큰 입구는 안 좋다. 버섯이 걸어 다닌다. 원래 안 걸었다. 뒷길 있다. 남쪽 바위 뒤. 내가 밀면 열린다. 우물방으로 바로 간다.」 | — |
| [stay](../04_Dialogue_Database/gw_grushak.md#node-stay) | `greet` 3번 | 「안 간다. 할매한테 전할 말 받아 왔다. 타브 할배한테. 외웠다. 잊어버리면 할매가 나를 저주한다. 다정하게.」 | `way` |

### 대화 gw_grushak_well

전체 분기: [gw_grushak_well](../04_Dialogue_Database/gw_grushak_well.md) · 기획 메모: 우물방. 니브의 말·하수로 지도·새끼 옮기기(뿌리 마디 셋).

- 언제: 회색귀 옛 굴의 회색귀 두목 그루샥에게 말 걸기(칸 170,12) — `goblins_resettled` 그리고 `gw_grushak_guides` 그리고 꺼짐(`dead_grushak`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `gw_kids_moved` 그리고 (`gw_mother_burned` 또는 `gw_mother_asleep` 또는 `gw_mother_spared`)이면 → `done`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/gw_grushak_well.md#node-greet) | 시작 | 그루샥이 굳어 버린 노인 옆에 쪼그려 앉아 두레박을 들여다보고 있습니다. 「[sad]물이 아직 차다. [whisper]할배, 물 아직 차요.[/whisper][/sad]」 | `carry`, `map`, `words` |
| [words](../04_Dialogue_Database/gw_grushak_well.md#node-words) | `greet` 1번 | 그루샥이 일어나 가슴을 펴더니, 외워 온 말을 한 번에 쏟아 냅니다. 「[proud]할매가 그랬다. 버섯 많이 길러 놨다고. 지붕 샌다고. 네가 고치라고. [slow]물은 됐으니 그만 긷고 오라고.[/slow] 끝.[/proud]」 노인은 대답하지 않습니다. 그런데 두레박의 물이 한 번 흔들립니다. 그루샥은 그걸 대답으로 칩니다. | `map` |
| [map](../04_Dialogue_Database/gw_grushak_well.md#node-map) | `greet` 3번; `words` 1번 | 「할매가 젊어서 왕도에 훔치러 다녔다. 물길로. 그려 줬다. 물 관리청 밑에서 네모난 탑까지. 버섯 그림은 여기서 쉬었다는 뜻. 너 가져라. 나는 왕도 안 간다. 거기 고블린 없다. 맛없다.」 | `greet2` |
| [greet2](../04_Dialogue_Database/gw_grushak_well.md#node-greet2) | `map` 1번 | 그루샥이 다시 노인 옆에 앉습니다. 이번에는 노인에게 등을 기대고 앉았습니다. | `carry` |
| [carry](../04_Dialogue_Database/gw_grushak_well.md#node-carry) | `greet` 2번; `greet2` 1번 | 「뿌리가 잡고 있다. 억지로 떼면 발목 부러진다. 마디가 셋이다. 셋 다 끊으면 놓는다. 그럼 내가 업는다. 여덟 번 왔다 갔다. 할 수 있다.」 | `moved` |
| [moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) | `carry` 1번 | 그루샥은 여덟 번을 업어 나르면서 한 번도 앉아 쉬지 않습니다. 다 옮긴 뒤에는 술래를 맨 앞에, 도망가는 아이들을 그 뒤에 줄 세워 놓습니다. 「깨면 이어서 해야 하니까.」 그러고는 끼고 있던 장갑을 벗어 당신에게 내밉니다. 「할매가 그랬다. 빚지면 제일 좋은 걸 주라고.」 | — |
| [done](../04_Dialogue_Database/gw_grushak_well.md#node-done) | 시작 | 그루샥이 코를 킁킁거립니다. 「[grin]버섯 냄새가 바뀌었다. 집 냄새다. 이틀 됐다. 나 간다. 할매한테 다 말한다. 과장해서.[/grin]」 | — |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% 이하에서 물러날 때(잿개울 골짜기) | 그만! 그만. 너희 안 맛있다. 간다. 애들아, 간다! | `data/maps/ashbrook_vale.json:723` |

## 이름의 책에 적히는 줄(죽으면)

> 할매 말은 들었다.

`data/content/name_lines.json:16`
