# house_waiting — 차례를 기다리는 두 사람

| 항목 | 내용 |
|---|---|
| 화자 | 차례를 기다리는 두 사람 / Two Waiting Pilgrims |
| 인물 | [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md), [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 13(조건 2, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 7/11 방문 |
| 원본 | `data/dialogues/house_waiting.json` |
| 기획 메모(원본 note_ko) | 저녁의 집 문 앞에서 차례를 기다리는 두 사람(기획서 7-1) — waiting_sent_home(돌아감) · waiting_swapped(번호표를 바꿈) · waiting_went_in |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md)에게 말 걸기(칸 97,128) | 꺼짐(`waiting_sent_home`) | `data/maps/house_of_evening.json:471` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md)에게 말 걸기(칸 98,128) | 꺼짐(`waiting_sent_home`) | `data/maps/house_of_evening.json:472` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `waiting_swapped` | [still](#node-still) | `data/dialogues/house_waiting.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/house_waiting.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" waiting_swapped "| n10
  n0["greet<br/>두 사람이 번호표를 하나씩 쥐고 기다리고…"]
  n1["know<br/>소프: 「안 아프대요.」 옆에 있던 사람…"]
  n2["pair<br/>소프가 옆에 앉은 가렛의 담요를 당겨 덮…<br/>⚑waiting_known"]
  n3["truth<br/>가렛이 번호표를 뒤집어 봅니다. 혹시 그…"]
  n4["winter<br/>두 사람이 그 생각은 못 했다는 듯 서로…"]
  n5(["home<br/>가렛이 번호표를 접어 종이배를 만듭니다.…<br/>⚑waiting_sent_home"])
  class n5 fin
  n6(["swapped<br/>수사가 나와서 삼백십사번을 부르는데 일어…<br/>⚑waiting_swapped"])
  class n6 fin
  n7["unsure<br/>소프는 번호표를 가지런히 모아 쥐고 문을…"]
  n8(["choice<br/>두 사람은 대답하지 않습니다. 소프가 담…<br/>⚑waiting_left_alone"])
  class n8 fin
  n9(["leave<br/>소프: 「저녁은 기다려요. …우리도요.」"])
  class n9 fin
  n10(["still<br/>두 사람이 사백이십칠번 번호표를 부채 삼…"])
  class n10 fin
  n0 -->|"1. 안에서 뭘 하는지 알아요?"| n1
  n0 -->|"2. 둘은 어떤 사이예요?"| n2
  n0 -->|"🔒3. 앞줄 사람들은 닳고 있어요. 팔 …"| n3
  n0 -->|"4. (지나간다)"| n9
  n1 -->|"1. 그것만 듣고요?"| n0
  n2 -->|"1. 그럼 겨울은 아직 안 온 거네요.…"| n4
  n2 -->|"2. (담요를 여며 준다)"| n0
  n3 -->|"🔒1. 여기서는 말할 사람이 있잖아요."| n5
  n3 -->|"2. 성공: 피 쪽은 약이 있어요. 고요한 게…  의학 지혜 DC 13 "| n5
  n3 -.->|"2. 실패: 피 쪽은 약이 있어요. 고요한 게…"| n7
  n3 -->|"3. 성공: (이야기하는 사이 번호표 둘을 맨…  손재주 민첩 DC 13 "| n6
  n3 -.->|"3. 실패: (이야기하는 사이 번호표 둘을 맨…"| n7
  n3 -->|"4. 선택은 두 분이 하세요."| n8
  n4 -->|"1. 가을엔 할 일이 많죠."| n0
  n7 -->|"1. 선택은 두 분이 하세요."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/house_waiting.json:21` · 화자 차례를 기다리는 두 사람

> 두 사람이 번호표를 하나씩 쥐고 기다리고 있습니다. 삼백십사번과 삼백십오번입니다. 둘 다 기침을 하는데, 한 사람이 조금 더 심합니다. 소프: 「앞에 한 분 남았어요. 한 달 기다렸는데 이제 한 분. …막상 가까우니까 이상하네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안에서 뭘 하는지 알아요? | — | → [know](#node-know) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 2 | 둘은 어떤 사이예요? | — | → [pair](#node-pair) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `35` |
| 3 | 앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보여요. | (`house_saw_rows` 또는 `shelter_fading` 또는 `house_truth_seen`) | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |
| 4 | (지나간다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `52` |

### node know

`data/dialogues/house_waiting.json:61` · 화자 차례를 기다리는 두 사람

> 소프: 「안 아프대요.」 옆에 있던 사람도 고개를 끄덕이며 똑같이 말합니다. 가렛: 「안 아프대요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그것만 듣고요? | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `68` |

### node pair

`data/dialogues/house_waiting.json:77` · 화자 차례를 기다리는 두 사람

> 소프가 옆에 앉은 가렛의 담요를 당겨 덮어 줍니다. 소프: 「[smile]여기서 만났어요. 그쪽은 가슴, 이쪽은 피. 의사가 둘 다 겨울까지랬어요. 겨울이 안 와서 이러고 있죠.[/smile]」

도착 효과: 깃발 켬: [`waiting_known`](../10_World_State_and_Flags/flags_wxyz.md#waiting_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 겨울은 아직 안 온 거네요. 둘 다. | — | → [winter](#node-winter) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `90` |
| 2 | (담요를 여며 준다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `97` |

### node truth

`data/dialogues/house_waiting.json:106` · 화자 차례를 기다리는 두 사람

> 가렛이 번호표를 뒤집어 봅니다. 혹시 그런 말이 적혀 있나 본 모양인데, 뒷면에는 아무 글도 없습니다. 가렛: 「[tired]…닳는다고요.[/tired]」 먼저 웃어 버린 건 소프입니다. 웃음에 기침이 섞입니다. 소프: 「[grin]그럼 여기서 닳으나 저기서 닳으나. 저기는 서서 닳네요. 지랄, 다리 아프게.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기서는 말할 사람이 있잖아요. | `waiting_known` | → [home](#node-home) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `113` |
| 2 | 피 쪽은 약이 있어요. 고요한 게 아니라 낫는 약이요. | 🎲 의학(지혜) DC 13 | 성공 → [home](#node-home)<br>실패 → [unsure](#node-unsure)<br>실패 대답: 약 이야기를 꺼냈지만, 무슨 약이냐는 물음에 당신의 대답이 조금 늦습니다. 소프는 그 틈을 알아차리고 웃어 줍니다. 소프: 「[smile]의사도 꼭 거기서 말이 느려졌어요. 마음은 고마워요. 그래도… 여긴 안 아프다고, 바로 대답해 줬거든요.[/smile]」 소프의 눈이 다시 문으로 갑니다. | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `123` |
| 3 | (이야기하는 사이 번호표 둘을 맨 뒷번호와 바꿔 놓는다) | 🎲 손재주(민첩) DC 13 | 성공 → [swapped](#node-swapped)<br>실패 → [unsure](#node-unsure)<br>실패 대답: 번호표에 손을 뻗는데, 소프의 손이 그 위를 먼저 덮습니다. 화를 내는 것 같지는 않습니다. 소프: 「한 달을 쥐고 있었어요. 자면서도요. 그러니까 알아요, 누가 만지면. …마음은 고마워요.」 소프는 번호표 둘을 가지런히 모아 쥐고 문을 봅니다. | 구현 완료 — 엔진 실행 | `136` |
| 4 | 선택은 두 분이 하세요. | — | → [choice](#node-choice) | 구현 완료 — 엔진 실행 | `149` |

### node winter

`data/dialogues/house_waiting.json:158` · 화자 차례를 기다리는 두 사람

> 두 사람이 그 생각은 못 했다는 듯 서로를 봅니다. 가렛: 「[surprise]…그러네. 의사 말대로면 우린 아직 가을이네요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 가을엔 할 일이 많죠. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `165` |

### node home

`data/dialogues/house_waiting.json:174` · 화자 차례를 기다리는 두 사람 · **대화 끝**

> 가렛이 번호표를 접어 종이배를 만듭니다. 가렛: 「…바르탄까지 이틀이죠. 이틀은 가 봤으니까. 죽을 때 죽더라도 앉아서 죽어야지, 서서가 뭐야.」 옆을 보니 소프는 벌써 담요를 개고 있습니다.

도착 효과: 깃발 켬: [`waiting_sent_home`](../10_World_State_and_Flags/flags_wxyz.md#waiting_sent_home) / 경험치 +150(맵별 배율 적용) / 공동체 평판 +1: 순례자들 — 저녁의 집 앞에서 두 사람을 돌려보냈다

### node swapped

`data/dialogues/house_waiting.json:201` · 화자 차례를 기다리는 두 사람 · **대화 끝**

> 수사가 나와서 삼백십사번을 부르는데 일어서는 사람이 없습니다. 가렛이 제 번호표를 내려다봅니다. 거기에는 [b]사백이십칠[/b]이라고 적혀 있습니다. 가렛: 「[surprise]…어. 한참 남았네.[/surprise]」 소프: 「[surprise]아이고, 다행—[/surprise]」 소프는 어깨에서 힘이 쭉 빠졌다가, 얼른 제 입을 막습니다.

도착 효과: 깃발 켬: [`waiting_swapped`](../10_World_State_and_Flags/flags_wxyz.md#waiting_swapped) / 경험치 +150(맵별 배율 적용)

### node unsure

`data/dialogues/house_waiting.json:219` · 화자 차례를 기다리는 두 사람

> 소프는 번호표를 가지런히 모아 쥐고 문을 봅니다. 소프: 「마음은 고마워요. 그래도… 한 달을 기다렸으니까요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 선택은 두 분이 하세요. | — | → [choice](#node-choice) | 구현 완료 — 엔진 실행 | `226` |

### node choice

`data/dialogues/house_waiting.json:235` · 화자 차례를 기다리는 두 사람 · **대화 끝**

> 두 사람은 대답하지 않습니다. 소프가 담요를 당겨 가렛의 어깨까지 덮어 줄 뿐입니다.

도착 효과: 깃발 켬: [`waiting_left_alone`](../10_World_State_and_Flags/flags_wxyz.md#waiting_left_alone)

### node leave

`data/dialogues/house_waiting.json:249` · 화자 차례를 기다리는 두 사람 · **대화 끝**

> 소프: 「저녁은 기다려요. …우리도요.」

### node still

`data/dialogues/house_waiting.json:257` · 화자 차례를 기다리는 두 사람 · **대화 끝**

> 두 사람이 사백이십칠번 번호표를 부채 삼아 부치고 있습니다. 소프: 「[smile]아직 멀었대요. 어제는 둘이 노래를 했어요. 가사를 다 까먹어서 그냥 소리만요.[/smile]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [home](#node-home) | greet「앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보…」 → truth「여기서는 말할 사람이 있잖아요.」 | 깃발 켬: [`waiting_sent_home`](../10_World_State_and_Flags/flags_wxyz.md#waiting_sent_home)<br>경험치 +150(맵별 배율 적용)<br>공동체 평판 +1: 순례자들 — 저녁의 집 앞에서 두 사람을 돌려보냈다 |
| [swapped](#node-swapped) | greet「앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보…」 → truth「(이야기하는 사이 번호표 둘을 맨 뒷번호와 바꿔…」(성공) | 깃발 켬: [`waiting_swapped`](../10_World_State_and_Flags/flags_wxyz.md#waiting_swapped)<br>경험치 +150(맵별 배율 적용) |
| [choice](#node-choice) | greet「앞줄 사람들은 닳고 있어요. 팔 건너로 손이 보…」 → truth「선택은 두 분이 하세요.」 | 깃발 켬: [`waiting_left_alone`](../10_World_State_and_Flags/flags_wxyz.md#waiting_left_alone) |
| [leave](#node-leave) | greet「(지나간다)」 | 변화 없음 |
| [still](#node-still) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`waiting_known`](../10_World_State_and_Flags/flags_wxyz.md#waiting_known) | 이 대화 안에서만 쓰임 |
| [`waiting_sent_home`](../10_World_State_and_Flags/flags_wxyz.md#waiting_sent_home) | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [차례를 기다리는 소프](../03_NPC_Database/house_of_evening__pilgrim_2.md)(`pilgrim_2`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [차례를 기다리는 가렛](../03_NPC_Database/house_of_evening__pilgrim_3.md)(`pilgrim_3`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`waiting_swapped`](../10_World_State_and_Flags/flags_wxyz.md#waiting_swapped) | 이 대화 안에서만 쓰임 |
| [`waiting_left_alone`](../10_World_State_and_Flags/flags_wxyz.md#waiting_left_alone) | ⚠ 쓰는 곳 없음 |
