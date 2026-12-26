# calledan_odric — 오드릭 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 오드릭 바르탄 / Odric Vartan |
| 인물 | [오드릭 바르탄](../03_NPC_Database/odric.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 25(조건 7, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 25/25 실행, 줄거리 시뮬레이션이 노드 5/17 방문 |
| 원본 | `data/dialogues/calledan_odric.json` |
| 기획 메모(원본 note_ko) | [3-06] 정문 광장의 오드릭 바르탄 — 점등인과 이야기하기 전·뒤. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [오드릭 바르탄](../03_NPC_Database/odric.md)에게 말 걸기(칸 139,63) | 꺼짐(`dead_odric`) | `data/maps/calledan.json:1471` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `leonic_opened_land` | [greet](#node-greet) | `data/dialogues/calledan_odric.json:53` |
| 2 | `odric_met_3` | [greet](#node-greet) | `data/dialogues/calledan_odric.json:54` |
| 3 | `bell_5` | [lost](#node-lost) | `data/dialogues/calledan_odric.json:55` |
| 4 | `act1_odric_blackmailed` | [ledger](#node-ledger) | `data/dialogues/calledan_odric.json:56` |
| 5 | `act1_refugees_given` | [thanks](#node-thanks) | `data/dialogues/calledan_odric.json:57` |
| 6 | `act1_refugees_saved` | [seventy](#node-seventy) | `data/dialogues/calledan_odric.json:58` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_odric.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" leonic_opened_land "| n0
  S -->|" odric_met_3 "| n0
  S -->|" bell_5 "| n4
  S -->|" act1_odric_blackmailed "| n7
  S -->|" act1_refugees_given "| n8
  S -->|" act1_refugees_saved "| n10
  n0["greet<br/>「이제 차릴 체면도 없으니 말은 놓겠다.…"]
  n1(["opened<br/>오드릭이 손에 든 빈 사슬을 내려다봅니다…"])
  class n1 fin
  n2(["ten<br/>사슬 고리를 하나씩 넘기던 오드릭의 엄지…"])
  class n2 fin
  n3(["bye<br/>「문이 열리거든 비켜서 있어라. 치를 것…"])
  class n3 fin
  n4["lost<br/>오드릭의 외투에 흙이 잔뜩 묻어 있는데,…<br/>⚑odric_met_3"]
  n5["people<br/>「…할다라는 여자가 빈 자루를 들고 지나…"]
  n6["nothing<br/>「하나 있다. 셈하는 버릇. 땅이 넘어갈…"]
  n7["ledger<br/>「장부로 나를 쥐었던 사람들이군. 올해는…<br/>⚑odric_met_3"]
  n8["thanks<br/>「그날 밤 일은 고맙게 생각한다. 일흔으…<br/>⚑odric_met_3"]
  n9["hard<br/>눈을 먼저 피한 쪽은 오드릭입니다. 「……<br/>⚑odric_shaken"]
  n10["seventy<br/>「일흔을 데려간 사람들이군. 다른 길을 …<br/>⚑odric_met_3"]
  n11["up<br/>오드릭은 코웃음을 치려다가 그만둡니다. …<br/>⚑odric_waits"]
  n12["page<br/>오드릭은 종이를 받지 않습니다. 하지만 …<br/>⚑odric_page_returned<br/>⚑odric_met_3"]
  n13["page_rest<br/>「…내가 앉으라고 해도 안 앉던 사람이다…"]
  n14["page_lit<br/>오드릭이 눈을 감습니다. 「'다 나갔다'…"]
  n15["page_wife<br/>늘 셈만 하던 목소리가 갈라집니다. 「첫…<br/>⚑odric_heard_wife"]
  n16["page_ten<br/>오드릭이 묶인 열 사람을 돌아봅니다. 「…<br/>⚑odric_waits<br/>⚑odric_wrote_names"]
  n0 -->|"🔒1. (장부의 마지막 장을 내민다)"| n12
  n0 -->|"🔒2. 레오닉이 벌써 다른 셈을 가져왔잖…"| n1
  n0 -->|"3. 그 열 명한테 물어는 봤어요? 셈…"| n2
  n0 -->|"4. (더 말하지 않고 물러난다)"| n3
  n4 -->|"🔒1. 그 땅 사람들은 살았어요. 땅만 …"| n5
  n4 -->|"2. 그럼 이제 왕한테 줄 것도 없네요…"| n6
  n4 -->|"3. (외투의 흙을 본다. 말하지 않는…"| n0
  n5 -->|"1. 다음에 보면 먼저 숙여요."| n0
  n6 -->|"1. (사슬에서 눈을 뗀다)"| n0
  n7 -->|"1. 땅이 먹힌 건 당신 탓이 아니에요…"| n0
  n7 -->|"2. (적지 않았다는 뜻으로 고개를 젓…"| n0
  n8 -->|"1. 한 번 해 봐서 알아요. 두 번은…"| n9
  n8 -->|"2. (묶인 사람들 쪽으로 반걸음 옮겨…"| n0
  n9 -->|"1. 잠이 안 오는 게 맞는 거예요."| n0
  n10 -->|"1. 지금 찾으러 올라가는 길이에요. …"| n11
  n10 -->|"2. 아직이요."| n0
  n11 -->|"1. 금방 다녀올게요."| n0
  n12 -->|"🔒1. 등을 넘겨줬어요. 이제 앉아 있어…"| n13
  n12 -->|"🔒2. 아직 등을 들고 있어요. 다 나갈…"| n14
  n13 -->|"🔒1. 부인 편지도 읽었어요."| n15
  n13 -->|"2. (종이를 다 읽을 때까지 기다린다…"| n16
  n14 -->|"🔒1. 부인 편지도 읽었어요."| n15
  n14 -->|"2. (종이를 손에 쥐여 준다)"| n16
  n15 -->|"1. 하나부터 세면 돼요. 지금이라도."| n16
  n16 -->|"1. 그러라고 적는 거예요, 이름은."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_odric.json:13` · 화자 오드릭 바르탄

> 「[stern]이제 차릴 체면도 없으니 말은 놓겠다. 땅은 하루에 한 마지기씩 사라지고, 그 위에 이천 명이 산다. 열을 주면 이천이 산다는 셈을 나는 15년 동안 해 왔다. 틀렸다고 말하려거든 다른 셈을 가져와라.[/stern]」

조건부 대사 — `leonic_opened_land`일 때 위 글 대신:

> 오드릭의 손에 빈 사슬이 들려 있습니다. 어디에 내려놓아야 할지 찾지 못한 사람 같습니다. 「[tired]내 셈은 끝났다. 땅은 그 아이가 맡았고, 나는 이제 더할 것도 뺄 것도 없다. 할 말이 남았나.[/tired]」

조건부 대사 — `odric_freed_ten`일 때 위 글 대신:

> 풀린 사슬이 바닥에 놓여 있고, 오드릭은 그 옆에 종이를 들고 서 있습니다. 헌납이 아니라 이름이 적힌 쪽을 앞으로 하고 있습니다. 「열은 셈에서 뺐다. 이제 이천을 살릴 셈이 없다. …이상하군. [slow]숨은 더 잘 쉬어진다.[/slow]」

조건부 대사 — `odric_wrote_names`일 때 위 글 대신:

> 오드릭은 이름 적은 종이를 외투 안주머니에 넣었다가 도로 꺼내기를 되풀이합니다. 「[sad]열을 주면 이천이 산다. 그 셈은 아직 틀리지 않았다. 틀리지 않았는데… 이름을 알고 나니 입으로 못 하겠군.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (장부의 마지막 장을 내민다) | `vartan_last_page` 그리고 꺼짐(`odric_page_returned`) | → [page](#node-page) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 레오닉이 벌써 다른 셈을 가져왔잖아요. | `leonic_opened_land` | → [opened](#node-opened) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 그 열 명한테 물어는 봤어요? 셈에 들어가겠냐고? | — | → [ten](#node-ten) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 4 | (더 말하지 않고 물러난다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |

### node opened

`data/dialogues/calledan_odric.json:14` · 화자 오드릭 바르탄 · **대화 끝**

> 오드릭이 손에 든 빈 사슬을 내려다봅니다. 「[tired]그래. 그 아이는 [b]이천 열 명[/b]을 다 세더군. 나는 늘 열을 빼 놓고 나서 세기 시작했는데.[/tired]」

### node ten

`data/dialogues/calledan_odric.json:22` · 화자 오드릭 바르탄 · **대화 끝**

> 사슬 고리를 하나씩 넘기던 오드릭의 엄지가 세 번째 고리에서 멎습니다. 「이 여자 이름이 '하나'다. 딸이 둘이고. 묻지는 않았다. 물었으면 데려오지 못했을 테니까.」

### node bye

`data/dialogues/calledan_odric.json:30` · 화자 오드릭 바르탄 · **대화 끝**

> 「[stern]문이 열리거든 비켜서 있어라. 치를 것은 내가 치른다.[/stern]」

### node lost

`data/dialogues/calledan_odric.json:38` · 화자 오드릭 바르탄

> 오드릭의 외투에 흙이 잔뜩 묻어 있는데, 털어 낼 생각도 하지 않는 모양입니다. 「[tired]어젯밤 종에 장원이 넘어갔다. 집사가 마지막까지 등을 들고 있었다더군. 땅이 없으면 영주도 없어야 셈이 맞는데, 나는 여기 이렇게 서 있다. 남는 수다. [slow]어디에도 못 적는.[/slow][/tired]」

도착 효과: 깃발 켬: [`odric_met_3`](../10_World_State_and_Flags/flags_opqr.md#odric_met_3)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 땅 사람들은 살았어요. 땅만 없는 거예요. | `act1_refugees_saved` | → [people](#node-people) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `38` |
| 2 | 그럼 이제 왕한테 줄 것도 없네요. | — | → [nothing](#node-nothing) | 구현 완료 — 줄거리 시뮬레이션(black, dead, leave) · 엔진 실행 | `38` |
| 3 | (외투의 흙을 본다. 말하지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `38` |

### node people

`data/dialogues/calledan_odric.json:39` · 화자 오드릭 바르탄

> 「[sad]…할다라는 여자가 빈 자루를 들고 지나가면서 나한테 고개를 숙였다. 내가 저 문으로 보내려던 여자다. 내가 답례를 했을 때는 벌써 모퉁이를 돌고 없더군.[/sad]」 이야기하던 오드릭의 고개가 그때처럼 반쯤 숙여지다가 맙니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다음에 보면 먼저 숙여요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, fight, king, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `39` |

### node nothing

`data/dialogues/calledan_odric.json:40` · 화자 오드릭 바르탄

> 「하나 있다. [b]셈하는 버릇.[/b] 땅이 넘어갈 때 그것도 같이 넘어갔으면 했는데, 남더군.」 오드릭은 사슬 끝을 쥔 자기 손을 바라봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사슬에서 눈을 뗀다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, dead, leave) · 엔진 실행 | `40` |

### node ledger

`data/dialogues/calledan_odric.json:41` · 화자 오드릭 바르탄

> 「[stern]장부로 나를 쥐었던 사람들이군. 올해는 한 명도 안 보냈다. 약속은 지켰지. 그랬더니 경계가 석 달 치 땅을 하루에 먹었다. 너희가 가져간 그 장부에, 그 줄도 적어 두었나.[/stern]」

도착 효과: 깃발 켬: [`odric_met_3`](../10_World_State_and_Flags/flags_opqr.md#odric_met_3)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 땅이 먹힌 건 당신 탓이 아니에요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `41` |
| 2 | (적지 않았다는 뜻으로 고개를 젓는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `41` |

### node thanks

`data/dialogues/calledan_odric.json:42` · 화자 오드릭 바르탄

> 「그날 밤 일은 고맙게 생각한다. 일흔으로 칠백을 샀으니 잘된 거래였지. …이번에는 열이다. 같이 서 주겠나. 한 번 해 본 사람이면 두 번째는 싸게 먹힐 거다.」

도착 효과: 깃발 켬: [`odric_met_3`](../10_World_State_and_Flags/flags_opqr.md#odric_met_3)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 번 해 봐서 알아요. 두 번은 못 해요. | — | → [hard](#node-hard) | 구현 완료 — 엔진 실행 | `42` |
| 2 | (묶인 사람들 쪽으로 반걸음 옮겨 선다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `42` |

### node hard

`data/dialogues/calledan_odric.json:43` · 화자 오드릭 바르탄

> 눈을 먼저 피한 쪽은 오드릭입니다. 「[sad]…그런가. 다들 멀쩡히 돌아가길래, 셈을 하고 나서 잠을 못 자는 건 나뿐인 줄 알았는데.[/sad]」

도착 효과: 깃발 켬: [`odric_shaken`](../10_World_State_and_Flags/flags_opqr.md#odric_shaken)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잠이 안 오는 게 맞는 거예요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `43` |

### node seventy

`data/dialogues/calledan_odric.json:44` · 화자 오드릭 바르탄

> 「[stern]일흔을 데려간 사람들이군. 다른 길을 찾아 준다고 했지. 일 년을 주기로 했는데 경계가 먼저 왔다. 그래서, 찾았나.[/stern]」

도착 효과: 깃발 켬: [`odric_met_3`](../10_World_State_and_Flags/flags_opqr.md#odric_met_3)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 지금 찾으러 올라가는 길이에요. 저 탑으로. | — | → [up](#node-up) | 구현 완료 — 엔진 실행 | `44` |
| 2 | 아직이요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `44` |

### node up

`data/dialogues/calledan_odric.json:45` · 화자 오드릭 바르탄

> 오드릭은 코웃음을 치려다가 그만둡니다. 「[tired]…그럼 이 열은 네가 내려올 때까지 세지 않고 있으마. 다만 오래는 못 버틴다. 내가 세지 않아도 땅은 줄어드니까.[/tired]」

도착 효과: 깃발 켬: [`odric_waits`](../10_World_State_and_Flags/flags_opqr.md#odric_waits)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 금방 다녀올게요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `45` |

### node page

`data/dialogues/calledan_odric.json:46` · 화자 오드릭 바르탄

> 오드릭은 종이를 받지 않습니다. 하지만 눈은 벌써 자기 글씨를 알아본 것 같습니다. 「[surprise]…거기까지 다시 갔나. [fade]그럼 엠릭은.[/fade][/surprise]」

도착 효과: 깃발 켬: [`odric_page_returned`](../10_World_State_and_Flags/flags_opqr.md#odric_page_returned) / 깃발 켬: [`odric_met_3`](../10_World_State_and_Flags/flags_opqr.md#odric_met_3) / 경험치 +500(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 등을 넘겨줬어요. 이제 앉아 있어요. | `vs_lamp_carried` | → [page_rest](#node-page_rest) | 구현 완료 — 엔진 실행 | `46` |
| 2 | 아직 등을 들고 있어요. 다 나갈 때까지. | 꺼짐(`vs_lamp_carried`) | → [page_lit](#node-page_lit) | 구현 완료 — 엔진 실행 | `46` |

### node page_rest

`data/dialogues/calledan_odric.json:47` · 화자 오드릭 바르탄

> 「[sad]…내가 앉으라고 해도 안 앉던 사람이다. [slow]삼십 년을.[/slow][/sad]」 오드릭이 이제야 종이를 받습니다. 접어 넣으려고 하지만 접지 못하고, 펼친 채로 그냥 들고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 부인 편지도 읽었어요. | `vartan_mother_letter` | → [page_wife](#node-page_wife) | 구현 완료 — 엔진 실행 | `47` |
| 2 | (종이를 다 읽을 때까지 기다린다) | — | → [page_ten](#node-page_ten) | 구현 완료 — 엔진 실행 | `47` |

### node page_lit

`data/dialogues/calledan_odric.json:48` · 화자 오드릭 바르탄

> 오드릭이 눈을 감습니다. 「[sad]'다 나갔다'고 말해 주지 않고 나왔다. 말해 주는 데 숨 한 번이면 됐는데, [slow]나는 그것도 아꼈군.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 부인 편지도 읽었어요. | `vartan_mother_letter` | → [page_wife](#node-page_wife) | 구현 완료 — 엔진 실행 | `48` |
| 2 | (종이를 손에 쥐여 준다) | — | → [page_ten](#node-page_ten) | 구현 완료 — 엔진 실행 | `48` |

### node page_wife

`data/dialogues/calledan_odric.json:49` · 화자 오드릭 바르탄

> 늘 셈만 하던 목소리가 갈라집니다. 「[sad]첫 줄을 지우려고 했다, 칼로. 종이가 안 지워져서 그림을 그었지. …그 사람이 [tremble]하나부터 세라고 했나.[/tremble] 그래. 그 사람 셈은 늘 그랬다. 나는 뒤에서부터 셌고.[/sad]」

도착 효과: 깃발 켬: [`odric_heard_wife`](../10_World_State_and_Flags/flags_opqr.md#odric_heard_wife)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나부터 세면 돼요. 지금이라도. | — | → [page_ten](#node-page_ten) | 구현 완료 — 엔진 실행 | `49` |

### node page_ten

`data/dialogues/calledan_odric.json:50` · 화자 오드릭 바르탄

> 오드릭이 묶인 열 사람을 돌아봅니다. 「[slow]…이름이 뭔가.[/slow]」 맨 앞사람부터 한 명씩 열 번을 묻고, 종이 뒷면에 하나하나 받아 적습니다. 열 명을 다 적었는데도 펜을 놓지 못합니다. 「[sad]이렇게 적어 놓으니… 못 보내겠군.[/sad]」

도착 효과: 깃발 켬: [`odric_waits`](../10_World_State_and_Flags/flags_opqr.md#odric_waits) / 깃발 켬: [`odric_wrote_names`](../10_World_State_and_Flags/flags_opqr.md#odric_wrote_names)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그러라고 적는 거예요, 이름은. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `50` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [opened](#node-opened) | greet「레오닉이 벌써 다른 셈을 가져왔잖아요.」 | 변화 없음 |
| [ten](#node-ten) | greet「그 열 명한테 물어는 봤어요? 셈에 들어가겠냐고…」 | 변화 없음 |
| [bye](#node-bye) | greet「(더 말하지 않고 물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`odric_met_3`](../10_World_State_and_Flags/flags_opqr.md#odric_met_3) | 이 대화 안에서만 쓰임 |
| [`odric_shaken`](../10_World_State_and_Flags/flags_opqr.md#odric_shaken) | 대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) 선택지 3 — 선택지 조건 |
| [`odric_waits`](../10_World_State_and_Flags/flags_opqr.md#odric_waits) | 대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) 선택지 3 — 선택지 조건 |
| [`odric_page_returned`](../10_World_State_and_Flags/flags_opqr.md#odric_page_returned) | 퀘스트 [등을 켜 둔 집](../05_Quest_Database/sq_swallowed_vartan.md) — 퀘스트 단계 returned (완료) |
| [`odric_heard_wife`](../10_World_State_and_Flags/flags_opqr.md#odric_heard_wife) | ⚠ 쓰는 곳 없음 |
| [`odric_wrote_names`](../10_World_State_and_Flags/flags_opqr.md#odric_wrote_names) | 대화 [gnomon_gate/greet](../04_Dialogue_Database/gnomon_gate.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) 선택지 1 — 선택지 조건 |
