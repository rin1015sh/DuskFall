# recruit_tis — 점쟁이 티스

| 항목 | 내용 |
|---|---|
| 화자 | 점쟁이 티스 / Tis the Seer |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 18 · 선택지 25(조건 7, 판정 2) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 25/25 실행, 줄거리 시뮬레이션이 노드 7/18 방문 |
| 원본 | `data/dialogues/recruit_tis.json` |
| 기획 메모(원본 note_ko) | [1-09] 다리 통행소 산적들 틈의 '점쟁이' 티스. 여기서는 합류하지 않는다(2026-12-26). 덮어 주기·되속이기·낙인 이야기는 tis_owes를 켜고 티스는 동쪽 고갯길(tis_road)에서 제 발로 기다린다. 협박하면 알겠다고 하고 달아난다(tis_fled_toll — 바르탄 캠프). 고자질해도 달아난다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)에게 말 걸기(칸 76,75) | 꺼짐(`tis_fled_toll`) 그리고 꺼짐(`tis_recruited`) 그리고 꺼짐(`tis_at_march`) | `data/maps/ashbrook_vale.json:101` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `tis_owes` | [owes](#node-owes) | `data/dialogues/recruit_tis.json:12` |
| 2 | `tc_tis_met` 그리고 꺼짐(`tc_tis_again`) | [tc_again](#node-tc_again) | `data/dialogues/recruit_tis.json:18` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_tis.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n2
  S -->|" tis_owes "| n17
  S -->|" tc_tis_met  그리고 꺼짐( tc_tis_again )"| n0
  n0["tc_again<br/>점괘 판 뒤에 낯익은 장갑이 보입니다. …<br/>⚑tc_tis_again<br/>⚑tis_met"]
  n1["tc_gold<br/>「아, 그거. 빌린 거야. 봐, 여기 있…<br/>⚑tc_gold_back<br/>금화+20"]
  n2["greet<br/>「오, 손님! 운명 봐 드릴까? 산적 나…<br/>⚑tis_met"]
  n3["fortune<br/>티스가 눈을 감습니다. 그러더니 갑자기 …"]
  n4["fortune_paid<br/>「고마워. 어머, 이거 오늘 번 것 중에…<br/>금화-1"]
  n5["voice<br/>티스가 웃기는 하는데, 그 웃음이 반 박…"]
  n6["caught<br/>티스의 입은 여전히 웃고 있는데, 목소리…<br/>⚑tis_met"]
  n7(["coerced<br/>「어머, 협박이네. 다정하기도 하지. 좋…<br/>⚑tis_coerced<br/>⚑tis_fled_toll"])
  class n7 fin
  n8(["covered<br/>티스의 웃음이 잠깐 사라졌다가 돌아옵니다…<br/>⚑tis_covered<br/>⚑tis_owes"])
  class n8 fin
  n9(["outconned<br/>티스가 눈을 동그랗게 뜨고 당신을 봅니다…<br/>⚑tis_outconned<br/>⚑tis_owes"])
  class n9 fin
  n10(["calls_bluff<br/>티스가 팔짱을 끼고 당신을 빤히 봅니다.…"])
  class n10 fin
  n11(["laughs<br/>「푸흡. 미안, 미안. '나도 저 자루 …"])
  class n11 fin
  n12(["exposed<br/>티스가 당신보다 더 크게 외칩니다. 「아…<br/>⚑tis_fled_toll"])
  class n12 fin
  n13(["mark<br/>티스가 얼른 장갑을 고쳐 낍니다. 「이건…<br/>⚑tis_shared_mark<br/>⚑tis_owes"])
  class n13 fin
  n14(["leave<br/>「또 와. 다음엔 진짜로 봐 줄게. 아마…"])
  class n14 fin
  n15["tl_trade<br/>티스의 웃음이 멎더니, 조금 있다가 다른…<br/>⚑tl_trade_said"]
  n16["tl_stash<br/>티스가 점괘 판 위에 슬그머니 팔꿈치를 …<br/>⚑tl_stash_said"]
  n17(["owes<br/>「아는 척하지 말라니까.」 티스가 입술을…"])
  class n17 fin
  n0 -->|"🔒1. 내 금화부터 내놔."| n1
  n0 -->|"2. 그 자루에 들어간 손, 여전하네."| n6
  n0 -->|"3. (처음 보는 손님인 척한다)"| n2
  n1 -->|"1. 그 자루에 들어간 손, 여전하네."| n6
  n1 -->|"2. (처음 보는 손님인 척한다)"| n2
  n2 -->|"1. 점이나 봐 줘. 비싸면 안 믿을 …"| n3
  n2 -->|"🔒2. 손금 보는 손 말고, 자루에 들어…"| n6
  n2 -->|"🔒3. 네 장갑 밑에도 있네. 이 표식."| n13
  n2 -->|"4. 운명은 다음에 볼게."| n14
  n2 -->|"🔒5. 마지막 음을 반 박자 끌었네. 좋…"| n15
  n2 -->|"🔒6. 점괘 판 밑에 동전 숨겼지? 나도…"| n16
  n3 -->|"1. (동전을 준다)"| n4
  n3 -->|"2. 방금 그 목소리, 누구 거야?"| n5
  n3 -->|"3. (다른 걸 묻는다)"| n2
  n4 -->|"1. (다른 걸 묻는다)"| n2
  n5 -->|"1. (다른 걸 묻는다)"| n2
  n6 -->|"1. 성공: 우리랑 가. 싫으면 지금 여기서 …  위협 매력 DC 12 "| n7
  n6 -.->|"1. 실패: 우리랑 가. 싫으면 지금 여기서 …"| n10
  n6 -->|"2. 입 다물게. 여기서 언제까지 버틸…"| n8
  n6 -->|"3. 성공: 사실 나도 저 자루 보고 왔어. …  기만 매력 DC 14 "| n9
  n6 -.->|"3. 실패: 사실 나도 저 자루 보고 왔어. …"| n11
  n6 -->|"4. (산적들에게) 어이, 너희 점쟁이…"| n12
  n6 -->|"5. 네 일은 네 일이지. 손목이나 조…"| n14
  n15 -->|"🔒1. 그럼 동업자끼리 묻자. 저 자루에…"| n6
  n15 -->|"2. (다른 걸 묻는다)"| n2
  n16 -->|"🔒1. 동전 숨길 데가 필요할 만큼 어릴…"| n6
  n16 -->|"2. (다른 걸 묻는다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node tc_again

`data/dialogues/recruit_tis.json:27` · 화자 점쟁이 티스

> 점괘 판 뒤에 낯익은 장갑이 보입니다. 「[grin]오, 손님! 운명 봐 드릴…[/grin]」 웃음이 반 박자 멈춥니다. 「[wary][whisper]…모르는 척해. 나 여기서는 점쟁이야.[/whisper][/wary]」

도착 효과: 깃발 켬: [`tc_tis_again`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_again) / 깃발 켬: [`tis_met`](../10_World_State_and_Flags/flags_stuv.md#tis_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내 금화부터 내놔. | `tc_tis_gold` 그리고 꺼짐(`tc_gold_back`) | → [tc_gold](#node-tc_gold) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `44` |
| 2 | 그 자루에 들어간 손, 여전하네. | — | → [caught](#node-caught) | 구현 완료 — 줄거리 시뮬레이션(solo, talk) · 엔진 실행 | `55` |
| 3 | (처음 보는 손님인 척한다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `62` |

### node tc_gold

`data/dialogues/recruit_tis.json:71` · 화자 점쟁이 티스

> 「[whisper]아, 그거. 빌린 거야. 봐, 여기 있잖아.[/whisper]」 티스가 점괘 판 밑에서 금화를 꺼내 줍니다. 세어 보니 다섯 닢이 더 많습니다. 「[whisper]…이자. 묻지 마. 물으면 도로 가져간다.[/whisper]」

도착 효과: 깃발 켬: [`tc_gold_back`](../10_World_State_and_Flags/flags_stuv.md#tc_gold_back) / 금화 +20

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 자루에 들어간 손, 여전하네. | — | → [caught](#node-caught) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `88` |
| 2 | (처음 보는 손님인 척한다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `95` |

### node greet

`data/dialogues/recruit_tis.json:104` · 화자 점쟁이 티스

> 「[grin]오, 손님! 운명 봐 드릴까? 산적 나리들 단골집이라 할인은 없는데 정확도는 보장해. 어머, 손등에 해가 반쯤 걸렸네. 이런 손금은 특별 요금… 아, 이거 손금이 아니구나.[/grin]」

자동 판정(숨은 굴림) 통찰 DC 13 성공 → 태그 [`tis_not_bandit`](../10_World_State_and_Flags/flags_stuv.md#tis_not_bandit), 덧붙는 글:

> 이 점쟁이는 산적들이 웃을 때마다 반 박자 늦게 따라 웃습니다. 그러면서도 손은 통행세 자루 곁을 떠나지 않습니다.

자동 판정(숨은 굴림) 감지 DC 14 성공 → 태그 [`tis_glove_mark`](../10_World_State_and_Flags/flags_stuv.md#tis_glove_mark), 덧붙는 글:

> 장갑 끝이 살짝 들린 틈으로 [gold]잿빛 반원[/gold]이 비쳐 보입니다.

도착 효과: 깃발 켬: [`tis_met`](../10_World_State_and_Flags/flags_stuv.md#tis_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 점이나 봐 줘. 비싸면 안 믿을 거야. | — | → [fortune](#node-fortune) | 구현 완료 — 엔진 실행 | `133` |
| 2 | 손금 보는 손 말고, 자루에 들어가 있는 손 얘기 좀 하자. | `tis_not_bandit` 그리고 꺼짐(`tis_owes`) | → [caught](#node-caught) | 구현 완료 — 엔진 실행 | `140` |
| 3 | 네 장갑 밑에도 있네. 이 표식. | `tis_glove_mark` 그리고 꺼짐(`tis_owes`) | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `151` |
| 4 | 운명은 다음에 볼게. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `162` |
| 5 | 마지막 음을 반 박자 끌었네. 좋은 손님은 거기서 지갑을 열지. | ([직업: bard] 또는 [배경: entertainer] 또는 [배경: charlatan]) 그리고 꺼짐(`tl_trade_said`) | → [tl_trade](#node-tl_trade) | 구현 완료 — 엔진 실행 | `169` |
| 6 | 점괘 판 밑에 동전 숨겼지? 나도 거기 숨겼어. | ([배경: urchin] 또는 [직업: rogue]) 그리고 꺼짐(`tl_stash_said`) | → [tl_stash](#node-tl_stash) | 구현 완료 — 엔진 실행 | `180` |

### node fortune

`data/dialogues/recruit_tis.json:199` · 화자 점쟁이 티스

> 티스가 눈을 감습니다. 그러더니 갑자기 늙은 남자처럼 갈라진 목소리가 나옵니다. 「'[wave]길 위에서 잃은 걸 길 끝에서 찾으리라.[/wave]'」 잠시 뒤 티스가 한쪽 눈만 뜨고 당신을 살핍니다. 「…뭐, 웬만하면 다 맞는 말이야. 동전 한 닢.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (동전을 준다) | 금화 1 필요 | → [fortune_paid](#node-fortune_paid) | 구현 완료 — 엔진 실행 | `206` |
| 2 | 방금 그 목소리, 누구 거야? | — | → [voice](#node-voice) | 구현 완료 — 엔진 실행 | `214` |
| 3 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `221` |

### node fortune_paid

`data/dialogues/recruit_tis.json:230` · 화자 점쟁이 티스

> 「고마워. 어머, 이거 오늘 번 것 중에 유일하게 정직한 돈이네. 따로 넣어 둬야지.」

도착 효과: 금화 -1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `243` |

### node voice

`data/dialogues/recruit_tis.json:252` · 화자 점쟁이 티스

> 티스가 웃기는 하는데, 그 웃음이 반 박자 늦습니다. 「[smile]재주야, 재주. 돌아가신 분 목소리로 한 말씀 해 드리면 다들 울면서 지갑을 열거든. 할아버지는 두 닢, 남편은 다섯 닢. …방금 그건 누구 건지 몰라. [whisper]안 배운 건데.[/whisper][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `259` |

### node caught

`data/dialogues/recruit_tis.json:268` · 화자 점쟁이 티스

> 티스의 입은 여전히 웃고 있는데, 목소리만 뚝 떨어집니다. 「[wary][whisper]…목소리 낮춰. 저 나리들, 숫자 세는 건 느려도 칼은 빨라.[/whisper] 얼마야? 반? 삼 분의 일?[/wary]」

도착 효과: 깃발 켬: [`tis_met`](../10_World_State_and_Flags/flags_stuv.md#tis_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 우리랑 가. 싫으면 지금 여기서 크게 말할게. | 🎲 위협(매력) DC 12 | 성공 → [coerced](#node-coerced)<br>실패 → [calls_bluff](#node-calls_bluff) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, x_erase, x_rite, x_walk) · 엔진 실행 | `275` |
| 2 | 입 다물게. 여기서 언제까지 버틸 거야? 우리랑 가자. | — | → [covered](#node-covered) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `288` |
| 3 | 사실 나도 저 자루 보고 왔어. 같이 털까? | 🎲 기만(매력) DC 14 | 성공 → [outconned](#node-outconned)<br>실패 → [laughs](#node-laughs) | 구현 완료 — 엔진 실행 | `295` |
| 4 | (산적들에게) 어이, 너희 점쟁이가 자루에 손을 대는데. | — | → [exposed](#node-exposed) | 구현 완료 — 엔진 실행 | `308` |
| 5 | 네 일은 네 일이지. 손목이나 조심해. | — | → [leave](#node-leave)<br>대답(도착 글 대신): 티스가 제 손목을 슬쩍 내려다봅니다. 값을 부르기만 기다리던 얼굴이 조금 멍해집니다. 「[surprise]…그게 다야? 공짜로? 별 손님을 다 보네. 또 와. 다음엔 진짜로 봐 줄게. 아마.[/surprise]」 | 구현 완료 — 엔진 실행 | `315` |

### node coerced

`data/dialogues/recruit_tis.json:334` · 화자 점쟁이 티스 · **대화 끝**

> 「[grin]어머, 협박이네. 다정하기도 하지. 좋아, 갈게. 짐만 챙기고. 다리 밑에서 봐.[/grin]」 티스가 점괘 판을 접어 옆구리에 끼고 다리 밑으로 내려갑니다. 한참을 기다려도 올라오는 사람은 없습니다. 다리 밑에는 점괘 판만 놓여 있습니다. '[wave]잃은 건 길 끝에서 찾으리라.[/wave]'

도착 효과: 깃발 켬: [`tis_coerced`](../10_World_State_and_Flags/flags_stuv.md#tis_coerced) / 깃발 켬: [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) / 동료 관계(본 일의 표식): 잔혹(`cruelty`)

### node covered

`data/dialogues/recruit_tis.json:359` · 화자 점쟁이 티스 · **대화 끝**

> 티스의 웃음이 잠깐 사라졌다가 돌아옵니다. 이런 대답은 예상하지 못한 모양입니다. 「[surprise]…공짜는 싫은데. 그럼 빚으로 달아 둬.[/surprise]」 그러고는 고개를 젓습니다. 「같이는 안 가. [whisper]빚진 사람 옆에서 자면 잠이 안 와.[/whisper] 나 빚은 꼭 갚아. 돈으로는 안 갚고.」

도착 효과: 깃발 켬: [`tis_covered`](../10_World_State_and_Flags/flags_stuv.md#tis_covered) / 깃발 켬: [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes) / 동료 관계(본 일의 표식): 자비(`mercy`)

### node outconned

`data/dialogues/recruit_tis.json:384` · 화자 점쟁이 티스 · **대화 끝**

> 티스가 눈을 동그랗게 뜨고 당신을 봅니다. 「[surprise]당신… 거짓말 [b]진짜[/b] 못한다.[/surprise]」 그러고는 참지 못하고 킥킥 웃습니다. 「[grin]근데 얼굴 하나 안 빨개지네? 그건 돈 주고도 못 배워. 털지는 말자. 이 자루는 내가 석 달을 들여다본 거야.[/grin]」 웃음 끝에 덧붙입니다. 「…가는 길에 고개 있지. 거기 물가 의자가 앉기 좋아. 그냥 그렇다고.」

도착 효과: 깃발 켬: [`tis_outconned`](../10_World_State_and_Flags/flags_stuv.md#tis_outconned) / 깃발 켬: [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes) / 동료 관계(본 일의 표식): 기만(`deceit`)

### node calls_bluff

`data/dialogues/recruit_tis.json:409` · 화자 점쟁이 티스 · **대화 끝**

> 티스가 팔짱을 끼고 당신을 빤히 봅니다. 하나도 겁먹지 않은 얼굴입니다. 「[proud]해 봐. 크게. 누구 말을 믿겠어? 단골 점쟁이야, 떠돌이야? …그래도 표정은 좋았어. 동전 한 닢어치. 마음 바뀌면 와.[/proud]」

### node laughs

`data/dialogues/recruit_tis.json:418` · 화자 점쟁이 티스 · **대화 끝**

> 「[grin]푸흡. 미안, 미안. '[wave]나도 저 자루 보고 왔어.[/wave]'[/grin]」 티스의 입에서 당신 목소리가 나왔습니다. 토씨 하나, 숨 쉬는 데까지 똑같습니다. 「[grin]계속해 봐. 응원할게.[/grin]」

### node exposed

`data/dialogues/recruit_tis.json:426` · 화자 점쟁이 티스 · **대화 끝**

> 티스가 당신보다 더 크게 외칩니다. 「[surprise][shout]아이고 나리들![/shout] 이 사람들이 자루를 노린대요![/surprise]」 산적 하나가 자루를 들어 무게를 가늠해 보더니 침을 뱉습니다. 산적: 「[grin]야, 점쟁이. 느그 어미가 손버릇을 그렇게 가르치디?[/grin]」 그 말에 티스의 웃음이 뚝 끊깁니다. 산적들이 당신을 노려보는 사이, 티스는 다리 밑으로 사라지고 없습니다.

도착 효과: 깃발 켬: [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll)

### node mark

`data/dialogues/recruit_tis.json:440` · 화자 점쟁이 티스 · **대화 끝**

> 티스가 얼른 장갑을 고쳐 낍니다. 「[surprise]이건 패션이야. 이번 철 유행. 다들 하나씩…[/surprise]」 점점 빨라지던 말이 툭 끊깁니다. 「[fear]…[b]너도?[/b][/fear]」 농담이 더 나오지 않는 걸 보니 정말 무서웠던 모양입니다. 「그거 고치는 데 알면… 아니야. 됐어. 손님, 뒤에 줄 섰어.」 뒤에는 아무도 없습니다.

도착 효과: 깃발 켬: [`tis_shared_mark`](../10_World_State_and_Flags/flags_stuv.md#tis_shared_mark) / 깃발 켬: [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes)

### node leave

`data/dialogues/recruit_tis.json:458` · 화자 점쟁이 티스 · **대화 끝**

> 「또 와. 다음엔 진짜로 봐 줄게. 아마. 요금은 진짜로 받고.」

### node tl_trade

`data/dialogues/recruit_tis.json:466` · 화자 점쟁이 티스

> 티스의 웃음이 멎더니, 조금 있다가 다른 웃음이 나옵니다. 아까보다 조금 못생긴 웃음인데, 아마 이쪽이 진짜일 겁니다. 「…동업자네. 어디서 배웠어? 아니, 말하지 마. 나도 안 할 거니까.」

도착 효과: 깃발 켬: [`tl_trade_said`](../10_World_State_and_Flags/flags_stuv.md#tl_trade_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 동업자끼리 묻자. 저 자루에서 얼마나 뺐어? | 꺼짐(`tis_owes`) | → [caught](#node-caught) | 구현 완료 — 엔진 실행 | `479` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `489` |

### node tl_stash

`data/dialogues/recruit_tis.json:498` · 화자 점쟁이 티스

> 티스가 점괘 판 위에 슬그머니 팔꿈치를 올립니다. 너무 자연스러워서 오히려 수상합니다. 「[wary]무슨 소리야, 손님. …몇 살 때?[/wary]」

도착 효과: 깃발 켬: [`tl_stash_said`](../10_World_State_and_Flags/flags_stuv.md#tl_stash_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 동전 숨길 데가 필요할 만큼 어릴 때. 저 자루에서 빼는 거지? | 꺼짐(`tis_owes`) | → [caught](#node-caught) | 구현 완료 — 엔진 실행 | `511` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `521` |

### node owes

`data/dialogues/recruit_tis.json:530` · 화자 점쟁이 티스 · **대화 끝**

> 「[whisper]아는 척하지 말라니까.[/whisper]」 티스가 입술을 거의 움직이지 않고 말합니다. 「[grin]오늘 운세! 볼일 끝난 손님은 갈 길을 간다![/grin]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [coerced](#node-coerced) | tc_again「그 자루에 들어간 손, 여전하네.」 → caught「우리랑 가. 싫으면 지금 여기서 크게 말할게.」(성공) | 깃발 켬: [`tis_coerced`](../10_World_State_and_Flags/flags_stuv.md#tis_coerced)<br>깃발 켬: [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll)<br>동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [covered](#node-covered) | tc_again「그 자루에 들어간 손, 여전하네.」 → caught「입 다물게. 여기서 언제까지 버틸 거야? 우리랑…」 | 깃발 켬: [`tis_covered`](../10_World_State_and_Flags/flags_stuv.md#tis_covered)<br>깃발 켬: [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes)<br>동료 관계(본 일의 표식): 자비(`mercy`) |
| [outconned](#node-outconned) | tc_again「그 자루에 들어간 손, 여전하네.」 → caught「사실 나도 저 자루 보고 왔어. 같이 털까?」(성공) | 깃발 켬: [`tis_outconned`](../10_World_State_and_Flags/flags_stuv.md#tis_outconned)<br>깃발 켬: [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes)<br>동료 관계(본 일의 표식): 기만(`deceit`) |
| [calls_bluff](#node-calls_bluff) | tc_again「그 자루에 들어간 손, 여전하네.」 → caught「우리랑 가. 싫으면 지금 여기서 크게 말할게.」(실패) | 변화 없음 |
| [laughs](#node-laughs) | tc_again「그 자루에 들어간 손, 여전하네.」 → caught「사실 나도 저 자루 보고 왔어. 같이 털까?」(실패) | 변화 없음 |
| [exposed](#node-exposed) | tc_again「그 자루에 들어간 손, 여전하네.」 → caught「(산적들에게) 어이, 너희 점쟁이가 자루에 손을…」 | 깃발 켬: [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) |
| [mark](#node-mark) | greet「네 장갑 밑에도 있네. 이 표식.」 | 깃발 켬: [`tis_shared_mark`](../10_World_State_and_Flags/flags_stuv.md#tis_shared_mark)<br>깃발 켬: [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes) |
| [leave](#node-leave) | greet「운명은 다음에 볼게.」 | 변화 없음 |
| [owes](#node-owes) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tc_tis_again`](../10_World_State_and_Flags/flags_stuv.md#tc_tis_again) | 이 대화 안에서만 쓰임 |
| [`tis_met`](../10_World_State_and_Flags/flags_stuv.md#tis_met) | 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(ahead) |
| [`tc_gold_back`](../10_World_State_and_Flags/flags_stuv.md#tc_gold_back) | 대화 [tis_road/greet](../04_Dialogue_Database/tis_road.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함) |
| [`tis_not_bandit`](../10_World_State_and_Flags/flags_stuv.md#tis_not_bandit) | 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 seer |
| [`tis_glove_mark`](../10_World_State_and_Flags/flags_stuv.md#tis_glove_mark) | 이 대화 안에서만 쓰임 |
| [`tis_coerced`](../10_World_State_and_Flags/flags_stuv.md#tis_coerced) | 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(threat) |
| [`tis_fled_toll`](../10_World_State_and_Flags/flags_stuv.md#tis_fled_toll) | 대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(ahead)(꺼져 있어야 함)<br>대화 [recruit_tis_camp](../04_Dialogue_Database/recruit_tis_camp.md) — 시작 노드 갈림(stranger)(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tis_fled |
| [`tis_covered`](../10_World_State_and_Flags/flags_stuv.md#tis_covered) | 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [tis_road/debt_cool](../04_Dialogue_Database/tis_road.md#node-debt_cool) 선택지 1 — 선택지 조건 |
| [`tis_owes`](../10_World_State_and_Flags/flags_stuv.md#tis_owes) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [티스 마르로우](../03_NPC_Database/tis.md)(`tis`) — 이야기에 따라 옮겨 서는 조건(posts) |
| [`tis_outconned`](../10_World_State_and_Flags/flags_stuv.md#tis_outconned) | 대화 [camp_tis_act1/greet](../04_Dialogue_Database/camp_tis_act1.md#node-greet) 선택지 6 — 선택지 조건 |
| [`tis_shared_mark`](../10_World_State_and_Flags/flags_stuv.md#tis_shared_mark) | ⚠ 쓰는 곳 없음 |
| [`tl_trade_said`](../10_World_State_and_Flags/flags_stuv.md#tl_trade_said) | 이 대화 안에서만 쓰임 |
| [`tl_stash_said`](../10_World_State_and_Flags/flags_stuv.md#tl_stash_said) | 이 대화 안에서만 쓰임 |
