# 티스 마르로우 (tis)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 티스 마르로우 |
| 영어 이름 | Tis Marlowe |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 파티 합류 가능 |
| 전투 능력 | 동료 클래스 로그, 배경·종족 {"background": "charlatan", "skills": ["acrobatics", "perception", "investigation", "stealth"]} |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis)이(가) 켜진다. |
| 관련 퀘스트 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)(퀘스트 단계 seer, 퀘스트 단계 tis, 퀘스트 단계 tis_fled); [마지막 인사](../05_Quest_Database/cq_tis.md)(퀘스트 단계 curtain (완료), 퀘스트 단계 end_tis_left (완료), 퀘스트 단계 family, 퀘스트 단계 father, 퀘스트 단계 last_lie (완료), 퀘스트 단계 night, 퀘스트 단계 own, 퀘스트 단계 scared, 퀘스트 단계 tis_left, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 기만 +1, 자유 +1, 자비 +1, 질서 -1, 잔혹 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 사라진 사람의 목소리를 흉내 내 유족에게 파는 사기꾼 — 집에서는 매일 밤 사라진 엄마 목소리로 아버지를 재운다. `docs/story/companions.md:129`
- 원하는 것:** 엄마를 찾아 아버지에게 데려가 거짓말을 끝내기. **필요한 것:** 거짓말 없이도 사랑받을 수 있다고 믿기. `docs/story/companions.md:130`
- 버릇:** 동전을 손가락 사이로 굴린다(한 번도 안 떨어뜨림). 곁에 있는 사람 말투를 따라 한다 — 2막부터 대사에 주인공 말버릇(주인공이 자주 고른 선택지 꼬리표: 설득이면 "자, 그러니까", 위협이면 "됐고")이 섞인다(엔진 없음 → 2막 대사에 '주인공 흉내' 대사 하나만 고정으로). `docs/story/companions.md:131`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 다리 통행소 | 76,75 | `tis` | 동료 | 꺼짐(`tis_fled_toll`) | [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | `data/maps/ashbrook_vale.json:94` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 59,105 | `tis` | 동료 | `tis_fled_toll` 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) | [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) | `data/maps/vartan_march.json:310` |

겉모습: 몬스터·클래스 기본 인형

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_tis/coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) | 동료 영입: 티스 마르로우 |
| [recruit_tis/covered](../04_Dialogue_Database/recruit_tis.md#node-covered) | 동료 영입: 티스 마르로우 |
| [recruit_tis/outconned](../04_Dialogue_Database/recruit_tis.md#node-outconned) | 동료 영입: 티스 마르로우 |
| [recruit_tis/mark](../04_Dialogue_Database/recruit_tis.md#node-mark) | 동료 영입: 티스 마르로우 |
| [recruit_tis_camp/join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) | 동료 영입: 티스 마르로우 |
| [camp_tis_act2/expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) | 파티 이탈: 티스 마르로우 |

## 상황별 대사 전문

### 대화 recruit_tis

전체 분기: [recruit_tis](../04_Dialogue_Database/recruit_tis.md) · 기획 메모: [1-09] 다리 통행소 산적들 틈의 '점쟁이' 티스. 통찰로 정체를 알아채면 협박·덮어 주기·되속이기로 영입. 산적에게 고자질하면 달아남(tis_fled_toll — 바르탄 캠프에서 재등장).

- 언제: 잿개울 골짜기의 티스 마르로우에게 말 걸기(칸 76,75) — 꺼짐(`tis_fled_toll`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_tis.md#node-greet) | `fortune` 3번; `fortune_paid` 1번; `voice` 1번 | 「[grin]오, 손님! 운명 봐 드릴까? 산적 나리들 단골집이라 할인은 없는데 정확도는 보장해. 어머, 손등에 해가 반쯤 걸렸네. 이런 손금은 특별 요금… 아, 이거 손금이 아니구나.[/grin]」<br>— 자동 판정 `tis_not_bandit`: 이 점쟁이는 산적들이 웃을 때마다 반 박자 늦게 따라 웃습니다. 그러면서도 손은 통행세 자루 곁을 떠나지 않습니다.<br>— 자동 판정 `tis_glove_mark`: 장갑 끝이 살짝 들린 틈으로 [gold]잿빛 반원[/gold]이 비쳐 보입니다. | `caught`, `fortune`, `leave`, `mark`, `tl_stash`, `tl_trade` |
| [fortune](../04_Dialogue_Database/recruit_tis.md#node-fortune) | `greet` 1번 | 티스가 눈을 감습니다. 그러더니 갑자기 늙은 남자처럼 갈라진 목소리가 나옵니다. 「'[wave]길 위에서 잃은 걸 길 끝에서 찾으리라.[/wave]'」 잠시 뒤 티스가 한쪽 눈만 뜨고 당신을 살핍니다. 「…뭐, 웬만하면 다 맞는 말이야. 동전 한 닢.」 | `fortune_paid`, `greet`, `voice` |
| [fortune_paid](../04_Dialogue_Database/recruit_tis.md#node-fortune_paid) | `fortune` 1번 | 「고마워. 어머, 이거 오늘 번 것 중에 유일하게 정직한 돈이네. 따로 넣어 둬야지.」 | `greet` |
| [voice](../04_Dialogue_Database/recruit_tis.md#node-voice) | `fortune` 2번 | 티스가 웃기는 하는데, 그 웃음이 반 박자 늦습니다. 「[smile]재주야, 재주. 돌아가신 분 목소리로 한 말씀 해 드리면 다들 울면서 지갑을 열거든. 할아버지는 두 닢, 남편은 다섯 닢. …방금 그건 누구 건지 몰라. [whisper]안 배운 건데.[/whisper][/smile]」 | `greet` |
| [caught](../04_Dialogue_Database/recruit_tis.md#node-caught) | `greet` 2번; `tl_trade` 1번; `tl_stash` 1번 | 티스의 입은 여전히 웃고 있는데, 목소리만 뚝 떨어집니다. 「[wary][whisper]…목소리 낮춰. 저 나리들, 숫자 세는 건 느려도 칼은 빨라.[/whisper] 얼마야? 반? 삼 분의 일?[/wary]」 | `calls_bluff`, `coerced`, `covered`, `exposed`, `laughs`, `leave`, `outconned` |
| [coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) | `caught` 1번 성공 | 「[grin]어머, 협박이네. 다정하기도 하지. 좋아, 따라갈게. 대신 앞으로 지갑은 자주 세어 봐. 나는 매일 셀 거니까.[/grin]」 | 끝 |
| [covered](../04_Dialogue_Database/recruit_tis.md#node-covered) | `caught` 2번 | 티스의 웃음이 잠깐 사라졌다가 돌아옵니다. 이런 대답은 예상하지 못한 모양입니다. 「[surprise]…공짜는 싫은데. 그럼 빚으로 달아 둬. 나 빚은 꼭 갚아. 돈으로는 안 갚고.[/surprise]」 | 끝 |
| [outconned](../04_Dialogue_Database/recruit_tis.md#node-outconned) | `caught` 3번 성공 | 티스가 눈을 동그랗게 뜨고 당신을 봅니다. 「[surprise]당신… 거짓말 [b]진짜[/b] 못한다.[/surprise]」 그러고는 참지 못하고 킥킥 웃습니다. 「[grin]근데 얼굴 하나 안 빨개지네? 그건 돈 주고도 못 배워. 털지는 말고 그냥 같이 가자. 다들 당신만 쳐다볼 테니까, 난 그 옆이 제일 안전하겠어.[/grin]」 | 끝 |
| [calls_bluff](../04_Dialogue_Database/recruit_tis.md#node-calls_bluff) | `caught` 1번 실패 | 티스가 팔짱을 끼고 당신을 빤히 봅니다. 하나도 겁먹지 않은 얼굴입니다. 「[proud]해 봐. 크게. 누구 말을 믿겠어? 단골 점쟁이야, 떠돌이야? …그래도 표정은 좋았어. 동전 한 닢어치. 마음 바뀌면 와.[/proud]」 | 끝 |
| [laughs](../04_Dialogue_Database/recruit_tis.md#node-laughs) | `caught` 3번 실패 | 「[grin]푸흡. 미안, 미안. '[wave]나도 저 자루 보고 왔어.[/wave]'[/grin]」 티스의 입에서 당신 목소리가 나왔습니다. 토씨 하나, 숨 쉬는 데까지 똑같습니다. 「[grin]계속해 봐. 응원할게.[/grin]」 | 끝 |
| [exposed](../04_Dialogue_Database/recruit_tis.md#node-exposed) | `caught` 4번 | 티스가 당신보다 더 크게 외칩니다. 「[surprise][shout]아이고 나리들![/shout] 이 사람들이 자루를 노린대요![/surprise]」 산적 하나가 자루를 들어 무게를 가늠해 보더니 침을 뱉습니다. 산적: 「[grin]야, 점쟁이. 느그 어미가 손버릇을 그렇게 가르치디?[/grin]」 그 말에 티스의 웃음이 뚝 끊깁니다. 산적들이 당신을 노려보는 사이, 티스는 다리 밑으로 사라지고 없습니다. | 끝 |
| [mark](../04_Dialogue_Database/recruit_tis.md#node-mark) | `greet` 3번 | 티스가 얼른 장갑을 고쳐 낍니다. 「[surprise]이건 패션이야. 이번 철 유행. 다들 하나씩…[/surprise]」 점점 빨라지던 말이 툭 끊깁니다. 「[fear]…어젯밤에 생겼어. [b]너도?[/b][/fear]」 농담이 더 나오지 않는 걸 보니 정말 무서웠던 모양입니다. 「[grin]그럼 같은 병이네. 같이 의사 찾으러 갈래? 산적 점쟁이, 슬슬 질렸거든.[/grin]」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_tis.md#node-leave) | `greet` 4번; `caught` 5번 | 「또 와. 다음엔 진짜로 봐 줄게. 아마. 요금은 진짜로 받고.」 | 끝 |
| [tl_trade](../04_Dialogue_Database/recruit_tis.md#node-tl_trade) | `greet` 5번 | 티스의 웃음이 멎더니, 조금 있다가 다른 웃음이 나옵니다. 아까보다 조금 못생긴 웃음인데, 아마 이쪽이 진짜일 겁니다. 「…동업자네. 어디서 배웠어? 아니, 말하지 마. 나도 안 할 거니까.」 | `caught` |
| [tl_stash](../04_Dialogue_Database/recruit_tis.md#node-tl_stash) | `greet` 6번 | 티스가 점괘 판 위에 슬그머니 팔꿈치를 올립니다. 너무 자연스러워서 오히려 수상합니다. 「[wary]무슨 소리야, 손님. …몇 살 때?[/wary]」 | `caught` |

### 대화 recruit_tis_camp

전체 분기: [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) · 기획 메모: [1-14] 통행소에서 달아난 티스(tis_fled_toll)가 바르탄 캠프 과부 이다 곁에 있음. 재영입.

- 언제: 바르탄 영지의 티스 마르로우에게 말 걸기(칸 59,105) — `tis_fled_toll` 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_tis_camp.md#node-greet) | 시작 | 「[grin]어머, 고자질쟁이네. 덕분에 자루는 반밖에 못 챙겼잖아.[/grin]」 티스가 장부라도 펴는 것처럼 당신 앞에 손바닥을 펴 보입니다. 「[grin]그러니까 이번엔 내가 협박할게. '안 데려가면 다리 밑 일 다 떠들고 다닌다.' 어때, 무섭지? 데려갈 거지?[/grin]」 | `join`, `leave`, `mark` |
| [mark](../04_Dialogue_Database/recruit_tis_camp.md#node-mark) | `greet` 2번 | 티스가 장갑을 벗어 손등을 보여 줍니다. 「[sad]…응. 혼자 있으니까 [tremble]무섭더라.[/tremble][/sad]」 장갑을 도로 끼는데 한 번에 들어가지 않아 두 번 만에야 낍니다. 「무섭다고 한 거 어디 가서 말하지 마. 장사 망해.」 | `join` |
| [join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) | `greet` 1번; `mark` 1번 | 「[smile]좋아. 서로 등은 봐 주자. 지갑은 각자 보고.[/smile]」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_tis_camp.md#node-leave) | `greet` 3번 | 「매정하네. 다리 얘기, 한 번에 한 닢씩 받고 팔아야지. 마음 바뀌면 이다 아줌마 천막으로 와.」 | 끝 |

### 대화 camp_tis_act1

전체 분기: [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md) · 기획 메모: 1막 캠프 대화(티스).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) | `father` 1번; `voiced` 1번; `told` 1번; `coerced` 1번; `covered` 1번; `outconned` 1번 | 티스가 손가락 사이로 동전을 굴리고 있습니다. 당신이 다가가는 동안 한 번도 떨어뜨리지 않습니다. 「[grin]왜, 점 봐 줄까? 동료 할인 있어. 1할.[/grin]」 | `coerced`, `covered`, `daily`, `father`, `leave`, `outconned`, `told`, `voiced` |
| [father](../04_Dialogue_Database/camp_tis_act1.md#node-father) | `greet` 1번 | 「열여섯. 경계가 우리 마을을 스치고 간 밤에, 아침에 보니 엄마가 없었어. 아빠가 하도 울길래 커튼 뒤에서 '[wave]나 여기 있어, 페르. 자.[/wave]' 했지. 자더라.」 쉬지 않고 구르던 동전이 여기서 멈춥니다. 「[sad]그 뒤로 매일 밤. 요즘 아빠는 엄마 사라진 걸 날마다 처음 들어. 지금은 옆집 아줌마가 대신해 줘. 나보다 못해. 음이 반이나 높다니까.[/sad]」 | `greet` |
| [voiced](../04_Dialogue_Database/camp_tis_act1.md#node-voiced) | `greet` 2번 | 티스가 장갑 낀 손을 반대쪽 겨드랑이에 끼워 감춥니다. 말이 평소보다 빠른 걸 보니 겁이 난 모양입니다. 「몰라. [tremble]모른다고.[/tremble] 나 바렌 씨 결혼식 안 갔어, 넘어진 것도 처음 들었어, 근데 그게 내 입에서 막 나오는데 어떡해. 사라진 사람들 목소리면… 그 사람들 아직 어딘가 있다는 거잖아. 좋은 소식이야, 그거? 난 모르겠어.」 | `greet` |
| [told](../04_Dialogue_Database/camp_tis_act1.md#node-told) | `greet` 3번 | 「후련하긴. 단골을 하나 날렸는데. …근데 이상하게 가벼워.」 그렇게 말해 놓고 티스는 웃어 버립니다. 「[grin]이러다 정직해지면 어떡해. 굶어 죽어.[/grin]」 | `greet` |
| [coerced](../04_Dialogue_Database/camp_tis_act1.md#node-coerced) | `greet` 4번 | 「[grin]어머, 사과? 협박범이 사과하는 건 처음 보네. 이건 값을 어떻게 매기나.[/grin]」 티스가 진짜인지 확인하듯 동전을 깨물어 봅니다. 「[smile]…받아 줄게. 이자 붙여서.[/smile]」 | `greet` |
| [covered](../04_Dialogue_Database/camp_tis_act1.md#node-covered) | `greet` 5번 | 「아빠 약값. …농담이야.」 동전이 손가락 위를 두 번 더 구르는 동안 티스는 말이 없습니다. 아무래도 농담만은 아닌 것 같습니다. 「반은 진짜. 반값 할인.」 | `greet` |
| [outconned](../04_Dialogue_Database/camp_tis_act1.md#node-outconned) | `greet` 6번 | 「[grin]형편없었지. 눈썹이 다 불던데. 근데 말이야, 거짓말 못하는 손님은 외상을 줘도 돼. 외상 주면 안 되는 건 잘하는 놈들이지. 나 같은.[/grin]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_tis_act1.md#node-daily) | `greet` 7번 | 「[grin]어디 보자아. 저녁. 내일도 저녁. 모레도 저녁. 점쟁이 하기 참 쉬운 동네야. 동전 한 닢.[/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_tis_act1.md#node-leave) | `greet` 8번 | 「[grin]잘 자. 코 골면 흉내 낼 거야.[/grin]」 | 끝 |

### 대화 camp_tis_act2

전체 분기: [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md) · 기획 메모: 2막 캠프 대화(티스). '그 밤' = [C-티스-2] 직후 — 동전을 처음 떨어뜨림. 자기 목소리(tis_own_voice). 폭로하면 떠남.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 20 — `act2_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) | `own` 1번; `not_yet` 1번; `per` 1번; `tricked` 1번; `daily` 1번 | 티스가 손가락 사이로 동전을 굴리고 있습니다. | `daily`, `expose`, `leave`, `night`, `per`, `tricked` |
| [night](../04_Dialogue_Database/camp_tis_act2.md#node-night) | `greet` 1번 | 동전이 티스의 손에서 떨어져 바닥에 구릅니다. 한 번도 놓친 적이 없던 동전인데, 티스는 주울 생각도 하지 않습니다. 「…떨어뜨렸네. 처음이야. 웃긴 게 뭔지 알아? 8년 동안 내가 흉내 낸 그 목소리, 그거 아빠한테 쓰던 목소리야. 나한테 쓰던 게 아니라. 엄마가 날 어떻게 불렀는지는… [fade]기억도 안 나.[/fade]」 | `not_yet`, `own` |
| [own](../04_Dialogue_Database/camp_tis_act2.md#node-own) | `night` 1번 성공 | 티스가 입을 열었다가 그냥 다물고, 다시 엽니다. 이번에 나온 것은 누구의 흉내도 아닙니다. 「…[drop]티스.[/drop]」 티스는 코를 훌쩍이면서 웃습니다. 「[smile]이상하다. 내 목소리가 제일 어색해.[/smile]」 | `greet` |
| [not_yet](../04_Dialogue_Database/camp_tis_act2.md#node-not_yet) | `night` 1번 실패 | 「[tired]다음에. 오늘은 남의 목소리도 안 나와.[/tired]」 티스는 떨어진 동전을 줍는 대신 발로 슬슬 끌어옵니다. | `greet` |
| [per](../04_Dialogue_Database/camp_tis_act2.md#node-per) | `greet` 2번 | 티스는 동전을 굴리지 않고 손안에 꼭 쥐고 있습니다. 「[smile]오늘은 나를 '로웨나'라고 불렀어. 커튼도 없는데. …그냥 '응' 했어. 내 목소리로. 근데 그것도 통하더라.[/smile]」 | `greet` |
| [tricked](../04_Dialogue_Database/camp_tis_act2.md#node-tricked) | `greet` 3번 | 「[tired]'[wave]아빠 아직 버티니?[/wave]' '그럼, 버티지.' 이걸 하루에 여섯 번. 여섯 번이면 단골인데, 단골 할인도 없이.[/tired]」 티스는 동전을 튕기려다가 그만둡니다. 「[tired]나 원래 이 일 잘했는데. 요즘은 [fade]숨이 차.[/fade][/tired]」 | `greet` |
| [expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) | `greet` 4번 | 티스가 웃습니다. 그런데 끝나야 할 데서 웃음이 끝나지 않습니다. 「[smile]아. 그래. 다들 알게 되는 거네. …그럼 난 갈게. 손님들이 다 알면 그 장사는 끝이야.[/smile]」 티스는 정말로 짐을 싸더니, 가기 전에 당신 손에 동전 하나를 쥐여 줍니다. 「거스름돈.」 | 끝 |
| [daily](../04_Dialogue_Database/camp_tis_act2.md#node-daily) | `greet` 5번 | 「[grin]'[wave]내 말투 흉내 내지 마.[/wave]' …어때, 똑같지? 끝에서 턱 드는 것까지. 안 할게. 아마.[/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_tis_act2.md#node-leave) | `greet` 6번 | 「잘 자.」 | 끝 |

### 대화 tis_last_night

전체 분기: [tis_last_night](../04_Dialogue_Database/tis_last_night.md) · 기획 메모: [C-티스-3] 마지막 야영 천막. 아버지 페르의 마지막 밤. 커튼 뒤 엄마 목소리(tis_last_lie) / 커튼을 걷음(tis_curtain_opened).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 50 — `last_night_seen` 그리고 꺼짐(`tis_last_night_seen`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tis_last_night.md#node-greet) | 시작 | 커튼 너머 침상에서 페르가 얕게 숨을 쉬고 있습니다. 해가 지려 하자, 멈춰 있던 병도 다시 흐르기 시작한 겁니다. 페르: 「[fade]로웨나? 거기 있어?[/fade]」 티스는 대답하지 못합니다. 대신 당신의 소매 끝을 잡고 놓지 않습니다. | `curtain`, `lie`, `mother` |
| [lie](../04_Dialogue_Database/tis_last_night.md#node-lie) | `greet` 1번; `greet` 2번 실패; `greet` 3번 실패 | 티스의 입이 '아빠' 하고 부르려는 모양으로 벌어졌다가 닫힙니다. 결국 커튼 뒤에서 나온 것은 엄마 목소리입니다. 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 페르가 그 목소리를 듣고 웃습니다. 페르: 「[smile]…응. 거기 있구나. [fade]다행이다.[/fade][/smile]」 페르는 곧 잠이 듭니다. 아침이 오지 않는 밤 내내, 티스는 커튼 뒤에서 같은 말을 되풀이합니다. | 끝 |
| [curtain](../04_Dialogue_Database/tis_last_night.md#node-curtain) | `greet` 2번 성공; `greet` 3번 성공 | 티스가 커튼을 걷습니다. 이번에는 제 목소리입니다. 「아빠. 나야. [drop]티스.[/drop]」 페르가 눈을 깜박이며 티스를 봅니다. 페르: 「[surprise]…티스? 많이 컸네. 엄마는?[/surprise]」 「[smile]엄마는… 잘 있어. 아빠, 나 이제 거짓말 안 해. 그래서 이 말만 할게. [slow]사랑해.[/slow] …까먹어도 돼. 또 말해 줄게.[/smile]」 페르는 웃으면서 잠이 듭니다. 티스는 커튼을 도로 치지 않습니다. | 끝 |
| [mother](../04_Dialogue_Database/tis_last_night.md#node-mother) | `greet` 4번 | 로웨나가 천막 안으로 들어섭니다. 커튼 앞에서 잠깐 멈추더니, 제 손으로 걷습니다. 로웨나: 「[sad]페르. 나 왔어. 늦었지.[/sad]」 페르가 눈을 뜹니다. 페르: 「[smile]…로웨나. 목소리가 좀 변했네.[/smile]」 티스가 두 손으로 제 입을 틀어막습니다. 8년 동안 흉내 낸 목소리의 진짜 주인이 바로 앞에 있습니다. 막은 손 사이로 웃음이 새더니, 곧 울음이 따라 나옵니다. | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [camp_last_night/tis](../04_Dialogue_Database/camp_last_night.md#node-tis) | — | 「[grin]내일 날씨는 저녁. 마지막으로. 아, 이 예보는 공짜야.[/grin]」 |
| 대화 [camp_last_night/tis](../04_Dialogue_Database/camp_last_night.md#node-tis) | [동료가 가장 많이 본 표식: tis_deceit] | 「[grin]당신 거짓말 늘었더라. 눈도 안 깜박이고. …누가 가르쳤나 몰라.[/grin]」 |
| 대화 [camp_last_night/tis](../04_Dialogue_Database/camp_last_night.md#node-tis) | [동료가 가장 많이 본 표식: tis_freedom] | 「[smile]가둬 놓은 건 다 열고 다녔지, 우리. 새장도, 사람도. 나도 그중 하나인 거 알지?[/smile]」 |
| 대화 [camp_last_night/tis](../04_Dialogue_Database/camp_last_night.md#node-tis) | [동료가 가장 많이 본 표식: tis_order] | 「당신, 규칙대로 하는 거 좋아하잖아. 난 규칙대로 하면 진작 감옥이야. …근데 [slow]왜 안 넘겼어?[/slow]」 |
| 대화 [camp_last_night/tis_1](../04_Dialogue_Database/camp_last_night.md#node-tis_1) | — | 「[surprise]해까지 속인 사람을? …그거 내 평생 제일 큰 판인데. 신호는 당신이 줘. 당신이 앞에서 치면, 내가 뒤에서.[/surprise]」 |
| 대화 [camp_last_night/tis_2](../04_Dialogue_Database/camp_last_night.md#node-tis_2) | — | 「[sad]…[slow]내 거.[/slow] 웃기지. 남의 목소리는 백 개쯤 있는데.[/sad]」 |
| 대화 [camp_last_night/tis_3](../04_Dialogue_Database/camp_last_night.md#node-tis_3) | — | 「[grin]하나나? 통 크네. 좋아. '나 안 무서워.'[/grin]」 |
| 대화 [camp_last_night/tis_3](../04_Dialogue_Database/camp_last_night.md#node-tis_3) | — | 「[sad]…[whisper]방금 그게 그 하나였어.[/whisper][/sad]」 |
| 대화 [clash_torvan_tis/greet](../04_Dialogue_Database/clash_torvan_tis.md#node-greet) | — | 「[grin]그 거짓말 덕에 아무도 안 죽었잖아요, 아저씨. 남는 장사 아니에요?[/grin]」 |
| 대화 [clash_torvan_tis/calmed](../04_Dialogue_Database/clash_torvan_tis.md#node-calmed) | — | 「[smile]…아저씨 거짓말 못 하는 거, 그거 재능이에요. 비싼 재능. 부러워서 그래요, 됐죠?[/smile]」 |
| 대화 [orso_relics/tis](../04_Dialogue_Database/orso_relics.md#node-tis) | — | 「[surprise][tremble]…'바렌'.[/tremble] 이다 아줌마 남편이야. 이 반지.[/surprise]」 |
| 대화 [per_arrives/tis](../04_Dialogue_Database/per_arrives.md#node-tis) | — | 「[sad]아빠.[/sad]」 |
| 대화 [per_arrives/tis](../04_Dialogue_Database/per_arrives.md#node-tis) | — | 「[sad][wave]나 여기 있어, 페르. 자.[/wave][/sad]」 |
| 대화 [tis_ida/tis](../04_Dialogue_Database/tis_ida.md#node-tis) | — | 「[smile]…아, 네. 그랬죠.[/smile]」 |
| 대화 [tis_ida/told](../04_Dialogue_Database/tis_ida.md#node-told) | — | 「[sad]그거… 저였어요. 제 목소리요. 바렌 씨 목소리는 몰라요. 동네 사람들한테 말버릇 물어보고 흉내 낸 거예요. 돈은 돌려드릴게요.[/sad]」 |
| 대화 [tis_ida/knew](../04_Dialogue_Database/tis_ida.md#node-knew) | — | 「…티스예요. [slow]티스 마르로우.[/slow]」 |
| 대화 [tis_ida/voiced](../04_Dialogue_Database/tis_ida.md#node-voiced) | — | 「'[wave]이다. 결혼식 날 내가 넘어졌을 때, 당신이 웃어서 다행이었어. 지금도 웃어.[/wave]'」 |
| 대화 [tis_ida/voiced](../04_Dialogue_Database/tis_ida.md#node-voiced) | — | 「[tremble]나 그런 말 준비 안 했어요.[/tremble]」 |
| 대화 [tis_rowena/slip](../04_Dialogue_Database/tis_rowena.md#node-slip) | — | 「'[wave]나 여기 있어, 페르. 자.[/wave]'」 |
| 대화 [tis_rowena/slip](../04_Dialogue_Database/tis_rowena.md#node-slip) | — | 「[sad]8년 했어. 매일 밤. …엄마 대신.[/sad]」 |
| 대화 [tis_rowena/tricked](../04_Dialogue_Database/tis_rowena.md#node-tricked) | — | 「엄마. 아빠가 [b]죽어 가.[/b] 엄마 이름만 불러.」 |
| 대화 [tis_rowena/caught](../04_Dialogue_Database/tis_rowena.md#node-caught) | — | 「엄마, 아빠가 죽어—」 |
| 대화 [tis_rowena/let_go](../04_Dialogue_Database/tis_rowena.md#node-let_go) | — | 「[smile]손님, 오늘 점괘는요, [fade]그게…[/fade][/smile]」 |
| 대화 [tis_rowena/let_go](../04_Dialogue_Database/tis_rowena.md#node-let_go) | — | 「[sad]…엄마는 여기가 좋대. 그럼 됐어.[/sad]」 |
| 대화 [tis_rowena/exposed](../04_Dialogue_Database/tis_rowena.md#node-exposed) | — | 「걸어 들어왔다고? 여기가 뭐 하는 덴지는 알아? [shout]사람을 땔감으로 쓰는 데야![/shout] 다들 닳고 있다고! 엄마도!」 |
| 대화 [tis_rowena/exposed](../04_Dialogue_Database/tis_rowena.md#node-exposed) | — | 「[shake]시발, 난 8년을 커튼 뒤에서—[/shake]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [db_oda](../04_Dialogue_Database/db_oda.md) | `db_oda_covered` | 거짓말치고는 착한 거짓말이네. 그래서 아무도 환불하러 안 와. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `vesperon_met` | 저 할아버지, 바가지를 하나도 안 씌웠어. 거짓말도 안 하고. 나 그런 장사꾼 처음 봐. 소름 끼쳐. |
| [lg_bask](../04_Dialogue_Database/lg_bask.md) | `lg_sold` | 오백이면 후하지. 후한 게 늘 냄새가 나. |
| [lg_descend](../04_Dialogue_Database/lg_descend.md) | 조건 없음(항상) | 등만 끄면 우린 없는 사람이네. 익숙한 일이야. |
| [lm_arrive](../04_Dialogue_Database/lm_arrive.md) | 조건 없음(항상) | 시간이 돈이라더니, 여긴 진짜로 가격표를 붙여 놨네. |
| [lm_dariya](../04_Dialogue_Database/lm_dariya.md) | 꺼짐(`lm_dariya_free`) | 봤어? 또 세고 있어. 포기한 손님은 안 세거든. 저 사람, 아직 안 졌어. |
| [lm_salome](../04_Dialogue_Database/lm_salome.md) | 꺼짐(`lm_share`) | 저 눈 알아. 앞날까지 다 팔아 치운 사람 눈. 거울에서 몇 번 봤거든. |
| [lm_trick](../04_Dialogue_Database/lm_trick.md) | `lm_heist_returned` | 도둑이 거짓말 못 하는 순간이 딱 하나 있어. 방금 그거. |
| [nh_hesta](../04_Dialogue_Database/nh_hesta.md) | `nh_hesta_lie` | 지금까지 팔린 거짓말 중에 제일 비싸네. 저 사람, 평생 동쪽으로 걸을걸. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_god_invoice` | `bruna_goddess_released` | 티스 마르로우: 신 장례 치른 거, 돈은 받았어요?<br>브루나 오스케: 받을 데가 없잖아.<br>티스 마르로우: 내가 청구서 써 줄까요? 목소리 흉내로.<br>브루나 오스케: …써 봐요. 그분 목소리로. |
| `banter_mister` | `torvan_daughter_woken` | 토르방 하르크: 그 애가 날 아저씨라고 부른다.<br>티스 마르로우: 아저씨 맞잖아요.<br>토르방 하르크: …그렇지.<br>티스 마르로우: 나중에 바꿔 부르면, 그때 울어요. 지금 말고. |
| `banter_same_illness` | (`tis_mother_tricked` 또는 `tis_mother_let_go` 또는 `tis_mother_exposed`) | 이세른 몰라스: 부치지 못한 편지와 흉내 낸 목소리는 같은 병이에요. 없는 사람한테 말 거는 병.<br>티스 마르로우: 치료법은요?<br>이세른 몰라스: 몰라요. 알면 내가 먼저 먹었죠. |
| `banter_your_mother` | (`tis_mother_tricked` 또는 `tis_mother_let_go` 또는 `tis_mother_exposed`) | 브루나 오스케: …괜찮아?<br>티스 마르로우: 네 가지 대답이 있어요. 어느 걸로 할까요?<br>브루나 오스케: 안 하는 걸로.<br>티스 마르로우: …그건 처음 팔아 보네. |
| `banter_partners` | 항상 | 오르소 케인: 목소리 흉내로 돈 번다며. 동업할까? 내가 물건, 네가 사연.<br>티스 마르로우: …난 그만뒀어요.<br>오르소 케인: 나도 그 말 백 번 했어. |
| `banter_mourner` | 항상 · 맵 바르탄 영지, 잿개울 골짜기, 숲 여울 | 브루나 오스케: 너 지난번 그 과부 장례식에 있었지.<br>티스 마르로우: …조문객이었어요. 아주 진심인.<br>브루나 오스케: 부조는 얼마 했는데.<br>티스 마르로우: … |
| `banter_angry_voice` | 항상 | 티스 마르로우: '뭐.'<br>토르방 하르크: …<br>티스 마르로우: 아저씨 목소리, 우리 아빠랑 비슷해요. 화난 척하는 거.<br>토르방 하르크: 화난 척 아니다.<br>티스 마르로우: 그것도 똑같아. |
| `banter_coin` | 항상 | 레오닉 바르탄: 그 동전은 한 번도 안 떨어뜨리십니까?<br>티스 마르로우: 내기할래요?<br>레오닉 바르탄: …아버지가 내기는 이길 때만 하라고 하셨습니다.<br>티스 마르로우: 우리 아빠도요. 근데 우리 아빤 맨날 졌어요. |
| `banter_shadow_late` | 항상 | 티스 마르로우: 그림자가 또 늦었어요.<br>레오닉 바르탄: 알고 있습니다. 예의가 없는 편이라.<br>티스 마르로우: 난 걔 마음에 드는데. 눈치 보다 따라오는 거잖아. |
| `banter_lie_count` | 항상 | 티스 마르로우: 오늘 거짓말 세 번 했어요.<br>이세른 몰라스: 네 번이에요.<br>티스 마르로우: …이거까지 세면요?<br>이세른 몰라스: 네. |
| `banter_last_street` | `act3_started` · 맵 왕도 칼레단 | 티스 마르로우: 저 사람들, 다 깨면 배고프겠다.<br>브루나 오스케: 15년 치요.<br>티스 마르로우: 빵집부터 깨우자고 해요, 우리. |
| `banter_counting_breath` | 항상 | 티스 마르로우: 방금 숨 안 쉬었죠.<br>이렌 콜: 쉬는 거예요.<br>티스 마르로우: 그건 내가 써먹어야겠다. '안 훔쳤어요. 쉬는 거예요.' |
| `banter_sleeve` | 항상 | 사이라 벨: 내 장갑 훔쳤지.<br>티스 마르로우: 돌려놨잖아요.<br>사이라 벨: 왜 돌려놨어.<br>티스 마르로우: 안에 해가 있던데요. 난 해는 안 팔아요. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| 마지막 전투의 약속 발동(상대 vesperon) | 신호 봤어. 내가 뒤에서. | `data/content/vows.json:19` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `tis_1` | 깃발 `tis_left` | 티스는 떠났습니다. 변경 어딘가에 '목소리를 팔지 않는 대필꾼'이 있다는 소문이 돕니다. 정말인지 확인한 사람은 아직 없습니다. |
| `tis_2` | (깃발 `tis_last_lie` 그리고 깃발 `mark_spread_3` 그리고 깃발 `world_endless`) | 표식은 끝내 티스를 삼켰습니다. 티스는 끝나지 않는 저녁의 '망자의 입'이 되어, [wave]수백 명의 목소리[/wave]로 말합니다. 자기 목소리는 [fade]잊어버렸습니다.[/fade] |
| `tis_3` | (깃발 `tis_mother_let_go` 그리고 깃발 `world_endless`) | 티스는 고요골로 들어가 엄마 곁에 앉았습니다. 거기서 티스는 [slow]다시는 연기하지 않아도 되는 딸[/slow]이 되었습니다. |
| `tis_4` | (깃발 `tis_curtain_opened` 그리고 깃발 `tis_family_together` 그리고 깃발 `world_sun_set`) | 페르는 그 밤을 넘기지 못했습니다. 그래도 마지막으로 들은 것은 [slow]진짜 목소리 둘[/slow]이었습니다. 티스와 로웨나는 장례를 함께 치렀고, 함께 울었습니다. |
| `tis_5` | (깃발 `tis_curtain_opened` 그리고 깃발 `world_sun_set`) | 티스는 고향에서 대필꾼이 되었습니다. 편지마다 맨 끝에 자기 진짜 이름을 씁니다. 유족이 죽은 사람의 목소리를 부탁하면 거절하고, 대신 [slow]같이 울어 줍니다.[/slow] |
| `tis_6` | (깃발 `tis_curtain_opened` 그리고 깃발 `world_endless`) | 페르는 그 밤을 넘겼고, 그다음 밤도 넘겼습니다. 해가 지지 않으니까요. 티스는 밤마다 커튼을 걷고 [slow]자기 목소리로[/slow] 아버지를 재웁니다. 아버지는 매번 처음 듣는 것처럼 웃습니다. |
| `tis_7` | 항상(앞의 것이 모두 안 맞을 때) | 티스는 다시 장사를 시작했습니다. 이제는 표식 없이 원래 실력으로만 합니다. 손님들은 예전만큼 울지 않습니다. 티스는 그게 다행이라고 생각합니다. |
