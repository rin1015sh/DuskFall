# 원장 세레이 (serei)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 원장 세레이 담 |
| 영어 이름 | Abbot Serei |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | story_id |
| 소속(세력) | `house_square`, `square_foes`, `house` — 공동체 저녁의 집 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 처음 태도 | 적, 중립 |
| 전투 능력 | [원장 세레이 담](../08_Combat_and_Character_Database/monsters.md#serei_dahm) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei)이(가) 켜진다. |
| 관련 퀘스트 | [반해 낙인](../05_Quest_Database/mq_halfsun.md)(퀘스트 단계 harvest); [저녁의 집](../05_Quest_Database/mq_house_of_evening.md)(퀘스트 단계 end_serei_dead (완료), 퀘스트 단계 freed (완료), 퀘스트 단계 greyears, 퀘스트 단계 protected (완료), 퀘스트 단계 seized (완료), 퀘스트 단계 truth, 퀘스트 시작); [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md)(퀘스트 단계 frozen) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 10년 전 · 올루네 사제였던 **세레이 담**이 "상냥한 목소리"를 따라 **저녁의 집** 세움 — 죽어 가는 이들을 경계 안으로 데려가는 요양원 · `docs/story/00_overview.md:58`
- · **저녁의 집** (황혼 숭배단의 얼굴) · 모든 죽어 가는 이·낙인자를 경계 안으로. 베스페론이 신이 되면 모두 돌려받는다고 믿음 · 원장 세레이 담(인간, 옛 올루네 사제 — 프리스트), 기사 이렌 콜 · 1막 헌납을 도울 때(`act1_refugees_given`), 2막 본원에서 협조 · 헌납을 막음, 2막 본원 폭로(`house_kept_freed`) · `docs/story/00_overview.md:202`
- · 브루나 — 목소리 = 베스페론, 끝없는 저녁의 신 · **받아들임** · 세레이 담(저녁의 집 원장)도 같은 목소리를 들은 옛 올루네 사제 — 브루나의 거울. 2막에 둘이 마주침 · `docs/story/00_overview.md:296`
- 새 몬스터(2막): **황혼 물든 마법사**(CR 3~5, 바탕 priest·cultist_fanatic — 같은 주문 반복 AI), **부원장 오스렐**(CR 6), **재망토 단장 마로크**(CR 7, 바탕 bandit_captain + 팔라딘 주문), **재망토 기사 2막판**(CR 3), **정원 수호자**(CR 4, 바탕 돌 골렘 약화판), **종 지기**(CR 5, 바탕 와이트), **세레이 담**(CR 5, 바탕 priest). 기존: 와이번, 흉조 사냥개. `docs/story/02_act2.md:458`
- 대화: `calledan_factions` — greet → ashcloak(`act3_with_ashcloak`, `!dead_marok`) / **ashcloak_heir**(마로크가 죽었으면 — 늙은 기사가 단장의 약속을 지킨다, 같은 플래그) / house(`act3_with_house`, `!dead_serei`) / **house_heir**(세레이가 죽었으면 오렐이 원장의 열쇠로 — 같은 플래그) / house_seized / osrel(`observatory_calmed` + alone, `!dead_osrel`) / alone. (2026-12-15: 죽은 지도자가 다시 나오지 않게 함) `docs/story/03_act3.md:107`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 88,68 | `serei_square` | 중립 | (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) | [st_serei_square](../04_Dialogue_Database/st_serei_square.md) | `data/maps/calledan.json:3337` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 75,70 | `block_serei` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` 그리고 꺼짐(`dead_serei`) | — | `data/maps/calledan.json:3439` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 원장 회관 > (이름 없는 구역 `abbess_hall`) | 113,66 | `serei` | 중립 | 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) | [abbess_serei](../04_Dialogue_Database/abbess_serei.md) | `data/maps/house_of_evening.json:461` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 82,34 | `serei_below` | 중립 | `serei_went_down` 그리고 꺼짐(`dead_serei`) | [abbess_serei](../04_Dialogue_Database/abbess_serei.md) | `data/maps/house_of_evening.json:472` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | — | 43,28 | `serei` | 중립 | `serei_met_bruna` 그리고 꺼짐(`dead_serei`) | [serei_olune](../04_Dialogue_Database/serei_olune.md) | `data/maps/olune_sanctum.json:821` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_serei`](../10_World_State_and_Flags/flags_def.md#dead_serei) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 end_serei_dead (완료)<br>이름의 책 `serei` — 이름의 책에 적힘 |
| [`spared_serei`](../10_World_State_and_Flags/flags_stuv.md#spared_serei) | 이름의 책 `serei` — 이름의 책에 적힘(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [abbess_serei/freed_peace](../04_Dialogue_Database/abbess_serei.md#node-freed_peace) | 평화: 원장 세레이이(가) 중립이 됨 |
| [abbess_serei/freed_fight](../04_Dialogue_Database/abbess_serei.md#node-freed_fight) | **전투 시작/적대**: 원장 세레이와 그 세력 |
| [abbess_serei/protected](../04_Dialogue_Database/abbess_serei.md#node-protected) | 평화: 원장 세레이이(가) 중립이 됨 |
| [abbess_serei/seized](../04_Dialogue_Database/abbess_serei.md#node-seized) | 평화: 원장 세레이이(가) 중립이 됨 |
| [abbess_serei/seize_fight](../04_Dialogue_Database/abbess_serei.md#node-seize_fight) | **전투 시작/적대**: 원장 세레이와 그 세력 |
| [abbess_serei/lamp_broken](../04_Dialogue_Database/abbess_serei.md#node-lamp_broken) | **전투 시작/적대**: 원장 세레이와 그 세력 |

## 상황별 대사 전문

### 대화 st_serei_square

전체 분기: [st_serei_square](../04_Dialogue_Database/st_serei_square.md)

- 언제: 왕도 칼레단의 원장 세레이 담에게 말 걸기(칸 88,68) — (`house_protected` 또는 `house_seized`) 그리고 꺼짐(`dead_serei`) 그리고 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/st_serei_square.md#node-greet) | 시작 | 「쉼터 사람들을 데리고 나오는 데 이틀이 걸렸어요. 다들 해가 어느 쪽이냐고 물으시더군요. 저도 모른다고 했습니다. 처음으로 모른다고 했어요.」 | `q0` |
| [q0](../04_Dialogue_Database/st_serei_square.md#node-q0) | `greet` 1번 | 「시간이 흐르면 다시 아프겠지요. 아픈 데 대는 손이 저희한테 마흔여섯 개 있습니다. 세어 봤어요.」 | — |

### 대화 abbess_serei

전체 분기: [abbess_serei](../04_Dialogue_Database/abbess_serei.md) · 기획 메모: [2-04]·[2-05] 저녁의 집 본원 원장 세레이 담. 치료의 정체(진실 7·반전 1)와 지하 쉼터 — B2-1(해방·보호·차지). 원장실에서 시작(greet) → '쉼터를 보고 싶어요'면 함께 내려감(serei_went_down — 쉼터 스폰으로 바뀜, 다음 대화는 shelter에서). 쉼터 명부(shelter_ledger_taken)면 [위협] DC 15. 등불이 먼저 깨졌으면 lamp_broken.

- 언제: 저녁의 집 본원의 원장 세레이 담에게 말 걸기(칸 113,66) — 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`)
- 언제: 저녁의 집 본원의 원장 세레이 담에게 말 걸기(칸 82,34) — `serei_went_down` 그리고 꺼짐(`dead_serei`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`house_kept_freed` 또는 `house_protected` 또는 `house_seized`)이면 → `after`
- 말머리: `evening_lamp_broken`이면 → `lamp_broken`
- 말머리: `serei_went_down`이면 → `shelter`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/abbess_serei.md#node-greet) | `believes` 1번; `cure` 2번; `called` 2번; `iren` 1번; `priest` 1번; `bruna` 1번 | 원장의 눈길이 당신의 손등에 잠깐 닿았다가, 먼지투성이 신발로 내려갑니다. 「[smile]오셨군요, 축복받은 분들. 오렐 수사가 편지를 보냈어요. 많이 걸으셨지요. 발은 안 아프세요? 이제 쉬셔도 돼요.[/smile]」<br>— 자동 판정 `serei_believes`: 원장은 말이 막히는 데가 없는데, 외운 말처럼 들리지도 않습니다. 무엇을 물어도 기쁘게 답하는 걸 보면, 아무래도 정말로 믿고 있는 것 같습니다. | `believes`, `bruna`, `cure`, `go_down`, `iren`, `leave`, `priest`, `tl_prayer` |
| [believes](../04_Dialogue_Database/abbess_serei.md#node-believes) | `greet` 6번 | 원장은 촛대에 굳은 촛농을 손톱으로 천천히 떼어 내며 대답합니다. 「믿죠. 안 믿으면서 남의 이불을 덮어 줄 수 있나요? 당신은 무엇을 믿고 여기까지 걸어오셨어요?」 | `greet` |
| [cure](../04_Dialogue_Database/abbess_serei.md#node-cure) | `greet` 1번 | 「[smile]많이 욱신거리죠? 그 표식을 쉬게 해 드리는 거예요. 지하 쉼터에서 눈을 감고 계시면, 왕께서 부르실 때까지 아프지 않게 기다리실 수 있어요.[/smile]」 | `called`, `greet` |
| [called](../04_Dialogue_Database/abbess_serei.md#node-called) | `cure` 1번 | 「[smile]못 들으셨어요? 반쪽 해를 지닌 분들은 왕의 손님이에요. 마지막 저녁에 왕께서 지는 해를 붙잡으실 때, 그 손이 되어 주실 분들이요. 영광이지요. 저는 조금 부러운걸요.[/smile]」 | `go_down`, `greet` |
| [iren](../04_Dialogue_Database/abbess_serei.md#node-iren) | `greet` 2번 | 원장이 이렌을 보자마자 끌어안고, 아이를 달래듯 등을 쓸어내립니다. 「[smile]이렌! 숨은 괜찮니? 밥은 먹었고? 밖에 너무 있었구나. 얼굴이 맑아졌네. …[slow]좋은 일이 아니야, 그건.[/slow][/smile]」 | `greet` |
| [priest](../04_Dialogue_Database/abbess_serei.md#node-priest) | `greet` 3번 | 「스무 해요. 종을 닦던 손이죠. 어느 날 기도에 대답이 왔어요. 올루네는 아니셨지만, 다정했어요. 밤새 앓는 분이 물을 달라고 하면, 누가 떠 왔는지 물으시던가요?」 | `greet` |
| [bruna](../04_Dialogue_Database/abbess_serei.md#node-bruna) | `greet` 4번 | 원장이 브루나의 손을 두 손으로 감싸 쥡니다. 「[smile]알아요. 얼굴이 꼭 그때 저 같은걸요. 우린 같은 분께 대답을 받았네요, 형제님. 손이 차요. 잠은 주무세요? 무서워하지 말아요. 처음엔 다 그래요.[/smile]」 | `greet` |
| [shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) | `fading` 1번; `given_line` 1번; `goblins_line` 1번; `refuse` 1번; `tl_monk` 1번 | 지하에는 굳은 사람들이 줄지어 서 있습니다. 앞줄로 갈수록 빛이 바래서, 맨 앞은 몸 너머가 반쯤 비쳐 보입니다. 원장은 그중 한 사람의 옷깃을 익숙한 손길로 바로잡아 줍니다. 「[smile]다들 평온하죠? 아프다는 분이 없어요.[/smile]」<br>— 자동 판정 `shelter_fading`: 앞줄로 갈수록 사람들 발밑의 그림자가 옅어집니다. 맨 앞에 선 노인은 팔 너머로 뒷사람의 단추가 비쳐 보일 정도입니다. | `fading`, `freed_fight`, `freed_peace`, `given_line`, `goblins_line`, `leave`, `protected`, `refuse`, `seize_fight`, `seized`, `tl_breath`, `tl_monk` |
| [fading](../04_Dialogue_Database/abbess_serei.md#node-fading) | `shelter` 1번 | 원장은 앞줄 노인의 소매를 펴 주면서 차분하게 대답합니다. 「기다리시는 거예요. 왕께서 해를 잡으시면 이분들 남은 시간이 그 손이 되고, 왕께서 다 돌려주실 거예요. 다요.」 그런데 팔이 있어야 할 자리에서 원장의 손에 천만 잡힙니다. 「[surprise]…[tremble]그렇게 말씀하셨어요.[/tremble][/surprise]」 | `shelter` |
| [given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) | `shelter` 2번 | 바르탄에서 온 일흔 명이 여기 서 있습니다. 헌납의 밤에 당신을 바라보던 얼굴도 그 표정 그대로 굳어 있습니다.<br>— `iren_let_one_go`일 때: 바르탄에서 온 일흔 명의 줄입니다. 헌납의 밤에 당신을 바라보던 얼굴도 그 표정 그대로 굳어 있습니다. 그런데 줄 한가운데 한 사람 자리가 비었고, 옆에서 당겨 선 사람도 없습니다.<br>— `iren_convoy_complete`일 때: 바르탄에서 온 일흔 명이 여기 서 있습니다. 헌납의 밤에 당신을 바라보던 얼굴도 그 표정 그대로 굳어 있습니다. 줄 한가운데에는 하스킨이 서 있는데, 손은 아직도 누군가의 손을 잡은 모양으로 굳어 있습니다. | `shelter` |
| [goblins_line](../04_Dialogue_Database/abbess_serei.md#node-goblins_line) | `shelter` 3번 | 줄 끝에는 니브 할매가 새끼들 앞을 막고 선 채 굳어 있습니다. 작은 손목마다 사슬에 쓸린 자국이 보입니다. 발치에 바르탄의 헌납 꼬리표가 떨어져 있습니다. | `shelter` |
| [refuse](../04_Dialogue_Database/abbess_serei.md#node-refuse) | `shelter` 4번 실패; `shelter` 5번 실패; `shelter` 11번 실패 | 「걱정하시는 마음은 알아요. 그런데 지금 깨우면 제일 먼저 돌아오는 게 뭘까요? 아픔이에요. 왕께서 다 돌려주실 거예요. 약속을 어기는 분이 아니세요.」 | `shelter` |
| [freed_peace](../04_Dialogue_Database/abbess_serei.md#node-freed_peace) | `shelter` 4번 성공; `shelter` 5번 성공; `tl_breath` 1번 | 세레이는 앞줄의 투명한 얼굴들을 하나씩 들여다봅니다. 「[sad]…돌려주실 거라고 믿었어요. 믿어야 했어요. 안 믿으면 [tremble]내가 이 사람들한테 한 게—[/tremble][/sad]」 그러고는 천장의 저녁 등불을 두 손으로 감싸 끕니다. 줄 끝에서부터 사람들이 하나둘 숨을 몰아쉬기 시작합니다. | 끝 |
| [freed_fight](../04_Dialogue_Database/abbess_serei.md#node-freed_fight) | `shelter` 6번 | 등불이 깨지자 줄마다 기침이 터져 나옵니다. 세레이는 바닥에 흩어진 유리 조각을 맨손으로 그러모읍니다. 「무슨 짓을— 이분들이 아파요! 안 들려요? [shake]아프다고요![/shake] 수사들!」 | 끝 |
| [protected](../04_Dialogue_Database/abbess_serei.md#node-protected) | `shelter` 7번 | 「[smile]고마워요. 이분들도 고마워하실 거예요. 해시계탑 문은 우리 사제들이 열어요. 마지막 저녁에 오시겠어요? 왕의 손님으로요.[/smile]」 | 끝 |
| [seized](../04_Dialogue_Database/abbess_serei.md#node-seized) | `shelter` 8번 성공; `shelter` 9번 성공 | 세레이가 허리에 찬 열쇠 꾸러미를 풀어 당신에게 내밀자, 수사들이 서로 얼굴을 봅니다. 「…저녁은 누구의 것도 아니에요. 그래도, 좋아요. 왕께서 원하시는 것도 결국 같으니까. 담요는 매일 갈아 주셔야 해요. 아시겠죠?」 | 끝 |
| [seize_fight](../04_Dialogue_Database/abbess_serei.md#node-seize_fight) | `shelter` 8번 실패; `shelter` 9번 실패 | 원장은 화를 내지 않습니다. 가까운 줄의 담요부터 여며 주고, 그러고 나서야 수사들을 향해 손을 듭니다. 「[stern]목소리를 낮춰 주시겠어요? 이분들이 들어요. …수사들. 이 손님들, 쉬게 해 드리세요.[/stern]」 | 끝 |
| [leave](../04_Dialogue_Database/abbess_serei.md#node-leave) | `greet` 7번; `shelter` 10번 | 「[smile]그럼요. 저녁은 기다려요.[/smile]」 | 끝 |
| [go_down](../04_Dialogue_Database/abbess_serei.md#node-go_down) | `greet` 5번; `called` 1번 | 세레이가 촛대를 들고 앞장섭니다. 한 단 내려갈 때마다 당신이 잘 따라오는지 뒤를 돌아봅니다. 「[smile]그러실래요? 따라오세요. 계단이 가팔라요. 아래는 늘 저녁이거든요.[/smile]」 | 끝 |
| [lamp_broken](../04_Dialogue_Database/abbess_serei.md#node-lamp_broken) | 시작 | 깨진 등불 아래에서 앞줄 사람들이 무릎을 꿇고 숨을 몰아쉽니다. 그 등을 쓸어 주던 세레이가 고개를 드는데, 늘 있던 웃음이 보이지 않습니다. 「[stern]당신이었군요. 이분들이 아파요. [slow]들려요?[/slow] …수사들.[/stern]」 | 끝 |
| [after](../04_Dialogue_Database/abbess_serei.md#node-after) | 시작 | 「저녁은 기다려요. 당신이 정한 대로요.」 | 끝 |
| [tl_prayer](../04_Dialogue_Database/abbess_serei.md#node-tl_prayer) | `greet` 8번 | 「그럼요. '올루네여, 오늘의 문을…'」 거기서 원장의 입술이 멎습니다. 웃음은 그대로인데, 눈은 잃어버린 말을 찾는 것처럼 허공을 더듬고 있습니다. 「[surprise]…이상하네요. 스무 해를 외웠는데. [slow]마지막 말이 뭐였죠?[/slow][/surprise]」 | `greet` |
| [tl_breath](../04_Dialogue_Database/abbess_serei.md#node-tl_breath) | `shelter` 11번 성공 | 세레이는 그 말을 입속에서 몇 번 굴려 봅니다. 촛대가 기울어 손등에 촛농이 떨어지는데도 알아차리지 못합니다. 「[sad][gold]닫아 주소서.[/gold] …그래요. 그거였어요. 나는 열어만 두고 있었네요.[/sad]」 | `freed_peace` |
| [tl_monk](../04_Dialogue_Database/abbess_serei.md#node-tl_monk) | `shelter` 12번 | 세레이는 맨 앞줄 노인의 입가에 손을 대 봅니다. 떼었다가, 잘못 안 것이기를 바라는 듯 다시 대 봅니다. 「[sad]…따뜻하지 않아요. 예전엔 따뜻했는데.[/sad]」 | `shelter` |

### 대화 serei_olune

전체 분기: [serei_olune](../04_Dialogue_Database/serei_olune.md) · 기획 메모: [2-14] 지성소 문 앞의 세레이 담(serei_met_bruna·!dead_serei) — 브루나의 거울. 들어가지 못한다. 여신이 끝난 뒤에는 한마디가 달라진다.

- 언제: 올루네 사원의 원장 세레이 담에게 말 걸기(칸 43,28) — `serei_met_bruna` 그리고 꺼짐(`dead_serei`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `bruna_mantle_taken`이면 → `after_mantle`
- 말머리: (`bruna_goddess_released` 또는 `olune_released`)이면 → `after_rest`
- 말머리: (`bruna_voice_embraced` 또는 `olune_given_to_king`)이면 → `after_given`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/serei_olune.md#node-greet) | 시작 | 원장이 지성소 문 앞에 서 있습니다. 문고리에 손을 얹고도 밀지는 않습니다. 「[smile]잠깐 들렀어요. 금방 본원으로 돌아가야 해요. …저 종 보이세요? 스무 해를 닦았는데 저렇게 기울어 있네요. 손이 근질거려요.[/smile]」 | `bruna`, `door`, `leave` |
| [bruna](../04_Dialogue_Database/serei_olune.md#node-bruna) | `greet` 1번 | 「[smile]들었지요, [fade]형제…[/fade][/smile]」 원장은 늘 부르던 호칭을 끝맺지 못합니다. 문고리를 쥐지 않은 손으로 브루나의 소매를 잡으면서도, 눈은 문에서 떼지 않습니다. 「[sad]나도 들었어, 브루나. [whisper]다정했지?[/whisper] 우리 여신님은 15년 동안 한마디도 안 하셨는데.[/sad]」 | `door`, `leave` |
| [door](../04_Dialogue_Database/serei_olune.md#node-door) | `greet` 2번; `bruna` 1번 | 원장이 쥔 문고리에 땀자국이 나 있습니다. 「대답하실까 봐요. 안 하실까 봐 무섭던 때는 지났어요. [tremble]지금은 대답하실까 봐 무서워요.[/tremble] 그러면 제가 그분들을 왜 세워 뒀는지, 말씀드려야 하잖아요?」 | `leave` |
| [leave](../04_Dialogue_Database/serei_olune.md#node-leave) | `greet` 3번; `bruna` 2번; `door` 1번 | 원장이 문에서 비켜섭니다. 어쩐지 조금 마음을 놓은 것처럼 보입니다. 「그러세요. …안부 좀 전해 주시겠어요? 종 닦던 세레이라고 하면 아실 거예요.」 | 끝 |
| [after_rest](../04_Dialogue_Database/serei_olune.md#node-after_rest) | 시작 | 원장의 손이 이제 문고리에서 떨어져 있습니다. 「방금 울렸죠. 한 번. 스무 해를 닦은 종인데, 저런 소리였나요? …가 봐야겠어요. 우리 분들이 깨어 계실 때 뵙고 싶어졌어요.」 | 끝 |
| [after_mantle](../04_Dialogue_Database/serei_olune.md#node-after_mantle) | 시작 | 원장이 브루나의 손등 위에 제 손을 가만히 겹칩니다. 「[smile]따뜻하네, 브루나. 대답해 주는 쪽이 됐구나. …그 자리, 나는 못 앉았을 거야. [slow]나라면 한 분도 못 보냈을 테니까.[/slow][/smile]」 | 끝 |
| [after_given](../04_Dialogue_Database/serei_olune.md#node-after_given) | 시작 | 원장이 눈을 감고 귀를 기울입니다. 그런데 가만히 모은 손이 떨리고 있습니다. 「[sad]들리세요? 이제 어디서나 들려요. 크고, 다정하고. …[tremble]그런데 왜 종소리가 듣고 싶을까요?[/tremble][/sad]」 | 끝 |

### 대화 shelter_threshold

전체 분기: [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md) · 기획 메모: [2-05] 지하 쉼터 문턱(원장 없이 몰래 들어섰을 때). 세레이가 촛불을 들고 내려온다 — serei_went_down(쉼터 스폰으로 바뀜, 다음 대화는 shelter 노드).

- 언제: 구역 진입: 저녁의 집 본원 구역 「지하 쉼터」(`shelter`) · 우선순위 1 — 꺼짐(`serei_went_down`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `rows`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [rows](../04_Dialogue_Database/shelter_threshold.md#node-rows) | 시작 | 계단을 다 내려오자 긴 홀 여섯이 나타나고, 홀마다 사람들이 줄지어 서 있습니다. 이렇게 많은데 숨소리가 들리지 않습니다. 천장 가운데에는 등불 하나가 해 질 녘 빛으로 타고 있습니다. | `steps` |
| [steps](../04_Dialogue_Database/shelter_threshold.md#node-steps) | `rows` 1번 | 등 뒤에서 촛불이 다가옵니다. 원장 세레이가 계단을 내려오고 있습니다. 몰래 들어온 당신을 보고도 놀라거나 화난 기색이 없습니다. 「[smile]여기까지 오셨어요? 어두우셨겠다. 괜찮아요, 깨는 분은 없어요. 이리 오세요. 보여 드릴게요.[/smile]」 | 끝 |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「세레이 — 저녁의 품: 시종이 기도하는 동안 상처가 닫힌다」 | 다들 피곤하잖아요. 이제 누우세요. | `data/monsters/serei_dahm.json:1` |

## 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## 이름의 책에 적히는 줄(죽으면)

> 쉬게 해 주고 싶어 했다. 진심이었다. 그게 문제였다.

`data/content/name_lines.json:57`
