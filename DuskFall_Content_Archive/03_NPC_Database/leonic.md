# 레오닉 바르탄 (leonic)

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 레오닉 바르탄 |
| 영어 이름 | Leonic Vartan |
| 상태 | **부분 구현** |
| 한 사람으로 묶은 근거 | 동료 이름 |
| 소속(세력) | — |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md), [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |
| 처음 태도 | 파티 합류 가능 |
| 전투 능력 | 동료 클래스 워락, 배경·종족 {"background": "noble"} |
| 대화 | 가능 |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | [등불 값](../05_Quest_Database/cq_leonic.md)(퀘스트 단계 dark, 퀘스트 단계 doubts, 퀘스트 단계 pact, 퀘스트 단계 shadow, 퀘스트 시작); [점 찍힌 이름](../05_Quest_Database/leonic_roll.md)(퀘스트 단계 joined (완료), 퀘스트 단계 ledger, 퀘스트 단계 secret, 퀘스트 시작) |
| 실행 확인 | 줄거리 시뮬레이션 alt, black, dead, fight, king, leave, min, min_fight, seat, side, side_fight, solo, talk, x_erase, x_rite, x_walk |
| 좋아하고 싫어하는 것 | 질서 +1, 정직 +1, 희생 +1, 욕심 -1, 기만 -1 (`data/rules/regard.json`) |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 한 줄:** 아버지에게 인정받고 싶어 그림자와 계약한 영주의 둘째 딸 — 아버지가 땅을 지킨 방법이 사람을 바치는 것이었다는 걸 몰랐다. `docs/story/companions.md:376`
- 원하는 것:** 아버지의 인정, 가문의 자리. **필요한 것:** 아버지 없이도 자기가 누구인지 정하기. `docs/story/companions.md:377`
- 버릇:** "예의상"을 입에 달고 산다(긴장할수록 더). 실내에서도 모자를 안 벗는다. 칭찬을 받으면 어쩔 줄 모른다. 그림자가 반 박자 늦다(어두워지면 — 그녀의 마음이 아버지 쪽으로 기울면 — 그림자가 늦지 않게 된다: `leonic_dark`). `docs/story/companions.md:378`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 71,92 | `leonic` | 동료 | 꺼짐(`leonic_recruited`) | [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) | `data/maps/vartan_march.json:590` |

겉모습: 몬스터·클래스 기본 인형

**관계·상태 변화**

| 일어나는 곳 | 변화 |
|---|---|
| [recruit_leonic/kept](../04_Dialogue_Database/recruit_leonic.md#node-kept) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_leonic/ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) | 동료 관계(본 일의 표식): 정직(`honesty`) |
| [recruit_leonic/join](../04_Dialogue_Database/recruit_leonic.md#node-join) | 동료 영입: 레오닉 바르탄 |
| [recruit_leonic/join_ask](../04_Dialogue_Database/recruit_leonic.md#node-join_ask) | 동료 영입: 레오닉 바르탄 |
| [recruit_leonic/join_after](../04_Dialogue_Database/recruit_leonic.md#node-join_after) | 동료 영입: 레오닉 바르탄 |
| [recruit_leonic/join_cold](../04_Dialogue_Database/recruit_leonic.md#node-join_cold) | 동료 영입: 레오닉 바르탄 |
| [clash_leonic_isern/goes](../04_Dialogue_Database/clash_leonic_isern.md#node-goes) | 파티 이탈: 레오닉 바르탄 |

## 상황별 대사 전문

### 대화 recruit_leonic

전체 분기: [recruit_leonic](../04_Dialogue_Database/recruit_leonic.md) · 기획 메모: [1-15] 바르탄 피난민 캠프의 레오닉. 낙인 공유로 먼저 다가오지만 같이 가자는 말은 사양한다(leonic_asked — 아버지를 의심하지 못한다). 여는 길: 비밀(leonic_secret_kept) + 피난민 명단(camp_roll_seen) / 장부(tithe_ledger_found) / 헌납의 밤 뒤(맞섬·남음·비밀을 말함 leonic_secret_told·호송). 마음이 상했으면 cold. 그림자 떡밥(점등인 계약).

- 언제: 바르탄 영지의 레오닉 바르탄에게 말 걸기(칸 71,92) — 꺼짐(`leonic_recruited`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `leonic_defied_father`이면 → `after_defied`
- 말머리: `leonic_stood_by_father`이면 → `after_stood`
- 말머리: `act1_refugees_given`이면 → `after_given`
- 말머리: (`act1_refugees_saved` 또는 `act1_odric_blackmailed`)이면 → `after_saved`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/recruit_leonic.md#node-greet) | `mark` 1번; `shadow` 2번; `kept` 1번; `camp` 1번; `ask` 2번; `rumor` 2번 | 한 아가씨가 당신의 손등을 보고 다가옵니다. 모자를 들어 인사하려다가, 뿔이 보일까 봐 얼른 도로 눌러씁니다. 「같은 걸 지니셨군요. 레오닉 바르탄이라고 합니다. 이 영지를 맡고 계신 분의… [whisper]둘째 딸이고요.[/whisper] 예의상 먼저 말씀드리자면, 후계자는 아닙니다.」<br>— `leonic_asked`일 때: 레오닉이 모자챙을 잡고 고개를 숙입니다. 「다시 뵙는군요. 캠프의 잠자리는 세 번 살폈습니다. 불편하신 분이 안 계시다고들 하시는데, [whisper]다들 저를 보시면 그렇게 대답하십니다.[/whisper]」<br>— 자동 판정 `leonic_shadow_lag`: 레오닉이 고개를 숙일 때 당신은 이상한 것을 봅니다. 발밑의 그림자가 반 박자 늦게 고개를 숙입니다. | `ask`, `camp`, `leave`, `ledger`, `mark`, `roll`, `shadow` |
| [mark](../04_Dialogue_Database/recruit_leonic.md#node-mark) | `greet` 1번 | 레오닉이 장갑을 벗자 손등에 [gold]반원[/gold]이 드러납니다. 「어젯밤에 생겼습니다. 아버지께는 아직 말씀드리지 못했습니다. 말씀드리면 아마 걱정하실 테고, 걱정하시면 또 여러 가지를 살피셔야 할 테니까요. [whisper]…예. 걱정하시겠지요.[/whisper]」 | `greet` |
| [shadow](../04_Dialogue_Database/recruit_leonic.md#node-shadow) | `greet` 2번 | 레오닉의 웃음이 그대로 굳습니다. 「[wary]빛 때문입니다. 이 지방의 빛은 어디서나 조금씩 이상하니까요.[/wary]」 모자를 고쳐 쓰는데, 시간을 벌려는 듯 손이 느립니다. 「[sad][tremble]…그렇다고 해 주시겠습니까.[/tremble] 부탁드립니다.[/sad]」 | `greet`, `kept` |
| [kept](../04_Dialogue_Database/recruit_leonic.md#node-kept) | `shadow` 1번 | 레오닉은 대답하지 않고 모자를 벗어 들었다가, 뿔이 드러난 것을 뒤늦게 알고 도로 씁니다. 「…감사합니다. 저를 보신 분들은 대개 모자부터 말씀하십니다. 그림자를 먼저 보신 분은 처음입니다. [whisper]그리고 말씀하지 않겠다고 하신 분도요.[/whisper]」 | `greet` |
| [camp](../04_Dialogue_Database/recruit_leonic.md#node-camp) | `greet` 3번 | 「[sad]잿개울 쪽에서 오신 분들입니다. 아버지께서 먹을 것과 잠자리를 내주고 계시지요. 엄격하다는 말씀은 많이 듣는 분입니다만, 그래도 이 영지를 지켜 내신 분입니다. 그건… 사실입니다.[/sad]」 | `greet` |
| [ask](../04_Dialogue_Database/recruit_leonic.md#node-ask) | `greet` 4번 | 레오닉이 자기 말고 누가 또 있나 싶었는지 뒤를 돌아봅니다. 뒤에는 다른 사람이 없습니다. 「[surprise]저와 말씀입니까?[/surprise] …과분한 말씀입니다만, 사양하겠습니다. 캠프를 맡은 몸이고, 아버지께 여쭙지 않고 영지를 나선 적이 없습니다. 이 명단에 계신 분들이 모두 편히 쉬시는 것을 볼 때까지는요.」 그러면서 옆 탁자의 [b]명단[/b]을 반듯하게 맞춰 놓습니다. | `greet`, `rumor` |
| [rumor](../04_Dialogue_Database/recruit_leonic.md#node-rumor) | `ask` 1번 | 「들었습니다. 듣지 않기로 하였고요.」 레오닉의 목소리는 여전히 공손한데, 장갑 낀 손이 탁자 모서리를 꽉 쥐고 있습니다. 「아버지는 엄격하신 분입니다. 엄격한 분에게는 그런 말이 붙기 마련이지요. 근거를 보기 전에는 믿지 않는 것이 자식의 도리입니다.」 | `greet`, `leave` |
| [roll](../04_Dialogue_Database/recruit_leonic.md#node-roll) | `greet` 5번 | 레오닉이 명단을 들고 점을 하나씩 짚어 갑니다. 스물쯤에서 손가락이 느려집니다. 「[wary]…의원이 다녀가며 표시한 것이라고 서기가 그랬습니다. 편찮으신 분들일 겁니다. 그런데 이분은 어제 저와 장작을 패셨는데요.[/wary]」 | `greet`, `join`, `not_yet` |
| [not_yet](../04_Dialogue_Database/recruit_leonic.md#node-not_yet) | `roll` 2번 실패; `roll` 3번 | 「아버지께요.」 레오닉이 명단을 도로 내려놓습니다. 모서리가 탁자와 나란해질 때까지 두 번 고쳐 놓습니다. 「…여쭙겠습니다. 오늘은 바쁘시고, 내일은 더 바쁘시겠지만요. [sad]무엇이라고 적힌 것이라도 있다면, 제가 여쭙기가 조금은 쉽겠습니다.[/sad]」 | `greet` |
| [ledger](../04_Dialogue_Database/recruit_leonic.md#node-ledger) | `greet` 6번; `after_saved` 2번; `after_given` 1번 | 레오닉은 선 채로 장부를 읽습니다. 넷째 해, 다섯째 해, 한 장씩 넘기다가 마지막 줄에서 멈춥니다. 「[tremble]…‘레오닉에게는 말하지 말 것.’[/tremble]」 장부를 덮고, 모자를 바로 쓰고, 다시 폅니다. 줄은 그대로 있습니다. 「[sad]잠자리를 세 번 살폈습니다. 한 분도 불편하시지 않게. [slow]…보내실 분들이라서, 깨끗한 데서 재우신 거군요.[/slow][/sad]」 | `cold`, `join_after`, `join_ask`, `leave` |
| [join](../04_Dialogue_Database/recruit_leonic.md#node-join) | `roll` 1번; `roll` 2번 성공 | 레오닉이 명단을 접어 품에 넣습니다. 「…아버지의 서재에 장부가 있습니다. 중요한 것은 늘 거기 두십니다. 제가 함께 가면 경비도 막지 않을 겁니다. [slow]영지 안에서만입니다.[/slow] 아무것도 없으면, 그때는 여러분께서 제 아버지께 사과해 주셔야 합니다.」 | 끝 |
| [join_ask](../04_Dialogue_Database/recruit_leonic.md#node-join_ask) | `ledger` 1번 | 「[stern]예. 여쭙겠습니다.[/stern]」 레오닉이 장부를 두 손으로 돌려줍니다. 「이것은 여러분이 갖고 계십시오. 제가 들고 있으면, 여쭙기 전에 태울지도 모르겠습니다. [whisper]저는 그런 자식이었습니다. 지금까지는요.[/whisper]」 | 끝 |
| [join_after](../04_Dialogue_Database/recruit_leonic.md#node-join_after) | `ledger` 2번; `after_defied` 1번; `after_stood` 1번; `after_saved` 3번 | 「이 집에서 제가 아는 일은, 제가 알아도 되는 일뿐이었군요.」 레오닉은 캠프를 한 번 둘러보고 장갑을 고쳐 낍니다. 「경계 안에는 다른 답이 있을지도 모르겠습니다. 따라가겠습니다. 이번에는 아무께도 여쭙지 않고요. …[whisper]죄송합니다, 방금 여러분께 여쭌 것이 되었습니다.[/whisper]」 | 끝 |
| [cold](../04_Dialogue_Database/recruit_leonic.md#node-cold) | `ledger` 3번; `after_stood` 2번; `after_saved` 4번; `after_given` 2번 | 레오닉이 당신을 똑바로 봅니다. 예의 바른 얼굴인데 웃음은 없습니다. 「여러분이 하신 일은 들었습니다. 저는 지금 사람을 잘못 보는 데 자신이 있는 처지라, 두 번 여쭙겠습니다. [stern]왜 저를 데려가려 하십니까.[/stern]」 | `join_cold`, `leave`, `turned` |
| [join_cold](../04_Dialogue_Database/recruit_leonic.md#node-join_cold) | `cold` 1번; `told` 1번 | 「…그 일이라면, 해 본 적은 없지만 배우겠습니다.」 레오닉이 따라나섭니다. 나란히 걷지는 않습니다. 그림자도 한 걸음 떨어져서 따라옵니다. | 끝 |
| [turned](../04_Dialogue_Database/recruit_leonic.md#node-turned) | `cold` 2번 | 「솔직하게 말씀해 주셔서 감사합니다. 아버지께서도 저를 그렇게 보셨을 것 같군요.」 레오닉은 모자를 들어 인사하고 돌아섭니다. 뿔이 보이는데도 신경 쓰지 않습니다. | 끝 |
| [after_defied](../04_Dialogue_Database/recruit_leonic.md#node-after_defied) | 시작 | 레오닉이 캠프 한가운데 모자를 들고 서 있습니다. 지나가는 사람들이 그 뿔을 보고, 고개를 숙이고, 그냥 지나갑니다. 「[surprise]…아무도 웃지 않으시네요.[/surprise] 집에는 못 돌아가겠습니다. 돌아가도, 제가 앉던 자리가 어디인지 모르겠고요.」 | `join_after`, `leave` |
| [after_stood](../04_Dialogue_Database/recruit_leonic.md#node-after_stood) | 시작 | 레오닉이 명단에서 점 찍힌 이름을 하나씩 소리 내지 않고 읽고 있습니다. 당신을 보고도 끝까지 읽습니다. 「[sad]…아버지 편에 섰습니다. 말씀대로 들어가 있었고요. 그런데 잠이 오지 않습니다. 예순아홉째 이름을 자꾸 잊어버립니다.[/sad]」 | `cold`, `join_after`, `leave` |
| [after_saved](../04_Dialogue_Database/recruit_leonic.md#node-after_saved) | 시작 | 레오닉이 피난민들 사이에 서 있습니다. 누가 밤새 있었던 일을 이야기해 주었습니다. 그런데 아무도 그 앞에서는 영주의 이름을 말하지 않습니다. 「[sad]다들 저를 보시면 말씀을 멈추십니다. 그러니 여러분께 여쭙겠습니다. [tremble]아버지께서, 보내신 것이었습니까. 해마다.[/tremble][/sad]」<br>— 꺼짐(`leonic_met`)일 때: 큰 모자를 눌러쓴 젊은 귀족이 다가옵니다. 손등에 당신과 같은 반원이 있습니다. 「레오닉 바르탄입니다. 이 영지를 맡고 계신 분의 둘째 딸이고요. 처음 뵙는 분께 여쭐 일은 아닙니다만, 다른 분들은 저를 보면 말씀을 멈추십니다. [tremble]아버지께서, 보내신 것이었습니까. 해마다.[/tremble]」 | `cold`, `join_after`, `leave`, `ledger`, `told` |
| [told](../04_Dialogue_Database/recruit_leonic.md#node-told) | `after_saved` 1번 | 「…아버지께서 그렇게 놀라신 것은 처음 보았다고, 경비병이 전해 주었습니다.」 레오닉이 모자챙을 만지다가 손을 내립니다. 「[sad]일흔 분이 무사하십니다. 그러니 원망하는 것은 옳지 않겠지요. 그래도 여러분은 제게 여쭙지 않으셨습니다. [slow]제 것이었는데요.[/slow][/sad]」 | `join_cold`, `leave` |
| [after_given](../04_Dialogue_Database/recruit_leonic.md#node-after_given) | 시작 | 레오닉은 빈 천막들 앞에 서 있습니다. 이불이 하나같이 반듯하게 개켜져 있습니다. 「[sad]호송대 앞에 계신 것을 보았습니다. 다들 편히 쉬러 가신다고 들었습니다만… 아무도 이불을 가져가지 않으셨더군요.[/sad]」 | `blame`, `cold`, `ledger` |
| [blame](../04_Dialogue_Database/recruit_leonic.md#node-blame) | `after_given` 3번 | 「예. 그러니 그것은 아버지께 여쭙겠습니다.」 레오닉이 이불 한 장을 들어 다시 갭니다. 이미 반듯한 이불입니다. 「여러분께는 여러분이 하신 일을 여쭈었습니다.」 | 끝 |
| [leave](../04_Dialogue_Database/recruit_leonic.md#node-leave) | `greet` 7번; `rumor` 1번; `ledger` 4번; `cold` 3번; `after_defied` 2번; `after_stood` 3번 | 「살펴 가십시오. 밤길이 어두울 테니… 아, 밤이 없지요. 그래도 살펴 가십시오.」 | 끝 |

### 대화 bond_leonic_1

전체 분기: [bond_leonic_1](../04_Dialogue_Database/bond_leonic_1.md) · 기획 메모: 동료와의 밤 1 — 눈치채기. 마음을 비치면 spark_. tools 없이 data에서 고친다.

- 언제: 긴 휴식 · 필요한 인물 `leonic` · 우선순위 8 — [favor: leonic_10] 그리고 꺼짐(`bond_leonic_1`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 60 — [favor: leonic_10] 그리고 꺼짐(`bond_leonic_1`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_leonic_1.md#node-greet) | 시작 | 레오닉이 통나무에 손수건을 깔아 놓고 서 있습니다. 앉지는 않습니다. 「예의상 말씀드리자면, 이 자리는 비어 있습니다. [whisper]아까부터 비워 두었습니다.[/whisper]」 | `ask`, `off`, `pal`, `spark` |
| [ask](../04_Dialogue_Database/bond_leonic_1.md#node-ask) | `greet` 1번 | 「그, 특정한 분을 염두에 둔 것은 아닙니다.」 모자챙이 점점 내려옵니다. 「늦게 주무시고, 남의 짐을 먼저 들어 주시고, 왼쪽 신발 끈이 자주 풀리시는… [whisper]일반적인 분입니다.[/whisper]」 | `off`, `pal`, `spark` |
| [spark](../04_Dialogue_Database/bond_leonic_1.md#node-spark) | `greet` 2번; `ask` 1번 | 레오닉이 숨을 멈춥니다. 그러고는 귀족이 해서는 안 되는 일을 합니다. 무릎을 꿇고 끈을 묶습니다. 매듭이 지나치게 예쁩니다. 「[surprise]풀리지 않게 묶었습니다. 풀리시면… 다시 오십시오.[/surprise]」 반 박자 늦은 그림자가 그보다 먼저 고개를 끄덕입니다. | 끝 |
| [pal](../04_Dialogue_Database/bond_leonic_1.md#node-pal) | `greet` 3번; `ask` 2번 | 레오닉이 맨 통나무에 앉습니다. 평생 처음인 것 같은 자세입니다. 「…딱딱하군요.」 잠깐 뒤에 그가 다시 말합니다. 「[smile]좋습니다. 딱딱해서요.[/smile]」 | 끝 |
| [off](../04_Dialogue_Database/bond_leonic_1.md#node-off) | `greet` 4번; `ask` 3번 | 「물론입니다. 서 계시는 것도 훌륭합니다.」 레오닉이 손수건을 네 번 접어 넣습니다. 그리고 옆에 같이 섭니다. | 끝 |

### 대화 bond_leonic_2

전체 분기: [bond_leonic_2](../04_Dialogue_Database/bond_leonic_2.md) · 기획 메모: 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다.

- 언제: 긴 휴식 · 필요한 인물 `leonic` · 우선순위 8 — [favor: leonic_20] 그리고 `bond_leonic_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_leonic_2`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 60 — [favor: leonic_20] 그리고 `bond_leonic_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_leonic_2`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `spark_leonic`이면 → `heart`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_leonic_2.md#node-greet) | 시작 | 레오닉이 모자를 벗어 무릎에 놓고 있습니다. 뿔 하나가 다른 쪽보다 조금 짧습니다. 「어릴 때 난간에서 떨어졌습니다. 아버지께서 보기 흉하다 하셔서 그 뒤로 모자를 썼지요. …당신께는 보여 드려도 될 것 같았습니다.」 | `heart`, `pal` |
| [heart](../04_Dialogue_Database/bond_leonic_2.md#node-heart) | `greet` 1번 | 레오닉이 자리에서 벌떡 일어났다가 갈 곳이 없어 도로 앉습니다. 「저는 칭찬을 받으면 값을 치르는 집에서 자랐습니다. 그러니 이것은 빚을 갚으려는 말이 아니라… 예의상도 아니고… [shout]빌어먹을.[/shout]」 그가 숨을 들이쉽니다. 「[tremble]사모합니다. 오래되었습니다.[/tremble]」 | `no`, `taken`, `yes` |
| [yes](../04_Dialogue_Database/bond_leonic_2.md#node-yes) | `heart` 1번 | 레오닉이 모자를 찾아 더듬다가, 손에 잡힌 모자를 멀리 던져 버립니다. 「[surprise]…던졌습니다.[/surprise]」 스스로도 놀란 얼굴입니다. 「[smile]주우러 가지 않아도 됩니까?[/smile]」 | `dark`, `held` |
| [dark](../04_Dialogue_Database/bond_leonic_2.md#node-dark) | `yes` 1번 | 「[whisper]예의상…[/whisper]」 레오닉이 습관처럼 입을 열었다가 웃어 버립니다. 「[whisper]아니군요. 전혀요.[/whisper]」 [fade]모자는 아침까지 풀밭에 있었습니다.[/fade] 이슬에 젖어서 며칠은 쓰지 못합니다. | 끝 |
| [held](../04_Dialogue_Database/bond_leonic_2.md#node-held) | `yes` 2번 | 레오닉은 처음에 뿔이 닿을까 봐 목에 힘을 주고 있습니다. 한참 뒤에야 무게가 내려옵니다. 생각보다 가볍고, 따뜻합니다. | 끝 |
| [no](../04_Dialogue_Database/bond_leonic_2.md#node-no) | `heart` 3번 | 「예. 분명한 답을 주셔서 감사합니다. 저희 집에서는 아무도 그래 주지 않았습니다.」 그가 허리를 굽혀 인사합니다. 모자는 쓰지 않습니다. 「[sad]벗 앞에서는, 벗고 있어도 되겠지요.[/sad]」 | 끝 |
| [taken](../04_Dialogue_Database/bond_leonic_2.md#node-taken) | `heart` 2번 | 「알고 있습니다. 약속을 지키는 분이라서 사모했으니, 지키셔야 맞습니다.」 레오닉이 모자를 무릎 위에서 한 바퀴 돌립니다. 「[smile]다만 뿔은, 보여 드리길 잘했습니다.[/smile]」 | 끝 |
| [pal](../04_Dialogue_Database/bond_leonic_2.md#node-pal) | `greet` 2번 | 「저 같다…」 레오닉이 그 말을 조심스럽게 되풀이합니다. 「[smile]칭찬으로 들어도 됩니까? 들었습니다. 이미.[/smile]」 | 끝 |

### 대화 bond_leonic_3

전체 분기: [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) · 기획 메모: 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로.

- 언제: 긴 휴식 · 필요한 인물 `leonic` · 우선순위 8 — `bond_leonic_2` 그리고 (`leonic_pact_broken` 또는 `leonic_pact_renegotiated` 또는 `leonic_paid_with_ally`) 그리고 꺼짐(`bond_leonic_3`)
- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 60 — `bond_leonic_2` 그리고 (`leonic_pact_broken` 또는 `leonic_pact_renegotiated` 또는 `leonic_paid_with_ally`) 그리고 꺼짐(`bond_leonic_3`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: [love: leonic]이면 → `love`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/bond_leonic_3.md#node-greet) | 시작 | 레오닉이 등불 하나를 켰다 껐다 하고 있습니다. 「계약에 대해 생각하고 있었습니다. 열두 살에 서명했습니다. 읽지도 않고요. [sad]인정해 준다기에.[/sad]」 | `off`, `pal` |
| [pal](../04_Dialogue_Database/bond_leonic_3.md#node-pal) | `greet` 1번 | 등불이 켜진 채로 멈춥니다. 「…조건은 없습니까?」 없다고 하자 레오닉이 한참 등불을 봅니다. 「[smile]그런 계약은 처음 봅니다. 허술하군요. 마음에 듭니다.[/smile]」 | 끝 |
| [off](../04_Dialogue_Database/bond_leonic_3.md#node-off) | `greet` 2번 | 두 개의 등불이 나란히 켜집니다. 레오닉의 그림자가 둘로 갈라졌다가, 가운데에서 다시 만납니다. | 끝 |
| [love](../04_Dialogue_Database/bond_leonic_3.md#node-love) | 시작 | 레오닉이 종이 한 장을 들고 서 있습니다. 손이 떨립니다. 「열두 살 이후로 저는 누구와 무엇을 맺을 때마다 값을 먼저 물었습니다. 당신께도 물어야겠습니다.」 종이는 백지입니다. 「[tremble]저와 함께하시면 잃는 것이 있을 겁니다. 이름이든, 땅이든, 잠이든. 무엇까지 괜찮으십니까?[/tremble]」 | `good`, `over` |
| [good](../04_Dialogue_Database/bond_leonic_3.md#node-good) | `love` 1번 | 레오닉이 종이배를 두 손으로 받습니다. 아주 오래 봅니다. 「[smile]…서명할 자리가 없군요.[/smile]」 그가 배를 모자 속에 넣습니다. 「그럼 매일 여쭙겠습니다. [whisper]오늘도 함께 계시겠습니까, 하고요.[/whisper]」 오늘 대답은 이미 했습니다. | 끝 |
| [over](../04_Dialogue_Database/bond_leonic_3.md#node-over) | `love` 2번 | 「…명쾌하십니다.」 레오닉이 백지를 반듯하게 접습니다. 한 번, 두 번, 더 접을 수 없을 때까지. 「[sad]값은 제가 치르겠습니다. 예의상이 아니라, 제 몫이라서요.[/sad]」 | 끝 |

### 대화 camp_leonic_act1

전체 분기: [camp_leonic_act1](../04_Dialogue_Database/camp_leonic_act1.md) · 기획 메모: [C-레오닉-1] 헌납 뒤 캠프 대화. 아버지에게 맞섰는지·남았는지에 따라. leonic_dark 판정. 계약 첫 고백.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 10 — 꺼짐(`act2_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_leonic_act1.md#node-greet) | `defied` 1번; `doubts` 1번; `hardens` 1번; `dark` 1번; `ledger` 1번; `daily` 1번 | 레오닉이 모자를 무릎에 올려놓고 앉아 있습니다. 모닥불에 뿔 그림자가 길게 늘어졌는데, 가만 보니 그 그림자만 반 박자 늦게 흔들립니다. 「[surprise]아, 예. 마땅한 자리를 권해 드려야 하는데 보시다시피 통나무밖에 없어서… 아니, 그냥 앉으세요.[/surprise]」 | `close`, `daily`, `defied`, `leave`, `ledger`, `stood` |
| [defied](../04_Dialogue_Database/camp_leonic_act1.md#node-defied) | `greet` 2번 | 레오닉은 눈을 내리깔고 모자만 만지작거립니다. 「[sad]괜찮다고 말씀드리는 것이 옳겠지만, 괜찮지 않습니다. 사람들 앞에 모자를 벗고 선 적이 없었습니다. 다들 제 뿔을 봤는데 아무도 웃지 않았어요. …아버지만 저를 보지 않으셨습니다. 줄 선 사람들만 보고 계셨어요. [whisper]끝까지요.[/whisper][/sad]」 | `greet` |
| [stood](../04_Dialogue_Database/camp_leonic_act1.md#node-stood) | `greet` 3번 | 레오닉이 모자를 깊이 눌러써서 이제 눈이 보이지 않습니다. 「예. 아버지께서 영지를 지키신 덕에 제가 지금껏 먹고 입었으니, 그 편에 서는 것이 도리라고 생각했습니다.」 | `dark`, `doubts`, `hardens` |
| [doubts](../04_Dialogue_Database/camp_leonic_act1.md#node-doubts) | `stood` 1번 성공 | 레오닉이 예의에 맞는 대답을 고르는 듯하더니 그만둡니다. 「[sad]…모르겠습니다. 열두 살 때부터 아버지의 땅은 제가 지키는 줄로 알았습니다. 그게 아니라는 것은 오늘 알았습니다만, 아는 것과 아버지께 맞서는 것은 다른 일이더군요.[/sad]」 그러고는 모자를 벗어 듭니다. 「다음에는 벗고 서 보겠습니다. 아마도요.」 | `greet` |
| [hardens](../04_Dialogue_Database/camp_leonic_act1.md#node-hardens) | `stood` 1번 실패 | 「…아버지의 뜻이 곧 제 뜻이었다고, 그렇게 말씀드리겠습니다.」 모자챙이 한 뼘 내려와 레오닉의 얼굴을 가립니다. 그 챙은 그날 밤 내내 다시 올라가지 않습니다. | `greet` |
| [dark](../04_Dialogue_Database/camp_leonic_act1.md#node-dark) | `stood` 2번 | 그 말을 듣자 레오닉의 얼굴에서 불이 꺼지듯 표정이 사라집니다. 「…그렇군요. 일흔과 이천이면, [drop]아버지가 옳으셨습니다.[/drop] 저도 셈을 배워야겠습니다.」 레오닉이 고개를 끄덕이자 그림자도 똑같이 끄덕입니다. 늘 반 박자 늦던 그림자가 이번에는 늦지 않습니다. | `greet` |
| [ledger](../04_Dialogue_Database/camp_leonic_act1.md#node-ledger) | `greet` 4번 | 「[tired]'그 애는 이걸로 경계가 멈춘 줄 안다.' 그렇게 이어지지요. 예, 정말로 그런 줄 알았습니다. 열두 살 때 계약을 했습니다. 그림자하고요.[/tired]」 레오닉은 웃음 비슷한 소리를 내더니, 손을 들어 보이려다 도로 내립니다. 「[sad]그다음은… 죄송합니다. 아직은 말씀드리지 못하겠어요. 정말로요.[/sad]」 | `greet` |
| [daily](../04_Dialogue_Database/camp_leonic_act1.md#node-daily) | `greet` 5번 | 「덥습니다. 예의상, 안 덥다고 하겠습니다.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_leonic_act1.md#node-leave) | `greet` 6번 | 「편히 쉬십시오. 불은 제가 보고 있겠습니다.」 | 끝 |
| [close](../04_Dialogue_Database/camp_leonic_act1.md#node-close) | `greet` 1번 | 레오닉이 모자를 벗어 옆에 놓고 기다립니다. 언제부터인가 그것이 신호가 되었습니다. 「[smile]오늘도 함께 계시겠습니까?[/smile]」 당신은 오늘 몫의 대답을 합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_leonic_act1.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_leonic_act1.md#node-close_end) | `close` 2번 | 레오닉은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_leonic_act2

전체 분기: [camp_leonic_act2](../04_Dialogue_Database/camp_leonic_act2.md) · 기획 메모: 2막 캠프 대화(레오닉). '그 밤' = [C-레오닉-2] 직후.

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 20 — `act2_started` 그리고 꺼짐(`act3_started`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_leonic_act2.md#node-greet) | `broken` 1번; `reneg` 1번; `paid` 1번; `daily` 1번; `eye` 1번 | 레오닉이 모닥불 곁에 앉아 있습니다. 통나무 한쪽 끝이 비어 있습니다. | `broken`, `close`, `daily`, `eye`, `leave`, `paid`, `reneg` |
| [broken](../04_Dialogue_Database/camp_leonic_act2.md#node-broken) | `greet` 2번 | 「그림자가 이제 제때 움직입니다. 열한 해를 늦기만 하던 놈이라 도리어 어색하네요. 아버지의 땅은 이제 경계가 덮칠 거예요. 제가 그렇게 만들었습니다. 미안해야 하는데… [tremble]미안하지가 않아서, 그게 무서워요.[/tremble] 빌어먹을.」 제 입에서 나온 말에 놀랐는지, 레오닉이 얼른 손으로 입을 가립니다. 「[surprise][whisper]…이럴 때 쓰는 말이 맞나요?[/whisper][/surprise]」 | `greet` |
| [reneg](../04_Dialogue_Database/camp_leonic_act2.md#node-reneg) | `greet` 3번 | 레오닉이 발을 한 걸음 옮겨 보입니다. 그림자는 따라오지 않고 땅에 그대로 붙어 있습니다. 「[smile]제 그림자는 이제 움직이지 않습니다. 걸어도 뛰어도 저렇습니다. 열두 살 때부터 한 발 늦게나마 오던 놈이, 이제는 아예 따라오지를 않아요. 거짓말이라는 것을 태어나서 처음 해 봤는데, [tremble]잘했지요?[/tremble][/smile]」 | `greet` |
| [paid](../04_Dialogue_Database/camp_leonic_act2.md#node-paid) | `greet` 4번 | 「하나와 이천을 놓고 셈했습니다. 남는 셈이었습니다.」 말하는 사이에 레오닉의 모자가 점점 더 깊이 내려옵니다. 「아버지라면 칭찬하셨을 겁니다.」 | `greet` |
| [daily](../04_Dialogue_Database/camp_leonic_act2.md#node-daily) | `greet` 6번 | 「[wary][whisper]…배고픕니다. 엄청.[/whisper][/wary]」 레오닉은 말해 놓고, 누가 들었을까 봐 주위를 살핍니다. 「장원에서는 식탁에 앉아서도 배고프다는 말을 해서는 안 됐습니다. 귀족은 음식을 보고 반가워하는 법이 아니라고 배웠거든요.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_leonic_act2.md#node-leave) | `greet` 7번 | 「편히 쉬십시오.」 | 끝 |
| [eye](../04_Dialogue_Database/camp_leonic_act2.md#node-eye) | `greet` 5번 | 모자챙을 만지던 레오닉의 손이 멎습니다. 눈은 당신이 아니라 모닥불 쪽을 봅니다. 「[sad]…길만 찾아 주십시오. 걷는 것은 제가 하겠습니다. 제가 가리킨 사람이 매일 밤 저한테 등불을 건네줍니다. 어두우면 안 보이니 자기는 불 쪽에 앉겠다고요. 화를 내지 않습니다. 예의상이라도 한 번은 내 주셨으면 좋겠는데요.[/sad]」 | `greet` |
| [close](../04_Dialogue_Database/camp_leonic_act2.md#node-close) | `greet` 1번 | 레오닉이 모자를 벗어 옆에 놓고 기다립니다. 언제부터인가 그것이 신호가 되었습니다. 「[smile]오늘도 함께 계시겠습니까?[/smile]」 당신은 오늘 몫의 대답을 합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_leonic_act2.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_leonic_act2.md#node-close_end) | `close` 2번 | 레오닉은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 camp_leonic_act3

전체 분기: [camp_leonic_act3](../04_Dialogue_Database/camp_leonic_act3.md) · 기획 메모: 3막 캠프(레오닉).

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 30 — `act3_started`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/camp_leonic_act3.md#node-greet) | `father` 1번; `hat` 1번 | 레오닉이 모자를 손에 들고 있습니다. 쓰지도 않고 내려놓지도 않습니다. | `close`, `father`, `hat`, `leave` |
| [father](../04_Dialogue_Database/camp_leonic_act3.md#node-father) | `greet` 2번 | 모자를 쥔 레오닉의 손에 힘이 들어갑니다. 「[sad]예. 마지막 헌납을 하러 오셨다고 들었습니다. 열 명이라고 합니다. 계약하던 열두 살의 저는 아버지가 저를 자랑스러워하시기를 바랐습니다. 지금은… 부끄러워하셔도 괜찮을 것 같습니다. 제가 옳다면요.[/sad]」 | `greet` |
| [hat](../04_Dialogue_Database/camp_leonic_act3.md#node-hat) | `greet` 3번 | 「내일 정하겠습니다. 미루는 것으로 보이시겠지만, 정말로 내일이 아니면 정할 수 없는 일이라서요.」<br>— `leonic_pact_broken`일 때: 레오닉이 들고 있던 모자를 무릎에 내려놓습니다. 「계약을 깨던 날 한 번 벗었습니다. 햇볕이 정수리에 닿더군요. 낯설었습니다. 그러고도 도로 썼습니다. 벗을 까닭은 있는데, 벗고 설 자리가 아직 없어서요. 내일 정하겠습니다.」<br>— `leonic_pact_renegotiated`일 때: 레오닉이 모자챙을 잡고 천천히 돌립니다. 그런데 바닥에 비친 그림자는 따라 움직이지 않습니다. 「[tired]그림자를 팔아서 지킨 모자입니다. 아직 그쪽에 매인 몸이라, 벗어도 벗은 것이 아닐 겁니다. 그 등이 꺼지기 전에는요. 내일 정하겠습니다.[/tired]」<br>— `leonic_paid_with_ally`일 때: 레오닉이 대답 대신 모자부터 깊이 눌러씁니다. 「…쓰고 있어야 합니다. 벗으면 제가 누구를 골랐는지, [tremble]얼굴에 다 적혀 있을 것 같아서요.[/tremble] 내일 정하겠습니다. 내일은 피할 수 없을 테니까요.」 | `greet` |
| [leave](../04_Dialogue_Database/camp_leonic_act3.md#node-leave) | `greet` 4번 | 「편히 쉬십시오.」 | 끝 |
| [close](../04_Dialogue_Database/camp_leonic_act3.md#node-close) | `greet` 1번 | 레오닉이 모자를 벗어 옆에 놓고 기다립니다. 언제부터인가 그것이 신호가 되었습니다. 「[smile]오늘도 함께 계시겠습니까?[/smile]」 당신은 오늘 몫의 대답을 합니다. | `close_end`, `close_stay` |
| [close_stay](../04_Dialogue_Database/camp_leonic_act3.md#node-close_stay) | `close` 1번 | 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다. | 끝 |
| [close_end](../04_Dialogue_Database/camp_leonic_act3.md#node-close_end) | `close` 2번 | 레오닉은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad] | 끝 |

### 대화 clash_leonic_isern

전체 분기: [clash_leonic_isern](../04_Dialogue_Database/clash_leonic_isern.md) · 기획 메모: 동료의 갈등(w9_clash.py) — leonic_isern

- 언제: 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 40 — [동행: leonic] 그리고 [동행: isern] 그리고 꺼짐(`clash_leonic_isern_ok`) 그리고 꺼짐(`wait_clash_leonic_isern`) 그리고 `isern_memory_restored`
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`
- 말머리: `clash_leonic_isern_2`이면 → `last`
- 말머리: `clash_leonic_isern_1`이면 → `again`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/clash_leonic_isern.md#node-greet) | 시작 | 레오닉이 이세른 앞에 섰는데, 그림자는 벌써 이세른 쪽으로 바짝 기울어 있습니다. 레오닉: 「[stern]무례인 줄 압니다만 여쭙겠습니다. 그 계산으로 몇 사람이 죽었는지, 세어 보신 적이 있으십니까.[/stern]」 이세른이 쓰던 펜을 내려놓습니다. 이세른: 「일곱 도시. 그 뒤로는 안 셌어.」 레오닉: 「[stern]제 아버지는 [b]백열둘[/b]을 세셨습니다. [shake]적어도, 세기는 하셨습니다.[/shake][/stern]」 | `calmed`, `ignored`, `with_leaver`, `with_other` |
| [with_leaver](../04_Dialogue_Database/clash_leonic_isern.md#node-with_leaver) | `greet` 1번 | 이세른: 「[sad]…같이 세어 줄래? [slow]혼자 세면 숫자가 자꾸 얼굴이 돼.[/slow][/sad]」 레오닉은 대답 대신 모자를 벗고 이세른 옆에 앉습니다. | 끝 |
| [with_other](../04_Dialogue_Database/clash_leonic_isern.md#node-with_other) | `greet` 2번 | 레오닉의 모자챙이 내려와 눈을 가립니다. 레오닉: 「[stern]충분하다. 저희 집 식탁에서도 자주 듣던 말씀입니다. 대개는 누가 더 묻지 못하게 하실 때였습니다.[/stern]」 | 끝 |
| [ignored](../04_Dialogue_Database/clash_leonic_isern.md#node-ignored) | `greet` 3번 실패; `greet` 4번 | 누구도 말리지 않자 이세른이 편지지를 반듯하게 접습니다. 이세른: 「…그러면 각자의 장부는 각자 덮는 것으로 하겠습니다.」 레오닉이 자리를 뜨고, 그림자는 한 박자 늦게 물러납니다. | 끝 |
| [calmed](../04_Dialogue_Database/clash_leonic_isern.md#node-calmed) | `greet` 3번 성공 | 이세른: 「네 아버지 장부, 지금도 있어?」 레오닉: 「…있습니다.」 이세른: 「내 것도 있어. 둘 다 펴 놓자. 끝까지.」 | 끝 |
| [again](../04_Dialogue_Database/clash_leonic_isern.md#node-again) | 시작 | 레오닉의 그림자가 레오닉보다 먼저 일어섭니다. 이번에는 이세른이 아니라 당신에게 묻습니다. 레오닉: 「[stern]한 번 더 여쭙겠습니다. 예의는 이번까지 갖추겠습니다. 저 사람은 용서를 받고 제 아버지는 그러지 못하는 까닭이 무엇인지, 말씀해 주시지 못하면 [b]다음에는 여쭙지 않고 떠나겠습니다.[/b][/stern]」 | `calmed2`, `warned` |
| [calmed2](../04_Dialogue_Database/clash_leonic_isern.md#node-calmed2) | `again` 1번 | 이번에도 그림자가 먼저입니다. 그림자가 자리에 앉고 나서야 레오닉이 이세른을 봅니다. 레오닉: 「고치러 간다. …그건 셀 수 있겠군요. 그러면 저는 가시는 걸음을 세겠습니다.」 | 끝 |
| [warned](../04_Dialogue_Database/clash_leonic_isern.md#node-warned) | `again` 2번; `again` 3번 | 레오닉: 「…말씀 감사합니다.」 인사할 때면 늘 모자챙으로 가던 손이 이번에는 움직이지 않습니다. 고개를 숙인 것은 그림자뿐입니다. | 끝 |
| [last](../04_Dialogue_Database/clash_leonic_isern.md#node-last) | 시작 | 레오닉이 모자를 쓰고 장갑을 끼고 작은 가방까지 챙겨 들었습니다. 그림자는 벌써 길에 나가 있습니다. 레오닉: 「[stern]여쭙지 않겠다고 했지요. 약속은 지킵니다. 그것 하나는 아버지와 달라서.[/stern]」 | `goes`, `stays` |
| [stays](../04_Dialogue_Database/clash_leonic_isern.md#node-stays) | `last` 1번 성공; `last` 2번 성공 | 길에 나가 있던 그림자가 되돌아와서 레오닉보다 먼저 자리에 앉습니다. 레오닉이 그것을 내려다보더니 모자를 벗습니다. 레오닉: 「…저것이 저보다 솔직하군요.」 | 끝 |
| [goes](../04_Dialogue_Database/clash_leonic_isern.md#node-goes) | `last` 1번 실패; `last` 2번 실패; `last` 3번 | 레오닉: 「[stern][drop]바르탄은 빼 주십시오.[/drop][/stern]」 레오닉은 그 말만 남기고 떠납니다. 그림자만 한 박자 늦게 손을 흔듭니다. | 끝 |

### 대화 leonic_mother_letter

전체 분기: [leonic_mother_letter](../04_Dialogue_Database/leonic_mother_letter.md) · 기획 메모: 레오닉이 어머니의 편지를 읽는다(기획서 7-2 ⑤) — leonic_read_letter

- 언제: 자리·물건에 말 걸기(살펴보기): 바르탄, 먹힌 뒤 살펴보기 `vs_mother_letter` — [동행: leonic] 그리고 꺼짐(`leonic_read_letter`)
- 말머리: 다른 조건이 맞지 않으면(보통 첫 대화) → `greet`

| 노드 | 오는 길(노드와 선택지) | 대사·지문 원문 | 다음 |
|---|---|---|---|
| [greet](../04_Dialogue_Database/leonic_mother_letter.md#node-greet) | 시작 | 레오닉이 편지를 끝까지 읽더니, 첫 줄로 돌아가 다시 읽습니다. 「[sad]…열병이었다고 들었습니다. 장례도 치렀습니다. 관이 가볍다고는 생각했습니다만, [tremble]열두 살이라,[/tremble] 관이란 원래 그런 줄로만 알았습니다.[/sad]」 | `first`, `hat`, `sit` |
| [first](../04_Dialogue_Database/leonic_mother_letter.md#node-first) | `greet` 1번 | 「[sad]예. 그래서 아버지께서는 늘 둘째 줄부터 세셨군요. 장부가 꼭 하나씩 맞지 않아서, 저는 아버지가 틀리신 줄 알고 몰래 고쳐 놓곤 했습니다.[/sad]」 레오닉이 우스운 이야기를 한 것처럼 웃으려다가, 끝내 웃지 못합니다. | `fold` |
| [hat](../04_Dialogue_Database/leonic_mother_letter.md#node-hat) | `greet` 2번 | 레오닉이 모자를 벗어 안쪽을 보여 줍니다. 띠에 실로 꿰맨 글자가 둘 있습니다. 「[sad]…여태 상표인 줄 알았습니다. 이것도 어머니 글씨였군요.[/sad]」 레오닉이 모자를 다시 씁니다. 늘 깊이 눌러쓰더니 이번에는 바로 씁니다. | `fold` |
| [sit](../04_Dialogue_Database/leonic_mother_letter.md#node-sit) | `greet` 3번 | 당신이 옆에 앉고도 한동안은 레오닉이 편지를 만지는 소리만 납니다. 「[sad]…예의상 여쭙습니다만, 얼마나 앉아 계실 생각이십니까.[/sad]」 그렇게 물어 놓고, 레오닉은 당신이 대답하기도 전에 말을 잇습니다. 「[sad][whisper]조금만 더요.[/whisper][/sad]」 | `fold` |
| [fold](../04_Dialogue_Database/leonic_mother_letter.md#node-fold) | `first` 1번; `hat` 1번; `sit` 1번 | 레오닉이 편지를 접혀 있던 자국 그대로 조심스럽게 접습니다. 「하나부터 세겠습니다. 어머니 다음이 저니까 둘까지는 셌습니다. 나머지는 가서 세어야지요. 칼레단으로 이천 명이 걸어가고 있습니다.」 | 끝 |

## 다른 사람의 대화에서 하는 말

| 어디 | 조건 | 원문 |
|---|---|---|
| 대화 [camp_last_night/leonic](../04_Dialogue_Database/camp_last_night.md#node-leonic) | — | 「[smile]함께여서 다행입니다.[/smile]」 |
| 대화 [camp_last_night/leonic](../04_Dialogue_Database/camp_last_night.md#node-leonic) | [동료가 가장 많이 본 표식: leonic_order] | 「[smile]약속을 지키는 분이더군요. 저희 집에서는 그런 분을 두고 순진하다고 했습니다만… 저는 순진한 분이 좋습니다.[/smile]」 |
| 대화 [camp_last_night/leonic](../04_Dialogue_Database/camp_last_night.md#node-leonic) | [동료가 가장 많이 본 표식: leonic_honesty] | 「듣기 싫은 말씀을 제 앞에서 해 주신 분은 당신이 처음입니다. 다들 제 아버지를 보아 참으셨거든요.」 |
| 대화 [camp_last_night/leonic](../04_Dialogue_Database/camp_last_night.md#node-leonic) | [동료가 가장 많이 본 표식: leonic_greed] | 「[sad]값을 잘 매기시더군요. 제 아버지도 그러셨습니다. …죄송합니다. [whisper]드려서는 안 될 말씀이었습니다.[/whisper][/sad]」 |
| 대화 [camp_last_night/leonic_1](../04_Dialogue_Database/camp_last_night.md#node-leonic_1) | — | 「…아니요.」 |
| 대화 [camp_last_night/leonic_1](../04_Dialogue_Database/camp_last_night.md#node-leonic_1) | — | 「[stern][drop]앞에는 제가 서겠습니다.[/drop] 누가 저를 막아 주신 적은 많은데, 제가 막아 본 적은 한 번도 없어서요.[/stern]」 |
| 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) | — | 「…바람이 부는군요. 여기까지는 들어온 적이 없어서, [slow]부는 줄도 몰랐어요.[/slow]」 |
| 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) | `leonic_pact_broken` | 「계약을 깨던 날에도 벗었지요. 그때는 무서워서 바람이 부는 줄도 몰랐습니다.」 |
| 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) | `leonic_pact_broken` | 「[smile]…부는군요. [slow]계속 불고 있었겠지요.[/slow][/smile]」 |
| 대화 [camp_last_night/leonic_2](../04_Dialogue_Database/camp_last_night.md#node-leonic_2) | (`leonic_pact_renegotiated` 또는 `leonic_paid_with_ally`) | 「[surprise]…계약서에 모자 이야기는 없었습니다. 제가 멋대로 겁을 먹고 있었군요. 바람이 붑니다. 여기까지는 들어온 적이 없었는데요.[/surprise]」 |
| 대화 [camp_last_night/leonic_3](../04_Dialogue_Database/camp_last_night.md#node-leonic_3) | — | 「[surprise]아. 그. 예. …날씨가 참. 저녁이군요.[/surprise]」 |
| 대화 [camp_last_night/leonic_love](../04_Dialogue_Database/camp_last_night.md#node-leonic_love) | — | 「[smile]…제가 여쭙기도 전에요.[/smile]」 |
| 대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) | — | 「[sad]…압니다, 아버지. [slow]그래서 왔습니다.[/slow][/sad]」 |
| 대화 [gnomon_gate/odric_refuses](../04_Dialogue_Database/gnomon_gate.md#node-odric_refuses) | — | 「[stern]송구합니다만 아버지, 셈은 제가 더 잘합니다. [b]이천 명을 다 살리는[/b] 셈을요.[/stern]」 |
| 대화 [gnomon_gate/opened](../04_Dialogue_Database/gnomon_gate.md#node-opened) | — | 「[smile]예의상이 아니라, 진심으로 드리는 말씀입니다. 들어가 계십시오, 아버지. [b]이건 제 일입니다.[/b][/smile]」 |
| 대화 [gnomon_gate/kept](../04_Dialogue_Database/gnomon_gate.md#node-kept) | — | 「[stern]아버지, 열은 적습니다. [slow]이번에는 제가 고르겠습니다.[/slow][/stern]」 |
| 대화 [gnomon_gate/lamp_out](../04_Dialogue_Database/gnomon_gate.md#node-lamp_out) | — | 「[stern]열두 살 때 켜 주신 불이죠. [drop]이제 끄겠습니다.[/drop][/stern]」 |
| 대화 [gnomon_gate/lamp_out](../04_Dialogue_Database/gnomon_gate.md#node-lamp_out) | — | 「[tired][tremble]…예의상, 괜찮다고 하겠습니다.[/tremble][/tired]」 |
| 대화 [lamplighter_bill/leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) | — | 「[sad]…제 눈으로 고르셨다고요. 다음 마을을. 그러면 아버지 장부의 일흔 명은, 제가, [tremble]제가 인사를 드리고 지나온 분들이었습니까.[/tremble][/sad]」 |
| 대화 [lamplighter_bill/broken](../04_Dialogue_Database/lamplighter_bill.md#node-broken) | — | 「[stern][drop]계약은 끝났습니다.[/drop] 예의상 드리는 말씀이 아닙니다.[/stern]」 |
| 대화 [lamplighter_bill/reneg](../04_Dialogue_Database/lamplighter_bill.md#node-reneg) | — | 「[stern]그림자 하나의 눈을 드리겠습니다. 반쪽 해를 지닌 자의 그림자, [b]제 것입니다.[/b][/stern]」 |
| 대화 [lamplighter_bill/paid](../04_Dialogue_Database/lamplighter_bill.md#node-paid) | — | 「[sad][slow]…하나와 이천.[/slow][/sad]」 |
| 대화 [night_anchor/leonic](../04_Dialogue_Database/night_anchor.md#node-leonic) | — | 「제 그림자가 오늘은 저보다 먼저 놀랐습니다. 움찔하더군요.」 |
| 대화 [night_anchor/leonic](../04_Dialogue_Database/night_anchor.md#node-leonic) | [love: leonic] | 「그림자가 움직인 날이니까요. [smile]제 것도 발을 맞춰 보고 싶다고 합니다.[/smile]」 |
| 대화 [night_anchor/leonic](../04_Dialogue_Database/night_anchor.md#node-leonic) | 꺼짐([favor: leonic_0]) | 「공로는 정확히 나누겠습니다. 저는 제 몫만 받겠습니다.」 |
| 대화 [night_border/leonic](../04_Dialogue_Database/night_border.md#node-leonic) | — | 「이곳에서는 모두의 그림자가 한쪽으로 눕는군요. 제 것만 이상해 보이지 않아서…」 |
| 대화 [night_border/leonic](../04_Dialogue_Database/night_border.md#node-leonic) | [love: leonic] | 「햇빛이 드니까요. 예의상… 아니, [smile]주무시는 얼굴을 저만 보려고요.[/smile]」 |
| 대화 [night_border/leonic](../04_Dialogue_Database/night_border.md#node-leonic) | 꺼짐([favor: leonic_0]) | 「피곤하실 텐데 쉬시지요.」 |
| 대화 [night_tithe/leonic](../04_Dialogue_Database/night_tithe.md#node-leonic) | — | 「저는 그 줄을 창문에서 본 적이 있습니다. 어릴 때요. 아버지께서 손님들이라고 하셨습니다.」 |
| 대화 [night_tithe/leonic](../04_Dialogue_Database/night_tithe.md#node-leonic) | [love: leonic] | 「[whisper]오늘 하룻밤만, 바르탄이 아니어도 되겠습니까.[/whisper]」 |
| 대화 [night_tithe/leonic](../04_Dialogue_Database/night_tithe.md#node-leonic) | 꺼짐([favor: leonic_0]) | 「예의상 앉아 계시는 거라면, 괜찮습니다.」 |
| 대화 [tithe_night/leonic](../04_Dialogue_Database/tithe_night.md#node-leonic) | — | 「[sad]아버지. 해마다 이분들을, [tremble]아버지께서 보내신 것이었습니까.[/tremble][/sad]」 |
| 대화 [tithe_night/leonic](../04_Dialogue_Database/tithe_night.md#node-leonic) | — | 「[stern]저는 스물셋입니다, 아버지.[/stern]」 |
| 대화 [tithe_night/leonic_comes](../04_Dialogue_Database/tithe_night.md#node-leonic_comes) | — | 「[sad]점이 찍힌 분들이, 모두 여기 계시는군요. 아버지. 해마다 이분들을, [tremble]아버지께서 보내신 것이었습니까.[/tremble][/sad]」 |
| 대화 [tithe_night/leonic_comes](../04_Dialogue_Database/tithe_night.md#node-leonic_comes) | — | 「[stern]저는 스물셋입니다, 아버지.[/stern]」 |
| 대화 [tithe_night/leonic_defy](../04_Dialogue_Database/tithe_night.md#node-leonic_defy) | — | 「[stern]경비대. [drop]줄을 푸십시오.[/drop][/stern]」 |
| 대화 [tithe_night/leonic_stays](../04_Dialogue_Database/tithe_night.md#node-leonic_stays) | — | 「…예. 그렇겠지요. [fade]아버지는 영지를 지켜 내신 분이니까요.[/fade]」 |
| 대화 [vartan_steward/leonic](../04_Dialogue_Database/vartan_steward.md#node-leonic) | — | 「[sad]…엠릭. 이제 나오셔도 됩니다. [slow]제가 마지막입니다.[/slow][/sad]」 |

## 대화가 끝난 뒤의 한마디

| 대화 | 조건 | 원문 |
|---|---|---|
| [db_oda](../04_Dialogue_Database/db_oda.md) | `db_oda_done` | 마을을 살리려고 마을을 묻으셨군요. …저희 집 서고에도, 모두가 있는 줄 알면서 펴 보지 않는 장부가 한 권쯤 있을 겁니다. |
| [garden_vesperon](../04_Dialogue_Database/garden_vesperon.md) | `vesperon_met` | 예의 바른 분이셨습니다. 제 아버지보다도요. 그래서 자리에서 일어날 때를 놓칠 뻔했습니다. |
| [lg_havel](../04_Dialogue_Database/lg_havel.md) | 조건 없음(항상) | 피난민 삼백 명을 두고는 도저히 문을 닫지 못하셨다고 합니다. 같은 명을 받았다면 저는, 글쎄요, 거절하는 편지부터 정중히 쓰고 있었을 겁니다. |
| [lm_dariya](../04_Dialogue_Database/lm_dariya.md) | `lm_day_repaid` | 저희 이름을 적어 두시겠답니다. 갚으시려고요. 저희 집 장부에는 저희에게 갚을 사람의 이름만 있었습니다. |
| [nh_harun](../04_Dialogue_Database/nh_harun.md) | `nh_harun_yielded` | 사악한 분을 뵐 각오로 계단을 올랐습니다만, 꼭대기에 계신 분은 그저 아이들을 부르던 아버지셨습니다. …차라리 사악하셨으면 했습니다. |
| [sw_ain](../04_Dialogue_Database/sw_ain.md) | (`sw_line_lit` 또는 `sw_ain_ashore`) | 알지도 못하는 마을을 위해 키를 꺾은 손이었습니다. 제 아버지께도 저런 손이 있었더라면, 하고… 아닙니다. 실례했습니다. |

## 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `banter_hat_off` | `leonic_defied_father` | 토르방 하르크: 모자 벗은 거. 잘했다.<br>레오닉 바르탄: …예의상 감사합니다.<br>토르방 하르크: 예의상 말고.<br>레오닉 바르탄: …감사합니다. |
| `banter_bad_customer` | (`leonic_dark` 또는 `leonic_stood_by_father`) | 이렌 콜: 당신 아버지는 좋은 고객이에요.<br>레오닉 바르탄: …모자를 좀 써야겠군요.<br>이렌 콜: 이미 쓰고 있어요.<br>레오닉 바르탄: 더 깊이요. |
| `banter_i_knew` | `isern_memory_restored` | 레오닉 바르탄: 몰랐다면 죄가 아닌가요?<br>이세른 몰라스: 나는 알았어요. 그러니 당신은 나보다 나아요.<br>레오닉 바르탄: …위로입니까, 계산입니까.<br>이세른 몰라스: 둘을 나누는 법을 아직 몰라요. |
| `banter_price_on_me` | 항상 | 오르소 케인: 아가씨 아버지가 날 팔려고 했어.<br>레오닉 바르탄: …압니다. 장부에 있었습니다. 값이 꽤 나가더군요.<br>오르소 케인: 그건 좀 기분 좋네. |
| `banter_two_straps` | 항상 | 레오닉 바르탄: 끈은 왜 두 번 확인하십니까.<br>토르방 하르크: 한 번은 갑옷이고.<br>레오닉 바르탄: 두 번째는요?<br>토르방 하르크: 손이 떨리나 보는 거다. |
| `banter_coin` | 항상 | 레오닉 바르탄: 그 동전은 한 번도 안 떨어뜨리십니까?<br>티스 마르로우: 내기할래요?<br>레오닉 바르탄: …아버지가 내기는 이길 때만 하라고 하셨습니다.<br>티스 마르로우: 우리 아빠도요. 근데 우리 아빤 맨날 졌어요. |
| `banter_letters` | 항상 | 레오닉 바르탄: 편지를 매일 쓰시더군요. 답장은 옵니까?<br>이세른 몰라스: 부치질 않으니까요.<br>레오닉 바르탄: 저도 아버지께 그런 편지가 있습니다. 예의상 부치지 않은. |
| `banter_list_of_drinks` | 항상 | 브루나 오스케: 아가씨, 술은 뭐 좋아해요?<br>레오닉 바르탄: 포도주를… 한 잔이요. 식사 때.<br>브루나 오스케: 그건 약이고요. 술이요, 술.<br>레오닉 바르탄: …추천해 주십시오. |
| `banter_shadow_late` | 항상 | 티스 마르로우: 그림자가 또 늦었어요.<br>레오닉 바르탄: 알고 있습니다. 예의가 없는 편이라.<br>티스 마르로우: 난 걔 마음에 드는데. 눈치 보다 따라오는 거잖아. |
| `banter_old_road` | 항상 | 토르방 하르크: 이 길, 행군으로 걸어 봤다.<br>레오닉 바르탄: 그때는 어떤 길이었습니까?<br>토르방 하르크: 길었다.<br>레오닉 바르탄: 지금은요?<br>토르방 하르크: 말동무가 있군. |
| `banter_quiet_city` | `act3_started` · 맵 왕도 칼레단 | 레오닉 바르탄: 수도에 오면 드레스를 입을 줄 알았습니다.<br>브루나 오스케: 지금 옷도 좋아요. 피만 좀 닦으면.<br>레오닉 바르탄: 제 피가 아니라서 예의상 두었습니다. |
| `banter_feathers` | 항상 | 레오닉 바르탄: 활을 가르쳐 주실 수 있습니까?<br>사이라 벨: 왜. 그림자가 있잖아.<br>레오닉 바르탄: 제 손으로 하는 걸 하나쯤 갖고 싶어서요.<br>사이라 벨: …모자부터 벗어. 시위에 걸려. |

## 전투 중의 말

| 언제 | 원문 | 원본 |
|---|---|---|
| 마지막 전투의 약속 발동(상대 vesperon) | 제 뒤로 오십시오. 예의상이 아닙니다. | `data/content/vows.json:61` |

## 결말 뒤 이야기

| 장면 | 조건(먼저 맞는 것) | 원문 |
|---|---|---|
| `leonic_walked` | 깃발 `leonic_walked_out` | 레오닉은 바르탄이라는 이름을 두고 떠났습니다. 길가 여관의 장부마다 이름 칸이 하나씩 비어 있습니다. 그 옆에는 [slow]모자가 하나 그려져 있습니다.[/slow] |
| `leonic_1` | (깃발 `leonic_lamp_out` 그리고 깃발 `world_sun_set`) | 해가 질 때 레오닉은 숨을 거두었습니다. 마지막 말은 이랬습니다. 레오닉: 「예의상… [slow]아니, 진심으로,[/slow] 고마웠습니다.」 오드릭은 딸의 모자를 평생 썼습니다. |
| `leonic_2` | 깃발 `leonic_lamp_out` | 레오닉은 점등인의 새 그릇이 되어, 끝나지 않는 저녁의 등을 켜고 다닙니다. 이제 레오닉의 그림자는 [red]레오닉보다 먼저[/red] 움직입니다. |
| `leonic_3` | (깃발 `leonic_opened_land` 그리고 깃발 `world_sun_set`) | 레오닉은 영지를 맡아 피난민들에게 땅을 열어 주었습니다. 이제는 모자를 벗고 다닙니다. 그림자도 [slow]제때 움직입니다.[/slow] |
| `leonic_4` | 깃발 `leonic_opened_land` | 레오닉은 영지를 열었습니다. 저녁이 거기까지 왔을 때, 레오닉은 피난민들과 같은 자리에서 멈췄습니다. [slow]모자는 벗은 채였습니다.[/slow] |
| `leonic_5` | (깃발 `leonic_kept_tithe` 그리고 깃발 `world_endless`) | 레오닉은 아버지보다 능숙하게 헌납을 이어 갔습니다. 영지는 번영하고 있고, 경계 너머로 간 사람들에 대해 묻는 이는 없습니다. 레오닉은 [slow]모자를 벗지 않습니다.[/slow] |
| `leonic_6` | 깃발 `leonic_kept_tithe` | 해가 지자 더는 바칠 저녁이 없어졌습니다. 레오닉은 셈할 것이 없는 영주가 되었습니다. 그래도 모자는 [slow]벗지 않습니다.[/slow] |
| `leonic_7` | 항상(앞의 것이 모두 안 맞을 때) | 레오닉은 바르탄으로 돌아가 아버지와 한 식탁에 앉습니다. 이제 둘 다 '예의상'이라는 말을 쓰지 않습니다. |
| `love_leonic_sun` | 깃발 `world_sun_set` | 레오닉은 아침마다 묻습니다. 오늘도 함께 계시겠습니까. 당신은 아침마다 대답합니다. 영지의 문서 중에 [smile]서명이 없는 약속[/smile]은 그것 하나뿐입니다. |
| `love_leonic_endless` | 깃발 `world_endless` | 저녁이 영지를 덮은 날에도 레오닉은 모자를 쓰지 않았습니다. 그는 당신에게 손을 내밀었습니다. 두 사람의 그림자는 [slow]아직 춤을 추던 모양 그대로입니다.[/slow] |
