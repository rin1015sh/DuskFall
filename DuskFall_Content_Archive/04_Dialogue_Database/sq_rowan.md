# sq_rowan — 로완

| 항목 | 내용 |
|---|---|
| 화자 | 로완 / Rowan |
| 인물 | [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md), [로완](../03_NPC_Database/amber_fields__rowan_mill.md), [로완](../03_NPC_Database/vartan_march__rowan_boy.md) |
| 상태 | **구현 완료** |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md), [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 9(조건 0, 판정 0) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 7/11 방문 |
| 원본 | `data/dialogues/sq_rowan.json` |
| 기획 메모(원본 note_ko) | 우물의 아이 — 바르탄 캠프(할머니 곁)와 2막 낡은 방앗간. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md)에게 말 걸기(칸 30,111) | `act1_refugees_saved` 그리고 `wl_saved` | `data/maps/amber_fields.json:770` |
| [호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완](../03_NPC_Database/amber_fields__rowan_mill.md)에게 말 걸기(칸 29,111) | `act1_refugees_saved` 그리고 (`wl_saved` 또는 `wl_gone`) | `data/maps/amber_fields.json:782` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [로완](../03_NPC_Database/vartan_march__rowan_boy.md)에게 말 걸기(칸 50,106) | `wl_out` | `data/maps/vartan_march.json:526` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wl_met` | [again](#node-again) | `data/dialogues/sq_rowan.json:5` |
| 2 | `act2_started` 그리고 `wl_gone` | [taken](#node-taken) | `data/dialogues/sq_rowan.json:5` |
| 3 | `act2_started` | [mill](#node-mill) | `data/dialogues/sq_rowan.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [camp](#node-camp) | `data/dialogues/sq_rowan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wl_met "| n9
  S -->|" act2_started  그리고  wl_gone "| n6
  S -->|" act2_started "| n2
  n0["camp<br/>로완이 담요를 두른 채 간장독 옆에서 불…"]
  n1["sis<br/>「동쪽 문에서 봤다는 사람이 있어요.」 …<br/>⚑wl_sister"]
  n2["mill<br/>방앗간 벽에 기대앉은 두 사람이 같은 노…"]
  n3["both<br/>누나라는 사람이 일어나 허리를 깊이 숙입…<br/>⚑wl_met"]
  n4(["keep<br/>누나가 고개를 듭니다. 동생과 똑같은 표…<br/>＋heavy_supply_pack"])
  class n4 fin
  n5(["takeit<br/>누나가 한시름 놓은 얼굴을 합니다.<br/>금화+60"])
  class n5 fin
  n6["taken<br/>로완이 방앗간 벽에 혼자 기대앉아 있습니…"]
  n7(["sing<br/>당신의 음은 조금 틀렸습니다. 아이가 울…<br/>⚑wl_met"])
  class n7 fin
  n8(["sorry<br/>「우물에서 안 나왔으면 누나는 몰랐을 거…<br/>⚑wl_met"])
  class n8 fin
  n9(["again<br/>로완이 손을 흔듭니다. 흥얼거리던 노래를…"])
  class n9 fin
  n10(["bye<br/>아이가 고개를 끄덕이고, 그릇에 남은 국…"])
  class n10 fin
  n0 -->|"1. 누나 소식은?"| n1
  n0 -->|"2. 많이 먹어 둬."| n10
  n1 -->|"1. 그 문에 가면 찾아볼게."| n10
  n2 -->|"1. 둘 다 무사했구나."| n3
  n2 -->|"2. 이제 다 아는 노래네."| n3
  n3 -->|"1. 이건 두 사람이 써."| n4
  n3 -->|"2. 고맙게 받을게."| n5
  n6 -->|"1. (다음 소절을 부른다)"| n7
  n6 -->|"2. …미안해. 내가 늦었어."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node camp

`data/dialogues/sq_rowan.json:10` · 화자 로완

> 로완이 담요를 두른 채 간장독 옆에서 불을 쬐고 있습니다. 「할머니가요, 자꾸 먹여요. [smile]살려 주세요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누나 소식은? | — | → [sis](#node-sis) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 많이 먹어 둬. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node sis

`data/dialogues/sq_rowan.json:11` · 화자 로완

> 「동쪽 문에서 봤다는 사람이 있어요.」 아이가 무릎을 끌어안습니다. 「누나는 내 노래 들으면 화낼 거예요. [sad]들킨다고. 만날 그래요.[/sad]」

도착 효과: 깃발 켬: [`wl_sister`](../10_World_State_and_Flags/flags_wxyz.md#wl_sister)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 문에 가면 찾아볼게. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node mill

`data/dialogues/sq_rowan.json:12` · 화자 로완

> 방앗간 벽에 기대앉은 두 사람이 같은 노래를 부르고 있습니다. 이제는 멈추지 않고 끝까지 갑니다. 로완이 손을 흔듭니다. 「[smile]누나, 저 사람이야! 우물에서 음 틀린 사람![/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둘 다 무사했구나. | — | → [both](#node-both) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `12` |
| 2 | 이제 다 아는 노래네. | — | → [both](#node-both) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `12` |

### node both

`data/dialogues/sq_rowan.json:13` · 화자 로완

> 누나라는 사람이 일어나 허리를 깊이 숙입니다. 고개를 들지 않고 말합니다. 「[shake]얘가 노래를 멈춘 적이 있었냐고 물었더니, 한 번도 없었대요.[/shake] 누가 들어 줘서 그랬대요.」 그가 당신 손에 묵직한 것을 쥐여 줍니다. 동생의 몸값으로 모으던 돈이라고 합니다.

도착 효과: 깃발 켬: [`wl_met`](../10_World_State_and_Flags/flags_wxyz.md#wl_met) / 경험치 +200(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이건 두 사람이 써. | — | → [keep](#node-keep) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 고맙게 받을게. | — | → [takeit](#node-takeit) | 구현 완료 — 엔진 실행 | `13` |

### node keep

`data/dialogues/sq_rowan.json:14` · 화자 로완 · **대화 끝**

> 누나가 고개를 듭니다. 동생과 똑같은 표정으로 웃습니다. 「[smile]그럼 밥이라도 드세요.[/smile]」 배낭에 꾸러미 하나가 슬쩍 들어와 있습니다.

도착 효과: 아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1

### node takeit

`data/dialogues/sq_rowan.json:15` · 화자 로완 · **대화 끝**

> 누나가 한시름 놓은 얼굴을 합니다.

도착 효과: 금화 +60

### node taken

`data/dialogues/sq_rowan.json:16` · 화자 로완

> 로완이 방앗간 벽에 혼자 기대앉아 있습니다. 손목에 쇠에 쓸린 자국이 있습니다. 「행렬에서 누나를 찾았어요. 누나가 저를 먼저 밀어냈고요.」 아이는 한 소절을 부르고 멈춥니다. 「[sad]다음을 부를 사람이 없어요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다음 소절을 부른다) | — | → [sing](#node-sing) | 구현 완료 — 엔진 실행 | `16` |
| 2 | …미안해. 내가 늦었어. | — | → [sorry](#node-sorry) | 구현 완료 — 엔진 실행 | `16` |

### node sing

`data/dialogues/sq_rowan.json:17` · 화자 로완 · **대화 끝**

> 당신의 음은 조금 틀렸습니다. 아이가 울다가 웃습니다. 「[smile]거기 틀렸어요.[/smile]」 그러고는 끝까지 같이 부릅니다.

도착 효과: 깃발 켬: [`wl_met`](../10_World_State_and_Flags/flags_wxyz.md#wl_met) / 경험치 +150(맵별 배율 적용)

### node sorry

`data/dialogues/sq_rowan.json:18` · 화자 로완 · **대화 끝**

> 「우물에서 안 나왔으면 누나는 몰랐을 거예요. [slow]제가 어디 있는지.[/slow] 그러니까 늦은 거 아니에요.」 아이가 어른처럼 말합니다. 그게 제일 마음에 걸립니다.

도착 효과: 깃발 켬: [`wl_met`](../10_World_State_and_Flags/flags_wxyz.md#wl_met) / 경험치 +100(맵별 배율 적용)

### node again

`data/dialogues/sq_rowan.json:19` · 화자 로완 · **대화 끝**

> 로완이 손을 흔듭니다. 흥얼거리던 노래를 멈추지는 않습니다.

### node bye

`data/dialogues/sq_rowan.json:20` · 화자 로완 · **대화 끝**

> 아이가 고개를 끄덕이고, 그릇에 남은 국을 마저 마십니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [keep](#node-keep) | mill「둘 다 무사했구나.」 → both「이건 두 사람이 써.」 | 아이템 얻음: [무거운 보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#heavy_supply_pack) ×1 |
| [takeit](#node-takeit) | mill「둘 다 무사했구나.」 → both「고맙게 받을게.」 | 금화 +60 |
| [sing](#node-sing) | taken「(다음 소절을 부른다)」 | 깃발 켬: [`wl_met`](../10_World_State_and_Flags/flags_wxyz.md#wl_met)<br>경험치 +150(맵별 배율 적용) |
| [sorry](#node-sorry) | taken「…미안해. 내가 늦었어.」 | 깃발 켬: [`wl_met`](../10_World_State_and_Flags/flags_wxyz.md#wl_met)<br>경험치 +100(맵별 배율 적용) |
| [again](#node-again) | 바로 | 변화 없음 |
| [bye](#node-bye) | camp「많이 먹어 둬.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wl_sister`](../10_World_State_and_Flags/flags_wxyz.md#wl_sister) | ⚠ 쓰는 곳 없음 |
| [`wl_met`](../10_World_State_and_Flags/flags_wxyz.md#wl_met) | 이 대화 안에서만 쓰임 |
