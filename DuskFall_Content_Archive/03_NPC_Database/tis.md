# 티스 마르로우 (tis)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 티스 마르로우 |
| 영어 이름 | Tis Marlowe |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [초소 지하 감방](../02_World_and_Maps/tithe_cells.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 파티 합류 가능 |
| 전투 능력 | 동료 클래스 로그, 배경·종족 {"background": "charlatan", "skills": ["acrobatics", "perception", "investigation", "stealth"]} |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis)이(가) 켜진다. |
| 관련 퀘스트 | [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md)(퀘스트 단계 seer, 퀘스트 단계 tis, 퀘스트 단계 tis_fled); [마지막 인사](../05_Quest_Database/cq_tis.md)(퀘스트 단계 curtain (완료), 퀘스트 단계 end_tis_left (완료), 퀘스트 단계 family, 퀘스트 단계 father, 퀘스트 단계 last_lie (완료), 퀘스트 단계 night, 퀘스트 단계 own, 퀘스트 단계 scared, 퀘스트 단계 tis_left, 퀘스트 시작); [밀가루 열일곱 자루](../05_Quest_Database/mq_cells.md)(퀘스트 단계 tis) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 기만 +1, 자유 +1, 자비 +1, 질서 -1, 잔혹 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 사라진 사람의 목소리를 흉내 내 유족에게 파는 사기꾼 — 집에서는 매일 밤 사라진 엄마 목소리로 아버지를 재운다. `docs/story/companions.md:132`
- 원하는 것:** 엄마를 찾아 아버지에게 데려가 거짓말을 끝내기. **필요한 것:** 거짓말 없이도 사랑받을 수 있다고 믿기. `docs/story/companions.md:133`
- 버릇:** 동전을 손가락 사이로 굴린다(한 번도 안 떨어뜨림). 곁에 있는 사람 말투를 따라 한다 — 2막부터 대사에 주인공 말버릇(주인공이 자주 고른 선택지 꼬리표: 설득이면 "자, 그러니까", 위협이면 "됐고")이 섞인다(엔진 없음 → 2막 대사에 '주인공 흉내' 대사 하나만 고정으로). `docs/story/companions.md:134`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 다리 통행소 | 76,75 | `tis` | 동료 | 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) | [recruit_tis](../04_Dialogue_Database/recruit_tis.md) | `data/maps/ashbrook_vale.json:751` |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | (이름 없는 구역 `cell_row`) > 초소 지하 | 9,4 | `tis` | 동료 | 항상 | [tc_tis](../04_Dialogue_Database/tc_tis.md) | `data/maps/tithe_cells.json:14` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 59,105 | `tis` | 동료 | 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`) | [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) | `data/maps/vartan_march.json:127` |

**이야기에 따라 옮겨 서는 자리**(파티가 보지 않을 때 옮긴다)

| 맵 | 칸 | 배치 id | 옮기는 조건 | 대화 |
|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 147,74 | `tis` | `tis_owes` | [tis_road](../04_Dialogue_Database/tis_road.md) |

겉모습: 몬스터·클래스 기본 인형

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_tis`](../10_World_State_and_Flags/flags_def.md#dead_tis) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_tis/coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) | 동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [recruit_tis/covered](../04_Dialogue_Database/recruit_tis.md#node-covered) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [recruit_tis/outconned](../04_Dialogue_Database/recruit_tis.md#node-outconned) | 동료 관계(본 일의 표식): 기만(`deceit`) |
| [tis_road/lip](../04_Dialogue_Database/tis_road.md#node-lip) | 동료 관계(본 일의 표식): 자비(`mercy`) |
| [tis_road/join](../04_Dialogue_Database/tis_road.md#node-join) | 동료 영입: 티스 마르로우 |
| [tis_road/join_price](../04_Dialogue_Database/tis_road.md#node-join_price) | 동료 영입: 티스 마르로우 |
| [tc_tis/join](../04_Dialogue_Database/tc_tis.md#node-join) | 동료 영입: 티스 마르로우 |
| [recruit_tis_camp/join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) | 동료 영입: 티스 마르로우 |
| [recruit_tis_camp/asked](../04_Dialogue_Database/recruit_tis_camp.md#node-asked) | 동료 관계(본 일의 표식): 자유(`freedom`) |
| [camp_tis_act2/expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) | 파티 이탈: 티스 마르로우 |
| [tc_tis_exit/stay](../04_Dialogue_Database/tc_tis_exit.md#node-stay) | 파티 이탈: 티스 마르로우 |
| [tc_tis_exit/thanks](../04_Dialogue_Database/tc_tis_exit.md#node-thanks) | 파티 이탈: 티스 마르로우 |
| [tc_tis_exit/caught](../04_Dialogue_Database/tc_tis_exit.md#node-caught) | 파티 이탈: 티스 마르로우 |

## 상황별 대사 전문

### 대화 recruit_tis

전체 분기: [recruit_tis](../04_Dialogue_Database/recruit_tis.md) · 기획 메모: [1-09] 다리 통행소 산적들 틈의 '점쟁이' 티스. 여기서는 합류하지 않는다(2026-12-26). 덮어 주기·되속이기·낙인 이야기는 tis_owes를 켜고 티스는 동쪽 고갯길(tis_road)에서 제 발로 기다린다. 협박하면 알겠다고 하고 달아난다(tis_fled_toll — 바르탄 캠프). 고자질해도 달아난다.

- 언제: 잿개울 골짜기의 티스 마르로우에게 말 걸기(칸 76,75) — 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tis_owes`이면 → `owes`
- 말머리: `tc_tis_met` 그리고 꺼짐(`tc_tis_again`)이면 → `tc_again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [tc_again](../04_Dialogue_Database/recruit_tis.md#node-tc_again) | 시작 | 점괘 판 뒤에 낯익은 장갑이 보입니다. 「[grin]오, 손님! 운명 봐 드릴…[/grin]」 웃음이 반 박자 멈춥니다. 「[wary][whisper]…모르는 척해. 나 여기서는 점쟁이야.[/whisper][/wary]」 | `caught`, `greet`, `tc_gold` |
| [tc_gold](../04_Dialogue_Database/recruit_tis.md#node-tc_gold) | `tc_again` 1번 | 「[whisper]아, 그거. 빌린 거야. 봐, 여기 있잖아.[/whisper]」 티스가 점괘 판 밑에서 금화를 꺼내 줍니다. 세어 보니 다섯 닢이 더 많습니다. 「[whisper]…이자. 묻지 마. 물으면 도로 가져간다.[/whisper]」 | `caught`, `greet` |
| [greet](../04_Dialogue_Database/recruit_tis.md#node-greet) | `tc_again` 3번; `tc_gold` 2번; `fortune` 3번; `fortune_paid` 1번; `voice` 1번; `tl_trade` 2번 | 「[grin]오, 손님! 운명 봐 드릴까? 산적 나리들 단골집이라 할인은 없는데 정확도는 보장해. 어머, 손등에 해가 반쯤 걸렸네. 이런 손금은 특별 요금… 아, 이거 손금이 아니구나.[/grin]」<br>— 자동 판정 `tis_not_bandit`: 이 점쟁이는 산적들이 웃을 때마다 반 박자 늦게 따라 웃습니다. 그러면서도 손은 통행세 자루 곁을 떠나지 않습니다.<br>— 자동 판정 `tis_glove_mark`: 장갑 끝이 살짝 들린 틈으로 [gold]잿빛 반원[/gold]이 비쳐 보입니다. | `caught`, `fortune`, `leave`, `mark`, `tl_stash`, `tl_trade` |
| [fortune](../04_Dialogue_Database/recruit_tis.md#node-fortune) | `greet` 1번 | 티스가 눈을 감습니다. 그러더니 갑자기 늙은 남자처럼 갈라진 목소리가 나옵니다. 「'[wave]길 위에서 잃은 걸 길 끝에서 찾으리라.[/wave]'」 잠시 뒤 티스가 한쪽 눈만 뜨고 당신을 살핍니다. 「…뭐, 웬만하면 다 맞는 말이야. 동전 한 닢.」 | `fortune_paid`, `greet`, `voice` |
| [fortune_paid](../04_Dialogue_Database/recruit_tis.md#node-fortune_paid) | `fortune` 1번 | 「고마워. 어머, 이거 오늘 번 것 중에 유일하게 정직한 돈이네. 따로 넣어 둬야지.」 | `greet` |
| [voice](../04_Dialogue_Database/recruit_tis.md#node-voice) | `fortune` 2번 | 티스가 웃기는 하는데, 그 웃음이 반 박자 늦습니다. 「[smile]재주야, 재주. 돌아가신 분 목소리로 한 말씀 해 드리면 다들 울면서 지갑을 열거든. 할아버지는 두 닢, 남편은 다섯 닢. …방금 그건 누구 건지 몰라. [whisper]안 배운 건데.[/whisper][/smile]」 | `greet` |
| [caught](../04_Dialogue_Database/recruit_tis.md#node-caught) | `tc_again` 2번; `tc_gold` 1번; `greet` 2번; `tl_trade` 1번; `tl_stash` 1번 | 티스의 입은 여전히 웃고 있는데, 목소리만 뚝 떨어집니다. 「[wary][whisper]…목소리 낮춰. 저 나리들, 숫자 세는 건 느려도 칼은 빨라.[/whisper] 얼마야? 반? 삼 분의 일?[/wary]」 | `calls_bluff`, `coerced`, `covered`, `exposed`, `laughs`, `leave`, `outconned` |
| [coerced](../04_Dialogue_Database/recruit_tis.md#node-coerced) | `caught` 1번 성공 | 「[grin]어머, 협박이네. 다정하기도 하지. 좋아, 갈게. 짐만 챙기고. 다리 밑에서 봐.[/grin]」 티스가 점괘 판을 접어 옆구리에 끼고 다리 밑으로 내려갑니다. 한참을 기다려도 올라오는 사람은 없습니다. 다리 밑에는 점괘 판만 놓여 있습니다. '[wave]잃은 건 길 끝에서 찾으리라.[/wave]' | 끝 |
| [covered](../04_Dialogue_Database/recruit_tis.md#node-covered) | `caught` 2번 | 티스의 웃음이 잠깐 사라졌다가 돌아옵니다. 「[surprise]…공짜는 싫은데. 그럼 빚으로 달아 둬.[/surprise]」 그러고는 고개를 젓습니다. 「같이는 안 가. [whisper]빚진 사람 옆에서 자면 잠이 안 와.[/whisper] 나 빚은 꼭 갚아. 돈으로는 안 갚고.」 | 끝 |
| [outconned](../04_Dialogue_Database/recruit_tis.md#node-outconned) | `caught` 3번 성공 | 티스가 눈을 동그랗게 뜨고 당신을 봅니다. 「[surprise]당신… 거짓말 [b]진짜[/b] 못한다.[/surprise]」 그러고는 참지 못하고 킥킥 웃습니다. 「[grin]근데 얼굴 하나 안 빨개지네? 그건 돈 주고도 못 배워. 털지는 말자. 이 자루는 내가 석 달을 들여다본 거야.[/grin]」 웃음 끝에 덧붙입니다. 「…가는 길에 고개 있지. 거기 물가 의자가 앉기 좋아. 그냥 그렇다고.」 | 끝 |
| [calls_bluff](../04_Dialogue_Database/recruit_tis.md#node-calls_bluff) | `caught` 1번 실패 | 티스가 팔짱을 끼고 당신을 빤히 봅니다. 하나도 겁먹지 않은 얼굴입니다. 「[proud]해 봐. 크게. 누구 말을 믿겠어? 단골 점쟁이야, 떠돌이야? …그래도 표정은 좋았어. 동전 한 닢어치. 마음 바뀌면 와.[/proud]」 | 끝 |
| [laughs](../04_Dialogue_Database/recruit_tis.md#node-laughs) | `caught` 3번 실패 | 「[grin]푸흡. 미안, 미안. '[wave]나도 저 자루 보고 왔어.[/wave]'[/grin]」 티스의 입에서 당신 목소리가 나왔습니다. 토씨 하나, 숨 쉬는 데까지 똑같습니다. 「[grin]계속해 봐. 응원할게.[/grin]」 | 끝 |
| [exposed](../04_Dialogue_Database/recruit_tis.md#node-exposed) | `caught` 4번 | 티스가 당신보다 더 크게 외칩니다. 「[surprise][shout]아이고 나리들![/shout] 이 사람들이 자루를 노린대요![/surprise]」 산적 하나가 자루를 들어 무게를 가늠해 보더니 침을 뱉습니다. 산적: 「[grin]야, 점쟁이. 느그 어미가 손버릇을 그렇게 가르치디?[/grin]」 그 말에 티스의 웃음이 뚝 끊깁니다. 산적들이 당신을 노려보는 사이, 티스는 다리 밑으로 사라지고 없습니다. | 끝 |
| [mark](../04_Dialogue_Database/recruit_tis.md#node-mark) | `greet` 3번 | 티스가 얼른 장갑을 고쳐 낍니다. 「[surprise]이건 패션이야. 이번 철 유행. 다들 하나씩…[/surprise]」 점점 빨라지던 말이 툭 끊깁니다. 「[fear]…[b]너도?[/b][/fear]」 농담이 더 나오지 않습니다. 「그거 고치는 데 알면… 아니야. 됐어. 손님, 뒤에 줄 섰어.」 뒤에는 아무도 없습니다. | 끝 |
| [leave](../04_Dialogue_Database/recruit_tis.md#node-leave) | `greet` 4번; `caught` 5번 | 「또 와. 다음엔 진짜로 봐 줄게. 아마. 요금은 진짜로 받고.」 | 끝 |
| [tl_trade](../04_Dialogue_Database/recruit_tis.md#node-tl_trade) | `greet` 5번 | 티스의 웃음이 멎더니, 조금 있다가 다른 웃음이 나옵니다. 아까보다 조금 못생긴 웃음인데, 아마 이쪽이 진짜일 겁니다. 「…동업자네. 어디서 배웠어? 아니, 말하지 마. 나도 안 할 거니까.」 | `caught`, `greet` |
| [tl_stash](../04_Dialogue_Database/recruit_tis.md#node-tl_stash) | `greet` 6번 | 티스가 점괘 판 위에 슬그머니 팔꿈치를 올립니다. 너무 자연스러워서 오히려 수상합니다. 「[wary]무슨 소리야, 손님. …몇 살 때?[/wary]」 | `caught`, `greet` |
| [owes](../04_Dialogue_Database/recruit_tis.md#node-owes) | 시작 | 「[whisper]아는 척하지 말라니까.[/whisper]」 티스가 입술을 거의 움직이지 않고 말합니다. 「[grin]오늘 운세! 볼일 끝난 손님은 갈 길을 간다![/grin]」 | 끝 |

### 대화 tis_road

전체 분기: [tis_road](../04_Dialogue_Database/tis_road.md) · 기획 메모: [1-09b] 동쪽 고갯길에서 제 발로 기다리는 티스(tis_owes). 마음이 기울었으면(warm:tis) 부탁하고 합류, 아니면 빚만 갚는다 — 덮어 준 일을 떠올리게 하거나 설득하면 합류, 못 하면 먼저 떠나 바르탄 캠프에서 한 번 더(tis_at_march).

- 언제: 잿개울 골짜기의 티스 마르로우에게 말 걸기(칸 147,74) — 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) 그리고 `tis_owes`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tis_road.md#node-greet) | `lip` 1번; `gold` 1번 | 고갯길 긴 의자에 티스가 앉아 있습니다. 점괘 판은 없고, 입술이 터졌습니다. 「[grin]어머, 우연이네.[/grin]」 우연이 아니라는 것은 둘 다 압니다. 「나 잘렸어. 산적한테도 잘리더라. 자루가 문제가 아니래. [b]웃는 게 반 박자 늦대.[/b]」<br>— `tis_road_met`일 때: 티스가 의자에 다리를 뻗고 동전을 굴립니다. 「응. 아직 우연이야.」 | `debt`, `debt_cool`, `gold`, `leave`, `lip` |
| [lip](../04_Dialogue_Database/tis_road.md#node-lip) | `greet` 1번 | 티스는 얼굴을 맡긴 채로 눈을 이리저리 굴립니다. 어디를 봐야 할지 모르는 것 같습니다. 「…아야. 이것도 달아 둬. 아, 진짜. 늘기만 하네.」 | `greet` |
| [gold](../04_Dialogue_Database/tis_road.md#node-gold) | `greet` 2번 | 「아.」 티스가 주머니를 뒤집습니다. 당신 금화가 고스란히 나옵니다. 한 닢도 안 썼습니다. 「[whisper]…쓰려고 했어. 진짜로. 근데 이게 안 써지더라.[/whisper]」 | `greet` |
| [debt](../04_Dialogue_Database/tis_road.md#node-debt) | `greet` 3번 | 「아니.」 티스가 장갑 한 짝을 벗습니다. 손등에 반원이 있습니다. 「빚 갚으러 온 거면 쉬운데. [slow]이건 부탁이야.[/slow] 나 그거 할 줄 몰라. 어떻게 하는 거야? '주세요' 하면 되나?」 | `join`, `join_price`, `leave` |
| [debt_cool](../04_Dialogue_Database/tis_road.md#node-debt_cool) | `greet` 4번 | 「응. 갚으러 왔어.」 티스가 무릎을 털고 일어나지만 가까이 오지는 않습니다. 「통행소 놈들이 그러더라. 언덕길에 [b]재 망토[/b]들이 깔렸다고. 낙인 있는 사람만 골라 잡는대. 자, 빚 끝.」 그러고는 당신을 재 보듯 봅니다. 「…같이 가잔 말은 안 할게. [whisper]당신 옆이 안전한지 아직 모르겠어.[/whisper]」 | `ahead`, `proof` |
| [proof](../04_Dialogue_Database/tis_road.md#node-proof) | `debt_cool` 1번; `debt_cool` 2번 성공 | 티스가 웃는데, 이번에는 늦지 않습니다. 「[smile]그러네. 그건 그렇네.[/smile]」 그러고는 당신 옆에 섭니다. 딱 한 걸음 떨어져서. | `join` |
| [join](../04_Dialogue_Database/tis_road.md#node-join) | `debt` 1번; `proof` 1번 | 「[grin]같이 가자.[/grin]」 티스가 그 말을 입에 넣고 굴려 봅니다. 「어머, 이거 공짜네? 왜 아무도 말 안 해 줬어. …지갑은 각자 보고.」 | 끝 |
| [join_price](../04_Dialogue_Database/tis_road.md#node-join_price) | `debt` 2번 | 「[smile]그건 할 줄 알아.[/smile]」 티스의 어깨가 눈에 띄게 내려갑니다. 「외상으로 하자. 아주 길게.」 | 끝 |
| [ahead](../04_Dialogue_Database/tis_road.md#node-ahead) | `debt_cool` 2번 실패; `debt_cool` 3번 | 「응. 당신도.」 티스가 언덕길 쪽으로 먼저 걸어갑니다. 몇 걸음 가다가 돌아보지 않고 손만 흔듭니다. | 끝 |
| [leave](../04_Dialogue_Database/tis_road.md#node-leave) | `greet` 5번; `debt` 3번 | 「[grin]안녕, 우연.[/grin]」 | 끝 |

### 대화 tc_tis

전체 분기: [tc_tis](../04_Dialogue_Database/tc_tis.md) · 기획 메모: 초소 지하 감방 — 옆방의 티스. 잠깐 함께 나가기로 한다(영입이 아니다 — 계단에서 떠난다, tc_tis_exit). 여기서 이미 플레이어를 잰다.

- 언제: 초소 지하 감방의 티스 마르로우에게 말 걸기(칸 9,4) — 조건 없음(항상)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tc_tis_met`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tc_tis.md#node-greet) | 시작 | 옆방 창살 사이로 손 하나가 나와 까딱거립니다. 끝이 잘린 장갑을 꼈습니다. 「[whisper]어이, 새 이웃. 일어났네. 사흘을 내리 자길래 죽은 줄 알았어. 나는 티스. 댁은 열일곱 번째.[/whisper]」 | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [again](../04_Dialogue_Database/tc_tis.md#node-again) | 시작 | 「[whisper]마음 바뀌었어? 내 문은 아직 열려 있는데.[/whisper]」 | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [where](../04_Dialogue_Database/tc_tis.md#node-where) | `greet` 1번; `again` 1번; `where` 1번; `quake` 1번; `bait` 1번; `no_bait` 1번 | 「낸들 알아? 자루 쓰고 마차에 실려 왔는데. 저 사람들, 우리를 이름으로 안 부르고 번호로 세. [slow]사람을 번호로 세는 장사는 둘 중 하나야.[/slow] 팔 거거나, 넘길 거거나.」 | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [quake](../04_Dialogue_Database/tc_tis.md#node-quake) | `greet` 2번; `again` 2번; `where` 2번; `quake` 2번; `bait` 2번; `no_bait` 2번 | 「느꼈지. 덕분에 내 문 걸쇠가 주저앉았어. 봐, 열리잖아.」 티스가 문을 살짝 밀었다가 얼른 도로 당깁니다. 「근데 복도 끝에 간수가 하나 있거든. 그래서 [grin]이웃이 깨기만 기다렸지.[/grin]」 장갑 낀 손은 등 뒤로 감춥니다. | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [bait](../04_Dialogue_Database/tc_tis.md#node-bait) | `greet` 6번 성공; `again` 6번 성공; `where` 6번 성공; `quake` 6번 성공; `bait` 6번 성공; `no_bait` 6번 성공 | 티스가 입을 벌렸다가 다뭅니다. 「[surprise]…들켰네. 보통은 달릴 때쯤 알던데.[/surprise] 좋아, 그럼 공평하게. 가다가 느린 쪽이 미끼. 나 다리 짧은 거 보이지? 이거 꽤 양보한 거야.」 | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [no_bait](../04_Dialogue_Database/tc_tis.md#node-no_bait) | `greet` 6번 실패; `again` 6번 실패; `where` 6번 실패; `quake` 6번 실패; `bait` 6번 실패; `no_bait` 6번 실패 | 「[smile]어머, 무슨 그런 섭섭한 소리를.[/smile]」 웃는 얼굴에서는 아무것도 읽히지 않습니다. | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [tools](../04_Dialogue_Database/tc_tis.md#node-tools) | `greet` 4번; `again` 4번; `where` 4번; `quake` 4번; `bait` 4번; `no_bait` 4번 | 「[wary]빌려주는 거야. 주는 거 아니고.[/wary]」 티스가 머리핀 같은 쇠꼬챙이 둘을 창살 너머로 밀어 줍니다. 「하나 부러뜨려도 하나 남아. 둘 다 부러뜨리면 그냥 소리를 질러. 그럼 누가 열어 주긴 할 거야.」 | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [hint](../04_Dialogue_Database/tc_tis.md#node-hint) | `greet` 5번; `again` 5번; `where` 5번; `quake` 5번; `bait` 5번; `no_bait` 5번 | 티스가 창살에 귀를 대고 손톱으로 하나씩 튕겨 봅니다. 「거기 녹슨 놈. 아래서 [b]세 번째 마디[/b]가 소리가 비어. 가운데 말고 거길 밀어. [whisper]난 힘쓰는 건 안 해. 보는 건 잘해.[/whisper]」 | `bait`, `hint`, `join`, `no_bait`, `quake`, `refuse`, `tools`, `where` |
| [join](../04_Dialogue_Database/tc_tis.md#node-join) | `greet` 3번; `again` 3번; `where` 3번; `quake` 3번; `bait` 3번; `no_bait` 3번 | 티스가 문을 밀고 나와 당신 방 자물쇠에 꼬챙이를 넣습니다. 숨 두 번 쉴 동안 딸깍 소리가 납니다. 「[wary]밖에 나갈 때까지만이야. 나가면 남남이고, 서로 본 적 없는 거고.[/wary] 저기 남쪽 문이 우리한테서 뺏은 거 쌓아 두는 방. 열쇠는 저기 조는 아저씨 허리춤에 있고.」 | 끝 |
| [refuse](../04_Dialogue_Database/tc_tis.md#node-refuse) | `greet` 7번; `again` 7번; `where` 7번; `quake` 7번; `bait` 7번; `no_bait` 7번 | 「[proud]그래? 멋지네. 비석에 뭐라고 새겨 줄까?[/proud]」 말은 그렇게 하면서도 티스는 창살 앞을 떠나지 않습니다. | 끝 |

### 대화 recruit_tis_camp

전체 분기: [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) · 기획 메모: [1-14] 바르탄 캠프 과부 이다 곁의 티스 — 1막의 마지막 기회. 협박당해 달아났거나(tis_coerced)·고자질당했거나(tis_fled_toll)·먼저 떠났거나(tis_at_march)·그냥 흘러왔거나.

- 언제: 바르탄 영지의 티스 마르로우에게 말 걸기(칸 59,105) — 꺼짐(`tis_recruited`) 그리고 꺼짐(`dead_tis`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tis_coerced`이면 → `threat`
- 말머리: 꺼짐(`tis_fled_toll`) 그리고 `tis_met`이면 → `ahead`
- 말머리: 꺼짐(`tis_fled_toll`)이면 → `stranger`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_tis_camp.md#node-greet) | 시작 | 「[grin]어머, 고자질쟁이네. 덕분에 자루는 반밖에 못 챙겼잖아.[/grin]」 티스가 장부라도 펴는 것처럼 당신 앞에 손바닥을 펴 보입니다. 「[grin]그러니까 이번엔 내가 협박할게. '안 데려가면 다리 밑 일 다 떠들고 다닌다.' 어때, 무섭지? 데려갈 거지?[/grin]」 | `join`, `leave`, `mark` |
| [mark](../04_Dialogue_Database/recruit_tis_camp.md#node-mark) | `greet` 2번; `threat` 2번; `ahead` 2번; `stranger` 1번 | 티스가 장갑을 벗어 손등을 보여 줍니다. 「[sad]…응. 혼자 있으니까 [tremble]무섭더라.[/tremble][/sad]」 장갑을 도로 끼는데 한 번에 들어가지 않아 두 번 만에야 낍니다. 「무섭다고 한 거 어디 가서 말하지 마. 장사 망해.」 | `join` |
| [join](../04_Dialogue_Database/recruit_tis_camp.md#node-join) | `greet` 1번; `mark` 1번; `asked` 1번; `ahead` 1번 | 「[smile]좋아. 서로 등은 봐 주자. 지갑은 각자 보고.[/smile]」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_tis_camp.md#node-leave) | `greet` 3번; `threat` 3번; `asked` 2번; `ahead` 3번; `stranger` 2번 | 「매정하네. 다리 얘기, 한 번에 한 닢씩 받고 팔아야지. 마음 바뀌면 이다 아줌마 천막으로 와.」 | 끝 |
| [threat](../04_Dialogue_Database/recruit_tis_camp.md#node-threat) | 시작 | 「[wary]어머, 협박범이네.[/wary]」 티스가 천막 기둥을 사이에 두고 섭니다. 농담처럼 굴지만 출구 쪽 발이 벌써 틀어져 있습니다. 「이번엔 뭐로 협박할 거야? 여기 산적은 없는데.」 | `asked`, `leave`, `mark` |
| [asked](../04_Dialogue_Database/recruit_tis_camp.md#node-asked) | `threat` 1번 | 티스가 기둥 뒤에서 한쪽 눈만 내밉니다. 「…'싫어' 하면?」 당신이 아무것도 하지 않자, 나머지 한쪽 눈도 나옵니다. 「[surprise]어머. 진짜 물어본 거네.[/surprise]」 | `join`, `leave` |
| [ahead](../04_Dialogue_Database/recruit_tis_camp.md#node-ahead) | 시작 | 「[grin]어머, 또 우연이네.[/grin]」 티스가 이다의 솥을 저으면서 말합니다. 솥 안에는 물이 더 많습니다. 「나 여기서 사흘째 죽 저어. 돈은 안 받아. [whisper]…소문내지 마.[/whisper]」 | `join`, `leave`, `mark` |
| [stranger](../04_Dialogue_Database/recruit_tis_camp.md#node-stranger) | 시작 | 피난민 솥을 젓던 하플링이 당신 손등을 보고 국자를 멈춥니다. 「[grin]어머, 손등에 해가 반쯤 걸렸네. 이런 손금은 특별 요금…[/grin]」 말이 끊깁니다. 장갑 낀 손이 국자를 꽉 쥡니다. 「[fear]…아프진 않지? 나도 안 아파. 그게 더 이상하지?[/fear]」 | `leave`, `mark` |

### 대화 bond_tis_1

전체 분기: [bond_tis_1](../04_Dialogue_Database/bond_tis_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `tis` · 우선순위 8 — [favor: tis_20] 그리고 꺼짐(`bond_tis_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 60 — [favor: tis_20] 그리고 꺼짐(`bond_tis_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_tis_1.md#node-greet) | 시작 | 티스가 당신 앞에 컵 세 개를 엎어 놓습니다. 「[grin]동전 어디 있게? 맞히면 비밀 하나 줄게. 틀리면 네가 하나 주고.[/grin]」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_tis_1.md#node-ask) | `greet` 1번 | 티스가 소매를 텁니다. 동전이 떨어지지 않습니다. 「땡. [smile]네 주머니에 있어.[/smile]」 정말로 거기 있습니다. 「그래도 반은 맞혔으니까 반만 줄게. …나 요즘 네 말투 연습 안 해. [whisper]잘 안 돼서.[/whisper]」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_tis_1.md#node-spark) | `greet` 2번; `ask` 1번 | 돌아가던 컵이 멈춥니다. 티스가 웃으려다가 실패합니다. 「[surprise]…야. 그건 반칙이지.[/surprise]」 티스는 당신 주머니의 동전을 도로 가져가지 않습니다. 「갖고 있어. [whisper]나중에 찾으러 갈 핑계야.[/whisper]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_tis_1.md#node-pal) | `greet` 3번; `ask` 2번 | 「[grin]그 말 하는 사람이 제일 잘 속아.[/grin]」 당신은 그 뒤로 일곱 판을 내리 집니다. 티스는 비밀을 하나도 묻지 않습니다. 장부에 달아 두겠다고 하는군요. | 끝 |
| [off](../04_Dialogue_Database/bond_tis_1.md#node-off) | `greet` 4번; `ask` 3번 | 「그래? 아쉽네.」 티스가 컵을 하나씩 포갭니다. 마지막 컵 밑에서 동전이 하나 더 나옵니다. | 끝 |

### 대화 bond_tis_2

전체 분기: [bond_tis_2](../04_Dialogue_Database/bond_tis_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `tis` · 우선순위 8 — [favor: tis_40] 그리고 `bond_tis_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_tis_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 60 — [favor: tis_40] 그리고 `bond_tis_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_tis_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_tis`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_tis_2.md#node-greet) | 시작 | 티스가 당신의 모포 끝에 걸터앉습니다. 「잠 안 와서. 아무 얘기나 해 줘. [smile]거짓말도 괜찮아. 고르는 재미가 있거든.[/smile]」 | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_tis_2.md#node-heart) | `greet` 1번 | 티스가 빈손을 펴 보입니다. 동전도 없고, 웃음도 없습니다. 「나 이런 거 백 번 해 봤어. 남의 남편 목소리로, 남의 아내 목소리로. 다 울었고, 다 믿었어.」 목소리가 작아집니다. 「[tremble]근데 내 목소리로 하려니까 대사가 없네.[/tremble] …나 너 좋아해. 이게 다야.」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_tis_2.md#node-yes) | `heart` 1번 | 티스가 이마를 당신 어깨에 쿵 박습니다. 「[smile]아, 창피해. 관객 하나 있는 공연이 제일 떨려.[/smile]」 어깨가 조금 축축해집니다. 티스는 아니라고 우깁니다. | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_tis_2.md#node-dark) | `yes` 1번 | 「[whisper]막 내립니다.[/whisper]」 티스가 먼저 불을 붑니다. [fade]그 뒤로는 관객이 없었습니다.[/fade] 아침에 당신의 주머니를 뒤져 보니 동전이 두 개입니다. | 끝 |
| [held](../04_Dialogue_Database/bond_tis_2.md#node-held) | `yes` 2번 | 티스는 자기 이야기를 합니다. 어느 것도 지어낸 게 아니라서 자꾸 막힙니다. 「…그다음에 뭐라고 하지? 진짜는 끝이 없네.」 이야기보다 티스가 먼저 잠듭니다. | 끝 |
| [no](../04_Dialogue_Database/bond_tis_2.md#node-no) | `heart` 3번 | 「[smile]…응. 괜찮아.[/smile]」 티스가 잠깐 눈을 감았다 뜹니다. 「방금 건 거짓말. 내일쯤엔 참말일 거야. 나 회복 빨라.」 | 끝 |
| [taken](../04_Dialogue_Database/bond_tis_2.md#node-taken) | `heart` 2번 | 「알아. 내가 눈치로 먹고사는데.」 티스가 웃습니다. 이번에는 성공합니다. 「[smile]그래도 대사는 외워 뒀으니까 한 번은 해 보고 싶었어. 들어 줘서 고마워. 관람료는 됐고.[/smile]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_tis_2.md#node-pal) | `greet` 2번 | 거위와 왕관과 세 번 결혼한 방앗간 주인이 나옵니다. 티스는 배를 잡고 웃다가 진지하게 묻습니다. 「[grin]거위는 진짜지? 거위는 진짜여야 해.[/grin]」 | 끝 |

### 대화 bond_tis_3

전체 분기: [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `tis` · 우선순위 8 — `bond_tis_2` 그리고 (`tis_own_voice` 또는 `tis_mother_let_go` 또는 `tis_mother_tricked` 또는 `tis_mother_exposed`) 그리고 꺼짐(`bond_tis_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 60 — `bond_tis_2` 그리고 (`tis_own_voice` 또는 `tis_mother_let_go` 또는 `tis_mother_tricked` 또는 `tis_mother_exposed`) 그리고 꺼짐(`bond_tis_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: tis]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_tis_3.md#node-greet) | 시작 | 티스가 동전을 세우고 있습니다. 세우면 넘어지고, 또 세웁니다. 「엄마 일 말이야. 끝나면 후련할 줄 알았는데. [sad]조용해. 8년 동안 내 안에서 떠들던 사람이 나갔잖아.[/sad]」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_tis_3.md#node-pal) | `greet` 1번 | 「[smile]…맞네. 토르방 숫돌 소리만 해도 셋이야.[/smile]」 티스가 동전을 툭 쳐서 당신 쪽으로 굴립니다. 「그거 너 가져. 넘어지는 동전도 한 닢은 한 닢이잖아.」 | 끝 |
| [off](../04_Dialogue_Database/bond_tis_3.md#node-off) | `greet` 2번 | 동전이 섭니다. 티스는 숨도 쉬지 않고 그것을 봅니다. 「…어떻게 했어? 아니, 말하지 마.」 | 끝 |
| [love](../04_Dialogue_Database/bond_tis_3.md#node-love) | 시작 | 티스가 등을 돌리고 앉아 있습니다. 「나 무서운 거 하나 말할게. 네가 좋아하는 게 나야, 아니면 [slow]네가 좋아할 만한 나야?[/slow] 나 그런 거 잘하잖아. 맞춰 주는 거. 언제부터 연기였는지 나도 모르면… 넌 어떻게 알아?」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_tis_3.md#node-good) | `love` 1번 | 한참 조용하다가, 티스가 코를 훌쩍입니다. 두 사람이 동시에 웃습니다. 「[smile][b]화난 거 아니거든.[/b][/smile]」 티스가 돌아앉습니다. 「그거 하나는 진짜인 걸로 하자. 나머지는… [whisper]같이 골라 줘.[/whisper]」 | 끝 |
| [over](../04_Dialogue_Database/bond_tis_3.md#node-over) | `love` 2번 | 「[sad]응. 그렇게 말할 것 같았어.[/sad]」 티스는 돌아보지 않습니다. 「지금 내 표정 안 보여 줄 거야. 그건 진짜거든.」 | 끝 |

### 대화 camp_tis_act1

전체 분기: [camp_tis_act1](../04_Dialogue_Database/camp_tis_act1.md) · 기획 메모: 1막 캠프 대화(티스).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) | `father` 1번; `voiced` 1번; `told` 1번; `coerced` 1번; `covered` 1번; `outconned` 1번 | 티스가 손가락 사이로 동전을 굴리고 있습니다. 당신이 다가가는 동안 한 번도 떨어뜨리지 않습니다. 「[grin]왜, 점 봐 줄까? 동료 할인 있어. 1할.[/grin]」 | `close`, `coerced`, `covered`, `daily`, `father`, `leave`, `outconned`, `told`, `voiced` |
| [father](../04_Dialogue_Database/camp_tis_act1.md#node-father) | `greet` 2번 | 「열여섯. 경계가 우리 마을을 스치고 간 밤에, 아침에 보니 엄마가 없었어. 아빠가 하도 울길래 커튼 뒤에서 '[wave]나 여기 있어, 페르. 자.[/wave]' 했지. 자더라.」 쉬지 않고 구르던 동전이 여기서 멈춥니다. 「[sad]그 뒤로 매일 밤. 요즘 아빠는 엄마 사라진 걸 날마다 처음 들어. 지금은 옆집 아줌마가 대신해 줘. 나보다 못해. 음이 반이나 높다니까.[/sad]」 | `greet` |
| [voiced](../04_Dialogue_Database/camp_tis_act1.md#node-voiced) | `greet` 3번 | 티스가 장갑 낀 손을 반대쪽 겨드랑이에 끼워 감춥니다. 말이 평소보다 빠릅니다. 「몰라. [tremble]모른다고.[/tremble] 나 바렌 씨 결혼식 안 갔어, 넘어진 것도 처음 들었어, 근데 그게 내 입에서 막 나오는데 어떡해. 사라진 사람들 목소리면… 그 사람들 아직 어딘가 있다는 거잖아. 좋은 소식이야, 그거? 난 모르겠어.」 | `greet` |
| [told](../04_Dialogue_Database/camp_tis_act1.md#node-told) | `greet` 4번 | 「후련하긴. 단골을 하나 날렸는데. …근데 이상하게 가벼워.」 그렇게 말해 놓고 티스는 웃어 버립니다. 「[grin]이러다 정직해지면 어떡해. 굶어 죽어.[/grin]」 | `greet` |
| [coerced](../04_Dialogue_Database/camp_tis_act1.md#node-coerced) | `greet` 5번 | 「[grin]어머, 사과? 협박범이 사과하는 건 처음 보네. 이건 값을 어떻게 매기나.[/grin]」 티스가 진짜인지 확인하듯 동전을 깨물어 봅니다. 「[smile]…받아 줄게. 이자 붙여서.[/smile]」 | `greet` |
| [covered](../04_Dialogue_Database/camp_tis_act1.md#node-covered) | `greet` 6번 | 「아빠 약값. …농담이야.」 동전이 손가락 위를 두 번 더 구르는 동안 티스는 말이 없습니다. 아무래도 농담만은 아닌 것 같습니다. 「반은 진짜. 반값 할인.」 | `greet` |
| [outconned](../04_Dialogue_Database/camp_tis_act1.md#node-outconned) | `greet` 7번 | 「[grin]형편없었지. 눈썹이 다 불던데. 근데 말이야, 거짓말 못하는 손님은 외상을 줘도 돼. 외상 주면 안 되는 건 잘하는 놈들이지. 나 같은.[/grin]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_tis_act1.md#node-daily) | `greet` 8번 | 「[grin]어디 보자아. 저녁. 내일도 저녁. 모레도 저녁. 점쟁이 하기 참 쉬운 동네야. 동전 한 닢.[/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_tis_act1.md#node-leave) | `greet` 9번 | 「[grin]잘 자. 코 골면 흉내 낼 거야.[/grin]」 | 끝 |
| [close](../04_Dialogue_Database/camp_tis_act1.md#node-close) | `greet` 1번 | 티스가 당신의 손바닥에 동전을 놓고, 그 위에 제 손을 덮습니다. 「[smile]앞이면 네가 안고, 뒤면 내가 안고.[/smile]」 동전은 확인하지 않습니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_tis_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_tis_act1.md#node-close_end) | `close` 2번 | 티스는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_tis_act2

전체 분기: [camp_tis_act2](../04_Dialogue_Database/camp_tis_act2.md) · 기획 메모: 2막 캠프 대화(티스). '그 밤' = [C-티스-2] 직후 — 동전을 처음 떨어뜨림. 자기 목소리(tis_own_voice). 폭로하면 떠남.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 20 — `act2_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_tis_act2.md#node-greet) | `own` 1번; `not_yet` 1번; `per` 1번; `tricked` 1번; `daily` 1번 | 티스가 손가락 사이로 동전을 굴리고 있습니다. | `close`, `daily`, `expose`, `leave`, `night`, `per`, `tricked` |
| [night](../04_Dialogue_Database/camp_tis_act2.md#node-night) | `greet` 2번 | 동전이 티스의 손에서 떨어져 바닥에 구릅니다. 한 번도 놓친 적이 없던 동전인데, 티스는 주울 생각도 하지 않습니다. 「…떨어뜨렸네. 처음이야. 웃긴 게 뭔지 알아? 8년 동안 내가 흉내 낸 그 목소리, 그거 아빠한테 쓰던 목소리야. 나한테 쓰던 게 아니라. 엄마가 날 어떻게 불렀는지는… [fade]기억도 안 나.[/fade]」 | `not_yet`, `own` |
| [own](../04_Dialogue_Database/camp_tis_act2.md#node-own) | `night` 1번 성공 | 티스가 입을 열었다가 그냥 다물고, 다시 엽니다. 이번에 나온 것은 누구의 흉내도 아닙니다. 「…[drop]티스.[/drop]」 티스는 코를 훌쩍이면서 웃습니다. 「[smile]이상하다. 내 목소리가 제일 어색해.[/smile]」 | `greet` |
| [not_yet](../04_Dialogue_Database/camp_tis_act2.md#node-not_yet) | `night` 1번 실패 | 「[tired]다음에. 오늘은 남의 목소리도 안 나와.[/tired]」 티스는 떨어진 동전을 줍는 대신 발로 슬슬 끌어옵니다. | `greet` |
| [per](../04_Dialogue_Database/camp_tis_act2.md#node-per) | `greet` 3번 | 티스는 동전을 굴리지 않고 손안에 꼭 쥐고 있습니다. 「[smile]오늘은 나를 '로웨나'라고 불렀어. 커튼도 없는데. …그냥 '응' 했어. 내 목소리로. 근데 그것도 통하더라.[/smile]」 | `greet` |
| [tricked](../04_Dialogue_Database/camp_tis_act2.md#node-tricked) | `greet` 4번 | 「[tired]'[wave]아빠 아직 버티니?[/wave]' '그럼, 버티지.' 이걸 하루에 여섯 번. 여섯 번이면 단골인데, 단골 할인도 없이.[/tired]」 티스는 동전을 튕기려다가 그만둡니다. 「[tired]나 원래 이 일 잘했는데. 요즘은 [fade]숨이 차.[/fade][/tired]」 | `greet` |
| [expose](../04_Dialogue_Database/camp_tis_act2.md#node-expose) | `greet` 5번 | 티스가 웃습니다. 그런데 끝나야 할 데서 웃음이 끝나지 않습니다. 「[smile]아. 그래. 다들 알게 되는 거네. …그럼 난 갈게. 손님들이 다 알면 그 장사는 끝이야.[/smile]」 티스는 정말로 짐을 싸더니, 가기 전에 당신 손에 동전 하나를 쥐여 줍니다. 「거스름돈.」 | 끝 |
| [daily](../04_Dialogue_Database/camp_tis_act2.md#node-daily) | `greet` 6번 | 「[grin]'[wave]내 말투 흉내 내지 마.[/wave]' …어때, 똑같지? 끝에서 턱 드는 것까지. 안 할게. 아마.[/grin]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_tis_act2.md#node-leave) | `greet` 7번 | 「잘 자.」 | 끝 |
| [close](../04_Dialogue_Database/camp_tis_act2.md#node-close) | `greet` 1번 | 티스가 당신의 손바닥에 동전을 놓고, 그 위에 제 손을 덮습니다. 「[smile]앞이면 네가 안고, 뒤면 내가 안고.[/smile]」 동전은 확인하지 않습니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_tis_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_tis_act2.md#node-close_end) | `close` 2번 | 티스는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 tc_tis_exit

전체 분기: [tc_tis_exit](../04_Dialogue_Database/tc_tis_exit.md) · 기획 메모: 계단 앞 — 티스가 떠난다. 금화를 들고(들키지 않으면). 갇힌 부녀를 도왔는지에 따라 첫마디가 다르다.

- 언제: 구역 진입: 초소 지하 감방 구역 「way_out」(`way_out`) · 필요한 인물 `tis` — [동행: tis]
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `tc_freed_corin`이면 → `saved`
- 말머리: `tc_left_corin`이면 → `left`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/tc_tis_exit.md#node-greet) | 시작 | 계단 위에서 찬 바람이 내려옵니다. 티스가 먼저 올라가 밖을 살피더니 돌아봅니다. 「[grin]아무도 없어. 자, 약속대로 여기서부터 남남.[/grin]」 | `caught`, `stay`, `thanks` |
| [saved](../04_Dialogue_Database/tc_tis_exit.md#node-saved) | 시작 | 계단 위에서 찬 바람이 내려옵니다. 티스가 먼저 올라가 밖을 살피더니, 돌아보지 않고 말합니다. 「아까 그 들보. 안 들어도 됐잖아. 나였으면… [slow]아니, 됐어.[/slow] 약속대로 여기서부터 남남.」 | `caught`, `stay`, `thanks` |
| [left](../04_Dialogue_Database/tc_tis_exit.md#node-left) | 시작 | 계단 위에서 찬 바람이 내려옵니다. 티스가 먼저 올라가 밖을 살핍니다. 「그 사람들, 두고 왔네. 뭐라 하는 거 아니야. 나도 그랬을 거니까.」 농담이 뒤따라 나오지 않습니다. 「[wary]약속대로 여기서부터 남남.[/wary]」 | `caught`, `stay`, `thanks` |
| [stay](../04_Dialogue_Database/tc_tis_exit.md#node-stay) | `greet` 2번; `saved` 2번; `left` 2번 | 티스의 웃음이 반 박자 늦습니다. 「싫어. 나랑 다니면 다들 뭘 잃어버려. 그리고 난 빚지는 거 질색이야. [whisper]지우는 것도.[/whisper]」 그러고는 당신 어깨를 툭 치고 계단을 뛰어 올라갑니다. 발소리가 멎고 한참 뒤에야, 당신은 허리춤이 가벼워진 것을 알아차립니다. | 끝 |
| [thanks](../04_Dialogue_Database/tc_tis_exit.md#node-thanks) | `greet` 1번; `greet` 3번 실패; `saved` 1번; `saved` 3번 실패; `left` 1번; `left` 3번 실패 | 「[grin]고맙긴. 나도 덕 좀 봤는데.[/grin]」 티스가 당신 어깨를 툭 치고 계단을 뛰어 올라갑니다. 발소리가 멎고 한참 뒤에야, 당신은 그 '덕'이 무슨 뜻인지 알아차립니다. 허리춤이 가볍습니다. | 끝 |
| [caught](../04_Dialogue_Database/tc_tis_exit.md#node-caught) | `greet` 3번 성공; `saved` 3번 성공; `left` 3번 성공 | 당신이 손목을 잡자 티스가 얼어붙습니다. 손가락 사이에 당신 금화가 끼워져 있습니다. 「[surprise]…눈도 좋네.[/surprise]」 티스가 금화를 하나씩 도로 내려놓습니다. 「[whisper]보통은 여기서 때리던데.[/whisper] …안 때려? 이상한 사람이네.」 그러고는 계단 위로 사라집니다. | 끝 |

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
| 대화 [camp_last_night/tis_love](../04_Dialogue_Database/camp_last_night.md#node-tis_love) | — | 「[whisper]내일 끝나면 받으러 갈게. 그러니까 너도 거기 있어야 돼. 이건 대사 아니야.[/whisper]」 |
| 대화 [clash_torvan_tis/greet](../04_Dialogue_Database/clash_torvan_tis.md#node-greet) | — | 「[grin]그 거짓말 덕에 아무도 안 죽었잖아요, 아저씨. 남는 장사 아니에요?[/grin]」 |
| 대화 [clash_torvan_tis/calmed](../04_Dialogue_Database/clash_torvan_tis.md#node-calmed) | — | 「[smile]…아저씨 거짓말 못 하는 거, 그거 재능이에요. 비싼 재능. 부러워서 그래요, 됐죠?[/smile]」 |
| 대화 [night_anchor/tis](../04_Dialogue_Database/night_anchor.md#node-tis) | — | 「닻이 끊기니까, 망자들 목소리가 한꺼번에 [wave]'아'[/wave] 하더라. 놀란 것처럼. 아니면… 하품?」 |
| 대화 [night_anchor/tis](../04_Dialogue_Database/night_anchor.md#node-tis) | [love: tis] | 「그림자가 움직인 기념. [grin]다음 닻 끊으면 하나 더.[/grin]」 |
| 대화 [night_anchor/tis](../04_Dialogue_Database/night_anchor.md#node-tis) | 꺼짐([favor: tis_0]) | 「축하해, 영웅님.」 |
| 대화 [night_border/tis](../04_Dialogue_Database/night_border.md#node-tis) | — | 「여기 완전 좋다. 조명이 안 꺼지잖아. [fade]조명이…[/fade]」 |
| 대화 [night_border/tis](../04_Dialogue_Database/night_border.md#node-tis) | [love: tis] | 「[smile]못생겼어. 얘랑 살래.[/smile]」 |
| 대화 [night_border/tis](../04_Dialogue_Database/night_border.md#node-tis) | 꺼짐([favor: tis_0]) | 「네 그림자, 어디까지 가나 보고 있었어.」 |
| 대화 [night_tithe/tis](../04_Dialogue_Database/night_tithe.md#node-tis) | — | 「장부에 이름이 줄줄이 있었잖아. 나 그런 거 보면 자동으로 목소리가 떠올라. 이 사람은 이랬겠다, 저 사람은 저랬겠다. [sad]오늘은 좀 시끄럽네.[/sad]」 |
| 대화 [night_tithe/tis](../04_Dialogue_Database/night_tithe.md#node-tis) | [love: tis] | 「[whisper]아무 말이나 해. 네 목소리 하나만 들리게.[/whisper]」 |
| 대화 [night_tithe/tis](../04_Dialogue_Database/night_tithe.md#node-tis) | 꺼짐([favor: tis_0]) | 「난 괜찮아! 잘 자!」 |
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
| [sd_wake](../04_Dialogue_Database/sd_wake.md) | 조건 없음(항상) | 나 배불러. 근데 뭘 먹은 기억이 없어. 이게 제일 억울해. |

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
| `banter_den_wolves` | `den_wolves_spared` | 티스 마르로우: 굴 지나올 때 숨 참았죠.<br>토르방 하르크: 새끼가 자고 있었다.<br>티스 마르로우: 늑대는 코로 깨요. 숨이 아니라.<br>토르방 하르크: …다음엔 씻고 가지. |
| `banter_trick_vials` | `lm_heist_gift` | 티스 마르로우: 트릭이 준 병, 마개에 이빨 자국 있는 거 봤어?<br>사이라 벨: 급할 때 입으로 땄겠지.<br>티스 마르로우: 아껴 둔 걸 준 거야. 우리한테. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| 마지막 전투의 약속 발동(상대 vesperon) | 신호 봤어. 내가 뒤에서. | `data/content/vows.json:19` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `tis_walked` | 깃발 `tis_walked_out` | 티스는 말을 하고 떠났습니다. 그 뒤로 변경의 장터마다 점쟁이가 하나씩 늘었다는 소문이 돕니다. 점은 엉터리인데, [slow]나쁜 손님은 기가 막히게 알아본다고 합니다.[/slow] |
| `tis_1` | 깃발 `tis_left` | 티스는 떠났습니다. 변경 어딘가에 '목소리를 팔지 않는 대필꾼'이 있다는 소문이 돕니다. 정말인지 확인한 사람은 아직 없습니다. |
| `tis_2` | (깃발 `tis_last_lie` 그리고 깃발 `mark_spread_3` 그리고 깃발 `world_endless`) | 표식은 끝내 티스를 삼켰습니다. 티스는 끝나지 않는 저녁의 '망자의 입'이 되어, [wave]수백 명의 목소리[/wave]로 말합니다. 자기 목소리는 [fade]잊어버렸습니다.[/fade] |
| `tis_3` | (깃발 `tis_mother_let_go` 그리고 깃발 `world_endless`) | 티스는 고요골로 들어가 엄마 곁에 앉았습니다. 거기서 티스는 다시는 연기하지 않아도 되는 딸이 되었습니다. |
| `tis_4` | (깃발 `tis_curtain_opened` 그리고 깃발 `tis_family_together` 그리고 깃발 `world_sun_set`) | 페르는 그 밤을 넘기지 못했습니다. 그래도 마지막으로 들은 것은 진짜 목소리 둘이었습니다. 티스와 로웨나는 장례를 함께 치렀고, 함께 울었습니다. |
| `tis_5` | (깃발 `tis_curtain_opened` 그리고 깃발 `world_sun_set`) | 티스는 고향에서 대필꾼이 되었습니다. 편지마다 맨 끝에 자기 진짜 이름을 씁니다. 유족이 죽은 사람의 목소리를 부탁하면 거절하고, 대신 [slow]같이 울어 줍니다.[/slow] |
| `tis_6` | (깃발 `tis_curtain_opened` 그리고 깃발 `world_endless`) | 페르는 그 밤을 넘겼고, 그다음 밤도 넘겼습니다. 해가 지지 않으니까요. 티스는 밤마다 커튼을 걷고 자기 목소리로 아버지를 재웁니다. 아버지는 매번 처음 듣는 것처럼 웃습니다. |
| `tis_7` | 항상(앞의 것이 모두 안 맞을 때) | 티스는 다시 장사를 시작했습니다. 이제는 표식 없이 원래 실력으로만 합니다. 손님들은 예전만큼 울지 않습니다. 티스는 그게 다행이라고 생각합니다. |
| `love_tis_sun` | 깃발 `world_sun_set` | 티스의 대필 가게 문에는 종 대신 동전 두 개가 걸려 있습니다. 문이 열리면 서로 부딪혀 소리가 납니다. 티스는 당신이 들어올 때만 소리가 다르다고 우깁니다. [slow]그건 거짓말입니다. 아마도요.[/slow] |
| `love_tis_endless` | 깃발 `world_endless` | 끝나지 않는 저녁 속에서, 티스는 밤마다 당신에게 이야기를 하나씩 합니다. 지어낸 것 하나, 진짜 하나. 당신은 이제 [slow]한 번도 틀리지 않습니다.[/slow] |
