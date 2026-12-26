# garden_vesperon — 베스페론

| 항목 | 내용 |
|---|---|
| 화자 | 베스페론 / Vesperon |
| 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 정원](../02_World_and_Maps/amber_garden.md) |
| 태도 | friendly |
| 규모 | 노드 15 · 선택지 32(조건 9, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 32/32 실행, 줄거리 시뮬레이션이 노드 6/15 방문 |
| 원본 | `data/dialogues/garden_vesperon.json` |
| 기획 메모(원본 note_ko) | [2-15] 호박 정원 — 베스페론 첫 직접 대면(진실 9). B2-4 끝까지 듣기·거부·동료 소원 거래. 첫인사 뒤의 물음은 모두 ask로 돌아온다(거래한 뒤에도 끝까지 들을 수 있다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [호박 정원](../02_World_and_Maps/amber_garden.md) 구역 「chair」(`chair`) · 조건이 맞는 동안 되풀이 · 우선순위 5 | 꺼짐(`vesperon_heard_out`) 그리고 꺼짐(`vesperon_defied`) | `data/dialogues/garden_vesperon.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `vesperon_met` | [ask](#node-ask) | `data/dialogues/garden_vesperon.json:23` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/garden_vesperon.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" vesperon_met "| n1
  n0["greet<br/>꿈에서 본 바로 그 정원입니다. 이번에는…<br/>⚑vesperon_met"]
  n1["ask<br/>노인은 돌 의자 등받이에 손을 얹고 당신…"]
  n2(["leave_be<br/>「그러려무나. 이 저녁은 어디로도 가지 …"])
  class n2 fin
  n3["hidden<br/>노인이 웃습니다. 「늙은이는 늘 조금 남…"]
  n4["why1<br/>「나는 해마다 이름을 읽었단다. 큰 해넘…"]
  n5["why2<br/>「굶주림도 끝이 두려워서 아픈 것이고, …<br/>⚑knows_vesperon_goal"]
  n6["fade<br/>「안다. 그 아이들에게 남은 시간이 모여…"]
  n7["fade2<br/>「그 순간에 머무는 거지. 아이는 아이로…"]
  n8["why3<br/>「내가 신이 되고 싶어서 이러는 줄 아느…"]
  n9(["heard<br/>「끝까지 들어 주어서 고맙구나. 백마흔 …<br/>⚑vesperon_heard_out"])
  class n9 fin
  n10["wick<br/>노인이 당신의 손을 두 손으로 받쳐 들고…"]
  n11["b_torvan<br/>토르방이 숨을 멈춥니다. 「돌려주다마다.…<br/>⚑vesperon_bargained<br/>⚑bargain_for_torvan"]
  n12["b_isern<br/>「마렌은 셋째 닻이 끊어지던 밤에 벌써 …<br/>⚑vesperon_bargained<br/>⚑bargain_for_isern"]
  n13["b_iren<br/>「이렌. 내 첫 기사가 되어 줄 아이로구…<br/>⚑vesperon_bargained<br/>⚑bargain_for_iren"]
  n14(["defied<br/>「막겠다고. 그래, 그래도 된단다. 문은…<br/>⚑vesperon_defied<br/>⚑garden_awake<br/>⚑knows_vesperon_goal<br/>⚔ 전투"])
  class n14 fight
  n0 -->|"1. 왜 해를 멈췄어요?"| n4
  n0 -->|"2. 내 손의 이 점은 뭐예요?"| n10
  n0 -->|"🔒3. 리네를 토르방한테 돌려줄 수 있어…"| n11
  n0 -->|"🔒4. 마렌을 놓아줄 수 있어요? 이세른…"| n12
  n0 -->|"🔒5. 이렌의 병, 당신은 고칠 수 있어…"| n13
  n0 -->|"🔒6. 아직 말 안 한 게 있죠. 거짓말…"| n3
  n0 -->|"7. 더 들을 것 없어요. 여기서 당신…"| n14
  n1 -->|"1. 왜 해를 멈췄어요?"| n4
  n1 -->|"2. 내 손의 이 점은 뭐예요?"| n10
  n1 -->|"🔒3. 리네를 토르방한테 돌려줄 수 있어…"| n11
  n1 -->|"🔒4. 마렌을 놓아줄 수 있어요? 이세른…"| n12
  n1 -->|"🔒5. 이렌의 병, 당신은 고칠 수 있어…"| n13
  n1 -->|"🔒6. 아직 말 안 한 게 있죠. 거짓말…"| n3
  n1 -->|"7. 더 들을 것 없어요. 여기서 당신…"| n14
  n1 -->|"8. 오늘은 이만 갈게요."| n2
  n3 -->|"1. (다른 걸 묻는다)"| n1
  n4 -->|"1. (말없이 다음 말을 기다린다)"| n5
  n4 -->|"2. 더 들을 것 없어요. 여기서 당신…"| n14
  n5 -->|"1. (끝까지 듣는다)"| n8
  n5 -->|"🔒2. 쉼터 사람들은 멈춘 채로 닳고 있…"| n6
  n5 -->|"3. 더 들을 것 없어요. 여기서 당신…"| n14
  n6 -->|"1. 돌려받으면, 그 사람들은 어떻게 …"| n7
  n7 -->|"1. (대꾸를 삼키고 끝까지 듣는다)"| n8
  n8 -->|"1. 기억은 해 둘게요. 약속은 아니에…"| n9
  n8 -->|"2. 물어볼 것 없어요. 내 답은 지금…"| n14
  n10 -->|"1. (손을 빼낸다)"| n1
  n11 -->|"1. (다른 걸 묻는다)"| n1
  n11 -->|"2. 왜 해를 멈췄어요?"| n4
  n12 -->|"1. (다른 걸 묻는다)"| n1
  n12 -->|"2. 왜 해를 멈췄어요?"| n4
  n13 -->|"1. (다른 걸 묻는다)"| n1
  n13 -->|"2. 왜 해를 멈췄어요?"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/garden_vesperon.json:32` · 화자 베스페론

> 꿈에서 본 바로 그 정원입니다. 이번에는 꿈이 아닌데도 꽃잎이 정말로 공중에 떠 있습니다. 돌 의자 곁에 서 있던 노인이 돌아봅니다. 하얗게 센 머리 위에 가는 금관을 쓰고 있습니다. 「[smile]왔구나, 이번에는 네 발로 걸어서. 앉거라. 이제는 이름을 말해도 되겠지. [drop]베스페론이란다.[/drop] 에셀모어의 왕이었고, 아직도 그렇지.[/smile]」

자동 판정(숨은 굴림) 통찰 DC 16 성공 → 태그 [`vesperon_sincere`](../10_World_State_and_Flags/flags_stuv.md#vesperon_sincere), 덧붙는 글:

> 왕은 말이 막히지도, 눈을 피하지도 않습니다. 거짓말을 하는 것 같지는 않습니다. 다만 당신 손등에 눈이 갈 때마다, 하려던 말을 한 번씩 삼킵니다.

도착 효과: 깃발 켬: [`vesperon_met`](../10_World_State_and_Flags/flags_stuv.md#vesperon_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 해를 멈췄어요? | — | → [why1](#node-why1) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `57` |
| 2 | 내 손의 이 점은 뭐예요? | — | → [wick](#node-wick) | 구현 완료 — 엔진 실행 | `64` |
| 3 | 리네를 토르방한테 돌려줄 수 있어요? | [동행: torvan] 그리고 꺼짐(`bargain_for_torvan`) 그리고 꺼짐(`torvan_daughter_woken`) | → [b_torvan](#node-b_torvan) | 구현 완료 — 엔진 실행 | `71` |
| 4 | 마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요. | [동행: isern] 그리고 꺼짐(`bargain_for_isern`) | → [b_isern](#node-b_isern) | 구현 완료 — 엔진 실행 | `83` |
| 5 | 이렌의 병, 당신은 고칠 수 있어요? | [동행: iren] 그리고 꺼짐(`bargain_for_iren`) | → [b_iren](#node-b_iren) | 구현 완료 — 엔진 실행 | `94` |
| 6 | 아직 말 안 한 게 있죠. 거짓말은 안 했지만. | `vesperon_sincere` | → [hidden](#node-hidden) | 구현 완료 — 엔진 실행 | `105` |
| 7 | 더 들을 것 없어요. 여기서 당신을 막을 거예요. | — | → [defied](#node-defied) | 구현 완료 — 엔진 실행 | `115` |

### node ask

`data/dialogues/garden_vesperon.json:124` · 화자 베스페론

> 노인은 돌 의자 등받이에 손을 얹고 당신을 기다립니다. 꽃잎은 여전히 떨어지지 않습니다. 「더 물어보렴. 여기서는 누구도 너를 재촉하지 않는단다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 해를 멈췄어요? | — | → [why1](#node-why1) | 구현 완료 — 엔진 실행 | `131` |
| 2 | 내 손의 이 점은 뭐예요? | — | → [wick](#node-wick) | 구현 완료 — 엔진 실행 | `138` |
| 3 | 리네를 토르방한테 돌려줄 수 있어요? | [동행: torvan] 그리고 꺼짐(`bargain_for_torvan`) 그리고 꺼짐(`torvan_daughter_woken`) | → [b_torvan](#node-b_torvan) | 구현 완료 — 엔진 실행 | `145` |
| 4 | 마렌을 놓아줄 수 있어요? 이세른이 듣고 있어요. | [동행: isern] 그리고 꺼짐(`bargain_for_isern`) | → [b_isern](#node-b_isern) | 구현 완료 — 엔진 실행 | `157` |
| 5 | 이렌의 병, 당신은 고칠 수 있어요? | [동행: iren] 그리고 꺼짐(`bargain_for_iren`) | → [b_iren](#node-b_iren) | 구현 완료 — 엔진 실행 | `168` |
| 6 | 아직 말 안 한 게 있죠. 거짓말은 안 했지만. | `vesperon_sincere` | → [hidden](#node-hidden) | 구현 완료 — 엔진 실행 | `179` |
| 7 | 더 들을 것 없어요. 여기서 당신을 막을 거예요. | — | → [defied](#node-defied) | 구현 완료 — 엔진 실행 | `189` |
| 8 | 오늘은 이만 갈게요. | — | → [leave_be](#node-leave_be) | 구현 완료 — 엔진 실행 | `196` |

### node leave_be

`data/dialogues/garden_vesperon.json:205` · 화자 베스페론 · **대화 끝**

> 「그러려무나. 이 저녁은 어디로도 가지 않으니, 네가 언제 돌아오더라도 꼭 이대로 있을 게다.」

### node hidden

`data/dialogues/garden_vesperon.json:213` · 화자 베스페론

> 노인이 웃습니다. 「[smile]늙은이는 늘 조금 남겨 둔다고 했지 않느냐. 내가 남겨 둔 것은, [gold]해를 잡는 손이 꼭 내 손이 아니어도 좋다[/gold]는 말의 뜻이란다. 그날이 오면 너도 알게 될 게다.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `220` |

### node why1

`data/dialogues/garden_vesperon.json:229` · 화자 베스페론

> 「[sad]나는 해마다 이름을 읽었단다. 큰 해넘이제 날, 그해에 죽은 이들의 이름을, 백마흔 해 동안. [slow]왕비 리세아. 첫째. 둘째. 셋째. 손자. 스승.[/slow] 사람들은 그걸 슬픔이라 부르더구나. 나는 세금이라 불렀다. 올루네는 묻지도 않고 해마다 거둬 갔으니까.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (말없이 다음 말을 기다린다) | — | → [why2](#node-why2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `236` |
| 2 | 더 들을 것 없어요. 여기서 당신을 막을 거예요. | — | → [defied](#node-defied) | 구현 완료 — 엔진 실행 | `243` |

### node why2

`data/dialogues/garden_vesperon.json:252` · 화자 베스페론

> 「[stern]굶주림도 끝이 두려워서 아픈 것이고, 전쟁도 남의 끝을 가져오겠다는 짓이 아니더냐. 그러니 끝을 뽑아내면 고통은 뿌리째 마를 게다. 나는 올루네의 자리, 하루를 닫는 손의 자리에 앉으려 한단다. [wave]그리고 다시는 닫지 않으마.[/wave][/stern]」

도착 효과: 깃발 켬: [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (끝까지 듣는다) | — | → [why3](#node-why3) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `265` |
| 2 | 쉼터 사람들은 멈춘 채로 닳고 있어요. 알고 있죠? | `house_truth_seen` | → [fade](#node-fade) | 구현 완료 — 엔진 실행 | `272` |
| 3 | 더 들을 것 없어요. 여기서 당신을 막을 거예요. | — | → [defied](#node-defied) | 구현 완료 — 엔진 실행 | `282` |

### node fade

`data/dialogues/garden_vesperon.json:291` · 화자 베스페론

> 「안다. 그 아이들에게 남은 시간이 모여서 내 손이 되어 줄 테니까. 내가 신이 되는 날에 돌려줄 거란다. 한 사람도, 한순간도 빠뜨리지 않고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 돌려받으면, 그 사람들은 어떻게 되는데요? | — | → [fade2](#node-fade2) | 구현 완료 — 엔진 실행 | `298` |

### node fade2

`data/dialogues/garden_vesperon.json:307` · 화자 베스페론

> 「그 순간에 머무는 거지. 아이는 아이로, 연인은 연인으로, 아프지 않고, [wave]영원히.[/wave]」 노인이 떠 있던 꽃잎 하나를 손끝으로 받칩니다. 「[sad]…그건 사는 게 아니라고 말하고 싶은 얼굴이구나. 너는 아직 젊어서 그 말을 쉽게 하는 거란다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (대꾸를 삼키고 끝까지 듣는다) | — | → [why3](#node-why3) | 구현 완료 — 엔진 실행 | `314` |

### node why3

`data/dialogues/garden_vesperon.json:323` · 화자 베스페론

> 「내가 신이 되고 싶어서 이러는 줄 아느냐. 나는 늙었단다. 끝이 없는 세상만 온다면 해를 잡는 손이 내 손이 아니어도 좋아. 이 말을 기억해 두렴. [slow]그날이 오면 네게 물으마.[/slow]」 노인의 눈이 당신의 손에 머물러 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 기억은 해 둘게요. 약속은 아니에요. | — | → [heard](#node-heard) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `330` |
| 2 | 물어볼 것 없어요. 내 답은 지금 할게요. 당신을 막겠어요. | — | → [defied](#node-defied) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `337` |

### node heard

`data/dialogues/garden_vesperon.json:346` · 화자 베스페론 · **대화 끝**

> 「[smile]끝까지 들어 주어서 고맙구나. 백마흔 해 동안 사람들은 내가 읽는 이름만 들었지, 내 말을 끝까지 들어 준 적은 없었단다. …이제 가 보거라. 정원은 늘 여기 있을 테니.[/smile]」

도착 효과: 깃발 켬: [`vesperon_heard_out`](../10_World_State_and_Flags/flags_stuv.md#vesperon_heard_out) / 경험치 +200(맵별 배율 적용)

### node wick

`data/dialogues/garden_vesperon.json:364` · 화자 베스페론

> 노인이 당신의 손을 두 손으로 받쳐 들고 가만히 들여다봅니다. 「…[gold]심지[/gold]가 있구나. 내 자리에 꼭 맞는 손을 네가 가지고 태어났어. 언젠가 그 이야기를 해야겠지만, 오늘은 그만두자꾸나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손을 빼낸다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `371` |

### node b_torvan

`data/dialogues/garden_vesperon.json:380` · 화자 베스페론

> 토르방이 숨을 멈춥니다. 「[smile]돌려주다마다. 내가 신이 되면 그 아이는 다섯 살 그대로, 아픈 데 없이, [wave]언제까지나[/wave] 아버지 곁에 있을 게다.[/smile]」 토르방은 대답하지 않습니다. 배낭끈을 확인하던 손이 매듭 위에 놓인 채 움직이지 않습니다.

도착 효과: 깃발 켬: [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) / 깃발 켬: [`bargain_for_torvan`](../10_World_State_and_Flags/flags_abc.md#bargain_for_torvan)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `397` |
| 2 | 왜 해를 멈췄어요? | — | → [why1](#node-why1) | 구현 완료 — 엔진 실행 | `404` |

### node b_isern

`data/dialogues/garden_vesperon.json:413` · 화자 베스페론

> 「마렌은 셋째 닻이 끊어지던 밤에 벌써 풀려났단다. 지금은 내 탑에서 깨어 있지. 네가 오면 둘을 함께 있게 해 주마. 내 학생과 그 연인을, [wave]언제까지나.[/wave]」 이세른이 무언가 고쳐 말하려고 입을 엽니다. 하지만 문장을 잇지 못합니다.

도착 효과: 깃발 켬: [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) / 깃발 켬: [`bargain_for_isern`](../10_World_State_and_Flags/flags_abc.md#bargain_for_isern)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `430` |
| 2 | 왜 해를 멈췄어요? | — | → [why1](#node-why1) | 구현 완료 — 엔진 실행 | `437` |

### node b_iren

`data/dialogues/garden_vesperon.json:446` · 화자 베스페론

> 「[smile]이렌. 내 첫 기사가 되어 줄 아이로구나. 내가 신이 되면 누구보다 너부터 고쳐 주마. [slow]약속한단다.[/slow][/smile]」 이렌의 숨이 멎었다가 돌아옵니다. 그러더니 당신이 보는 앞에서 무릎을 꿇습니다.

도착 효과: 깃발 켬: [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) / 깃발 켬: [`bargain_for_iren`](../10_World_State_and_Flags/flags_abc.md#bargain_for_iren)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `463` |
| 2 | 왜 해를 멈췄어요? | — | → [why1](#node-why1) | 구현 완료 — 엔진 실행 | `470` |

### node defied

`data/dialogues/garden_vesperon.json:479` · 화자 베스페론 · **대화 끝**

> 「[smile]막겠다고. 그래, 그래도 된단다. [wave]문은 늘 열려 있으니까.[/wave][/smile]」 노인의 모습이 웃는 얼굴 그대로 흐려집니다. 떠 있던 꽃잎이 한꺼번에 떨어지기 시작합니다. 그 사이로 정원지기 석상들이 고개를 돌립니다. [slow]하나도 빠짐없이 당신들 쪽입니다.[/slow]

도착 효과: 깃발 켬: [`vesperon_defied`](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied) / 깃발 켬: [`garden_awake`](../10_World_State_and_Flags/flags_ghij.md#garden_awake) / 깃발 켬: [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal) / **전투 시작/적대**: 세력 `garden_keepers`

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave_be](#node-leave_be) | ask「오늘은 이만 갈게요.」 | 변화 없음 |
| [heard](#node-heard) | ask「왜 해를 멈췄어요?」 → why1「(말없이 다음 말을 기다린다)」 → why2「(끝까지 듣는다)」 → why3「기억은 해 둘게요. 약속은 아니에요.」 | 깃발 켬: [`vesperon_heard_out`](../10_World_State_and_Flags/flags_stuv.md#vesperon_heard_out)<br>경험치 +200(맵별 배율 적용) |
| [defied](#node-defied) ⚔ | ask「더 들을 것 없어요. 여기서 당신을 막을 거예요…」 | 깃발 켬: [`vesperon_defied`](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied)<br>깃발 켬: [`garden_awake`](../10_World_State_and_Flags/flags_ghij.md#garden_awake)<br>깃발 켬: [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal)<br>**전투 시작/적대**: 세력 `garden_keepers` |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 토르방 하르크 | `bargain_for_torvan` | …대답 안 했다. 대답 안 한 거다. | `data/dialogues/garden_vesperon.json:507` |
| 이세른 몰라스 | `knows_vesperon_goal` 그리고 꺼짐(`isern_memory_restored`) | 그의 논리에는 오차가 없어요. 그게 문제예요. 전제가 틀렸는데 계산이 정확하면, 틀린 답이 아주 정확하게 나오거든요. | `data/dialogues/garden_vesperon.json:517` |
| 이세른 몰라스 | `knows_vesperon_goal` 그리고 `isern_memory_restored` | 그 사람 논리에는 오차가 없어. 옛날의 내 논리가 그랬지. 전제가 틀리면 계산은 정확할수록 나빠. | `data/dialogues/garden_vesperon.json:517` |
| 브루나 오스케 | `knows_vesperon_goal` | 세금이라니요. 장례 사제 앞에서 할 말이 따로 있지, 삽자루로 확. …근데요, 나도 그렇게 생각한 적 있어요. 비 오는 날 셋을 묻고 나서. | `data/dialogues/garden_vesperon.json:518` |
| 티스 마르로우 | `vesperon_met` | 저 할아버지, 바가지를 하나도 안 씌웠어. 거짓말도 안 하고. 나 그런 장사꾼 처음 봐. 소름 끼쳐. | `data/dialogues/garden_vesperon.json:528` |
| 레오닉 바르탄 | `vesperon_met` | 예의 바른 분이셨습니다. 제 아버지보다도요. 그래서 자리에서 일어날 때를 놓칠 뻔했습니다. | `data/dialogues/garden_vesperon.json:538` |
| 이렌 콜 | `bargain_for_iren` | (무릎을 꿇은 채 일어나지 않는다.) | `data/dialogues/garden_vesperon.json:548` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vesperon_met`](../10_World_State_and_Flags/flags_stuv.md#vesperon_met) | 대화 [camp_isern_act2/greet](../04_Dialogue_Database/camp_isern_act2.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 met |
| [`vesperon_sincere`](../10_World_State_and_Flags/flags_stuv.md#vesperon_sincere) | 이 대화 안에서만 쓰임 |
| [`knows_vesperon_goal`](../10_World_State_and_Flags/flags_klmn.md#knows_vesperon_goal) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 goal |
| [`vesperon_heard_out`](../10_World_State_and_Flags/flags_stuv.md#vesperon_heard_out) | 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 3 — 선택지 조건<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 heard |
| [`vesperon_bargained`](../10_World_State_and_Flags/flags_stuv.md#vesperon_bargained) | 퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 bargained |
| [`bargain_for_torvan`](../10_World_State_and_Flags/flags_abc.md#bargain_for_torvan) | 대화 [torvan_gate/greet](../04_Dialogue_Database/torvan_gate.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 4 — 선택지 조건 |
| [`bargain_for_isern`](../10_World_State_and_Flags/flags_abc.md#bargain_for_isern) | 대화 [isern_maren/isern](../04_Dialogue_Database/isern_maren.md#node-isern) 선택지 4 — 선택지 조건 |
| [`bargain_for_iren`](../10_World_State_and_Flags/flags_abc.md#bargain_for_iren) | 대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [vesperon_last/q1](../04_Dialogue_Database/vesperon_last.md#node-q1) 선택지 5 — 선택지 조건 |
| [`vesperon_defied`](../10_World_State_and_Flags/flags_stuv.md#vesperon_defied) | 대화 [vesperon_last/greet](../04_Dialogue_Database/vesperon_last.md#node-greet) 선택지 3 — 선택지 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `vesperon` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>퀘스트 [정원의 노인](../05_Quest_Database/mq_dream_garden.md) — 퀘스트 단계 defied |
| [`garden_awake`](../10_World_State_and_Flags/flags_ghij.md#garden_awake) | [호박 정원](../02_World_and_Maps/amber_garden.md)의 [왕비의 석상](../03_NPC_Database/keeper_lisea.md)(`keeper_lisea`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [첫째의 석상](../03_NPC_Database/keeper_first.md)(`keeper_first`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [둘째의 석상](../03_NPC_Database/keeper_second.md)(`keeper_second`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [셋째의 석상](../03_NPC_Database/keeper_third.md)(`keeper_third`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [손자의 석상](../03_NPC_Database/keeper_grandson.md)(`keeper_grandson`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md)의 [스승의 석상](../03_NPC_Database/keeper_teacher.md)(`keeper_teacher`) — 인물·적 등장 조건<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_lisea` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_first` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_second` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_third` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_grandson` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 장면 인물 `statue_teacher` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 살펴보기 왕비의 석상 `base_lisea` — 살펴보기 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 살펴보기 첫째의 석상 `base_first` — 살펴보기 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 살펴보기 둘째의 석상 `base_second` — 살펴보기 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 살펴보기 셋째의 석상 `base_third` — 살펴보기 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 살펴보기 손자의 석상 `base_grandson` — 살펴보기 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 살펴보기 스승의 석상 `base_teacher` — 살펴보기 조건(꺼져 있어야 함)<br>[호박 정원](../02_World_and_Maps/amber_garden.md) 화면 `mood5` — 빛과 색이 바뀜 |
