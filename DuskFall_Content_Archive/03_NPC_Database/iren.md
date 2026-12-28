# 이렌 콜 (iren)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 이렌 콜 |
| 영어 이름 | Sir Iren Kol |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | `top_iren`, `house`, `iren`, `vartan` — 공동체 저녁의 집 |
| 맵 | [숲속 캠프](../02_World_and_Maps/camp.md), [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md), [재 들판 캠프](../02_World_and_Maps/camp_ash.md), [바위 밑 캠프](../02_World_and_Maps/camp_cave.md), [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md), [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md), [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md), [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md), [눈막이 캠프](../02_World_and_Maps/camp_snow.md), [해시계탑](../02_World_and_Maps/gnomon.md), [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 적, 파티 합류 가능 |
| 전투 능력 | [이렌 콜](../08_Combat_and_Character_Database/monsters.md#iren_foe) 수치 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_iren`](../10_World_State_and_Flags/flags_def.md#dead_iren)이(가) 켜진다. |
| 관련 퀘스트 | [멈춘 숨](../05_Quest_Database/cq_iren.md)(퀘스트 단계 begged (완료), 퀘스트 단계 complete, 퀘스트 단계 end (완료), 퀘스트 단계 faith, 퀘스트 단계 fought, 퀘스트 단계 freed, 퀘스트 단계 illness, 퀘스트 단계 king (완료), 퀘스트 단계 let_one, 퀘스트 단계 stars, 퀘스트 단계 turned, 퀘스트 단계 withdrew, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 자비 +1, 질서 +1, 잔혹 -1, 욕심 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 해가 지지 않아서 살아 있는 사람 — 그래서 죽어 가는 이들을 저녁 속으로 데려가는 요양원의 기사. `docs/story/companions.md:450`
- 원하는 것:** 살아남기(베스페론이 신이 되면 병이 낫는다고 믿음). **필요한 것:** 죽음이 두려워서 남의 죽음까지 멈춰 온 자신을 인정하고, 자기 끝을 스스로 고르기. `docs/story/companions.md:451`
- 버릇:** 숨이 멎었다가 다시 쉰다("쉬는 거예요"). 죽어 가는 사람의 손을 잡는다. 경계 밖 음식의 맛을 좋아한다. 위협할 때도 목소리가 안 커진다. `docs/story/companions.md:452`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp.json:317` |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_amber.json:322` |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_ash.json:316` |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_cave.json:308` |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_city.json:283` |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_crag.json:336` |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_march.json:336` |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_marsh.json:311` |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | — | 13,21 | `iren` | 동료 | (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`) | [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) | `data/maps/camp_snow.json:317` |
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `gnomon_top`) > 꼭대기 — 해시계 바늘 끝 | 186,44 | `iren_foe` | 적 | `iren_fought_last` | — | `data/maps/gnomon.json:1256` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 100,49 | `iren_guard` | 동료 | 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`) | [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md) | `data/maps/house_of_evening.json:132` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | (이름 없는 구역 `shelter_old`) > 지하 쉼터 | 62,15 | `iren` | 동료 | `iren_withdrew` 그리고 꺼짐(`iren_recruited`) | [iren_hospice](../04_Dialogue_Database/iren_hospice.md) | `data/maps/house_of_evening.json:143` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 110,97 | `iren` | 동료 | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`) | [iren_tithe](../04_Dialogue_Database/iren_tithe.md) | `data/maps/vartan_march.json:271` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_iren_camp/join](../04_Dialogue_Database/recruit_iren_camp.md#node-join) | 동료 영입: 이렌 콜 |
| [iren_shelter_guard/blocked](../04_Dialogue_Database/iren_shelter_guard.md#node-blocked) | **전투 시작/적대**: 이렌 콜와 그 세력 |
| [iren_last/fight](../04_Dialogue_Database/iren_last.md#node-fight) | 파티 이탈: 이렌 콜 |
| [iren_last/fight](../04_Dialogue_Database/iren_last.md#node-fight) | **전투 시작/적대**: 세력 `top_iren` |

## 상황별 대사 전문

### 대화 recruit_iren_camp

전체 분기: [recruit_iren_camp](../04_Dialogue_Database/recruit_iren_camp.md) · 기획 메모: [C-이렌-1 뒤] 호송을 마친 밤, 이렌이 야영지로 찾아온다. 마음이 상했으면(cool) 이백 냥의 무게를 묻고, 답이 가벼우면 하룻밤 더 생각한다(wait_iren). 돌려보내면(iren_went_home) 저녁의 집 쉼터 계단에 선다.

- 언제: 숲속 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 밀밭 가 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 재 들판 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 바위 밑 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 성문 밖 여인숙 마당의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 옛 단 위의 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 무너진 담 밑 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 갈대섬 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 언제: 눈막이 캠프의 이렌 콜에게 말 걸기(칸 13,21) — (`iren_let_one_go` 또는 `iren_convoy_complete`) 그리고 꺼짐(`iren_went_home`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `wait_iren`이면 → `waiting`
- 말머리: `iren_weighed`이면 → `morning`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_iren_camp.md#node-greet) | 시작 | 이렌이 모닥불에서 가장 먼 자리에 앉아 있습니다. 언제 왔는지 아무도 못 봤습니다. 「[whisper]깨울 생각은 아니었어요. 예순아홉 분은 넘으셨어요. 다들 안 아프대요.[/whisper] 그런데 하스킨 씨 손을 놓은 뒤로, 제 손이 따뜻해요. 이게 왜 이러는지 여쭤볼 분이 없어서요.」<br>— `iren_convoy_complete`일 때: 이렌이 모닥불에서 가장 먼 자리에 앉아 있습니다. 언제 왔는지 아무도 못 봤습니다. 「[whisper]깨울 생각은 아니었어요. 일흔 분 다 넘으셨어요.[/whisper] 넘으면 안 아프다고 제가 그랬잖아요. 하스킨 씨는 안 아파졌는데, 얼굴은 울던 그대로예요. [sad]그것까지는 제가 말씀을 안 드렸어요.[/sad]」 | `home`, `join`, `leave`, `price`, `why` |
| [why](../04_Dialogue_Database/recruit_iren_camp.md#node-why) | `greet` 1번 | 「여쭤본 분이 당신뿐이라서요.」 이렌은 자기 손바닥을 들여다봅니다. 「원장님은 늘 정해 주셨고, 저는 그게 편했어요. 그런데 오늘은 손을 잡으면서 자꾸 생각이 났어요. 이분은 어떻게 하고 싶으실까. [tremble]십 년 동안 한 번도 안 여쭤봤더라고요.[/tremble]」 | `home`, `join`, `leave`, `price` |
| [price](../04_Dialogue_Database/recruit_iren_camp.md#node-price) | `greet` 2번; `why` 1번 | 이렌은 고개를 젓지도, 끄덕이지도 않습니다. 「이백 냥이요. 받으셨잖아요. 나쁘다는 말이 아니에요. 저는 이백 냥이 어떤 건지 잘 몰라서요. [slow]그건, 무거워요?[/slow]」 | `join`, `light` |
| [light](../04_Dialogue_Database/recruit_iren_camp.md#node-light) | `price` 2번; `price` 3번 | 「그렇구나.」 이렌은 정말로 몰랐던 것을 배운 얼굴입니다. 「그럼 오늘은 같이 못 가겠어요. 저는 이제 막 무거워졌거든요. [sad]한 밤만 더 여기 있어도 될까요. 돌아가는 길이 어두워서요.[/sad]」 | 끝 |
| [waiting](../04_Dialogue_Database/recruit_iren_camp.md#node-waiting) | 시작 | 이렌은 눈을 뜬 채 불을 보고 있습니다. 「[whisper]아직 밤이에요. 조금만 더 생각할게요.[/whisper]」 | 끝 |
| [morning](../04_Dialogue_Database/recruit_iren_camp.md#node-morning) | 시작 | 이렌이 담요를 네모나게 개어 놓고 당신을 기다리고 있습니다. 「하룻밤 생각했어요. 안 무거운 분 옆에도, 무거운 사람이 하나는 있어야 할 것 같아서요. 제가 할게요, 그거.」 | `home`, `join`, `leave` |
| [join](../04_Dialogue_Database/recruit_iren_camp.md#node-join) | `greet` 3번; `why` 2번; `price` 1번; `morning` 1번 | 이렌이 숨을 들이쉽니다. 이번에는 끝까지 들이쉬고, 내쉽니다. 「[smile]경계 안까지 같이 갈게요. 원장님께 소개해 드릴게요. 낙인을 거둬 주실 거예요.[/smile] …그리고 저도, 여쭤볼 게 생겼어요. 원장님께요.」 | 끝 |
| [home](../04_Dialogue_Database/recruit_iren_camp.md#node-home) | `greet` 4번; `why` 3번; `morning` 2번 | 「…네. 그게 맞을 거예요.」 이렌이 일어나 옷자락의 재를 텁니다. 「불, 고마웠어요. 여기 불은 줄어드네요. [sad]보고 있으니까 좀 무섭고, 좋았어요.[/sad]」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_iren_camp.md#node-leave) | `greet` 5번; `why` 4번; `morning` 3번 | 「네. 여기 있을게요. 조용히요.」 | 끝 |

### 대화 iren_shelter_guard

전체 분기: [iren_shelter_guard](../04_Dialogue_Database/iren_shelter_guard.md) · 기획 메모: [C-이렌-2] 적 갈래 — 이렌을 데려오지도 물러나게 하지도 않았을 때(!iren_recruited·!iren_withdrew) 쉼터 계단 아래를 지킨다. 설득 18이면 물러남(iren_withdrew — 첫 줄 앞 NPC로 바뀌어 iren_hospice가 열린다), 실패면 저녁의 집 전체 적대.

- 언제: 저녁의 집 본원의 이렌 콜에게 말 걸기(칸 100,49) — 꺼짐(`iren_recruited`) 그리고 꺼짐(`iren_withdrew`)
- 언제: 구역 진입: 저녁의 집 본원 구역 「shelter_stairs」(`shelter_stairs`) · 필요한 인물 `iren_guard` · 우선순위 2 — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/iren_shelter_guard.md#node-greet) | `hands` 1번 | 계단 아래에서 흰 천을 두른 기사가 길을 막고 서 있습니다. 헌납의 밤에 본 얼굴입니다. 「여기는 쉬는 곳이에요. 소란을 피우실 거면, 돌아가 주세요. …부탁드려요.」 | `blocked`, `hands`, `leave`, `stood_aside` |
| [hands](../04_Dialogue_Database/iren_shelter_guard.md#node-hands) | `greet` 2번 | 이렌이 얼른 손을 등 뒤로 숨깁니다. 「[wary]등불 때문에 그래요. 계단 어두우니 조심하세요.[/wary]」 | `greet` |
| [stood_aside](../04_Dialogue_Database/iren_shelter_guard.md#node-stood_aside) | `greet` 1번 성공 | 이렌의 가슴이 멎었다가 다시 움직입니다. 「[fear]…첫 줄이요. 제가 처음 모셔 온 분들이 거기 계세요. 혼자서는 못 보겠더라고요. [slow]같이… 가 주세요.[/slow][/fear]」 | 끝 |
| [blocked](../04_Dialogue_Database/iren_shelter_guard.md#node-blocked) | `greet` 1번 실패; `greet` 3번 | 이렌이 천천히 검을 뽑습니다. 그러면서도 목소리는 조금도 커지지 않습니다. 「[sad]못 비켜요. 저 안을 보면, 제가 못 서 있을 것 같아서요. 미안해요. 쉬게 해 드릴게요. …수사님들, 이쪽이에요.[/sad]」 | 끝 |
| [leave](../04_Dialogue_Database/iren_shelter_guard.md#node-leave) | `greet` 4번 | 이렌은 당신에게 고개를 숙여 인사합니다. 하지만 길에서 비키지는 않습니다. | 끝 |

### 대화 iren_hospice

전체 분기: [iren_hospice](../04_Dialogue_Database/iren_hospice.md) · 기획 메모: [C-이렌-2] 저녁의 집 지하 쉼터. 닳아 가는 사람들. 믿음 지키기·돌아서기·깨우기. 선 루트(iren_withdrew)에서도 NPC로 같은 대화.

- 언제: 저녁의 집 본원의 이렌 콜에게 말 걸기(칸 62,15) — `iren_withdrew` 그리고 꺼짐(`iren_recruited`)
- 언제: 구역 진입: 저녁의 집 본원 구역 「shelter_old」(`shelter_old`) · 필요한 인물 `iren` — (`iren_recruited` 또는 `iren_withdrew`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: (`iren_turned` 또는 `iren_freed_kept`)이면 → `after_turned`
- 말머리: `iren_faith_kept`이면 → `after_faith`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/iren_hospice.md#node-greet) | 시작 | 이렌이 반쯤 비쳐 보이는 첫 줄 앞에 서서 한 사람의 얼굴을 들여다봅니다. 「[surprise]…이분. 제가 처음 모셔 온 분이에요. 열 살쯤 된 여자아이— 아니, 아니에요. 할머니였어요. 제가 손을 잡았어요. 이렇게 흐렸나요? [tremble]이렇게… 비쳐 보였나요?[/tremble][/surprise]」 | `fading`, `truth` |
| [fading](../04_Dialogue_Database/iren_hospice.md#node-fading) | `greet` 1번 | 이렌이 자기 손을 들어 봅니다. 손끝이 아주 조금 비쳐 보입니다. 「…저도요? [tremble]저도 이렇게 되고 있어요?[/tremble]」 그 말을 끝으로 이렌의 숨이 멎습니다. 그렇게 서 있으니 첫 줄 사람들과 구별이 되지 않습니다. | `truth` |
| [truth](../04_Dialogue_Database/iren_hospice.md#node-truth) | `greet` 2번; `greet` 3번; `fading` 1번 | 등 뒤에서 원장의 상냥한 목소리가 들려옵니다. 원장 세레이 담: 「[smile]멈춘 게 아니란다, 이렌. 기다리는 거야. 왕께서 해를 잡으시는 날, 이분들 남은 시간이 그 손이 되고, 왕께서 모두 돌려주실 거야. [slow]너도.[/slow][/smile]」 그 말에 이렌이 숨을 들이쉽니다. 「[surprise]…저도요? 제 시간도요?[/surprise]」 | `faith`, `freed`, `turned` |
| [faith](../04_Dialogue_Database/iren_hospice.md#node-faith) | `truth` 1번; `truth` 2번 실패; `truth` 3번 실패 | 이렌은 첫 줄 할머니의 소매를 가만히 여며 줍니다. 「[sad]왕께서 돌려주실 거예요. 그렇게 말씀하셨어요. 저는… 믿어야 해요. 안 믿으면, [tremble]제가 이분들한테 한 게 뭐가 돼요?[/tremble][/sad]」 | 끝 |
| [turned](../04_Dialogue_Database/iren_hospice.md#node-turned) | `truth` 2번 성공; `truth` 3번 성공 | 이렌이 두르고 있던 흰 천을 벗어 첫 줄 할머니의 발치에 놓습니다. 반듯하게 접으려는데 모서리가 자꾸 어긋납니다. 「[sad]원장님. 저는 이제 이분들 손을 못 잡겠어요. 잡으면, 무게가 느껴져요. [slow]15년 치가요.[/slow] …죄송해요.[/sad]」 | 끝 |
| [freed](../04_Dialogue_Database/iren_hospice.md#node-freed) | `truth` 4번 | 이렌이 첫 줄 할머니의 손을 두 손으로 감쌉니다. 「[stern]아프시겠죠. 남은 시간만큼. …그래도 그 시간은 이분들 거예요. 제가 모셔 왔으니까, [drop]제가 깨울게요.[/drop] 말리지 말아 주세요, 원장님.[/stern]」 | 끝 |
| [after_turned](../04_Dialogue_Database/iren_hospice.md#node-after_turned) | 시작 | 이렌이 첫 줄에 앉아 한 사람씩 이름을 묻고 있습니다. 대답이 없으면 조금 더 기다렸다가, 옆 사람에게 다시 묻습니다. | 끝 |
| [after_faith](../04_Dialogue_Database/iren_hospice.md#node-after_faith) | 시작 | 이렌이 눈을 감고 기도하고 있습니다. 모은 손끝으로 빛이 비쳐 나옵니다. 「[sad]…믿어야 해요.[/sad]」 | 끝 |

### 대화 iren_tithe

전체 분기: [iren_tithe](../04_Dialogue_Database/iren_tithe.md) · 기획 메모: [1-18] 헌납 집결지의 이렌(선 루트·전투 전). 설득 16으로 저녁의 집 쪽을 물러나게 함(iren_withdrew).

- 언제: 바르탄 영지의 이렌 콜에게 말 걸기(칸 110,97) — 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/iren_tithe.md#node-greet) | `why` 1번 | 이렌이 줄 맨 앞에 선 노인의 손을 잡고 있습니다. 목소리가 하도 낮아서, 당신은 한 걸음 다가서야 알아듣습니다. 「[whisper]소란은 피우지 말아 주세요. 이분들 놀라요.[/whisper]」<br>— 자동 판정 `saw_iren_pause`: 이렌은 말을 꺼내기 전에 숨이 멎습니다. 속으로 둘을 셀 만큼 지나서야 다시 숨을 쉽니다. | `leave`, `peace`, `why`, `withdrew` |
| [why](../04_Dialogue_Database/iren_tithe.md#node-why) | `greet` 2번 | 「저는 해가 지지 않아서 살아 있는 사람이에요. 십 년 전에 이 집 분들이 저를 저녁 안으로 데려갔고, 거기서 병이 멈췄어요. 여러분이 해를 지게 하려는 거라면, 음, [slow]저를 죽이겠다는 말이 되거든요.[/slow]」 그런 말을 해 놓고 이렌은 당신을 안심시키듯 미소를 짓습니다. 「[smile]괜찮아요. 화나지 않았어요.[/smile]」 | `greet` |
| [withdrew](../04_Dialogue_Database/iren_tithe.md#node-withdrew) | `greet` 1번 성공 | 대답하려던 이렌의 숨이 멎습니다. 「[surprise]…[slow]세 분이요. 일흔 분 중에, 세 분.[/slow][/surprise]」 그러고는 수사들을 돌아봅니다. 「[stern]물러나 주세요. 오늘 밤은 저녁이 기다릴 수 있어요.[/stern]」 이렌은 당신 곁을 지나다가, 당신에게만 들리게 말합니다. 「[whisper]그 세 분은 진심이었어요. 그건 기억해 주세요.[/whisper]」 | 끝 |
| [peace](../04_Dialogue_Database/iren_tithe.md#node-peace) | `greet` 1번 실패 | 「여쭤봤어요. 그런데 무서운 사람은 다 싫다고 해요. 저도 그랬고요. 아이가 쓴 약을 싫어한다고… 아, 영주님 말투가 옮았네요. 미안해요. 그래도 안 비킬게요.」 | 끝 |
| [leave](../04_Dialogue_Database/iren_tithe.md#node-leave) | `greet` 3번 | 이렌은 비키지 않고, 노인의 손을 더 단단히 고쳐 잡습니다. 「[stern]미안해요. 이 손은 지금 놓으면 안 돼요.[/stern]」 | 끝 |

### 대화 bond_iren_1

전체 분기: [bond_iren_1](../04_Dialogue_Database/bond_iren_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `iren` · 우선순위 8 — [favor: iren_10] 그리고 꺼짐(`bond_iren_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 60 — [favor: iren_10] 그리고 꺼짐(`bond_iren_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_iren_1.md#node-greet) | 시작 | 이렌이 구운 양파를 반으로 갈라 당신에게 내밉니다. 탄 쪽입니다. 「[smile]여기가 제일 맛있어요. 드리는 거예요, 아까워하면서.[/smile]」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_iren_1.md#node-ask) | `greet` 1번 | 「아프진 않아요. 조용해요. 물속에서 위를 보는 것 같고.」 이렌이 양파를 한 겹 벗깁니다. 「요즘은 올라올 때 [slow]누가 있나 먼저 봐요.[/slow] 당신이 자주 있더라고요.」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_iren_1.md#node-spark) | `greet` 2번; `ask` 1번 | 이렌의 숨이 멎습니다. 하나, 둘, 셋. 돌아온 숨은 웃음이 섞여 있습니다. 「[surprise]이건 병 때문이 아니에요. …정말이에요.[/surprise]」 그가 남은 반쪽도 당신에게 줍니다. 이번에는 아까워하지 않습니다. | 끝 |
| [pal](../04_Dialogue_Database/bond_iren_1.md#node-pal) | `greet` 3번; `ask` 2번 | 「고마워요. 부탁은 안 하려고 했는데.」 이렌이 당신의 손등을 두 번 두드립니다. 쉬는 거니 놀라지 말라는, 둘만의 신호가 생겼습니다. | 끝 |
| [off](../04_Dialogue_Database/bond_iren_1.md#node-off) | `greet` 4번; `ask` 3번 | 「그럼 제가 이득이네요.」 이렌은 정말로 기뻐하며 탄 쪽을 먹습니다. | 끝 |

### 대화 bond_iren_2

전체 분기: [bond_iren_2](../04_Dialogue_Database/bond_iren_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `iren` · 우선순위 8 — [favor: iren_20] 그리고 `bond_iren_1` 그리고 `iren_recruited` 그리고 꺼짐(`bond_iren_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 60 — [favor: iren_20] 그리고 `bond_iren_1` 그리고 `iren_recruited` 그리고 꺼짐(`bond_iren_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_iren`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_iren_2.md#node-greet) | 시작 | 이렌이 해가 걸린 하늘을 보고 있습니다. 「[whisper]저 해가 저를 살려요.[/whisper] 그래서 해를 보면 고맙고, 미안하고, 그래요. 사람을 보고 그런 적은 별로 없었는데.」 | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_iren_2.md#node-heart) | `greet` 1번 | 이렌이 천천히 숨을 쉽니다. 말 사이를 고르느라 쉬는 숨입니다. 「저는 칠십 년을 살았어요. 그중 십 년은 멈춰서 살았고요. 남은 게 얼마인지도 몰라요. 그런 사람이 이런 말을 하면 안 되는데… [tremble]당신이 좋아요. 욕심이 날 만큼.[/tremble]」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_iren_2.md#node-yes) | `heart` 1번 | 이렌이 두 손으로 당신의 얼굴을 감쌉니다. 죽어 가는 사람의 손만 잡던 손입니다. 「[smile]…따뜻하네요. [slow]식지 않는 손은 오랜만이에요.[/slow][/smile]」 | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_iren_2.md#node-dark) | `yes` 1번 | 이렌은 흰 천을 접어 멀리 둡니다. [fade]그날 밤 그의 숨은 여러 번 멎었지만, 병 때문이었던 적은 한 번도 없었습니다.[/fade] 해는 밤새 떠 있었습니다. 아무도 보지 않았습니다. | 끝 |
| [held](../04_Dialogue_Database/bond_iren_2.md#node-held) | `yes` 2번 | 사백을 넘기면서부터 두 사람은 숫자를 자꾸 틀립니다. 틀릴 때마다 이렌이 웃고, 웃으면 처음부터 다시 셉니다. 「[smile]이러다 끝까지 못 세겠어요.[/smile]」 그것이 좋다는 얼굴입니다. | 끝 |
| [no](../04_Dialogue_Database/bond_iren_2.md#node-no) | `heart` 3번 | 「손이면 충분해요.」 이렌이 정말로 손을 내밉니다. 「[sad]…아주 조금만 아쉬워할게요. 그것도 살아 있는 거니까.[/sad]」 | 끝 |
| [taken](../04_Dialogue_Database/bond_iren_2.md#node-taken) | `heart` 2번 | 「…네. 잘됐어요. 정말로요.」 이렌의 숨은 고릅니다. 「말하고 나니 가볍네요. [slow]안고 가려고 했거든요.[/slow] 끝까지.」 | 끝 |
| [pal](../04_Dialogue_Database/bond_iren_2.md#node-pal) | `greet` 2번 | 「[smile]그 말, 요양원에 써 붙여야겠어요.[/smile]」 이렌이 숨을 깊이 들이쉽니다. 「거기 사람들은 고맙다고만 해요. 미안할 일을 못 하니까.」 | 끝 |

### 대화 bond_iren_3

전체 분기: [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `iren` · 우선순위 8 — `bond_iren_2` 그리고 (`iren_turned` 또는 `iren_freed_kept` 또는 `iren_faith_kept`) 그리고 꺼짐(`bond_iren_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 60 — `bond_iren_2` 그리고 (`iren_turned` 또는 `iren_freed_kept` 또는 `iren_faith_kept`) 그리고 꺼짐(`bond_iren_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: iren]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_iren_3.md#node-greet) | 시작 | 이렌이 이름을 외고 있습니다. 쉼터의 첫 줄에 있던 사람들입니다. 「제가 데려간 분들이에요. 백이십 명까지 외웠어요. [sad]그 뒤는 얼굴만 나요.[/sad]」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_iren_3.md#node-pal) | `greet` 1번 | 이마에 점이 있던 사람. 늘 추워하던 사람. 농담을 끝까지 못 마친 사람. 당신은 해가 멈춘 하늘 아래에서 종이 석 장을 채웁니다. 이렌이 종이를 두 손으로 받습니다. 「[slow]…무겁네요. 다행이에요.[/slow]」 | 끝 |
| [off](../04_Dialogue_Database/bond_iren_3.md#node-off) | `greet` 2번 | 백이십 번째 이름 뒤에서 이렌이 멈춥니다. 다음 이름을 잊은 얼굴은 아닙니다. | 끝 |
| [love](../04_Dialogue_Database/bond_iren_3.md#node-love) | 시작 | 이렌이 당신의 손을 잡고 있습니다. 「물어볼 게 있어요. 해가 지면 저는 아마 끝나요. 해가 안 지면 저는 살고, 다른 사람들이 멈춰 있고요.」 손에 힘이 들어갑니다. 「[tremble]당신이 저 때문에 망설이는 게 싫어요. 그런데 안 망설이는 것도 싫어요. 저 정말 나쁘죠.[/tremble]」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_iren_3.md#node-good) | `love` 1번 | 이렌이 웃습니다. 눈물이 턱까지 내려왔는데도 웃습니다. 「[smile]그거면 돼요. [slow]잡은 손이 있으면 길을 안 잃어요.[/slow][/smile]」 그가 흰 천을 반으로 찢어 한쪽을 당신의 손목에 묶어 줍니다. | 끝 |
| [over](../04_Dialogue_Database/bond_iren_3.md#node-over) | `love` 2번 | 「…그럼요. 대부분은 그래요.」 이렌이 먼저 손을 놓습니다. 손을 놓는 법을 아는 사람처럼, 천천히. 「[sad]괜찮아요. 잡았던 건 없어지지 않으니까.[/sad]」 | 끝 |

### 대화 camp_iren_act1

전체 분기: [camp_iren_act1](../04_Dialogue_Database/camp_iren_act1.md) · 기획 메모: 1막 캠프 대화(이렌, 악 루트).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_iren_act1.md#node-greet) | `breath` 1번; `stars` 1번; `oldman` 1번; `daily` 1번 | 이렌이 불 곁에 등을 곧게 펴고 앉아 있습니다. 가만 보니 숨 쉬던 가슴이 뚝 멎었다가, 조금 뒤에야 다시 움직입니다. 「아, 앉으세요. 불은 좋네요. 저녁 안에서는 불도 멈춰 있거든요. 타는데, 줄지를 않아요.」 | `breath`, `close`, `daily`, `leave`, `oldman`, `stars` |
| [breath](../04_Dialogue_Database/camp_iren_act1.md#node-breath) | `greet` 2번 | 「[smile]멈추는 게 아니라 쉬는 거예요. 아팠을 때는 한 번 들이쉬는 데 손을 꼭 쥐어야 했거든요. 그래서 가끔, 보는 분이 없을 때 쉬어요. …들켰네요.[/smile]」 | `greet` |
| [stars](../04_Dialogue_Database/camp_iren_act1.md#node-stars) | `greet` 3번 | 「여기서는 안 보여요. 별이 뜨려면 밤이 와야 하는데, [fade]밤이 오면 저는…[/fade]」 이렌은 말을 맺지 않고, 대신 담요를 당신 쪽으로 밀어 줍니다. 「춥지 않으세요? 별 얘기는 다음에 해요. 다음이 있으면.」 | `greet` |
| [oldman](../04_Dialogue_Database/camp_iren_act1.md#node-oldman) | `greet` 4번 | 「[sad]당신이 그러자고 하셔서요. …아니, 거짓말이네요. 그분 손이 저 아팠을 때처럼 떨렸어요. 데려가지 않은 분은, 그분이 처음이에요. [whisper]원장님께는 말하지 말아 주세요.[/whisper][/sad]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_iren_act1.md#node-daily) | `greet` 5번 | 이렌은 그제야 숟가락을 들어 스튜를 한 입 떠먹습니다. 「[smile]먹어요. 경계 밖에서는 맛이 나거든요. 저녁 안에서는 뭘 먹어도 처음 한 입 맛만 계속 나요. 아. 우르사 님 스튜는… 소금이 많네요. 좋아요.[/smile]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_iren_act1.md#node-leave) | `greet` 6번 | 「잘 주무세요. 일어나셔도 저녁일 거예요. 놀라지 마세요.」 | 끝 |
| [close](../04_Dialogue_Database/camp_iren_act1.md#node-close) | `greet` 1번 | 이렌이 당신의 어깨에 기대어 눈을 감습니다. 「[whisper]잠깐만요. 숨 쉬는 거예요. …진짜로, 그냥 쉬는 거예요.[/whisper]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_iren_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_iren_act1.md#node-close_end) | `close` 2번 | 이렌은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_iren_act2

전체 분기: [camp_iren_act2](../04_Dialogue_Database/camp_iren_act2.md) · 기획 메모: 2막 캠프 대화(이렌, 악 루트). '그 밤' = [C-이렌-2] 직후.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 20 — `act2_started` 그리고 꺼짐(`act3_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) | `stars` 1번; `faith` 1번; `bargain` 1번; `daily` 1번 | 이렌이 두 손을 펴서 불을 쬐고 있다가, 당신을 보고 옆자리를 내줍니다. 「[smile]앉으세요. 이쪽이 연기가 덜 와요.[/smile]」 | `bargain`, `close`, `daily`, `faith`, `leave`, `turned` |
| [turned](../04_Dialogue_Database/camp_iren_act2.md#node-turned) | `greet` 2번; `greet` 3번 | 이렌은 웃으면서 이야기하는데, 말 사이마다 일부러 숨을 쉬는 것이 보입니다. 「[smile]괜찮아요. …오늘은 숨을 안 멈추려고요. 멈추면, 세게 될까 봐. [whisper]남은 숨을.[/whisper] 웃기죠. 평생 시간이 멈추길 바랐는데, 이제 하나 쉴 때마다 하나 줄어요.[/smile]」 | `stars` |
| [stars](../04_Dialogue_Database/camp_iren_act2.md#node-stars) | `turned` 1번 | 「…우리 별은 반짝이지 않아요. 깜빡여요. 숨 쉬듯이. 어릴 때는 별이 정말 숨을 쉬는 줄 알고, 저도 숨을 참았어요. 그러면, 기다려 줄 줄 알고요.」 | `greet` |
| [faith](../04_Dialogue_Database/camp_iren_act2.md#node-faith) | `greet` 4번 | 「원장님이 그러셨어요. 다 돌려받는다고. 이분들도, [fade]저도—[/fade]」 말을 하던 도중에 이렌의 숨이 뚝 멎습니다. 당신이 기다리는 동안 장작 하나가 무너지고, 그제야 숨이 돌아옵니다. 「…놀라셨죠. 요즘 조금, 길어져요.」 | `greet` |
| [bargain](../04_Dialogue_Database/camp_iren_act2.md#node-bargain) | `greet` 5번 | 이렌이 불빛에 손을 대고 있는데, 손끝으로 빛이 조금 비쳐 나옵니다. 「[smile]첫 번째로요. 그 말, 좋네요. 저는 첫 번째였던 적이 없어서요. 원정대에서도… 마지막까지 남았을 뿐이에요.[/smile]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_iren_act2.md#node-daily) | `greet` 6번 | 「[sad]다시 첫 한 입 맛만 나요. 경계 밖에서 먹은 그 스튜, 짠 거. 그게 자꾸 생각나요. 혀가 아릴 만큼 짰는데.[/sad]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_iren_act2.md#node-leave) | `greet` 7번 | 「잘 주무세요. 불은 제가 볼게요.」 | 끝 |
| [close](../04_Dialogue_Database/camp_iren_act2.md#node-close) | `greet` 1번 | 이렌이 당신의 어깨에 기대어 눈을 감습니다. 「[whisper]잠깐만요. 숨 쉬는 거예요. …진짜로, 그냥 쉬는 거예요.[/whisper]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_iren_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_iren_act2.md#node-close_end) | `close` 2번 | 이렌은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_iren_act3

전체 분기: [camp_iren_act3](../04_Dialogue_Database/camp_iren_act3.md) · 기획 메모: 3막 캠프(이렌).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 30 — `act3_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_iren_act3.md#node-greet) | `hand` 1번; `stars` 1번 | 이렌이 불빛에 손을 비춰 보고 있습니다. 빛은 손끝에 가려지지 않고 그대로 지나가 이렌의 뺨에 닿습니다. 「[smile]아. 앉으세요. 오늘은 따뜻하네요.[/smile]」 | `close`, `hand`, `leave`, `stars` |
| [hand](../04_Dialogue_Database/camp_iren_act3.md#node-hand) | `greet` 2번 | 이렌은 당신이 보지 못하게 손을 소매 속에 넣습니다. 「[sad]내일이면 반대쪽 손도 이럴 거예요. 해가 지든, 안 지든. 멈춰 있어도 닳는대요. 원장님은 그 말씀을 안 해 주셨어요. …바쁘셨나 봐요.[/sad]」 | `greet` |
| [stars](../04_Dialogue_Database/camp_iren_act3.md#node-stars) | `greet` 3번 | 이렌은 고개를 끄덕이면서도 비치는 손끝을 소매 속에 숨깁니다. 「[sad]그럴게요. 약속해요. 지킬 수 있을지는, 내일 정해져요. 제가 정하든, 다른 분이 정하든. 못 지키면… [slow]미리 미안해요.[/slow][/sad]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_iren_act3.md#node-leave) | `greet` 4번 | 「잘 주무세요. …내일 봬요.」 | 끝 |
| [close](../04_Dialogue_Database/camp_iren_act3.md#node-close) | `greet` 1번 | 이렌이 당신의 어깨에 기대어 눈을 감습니다. 「[whisper]잠깐만요. 숨 쉬는 거예요. …진짜로, 그냥 쉬는 거예요.[/whisper]」 | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_iren_act3.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_iren_act3.md#node-close_end) | `close` 2번 | 이렌은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 iren_convoy

전체 분기: [iren_convoy](../04_Dialogue_Database/iren_convoy.md) · 기획 메모: [C-이렌-1] 악 루트: 헌납 호송 길. 가고 싶지 않다는 노인 하스킨. 놓아주기(iren_let_one_go)/끝까지(iren_convoy_complete). 이렌은 여기서 합류하지 않는다 — 그날 밤 캠프로 찾아온다(recruit_iren_camp).

- 언제: 구역 진입: 바르탄 영지 구역 「황혼 경계」(`border`) · 필요한 인물 `iren` · 우선순위 10 — `act1_refugees_given` 그리고 꺼짐(`iren_convoy_complete`) 그리고 꺼짐(`iren_let_one_go`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/iren_convoy.md#node-greet) | 시작 | 경계를 앞둔 마지막 언덕에서, 줄 가운데 있던 노인 하나가 주저앉습니다. 하스킨: 「난 안 가오. 아파도 좋소. 손녀가 바르탄에 있소. [tremble]아파도 그 애 얼굴 보다 죽겠소.[/tremble]」 이렌이 무릎을 꿇고 노인의 손을 잡습니다. 그러고는 어떻게 할지 묻는 듯 당신을 올려다봅니다. | `ask`, `complete`, `let_go` |
| [ask](../04_Dialogue_Database/iren_convoy.md#node-ask) | `greet` 3번 | 이렌이 눈을 깜빡입니다. 「[surprise]저요? …저는 모셔 가고 싶어요. 그게 자비니까요. 그런데 이분 손이, 차갑고 자꾸 떨려요. 제 손도 이랬거든요. 그래서… 모르겠어요. 당신이 정해 주세요.[/surprise]」 | `complete`, `let_go` |
| [let_go](../04_Dialogue_Database/iren_convoy.md#node-let_go) | `greet` 1번; `ask` 1번 | 이렌의 숨이 멎었다가 다시 이어집니다. 「…[slow]한 분쯤은요.[/slow] 저녁은 한 분쯤은 기다릴 수 있으니까요.」 이렌이 줄을 풀어 주자 노인은 비틀거리며 언덕을 내려갑니다. 이렌은 그 등이 보이지 않을 때까지 서 있습니다. | `go_on`, `refuse` |
| [complete](../04_Dialogue_Database/iren_convoy.md#node-complete) | `greet` 2번; `ask` 2번 | 이렌이 노인을 부축해 일으킵니다. 「[smile]그래요. 그게 자비예요. 아프지 않을 거예요. 정말이에요. 저도 넘기 전엔 울었는데, 넘어가니까 안 아팠어요.[/smile]」 노인은 그 말을 들으면서 웁니다. 이렌은 끝까지 노인의 손을 놓지 않습니다. | `go_on`, `refuse` |
| [refuse](../04_Dialogue_Database/iren_convoy.md#node-refuse) | `let_go` 1번; `complete` 1번 | 「아니에요.」 이렌이 줄 쪽을 봅니다. 다들 그의 손을 보고 있습니다. 「이분들은 아직 걷고 계세요. 넘으실 때까지는 제가 옆에 있어야 해요. 말씀은 고마워요. [smile]발 조심하세요. 여기서부터는 돌이 안 굴러요, 멈춰 있어서. 걸리면 그냥 넘어져요.[/smile]」 | 끝 |
| [go_on](../04_Dialogue_Database/iren_convoy.md#node-go_on) | `let_go` 2번; `complete` 2번 | 이렌이 줄 맨 앞으로 돌아갑니다. 걸음을 떼기 전에 당신 쪽을 한 번 봅니다. 무슨 말을 하려다가, 숨을 쉬는 것을 잊은 사람처럼 잠깐 멈췄다가, 그냥 고개를 숙입니다. | 끝 |

### 대화 iren_last

전체 분기: [iren_last](../04_Dialogue_Database/iren_last.md) · 기획 메모: [C-이렌-3] 해시계탑 꼭대기. 해가 지려 할 때 이렌이 검을 뽑음. 끝을 고름(iren_chose_end) / 왕의 기사(iren_kept_by_king) / 주인공에게 애원(iren_begged_player).

- 언제: 이어지는 장면(깃발이 켜지면 자동): 해시계탑 · 우선순위 40 — (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) 그리고 [동행: iren]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/iren_last.md#node-greet) | 시작 | 이렌이 검을 뽑아 듭니다. 자루를 쥔 손끝 너머로 쇠가 비쳐 보입니다. 「[sad]미안해요. 정말로요. [tremble]저는 죽는 게 무서워요.[/tremble] 당신은 안 무서우세요? 그럼… 당신이 이상한 거예요.[/sad]」 | `begged`, `end`, `fight`, `king` |
| [end](../04_Dialogue_Database/iren_last.md#node-end) | `greet` 1번 성공; `greet` 2번 성공; `greet` 3번 성공 | 당신을 향하던 검끝이 천천히 내려갑니다. 「[smile]…그러네요. 보고 싶어요. 우리 별. 깜빡이는 거.[/smile]」 이렌은 검을 바닥에 내려놓습니다. 그러고는 숨이 멎어서, 바람 소리만 들립니다. 그러다 이렌이 숨을 들이쉽니다. 다 들리게, 크게 들이쉽니다. | 끝 |
| [begged](../04_Dialogue_Database/iren_last.md#node-begged) | `greet` 4번 | 이렌이 당신 앞에 무릎을 꿇습니다. 그런데 검은 아직 손에 쥐고 있습니다. 「[tremble]살려 주세요.[/tremble] 당신이 신이 되면… 저를 살려 주세요. 첫 번째로요. 저, 한 번도 첫 번째였던 적이 없어요.」 | 끝 |
| [king](../04_Dialogue_Database/iren_last.md#node-king) | `greet` 5번 | 이렌이 베스페론 곁으로 걸어가 나란히 섭니다. 검끝은 해 쪽을 향하고 있는데, 무언가를 지키는 사람의 자세입니다. 「첫 번째 기사. …좋은 말이네요.」 | 끝 |
| [fight](../04_Dialogue_Database/iren_last.md#node-fight) | `greet` 1번 실패; `greet` 2번 실패; `greet` 3번 실패; `greet` 6번 | 「밤이 오면, [fade]저는 없어요.[/fade] …미안해요. 아프지 않게 할게요.」 이렌의 숨이 멎습니다. 그리고 검이 움직입니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [camp_last_night/iren](../04_Dialogue_Database/camp_last_night.md#node-iren) | — | 「[smile]별 얘기는 내일 밤에 해요. [whisper]그때는 보일 테니까요.[/whisper][/smile]」 |
| 대화 [camp_last_night/iren](../04_Dialogue_Database/camp_last_night.md#node-iren) | [동료가 가장 많이 본 표식: iren_mercy] | 「당신은 끝까지 손을 놓지 않더군요. 저는 안 놓는 법만 배웠어요. 보내는 법은 [slow]당신한테 배웠고.[/slow]」 |
| 대화 [camp_last_night/iren](../04_Dialogue_Database/camp_last_night.md#node-iren) | [동료가 가장 많이 본 표식: iren_order] | 「정해진 대로 하는 게 편하죠. 저도 그랬어요. 원장님이 정하시면 저는 손만 잡으면 됐으니까.」 |
| 대화 [camp_last_night/iren](../04_Dialogue_Database/camp_last_night.md#node-iren) | [동료가 가장 많이 본 표식: iren_cruelty] | 「[sad]당신 곁에서 죽은 사람들은 손이 차가웠어요. 제가 잡아 봤거든요. …[whisper]그것도 저녁이긴 하네요.[/whisper][/sad]」 |
| 대화 [camp_last_night/iren_1](../04_Dialogue_Database/camp_last_night.md#node-iren_1) | — | 「[smile]…그럼 [slow]한 번은 돌아올게요.[/slow] 잡은 손이 있으면 길을 안 잃는다고, 제가 남들한테 백 번쯤 말했거든요. 맞는지 한번 보죠.[/smile]」 |
| 대화 [camp_last_night/iren_2](../04_Dialogue_Database/camp_last_night.md#node-iren_2) | — | 「잠깐 쉰 거예요. …세고 있었어요? [whisper]미안해요, 걱정하게 해서.[/whisper]」 |
| 대화 [camp_last_night/iren_3](../04_Dialogue_Database/camp_last_night.md#node-iren_3) | — | 「[smile]양파요. 구운 거. 안에서는 아무것도 안 타거든요. 탄 데가 제일 맛있었어요.[/smile]」 |
| 대화 [camp_last_night/iren_love](../04_Dialogue_Database/camp_last_night.md#node-iren_love) | — | 「내일 제가 이상한 말을 하면, 이걸 보여 주세요.」 |
| 대화 [clash_orso_iren/greet](../04_Dialogue_Database/clash_orso_iren.md#node-greet) | — | 「[sad]…저희는 떠나는 분만 적었어요. 남은 분을 적는 칸은, 없었어요.[/sad]」 |
| 대화 [clash_orso_iren/with_leaver](../04_Dialogue_Database/clash_orso_iren.md#node-with_leaver) | — | 「[wary]…어머님 성함을, 여쭤봐도 될까요?[/wary]」 |
| 대화 [night_anchor/iren](../04_Dialogue_Database/night_anchor.md#node-iren) | — | 「괜찮아요. 해가 움직이니까 제 병도 조금 움직였나 봐요.」 |
| 대화 [night_anchor/iren](../04_Dialogue_Database/night_anchor.md#node-iren) | [love: iren] | 「하루만큼 늙었어요, 오늘.」 |
| 대화 [night_anchor/iren](../04_Dialogue_Database/night_anchor.md#node-iren) | 꺼짐([favor: iren_0]) | 「축하드려요. 저는 조금 일찍 누울게요.」 |
| 대화 [night_border/iren](../04_Dialogue_Database/night_border.md#node-iren) | — | 「돌아왔네요. 여기서는 숨쉬기가 편해요.」 |
| 대화 [night_border/iren](../04_Dialogue_Database/night_border.md#node-iren) | [love: iren] | 「[whisper]여기서는 제가 오래 살아요. 밖에서는 짧게 살고요. 어디서든, 오늘은 당신 옆이에요.[/whisper]」 |
| 대화 [night_tithe/iren](../04_Dialogue_Database/night_tithe.md#node-iren) | — | 「제가 손을 잡아 드린 분들이 많았어요. 다들 따라오셨죠. [slow]손을 잡으면 따라오니까요.[/slow]」 |
| 대화 [night_tithe/iren](../04_Dialogue_Database/night_tithe.md#node-iren) | [love: iren] | 「[tremble]오늘은 제가 잡으면 안 될 것 같아요.[/tremble]」 |
| 대화 [night_tithe/iren](../04_Dialogue_Database/night_tithe.md#node-iren) | 꺼짐([favor: iren_0]) | 「주무세요. 정말로요.」 |
| 대화 [spare_anchor/iren](../04_Dialogue_Database/spare_anchor.md#node-iren) | — | 「…죽지 않고, 영원히 멈추는 거죠. 제가 원하던 거였어요.」 |
| 대화 [spare_anchor/iren](../04_Dialogue_Database/spare_anchor.md#node-iren) | — | 「[smile]따뜻하네요. 이렇게 될 줄은 몰랐는데. 가요. 올라가요. 별은… [fade]다음에.[/fade][/smile]」 |
| 대화 [sw_ain/iren](../04_Dialogue_Database/sw_ain.md#node-iren) | — | 「[smile]대위였어. 마지막엔.[/smile]」 |
| 대화 [sw_ain/iren](../04_Dialogue_Database/sw_ain.md#node-iren) | — | 「[smile][whisper]응. 거짓말이야.[/whisper][/smile]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [db_pim_bell](../04_Dialogue_Database/db_pim_bell.md) | `db_bell_right` | 끝났다고 말해 주는 소리였네요. 아직 못 들은 분들한테… 그걸 한 번만 말해 주면 됐던 거예요. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `bargain_for_iren` | (무릎을 꿇은 채 일어나지 않는다.) |
| [gw_mother](../04_Dialogue_Database/gw_mother.md) | `gw_mother_asleep` | 배가 고픈 게 죄는 아니잖아요. 그래도… 재워 줘서 다행이에요. 자는 동안은 안 고플 테니까요. |
| [lg_roen](../04_Dialogue_Database/lg_roen.md) | 조건 없음(항상) | 묻지 않고 거두면 빼앗는 거라고 하시네요. …저도, 물은 적이 없어요. |
| [lm_after](../04_Dialogue_Database/lm_after.md) | 꺼짐(`lm_sand_burned`) | 마흔 날이래요. 그 안에 해가 지면, 저분들은 숨을 안 사도 돼요. …서둘러요, 우리. |
| [lm_pim](../04_Dialogue_Database/lm_pim.md) | 꺼짐(`lm_share`) | 쉰둘까지 세던 아이였어요. …이제는 걸음을 세네요. |
| [nh_harun](../04_Dialogue_Database/nh_harun.md) | `nh_harun_down` | 끝나는 게 무서워서… 남들을 먼저 끝냈네요. 저는 저분이 하나도 낯설지 않아요. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_bad_customer` | (`leonic_dark` 또는 `leonic_stood_by_father`) | 이렌 콜: 당신 아버지는 좋은 고객이에요.<br>레오닉 바르탄: …모자를 좀 써야겠군요.<br>이렌 콜: 이미 쓰고 있어요.<br>레오닉 바르탄: 더 깊이요. |
| `banter_did_you_ask` | `act2_started` | 토르방 하르크: 그 안에 있는 사람들. 물어봤나. 가고 싶은지.<br>이렌 콜: 당신 딸은 물어봤나요?<br>토르방 하르크: …아니.<br>이렌 콜: 저도요. |
| `banter_counting_breath` | 항상 | 티스 마르로우: 방금 숨 안 쉬었죠.<br>이렌 콜: 쉬는 거예요.<br>티스 마르로우: 그건 내가 써먹어야겠다. '안 훔쳤어요. 쉬는 거예요.' |
| `banter_your_illness` | 항상 | 이세른 몰라스: 당신 병은 멈춘 게 아니라 늘어난 거예요.<br>이렌 콜: 알아요.<br>이세른 몰라스: …아는 사람한테 말한 건 처음이네요.<br>이렌 콜: 말해 주는 사람도 처음이에요. |
| `banter_holding_hands` | 항상 | 브루나 오스케: 손 잡는 거, 우리 사제들이랑 똑같네요.<br>이렌 콜: 저는 보내 드리려고 잡는 게 아니에요.<br>브루나 오스케: 알아요. 그래서 무서운 거예요. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| HP 50% — 「이렌 — 맹세를 버린다」 | 왕께 드린 맹세였다. 이제 나한테 남은 건 이 칼뿐이야. | `data/monsters/iren_foe.json:1` |
| HP 15% 이하에서 물러날 때(저녁의 집 본원) | …여기까지예요. 원장님을… 부탁드려요. | `data/maps/house_of_evening.json:132` |
| HP 15% 이하에서 물러날 때(바르탄 영지) | …여기까지입니다. 경계 안에서 다시 뵙지요. | `data/maps/vartan_march.json:271` |
| 마지막 전투의 약속 발동(상대 vesperon) | 손, 놓지 마세요. 한 번은 돌아올게요. | `data/content/vows.json:75` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `iren_walked` | 깃발 `iren_walked_out` | 이렌은 숨을 세며 떠났습니다. 길에서 쓰러진 사람들이 흰 천을 덮고 깨어났다고 합니다. [slow]누가 덮어 주었는지는 아무도 보지 못했습니다.[/slow] |
| `iren_1` | (깃발 `iren_made_anchor` 그리고 깃발 `world_sun_set`) | 해가 지는 순간, 이렌을 묶고 있던 빛줄기가 풀렸습니다. 이렌은 닻의 자리에 선 채 10년 만에 [gold]별[/gold]을 보았습니다. 그러고는 [fade]숨을 거두었습니다.[/fade] |
| `iren_2` | 깃발 `iren_made_anchor` | 이렌은 예비 닻이 되었습니다. 이제 죽지 않고 영원히 멈춰 있습니다. |
| `iren_3` | 깃발 `iren_kept_by_king` | 이렌은 베스페론의 첫 기사가 되었고, 병도 나았습니다. 이제 그는 영원히 삽니다. 다만 [slow]누구의 손도 잡지 않습니다.[/slow] |
| `iren_4` | (깃발 `iren_begged_player` 그리고 깃발 `player_erased_endings`) | 새 신은 이렌을 가장 먼저 살렸습니다. 이렌은 새 신의 첫 기사가 되었습니다. 그가 누군가의 첫 번째가 된 것은 그때가 처음이었습니다. |
| `iren_5` | 깃발 `iren_begged_player` | 이렌은 새 신이 닫은 첫 하루와 함께, 별을 보며 숨을 거두었습니다. 그리고 이렇게 말했습니다. 이렌: 「괜찮아요. [fade]다들 언젠가는 그러니까요.[/fade]」 |
| `iren_6_haskin` | (깃발 `iren_chose_end` 그리고 깃발 `world_sun_set` 그리고 깃발 `iren_let_one_go`) | 해가 지고, 이렌은 10년 만에 [gold]별[/gold]을 보았습니다. 그는 고향 별을 가리키며, 자기가 데려갔던 사람들의 이름을 끝까지 외다가 숨을 거두었습니다. 마지막 이름은 하스킨이었습니다. [slow]데려가지 않은 사람입니다.[/slow] |
| `iren_6` | (깃발 `iren_chose_end` 그리고 깃발 `world_sun_set`) | 해가 지고, 이렌은 10년 만에 [gold]별[/gold]을 보았습니다. 그는 고향 별을 가리키며, 자기가 데려갔던 사람들의 이름을 끝까지 외다가 숨을 거두었습니다. 마지막 이름은 [slow]그 자신의 이름이었습니다.[/slow] |
| `iren_7` | 깃발 `iren_chose_end` | 이렌은 검을 내려놓았습니다. 해는 지지 않았고, 별도 뜨지 않았습니다. 이제 그는 아무도 데려가지 않는 기사가 되어, 끝나지 않는 저녁 속을 걷습니다. |
| `iren_8` | (깃발 `iren_fought_last` 그리고 깃발 `world_sun_set`) | 이렌은 숨을 멈춘 채 쓰러져 해가 지기를 기다렸습니다. 마지막 순간에 그는 검을 놓았습니다. 그러자 [gold]별[/gold]이 떴습니다. |
| `iren_9` | (깃발 `iren_turned` 그리고 깃발 `world_sun_set`) | 해시계탑 아래에서 이렌은 깨어난 사람들의 손을 하나씩 잡아 주고 있었습니다. 그러다 고개를 들어 [gold]별[/gold]을 보았습니다. |
| `iren_10` | (깃발 `iren_freed_kept` 그리고 깃발 `world_sun_set`) | 해시계탑 아래에서 이렌은 깨어난 사람들의 손을 하나씩 잡아 주고 있었습니다. 그러다 고개를 들어 [gold]별[/gold]을 보았습니다. |
| `iren_11` | 깃발 `iren_recruited` | 이렌은 저녁의 집으로 돌아갔습니다. 그리고 첫 줄에 있는 자기 이름표 앞에 섰습니다. [slow]아주 오래 서 있었습니다.[/slow] |
| `love_iren_sun` | (깃발 `iren_chose_end` 그리고 깃발 `world_sun_set`) | 그 밤, 이렌은 당신의 손을 잡고 별을 보았습니다. 하늘이 다 어두워질 때까지 손목의 흰 천은 풀리지 않았습니다. 그의 마지막 숨은 병 때문에 멎은 것이 아니었습니다. [slow]웃느라 길어진 숨이었습니다.[/slow] |
| `love_iren_endless` | 깃발 `world_endless` | 해가 지지 않아 이렌은 삽니다. 숨이 멎을 때마다 당신이 손등을 두 번 두드리고, 그때마다 그가 돌아옵니다. [slow]둘 다 횟수는 세지 않습니다.[/slow] |
