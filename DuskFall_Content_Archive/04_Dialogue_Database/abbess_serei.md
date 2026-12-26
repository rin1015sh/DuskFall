# abbess_serei — 원장 세레이 담

| 항목 | 내용 |
|---|---|
| 화자 | 원장 세레이 담 / Abbess Serei Dahm |
| 인물 | [원장 세레이 담](../03_NPC_Database/serei.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 24 · 선택지 35(조건 13, 판정 5) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 35/35 실행, 줄거리 시뮬레이션이 노드 9/24 방문 |
| 원본 | `data/dialogues/abbess_serei.json` |
| 기획 메모(원본 note_ko) | [2-04]·[2-05] 저녁의 집 본원 원장 세레이 담. 치료의 정체(진실 7·반전 1)와 지하 쉼터 — B2-1(해방·보호·차지). 원장실에서 시작(greet) → '쉼터를 보고 싶어요'면 함께 내려감(serei_went_down — 쉼터 스폰으로 바뀜, 다음 대화는 shelter에서). 쉼터 명부(shelter_ledger_taken)면 [위협] DC 15. 등불이 먼저 깨졌으면 lamp_broken. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)에게 말 걸기(칸 113,66) | 꺼짐(`serei_went_down`) 그리고 꺼짐(`dead_serei`) | `data/maps/house_of_evening.json:412` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)에게 말 걸기(칸 82,34) | `serei_went_down` 그리고 꺼짐(`dead_serei`) | `data/maps/house_of_evening.json:423` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`house_kept_freed` 또는 `house_protected` 또는 `house_seized`) | [after](#node-after) | `data/dialogues/abbess_serei.json:8` |
| 2 | `evening_lamp_broken` | [lamp_broken](#node-lamp_broken) | `data/dialogues/abbess_serei.json:8` |
| 3 | `serei_went_down` | [shelter](#node-shelter) | `data/dialogues/abbess_serei.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/abbess_serei.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( house_kept_freed  또는  house_protected …"| n20
  S -->|" evening_lamp_broken "| n19
  S -->|" serei_went_down "| n7
  n0["greet<br/>원장의 눈길이 당신의 손등에 잠깐 닿았다…"]
  n1["believes<br/>원장은 촛대에 굳은 촛농을 손톱으로 천천…"]
  n2["cure<br/>「많이 욱신거리죠? 그 표식을 쉬게 해 …"]
  n3["called<br/>「못 들으셨어요? 반쪽 해를 지닌 분들은…<br/>⚑house_truth_seen"]
  n4["iren<br/>원장이 이렌을 보자마자 끌어안고, 아이를…"]
  n5["priest<br/>「스무 해요. 종을 닦던 손이죠. 어느 …"]
  n6["bruna<br/>원장이 브루나의 손을 두 손으로 감싸 쥡…<br/>⚑serei_met_bruna"]
  n7["shelter<br/>지하에는 굳은 사람들이 줄지어 서 있습니…<br/>⚑house_truth_seen"]
  n8["fading<br/>원장은 앞줄 노인의 소매를 펴 주면서 차…"]
  n9["given_line<br/>바르탄에서 온 일흔 명이 여기 서 있습니…"]
  n10["goblins_line<br/>줄 끝에는 니브 할매가 새끼들 앞을 막고…<br/>⚑found_greyears_frozen"]
  n11["refuse<br/>「걱정하시는 마음은 알아요. 그런데 지금…"]
  n12(["freed_peace<br/>세레이는 앞줄의 투명한 얼굴들을 하나씩 …<br/>⚑house_kept_freed<br/>☮ 평화"])
  class n12 fin
  n13(["freed_fight<br/>등불이 깨지자 줄마다 기침이 터져 나옵니…<br/>⚑evening_lamp_broken<br/>⚑house_kept_freed(전투 뒤)<br/>⚔ 전투"])
  class n13 fight
  n14(["protected<br/>「고마워요. 이분들도 고마워하실 거예요.…<br/>⚑house_protected<br/>☮ 평화"])
  class n14 fin
  n15(["seized<br/>세레이가 허리에 찬 열쇠 꾸러미를 풀어 …<br/>⚑house_seized<br/>☮ 평화"])
  class n15 fin
  n16(["seize_fight<br/>원장은 화를 내지 않습니다. 가까운 줄의…<br/>⚑house_seized(전투 뒤)<br/>⚔ 전투"])
  class n16 fight
  n17(["leave<br/>「그럼요. 저녁은 기다려요.」"])
  class n17 fin
  n18(["go_down<br/>세레이가 촛대를 들고 앞장섭니다. 한 단…<br/>⚑serei_went_down"])
  class n18 fin
  n19(["lamp_broken<br/>깨진 등불 아래에서 앞줄 사람들이 무릎을…<br/>⚑house_kept_freed(전투 뒤)<br/>⚔ 전투"])
  class n19 fight
  n20(["after<br/>「저녁은 기다려요. 당신이 정한 대로요.…"])
  class n20 fin
  n21["tl_prayer<br/>「그럼요. '올루네여, 오늘의 문을…'」…<br/>⚑tl_prayer_said<br/>⚑serei_forgot_prayer"]
  n22["tl_breath<br/>세레이는 그 말을 입속에서 몇 번 굴려 …<br/>⚑tl_breath_said"]
  n23["tl_monk<br/>세레이는 맨 앞줄 노인의 입가에 손을 대…<br/>⚑tl_monk_said<br/>⚑shelter_fading"]
  n0 -->|"🔒1. 치료를 받을 수 있다면서요."| n2
  n0 -->|"🔒2. 이렌 경을 데려왔어요."| n4
  n0 -->|"3. 올루네 사제였다고 들었어요."| n5
  n0 -->|"🔒4.  브루나  그 목소리, 저도 들었…"| n6
  n0 -->|"5. 쉼터를 보고 싶어요."| n18
  n0 -->|"🔒6. 그걸 다, 진심으로 믿으세요?"| n1
  n0 -->|"7. 나중에 올게요."| n17
  n0 -->|"🔒8. 종을 닦던 손이라면 저녁 기도의 …"| n21
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. 왕께서 부르신다고요?"| n3
  n2 -->|"2. (다른 걸 묻는다)"| n0
  n3 -->|"1. 쉼터를 보여 주세요."| n18
  n3 -->|"2. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"1. (다른 걸 묻는다)"| n0
  n7 -->|"🔒1. 앞줄 분들, 닳고 있어요. 보이잖…"| n8
  n7 -->|"🔒2. (바르탄에서 온 줄을 본다)"| n9
  n7 -->|"🔒3. (줄 끝의 작은 형체들을 본다)"| n10
  n7 -->|"4. 성공: 이 사람들을 놓아주세요.  설득 매력 DC 18 "| n12
  n7 -.->|"4. 실패: 이 사람들을 놓아주세요."| n11
  n7 -->|"🔒5. 성공: 부엌에서 삼백 명 자리에 빵 마흔…  설득 매력 DC 15 "| n12
  n7 -.->|"🔒5. 실패: 부엌에서 삼백 명 자리에 빵 마흔…"| n11
  n7 -->|"🔒6. (저녁 등불을 깬다)"| n13
  n7 -->|"7. 그대로 두세요. 대신 왕께 가는 …"| n14
  n7 -->|"8. 성공: 이제 이 집은 우리 거야. 수사들…  위협 매력 DC 18 "| n15
  n7 -.->|"8. 실패: 이제 이 집은 우리 거야. 수사들…"| n16
  n7 -->|"🔒9. 성공: (쉼터 명부를 펼친다) '수도로 …  위협 매력 DC 15 "| n15
  n7 -.->|"🔒9. 실패: (쉼터 명부를 펼친다) '수도로 …"| n16
  n7 -->|"10. 생각해 볼게요."| n17
  n7 -->|"🔒11. 성공: '닫아 주소서.' 마지막 말은 그…  종교 지능 DC 13 "| n22
  n7 -.->|"🔒11. 실패: '닫아 주소서.' 마지막 말은 그…"| n11
  n7 -->|"🔒12. 숨이 들어가기만 하고 안 나오네요…"| n23
  n8 -->|"1. 방금 놀라셨죠."| n7
  n9 -->|"1. (눈을 돌린다)"| n7
  n10 -->|"1. (사슬 자국을 본다)"| n7
  n11 -->|"1. 약속을 지킨 적은 있고요?"| n7
  n21 -->|"1. (기다려 준다)"| n0
  n22 -->|"1. 이제 닫아도 돼요."| n12
  n23 -->|"1. 언제부터요?"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/abbess_serei.json:10` · 화자 원장 세레이 담

> 원장의 눈길이 당신의 손등에 잠깐 닿았다가, 먼지투성이 신발로 내려갑니다. 「[smile]오셨군요, 축복받은 분들. 오렐 수사가 편지를 보냈어요. 많이 걸으셨지요. 발은 안 아프세요? 이제 쉬셔도 돼요.[/smile]」

자동 판정(숨은 굴림) 통찰 DC 15 성공 → 태그 [`serei_believes`](../10_World_State_and_Flags/flags_stuv.md#serei_believes), 덧붙는 글:

> 원장은 말이 막히는 데가 없는데, 외운 말처럼 들리지도 않습니다. 무엇을 물어도 기쁘게 답하는 걸 보면, 아무래도 정말로 믿고 있는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 치료를 받을 수 있다면서요. | `house_cure_offered` | → [cure](#node-cure) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 이렌 경을 데려왔어요. | `iren_recruited` | → [iren](#node-iren) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 올루네 사제였다고 들었어요. | — | → [priest](#node-priest) | 구현 완료 — 엔진 실행 | `13` |
| 4 | [브루나] 그 목소리, 저도 들었어요. | [동행: bruna] | → [bruna](#node-bruna) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 쉼터를 보고 싶어요. | — | → [go_down](#node-go_down) | 구현 완료 — 엔진 실행 | `15` |
| 6 | 그걸 다, 진심으로 믿으세요? | `serei_believes` | → [believes](#node-believes) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 나중에 올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |
| 8 | 종을 닦던 손이라면 저녁 기도의 마지막 구절도 아시겠네요. | ([직업: cleric] 또는 [배경: acolyte] 또는 [숙련: religion]) 그리고 꺼짐(`tl_prayer_said`) | → [tl_prayer](#node-tl_prayer) | 구현 완료 — 엔진 실행 | `18` |

### node believes

`data/dialogues/abbess_serei.json:20` · 화자 원장 세레이 담

> 원장은 촛대에 굳은 촛농을 손톱으로 천천히 떼어 내며 대답합니다. 「믿죠. 안 믿으면서 남의 이불을 덮어 줄 수 있나요? 당신은 무엇을 믿고 여기까지 걸어오셨어요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `21` |

### node cure

`data/dialogues/abbess_serei.json:23` · 화자 원장 세레이 담

> 「[smile]많이 욱신거리죠? 그 표식을 쉬게 해 드리는 거예요. 지하 쉼터에서 눈을 감고 계시면, 왕께서 부르실 때까지 아프지 않게 기다리실 수 있어요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왕께서 부르신다고요? | — | → [called](#node-called) | 구현 완료 — 엔진 실행 | `24` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `25` |

### node called

`data/dialogues/abbess_serei.json:27` · 화자 원장 세레이 담

> 「[smile]못 들으셨어요? 반쪽 해를 지닌 분들은 왕의 손님이에요. 마지막 저녁에 왕께서 지는 해를 붙잡으실 때, 그 손이 되어 주실 분들이요. 영광이지요. 저는 조금 부러운걸요.[/smile]」

도착 효과: 깃발 켬: [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쉼터를 보여 주세요. | — | → [go_down](#node-go_down) | 구현 완료 — 엔진 실행 | `28` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `29` |

### node iren

`data/dialogues/abbess_serei.json:31` · 화자 원장 세레이 담

> 원장이 이렌을 보자마자 끌어안고, 아이를 달래듯 등을 쓸어내립니다. 「[smile]이렌! 숨은 괜찮니? 밥은 먹었고? 밖에 너무 있었구나. 얼굴이 맑아졌네. …[slow]좋은 일이 아니야, 그건.[/slow][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `32` |

### node priest

`data/dialogues/abbess_serei.json:34` · 화자 원장 세레이 담

> 「스무 해요. 종을 닦던 손이죠. 어느 날 기도에 대답이 왔어요. 올루네는 아니셨지만, 다정했어요. 밤새 앓는 분이 물을 달라고 하면, 누가 떠 왔는지 물으시던가요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `35` |

### node bruna

`data/dialogues/abbess_serei.json:37` · 화자 원장 세레이 담

> 원장이 브루나의 손을 두 손으로 감싸 쥡니다. 「[smile]알아요. 얼굴이 꼭 그때 저 같은걸요. 우린 같은 분께 대답을 받았네요, 형제님. 손이 차요. 잠은 주무세요? 무서워하지 말아요. 처음엔 다 그래요.[/smile]」

도착 효과: 깃발 켬: [`serei_met_bruna`](../10_World_State_and_Flags/flags_stuv.md#serei_met_bruna)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `38` |

### node shelter

`data/dialogues/abbess_serei.json:40` · 화자 원장 세레이 담

> 지하에는 굳은 사람들이 줄지어 서 있습니다. 앞줄로 갈수록 빛이 바래서, 맨 앞은 몸 너머가 반쯤 비쳐 보입니다. 원장은 그중 한 사람의 옷깃을 익숙한 손길로 바로잡아 줍니다. 「[smile]다들 평온하죠? 아프다는 분이 없어요.[/smile]」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`shelter_fading`](../10_World_State_and_Flags/flags_stuv.md#shelter_fading), 덧붙는 글:

> 앞줄로 갈수록 사람들 발밑의 그림자가 옅어집니다. 맨 앞에 선 노인은 팔 너머로 뒷사람의 단추가 비쳐 보일 정도입니다.

도착 효과: 깃발 켬: [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 앞줄 분들, 닳고 있어요. 보이잖아요. | `shelter_fading` | → [fading](#node-fading) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk) · 엔진 실행 | `40` |
| 2 | (바르탄에서 온 줄을 본다) | `act1_refugees_given` | → [given_line](#node-given_line) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `40` |
| 3 | (줄 끝의 작은 형체들을 본다) | `goblins_sold` | → [goblins_line](#node-goblins_line) | 구현 완료 — 엔진 실행 | `40` |
| 4 | 이 사람들을 놓아주세요. | 🎲 설득(매력) DC 18 | 성공 → [freed_peace](#node-freed_peace)<br>실패 → [refuse](#node-refuse)<br>실패 대답: 원장은 부탁을 받은 사람처럼 상냥하게 고개를 젓습니다. 「[smile]놓아 달라고요? 제가 붙잡고 있는 게 아닌걸요. 지금 깨우면 제일 먼저 돌아오는 게 뭘까요? 아픔이에요. 왕께서 다 돌려주실 때까지만요. 약속을 어기는 분이 아니세요.[/smile]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk)* · 엔진 실행 | `40` |
| 5 | 부엌에서 삼백 명 자리에 빵 마흔 개를 구워요. 아무도 배고프다고 안 하니까. 이분들이 배고프게 해 주세요. | `house_bread_count`<br>🎲 설득(매력) DC 15 | 성공 → [freed_peace](#node-freed_peace)<br>실패 → [refuse](#node-refuse)<br>실패 대답: 원장의 눈썹이 잠깐 흔들립니다. 분명 빵이 몇 개인지는 몰랐던 모양입니다. 그래도 곧 다시 웃습니다. 「[smile]마흔 개요. …배고프지 않으시다니 다행이잖아요. 배가 고파지면 아픔도 같이 돌아와요. 저는 그 소리를 다시 못 듣겠어요. 왕께서 다 돌려주실 거예요. 약속을 어기는 분이 아니세요.[/smile]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk)* · 엔진 실행 | `40` |
| 6 | (저녁 등불을 깬다) | 꺼짐(`evening_lamp_broken`) | → [freed_fight](#node-freed_fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight) · 엔진 실행 | `40` |
| 7 | 그대로 두세요. 대신 왕께 가는 길을 열어 주세요. | — | → [protected](#node-protected) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `40` |
| 8 | 이제 이 집은 우리 거야. 수사들부터 물려. | 🎲 위협(매력) DC 18 | 성공 → [seized](#node-seized)<br>실패 → [seize_fight](#node-seize_fight)<br>실패 대답: 원장은 열쇠에 손도 대지 않습니다. 가까운 줄의 담요를 여며 주고 나서야 수사들을 향해 손을 듭니다. 「집은 가지셔도 돼요. 그런데 이분들 담요는 누가 갈아 드리죠? …대답을 못 하시네요. 많이 지치셨나 봐요. 수사들. 이 손님들, 쉬게 해 드리세요.」 | 구현 완료 — 줄거리 시뮬레이션(x_erase, x_walk)* · 엔진 실행 | `40` |
| 9 | (쉼터 명부를 펼친다) '수도로 보낼 것.' 왕한테 바칠 명단이네. 열쇠 내놔. | `shelter_ledger_taken`<br>🎲 위협(매력) DC 15 | 성공 → [seized](#node-seized)<br>실패 → [seize_fight](#node-seize_fight)<br>실패 대답: 원장은 명부를 흘끗 보고, 숨길 것이 없다는 듯 고개를 끄덕입니다. 「네, 제가 적었어요. 한 분도 빠뜨리지 않으려고요. 왕께 가시는 게 왜 나쁜 일이에요? 열쇠는 못 드려요. 문이 열리면 이분들이 추우세요.」 그러고는 수사들을 향해 손을 듭니다. 「수사들. 이 손님들, [slow]쉬게 해 드리세요.[/slow]」 | 구현 완료 — 줄거리 시뮬레이션(x_erase, x_walk)* · 엔진 실행 | `40` |
| 10 | 생각해 볼게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `40` |
| 11 | '닫아 주소서.' 마지막 말은 그거예요. 문을 연 채로 두면 아무도 못 쉬어요. | `serei_forgot_prayer` 그리고 꺼짐(`tl_breath_said`)<br>🎲 종교(지능) DC 13 | 성공 → [tl_breath](#node-tl_breath)<br>실패 → [refuse](#node-refuse)<br>실패 대답: 원장은 고개를 갸웃합니다. 당신이 일러 준 말이 귀에는 닿았는데, 기억에는 닿지 않은 모양입니다. 「닫아… 주소서. 그랬던가요? 그런데 문을 닫으면 이분들은 어디로 가시죠? 지금 깨우면 아픔부터 돌아와요. 왕께서 다 돌려주실 거예요. 그때까지는 열어 둘래요.」 | 구현 완료 — 엔진 실행 | `40` |
| 12 | 숨이 들어가기만 하고 안 나오네요. 이건 쉬는 게 아니에요. 참는 거예요. | [직업: monk] 그리고 꺼짐(`tl_monk_said`) | → [tl_monk](#node-tl_monk) | 구현 완료 — 엔진 실행 | `40` |

### node fading

`data/dialogues/abbess_serei.json:41` · 화자 원장 세레이 담

> 원장은 앞줄 노인의 소매를 펴 주면서 차분하게 대답합니다. 「기다리시는 거예요. 왕께서 해를 잡으시면 이분들 남은 시간이 그 손이 되고, 왕께서 다 돌려주실 거예요. 다요.」 그런데 팔이 있어야 할 자리에서 원장의 손에 천만 잡힙니다. 「[surprise]…[tremble]그렇게 말씀하셨어요.[/tremble][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 방금 놀라셨죠. | — | → [shelter](#node-shelter) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk) · 엔진 실행 | `42` |

### node given_line

`data/dialogues/abbess_serei.json:44` · 화자 원장 세레이 담

> 바르탄에서 온 일흔 명이 여기 서 있습니다. 헌납의 밤에 당신을 바라보던 얼굴도 그 표정 그대로 굳어 있습니다.

조건부 대사 — `iren_let_one_go`일 때 위 글 대신:

> 바르탄에서 온 일흔 명의 줄입니다. 헌납의 밤에 당신을 바라보던 얼굴도 그 표정 그대로 굳어 있습니다. 그런데 줄 한가운데 한 사람 자리가 비었고, 옆에서 당겨 선 사람도 없습니다.

조건부 대사 — `iren_convoy_complete`일 때 위 글 대신:

> 바르탄에서 온 일흔 명이 여기 서 있습니다. 헌납의 밤에 당신을 바라보던 얼굴도 그 표정 그대로 굳어 있습니다. 줄 한가운데에는 하스킨이 서 있는데, 손이 아직도 누군가의 손을 잡고 있는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (눈을 돌린다) | — | → [shelter](#node-shelter) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `45` |

### node goblins_line

`data/dialogues/abbess_serei.json:47` · 화자 원장 세레이 담

> 줄 끝에는 니브 할매가 새끼들 앞을 막고 선 채 굳어 있습니다. 작은 손목마다 사슬에 쓸린 자국이 보입니다. 바르탄이 올해 헌납에 이들을 섞어 보낸 것입니다.

도착 효과: 깃발 켬: [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사슬 자국을 본다) | — | → [shelter](#node-shelter) | 구현 완료 — 엔진 실행 | `48` |

### node refuse

`data/dialogues/abbess_serei.json:50` · 화자 원장 세레이 담

> 「걱정하시는 마음은 알아요. 그런데 지금 깨우면 제일 먼저 돌아오는 게 뭘까요? 아픔이에요. 왕께서 다 돌려주실 거예요. 약속을 어기는 분이 아니세요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 약속을 지킨 적은 있고요? | — | → [shelter](#node-shelter) | 구현 완료 — 엔진 실행 | `51` |

### node freed_peace

`data/dialogues/abbess_serei.json:53` · 화자 원장 세레이 담 · **대화 끝**

> 세레이는 앞줄의 투명한 얼굴들을 하나씩 들여다봅니다. 「[sad]…돌려주실 거라고 믿었어요. 믿어야 했어요. 안 믿으면 [tremble]내가 이 사람들한테 한 게—[/tremble][/sad]」 그러고는 천장의 저녁 등불을 두 손으로 감싸 끕니다. 줄 끝에서부터 사람들이 하나둘 숨을 몰아쉬기 시작합니다.

도착 효과: 깃발 켬: [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) / 평화: 원장 세레이 담이(가) 중립이 됨 / 경험치 +400(맵별 배율 적용)

### node freed_fight

`data/dialogues/abbess_serei.json:54` · 화자 원장 세레이 담 · **대화 끝**

> 등불이 깨지자 줄마다 기침이 터져 나옵니다. 세레이는 바닥에 흩어진 유리 조각을 맨손으로 그러모읍니다. 「무슨 짓을— 이분들이 아파요! 안 들려요? [shake]아프다고요![/shake] 수사들!」

도착 효과: 깃발 켬: [`evening_lamp_broken`](../10_World_State_and_Flags/flags_def.md#evening_lamp_broken) / 전투 결과 깃발(원장 세레이 담이 쓰러지거나 물러나면): [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) / **전투 시작/적대**: 원장 세레이 담와 그 세력

### node protected

`data/dialogues/abbess_serei.json:55` · 화자 원장 세레이 담 · **대화 끝**

> 「[smile]고마워요. 이분들도 고마워하실 거예요. 해시계탑 문은 우리 사제들이 열어요. 마지막 저녁에 오시겠어요? 왕의 손님으로요.[/smile]」

도착 효과: 깃발 켬: [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected) / 평화: 원장 세레이 담이(가) 중립이 됨

### node seized

`data/dialogues/abbess_serei.json:56` · 화자 원장 세레이 담 · **대화 끝**

> 세레이가 허리에 찬 열쇠 꾸러미를 풀어 당신에게 내밀자, 수사들이 서로 얼굴을 봅니다. 「…저녁은 누구의 것도 아니에요. 그래도, 좋아요. 왕께서 원하시는 것도 결국 같으니까. 담요는 매일 갈아 주셔야 해요. 아시겠죠?」

도착 효과: 깃발 켬: [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) / 평화: 원장 세레이 담이(가) 중립이 됨

### node seize_fight

`data/dialogues/abbess_serei.json:57` · 화자 원장 세레이 담 · **대화 끝**

> 원장은 화를 내지 않습니다. 가까운 줄의 담요부터 여며 주고, 그러고 나서야 수사들을 향해 손을 듭니다. 「[stern]목소리를 낮춰 주시겠어요? 이분들이 들어요. …수사들. 이 손님들, 쉬게 해 드리세요.[/stern]」

도착 효과: 전투 결과 깃발(원장 세레이 담이 쓰러지거나 물러나면): [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) / **전투 시작/적대**: 원장 세레이 담와 그 세력

### node leave

`data/dialogues/abbess_serei.json:58` · 화자 원장 세레이 담 · **대화 끝**

> 「[smile]그럼요. 저녁은 기다려요.[/smile]」

### node go_down

`data/dialogues/abbess_serei.json:59` · 화자 원장 세레이 담 · **대화 끝**

> 세레이가 촛대를 들고 앞장섭니다. 한 단 내려갈 때마다 당신이 잘 따라오는지 뒤를 돌아봅니다. 「[smile]그러실래요? 따라오세요. 계단이 가팔라요. 아래는 늘 저녁이거든요.[/smile]」

도착 효과: 깃발 켬: [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down)

### node lamp_broken

`data/dialogues/abbess_serei.json:60` · 화자 원장 세레이 담 · **대화 끝**

> 깨진 등불 아래에서 앞줄 사람들이 무릎을 꿇고 숨을 몰아쉽니다. 그 등을 쓸어 주던 세레이가 고개를 드는데, 늘 있던 웃음이 보이지 않습니다. 「[stern]당신이었군요. 이분들이 아파요. [slow]들려요?[/slow] …수사들.[/stern]」

도착 효과: 전투 결과 깃발(원장 세레이 담이 쓰러지거나 물러나면): [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) / **전투 시작/적대**: 원장 세레이 담와 그 세력

### node after

`data/dialogues/abbess_serei.json:61` · 화자 원장 세레이 담 · **대화 끝**

> 「저녁은 기다려요. 당신이 정한 대로요.」

### node tl_prayer

`data/dialogues/abbess_serei.json:62` · 화자 원장 세레이 담

> 「그럼요. '올루네여, 오늘의 문을…'」 거기서 원장의 입술이 멎습니다. 웃음은 그대로인데, 눈은 잃어버린 말을 찾는 것처럼 허공을 더듬고 있습니다. 「[surprise]…이상하네요. 스무 해를 외웠는데. [slow]마지막 말이 뭐였죠?[/slow][/surprise]」

도착 효과: 깃발 켬: [`tl_prayer_said`](../10_World_State_and_Flags/flags_stuv.md#tl_prayer_said) / 깃발 켬: [`serei_forgot_prayer`](../10_World_State_and_Flags/flags_stuv.md#serei_forgot_prayer)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (기다려 준다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `63` |

### node tl_breath

`data/dialogues/abbess_serei.json:65` · 화자 원장 세레이 담

> 세레이는 그 말을 입속에서 몇 번 굴려 봅니다. 촛대가 기울어 손등에 촛농이 떨어지는데도 알아차리지 못합니다. 「[sad][gold]닫아 주소서.[/gold] …그래요. 그거였어요. 나는 열어만 두고 있었네요.[/sad]」

도착 효과: 깃발 켬: [`tl_breath_said`](../10_World_State_and_Flags/flags_stuv.md#tl_breath_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 닫아도 돼요. | — | → [freed_peace](#node-freed_peace) | 구현 완료 — 엔진 실행 | `66` |

### node tl_monk

`data/dialogues/abbess_serei.json:68` · 화자 원장 세레이 담

> 세레이는 맨 앞줄 노인의 입가에 손을 대 봅니다. 떼었다가, 잘못 안 것이기를 바라는 듯 다시 대 봅니다. 「[sad]…따뜻하지 않아요. 예전엔 따뜻했는데.[/sad]」

도착 효과: 깃발 켬: [`tl_monk_said`](../10_World_State_and_Flags/flags_stuv.md#tl_monk_said) / 깃발 켬: [`shelter_fading`](../10_World_State_and_Flags/flags_stuv.md#shelter_fading)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 언제부터요? | — | → [shelter](#node-shelter) | 구현 완료 — 엔진 실행 | `69` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [freed_peace](#node-freed_peace) | shelter「이 사람들을 놓아주세요.」(성공) | 깃발 켬: [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed)<br>평화: 원장 세레이 담이(가) 중립이 됨<br>경험치 +400(맵별 배율 적용) |
| [freed_fight](#node-freed_fight) ⚔ | shelter「(저녁 등불을 깬다)」 | 깃발 켬: [`evening_lamp_broken`](../10_World_State_and_Flags/flags_def.md#evening_lamp_broken)<br>전투 결과 깃발(원장 세레이 담이 쓰러지거나 물러나면): [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed)<br>**전투 시작/적대**: 원장 세레이 담와 그 세력 |
| [protected](#node-protected) | shelter「그대로 두세요. 대신 왕께 가는 길을 열어 주세…」 | 깃발 켬: [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected)<br>평화: 원장 세레이 담이(가) 중립이 됨 |
| [seized](#node-seized) | shelter「이제 이 집은 우리 거야. 수사들부터 물려.」(성공) | 깃발 켬: [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized)<br>평화: 원장 세레이 담이(가) 중립이 됨 |
| [seize_fight](#node-seize_fight) ⚔ | shelter「이제 이 집은 우리 거야. 수사들부터 물려.」(실패) | 전투 결과 깃발(원장 세레이 담이 쓰러지거나 물러나면): [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized)<br>**전투 시작/적대**: 원장 세레이 담와 그 세력 |
| [leave](#node-leave) | greet「나중에 올게요.」 | 변화 없음 |
| [go_down](#node-go_down) | greet「쉼터를 보고 싶어요.」 | 깃발 켬: [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down) |
| [lamp_broken](#node-lamp_broken) ⚔ | 바로 | 전투 결과 깃발(원장 세레이 담이 쓰러지거나 물러나면): [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed)<br>**전투 시작/적대**: 원장 세레이 담와 그 세력 |
| [after](#node-after) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`serei_believes`](../10_World_State_and_Flags/flags_stuv.md#serei_believes) | 이 대화 안에서만 쓰임 |
| [`house_truth_seen`](../10_World_State_and_Flags/flags_ghij.md#house_truth_seen) | 대화 [dream_garden_3](../04_Dialogue_Database/dream_garden_3.md) — 긴 휴식 장면 조건<br>대화 [garden_vesperon/why2](../04_Dialogue_Database/garden_vesperon.md#node-why2) 선택지 2 — 선택지 조건<br>대화 [house_waiting/greet](../04_Dialogue_Database/house_waiting.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 harvest<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 시작<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 truth<br>종 `bell_3` — 종이 울리는 조건<br>마을 사람 말 `gossip_house_of_evening_9` — 마을 사람 말(꺼져 있어야 함) |
| [`serei_met_bruna`](../10_World_State_and_Flags/flags_stuv.md#serei_met_bruna) | 대화 [camp_bruna_act2/greet](../04_Dialogue_Database/camp_bruna_act2.md#node-greet) 선택지 4 — 선택지 조건<br>[올루네 사원](../02_World_and_Maps/olune_sanctum.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건 |
| [`shelter_fading`](../10_World_State_and_Flags/flags_stuv.md#shelter_fading) | 대화 [house_waiting/greet](../04_Dialogue_Database/house_waiting.md#node-greet) 선택지 3 — 선택지 조건 |
| [`found_greyears_frozen`](../10_World_State_and_Flags/flags_def.md#found_greyears_frozen) | 퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 greyears<br>퀘스트 [회색귀의 옛 굴](../05_Quest_Database/sq_greyear_warren.md) — 퀘스트 단계 frozen |
| [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) | 대화 [fenel_last/line](../04_Dialogue_Database/fenel_last.md#node-line) 선택지 2 — 선택지 조건<br>대화 [house_cook](../04_Dialogue_Database/house_cook.md) — 시작 노드 갈림(freed)<br>대화 [house_doubter](../04_Dialogue_Database/house_doubter.md) — 시작 노드 갈림(freed)<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 3 — 선택지 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 물든 마법사](../03_NPC_Database/rr_house_0.md)(`rr_house_0`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 물든 마법사(`rr_house_1`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 사제 시종(`rr_house_2`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_3`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#amber_fieldsrr_house_3)(`rr_house_4`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/rr_ashcloak_0.md)(`rr_ashcloak_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_3`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_4`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [재망토 복수조](../03_NPC_Database/_groups.md#amber_fieldsrr_ashcloak_1)(`rr_ashcloak_5`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_0.md)(`rr_hound_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [황혼 사냥개](../03_NPC_Database/rr_hound_late_0.md)(`rr_hound_late_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 황혼 사냥개(`rr_hound_late_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`block_serei`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#calledanblock_priest_0)(`block_priest_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [황혼 물든 마법사](../03_NPC_Database/_groups.md#calledanblock_mage_0)(`block_mage_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)(`procession_0`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)(`procession_1`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 이](../03_NPC_Database/calledan__procession_0.md)(`procession_2`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [쉼터에서 깨어난 노인](../03_NPC_Database/calledan__inn_elder.md)(`inn_elder`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `house_kept_freed` — 맵 변화: link<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood5` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood6` — 빛과 색이 바뀜<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover0_wake_w0` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover1_wake_w1` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover2_wake_w2` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover3_wake_w3` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover4_wake_w4` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover5_wake_w5` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover6_wake_e0` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover7_wake_e1` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover8_wake_e2` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover9_wake_e3` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover10_wake_e4` — 움직이는 배경이 나타남<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mover11_wake_e5` — 움직이는 배경이 나타남<br>컷신 `evening_shelter`([저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)) — 컷신 조건(꺼져 있어야 함)<br>컷신 `evening_wake`([저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)) — 컷신 조건<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 freed (완료)<br>에필로그 `world/walked_freed` — 에필로그 장면<br>에필로그 `regions/sanctuary` — 에필로그 장면<br>종 `bell_3` — 종이 울리는 조건<br>종 `bell_3` — 종소식 조건<br>사건 장부 `d_house_kept_freed` — 사건 장부 |
| [`evening_lamp_broken`](../10_World_State_and_Flags/flags_def.md#evening_lamp_broken) | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#house_of_eveninglong_shadow_0)(`long_shadow_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#house_of_eveninglong_shadow_0)(`long_shadow_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [늘어진 그림자](../03_NPC_Database/_groups.md#house_of_eveninglong_shadow_0)(`long_shadow_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `evening_lamp_broken` — 맵 변화: break<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `mood5` — 빛과 색이 바뀜(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 화면 `story5` — 바닥 이야기 장면이 나타남<br>컷신 `evening_shelter`([저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)) — 컷신 조건(꺼져 있어야 함)<br>사건 장부 `d_evening_lamp_broken` — 사건 장부 |
| [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 protected (완료)<br>에필로그 `regions/house_grows` — 에필로그 장면<br>종 `bell_3` — 종이 울리는 조건<br>종 `bell_3` — 종소식 조건<br>사건 장부 `d_house_protected` — 사건 장부 |
| [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) | 대화 [calledan_factions/greet](../04_Dialogue_Database/calledan_factions.md#node-greet) 선택지 6 — 선택지 조건<br>대화 [camp_torvan_act2/greet](../04_Dialogue_Database/camp_torvan_act2.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [젊은 수사](../03_NPC_Database/calledan__house_asks.md)(`house_asks`) — 인물·적 등장 조건<br>퀘스트 [저녁의 집](../05_Quest_Database/mq_house_of_evening.md) — 퀘스트 단계 seized (완료)<br>종 `bell_3` — 종이 울리는 조건<br>종 `bell_3` — 종소식 조건<br>사건 장부 `d_house_seized` — 사건 장부 |
| [`serei_went_down`](../10_World_State_and_Flags/flags_stuv.md#serei_went_down) | 대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [orel_letters/greet](../04_Dialogue_Database/orel_letters.md#node-greet) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [shelter_threshold](../04_Dialogue_Database/shelter_threshold.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [원장 세레이 담](../03_NPC_Database/serei.md)(`serei_below`) — 인물·적 등장 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건 |
| [`tl_prayer_said`](../10_World_State_and_Flags/flags_stuv.md#tl_prayer_said) | 이 대화 안에서만 쓰임 |
| [`serei_forgot_prayer`](../10_World_State_and_Flags/flags_stuv.md#serei_forgot_prayer) | 이 대화 안에서만 쓰임 |
| [`tl_breath_said`](../10_World_State_and_Flags/flags_stuv.md#tl_breath_said) | 이 대화 안에서만 쓰임 |
| [`tl_monk_said`](../10_World_State_and_Flags/flags_stuv.md#tl_monk_said) | 이 대화 안에서만 쓰임 |
