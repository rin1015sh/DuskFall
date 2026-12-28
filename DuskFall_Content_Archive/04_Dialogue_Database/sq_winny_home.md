# sq_winny_home — 위니

| 항목 | 내용 |
|---|---|
| 화자 | 위니 / Winny |
| 인물 | [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 10(조건 4, 판정 0) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 3/11 방문 |
| 원본 | `data/dialogues/sq_winny_home.json` |
| 기획 메모(원본 note_ko) | 빨간 문 앞. 집에는 아무도 없다 → 집에 두기·사당에 맡기기·엄마 찾기(농가 지하실). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)에게 말 걸기(칸 63,110) | `wn_shrine` | `data/maps/ashbrook_vale.json:646` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)에게 말 걸기(칸 47,80) | `wn_latched` | `data/maps/ashbrook_vale.json:658` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)에게 말 걸기(칸 45,83) | `wn_walk` 그리고 꺼짐(`wn_latched`) 그리고 꺼짐(`wn_shrine`) | `data/maps/ashbrook_vale.json:670` |
| 구역 진입: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 구역 「빨간 문 집」(`red_door`) · 필요한 인물 `winny_door` | `wn_walk` 그리고 꺼짐(`wn_home`) | `data/dialogues/sq_winny_home.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wn_mother` 그리고 `wn_done` | [home](#node-home) | `data/dialogues/sq_winny_home.json:6` |
| 2 | `wn_done` | [home_wait](#node-home_wait) | `data/dialogues/sq_winny_home.json:6` |
| 3 | `wn_home` | [wait](#node-wait) | `data/dialogues/sq_winny_home.json:6` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [door](#node-door) | `data/dialogues/sq_winny_home.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wn_mother  그리고  wn_done "| n9
  S -->|" wn_done "| n10
  S -->|" wn_home "| n1
  n0["door<br/>「빨간 문!」 아이가 앞으로 달려 나가 …<br/>⚑wn_home"]
  n1["wait<br/>아이가 문지방에 앉아 콩이를 끌어안고 있…"]
  n2["inside<br/>식탁에 식은 죽 두 그릇이 있고, 그 옆…<br/>⚑wn_clue"]
  n3["where<br/>「몰라. 내가 뛰어서 그래.」 아이가 문…"]
  n4(["find<br/>「약속.」 아이가 새끼손가락을 내밉니다.…"])
  class n4 fin
  n5(["latch<br/>당신은 콩이의 줄을 풀고, 물과 빵을 아…<br/>⚑wn_done<br/>⚑wn_latched"])
  class n5 fin
  n6(["shrine<br/>당신은 문에 쪽지를 끼워 둡니다. 아이는…<br/>⚑wn_done<br/>⚑wn_shrine"])
  class n6 fin
  n7(["soon<br/>아이가 벌떡 일어섭니다. 그 순간 콩이가…<br/>⚑wn_done"])
  class n7 fin
  n8(["ok<br/>「응. 콩이랑 있을게.」 콩이가 대답하듯…"])
  class n8 fin
  n9(["home<br/>위니가 콩이의 배를 베고 누워 있습니다.…"])
  class n9 fin
  n10(["home_wait<br/>위니가 콩이를 끌어안고 있습니다. 「암호…"])
  class n10 fin
  n0 -->|"1. 잠깐만. 안을 먼저 볼게."| n2
  n0 -->|"2. 엄마가 어디 가셨을까?"| n3
  n1 -->|"🔒1. 엄마는 농가 지하실에 계셔. 곧 …"| n7
  n1 -->|"🔒2. 집 안에서 문 걸고 기다려. 콩이…"| n5
  n1 -->|"🔒3. 언덕 너머 사당에 가 있자. 거기…"| n6
  n1 -->|"🔒4. 찾고 있어. 조금만 기다려."| n8
  n2 -->|"1. 엄마는 널 찾으러 가셨어. 내가 …"| n4
  n2 -->|"2. 집 안에서 문 걸고 기다려. 콩이…"| n5
  n2 -->|"3. 언덕 너머 사당에 가 있자. 거기…"| n6
  n3 -->|"1. 안을 먼저 볼게. 뭐가 있을지도 …"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node door

`data/dialogues/sq_winny_home.json:11` · 화자 위니

> 「[surprise]빨간 문![/surprise]」 아이가 앞으로 달려 나가 두 손으로 문을 두드립니다. 「엄마! 나 왔어! 엄마아!」 아무도 나오지 않습니다. 문은 열려 있고, 안에는 불이 켜져 있습니다.

도착 효과: 깃발 켬: [`wn_home`](../10_World_State_and_Flags/flags_wxyz.md#wn_home)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 잠깐만. 안을 먼저 볼게. | — | → [inside](#node-inside) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 엄마가 어디 가셨을까? | — | → [where](#node-where) | 구현 완료 — 엔진 실행 | `11` |

### node wait

`data/dialogues/sq_winny_home.json:12` · 화자 위니

> 아이가 문지방에 앉아 콩이를 끌어안고 있습니다. 「엄마 찾았어?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄마는 농가 지하실에 계셔. 곧 오실 거야. | `wn_mother` | → [soon](#node-soon) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 집 안에서 문 걸고 기다려. 콩이랑 같이. | 꺼짐(`wn_mother`) | → [latch](#node-latch) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 언덕 너머 사당에 가 있자. 거기는 어른이 있어. | 꺼짐(`wn_mother`) | → [shrine](#node-shrine) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 찾고 있어. 조금만 기다려. | 꺼짐(`wn_mother`) | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `12` |

### node inside

`data/dialogues/sq_winny_home.json:13` · 화자 위니

> 식탁에 식은 죽 두 그릇이 있고, 그 옆에 쪽지가 놓여 있습니다. 「[letter]위니야. 엄마는 너를 찾으러 나간다. 네가 먼저 오면 문 걸고, 콩이 풀어 주고, 할아버지 방에 있어. / 탄 농가까지만 보고 올게. [b]해 지기 전에는 돌아온다.[/b][/letter]」 해는 벌써 몇 해째 지지 않고 있습니다.

도착 효과: 깃발 켬: [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄마는 널 찾으러 가셨어. 내가 모셔 올게. 집 안에서 기다려. | — | → [find](#node-find) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 집 안에서 문 걸고 기다려. 콩이랑 같이. | — | → [latch](#node-latch) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 3 | 언덕 너머 사당에 가 있자. 거기는 어른이 있어. | — | → [shrine](#node-shrine) | 구현 완료 — 엔진 실행 | `13` |

### node where

`data/dialogues/sq_winny_home.json:14` · 화자 위니

> 「[sad]몰라. 내가 뛰어서 그래.[/sad]」 아이가 문고리를 놓지 않습니다. 「집에 있을 줄 알았어. 집에는 있어야 되잖아.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안을 먼저 볼게. 뭐가 있을지도 몰라. | — | → [inside](#node-inside) | 구현 완료 — 엔진 실행 | `14` |

### node find

`data/dialogues/sq_winny_home.json:15` · 화자 위니 · **대화 끝**

> 「[b]약속.[/b]」 아이가 새끼손가락을 내밉니다. 콩이까지 앞발을 듭니다. 쪽지대로라면 어머니는 서쪽의 불탄 농가로 갔습니다.

### node latch

`data/dialogues/sq_winny_home.json:16` · 화자 위니 · **대화 끝**

> 당신은 콩이의 줄을 풀고, 물과 빵을 아이의 손이 닿는 곳에 내려놓습니다. 문이 닫히고, 안에서 빗장 거는 소리가 납니다. 이어서 작은 목소리가 들립니다. 「[whisper]콩이야, 이제 우리가 지키는 거야.[/whisper]」

도착 효과: 깃발 켬: [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) / 깃발 켬: [`wn_latched`](../10_World_State_and_Flags/flags_wxyz.md#wn_latched) / 경험치 +60(맵별 배율 적용)

### node shrine

`data/dialogues/sq_winny_home.json:17` · 화자 위니 · **대화 끝**

> 당신은 문에 쪽지를 끼워 둡니다. 아이는 할아버지 방에서 붓 하나를 들고 나옵니다. 사당에서는 솥 끓는 냄새가 나고, 아이는 콩이와 나란히 앉아 그릇을 받습니다. 「엄마가 쪽지 보겠지? 문이 빨가니까. [slow]멀리서도 보여.[/slow]」

도착 효과: 깃발 켬: [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) / 깃발 켬: [`wn_shrine`](../10_World_State_and_Flags/flags_wxyz.md#wn_shrine) / 경험치 +60(맵별 배율 적용)

### node soon

`data/dialogues/sq_winny_home.json:18` · 화자 위니 · **대화 끝**

> 아이가 벌떡 일어섭니다. 그 순간 콩이가 귀를 세우더니, 줄을 끊을 기세로 서쪽 길을 향해 뜁니다. 그쪽에서 한 여자가 치맛자락을 움켜쥐고 달려오고 있습니다. 「[shout]엄마아![/shout]」 둘 다 너무 빨리 뛰어서, 부딪히듯 껴안습니다.

도착 효과: 깃발 켬: [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) / 경험치 +90(맵별 배율 적용)

### node ok

`data/dialogues/sq_winny_home.json:19` · 화자 위니 · **대화 끝**

> 「응. 콩이랑 있을게.」 콩이가 대답하듯 한 번 짖습니다.

### node home

`data/dialogues/sq_winny_home.json:20` · 화자 위니 · **대화 끝**

> 위니가 콩이의 배를 베고 누워 있습니다. 「[smile]엄마가 그러는데, 이제 뛰지 말래. 걸어도 된대.[/smile]」

### node home_wait

`data/dialogues/sq_winny_home.json:21` · 화자 위니 · **대화 끝**

> 위니가 콩이를 끌어안고 있습니다. 「[whisper]암호.[/whisper] …콩이. 맞았어. 들어와도 돼.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [find](#node-find) | door「잠깐만. 안을 먼저 볼게.」 → inside「엄마는 널 찾으러 가셨어. 내가 모셔 올게. 집…」 | 변화 없음 |
| [latch](#node-latch) | wait「집 안에서 문 걸고 기다려. 콩이랑 같이.」 | 깃발 켬: [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done)<br>깃발 켬: [`wn_latched`](../10_World_State_and_Flags/flags_wxyz.md#wn_latched)<br>경험치 +60(맵별 배율 적용) |
| [shrine](#node-shrine) | wait「언덕 너머 사당에 가 있자. 거기는 어른이 있어…」 | 깃발 켬: [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done)<br>깃발 켬: [`wn_shrine`](../10_World_State_and_Flags/flags_wxyz.md#wn_shrine)<br>경험치 +60(맵별 배율 적용) |
| [soon](#node-soon) | wait「엄마는 농가 지하실에 계셔. 곧 오실 거야.」 | 깃발 켬: [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done)<br>경험치 +90(맵별 배율 적용) |
| [ok](#node-ok) | wait「찾고 있어. 조금만 기다려.」 | 변화 없음 |
| [home](#node-home) | 바로 | 변화 없음 |
| [home_wait](#node-home_wait) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wn_home`](../10_World_State_and_Flags/flags_wxyz.md#wn_home) | 대화 [sq_haslow/red](../04_Dialogue_Database/sq_haslow.md#node-red) 선택지 1 — 선택지 조건<br>대화 [sq_mariel/hide](../04_Dialogue_Database/sq_mariel.md#node-hide) 선택지 1 — 선택지 조건<br>대화 [sq_mariel/hide](../04_Dialogue_Database/sq_mariel.md#node-hide) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 home |
| [`wn_clue`](../10_World_State_and_Flags/flags_wxyz.md#wn_clue) | 퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 clue |
| [`wn_done`](../10_World_State_and_Flags/flags_wxyz.md#wn_done) | 대화 [sq_haslow/red](../04_Dialogue_Database/sq_haslow.md#node-red) 선택지 1 — 선택지 조건<br>대화 [sq_haslow/truth](../04_Dialogue_Database/sq_haslow.md#node-truth) 선택지 1 — 선택지 조건<br>대화 [sq_mariel](../04_Dialogue_Database/sq_mariel.md) — 시작 노드 갈림(thanks)<br>대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(again)<br>대화 [sq_winny_market](../04_Dialogue_Database/sq_winny_market.md) — 시작 노드 갈림(both)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [마리엘](../03_NPC_Database/ashbrook_vale__mariel_home.md)(`mariel_home`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [위니](../03_NPC_Database/lent_market__winny_market.md)(`winny_market`) — 인물·적 등장 조건<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 done_all (완료)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 done_latch (완료)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 done_shrine (완료) |
| [`wn_latched`](../10_World_State_and_Flags/flags_wxyz.md#wn_latched) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_in`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_door`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 done_latch (완료) |
| [`wn_shrine`](../10_World_State_and_Flags/flags_wxyz.md#wn_shrine) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md)(`bean_shrine`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [콩이](../03_NPC_Database/ashbrook_vale__bean_shrine.md)(`bean`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_shrine`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_door`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 done_shrine (완료) |
