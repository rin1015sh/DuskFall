# 이세른 몰라스 (isern)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 이세른 몰라스 |
| 영어 이름 | Isern Molas |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | — |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md), [언덕길](../02_World_and_Maps/ember_road.md), [옛 천문관](../02_World_and_Maps/old_observatory.md) |
| 처음 태도 | 파티 합류 가능 |
| 전투 능력 | 동료 클래스 위저드 |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽으면 [`dead_isern`](../10_World_State_and_Flags/flags_def.md#dead_isern)이(가) 켜진다. |
| 관련 퀘스트 | [부치지 못한 편지](../05_Quest_Database/cq_isern.md)(퀘스트 단계 burned, 퀘스트 단계 chose, 퀘스트 단계 end_isern_left (완료), 퀘스트 단계 isern_left, 퀘스트 단계 maren, 퀘스트 단계 pressed, 퀘스트 단계 restored, 퀘스트 단계 spared, 퀘스트 시작); [일곱 닻](../05_Quest_Database/mq_seven_anchors.md)(퀘스트 단계 maren, 퀘스트 시작); [떼어 간 석 줄](../05_Quest_Database/watch_inscription.md)(퀘스트 단계 asked, 퀘스트 단계 done (완료), 퀘스트 단계 rune, 퀘스트 단계 scholar, 퀘스트 단계 wagon (완료), 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 정직 +1, 질서 +1, 자유 +1, 기만 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 미친 왕의 의식을 계산해 준 천문학자 — 그리고 그 기억을 스스로 지운 사람. `docs/story/companions.md:214`
- 원하는 것:** 황혼의 원리를 밝혀 표식을 지우기(학자의 자존심). **필요한 것:** 잊음으로 도망친 자신을 마주하고 책임지기. `docs/story/companions.md:215`
- 버릇:** 남의 틀린 말을 고친다. 감정이 오르면 더 건조해진다. 매일 밤 '마렌에게'로 시작하는 편지를 쓴다. 코 고는 소리를 센다. `docs/story/companions.md:216`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | — | 75,90 | `isern` | 동료 | 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`) | [recruit_isern](../04_Dialogue_Database/recruit_isern.md) | `data/maps/ashbrook_vale.json:713` |
| [언덕길](../02_World_and_Maps/ember_road.md) | — | 58,28 | `isern` | 동료 | 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`) | [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md) | `data/maps/ember_road.json:588` |

겉모습: 몬스터·클래스 기본 인형

**죽거나 살려 두면 달라지는 것**

| 깃발 | 바뀌는 콘텐츠 |
|---|---|
| [`dead_isern`](../10_World_State_and_Flags/flags_def.md#dead_isern) | [언덕길](../02_World_and_Maps/ember_road.md)의 [이세른 몰라스](../03_NPC_Database/isern.md)(`isern`) — 인물·적 등장 조건(꺼져 있어야 함) |

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_isern/impressed](../04_Dialogue_Database/recruit_isern.md#node-impressed) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_isern/lied](../04_Dialogue_Database/recruit_isern.md#node-lied) | 동료 관계(본 일의 표식): 기만(`deceit`) |
| [recruit_isern/sorry](../04_Dialogue_Database/recruit_isern.md#node-sorry) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_isern/whole](../04_Dialogue_Database/recruit_isern.md#node-whole) | 동료 영입: 이세른 몰라스 |
| [recruit_isern_wagon/join](../04_Dialogue_Database/recruit_isern_wagon.md#node-join) | 동료 영입: 이세른 몰라스 |
| [recruit_isern_wagon/join_cold](../04_Dialogue_Database/recruit_isern_wagon.md#node-join_cold) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_isern_wagon/join_cold](../04_Dialogue_Database/recruit_isern_wagon.md#node-join_cold) | 동료 영입: 이세른 몰라스 |
| [camp_isern_act2/accuse](../04_Dialogue_Database/camp_isern_act2.md#node-accuse) | 파티 이탈: 이세른 몰라스 |

## 상황별 대사 전문

### 대화 recruit_isern

전체 분기: [recruit_isern](../04_Dialogue_Database/recruit_isern.md) · 기획 메모: [1-05] 국경 표석 앞의 이세른. '처음 보는 글자'라면서 막힘없이 읽음(숨은 과거의 첫 떡밥). 첫 대화로는 합류하지 않는다 — 떼어 간 석 줄(isern_line_shrine·farm·bridge)을 찾아다 주면 '다음 비문까지'. 지어내면 알아챈다(isern_lied). 마음이 상했으면 먼저 언덕길로(recruit_isern_wagon).

- 언제: 잿개울 골짜기의 이세른 몰라스에게 말 걸기(칸 75,90) — 꺼짐(`isern_recruited`) 그리고 꺼짐(`isern_at_wagon`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `isern_met`이면 → `talk`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_isern.md#node-greet) | 시작 | 「그림자 좀 치워 줄래요? 글자가 안 보여서요. …고마워요. 아니, 정확히는 아직 고맙지 않네요. 아직도 거기 서 있으니까요.」<br>— 자동 판정 `isern_knows_script`: 이세른은 처음 보는 글자라고 했습니다. 그런데 읽는 것을 보니, 손가락이 늘 다음 글자에 먼저 가서 기다립니다.<br>— 자동 판정 `inscription_dusk_rune`: 비문 끝에 누가 나중에 덧새긴 문양이 있습니다. 반원 아래로 줄이 몇 개 뻗은 모양인데, 당신 손등의 [gold]낙인[/gold]과 닮았습니다. | `corrected_back`, `doubt`, `got_bridge`, `got_farm`, `got_shrine`, `impressed`, `leave`, `lied`, `offer`, `reading`, `rune`, `whole`, `whole_cold` |
| [talk](../04_Dialogue_Database/recruit_isern.md#node-talk) | `reading` 2번; `impressed` 2번; `rune` 2번; `doubt` 1번; `terms` 1번; `got_shrine` 1번 | 이세른이 펜을 든 채 고개만 돌립니다. 「네. 듣고 있어요. 정확히는, 절반쯤요.」 | `corrected_back`, `doubt`, `got_bridge`, `got_farm`, `got_shrine`, `impressed`, `leave`, `lied`, `offer`, `reading`, `rune`, `whole`, `whole_cold` |
| [reading](../04_Dialogue_Database/recruit_isern.md#node-reading) | `greet` 7번; `talk` 7번 | 「옛 변경 순찰대의 표석인데, 지워진 왕국의 글자인 데다 저도 처음 보는 서체라 어디까지나 짐작이에요. '해 기우는 쪽을 지켜라.' 거기까지는 남아 있어요. 그 아래 석 줄은 누가 [b]글자째 떼어 갔고요.[/b] 그 솜씨가 글씨보다 낫네요.」 | `offer`, `talk` |
| [impressed](../04_Dialogue_Database/recruit_isern.md#node-impressed) | `greet` 8번 성공; `greet` 13번; `talk` 8번 성공; `talk` 13번 | 이세른이 셋째 줄을 다시 들여다보더니, 제가 써 둔 것 위에 펜으로 줄을 하나 긋습니다. 「…순찰 기록이 맞아요. 제가 틀렸고요.」 그리고 다시 한 번, 이번에는 당신에게 들으라는 듯이 말합니다. 「제가 틀렸어요. 이 말을 하게 만든 사람은 올해 들어 당신이 처음이에요.」 | `offer`, `talk` |
| [corrected_back](../04_Dialogue_Database/recruit_isern.md#node-corrected_back) | `greet` 8번 실패; `talk` 8번 실패 | 「[proud]틀렸어요. 아, 기분 나빠하지는 마요. 틀리는 것은 배움의 첫 단계이고, 보통은 거기서 그만두지만 않으면 돼요. 두 번째 단계는 제 말을 듣는 것이고요.[/proud]」 | `leave`, `offer` |
| [rune](../04_Dialogue_Database/recruit_isern.md#node-rune) | `greet` 9번; `talk` 9번 | 쉬지 않고 움직이던 이세른의 펜이 멈춥니다. 소매를 걷어 보이는데, 거기에도 잿빛 반원이 있습니다. 「…저도 있어요. 며칠 전에 생겼고요. 표본이 둘이면 비교는 할 수 있어요. 결론은 못 내지만요.」 소매를 도로 내리는 손이 조금 빠릅니다. | `offer`, `talk` |
| [doubt](../04_Dialogue_Database/recruit_isern.md#node-doubt) | `greet` 10번; `talk` 10번 | 「[wary]…짐작이 좋은 편이에요.[/wary]」 대답은 태연한데 펜을 쥔 손에는 힘이 들어가 있습니다. 「[wary]변경을 오래 떠돌다 보면 낯선 글자도 낯이 익는 법이고, 그건 특별히 이상한 일이 아니에요. 전혀요.[/wary]」 | `talk` |
| [offer](../04_Dialogue_Database/recruit_isern.md#node-offer) | `greet` 11번; `talk` 11번; `reading` 1번; `impressed` 1번; `corrected_back` 1번; `rune` 1번 | 「아니요.」 이세른이 뜻밖에도 바로 대답합니다. 「읽던 줄을 끝내지 않고 일어나 본 적이 없어요. 그런데 이 돌은 끝이 없네요, 떼어 갔으니까. 반듯한 돌은 귀해요. 이 골짜기 어느 집 [b]문턱이나 담 밑, 물가[/b]에 박혀 있을 거예요.」 펜이 당신을 가리킵니다. 「저는 여기서 베끼고, 당신은 돌아다니시고. 공평하지 않아요?」 | `leave`, `terms` |
| [terms](../04_Dialogue_Database/recruit_isern.md#node-terms) | `offer` 1번 | 「읽을 게 더 있는 쪽으로 가겠어요. 그게 당신 쪽이라면, 정확히는, 우연히 같은 방향인 거고요.」 | `talk` |
| [got_shrine](../04_Dialogue_Database/recruit_isern.md#node-got_shrine) | `greet` 1번; `talk` 1번 | 이세른이 받아 적다가 콧소리를 냅니다. 「사당 문턱에 '문을 닫고'를 깔았네요. 까는 사람은 못 읽었겠지만, 저라면 못 밟아요.」 | `talk` |
| [got_farm](../04_Dialogue_Database/recruit_isern.md#node-got_farm) | `greet` 2번; `talk` 2번 | 「종이 울리면 열어라.」 이세른이 소리 내어 읽고, 다시 한 번 읽습니다. 「닫았으면 여는 말도 있어야 맞지요. 문이란 건 그런 거니까. …그런데 무슨 종일까요.」 | `talk` |
| [got_bridge](../04_Dialogue_Database/recruit_isern.md#node-got_bridge) | `greet` 3번; `talk` 3번 | 이세른의 펜이 '안쪽'에서 멈춥니다. 「'닫는 손은 안쪽에 남는다.' …[slow]안쪽.[/slow]」 그 낱말을 적는데 글씨가 다른 줄보다 작습니다. 본인은 모르는 것 같습니다. | `talk` |
| [lied](../04_Dialogue_Database/recruit_isern.md#node-lied) | `greet` 6번; `talk` 6번 | 이세른은 끝까지 듣고, 받아 적지 않습니다. 「세 번째 낱말이 이 글자로는 쓸 수 없는 소리예요. 백 년쯤 뒤에 생긴 말이거든요.」 화를 내지도 않습니다. 그냥 펜을 당신에게서 돌려놓습니다. 「모르겠다고 했으면 더 좋았을 텐데요.」 | `leave`, `sorry` |
| [sorry](../04_Dialogue_Database/recruit_isern.md#node-sorry) | `lied` 1번 | 「그게 두 번째 단계예요.」 이세른이 펜을 도로 듭니다. | `talk` |
| [whole](../04_Dialogue_Database/recruit_isern.md#node-whole) | `greet` 4번; `talk` 4번 | 이세른이 네 줄을 나란히 놓습니다. 「'해 기우는 쪽을 지켜라. 저녁이 오면 문을 닫고, 종이 울리면 열어라. 닫는 손은 안쪽에 남는다.'」 한참 동안 책을 덮지 않습니다. 「순찰 수칙인 줄 알았는데, 이건 [b]교대 순번[/b]이에요. 누군가는 남기로 하고 간 거예요.」 그러더니 짐을 챙깁니다. 생각보다 빠릅니다. 「좋아요, 잠깐만 동행할게요. 잠깐이라는 건, 정확히는, 다음 비문까지예요.」 | 끝 |
| [whole_cold](../04_Dialogue_Database/recruit_isern.md#node-whole_cold) | `greet` 5번; `talk` 5번 | 이세른이 네 줄을 나란히 놓고 읽습니다. 「…고마워요. 이건 진심이에요.」 그러고는 책을 덮습니다. 「같이 가는 건 다른 이야기고요. 저는 틀린 말은 고칠 수 있는데, 거짓말은 어디서부터 고쳐야 하는지 모르겠어요. 언덕길에 불탄 마차가 있대요. 거기 기록이 있다고. [b]먼저 갈게요.[/b]」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_isern.md#node-leave) | `greet` 12번; `talk` 12번; `corrected_back` 2번; `offer` 2번; `lied` 2번 | 이세른은 대답하지 않습니다. 펜은 벌써 다음 줄로 넘어갔습니다. | 끝 |

### 대화 recruit_isern_wagon

전체 분기: [recruit_isern_wagon](../04_Dialogue_Database/recruit_isern_wagon.md) · 기획 메모: [1-13] 불탄 마차의 이세른 — 1막의 마지막 기회. 궤짝의 계산서(wreck_calc_found)를 보여 주면 합류. 거짓말로 마음이 상했으면 사과나 약속이 필요하다. 표석에서 못 만났으면 stranger.

- 언제: 언덕길의 이세른 몰라스에게 말 걸기(칸 58,28) — 꺼짐(`isern_recruited`) 그리고 꺼짐(`dead_isern`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: 꺼짐(`isern_met`)이면 → `stranger`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_isern_wagon.md#node-greet) | 시작 | 재 속에 쪼그려 앉은 이세른이 손가락에 침을 묻혀 탄 종이를 넘깁니다. 「세 줄은 다 못 봤지만, 돌은 어디 안 가니까요. 종이는 타고요. 순서를 정하는 건 제가 잘해요.」<br>— [마음이 상함(호감 0 미만): isern]일 때: 재 속에 쪼그려 앉은 이세른이 당신을 알아보고도 인사를 고르지 못합니다. 「…안녕하세요. 정확히는, 그 말로 충분한지 모르겠네요.」 | `ask`, `calc`, `leave` |
| [stranger](../04_Dialogue_Database/recruit_isern_wagon.md#node-stranger) | 시작 | 불탄 마차의 재 속에 엘프 하나가 쪼그려 앉아 있습니다. 당신 그림자가 종이 위에 떨어지자 손만 휘휘 젓습니다. 「그림자 좀 치워 줄래요? 글자가 안 보여서요.」 그 손등에 [gold]잿빛 반원[/gold]이 있습니다. | `ask`, `calc`, `leave` |
| [ask](../04_Dialogue_Database/recruit_isern_wagon.md#node-ask) | `greet` 2번; `stranger` 2번 | 「천문원 계산서요. 이 마차가 나르던 것 중에 한 장이 [b]궤짝[/b]에 있다는데, 궤짝은 잠겼고 저는 자물쇠를 글로만 배웠어요.」 | `leave` |
| [calc](../04_Dialogue_Database/recruit_isern_wagon.md#node-calc) | `greet` 1번; `stranger` 1번 | 이세른이 종이를 받아 들고 읽습니다. 아니, 읽는 것보다 눈이 먼저 갑니다. 「…맞아요. 이거예요.」 서명 위에 엄지가 얹혀 있어서 글자가 보이지 않습니다. 「이 계산이 가리키는 데로 가야겠어요. 혼자 갈 거리는 아니네요. …물어보는 거예요, 지금.」 | `join`, `join_cold`, `leave` |
| [join](../04_Dialogue_Database/recruit_isern_wagon.md#node-join) | `calc` 1번 | 「정확히는, 우연은 아니에요.」 이세른이 재를 털고 일어납니다. 소매가 까맣습니다. 「그래도 그렇게 말해 줘서 고마워요.」 | 끝 |
| [join_cold](../04_Dialogue_Database/recruit_isern_wagon.md#node-join_cold) | `calc` 2번; `calc` 3번 | 이세른이 새 장을 폅니다. 맨 위에 당신 이름을 적고 그 아래를 비워 둡니다. 「빈칸으로 시작할게요. 오늘부터요.」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_isern_wagon.md#node-leave) | `greet` 3번; `stranger` 3번; `ask` 1번; `calc` 4번 | 「네.」 이세른은 벌써 다음 장을 넘기고 있습니다. | 끝 |

### 대화 bond_isern_1

전체 분기: [bond_isern_1](../04_Dialogue_Database/bond_isern_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `isern` · 우선순위 8 — [favor: isern_20] 그리고 꺼짐(`bond_isern_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 60 — [favor: isern_20] 그리고 꺼짐(`bond_isern_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_isern_1.md#node-greet) | 시작 | 이세른이 수첩에 막대를 긋고 있습니다. 「오늘 당신이 한숨을 쉰 횟수예요. 열한 번이에요. 어제보다 넷이 늘었어요. 원인을 알고 싶어요.」<br>— `isern_memory_restored`일 때: 이세른이 수첩에 막대를 긋고 있습니다. 「오늘 당신이 한숨 쉰 횟수야. 열한 번. 어제보다 넷이 늘었어. 원인을 알고 싶어.」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_isern_1.md#node-ask) | `greet` 1번 | 「모든 사람의 것을 세지는 않아요.」 이세른이 제 말에 제가 놀란 듯 펜을 멈춥니다. 「…방금 그 문장은 기록하지 않겠어요.」<br>— `isern_memory_restored`일 때: 「모두의 걸 세는 건 아니야.」 이세른이 제 말에 제가 놀란 듯 펜을 멈춥니다. 「…방금 그 문장은 기록 안 할래.」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_isern_1.md#node-spark) | `greet` 2번; `ask` 1번 | 이세른이 수첩을 거꾸로 듭니다. 알아차리지 못한 것 같습니다. 「그, 그건 표본이 너무 작아요. 결론을 내기에는.」 그가 막대 셋에 동그라미를 칩니다. 「[whisper]관찰을… 계속하겠어요.[/whisper]」<br>— `isern_memory_restored`일 때: 이세른이 수첩을 거꾸로 듭니다. 알아차리지 못한 것 같습니다. 「그, 그건 표본이 너무 작아. 결론을 내기엔.」 그가 막대 셋에 동그라미를 칩니다. 「[whisper]관찰은… 계속할게.[/whisper]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_isern_1.md#node-pal) | `greet` 3번; `ask` 2번 | 「그건 0이라서 셀 것이 없어요.」 그렇게 말하면서 이세른의 입꼬리가 올라갑니다. 당신은 손가락 하나를 폅니다. 「[surprise]…이건 무효예요.[/surprise]」<br>— `isern_memory_restored`일 때: 「그건 0이라서 셀 게 없어.」 그렇게 말하면서 이세른의 입꼬리가 올라갑니다. 당신은 손가락 하나를 폅니다. 「[surprise]…이건 무효야.[/surprise]」 | 끝 |
| [off](../04_Dialogue_Database/bond_isern_1.md#node-off) | `greet` 4번; `ask` 3번 | 이세른이 고개를 끄덕이고 그 장을 깨끗이 찢어 불에 넣습니다. 타는 동안 막대 열한 개가 잠깐 빛납니다. | 끝 |

### 대화 bond_isern_2

전체 분기: [bond_isern_2](../04_Dialogue_Database/bond_isern_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `isern` · 우선순위 8 — [favor: isern_40] 그리고 `bond_isern_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_isern_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 60 — [favor: isern_40] 그리고 `bond_isern_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_isern_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_isern`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_isern_2.md#node-greet) | 시작 | 이세른이 흙바닥에 별자리를 그려 놓고 당신을 부릅니다. 뜨지 않은 지 열다섯 해가 된 별들입니다. 손가락 하나만큼 빈자리가 있군요. 이름이 아직 없는 별이라고 합니다. | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_isern_2.md#node-heart) | `greet` 1번 | 이세른이 흙 묻은 손가락을 내려다봅니다. 「146년 동안 저는 확인된 것만 말했어요. 이건 확인할 수가 없어요. 잴 단위도 없고, 반복하면 값이 매번 커져요.」 그가 숨을 고릅니다. 「[tremble]그래도 말하겠어요. 당신을 사랑하는 것 같아요.[/tremble] '같아요'는 빼겠어요.」<br>— `isern_memory_restored`일 때: 이세른이 흙 묻은 손가락을 내려다봅니다. 「146년 동안 난 확인된 것만 말했어. 이건 확인할 수가 없어. 잴 단위도 없고, 반복하면 값이 매번 커져.」 그가 숨을 고릅니다. 「[tremble]그래도 말할래. 당신을 사랑하는 것 같아.[/tremble] '같아'는 뺄게.」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_isern_2.md#node-yes) | `heart` 1번 | 이세른은 대답할 말을 찾다가 포기합니다. 대신 당신의 손목을 잡고 맥을 짚습니다. 하나, 둘. 그러다 세는 것을 잊습니다. 「[smile]…처음이에요. 세다가 놓친 건.[/smile]」<br>— `isern_memory_restored`일 때: 이세른은 대답할 말을 찾다가 포기합니다. 대신 당신의 손목을 잡고 맥을 짚습니다. 하나, 둘. 그러다 세는 것을 잊습니다. 「[smile]…처음이야. 세다가 놓친 건.[/smile]」 | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_isern_2.md#node-dark) | `yes` 1번 | 이세른이 등불의 심지를 직접 내립니다. [fade]흙에 그린 별들은 아침까지 아무도 밟지 않았습니다.[/fade] 다음 날 수첩에는 한 줄이 있습니다. '기록 없음. 이유: 바빴음.' | 끝 |
| [held](../04_Dialogue_Database/bond_isern_2.md#node-held) | `yes` 2번 | 두 사람은 흙에 그린 하늘을 베고 눕습니다. 이세른이 없는 별을 하나씩 가리킵니다. 당신은 그가 가리키는 대로 봅니다. 정말로 있는 것 같습니다. | 끝 |
| [no](../04_Dialogue_Database/bond_isern_2.md#node-no) | `heart` 3번 | 「알겠어요. 가설 기각.」 이세른이 별들을 하나도 지우지 않고 일어섭니다. 「[sad]다만 자료는 버리지 않겠어요. 좋은 자료였어요.[/sad]」<br>— `isern_memory_restored`일 때: 「알았어. 가설 기각.」 이세른이 별들을 하나도 지우지 않고 일어섭니다. 「[sad]근데 자료는 안 버릴래. 좋은 자료였어.[/sad]」 | 끝 |
| [taken](../04_Dialogue_Database/bond_isern_2.md#node-taken) | `heart` 2번 | 「알고 있어요. 관측 자료는 충분했으니까요.」 이세른이 흙 위의 빈자리를 손바닥으로 지웁니다. 「그래도 가설은 말해 두어야 해요. 말하지 않은 가설은 틀릴 수도 없으니까요.」<br>— `isern_memory_restored`일 때: 「알아. 관측 자료는 충분했으니까.」 이세른이 흙 위의 빈자리를 손바닥으로 지웁니다. 「그래도 가설은 말해 둬야 해. 말 안 한 가설은 틀릴 수도 없거든.」 | 끝 |
| [pal](../04_Dialogue_Database/bond_isern_2.md#node-pal) | `greet` 2번 | 그 별의 이름은 '거꾸로 읽은 지도'가 됩니다. 이세른은 정식 명칭으로 적기를 거부하다가, 결국 아주 작은 글씨로 적습니다. | 끝 |

### 대화 bond_isern_3

전체 분기: [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `isern` · 우선순위 8 — `bond_isern_2` 그리고 (`isern_memory_restored` 또는 `isern_letter_burned`) 그리고 꺼짐(`bond_isern_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 60 — `bond_isern_2` 그리고 (`isern_memory_restored` 또는 `isern_letter_burned`) 그리고 꺼짐(`bond_isern_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: isern]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_isern_3.md#node-greet) | 시작 | 이세른이 편지 상자를 앞에 두고 앉아 있습니다. 부치지 못한 편지가 가득합니다. 「마렌에게 쓴 것들이에요. 열다섯 해 치예요. 직접 전하면 화를 낼까요, 웃을까요.」<br>— `isern_memory_restored`일 때: 이세른이 편지 상자를 앞에 두고 앉아 있습니다. 부치지 못한 편지가 가득합니다. 「마렌한테 쓴 거야. 열다섯 해 치. 직접 주면 화낼까, 웃을까.」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_isern_3.md#node-pal) | `greet` 1번 | 이세른이 상자 뚜껑을 닫습니다. 「그럼 한 번은 화를 내고 한 번은 웃는 것으로 예상하겠어요.」 그가 잠깐 뒤에 덧붙입니다. 「고마워요. 이건 예상에 없던 말이에요.」<br>— `isern_memory_restored`일 때: 이세른이 상자 뚜껑을 닫습니다. 「그럼 한 번 화내고 한 번 웃는 걸로 예상할게.」 그가 잠깐 뒤에 덧붙입니다. 「고마워. 이건 예상에 없던 말이야.」 | 끝 |
| [off](../04_Dialogue_Database/bond_isern_3.md#node-off) | `greet` 2번 | 이세른이 상자의 각도를 조금 고칩니다. 당신이 놓은 자리에서 손톱만큼 왼쪽입니다. | 끝 |
| [love](../04_Dialogue_Database/bond_isern_3.md#node-love) | 시작 | 이세른이 편지 상자를 당신 앞으로 밀어 놓습니다. 「마렌에게 쓴 거예요. 저는 그 사람을 사랑했고, 그 사람을 버리는 계산을 끝까지 했어요. [slow]그걸 할 수 있는 사람이에요, 저는.[/slow] 다음 계산에 당신이 들어 있으면 어떻게 하겠어요?」<br>— `isern_memory_restored`일 때: 이세른이 편지 상자를 당신 앞으로 밀어 놓습니다. 「마렌한테 쓴 거야. 난 그 사람을 사랑했고, 그 사람을 버리는 계산을 끝까지 했어. [slow]난 그럴 수 있는 사람이야.[/slow] 다음 계산에 당신이 들어 있으면 어떡할래?」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_isern_3.md#node-good) | `love` 1번 | 이세른이 웃습니다. 소리를 내서 웃는 것은 처음입니다. 「[smile]그건 수학이 아니에요.[/smile]」 그는 새 종이를 꺼내 첫 줄을 씁니다. 당신의 이름으로 시작하는 편지입니다. 「이건 부칠 거예요. [whisper]매일이요.[/whisper]」<br>— `isern_memory_restored`일 때: 이세른이 웃습니다. 소리를 내서 웃는 것은 처음입니다. 「[smile]그건 수학이 아니야.[/smile]」 그는 새 종이를 꺼내 첫 줄을 씁니다. 당신의 이름으로 시작하는 편지입니다. 「이건 부칠 거야. [whisper]매일.[/whisper]」 | 끝 |
| [over](../04_Dialogue_Database/bond_isern_3.md#node-over) | `love` 2번 | 이세른이 고개를 끄덕입니다. 여러 번 끄덕입니다. 「[sad]맞는 답이에요. 맞는 답이라서 고칠 데가 없네요.[/sad]」<br>— `isern_memory_restored`일 때: 이세른이 고개를 끄덕입니다. 여러 번 끄덕입니다. 「[sad]맞는 답이야. 맞는 답이라서 고칠 데가 없네.[/sad]」 | 끝 |

### 대화 camp_isern_act1

전체 분기: [camp_isern_act1](../04_Dialogue_Database/camp_isern_act1.md) · 기획 메모: 1막 캠프 대화(이세른) + [C-이세른-1] 낯익은 글자(불탄 마차 계산서 — 조사 태그 wreck_calc_found).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_isern_act1.md#node-greet) | `spared` 1번; `maren` 1번; `corrected` 1번; `daily` 1번 | 이세른이 무릎에 편지지를 올려 두고 무언가를 쓰고 있습니다. 언제 봐도 첫 줄은 똑같이 '마렌에게.'입니다. 「말해도 돼요. 쓰면서 듣는 건 어렵지 않고, 정확히는 쓰는 쪽이 더 더디니까요.」 | `calc`, `close`, `corrected`, `daily`, `leave`, `maren` |
| [calc](../04_Dialogue_Database/camp_isern_act1.md#node-calc) | `greet` 2번 | 「흔한 머리글자예요. 이반 메르, 이솔 마크, 내가 이름을 댈 수 있는 사람만 세어도 천문원에 I. M.이 열은 있었을 거예요.」 대답은 막힘이 없는데, 펜은 아까부터 종이 한 자리에 멈춰 있습니다. 그 밑으로 잉크가 번져 갑니다. | `pressed`, `spared` |
| [pressed](../04_Dialogue_Database/camp_isern_act1.md#node-pressed) | `calc` 1번; `calc` 2번 | 이세른이 쓰던 편지지를 계산서 옆에 나란히 놓습니다. 손이 떨리자 다른 손으로 꾹 눌러 둡니다. 「[fear]…같은 필체네요. 그런데 나는 해의 길을 일곱 점에 묶는 계산 같은 건 해 본 적이 없고, 했다면 그런 걸 잊었을 리도 없어요. [slow]기억은 없다는데 손은 안다고 하면,[/slow] 둘 중 어느 쪽을 고쳐야 하는 걸까요. …오늘은 여기까지만 할게요.[/fear]」 | 끝 |
| [spared](../04_Dialogue_Database/camp_isern_act1.md#node-spared) | `calc` 3번 | 이세른이 당신 말을 고쳐 주려는 듯 입을 열었다가 그만둡니다. 남의 말을 고칠 기회를 그냥 보내다니, 이 사람답지 않은 일입니다. 「…고마워요. 무엇이 고마운지는 정확히 말하지 못하겠지만, 틀린 인사는 아닐 거예요.」 | `greet` |
| [maren](../04_Dialogue_Database/camp_isern_act1.md#node-maren) | `greet` 3번 | 이세른이 쓰던 편지를 접으며 대답합니다. 「[sad]수도에 두고 온 동반자예요. 류트를 탔고, 내가 별 이야기를 하면 그걸 곡으로 만들었는데, 틀린 데를 고쳐 주면 곡이 망가진다고 화를 냈어요. 부칠 데가 없으니 부치지는 않아요. [slow]얼굴이 자꾸 흐려져서,[/slow] 쓰는 동안만이라도 붙잡아 두려는 거예요.[/sad]」 | `greet` |
| [corrected](../04_Dialogue_Database/camp_isern_act1.md#node-corrected) | `greet` 4번 | 「당신 덕분에 하루 두 번으로 줄었어요. 목표는 한 번인데, 영영 이루지 못할 목표라서 오히려 마음에 들어요.」 | `greet` |
| [daily](../04_Dialogue_Database/camp_isern_act1.md#node-daily) | `greet` 5번 | 「잠이 아니라 명상이고, 정확히는 네 시간이에요. 그동안 당신들 코 고는 소리를 세는데 토르방이 일등, 놀랍게도 티스가 이등이에요.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_isern_act1.md#node-leave) | `greet` 6번 | 당신이 물러나자 펜 소리가 다시 이어집니다. | 끝 |
| [close](../04_Dialogue_Database/camp_isern_act1.md#node-close) | `greet` 1번 | 이세른이 당신의 맥을 짚습니다. 하나, 둘. 요즘은 늘 셋에서 그만둡니다. 이유를 물으니 [whisper]충분한 표본이라서[/whisper]라고 합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_isern_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_isern_act1.md#node-close_end) | `close` 2번 | 이세른은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_isern_act2

전체 분기: [camp_isern_act2](../04_Dialogue_Database/camp_isern_act2.md) · 기획 메모: 2막 캠프 대화(이세른). '그 밤' = [C-이세른-2] 직후. '너도 공범'이면 떠남.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 20 — `act2_started` 그리고 꺼짐(`act3_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) | `restored2` 1번; `burned` 1번; `student` 1번; `daily` 1번 | 이세른이 하늘을 올려다보고 있습니다. 별은 하나도 떠 있지 않은데, 눈은 어느 한 곳을 정해 두고 보는 것 같습니다. | `accuse`, `burned`, `close`, `daily`, `leave`, `restored`, `student` |
| [restored](../04_Dialogue_Database/camp_isern_act2.md#node-restored) | `greet` 2번 | 이세른이 손끝에 밴 묵은 잉크를 문지르며 말합니다. 「[sad]이제 안 써. 쓸 필요가 없지. 얼굴이 선명하니까. 마렌 얼굴이 선명해지니까 내가 한 짓도 선명해졌어. [drop]둘이 한 묶음이더라.[/drop][/sad]」 | `restored2` |
| [restored2](../04_Dialogue_Database/camp_isern_act2.md#node-restored2) | `restored` 1번 | 「나도. 그 사람은 고맙다고 할 줄 알았으니까.」 이세른이 등을 돌리려다 말고 당신을 봅니다. 「[slow]…고마워.[/slow] 방금 건 연습이야.」 | `greet` |
| [burned](../04_Dialogue_Database/camp_isern_act2.md#node-burned) | `greet` 3번 | 이세른이 편지지를 돌려 당신에게 보여 줍니다. '마렌에게. 미안하다.'라고 적혀 있습니다. 「[sad]계속 쓰고는 있는데, 첫 줄이 바뀌었어요. 무엇이 미안한지 모르고 쓰는 사과라서, 이것도 사과로 쳐도 되는지는 아직 검산하지 못했어요.[/sad]」 | `greet` |
| [student](../04_Dialogue_Database/camp_isern_act2.md#node-student) | `greet` 4번 | 「[sad]그 노인이 나를 그렇게 불렀을 때 나는 기뻤어요. 정확히는 숨 한 번 쉴 동안이었는데, 그 한 번 때문에 나머지를 전부 의심하게 돼요.[/sad]」<br>— `isern_memory_restored`일 때: 이세른은 별 없는 하늘에서 눈을 떼지 않고 대답합니다. 「[sad]기뻤어. 숨 한 번 쉴 동안. 15년 전에는 더 오래 기뻤지. [slow]그게 일곱 명 값이었고.[/slow][/sad]」 | `greet` |
| [accuse](../04_Dialogue_Database/camp_isern_act2.md#node-accuse) | `greet` 5번 | 이세른이 변명 한마디 없이 당신을 똑바로 보다가 자리에서 일어섭니다. 「[stern][drop]맞아. 공범이야.[/drop] 그럼 공범답게 주인에게 돌아가지. 칼레단에서 봐. 어느 쪽에 서 있을지는 그때 계산할게.[/stern]」 | 끝 |
| [daily](../04_Dialogue_Database/camp_isern_act2.md#node-daily) | `greet` 6번 | 「별이요. 여기서는 뜨지 않지만 위치는 외우고 있어서, 지금 당신 머리 위에 류트자리가 있다는 것도 알아요. 정식 이름은 아니고 마렌이 붙인 거예요.」<br>— `isern_memory_restored`일 때: 이세른이 손가락으로 허공에 줄을 몇 개 그어 보입니다. 「[smile]별. 안 떠도 자리는 외우니까. 지금 당신 머리 위에 류트자리가 있어. 정식 이름 아니야. 마렌이 붙였어. 이제 기억나.[/smile]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_isern_act2.md#node-leave) | `greet` 7번 | 이세른은 고개를 끄덕이고 다시 별 없는 하늘을 올려다봅니다. | 끝 |
| [close](../04_Dialogue_Database/camp_isern_act2.md#node-close) | `greet` 1번 | 이세른이 당신의 맥을 짚습니다. 하나, 둘. 요즘은 늘 셋에서 그만둡니다. 이유를 물으니 [whisper]충분한 표본이라서[/whisper]라고 합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_isern_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_isern_act2.md#node-close_end) | `close` 2번 | 이세른은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_isern_act3

전체 분기: [camp_isern_act3](../04_Dialogue_Database/camp_isern_act3.md) · 기획 메모: 3막 캠프(이세른) — 계산의 방 전.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 30 — `act3_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_isern_act3.md#node-greet) | `maren` 1번; `chalk` 1번 | 이세른이 분필 하나를 손안에서 굴리고 있습니다. 무언가 쓰려는 것은 아니고, 손이 가만있지를 못하는 모양입니다. | `chalk`, `close`, `leave`, `maren` |
| [maren](../04_Dialogue_Database/camp_isern_act3.md#node-maren) | `greet` 2번 | 「'고맙다'부터 하려고 연습하고 있어요. 그래도 그 사람은 분명히 순서가 틀렸다고, 미안하다가 먼저라고 할 거예요. 내 순서를 고치는 사람은 늘 그 사람이었으니까요.」<br>— `isern_memory_restored`일 때: 「'고맙다'부터. 연습했어. 그 애는 순서가 틀렸다고 하겠지. 미안하다가 먼저라고.」 이세른의 손안에서 분필이 한 바퀴 돕니다. 「맞는 말이라서 더 싫어.」 | `greet` |
| [chalk](../04_Dialogue_Database/camp_isern_act3.md#node-chalk) | `greet` 3번 | 「15년 전의 식을 고치려면 지워지는 것으로 써야 해요. 잉크로 쓴 건 지울 수 없으니까요.」 이세른이 손끝에 묻은 하얀 가루를 가만히 들여다봅니다. 「…사람도 그런지는 아직 증명하지 못했어요.」<br>— `isern_memory_restored`일 때: 「[stern]내 식을 고치러 가니까. 지워지는 걸로 써야지. 잉크로 썼다가 15년이 갔어.[/stern]」 이세른이 손끝에 묻은 가루를 탁탁 털어 냅니다. 「…사람도 고쳐지는지는 몰라. [b]증명 안 됐어.[/b]」 | `greet` |
| [leave](../04_Dialogue_Database/camp_isern_act3.md#node-leave) | `greet` 4번 | 내내 구르던 분필이 이세른의 손안에서 멈춥니다. | 끝 |
| [close](../04_Dialogue_Database/camp_isern_act3.md#node-close) | `greet` 1번 | 이세른이 당신의 맥을 짚습니다. 하나, 둘. 요즘은 늘 셋에서 그만둡니다. 이유를 물으니 [whisper]충분한 표본이라서[/whisper]라고 합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_isern_act3.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_isern_act3.md#node-close_end) | `close` 2번 | 이세른은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 isern_letter

전체 분기: [isern_letter](../04_Dialogue_Database/isern_letter.md) · 기획 메모: [C-이세른-2] 옛 천문관 서랍. 15년 전 이세른이 자신에게 쓴 편지(진실 8). 봉인 깨기(isern_memory_restored)·태우기(isern_letter_burned).

- 언제: 구역 진입: 옛 천문관 구역 「calc_office」(`calc_office`) · 필요한 인물 `isern` · 우선순위 3 — `isern_pressed` 그리고 [동행: isern] 그리고 꺼짐(`isern_memory_restored`) 그리고 꺼짐(`isern_letter_burned`)
- 언제: 구역 진입: 옛 천문관 구역 「관측대」(`observatory_top`) · 필요한 인물 `isern` · 우선순위 3 — [동행: isern] 그리고 꺼짐(`isern_memory_restored`) 그리고 꺼짐(`isern_letter_burned`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/isern_letter.md#node-greet) | 시작 | 이세른이 손을 대자 서랍이 저절로 열립니다. 안에는 편지가 한 장 들어 있는데, 틀림없는 이세른의 필체입니다. 「[letter]이걸 읽는다면 너는 또 도망치는 데 실패했다. 사흘 전 해가 멈췄다. 계산은 정확했다. 오차는 일곱 점 모두 0.0001 이내. 사흘 동안 자랑스러웠다. / [b]셋째 닻은 마렌이다.[/b] 내가 계산을 뒤집지 못하게 왕이 골랐다. 알고도 끝냈다. 끝내면 놓아줄 줄 알았는데, 왕은 그런 약속을 한 적이 없다. / 그래서 네 기억을 떼어 낸다. 봉인은 서랍 바닥에 있다. 깨면 전부 돌아온다. [drop]깨지 마라.[/drop] / 너는 틀린 걸 고쳐 주면 고맙다고 하는 사람이다. 나는 그런 사람이 아니었다. — 이세른, 해가 멈춘 지 사흘째[/letter]」 | `burned`, `chose`, `restored`, `silent` |
| [silent](../04_Dialogue_Database/isern_letter.md#node-silent) | `greet` 3번 실패 | 이세른은 편지를 쥔 채 꼼짝도 하지 않습니다. 「[sad][slow]…당신이 정해 줘요.[/slow] 내가 정해야 한다는 말은 옳지만, 나는 15년 전에도 남이 정한 대로 계산한 사람이에요.[/sad]」 | `burned`, `restored` |
| [chose](../04_Dialogue_Database/isern_letter.md#node-chose) | `greet` 3번 성공 | 이세른이 편지의 마지막 줄을 손톱으로 짚고 있습니다. 「깰게요. 마렌의 얼굴이 보고 싶어요. 더 그럴듯한 이유를 대고 싶은데, 그게 다라서 부끄럽네요.」 이세른이 서랍 바닥의 봉인을 누릅니다. 두 눈이 텅 비었다가, 잃었던 것이 밀려들듯 가득 찹니다. 「[surprise]아. 그래. 그랬지. [fade]그날 내가—[/fade][/surprise]」 이세른은 그 문장을 끝맺지 못합니다. | 끝 |
| [restored](../04_Dialogue_Database/isern_letter.md#node-restored) | `greet` 1번; `silent` 1번 | 이세른이 봉인을 누르자 두 눈이 텅 비었다가 다시 가득 찹니다. 구부정하던 등이 곧게 펴져, 잠깐 다른 사람을 보는 것 같습니다. 「기억났어. 계산도, 마렌 얼굴도. [slow]그날 내가 웃은 것도.[/slow]」 이세른은 편지를 네모반듯하게 접습니다. 「[tired][shake]빌어먹게 정확했네.[/shake] …고맙다는 말은 아직 할 줄 아는지 모르겠어.[/tired]」 | 끝 |
| [burned](../04_Dialogue_Database/isern_letter.md#node-burned) | `greet` 2번; `silent` 2번 | 편지가 타들어 갑니다. 이세른은 마지막 귀퉁이가 까맣게 말릴 때까지 눈을 떼지 않습니다. 「태운 게 맞았는지 이제 내 손으로는 검산할 수 없네요. 그러니 틀렸다 싶으면 당신이 고쳐 줘요.」 | 끝 |

### 대화 isern_observatory_door

전체 분기: [isern_observatory_door](../04_Dialogue_Database/isern_observatory_door.md) · 기획 메모: [2-09] 천문관 정문. 이세른이 동행하면 그녀의 인장으로 문이 열린다(observatory_sealed_open → 맵 flag_effects unlock).

- 언제: 구역 진입: 옛 천문관 구역 「observatory_door」(`observatory_door`) · 필요한 인물 `isern` — [동행: isern] 그리고 꺼짐(`act1_odric_blackmailed`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/isern_observatory_door.md#node-greet) | 시작 | 이세른이 사슬에 손을 얹자 자물쇠 안에서 무언가 돌아가는 소리가 납니다. 그러더니 사슬이 저절로 풀려 바닥으로 흘러내립니다. 「나는 이 문을 본 기억이 없는데, 문 쪽에서는 나를 알아보는 모양이네요.」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [ashcloak_ambush/isern](../04_Dialogue_Database/ashcloak_ambush.md#node-isern) | — | 「괜찮아요. 정확히는 손이 미끄러졌을 뿐이고, 저 사람의 이야기와는 아무 관계도 없는 일이에요. …계속하세요.」 |
| 대화 [calledan_factions/osrel](../04_Dialogue_Database/calledan_factions.md#node-osrel) | — | 「알아. 같은 식을 같은 순서로 풀었으니까. 이번엔 같이 고치자.」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | — | 「내일 내가 틀리면 고쳐 줘요. 정확히는, 내일도요.」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | `isern_memory_restored` 그리고 [동료가 가장 많이 본 표식: isern_honesty] | 「당신은 틀리면 틀렸다고 하더라. 난 그걸 146년 만에 배웠어. 그것도 편지 한 통에 두들겨 맞고.」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | `isern_memory_restored` 그리고 [동료가 가장 많이 본 표식: isern_order] | 「당신은 순서가 맞아. 묻고, 그다음에 정하잖아. 난 정하고 나서 물었어. [whisper]마렌한테도.[/whisper]」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | `isern_memory_restored` 그리고 [동료가 가장 많이 본 표식: isern_deceit] | 「당신 거짓말, 세어 봤어. 숫자는 말 안 할게. 나는 나한테까지 숨긴 사람이니까.」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | `isern_memory_restored` | 「[sad]내일 내가 틀리면 고쳐 줘. 15년 전에도 고쳐 주는 사람이 하나 있었는데, [slow]내가 안 들었어.[/slow][/sad]」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | [동료가 가장 많이 본 표식: isern_honesty] | 「당신은 틀리면 틀렸다고 말하더군요. 146년을 살고도 내가 익히지 못한 재능이니, 드물다고 해도 과장은 아닐 거예요.」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | [동료가 가장 많이 본 표식: isern_order] | 「[smile]당신은 순서가 맞아요. 먼저 묻고, 그다음에 정하잖아요. 마렌이 봤으면 좋아했을 거예요. 늘 내 순서를 고쳐 놓던 사람이니까요.[/smile]」 |
| 대화 [camp_last_night/isern](../04_Dialogue_Database/camp_last_night.md#node-isern) | [동료가 가장 많이 본 표식: isern_deceit] | 「당신이 한 거짓말을 세어 봤어요. 버릇이라서요. 몇 번인지 정확히 댈 수 있지만 대지 않을게요. 감춘 것이 있기로는 나도 마찬가지니까요.」 |
| 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) | — | 「깨워 놓고 코를 골았다고 놀릴 거잖아요.」 |
| 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) | — | 「…알겠어요. 쓰러져도 한 번은 일어날게요. 깨우는 사람이 있는데 계속 누워 있는 건 앞뒤가 맞지 않으니까요.」 |
| 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) | `isern_memory_restored` | 「깨워 놓고 코 골았다고 놀릴 거면서.」 |
| 대화 [camp_last_night/isern_1](../04_Dialogue_Database/camp_last_night.md#node-isern_1) | `isern_memory_restored` | 「…알았어. 쓰러져도 한 번은 일어날게. 약속은 계산 안 하고 하는 거라며.」 |
| 대화 [camp_last_night/isern_2](../04_Dialogue_Database/camp_last_night.md#node-isern_2) | — | 「세 번 했고, 세 번 다 같은 답이 나왔어요. 답이 마음에 들지 않을 때는 대개 계산이 맞은 거예요.」 |
| 대화 [camp_last_night/isern_2](../04_Dialogue_Database/camp_last_night.md#node-isern_2) | `isern_memory_restored` | 「[tired]세 번. 세 번 다 같아. 15년 전에도 세 번 했어. 그때도 다 맞았고. [slow]맞는 게 문제였지.[/slow][/tired]」 |
| 대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) | — | 「'마렌에게.' 거기까지 썼어요.」 |
| 대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) | — | 「[smile]오늘은 그다음 줄도 쓸 수 있을 것 같아요.[/smile]」 |
| 대화 [camp_last_night/isern_3](../04_Dialogue_Database/camp_last_night.md#node-isern_3) | `isern_memory_restored` | 「안 써. 내일 직접 말하면 되니까. …[whisper]첫 줄은 연습해 뒀어.[/whisper]」 |
| 대화 [clash_leonic_isern/greet](../04_Dialogue_Database/clash_leonic_isern.md#node-greet) | — | 「일곱 도시. 그 뒤로는 안 셌어.」 |
| 대화 [clash_leonic_isern/with_leaver](../04_Dialogue_Database/clash_leonic_isern.md#node-with_leaver) | — | 「[sad]…같이 세어 줄래? [slow]혼자 세면 숫자가 자꾸 얼굴이 돼.[/slow][/sad]」 |
| 대화 [clash_leonic_isern/ignored](../04_Dialogue_Database/clash_leonic_isern.md#node-ignored) | — | 「…그러면 각자의 장부는 각자 덮는 것으로 하겠습니다.」 |
| 대화 [clash_leonic_isern/calmed](../04_Dialogue_Database/clash_leonic_isern.md#node-calmed) | — | 「네 아버지 장부, 지금도 있어?」 |
| 대화 [clash_leonic_isern/calmed](../04_Dialogue_Database/clash_leonic_isern.md#node-calmed) | — | 「내 것도 있어. 둘 다 펴 놓자. 끝까지.」 |
| 대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) | — | 「[smile][slow]고마워, 마렌. 그리고 미안해.[/slow] 15년 치야.[/smile]」 |
| 대화 [isern_maren/fail_calc](../04_Dialogue_Database/isern_maren.md#node-fail_calc) | — | 「식은 읽을 수 있는데, 왜 이렇게 썼는지를 모르겠어요. [fade]모르는 걸 고칠 수는—[/fade]」 |
| 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) | — | 「[stern]해가 다 질 때까지 누가 여기 일곱째 자리에서 각도를 붙들어야 해. 나는 위로 못 가. 해가 저녁 하나를 받듯 천천히 지면 걸어 내려갈 수 있어. 한꺼번에 지면 무게를 쥔 채 끝나고. [b]꼭대기에서 당신이 정해.[/b][/stern]」 |
| 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) | — | 「[smile]이번엔 아니야. [slow]…틀렸으면 고쳐 줘.[/slow][/smile]」 |
| 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) | 꺼짐(`isern_memory_restored`) | 「[stern]해가 다 질 때까지 누가 여기서 각도를 붙들어야 해요. 저는 위로 못 가요. 해가 천천히 지면 걸어 내려갈 수 있고, 한꺼번에 지면 무게를 쥔 채 끝나요. [b]꼭대기에서 당신이 정해 줘요.[/b][/stern]」 |
| 대화 [isern_maren/reversed](../04_Dialogue_Database/isern_maren.md#node-reversed) | 꺼짐(`isern_memory_restored`) | 「[smile]이번엔 아니야. [slow]…틀렸으면 고쳐 줘.[/slow][/smile]」 |
| 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) | — | 「[tired]15년 전에도 이랬지. 나는 늘 계산이 맞는 쪽에 섰어.[/tired]」 |
| 대화 [isern_maren/heir](../04_Dialogue_Database/isern_maren.md#node-heir) | 꺼짐(`isern_memory_restored`) | 「[tired]고치지 못한다면, 맞는 계산 쪽에 서는 수밖에 없겠네요. [slow]…15년 전에도 이랬을까요.[/slow][/tired]」 |
| 대화 [isern_maren/fled](../04_Dialogue_Database/isern_maren.md#node-fled) | — | 「[smile]가자. 남쪽 바다로. 별이 잘 보인대.[/smile]」 |
| 대화 [isern_maren/fled](../04_Dialogue_Database/isern_maren.md#node-fled) | — | 「미안해. [fade]또 도망이야.[/fade]」 |
| 대화 [night_anchor/isern](../04_Dialogue_Database/night_anchor.md#node-isern) | — | 「계산대로라면 그림자는 두 치를 움직여야 했어요. 실제로는 한 치 반이에요. 누군가 [slow]아직 붙들고 있다[/slow]는 뜻이에요.」 |
| 대화 [night_anchor/isern](../04_Dialogue_Database/night_anchor.md#node-isern) | 꺼짐([favor: isern_0]) | 「결과는 맞았어요. 과정은… 나중에 따로 이야기하지요.」 |
| 대화 [night_border/isern](../04_Dialogue_Database/night_border.md#node-isern) | — | 「한 시간 동안 머리카락 한 올만큼도 움직이지 않았어요. 아름다울 정도로 정확해요. [sad]누가 계산했는지, 솜씨가 좋네요.[/sad]」 |
| 대화 [night_border/isern](../04_Dialogue_Database/night_border.md#node-isern) | [love: isern] | 「움직이지 않으니까, 여기는 계속 겹쳐 있을 거예요. [whisper]멈춘 해에도 쓸 데가 있네요.[/whisper]」 |
| 대화 [night_border/isern](../04_Dialogue_Database/night_border.md#node-isern) | 꺼짐([favor: isern_0]) | 「거기 서 있으면 제 막대에 당신 그림자가 닿아요.」 |
| 대화 [night_tithe/isern](../04_Dialogue_Database/night_tithe.md#node-isern) | — | 「줄에 선 사람이 몇이었는지 세었어요. 세지 말 걸 그랬어요. 숫자가 되니까 견딜 만해졌거든요. [sad]견딜 만하면 안 되는데.[/sad]」 |
| 대화 [night_tithe/isern](../04_Dialogue_Database/night_tithe.md#node-isern) | [love: isern] | 「[whisper]십 분만요.[/whisper]」 |
| 대화 [night_tithe/isern](../04_Dialogue_Database/night_tithe.md#node-isern) | 꺼짐([favor: isern_0]) | 「기록은 정확히 해 두겠어요. 누가 무슨 말을 했고, 누가 하지 않았는지.」 |
| 대화 [osrel/yield](../04_Dialogue_Database/osrel.md#node-yield) | — | 「오스렐. 네 셈은 맞았어. [slow]틀린 건 그걸 자랑스러워한 나야.[/slow]」 |
| 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) | — | 「[proud]일곱째 점은 내가 계산한 자리야. 그러니 거기 설 사람을 고르라면, 정확히는, 나 말고 답이 없지.[/proud]」 |
| 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) | — | 「계산은 맞아. 이번에도. [drop]가.[/drop]」 |
| 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) | 꺼짐(`isern_memory_restored`) | 「일곱째 점은, 벽의 글씨가 맞다면, 제가 계산한 자리예요. 그러니 거기 설 사람을 고르라면 정확히는 저 말고 답이 없는 셈이죠.」 |
| 대화 [spare_anchor/isern](../04_Dialogue_Database/spare_anchor.md#node-isern) | 꺼짐(`isern_memory_restored`) | 「계산은 맞아요. 기억은 안 나지만요. [drop]가요.[/drop]」 |
| 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) | — | 「일곱. 정확히는, [slow]아직 일곱.[/slow]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [calledan_arrival](../04_Dialogue_Database/calledan_arrival.md) | 조건 없음(항상) | 저 그림자 각도는 내가 계산한 거야. 한 눈금도 안 틀렸네. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `knows_vesperon_goal` 그리고 꺼짐(`isern_memory_restored`) | 그의 논리에는 오차가 없어요. 그게 문제예요. 전제가 틀렸는데 계산이 정확하면, 틀린 답이 아주 정확하게 나오거든요. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `knows_vesperon_goal` 그리고 `isern_memory_restored` | 그 사람 논리에는 오차가 없어. 옛날의 내 논리가 그랬지. 전제가 틀리면 계산은 정확할수록 나빠. |
| [gw_mother](../04_Dialogue_Database/gw_mother.md) | `gw_mother_spared` | 방금 무엇을 내주었는지 기억나요? …그렇군요. 잃기 전에 목록을 만들어 두었어야 했는데, 잃고 나면 무엇을 적어야 하는지부터 모르게 되니까요. |
| [lg_taul](../04_Dialogue_Database/lg_taul.md) | 조건 없음(항상) | 몸에 밴 명령이라는 말을 핑계라고 부르기는 쉽지만, 저도 그 문장 하나로 밤을 새운 적이 있어서 그렇게는 못 하겠네요. |
| [nh_yuni](../04_Dialogue_Database/nh_yuni.md) | `nh_brand_truth` | 빛이 표식에서 멈출 이유가 없어요. 정확히는, 표식이 살에 박힌 것이 아니라 사람에게 박힌 것이라서, 빛으로서는 어디까지가 표식인지 알 방법이 없는 거예요. |
| [sw_captain](../04_Dialogue_Database/sw_captain.md) | `sw_aboard` | 자기 계산이 틀리는 순간을 한 시간마다 다시 보는 셈이네요. 횟수로 따지면 십칠만 번이 넘는데, 저라면… 저라면 두 번째도 못 견뎠을 거예요. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_i_knew` | `isern_memory_restored` | 레오닉 바르탄: 몰랐다면 죄가 아닌가요?<br>이세른 몰라스: 나는 알았어요. 그러니 당신은 나보다 나아요.<br>레오닉 바르탄: …위로입니까, 계산입니까.<br>이세른 몰라스: 둘을 나누는 법을 아직 몰라요. |
| `banter_same_illness` | (`tis_mother_tricked` 또는 `tis_mother_let_go` 또는 `tis_mother_exposed`) | 이세른 몰라스: 부치지 못한 편지와 흉내 낸 목소리는 같은 병이에요. 없는 사람한테 말 거는 병.<br>티스 마르로우: 치료법은요?<br>이세른 몰라스: 몰라요. 알면 내가 먼저 먹었죠. |
| `banter_clipped_sum` | `act2_started` | 이세른 몰라스: 낙인자를 쏘는 손에 낙인이라. 계산이 안 맞아요.<br>사이라 벨: 그러니까 장갑을 끼지. |
| `banter_no_proof` | 꺼짐(`isern_memory_restored`) | 이세른 몰라스: 신은 증명이 안 돼요.<br>브루나 오스케: 당신 기억도 증명이 안 되잖아요.<br>이세른 몰라스: …그건 무슨 뜻이죠.<br>브루나 오스케: 몰라요. 그냥 해 본 소리예요. |
| `banter_law_of_dusk` | 항상 | 토르방 하르크: 법칙이면 뭐가 달라지나.<br>이세른 몰라스: 이름을 붙일 수 있어요. 이름을 붙이면 덜 무섭죠.<br>토르방 하르크: 그럼 저건 뭐라고 부르지.<br>이세른 몰라스: …아직이요. |
| `banter_snoring` | 항상 | 이세른 몰라스: 어젯밤에 백열두 번 골았어요.<br>토르방 하르크: 안 골았다.<br>이세른 몰라스: 백십삼 번째는 화를 내면서 골더군요. |
| `banter_letters` | 항상 | 레오닉 바르탄: 편지를 매일 쓰시더군요. 답장은 옵니까?<br>이세른 몰라스: 부치질 않으니까요.<br>레오닉 바르탄: 저도 아버지께 그런 편지가 있습니다. 예의상 부치지 않은. |
| `banter_lie_count` | 항상 | 티스 마르로우: 오늘 거짓말 세 번 했어요.<br>이세른 몰라스: 네 번이에요.<br>티스 마르로우: …이거까지 세면요?<br>이세른 몰라스: 네. |
| `banter_wheat` | `act2_started` · 맵 호박 평원, 일곱째 관문, 호박 정원 | 브루나 오스케: 15년째 같은 밀밭이에요. 질리지도 않나.<br>이세른 몰라스: 밀은 질리지 않아요.<br>브루나 오스케: 그건 증명했어요?<br>이세른 몰라스: …아니요. 가설이에요. |
| `banter_calledan_shadow` | `act3_started` · 맵 왕도 칼레단, 해시계탑 | 이세른 몰라스: 15년 전에 이 성문의 그림자를 쟀어요.<br>토르방 하르크: 몇이었나.<br>이세른 몰라스: 지금하고 같아요. 그게 문제죠. |
| `banter_your_illness` | 항상 | 이세른 몰라스: 당신 병은 멈춘 게 아니라 늘어난 거예요.<br>이렌 콜: 알아요.<br>이세른 몰라스: …아는 사람한테 말한 건 처음이네요.<br>이렌 콜: 말해 주는 사람도 처음이에요. |
| `banter_flat_string` | 항상 | 이세른 몰라스: 셋째 줄이 반음 낮아요.<br>오르소 케인: 알아.<br>이세른 몰라스: 고쳐 줄까요?<br>오르소 케인: 누가 고치면 도망갈 거야. 진짜로. |
| `banter_orel_ash` | `orel_sent_away` | 브루나 오스케: 그 여관, 문지방에 발자국 아직 있을까요?<br>이세른 몰라스: 재 위의 발자국은 바람 한 번이면 없어집니다.<br>브루나 오스케: 안에서 문을 닫아 뒀잖아요, 우리가. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| 마지막 전투의 약속 발동(상대 vesperon) | 깨운다고 했죠. 계산에 넣어 뒀어요. | `data/content/vows.json:33` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `isern_walked` | 깃발 `isern_walked_out` | 이세른은 수첩을 두고 떠났습니다. 어느 마을 학교의 칠판에 매일 아침 같은 문장이 적힌다고 합니다. [slow]'틀린 데가 있으면 고쳐 주세요.'[/slow] |
| `isern_1` | (깃발 `isern_made_anchor` 그리고 깃발 `world_sun_set`) | 해가 지는 순간, 이세른이 붙들고 있던 빛줄기가 풀렸습니다. 이세른은 [fade]별을 보지 못하고[/fade] 끝났습니다. 마렌은 일곱째 자리에 류트를 내려놓고 탑을 내려왔습니다. |
| `isern_2` | 깃발 `isern_made_anchor` | 해는 지지 않고, 이세른은 지금도 일곱째 자리에 서서 그곳을 지킵니다. 마렌은 매일 류트를 들고 그 탑을 오릅니다. |
| `isern_3` | (깃발 `isern_holds_angle` 그리고 깃발 `act3_rite_rewritten`) | 해는 다정하게 졌습니다. 저녁 하나를 받은 이세른은 계산의 방에서 걸어 내려와 마렌에게 편지 상자를 건넸습니다. 그중 마지막 편지만 받는 사람이 '이세른에게'였습니다. 이제는 쓰지 않아도 되는 편지입니다. |
| `isern_4` | (깃발 `isern_holds_angle` 그리고 깃발 `world_sun_set`) | 해는 한꺼번에 떨어졌습니다. 이세른은 그 무게를 붙든 채 계산의 방에서 끝났습니다. 편지 상자는 마렌이 받았습니다. 그중 마지막 편지만 받는 사람이 '이세른에게'였습니다. |
| `isern_5` | (깃발 `isern_holds_angle` 그리고 깃발 `world_endless`) | 해는 지지 않았습니다. 이세른은 지금도 계산의 방에서 아무도 쓰지 않을 각도를 붙들고 있습니다. 그 곁에서 마렌이 류트를 탑니다. |
| `isern_6` | (깃발 `isern_took_heir` 그리고 깃발 `world_endless`) | 이세른은 새 질서의 대마법사가 되었습니다. 편지는 더 쓰지 않습니다. 그 곁에서 마렌은 [fade]류트를 놓았습니다.[/fade] |
| `isern_7` | 깃발 `isern_took_heir` | 왕의 학생은 왕을 잃었습니다. 이세른은 몰락의 기록을 쓰지 않았습니다. 그 뒤로 [fade]아무것도 쓰지 않았습니다.[/fade] |
| `isern_8` | 깃발 `isern_fled_with_maren` | 두 사람은 별이 잘 보인다는 남쪽 바다로 갔습니다. 해가 졌는지 안 졌는지, 이세른은 [slow]끝내 확인하지 않았습니다.[/slow] |
| `isern_9` | 항상(앞의 것이 모두 안 맞을 때) | 이세른은 살아남아 몰락의 기록을 썼습니다. 그 책의 첫 장에는 이세른 자신의 죄가 적혀 있습니다. |
| `love_isern_sun` | 깃발 `world_sun_set` | 이세른은 매일 편지를 부칩니다. 받는 사람은 같은 집에 삽니다. 우체부가 까닭을 묻자 이세른은 배달 시간을 재는 중이라고 했습니다. [smile]편지는 늘 당신의 이름으로 시작합니다.[/smile] |
| `love_isern_endless` | 깃발 `world_endless` | 해가 움직이지 않으니 두 사람의 그림자도 움직이지 않습니다. 이세른은 겹치는 자리에 돌을 하나 놓아두었습니다. [slow]돌은 아직 거기 있습니다.[/slow] |
