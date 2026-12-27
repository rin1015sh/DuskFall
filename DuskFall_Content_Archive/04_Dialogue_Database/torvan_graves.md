# torvan_graves — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 14 · 선택지 20(조건 9, 판정 1) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 20/20 실행, 줄거리 시뮬레이션이 노드 6/14 방문 |
| 원본 | `data/dialogues/torvan_graves.json` |
| 기획 메모(원본 note_ko) | [1-04b] 사당 동쪽에서 행렬 사람 열셋을 묻는 토르방(torvan_met 뒤 옮겨 온다). 마지막 무덤을 같이 파고(torvan_graves_done) 마음이 기울었으면(warm:torvan) 제 조건을 내걸고 합류. 아니면 따로 길을 가서 바르탄 영지에서 한 번 더(recruit_torvan_march). 위협하면 일찍 오지만 torvan_coerced. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)에게 말 걸기(칸 85,104) | 꺼짐(`torvan_recruited`) 그리고 꺼짐(`torvan_at_march`) 그리고 `torvan_met` | `data/maps/ashbrook_vale.json:691` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/torvan_graves.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>토르방이 삽을 땅에 꽂습니다. 흙더미가 …"]
  n1["dig<br/>둘이서 파니 금방입니다. 마지막 사람을 …<br/>⚑torvan_graves_done"]
  n2["ask<br/>「아직 하나 남았다고 했다.」 토르방이 …"]
  n3(["ask_cold<br/>「너를 모르겠다.」 나쁜 말은 아닙니다.…<br/>⚑torvan_unsure"])
  class n3 fin
  n4["ask_warm<br/>토르방은 대답하기 전에 당신을 한참 봅니…"]
  n5(["join<br/>「…세어 보겠다.」 토르방이 절뚝이며 당…<br/>⚑torvan_recruited<br/>＋동료"])
  class n5 fin
  n6(["join_honest<br/>「그게 낫군.」 토르방이 절뚝이며 당신 …<br/>⚑torvan_recruited<br/>＋동료"])
  class n6 fin
  n7["cargo<br/>토르방의 삽이 멈춥니다. 「밀가루라고 했…<br/>⚑torvan_knows_cargo"]
  n8["freed<br/>「…둘.」 토르방이 흙더미를 세던 눈으로…<br/>⚑torvan_told_freed"]
  n9["horse<br/>「…그거.」 말보다 손이 먼저 나옵니다.…<br/>⚑torvan_horse_returned"]
  n10["leg<br/>토르방이 삽에 기대서 다리를 내밉니다. …<br/>⚑torvan_leg_tended"]
  n11(["forced<br/>토르방이 빈 구덩이를 봅니다. 그다음 당…<br/>⚑torvan_recruited<br/>⚑torvan_coerced<br/>＋동료"])
  class n11 fin
  n12(["forced_no<br/>「어디 안 가지.」 토르방이 삽을 고쳐 …<br/>⚑torvan_pushed"])
  class n12 fin
  n13(["leave<br/>「그래.」 등 뒤에서 다시 삽질 소리가 …"])
  class n13 fin
  n0 -->|"🔒1. (말없이 삽을 하나 더 집는다)"| n1
  n0 -->|"🔒2. 같이 가자는 말, 아직 유효해요."| n2
  n0 -->|"🔒3. 같이 가자는 말, 아직 유효해요."| n4
  n0 -->|"🔒4. 같이 가자는 말, 아직 유효해요."| n3
  n0 -->|"🔒5. 창살 달린 마차요. 저, 거기 실…"| n7
  n0 -->|"🔒6. 지하에 있던 사람을 둘 꺼냈어요.…"| n8
  n0 -->|"🔒7. 이거, 행렬 짐에서 나왔어요. (…"| n9
  n0 -->|"🔒8. 다리 좀 봐요. 삽질하느라 또 벌…"| n10
  n0 -->|"🔒9. 성공: 일어나. 죽은 놈들은 어디 안 가…  위협 매력 DC 14 "| n11
  n0 -.->|"🔒9. 실패: 일어나. 죽은 놈들은 어디 안 가…"| n12
  n0 -->|"10. 방해 안 할게요."| n13
  n1 -->|"1. (다른 이야기를 꺼낸다)"| n0
  n2 -->|"1. (다른 이야기를 꺼낸다)"| n0
  n2 -->|"2. 다 묻으면 다시 올게요."| n13
  n4 -->|"1. 그럴게요. 몇 번을 물어도요."| n5
  n4 -->|"2. 대답 못 할 때도 있을 거예요. …"| n6
  n4 -->|"3. 조건은 안 받아요."| n3
  n7 -->|"1. (그가 다시 삽을 들 때까지 기다…"| n0
  n8 -->|"1. (다른 이야기를 꺼낸다)"| n0
  n9 -->|"1. (다른 이야기를 꺼낸다)"| n0
  n10 -->|"1. (다른 이야기를 꺼낸다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/torvan_graves.json:9` · 화자 토르방 하르크

