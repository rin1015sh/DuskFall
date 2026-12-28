# greyear_hollow — 이야기꾼 니브

| 항목 | 내용 |
|---|---|
| 화자 | 이야기꾼 니브 / Niv the Storyteller |
| 인물 | [이야기꾼 니브](../03_NPC_Database/hollow_boss.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | hostile |
| 규모 | 노드 15 · 선택지 23(조건 8, 판정 6) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 23/23 실행, 줄거리 시뮬레이션이 노드 11/15 방문 |
| 원본 | `data/dialogues/greyear_hollow.json` |
| 기획 메모(원본 note_ko) | [1-11] 움푹 땅 회색귀 고블린 무리의 늙은 이야기꾼 니브. B1-2: 정착(goblins_resettled)·팔기(goblins_sold)·쫓기(goblins_scattered)·전투(goblins_slain). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [이야기꾼 니브](../03_NPC_Database/hollow_boss.md)에게 말 걸기(칸 30,41) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:728` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`goblins_resettled` 또는 `goblins_sold` 또는 `goblins_scattered`) | [settled](#node-settled) | `data/dialogues/greyear_hollow.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/greyear_hollow.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( goblins_resettled  또는  goblins_sold  또…"| n12
  n0["greet<br/>「흐흥, 키 큰 것들. 우리 아기들 겁주…"]
  n1["why<br/>「저녁이 우리 굴을 먹었다. 해가 안 지…<br/>⚑greyear_story_heard"]
  n2["known<br/>당신을 겨누던 니브의 칼끝이 천천히 땅으…"]
  n3["calm<br/>니브가 뒤에 있는 새끼들을 힐끗 돌아봅니…"]
  n4["grushak<br/>니브가 이 하나 없는 입으로 씩 웃습니다…"]
  n5(["resettle<br/>「…지붕이 있나? 땅 밑에 그늘이 있나?…<br/>⚑goblins_resettled<br/>☮ 평화"])
  class n5 fin
  n6["refuse<br/>「말은 쉽다, 키 큰 것. 농가 주인이 …"]
  n7["sold_offer<br/>밥이라는 말에 뒤에 있던 새끼 하나가 벌…"]
  n8(["sold<br/>「좋다. 아기들이 먹을 수 있다면.」 니…<br/>⚑goblins_sold<br/>☮ 평화<br/>금화+60"])
  class n8 fin
  n9["refuse_truth<br/>「정직하구나. 이야기에도 잘 안 나오는 …"]
  n10(["scatter<br/>「일어나라, 아기들. 다 아는 이야기지.…<br/>⚑goblins_scattered<br/>☮ 평화"])
  class n10 fin
  n11(["fight<br/>「아기들, 뒤로 가서 눈 감아라. …그럼…<br/>⚑goblins_slain(전투 뒤)<br/>⚔ 전투"])
  class n11 fight
  n12(["settled<br/>니브는 아기들의 보따리를 묶느라 바쁩니다…"])
  class n12 fin
  n13["tl_spores<br/>니브는 항아리를 얼른 품에 끌어안았다가,…<br/>⚑tl_spores_said<br/>⚑greyear_story_heard"]
  n14["tl_deed<br/>니브는 종이를 거꾸로 들고 냄새를 맡더니…<br/>⚑tl_deed_said"]
  n0 -->|"🔒1. 그루샥이 보냈어요. 먹을 걸 나누…"| n4
  n0 -->|"2. 왜 여기 숨어 있어요?"| n1
  n0 -->|"🔒3. 버섯굴의 회색귀 부족이군요. 동쪽…"| n2
  n0 -->|"🔒4. 싸울 수 있는 건 몇 안 되네요.…"| n3
  n0 -->|"5. 성공: 남쪽에 불탄 농가가 비어 있어요.…  설득 매력 DC 15 "| n5
  n0 -.->|"5. 실패: 남쪽에 불탄 농가가 비어 있어요.…"| n6
  n0 -->|"🔒6. 성공: 농가에 지하실이 있어요. 해도 안…  설득 매력 DC 11 "| n5
  n0 -.->|"🔒6. 실패: 농가에 지하실이 있어요. 해도 안…"| n6
  n0 -->|"🔒7. 바르탄 영주가 일꾼을 구한대요. …"| n7
  n0 -->|"8. 성공: 이 골짜기에서 나가. 지금 당장.  위협 매력 DC 14 "| n10
  n0 -.->|"8. 실패: 이 골짜기에서 나가. 지금 당장."| n11
  n0 -->|"9. 이야기는 됐어, 할멈. 칼 들어."| n11
  n0 -->|"🔒10. 그 항아리, 종균이죠? 흙을 말리…"| n13
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. 무슨 일이 있었어요?"| n1
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. 성공: 남쪽 농가로 가요. 우리가 길을 …  설득 매력 DC 10 "| n5
  n4 -.->|"1. 실패: 남쪽 농가로 가요. 우리가 길을 …"| n6
  n4 -->|"2. (다른 걸 묻는다)"| n0
  n6 -->|"1. (다른 걸 묻는다)"| n0
  n6 -->|"🔒2. 성공: 문서로 써 줄게요. 빈 농가를 서…  역사 지능 DC 12 "| n14
  n6 -.->|"🔒2. 실패: 문서로 써 줄게요. 빈 농가를 서…"| n11
  n6 -->|"🔒3. 종이에 써 둘게요. 니브 할매가 …"| n14
  n7 -->|"1. 성공: 사슬은 없어요. 일하면 밥이 나오…  기만 매력 DC 12 "| n8
  n7 -.->|"1. 실패: 사슬은 없어요. 일하면 밥이 나오…"| n11
  n7 -->|"2. …사실은 몰라요. 사슬이 있을지도…"| n9
  n9 -->|"1. (다른 걸 묻는다)"| n0
  n13 -->|"1. 그 저녁 얘기는 저도 알아야 해요…"| n0
  n14 -->|"1. 그럼 여기, 할머니 손도장이요. …"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/greyear_hollow.json:10` · 화자 이야기꾼 니브

> 「[proud]흐흥, 키 큰 것들. 우리 아기들 겁주지 마라. 말은 이 할매가 한다.[/proud]」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`hollow_hungry`](../10_World_State_and_Flags/flags_ghij.md#hollow_hungry), 덧붙는 글:

> 무리를 둘러보니 절반이 새끼와 늙은이입니다. 제대로 싸울 수 있는 고블린은 몇 되지 않습니다.

자동 판정(숨은 굴림) 역사 DC 14 성공 → 태그 [`greyear_origin_known`](../10_World_State_and_Flags/flags_ghij.md#greyear_origin_known), 덧붙는 글:

> 당신은 회색귀라는 이름을 기억해 냅니다. 원래는 동쪽 국경 너머 버섯굴에 살던 고블린 부족입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그루샥이 보냈어요. 먹을 걸 나누기로 했거든요. | `goblins_fed_watch` | → [grushak](#node-grushak) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk) · 엔진 실행 | `11` |
| 2 | 왜 여기 숨어 있어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `12` |
| 3 | 버섯굴의 회색귀 부족이군요. 동쪽 국경 너머의. | `greyear_origin_known` | → [known](#node-known) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `13` |
| 4 | 싸울 수 있는 건 몇 안 되네요. 우리도 싸울 생각 없어요. | `hollow_hungry` | → [calm](#node-calm) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `14` |
| 5 | 남쪽에 불탄 농가가 비어 있어요. 거기라면 살 수 있을 거예요. | 🎲 설득(매력) DC 15 | 성공 → [resettle](#node-resettle)<br>실패 → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `15` |
| 6 | 농가에 지하실이 있어요. 해도 안 들고 축축하고, 버섯한텐 딱이에요. | `greyear_story_heard`<br>🎲 설득(매력) DC 11 | 성공 → [resettle](#node-resettle)<br>실패 → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `16` |
| 7 | 바르탄 영주가 일꾼을 구한대요. 밥은 준다던데요. | `vartan_recruiter_met` | → [sold_offer](#node-sold_offer) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase, x_rite) · 엔진 실행 | `17` |
| 8 | 이 골짜기에서 나가. 지금 당장. | 🎲 위협(매력) DC 14 | 성공 → [scatter](#node-scatter)<br>실패 → [fight](#node-fight)<br>실패 대답: 니브는 당신의 고함에 눈도 깜빡하지 않습니다. 「나가라는 말은 저녁한테 먼저 들었다. 너는 저녁보다 안 무섭다. 아기들, 뒤로 가서 눈 감아라. [red]선 채로 굳어라, 키 큰 것.[/red]」 | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase, x_walk)* · 엔진 실행 | `18` |
| 9 | 이야기는 됐어, 할멈. 칼 들어. | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase)* · 엔진 실행 | `19` |
| 10 | 그 항아리, 종균이죠? 흙을 말리면 안 돼요. 그늘에 두고 물을 하루 두 번. | ([직업: druid] 또는 [직업: ranger] 또는 [숙련: nature]) 그리고 꺼짐(`tl_spores_said`) | → [tl_spores](#node-tl_spores) | 구현 완료 — 엔진 실행 | `20` |

### node why

`data/dialogues/greyear_hollow.json:22` · 화자 이야기꾼 니브

> 「[sad]저녁이 우리 굴을 먹었다. [b]해가 안 지는 저녁.[/b] 버섯밭도, 우물도, 내 동생도. [slow]서서 굳었지. 호박 속 벌레처럼.[/slow] 그래서 걸었다. 키 큰 것들은 우리가 훔친다고 한다. 맞다. 아기들은 옛이야기로 배가 안 차더라.[/sad]」

도착 효과: 깃발 켬: [`greyear_story_heard`](../10_World_State_and_Flags/flags_ghij.md#greyear_story_heard)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `23` |

### node known

`data/dialogues/greyear_hollow.json:25` · 화자 이야기꾼 니브

> 당신을 겨누던 니브의 칼끝이 천천히 땅으로 내려갑니다. 「[surprise]오? 우리 이름을 아는 키 큰 것이라니. 그래. 그 굴. 이제는 이야기로만 있는 굴.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 일이 있었어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `26` |

### node calm

`data/dialogues/greyear_hollow.json:28` · 화자 이야기꾼 니브

> 니브가 뒤에 있는 새끼들을 힐끗 돌아봅니다. 싸우면 어떻게 될지는 니브도 잘 아는 눈치입니다. 「[wary]…눈이 좋구나, 키 큰 것. 그 눈, 까마귀가 안 파먹기를 빌어 주마. 좋다. 말로 하지.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `29` |

### node grushak

`data/dialogues/greyear_hollow.json:31` · 화자 이야기꾼 니브

> 니브가 이 하나 없는 입으로 씩 웃습니다. 「[grin]그 멍청한 손자 놈이 할매 있는 데를 다 불고 다니는군. 나눠 먹었다니 이 할매도 듣지. 뭘 원하나?[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 남쪽 농가로 가요. 우리가 길을 봐 줄게요. | 🎲 설득(매력) DC 10 | 성공 → [resettle](#node-resettle)<br>실패 → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk) · 엔진 실행 | `32` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `33` |

### node resettle

`data/dialogues/greyear_hollow.json:35` · 화자 이야기꾼 니브 · **대화 끝**

> 「[wary]…지붕이 있나? 땅 밑에 그늘이 있나?[/wary]」 니브가 아기들 머릿수를 셉니다. 빠뜨린 아이가 있을까 봐 처음부터 한 번 더 셉니다. 「좋다. 가 보지. 쫓겨나면 다시 여기 온다. 그리고 그땐 너를 저주한다. [whisper]다정하게.[/whisper]」

도착 효과: 깃발 켬: [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) / 평화: 이야기꾼 니브이(가) 중립이 됨 / 경험치 +75(맵별 배율 적용)

### node refuse

`data/dialogues/greyear_hollow.json:36` · 화자 이야기꾼 니브

> 「[stern]말은 쉽다, 키 큰 것. 농가 주인이 돌아오면? 너희 영주가 오면? 그런 집 나오는 이야기를 셋 안다. 셋 다 불탄다. …싫다.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `37` |
| 2 | 문서로 써 줄게요. 빈 농가를 서른 해 빌린다고. 그런 법이 옛 골짜기에 있어요. | ([배경: noble] 또는 [배경: sage] 또는 [배경: acolyte]) 그리고 꺼짐(`tl_deed_said`)<br>🎲 역사(지능) DC 12 | 성공 → [tl_deed](#node-tl_deed)<br>실패 → [fight](#node-fight)<br>실패 대답: 니브는 당신이 쓰다 멈추고, 쓰다 멈추는 것을 끝까지 지켜봅니다. 「제가 쓰는 법을 저도 모르는구나. 키 큰 것 종이는 늘 고블린을 쫓아낼 때 나온다. [shake]할매를 속이려 들어?[/shake] 아기들, 뒤로 가서 눈 감아라. 이 할매도 칼을 든다.」 | 구현 완료 — 엔진 실행 | `38` |
| 3 | 종이에 써 둘게요. 니브 할매가 갖고 있어요. | `charmed` 그리고 꺼짐(`tl_deed_said`) | → [tl_deed](#node-tl_deed) | 구현 완료 — 엔진 실행 | `39` |

### node sold_offer

`data/dialogues/greyear_hollow.json:41` · 화자 이야기꾼 니브

> 밥이라는 말에 뒤에 있던 새끼 하나가 벌떡 일어납니다. 니브가 그 어깨를 눌러 도로 앉힙니다. 「[wary]밥을? …사슬은 안 채우겠지? 대답해 봐라, 키 큰 것.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사슬은 없어요. 일하면 밥이 나오고요. | 🎲 기만(매력) DC 12 | 성공 → [sold](#node-sold)<br>실패 → [fight](#node-fight)<br>실패 대답: 니브가 당신의 눈을 빤히 들여다봅니다. 「[stern][slow]대답하기 전에 숨을 한 번 골랐다.[/slow] 사슬이 있구나. 우리 아기들 발목에 맞는 걸로. 아기들, 뒤로 가서 눈 감아라. [red]선 채로 굳어라, 키 큰 것.[/red][/stern]」 | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `42` |
| 2 | …사실은 몰라요. 사슬이 있을지도 몰라요. | — | → [refuse_truth](#node-refuse_truth) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `43` |

### node sold

`data/dialogues/greyear_hollow.json:45` · 화자 이야기꾼 니브 · **대화 끝**

> 「좋다. 아기들이 먹을 수 있다면.」 니브가 무리를 이끌고 동쪽 길로 떠납니다. 길 저편에서 감독관 브렉이 이쪽으로 손을 흔들고 있습니다.

도착 효과: 깃발 켬: [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) / 평화: 이야기꾼 니브이(가) 중립이 됨 / 금화 +60

### node refuse_truth

`data/dialogues/greyear_hollow.json:46` · 화자 이야기꾼 니브

> 「정직하구나. 이야기에도 잘 안 나오는 놈이다. 그럼 안 간다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `47` |

### node scatter

`data/dialogues/greyear_hollow.json:49` · 화자 이야기꾼 니브 · **대화 끝**

> 「일어나라, 아기들. 다 아는 이야기지.」 고블린들이 짐을 챙겨 능선 너머로 뿔뿔이 흩어집니다. 맨 뒤에 가던 니브가 당신을 돌아봅니다. 「[stern]발톱이 안으로 자라거라, 키 큰 것.[/stern]」

도착 효과: 깃발 켬: [`goblins_scattered`](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered) / 평화: 이야기꾼 니브이(가) 중립이 됨

### node fight

`data/dialogues/greyear_hollow.json:50` · 화자 이야기꾼 니브 · **대화 끝**

> 「[stern]아기들, 뒤로 가서 눈 감아라. …그럼 이 할매도 칼을 든다. [red]선 채로 굳어라, 키 큰 것.[/red] [slow]천천히.[/slow][/stern]」

도착 효과: 전투 결과 깃발(이야기꾼 니브이 죽으면): [`goblins_slain`](../10_World_State_and_Flags/flags_ghij.md#goblins_slain) / **전투 시작/적대**: 이야기꾼 니브와 그 세력

### node settled

`data/dialogues/greyear_hollow.json:51` · 화자 이야기꾼 니브 · **대화 끝**

> 니브는 아기들의 보따리를 묶느라 바쁩니다. 「갈 준비를 한다, 키 큰 것. 이야기는 다 했다.」

### node tl_spores

`data/dialogues/greyear_hollow.json:52` · 화자 이야기꾼 니브

> 니브는 항아리를 얼른 품에 끌어안았다가, 천천히 도로 내려놓습니다. 「[sad]…할매의 할매 버섯이다. 굴에서 이거 하나 들고 뛰었다. 저녁이 쫓아왔다. 해가 안 지는 저녁.[/sad]」 그러다 당신 손에 묻은 흙을 봅니다. 「[surprise]너, 키만 큰 게 아니구나.[/surprise]」

도착 효과: 깃발 켬: [`tl_spores_said`](../10_World_State_and_Flags/flags_stuv.md#tl_spores_said) / 깃발 켬: [`greyear_story_heard`](../10_World_State_and_Flags/flags_ghij.md#greyear_story_heard)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 저녁 얘기는 저도 알아야 해요. 그늘에 앉아도 될까요? | — | → [greet](#node-greet)<br>대답(도착 글 대신): 니브가 옆자리의 돌멩이를 치우고 바닥을 툭툭 두드립니다. 「[smile]앉아라. 항아리에 그림자 드리우게 이쪽으로. 키 큰 것도 쓸 데가 있구나. 자, 뭐가 궁금하냐?[/smile]」 | 구현 완료 — 엔진 실행 | `53` |

### node tl_deed

`data/dialogues/greyear_hollow.json:55` · 화자 이야기꾼 니브

> 니브는 종이를 거꾸로 들고 냄새를 맡더니, 한 귀퉁이를 씹어 보기까지 합니다. 「…글씨는 모른다. 그런데 이거 쓰는 동안 네 손이 안 떨렸다. 키 큰 것들은 거짓말을 쓸 때 손을 떤다.」

도착 효과: 깃발 켬: [`tl_deed_said`](../10_World_State_and_Flags/flags_stuv.md#tl_deed_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 여기, 할머니 손도장이요. 버섯 즙도 괜찮아요. | — | → [resettle](#node-resettle) | 구현 완료 — 엔진 실행 | `56` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [resettle](#node-resettle) | greet「남쪽에 불탄 농가가 비어 있어요. 거기라면 살 …」(성공) | 깃발 켬: [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled)<br>평화: 이야기꾼 니브이(가) 중립이 됨<br>경험치 +75(맵별 배율 적용) |
| [sold](#node-sold) | greet「바르탄 영주가 일꾼을 구한대요. 밥은 준다던데요…」 → sold_offer「사슬은 없어요. 일하면 밥이 나오고요.」(성공) | 깃발 켬: [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold)<br>평화: 이야기꾼 니브이(가) 중립이 됨<br>금화 +60 |
| [scatter](#node-scatter) | greet「이 골짜기에서 나가. 지금 당장.」(성공) | 깃발 켬: [`goblins_scattered`](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered)<br>평화: 이야기꾼 니브이(가) 중립이 됨 |
| [fight](#node-fight) ⚔ | greet「이 골짜기에서 나가. 지금 당장.」(실패) | 전투 결과 깃발(이야기꾼 니브이 죽으면): [`goblins_slain`](../10_World_State_and_Flags/flags_ghij.md#goblins_slain)<br>**전투 시작/적대**: 이야기꾼 니브와 그 세력 |
| [settled](#node-settled) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`hollow_hungry`](../10_World_State_and_Flags/flags_ghij.md#hollow_hungry) | 이 대화 안에서만 쓰임 |
| [`greyear_origin_known`](../10_World_State_and_Flags/flags_ghij.md#greyear_origin_known) | 이 대화 안에서만 쓰임 |
| [`greyear_story_heard`](../10_World_State_and_Flags/flags_ghij.md#greyear_story_heard) | 퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 story |
| [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) | 대화 [calledan_inn_halda/greet](../04_Dialogue_Database/calledan_inn_halda.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_inn_merchant/greet](../04_Dialogue_Database/calledan_inn_merchant.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [calledan_inn_orel/greet](../04_Dialogue_Database/calledan_inn_orel.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [recruit_bruna/terms](../04_Dialogue_Database/recruit_bruna.md#node-terms) 선택지 2 — 선택지 조건<br>대화 [recruit_bruna/waiting](../04_Dialogue_Database/recruit_bruna.md#node-waiting) 선택지 4 — 선택지 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md)(`farm_settler_a`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_b.md)(`farm_settler_b`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md)(`farm_settler_c`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story23` — 바닥 이야기 장면이 나타남<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 [회색귀 두목 그루샥](../03_NPC_Database/grushak.md)(`grushak_well`) — 인물·적 등장 조건<br>퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 resettled (완료)<br>에필로그 `regions/greyears` — 에필로그 장면<br>종 `bell_2` — 종소식 조건<br>사건 장부 `d_goblins_resettled` — 사건 장부 |
| [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 3 — 선택지 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 살펴보기 줄 끝의 작은 형체들 `greyears_frozen` — 살펴보기 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_0.md)(`chained_greyear_0`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_1.md)(`chained_greyear_1`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [사슬에 묶인 회색귀](../03_NPC_Database/vartan_march__chained_greyear_2.md)(`chained_greyear_2`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md) 살펴보기 사슬에 묶인 회색귀 `chained_greyears` — 살펴보기 조건<br>퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 sold (완료)<br>에필로그 `regions/greyears_wake` — 에필로그 장면<br>종 `bell_2` — 종소식 조건<br>사건 장부 `d_goblins_sold` — 사건 장부 |
| [`goblins_scattered`](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건<br>퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 scattered (완료)<br>사건 장부 `d_goblins_scattered` — 사건 장부 |
| [`goblins_slain`](../10_World_State_and_Flags/flags_ghij.md#goblins_slain) | [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_0`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_1`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_2`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md)의 굴에 돌아온 망령(`shade_3`) — 인물·적 등장 조건<br>[회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) 살펴보기 굶어 쓰러진 자리 `starved_camp` — 살펴보기 조건<br>퀘스트 [움푹 땅의 회색귀](../05_Quest_Database/ashbrook_hollow.md) — 퀘스트 단계 slain<br>종 `bell_2` — 종소식 조건 |
| [`tl_spores_said`](../10_World_State_and_Flags/flags_stuv.md#tl_spores_said) | 이 대화 안에서만 쓰임 |
| [`tl_deed_said`](../10_World_State_and_Flags/flags_stuv.md#tl_deed_said) | 이 대화 안에서만 쓰임 |
