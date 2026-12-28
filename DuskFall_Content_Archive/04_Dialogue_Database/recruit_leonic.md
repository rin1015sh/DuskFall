# recruit_leonic — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 23 · 선택지 43(조건 17, 판정 1) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 43/43 실행, 줄거리 시뮬레이션이 노드 16/23 방문 |
| 원본 | `data/dialogues/recruit_leonic.json` |
| 기획 메모(원본 note_ko) | [1-15] 바르탄 피난민 캠프의 레오닉. 낙인 공유로 먼저 다가오지만 같이 가자는 말은 사양한다(leonic_asked — 아버지를 의심하지 못한다). 여는 길: 비밀(leonic_secret_kept) + 피난민 명단(camp_roll_seen) / 장부(tithe_ledger_found) / 헌납의 밤 뒤(맞섬·남음·비밀을 말함 leonic_secret_told·호송). 마음이 상했으면 cold. 그림자 떡밥(점등인 계약). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [레오닉 바르탄](../03_NPC_Database/leonic.md)에게 말 걸기(칸 71,92) | 꺼짐(`leonic_recruited`) | `data/maps/vartan_march.json:590` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `leonic_defied_father` | [after_defied](#node-after_defied) | `data/dialogues/recruit_leonic.json:8` |
| 2 | `leonic_stood_by_father` | [after_stood](#node-after_stood) | `data/dialogues/recruit_leonic.json:8` |
| 3 | `act1_refugees_given` | [after_given](#node-after_given) | `data/dialogues/recruit_leonic.json:8` |
| 4 | (`act1_refugees_saved` 또는 `act1_odric_blackmailed`) | [after_saved](#node-after_saved) | `data/dialogues/recruit_leonic.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_leonic.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" leonic_defied_father "| n16
  S -->|" leonic_stood_by_father "| n17
  S -->|" act1_refugees_given "| n20
  S -->|"( act1_refugees_saved  또는  act1_odric_bl…"| n18
  n0["greet<br/>한 아가씨가 당신의 손등을 보고 다가옵니…<br/>⚑leonic_met"]
  n1["mark<br/>레오닉이 장갑을 벗자 손등에 반원이 드러…"]
  n2["shadow<br/>레오닉의 웃음이 그대로 굳습니다. 「빛 …<br/>⚑leonic_pact_glimpsed"]
  n3["kept<br/>레오닉은 대답하지 않고 모자를 벗어 들었…<br/>⚑leonic_secret_kept"]
  n4["camp<br/>「잿개울 쪽에서 오신 분들입니다. 아버지…"]
  n5["ask<br/>레오닉이 자기 말고 누가 또 있나 싶었는…<br/>⚑leonic_asked"]
  n6["rumor<br/>「들었습니다. 듣지 않기로 하였고요.」 …"]
  n7["roll<br/>레오닉이 명단을 들고 점을 하나씩 짚어 …"]
  n8["not_yet<br/>「아버지께요.」 레오닉이 명단을 도로 내…<br/>⚑leonic_pressed"]
  n9["ledger<br/>레오닉은 선 채로 장부를 읽습니다. 넷째…<br/>⚑leonic_read_ledger"]
  n10(["join<br/>레오닉이 명단을 접어 품에 넣습니다. 「…<br/>⚑leonic_recruited<br/>＋동료"])
  class n10 fin
  n11(["join_ask<br/>「예. 여쭙겠습니다.」 레오닉이 장부를 …<br/>⚑leonic_recruited<br/>＋동료"])
  class n11 fin
  n12(["join_after<br/>「이 집에서 제가 아는 일은, 제가 알아…<br/>⚑leonic_recruited<br/>＋동료"])
  class n12 fin
  n13["cold<br/>레오닉이 당신을 똑바로 봅니다. 예의 바…"]
  n14(["join_cold<br/>「…그 일이라면, 해 본 적은 없지만 배…<br/>⚑leonic_recruited<br/>＋동료"])
  class n14 fin
  n15(["turned<br/>「솔직하게 말씀해 주셔서 감사합니다. 아…"])
  class n15 fin
  n16["after_defied<br/>레오닉이 캠프 한가운데 모자를 들고 서 …"]
  n17["after_stood<br/>레오닉이 명단에서 점 찍힌 이름을 하나씩…"]
  n18["after_saved<br/>레오닉이 피난민들 사이에 서 있습니다. …<br/>⚑leonic_met"]
  n19["told<br/>「…아버지께서 그렇게 놀라신 것은 처음 …"]
  n20["after_given<br/>레오닉은 빈 천막들 앞에 서 있습니다. …<br/>⚑leonic_met"]
  n21(["blame<br/>「예. 그러니 그것은 아버지께 여쭙겠습니…"])
  class n21 fin
  n22(["leave<br/>「살펴 가십시오. 밤길이 어두울 테니… …"])
  class n22 fin
  n0 -->|"1. 같은 거라니요? 이 손등 말이에요…"| n1
  n0 -->|"🔒2. 그림자가 늦게 움직이네요. 당신 …"| n2
  n0 -->|"3. 이 캠프는 뭐예요? 영주님이 만든…"| n4
  n0 -->|"🔒4. 같이 다닐래요? 손등 얘기할 사람…"| n5
  n0 -->|"🔒5. 피난민 명단에 점이 찍힌 이름이 …"| n7
  n0 -->|"🔒6. 당신 아버지 장부예요. 읽어 볼래…"| n9
  n0 -->|"7. 인사는 다음에 제대로 할게요."| n22
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"🔒1. 아무한테도 말 안 할게요. 아버지…"| n3
  n2 -->|"2. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. 아버지가 숨기는 게 있다는 소문은…"| n6
  n5 -->|"2. (다른 걸 묻는다)"| n0
  n6 -->|"1. 그럼 볼 만한 걸 찾아올게요."| n22
  n6 -->|"2. (다른 걸 묻는다)"| n0
  n7 -->|"🔒1. 직접 확인해 봐요. 아무한테도 말…"| n10
  n7 -->|"🔒2. 성공: 서기 말고, 당신 눈으로 본 걸 …  설득 매력 DC 14 "| n10
  n7 -.->|"🔒2. 실패: 서기 말고, 당신 눈으로 본 걸 …"| n8
  n7 -->|"3. 아버지한테 물어보면 되겠네요."| n8
  n7 -->|"4. (다른 걸 묻는다)"| n0
  n8 -->|"1. (다른 걸 묻는다)"| n0
  n9 -->|"🔒1. 아버지한테 직접 물어봐요. 우리가…"| n11
  n9 -->|"🔒2. 이제 어떻게 할래요?"| n12
  n9 -->|"🔒3. 이걸 왜 우리가 갖고 있는지는 안…"| n13
  n9 -->|"4. 혼자 읽게 둘게요."| n22
  n13 -->|"1. 내가 또 그런 짓을 하려고 하면,…"| n14
  n13 -->|"2. 쓸모가 있으니까요."| n15
  n13 -->|"3. 대답할 말이 없네요."| n22
  n16 -->|"1. 그럼 우리랑 가요."| n12
  n16 -->|"2. 좀 쉬어요. 다시 올게요."| n22
  n17 -->|"🔒1. 같이 가요. 잊어버리면 내가 말해…"| n12
  n17 -->|"🔒2. 같이 가요."| n13
  n17 -->|"3. 이천 명은 살았잖아요. 그렇게 생…"| n22
  n18 -->|"🔒1. 그림자 얘기는 내가 했어요. 줄을…"| n19
  n18 -->|"🔒2. 장부예요. 11년 치가 다 적혀 …"| n9
  n18 -->|"🔒3. 당신 아버지가 해마다 보낸 거예요…"| n12
  n18 -->|"🔒4. 당신 아버지가 해마다 보낸 거예요…"| n13
  n18 -->|"5. (인사하고 물러난다)"| n22
  n19 -->|"1. 맞아요. 물어봤어야 했어요."| n14
  n19 -->|"2. 물어봤으면 못 했을 거예요."| n22
  n20 -->|"🔒1. 장부예요. 11년 치가 다 적혀 …"| n9
  n20 -->|"2. 알고 했어요. 이백 받았고요."| n13
  n20 -->|"3. 당신 아버지가 시킨 일이에요."| n21
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_leonic.json:10` · 화자 레오닉 바르탄

> 한 아가씨가 당신의 손등을 보고 다가옵니다. 모자를 들어 인사하려다가, 뿔이 보일까 봐 얼른 도로 눌러씁니다. 「같은 걸 지니셨군요. 레오닉 바르탄이라고 합니다. 이 영지를 맡고 계신 분의… [whisper]둘째 딸이고요.[/whisper] 예의상 먼저 말씀드리자면, 후계자는 아닙니다.」

조건부 대사 — `leonic_asked`일 때 위 글 대신:

> 레오닉이 모자챙을 잡고 고개를 숙입니다. 「다시 뵙는군요. 캠프의 잠자리는 세 번 살폈습니다. 불편하신 분이 안 계시다고들 하시는데, [whisper]다들 저를 보시면 그렇게 대답하십니다.[/whisper]」

자동 판정(숨은 굴림) 감지 DC 13 성공 → 태그 [`leonic_shadow_lag`](../10_World_State_and_Flags/flags_klmn.md#leonic_shadow_lag), 덧붙는 글:

> 레오닉이 고개를 숙일 때 당신은 이상한 것을 봅니다. 발밑의 그림자가 반 박자 늦게 고개를 숙입니다.

도착 효과: 깃발 켬: [`leonic_met`](../10_World_State_and_Flags/flags_klmn.md#leonic_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같은 거라니요? 이 손등 말이에요? | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 그림자가 늦게 움직이네요. 당신 것만. | `leonic_shadow_lag` | → [shadow](#node-shadow) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 이 캠프는 뭐예요? 영주님이 만든 거예요? | — | → [camp](#node-camp) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 4 | 같이 다닐래요? 손등 얘기할 사람도 필요하잖아요. | 꺼짐(`leonic_asked`) | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 5 | 피난민 명단에 점이 찍힌 이름이 있어요. 세어 보니 일흔이에요. | `camp_roll_seen` | → [roll](#node-roll) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `15` |
| 6 | 당신 아버지 장부예요. 읽어 볼래요? | `tithe_ledger_found` | → [ledger](#node-ledger) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 인사는 다음에 제대로 할게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight, solo) · 엔진 실행 | `17` |

### node mark

`data/dialogues/recruit_leonic.json:19` · 화자 레오닉 바르탄

> 레오닉이 장갑을 벗자 손등에 [gold]반원[/gold]이 드러납니다. 「어젯밤에 생겼습니다. 아버지께는 아직 말씀드리지 못했습니다. 말씀드리면 아마 걱정하실 테고, 걱정하시면 또 여러 가지를 살피셔야 할 테니까요. [whisper]…예. 걱정하시겠지요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `20` |

### node shadow

`data/dialogues/recruit_leonic.json:22` · 화자 레오닉 바르탄

> 레오닉의 웃음이 그대로 굳습니다. 「[wary]빛 때문입니다. 이 지방의 빛은 어디서나 조금씩 이상하니까요.[/wary]」 모자를 고쳐 쓰는데, 시간을 벌려는 듯 손이 느립니다. 「[sad][tremble]…그렇다고 해 주시겠습니까.[/tremble] 부탁드립니다.[/sad]」

도착 효과: 깃발 켬: [`leonic_pact_glimpsed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_glimpsed)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아무한테도 말 안 할게요. 아버지한테도요. | 꺼짐(`leonic_secret_kept`) | → [kept](#node-kept) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `23` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `24` |

### node kept

`data/dialogues/recruit_leonic.json:26` · 화자 레오닉 바르탄

> 레오닉은 대답하지 않고 모자를 벗어 들었다가, 뿔이 드러난 것을 뒤늦게 알고 도로 씁니다. 「…감사합니다. 저를 보신 분들은 대개 모자부터 말씀하십니다. 그림자를 먼저 보신 분은 처음입니다. [whisper]그리고 말씀하지 않겠다고 하신 분도요.[/whisper]」

도착 효과: 깃발 켬: [`leonic_secret_kept`](../10_World_State_and_Flags/flags_klmn.md#leonic_secret_kept) / 동료 관계(본 일의 표식): 정직(`honesty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `27` |

### node camp

`data/dialogues/recruit_leonic.json:29` · 화자 레오닉 바르탄

> 「[sad]잿개울 쪽에서 오신 분들입니다. 아버지께서 먹을 것과 잠자리를 내주고 계시지요. 엄격하다는 말씀은 많이 듣는 분입니다만, 그래도 이 영지를 지켜 내신 분입니다. 그건… 사실입니다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `30` |

### node ask

`data/dialogues/recruit_leonic.json:32` · 화자 레오닉 바르탄

> 레오닉이 자기 말고 누가 또 있나 싶었는지 뒤를 돌아봅니다. 뒤에는 다른 사람이 없습니다. 「[surprise]저와 말씀입니까?[/surprise] …과분한 말씀입니다만, 사양하겠습니다. 캠프를 맡은 몸이고, 아버지께 여쭙지 않고 영지를 나선 적이 없습니다. 이 명단에 계신 분들이 모두 편히 쉬시는 것을 볼 때까지는요.」 그러면서 옆 탁자의 [b]명단[/b]을 반듯하게 맞춰 놓습니다.

도착 효과: 깃발 켬: [`leonic_asked`](../10_World_State_and_Flags/flags_klmn.md#leonic_asked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아버지가 숨기는 게 있다는 소문은 들었어요? | — | → [rumor](#node-rumor) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `33` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `34` |

### node rumor

`data/dialogues/recruit_leonic.json:36` · 화자 레오닉 바르탄

> 「들었습니다. 듣지 않기로 하였고요.」 레오닉의 목소리는 여전히 공손한데, 장갑 낀 손이 탁자 모서리를 꽉 쥐고 있습니다. 「아버지는 엄격하신 분입니다. 엄격한 분에게는 그런 말이 붙기 마련이지요. 근거를 보기 전에는 믿지 않는 것이 자식의 도리입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 볼 만한 걸 찾아올게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `37` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `38` |

### node roll

`data/dialogues/recruit_leonic.json:40` · 화자 레오닉 바르탄

> 레오닉이 명단을 들고 점을 하나씩 짚어 갑니다. 스물쯤에서 손가락이 느려집니다. 「[wary]…의원이 다녀가며 표시한 것이라고 서기가 그랬습니다. 편찮으신 분들일 겁니다. 그런데 이분은 어제 저와 장작을 패셨는데요.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 직접 확인해 봐요. 아무한테도 말 안 할 테니까. | `leonic_secret_kept` 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_walk)* · 엔진 실행 | `41` |
| 2 | 서기 말고, 당신 눈으로 본 걸 믿어 봐요. | 꺼짐(`leonic_secret_kept`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) 그리고 꺼짐(`leonic_pressed`)<br>🎲 설득(매력) DC 14 | 성공 → [join](#node-join)<br>실패 → [not_yet](#node-not_yet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_walk)* · 엔진 실행 | `42` |
| 3 | 아버지한테 물어보면 되겠네요. | — | → [not_yet](#node-not_yet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_walk)* · 엔진 실행 | `43` |
| 4 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `44` |

### node not_yet

`data/dialogues/recruit_leonic.json:46` · 화자 레오닉 바르탄

> 「아버지께요.」 레오닉이 명단을 도로 내려놓습니다. 모서리가 탁자와 나란해질 때까지 두 번 고쳐 놓습니다. 「…여쭙겠습니다. 오늘은 바쁘시고, 내일은 더 바쁘시겠지만요. [sad]무엇이라고 적힌 것이라도 있다면, 제가 여쭙기가 조금은 쉽겠습니다.[/sad]」

도착 효과: 깃발 켬: [`leonic_pressed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pressed)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, dead, fight, king, leave, seat, talk, x_erase, x_walk) · 엔진 실행 | `47` |

### node ledger

`data/dialogues/recruit_leonic.json:49` · 화자 레오닉 바르탄

> 레오닉은 선 채로 장부를 읽습니다. 넷째 해, 다섯째 해, 한 장씩 넘기다가 마지막 줄에서 멈춥니다. 「[tremble]…‘레오닉에게는 말하지 말 것.’[/tremble]」 장부를 덮고, 모자를 바로 쓰고, 다시 폅니다. 줄은 그대로 있습니다. 「[sad]잠자리를 세 번 살폈습니다. 한 분도 불편하시지 않게. [slow]…보내실 분들이라서, 깨끗한 데서 재우신 거군요.[/slow][/sad]」

도착 효과: 깃발 켬: [`leonic_read_ledger`](../10_World_State_and_Flags/flags_klmn.md#leonic_read_ledger) / 동료 관계(본 일의 표식): 정직(`honesty`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아버지한테 직접 물어봐요. 우리가 옆에 있을게요. | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) | → [join_ask](#node-join_ask) | 구현 완료 — 엔진 실행 | `50` |
| 2 | 이제 어떻게 할래요? | (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) | → [join_after](#node-join_after) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `51` |
| 3 | 이걸 왜 우리가 갖고 있는지는 안 물어봐요? | [마음이 상함(호감 0 미만): leonic] | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `52` |
| 4 | 혼자 읽게 둘게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `53` |

### node join

`data/dialogues/recruit_leonic.json:55` · 화자 레오닉 바르탄 · **대화 끝**

> 레오닉이 명단을 접어 품에 넣습니다. 「…아버지의 서재에 장부가 있습니다. 중요한 것은 늘 거기 두십니다. 제가 함께 가면 경비도 막지 않을 겁니다. [slow]영지 안에서만입니다.[/slow] 아무것도 없으면, 그때는 여러분께서 제 아버지께 사과해 주셔야 합니다.」

도착 효과: 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) / 동료 영입: 레오닉 바르탄

### node join_ask

`data/dialogues/recruit_leonic.json:56` · 화자 레오닉 바르탄 · **대화 끝**

> 「[stern]예. 여쭙겠습니다.[/stern]」 레오닉이 장부를 두 손으로 돌려줍니다. 「이것은 여러분이 갖고 계십시오. 제가 들고 있으면, 여쭙기 전에 태울지도 모르겠습니다. [whisper]저는 그런 자식이었습니다. 지금까지는요.[/whisper]」

도착 효과: 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) / 동료 영입: 레오닉 바르탄

### node join_after

`data/dialogues/recruit_leonic.json:57` · 화자 레오닉 바르탄 · **대화 끝**

> 「이 집에서 제가 아는 일은, 제가 알아도 되는 일뿐이었군요.」 레오닉은 캠프를 한 번 둘러보고 장갑을 고쳐 낍니다. 「경계 안에는 다른 답이 있을지도 모르겠습니다. 따라가겠습니다. 이번에는 아무께도 여쭙지 않고요. …[whisper]죄송합니다, 방금 여러분께 여쭌 것이 되었습니다.[/whisper]」

도착 효과: 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) / 동료 영입: 레오닉 바르탄

### node cold

`data/dialogues/recruit_leonic.json:58` · 화자 레오닉 바르탄

> 레오닉이 당신을 똑바로 봅니다. 예의 바른 얼굴인데 웃음은 없습니다. 「여러분이 하신 일은 들었습니다. 저는 지금 사람을 잘못 보는 데 자신이 있는 처지라, 두 번 여쭙겠습니다. [stern]왜 저를 데려가려 하십니까.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 또 그런 짓을 하려고 하면, 말해 줄 사람이 필요해서요. | — | → [join_cold](#node-join_cold) | 구현 완료 — 엔진 실행 | `59` |
| 2 | 쓸모가 있으니까요. | — | → [turned](#node-turned) | 구현 완료 — 엔진 실행 | `60` |
| 3 | 대답할 말이 없네요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `61` |

### node join_cold

`data/dialogues/recruit_leonic.json:63` · 화자 레오닉 바르탄 · **대화 끝**

> 「…그 일이라면, 해 본 적은 없지만 배우겠습니다.」 레오닉이 따라나섭니다. 나란히 걷지는 않습니다. 그림자도 한 걸음 떨어져서 따라옵니다.

도착 효과: 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) / 동료 영입: 레오닉 바르탄

### node turned

`data/dialogues/recruit_leonic.json:64` · 화자 레오닉 바르탄 · **대화 끝**

> 「솔직하게 말씀해 주셔서 감사합니다. 아버지께서도 저를 그렇게 보셨을 것 같군요.」 레오닉은 모자를 들어 인사하고 돌아섭니다. 뿔이 보이는데도 신경 쓰지 않습니다.

### node after_defied

`data/dialogues/recruit_leonic.json:65` · 화자 레오닉 바르탄

> 레오닉이 캠프 한가운데 모자를 들고 서 있습니다. 지나가는 사람들이 그 뿔을 보고, 고개를 숙이고, 그냥 지나갑니다. 「[surprise]…아무도 웃지 않으시네요.[/surprise] 집에는 못 돌아가겠습니다. 돌아가도, 제가 앉던 자리가 어디인지 모르겠고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 우리랑 가요. | — | → [join_after](#node-join_after) | 구현 완료 — 엔진 실행 | `66` |
| 2 | 좀 쉬어요. 다시 올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `67` |

### node after_stood

`data/dialogues/recruit_leonic.json:69` · 화자 레오닉 바르탄

> 레오닉이 명단에서 점 찍힌 이름을 하나씩 소리 내지 않고 읽고 있습니다. 당신을 보고도 끝까지 읽습니다. 「[sad]…아버지 편에 섰습니다. 말씀대로 들어가 있었고요. 그런데 잠이 오지 않습니다. 예순아홉째 이름을 자꾸 잊어버립니다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 가요. 잊어버리면 내가 말해 줄게요. | 꺼짐([마음이 상함(호감 0 미만): leonic]) | → [join_after](#node-join_after) | 구현 완료 — 엔진 실행 | `70` |
| 2 | 같이 가요. | [마음이 상함(호감 0 미만): leonic] | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `71` |
| 3 | 이천 명은 살았잖아요. 그렇게 생각해요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `72` |

### node after_saved

`data/dialogues/recruit_leonic.json:74` · 화자 레오닉 바르탄

> 레오닉이 피난민들 사이에 서 있습니다. 누가 밤새 있었던 일을 이야기해 주었습니다. 그런데 아무도 그 앞에서는 영주의 이름을 말하지 않습니다. 「[sad]다들 저를 보시면 말씀을 멈추십니다. 그러니 여러분께 여쭙겠습니다. [tremble]아버지께서, 보내신 것이었습니까. 해마다.[/tremble][/sad]」

조건부 대사 — 꺼짐(`leonic_met`)일 때 위 글 대신:

> 큰 모자를 눌러쓴 젊은 귀족이 다가옵니다. 손등에 당신과 같은 반원이 있습니다. 「레오닉 바르탄입니다. 이 영지를 맡고 계신 분의 둘째 딸이고요. 처음 뵙는 분께 여쭐 일은 아닙니다만, 다른 분들은 저를 보면 말씀을 멈추십니다. [tremble]아버지께서, 보내신 것이었습니까. 해마다.[/tremble]」

도착 효과: 깃발 켬: [`leonic_met`](../10_World_State_and_Flags/flags_klmn.md#leonic_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그림자 얘기는 내가 했어요. 줄을 풀려고요. 미안해요. | `leonic_secret_told` | → [told](#node-told) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `75` |
| 2 | 장부예요. 11년 치가 다 적혀 있어요. | `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`) | → [ledger](#node-ledger) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `76` |
| 3 | 당신 아버지가 해마다 보낸 거예요. 이제 어떻게 할래요? | 꺼짐(`leonic_secret_told`) 그리고 꺼짐([마음이 상함(호감 0 미만): leonic]) | → [join_after](#node-join_after) | 구현 완료 — 엔진 실행 | `77` |
| 4 | 당신 아버지가 해마다 보낸 거예요. 이제 어떻게 할래요? | 꺼짐(`leonic_secret_told`) 그리고 [마음이 상함(호감 0 미만): leonic] | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `78` |
| 5 | (인사하고 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `79` |

### node told

`data/dialogues/recruit_leonic.json:81` · 화자 레오닉 바르탄

> 「…아버지께서 그렇게 놀라신 것은 처음 보았다고, 경비병이 전해 주었습니다.」 레오닉이 모자챙을 만지다가 손을 내립니다. 「[sad]일흔 분이 무사하십니다. 그러니 원망하는 것은 옳지 않겠지요. 그래도 여러분은 제게 여쭙지 않으셨습니다. [slow]제 것이었는데요.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맞아요. 물어봤어야 했어요. | — | → [join_cold](#node-join_cold) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `82` |
| 2 | 물어봤으면 못 했을 거예요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `83` |

### node after_given

`data/dialogues/recruit_leonic.json:85` · 화자 레오닉 바르탄

> 레오닉은 빈 천막들 앞에 서 있습니다. 이불이 하나같이 반듯하게 개켜져 있습니다. 「[sad]호송대 앞에 계신 것을 보았습니다. 다들 편히 쉬러 가신다고 들었습니다만… 아무도 이불을 가져가지 않으셨더군요.[/sad]」

도착 효과: 깃발 켬: [`leonic_met`](../10_World_State_and_Flags/flags_klmn.md#leonic_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장부예요. 11년 치가 다 적혀 있어요. | `tithe_ledger_found` 그리고 꺼짐(`leonic_read_ledger`) | → [ledger](#node-ledger) | 구현 완료 — 엔진 실행 | `86` |
| 2 | 알고 했어요. 이백 받았고요. | — | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `87` |
| 3 | 당신 아버지가 시킨 일이에요. | — | → [blame](#node-blame) | 구현 완료 — 엔진 실행 | `88` |

### node blame

`data/dialogues/recruit_leonic.json:90` · 화자 레오닉 바르탄 · **대화 끝**

> 「예. 그러니 그것은 아버지께 여쭙겠습니다.」 레오닉이 이불 한 장을 들어 다시 갭니다. 이미 반듯한 이불입니다. 「여러분께는 여러분이 하신 일을 여쭈었습니다.」

### node leave

`data/dialogues/recruit_leonic.json:91` · 화자 레오닉 바르탄 · **대화 끝**

> 「살펴 가십시오. 밤길이 어두울 테니… 아, 밤이 없지요. 그래도 살펴 가십시오.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「피난민 명단에 점이 찍힌 이름이 있어요. 세어 …」 → roll「직접 확인해 봐요. 아무한테도 말 안 할 테니까…」 | 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited)<br>동료 영입: 레오닉 바르탄 |
| [join_ask](#node-join_ask) | after_saved「장부예요. 11년 치가 다 적혀 있어요.」 → ledger「아버지한테 직접 물어봐요. 우리가 옆에 있을게요…」 | 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited)<br>동료 영입: 레오닉 바르탄 |
| [join_after](#node-join_after) | after_defied「그럼 우리랑 가요.」 | 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited)<br>동료 영입: 레오닉 바르탄 |
| [join_cold](#node-join_cold) | after_stood「같이 가요.」 → cold「내가 또 그런 짓을 하려고 하면, 말해 줄 사람…」 | 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited)<br>동료 영입: 레오닉 바르탄 |
| [turned](#node-turned) | after_stood「같이 가요.」 → cold「쓸모가 있으니까요.」 | 변화 없음 |
| [blame](#node-blame) | after_given「당신 아버지가 시킨 일이에요.」 | 변화 없음 |
| [leave](#node-leave) | after_defied「좀 쉬어요. 다시 올게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_met`](../10_World_State_and_Flags/flags_klmn.md#leonic_met) | 이 대화 안에서만 쓰임 |
| [`leonic_shadow_lag`](../10_World_State_and_Flags/flags_klmn.md#leonic_shadow_lag) | 이 대화 안에서만 쓰임 |
| [`leonic_pact_glimpsed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_glimpsed) | 대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 4 — 선택지 조건<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 shadow |
| [`leonic_secret_kept`](../10_World_State_and_Flags/flags_klmn.md#leonic_secret_kept) | 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 secret |
| [`leonic_asked`](../10_World_State_and_Flags/flags_klmn.md#leonic_asked) | 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 5 — 선택지 조건<br>퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 시작 |
| [`leonic_pressed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pressed) | 이 대화 안에서만 쓰임 |
| [`leonic_read_ledger`](../10_World_State_and_Flags/flags_klmn.md#leonic_read_ledger) | 퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 ledger |
| [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) | 대화 [tithe_night/greet](../04_Dialogue_Database/tithe_night.md#node-greet) 선택지 5 — 선택지 조건(꺼져 있어야 함)<br>대화 [tithe_night/decide](../04_Dialogue_Database/tithe_night.md#node-decide) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [레오닉 바르탄](../03_NPC_Database/leonic.md)(`leonic`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [점 찍힌 이름](../05_Quest_Database/leonic_roll.md) — 퀘스트 단계 joined (완료)<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 시작<br>에필로그 `leonic` — 에필로그 묶음 leonic |