> 토르방이 삽을 땅에 꽂습니다. 흙더미가 나란히 늘어섰는데, 맨 끝 구덩이는 아직 비어 있습니다. 「열둘. 하나 남았다. …따라왔나.」

조건부 대사 — `torvan_graves_done`일 때 위 글 대신:

> 흙더미 열셋 앞에 토르방이 서 있습니다. 삽은 내려놓았는데, 떠나지는 않았습니다. 「…뭐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (말없이 삽을 하나 더 집는다) | 꺼짐(`torvan_graves_done`) | → [dig](#node-dig) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 같이 가자는 말, 아직 유효해요. | 꺼짐(`torvan_graves_done`) | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 같이 가자는 말, 아직 유효해요. | `torvan_graves_done` 그리고 [마음이 기욺(호감 +2 이상): torvan] | → [ask_warm](#node-ask_warm) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 4 | 같이 가자는 말, 아직 유효해요. | `torvan_graves_done` 그리고 꺼짐([마음이 기욺(호감 +2 이상): torvan]) | → [ask_cold](#node-ask_cold) | 구현 완료 — 엔진 실행 | `13` |
| 5 | 창살 달린 마차요. 저, 거기 실려 왔어요. | `tc_prisoner` 그리고 꺼짐(`torvan_knows_cargo`) | → [cargo](#node-cargo) | 구현 완료 — 엔진 실행 | `14` |
| 6 | 지하에 있던 사람을 둘 꺼냈어요. 살아 있어요. | `tc_freed_corin` 그리고 `torvan_knows_cargo` 그리고 꺼짐(`torvan_told_freed`) | → [freed](#node-freed) | 구현 완료 — 엔진 실행 | `15` |
| 7 | 이거, 행렬 짐에서 나왔어요. (나무 말 인형) | `found_wooden_horse` 그리고 꺼짐(`torvan_horse_returned`) | → [horse](#node-horse) | 구현 완료 — 엔진 실행 | `16` |
| 8 | 다리 좀 봐요. 삽질하느라 또 벌어졌잖아요. | 꺼짐(`torvan_leg_tended`) | → [leg](#node-leg) | 구현 완료 — 엔진 실행 | `17` |
| 9 | 일어나. 죽은 놈들은 어디 안 가. 네 칼이 필요해. | 꺼짐(`torvan_pushed`)<br>🎲 위협(매력) DC 14 | 성공 → [forced](#node-forced)<br>실패 → [forced_no](#node-forced_no) | 구현 완료 — 줄거리 시뮬레이션(min, min_fight, side, side_fight) · 엔진 실행 | `18` |
| 10 | 방해 안 할게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node dig

`data/dialogues/torvan_graves.json:21` · 화자 토르방 하르크

> 둘이서 파니 금방입니다. 마지막 사람을 내리고 흙을 덮을 때까지 토르방은 한마디도 하지 않습니다. 삽을 털면서야 입을 엽니다. 「하몬 자리도 파 뒀다. 며칠 못 갈 거다. …너, 삽질은 못하는군.」

도착 효과: 깃발 켬: [`torvan_graves_done`](../10_World_State_and_Flags/flags_stuv.md#torvan_graves_done) / 동료 관계(본 일의 표식): 희생(`sacrifice`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `22` |

### node ask

`data/dialogues/torvan_graves.json:24` · 화자 토르방 하르크

> 「아직 하나 남았다고 했다.」 토르방이 다시 삽을 듭니다. 「이걸 두고 가면, 나는 두 번 두고 간 놈이 된다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `25` |
| 2 | 다 묻으면 다시 올게요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `26` |

### node ask_cold

`data/dialogues/torvan_graves.json:28` · 화자 토르방 하르크 · **대화 끝**

> 「[stern]너를 모르겠다.[/stern]」 나쁜 말은 아닙니다. 정말로 모르겠다는 얼굴입니다. 「나는 한 번 안 묻고 따라갔다가 저 꼴을 봤다. 이번엔 보고 정한다. …바르탄 영지까지는 같은 길이다. 따로 간다.」

도착 효과: 깃발 켬: [`torvan_unsure`](../10_World_State_and_Flags/flags_stuv.md#torvan_unsure)

### node ask_warm

`data/dialogues/torvan_graves.json:29` · 화자 토르방 하르크

> 토르방은 대답하기 전에 당신을 한참 봅니다. 길에서 만난 뒤로 당신이 한 일을 하나씩 되짚는 눈입니다. 그러고는 삽을 흙더미 옆에 눕히고 칼을 집습니다. 「조건이 있다. 무슨 짐인지 모르고는 안 나른다. 누굴 치는지 모르고는 안 친다. [b]묻는 말엔 대답해라.[/b]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럴게요. 몇 번을 물어도요. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `30` |
| 2 | 대답 못 할 때도 있을 거예요. 그때는 그렇다고 말할게요. | — | → [join_honest](#node-join_honest) | 구현 완료 — 엔진 실행 | `31` |
| 3 | 조건은 안 받아요. | — | → [ask_cold](#node-ask_cold) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `32` |

### node join

`data/dialogues/torvan_graves.json:34` · 화자 토르방 하르크 · **대화 끝**

> 「[smile]…세어 보겠다.[/smile]」 토르방이 절뚝이며 당신 왼쪽에 섭니다. 「왼쪽은 비워 둬라. 내 자리다.」

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 동료 영입: 토르방 하르크

### node join_honest

`data/dialogues/torvan_graves.json:35` · 화자 토르방 하르크 · **대화 끝**

> 「그게 낫군.」 토르방이 절뚝이며 당신 왼쪽에 섭니다. 「뭐든 대답한다는 놈이 밀가루라고 했었다.」

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 동료 관계(본 일의 표식): 정직(`honesty`) / 동료 영입: 토르방 하르크

### node cargo

`data/dialogues/torvan_graves.json:36` · 화자 토르방 하르크

> 토르방의 삽이 멈춥니다. 「밀가루라고 했다.」 한참 뒤에 덧붙입니다. 「…열일곱 자루. 한 번 물었다. [sad]한 번만 물었다.[/sad]」

도착 효과: 깃발 켬: [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그가 다시 삽을 들 때까지 기다린다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `37` |

### node freed

`data/dialogues/torvan_graves.json:39` · 화자 토르방 하르크

> 「…둘.」 토르방이 흙더미를 세던 눈으로 당신을 봅니다. 「그럼 열다섯이 아니라 열셋이군. 여기 온 게.」

도착 효과: 깃발 켬: [`torvan_told_freed`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_freed) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `40` |

### node horse

`data/dialogues/torvan_graves.json:42` · 화자 토르방 하르크

> 「[surprise]…그거.[/surprise]」 말보다 손이 먼저 나옵니다. 「다리 하나 덜 깎았다. 뭐 하러 주워 왔어.」 토르방은 나무 말을 받아 주머니에 넣습니다. 그런데 넣은 손이 주머니에서 나오지 않습니다. 「…고맙다.」

도착 효과: 깃발 켬: [`torvan_horse_returned`](../10_World_State_and_Flags/flags_stuv.md#torvan_horse_returned) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `43` |

### node leg

`data/dialogues/torvan_graves.json:45` · 화자 토르방 하르크

> 토르방이 삽에 기대서 다리를 내밉니다. 이제는 고집부릴 기운도 없나 봅니다. 「…빨리 해라. 해 지기 전에 끝내야 한다.」 말해 놓고 하늘을 올려다봅니다. 「하긴. 안 지지.」

도착 효과: 깃발 켬: [`torvan_leg_tended`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_tended) / 동료 관계(본 일의 표식): 자비(`mercy`)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 이야기를 꺼낸다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `46` |

### node forced

`data/dialogues/torvan_graves.json:48` · 화자 토르방 하르크 · **대화 끝**

> 토르방이 빈 구덩이를 봅니다. 그다음 당신을 봅니다. 「[grin]하. 말 한번 더럽게 하는군. 틀린 말은 아니고.[/grin]」 삽이 구덩이 안으로 떨어집니다. 「가자. 너희가 앞에 서라. [b]내 뒤엔 서지 마.[/b]」

도착 효과: 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) / 깃발 켬: [`torvan_coerced`](../10_World_State_and_Flags/flags_stuv.md#torvan_coerced) / 동료 관계(본 일의 표식): 잔혹(`cruelty`) / 동료 영입: 토르방 하르크

### node forced_no

`data/dialogues/torvan_graves.json:49` · 화자 토르방 하르크 · **대화 끝**

> 「어디 안 가지.」 토르방이 삽을 고쳐 쥡니다. 「[angry]그러니까 내가 여기 있는 거다. 꺼져.[/angry]」

도착 효과: 깃발 켬: [`torvan_pushed`](../10_World_State_and_Flags/flags_stuv.md#torvan_pushed) / 동료 관계(본 일의 표식): 잔혹(`cruelty`)

### node leave

`data/dialogues/torvan_graves.json:50` · 화자 토르방 하르크 · **대화 끝**

> 「그래.」 등 뒤에서 다시 삽질 소리가 들립니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ask_cold](#node-ask_cold) | greet「같이 가자는 말, 아직 유효해요.」 | 깃발 켬: [`torvan_unsure`](../10_World_State_and_Flags/flags_stuv.md#torvan_unsure) |
| [join](#node-join) | greet「같이 가자는 말, 아직 유효해요.」 → ask_warm「그럴게요. 몇 번을 물어도요.」 | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>동료 영입: 토르방 하르크 |
| [join_honest](#node-join_honest) | greet「같이 가자는 말, 아직 유효해요.」 → ask_warm「대답 못 할 때도 있을 거예요. 그때는 그렇다고…」 | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>동료 관계(본 일의 표식): 정직(`honesty`)<br>동료 영입: 토르방 하르크 |
| [forced](#node-forced) | greet「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필…」(성공) | 깃발 켬: [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited)<br>깃발 켬: [`torvan_coerced`](../10_World_State_and_Flags/flags_stuv.md#torvan_coerced)<br>동료 관계(본 일의 표식): 잔혹(`cruelty`)<br>동료 영입: 토르방 하르크 |
| [forced_no](#node-forced_no) | greet「일어나. 죽은 놈들은 어디 안 가. 네 칼이 필…」(실패) | 깃발 켬: [`torvan_pushed`](../10_World_State_and_Flags/flags_stuv.md#torvan_pushed)<br>동료 관계(본 일의 표식): 잔혹(`cruelty`) |
| [leave](#node-leave) | greet「방해 안 할게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_graves_done`](../10_World_State_and_Flags/flags_stuv.md#torvan_graves_done) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) 화면 `story3` — 바닥 이야기 장면이 나타남<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 graves |
| [`torvan_unsure`](../10_World_State_and_Flags/flags_stuv.md#torvan_unsure) | 퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 unsure |
| [`torvan_recruited`](../10_World_State_and_Flags/flags_stuv.md#torvan_recruited) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 joined (완료)<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 시작<br>에필로그 `torvan` — 에필로그 묶음 torvan |
| [`torvan_knows_cargo`](../10_World_State_and_Flags/flags_stuv.md#torvan_knows_cargo) | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건<br>대화 [recruit_torvan/refuse](../04_Dialogue_Database/recruit_torvan.md#node-refuse) — 조건부 대사<br>퀘스트 [열셋](../05_Quest_Database/torvan_thirteen.md) — 퀘스트 단계 cargo |
| [`torvan_told_freed`](../10_World_State_and_Flags/flags_stuv.md#torvan_told_freed) | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 3 — 선택지 조건(꺼져 있어야 함) |
| [`torvan_horse_returned`](../10_World_State_and_Flags/flags_stuv.md#torvan_horse_returned) | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 6 — 선택지 조건(꺼져 있어야 함) |
| [`torvan_leg_tended`](../10_World_State_and_Flags/flags_stuv.md#torvan_leg_tended) | 대화 [recruit_torvan/talk](../04_Dialogue_Database/recruit_torvan.md#node-talk) 선택지 4 — 선택지 조건(꺼져 있어야 함) |
| [`torvan_coerced`](../10_World_State_and_Flags/flags_stuv.md#torvan_coerced) | 대화 [camp_torvan_act1/greet](../04_Dialogue_Database/camp_torvan_act1.md#node-greet) 선택지 4 — 선택지 조건 |
| [`torvan_pushed`](../10_World_State_and_Flags/flags_stuv.md#torvan_pushed) | 이 대화 안에서만 쓰임 |
