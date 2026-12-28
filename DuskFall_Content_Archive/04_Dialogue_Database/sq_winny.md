# sq_winny — 위니

| 항목 | 내용 |
|---|---|
| 화자 | 위니 / Winny |
| 인물 | [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 16(조건 2, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 3/9 방문 |
| 원본 | `data/dialogues/sq_winny.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '집이 어느 쪽이야' — 길 잃은 아이. 안아서·손잡고·개를 앞세워·혼자 보내기. wn_walk가 켜지면 아이는 집 앞에 가 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md)에게 말 걸기(칸 66,88) | 꺼짐(`wn_walk`) 그리고 꺼짐(`wn_alone`) | `data/maps/ashbrook_vale.json:682` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wn_met` | [again](#node-again) | `data/dialogues/sq_winny.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_winny.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wn_met "| n1
  n0["greet<br/>길가 돌 위에 여섯 살쯤 된 아이가 앉아…<br/>⚑wn_met"]
  n1["again<br/>아이가 아직 그 돌 위에 앉아 있습니다.…"]
  n2["look<br/>아이가 손가락을 하나씩 꼽습니다. 「문이…"]
  n3["how<br/>「엄마가 뛰어 했어. 그래서 뛰었어. 뒤…"]
  n4(["carry<br/>아이는 생각보다 가볍습니다. 처음에는 뻣…<br/>⚑wn_walk<br/>⚑wn_carry"])
  class n4 fin
  n5(["hand<br/>아이가 당신의 손가락 두 개를 꽉 쥐고 …<br/>⚑wn_walk<br/>⚑wn_hand"])
  class n5 fin
  n6(["dog<br/>아이가 벌떡 일어섭니다. 「콩이 봤어?!…<br/>⚑wn_walk<br/>⚑wn_dogled"])
  class n6 fin
  n7(["alone<br/>아이는 당신의 얼굴을 한참 보다가 돌에서…<br/>⚑wn_alone"])
  class n7 fin
  n8(["busy<br/>「응. 나 여기 있을게.」 아이가 돌을 …"])
  class n8 fin
  n0 -->|"1. 집이 어떻게 생겼는데?"| n2
  n0 -->|"2. 어쩌다 혼자 있어?"| n3
  n0 -->|"3. 미안, 지금은 바빠."| n8
  n1 -->|"1. (아이를 안아 든다) 같이 찾아보…"| n4
  n1 -->|"2. 손 잡아. 네가 앞장서."| n5
  n1 -->|"🔒3. 콩이가 길을 안대. 저 녀석을 따…"| n6
  n1 -->|"4. 집이 어떻게 생겼다고 했지?"| n2
  n1 -->|"5. 혼자서도 갈 수 있잖아. 가 봐."| n7
  n1 -->|"6. 조금만 더 기다려."| n8
  n2 -->|"1. (아이를 안아 든다) 같이 찾아보…"| n4
  n2 -->|"2. 손 잡아. 네가 앞장서."| n5
  n2 -->|"🔒3. 콩이가 길을 안대. 저 녀석을 따…"| n6
  n2 -->|"4. 혼자서도 갈 수 있잖아. 가 봐."| n7
  n2 -->|"5. 여기 있어. 내가 먼저 찾아보고 …"| n8
  n3 -->|"1. 아니야. 아주 잘 뛴 거야."| n2
  n3 -->|"2. 집이 어떻게 생겼는데?"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_winny.json:10` · 화자 위니

> 길가 돌 위에 여섯 살쯤 된 아이가 앉아 있습니다. 신발은 양쪽을 바꿔 신었고, 뺨에는 울다 만 자국이 있습니다. 「[wary]…우리 집이 어느 쪽이야?[/wary]」

도착 효과: 깃발 켬: [`wn_met`](../10_World_State_and_Flags/flags_wxyz.md#wn_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 집이 어떻게 생겼는데? | — | → [look](#node-look) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 어쩌다 혼자 있어? | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 미안, 지금은 바빠. | — | → [busy](#node-busy) | 구현 완료 — 엔진 실행 | `10` |

### node again

`data/dialogues/sq_winny.json:11` · 화자 위니

> 아이가 아직 그 돌 위에 앉아 있습니다. 이번에는 신발을 제대로 신었습니다. 「[wary]우리 집 찾았어?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (아이를 안아 든다) 같이 찾아보자. | — | → [carry](#node-carry) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 손 잡아. 네가 앞장서. | — | → [hand](#node-hand) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 콩이가 길을 안대. 저 녀석을 따라가자. | `wn_dog` | → [dog](#node-dog) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 집이 어떻게 생겼다고 했지? | — | → [look](#node-look) | 구현 완료 — 엔진 실행 | `11` |
| 5 | 혼자서도 갈 수 있잖아. 가 봐. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `11` |
| 6 | 조금만 더 기다려. | — | → [busy](#node-busy) | 구현 완료 — 엔진 실행 | `11` |

### node look

`data/dialogues/sq_winny.json:12` · 화자 위니

> 아이가 손가락을 하나씩 꼽습니다. 「문이 [b]빨개[/b]. 할아버지가 칠했어. 나 태어나기 전에. 그리고 콩이가 짖어. 콩이는 우리 개야. 그리고… 물소리 나.」 꼽을 손가락이 떨어지자 아이는 주먹을 쥡니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (아이를 안아 든다) 같이 찾아보자. | — | → [carry](#node-carry) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | 손 잡아. 네가 앞장서. | — | → [hand](#node-hand) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 콩이가 길을 안대. 저 녀석을 따라가자. | `wn_dog` | → [dog](#node-dog) | 구현 완료 — 엔진 실행 | `12` |
| 4 | 혼자서도 갈 수 있잖아. 가 봐. | — | → [alone](#node-alone) | 구현 완료 — 엔진 실행 | `12` |
| 5 | 여기 있어. 내가 먼저 찾아보고 올게. | — | → [busy](#node-busy) | 구현 완료 — 엔진 실행 | `12` |

### node how

`data/dialogues/sq_winny.json:13` · 화자 위니

> 「엄마가 [whisper]뛰어[/whisper] 했어. 그래서 뛰었어. 뒤를 봤는데 엄마가 없었어.」 아이는 발끝으로 돌을 콩콩 찹니다. 「[sad]내가 너무 빨리 뛰었나 봐.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아니야. 아주 잘 뛴 거야. | — | → [look](#node-look)<br>대답(도착 글 대신): 아이가 당신을 빤히 봅니다. 「진짜?」 그러더니 손가락을 꼽기 시작합니다. 「우리 집은 문이 [b]빨개[/b]. 그리고 콩이가 짖어. 그리고 물소리 나. 이제 갈 수 있어?」 | 구현 완료 — 엔진 실행 | `13` |
| 2 | 집이 어떻게 생겼는데? | — | → [look](#node-look) | 구현 완료 — 엔진 실행 | `13` |

### node carry

`data/dialogues/sq_winny.json:14` · 화자 위니 · **대화 끝**

> 아이는 생각보다 가볍습니다. 처음에는 뻣뻣하게 굳어 있더니, 몇 걸음 만에 당신의 어깨에 턱을 올려놓습니다. 「[smile]와, 높다. 물 보여![/smile]」 아이가 가리키는 쪽은 다리 서쪽의 개울가입니다.

도착 효과: 깃발 켬: [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) / 깃발 켬: [`wn_carry`](../10_World_State_and_Flags/flags_wxyz.md#wn_carry)

### node hand

`data/dialogues/sq_winny.json:15` · 화자 위니 · **대화 끝**

> 아이가 당신의 손가락 두 개를 꽉 쥐고 걷기 시작합니다. 갈림길마다 멈춰 서서 코를 킁킁거립니다. 「여기 아니야. …여기도 아니야. [smile]여기다![/smile] 물 냄새!」 아이가 끄는 쪽은 다리 서쪽의 개울가입니다.

도착 효과: 깃발 켬: [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) / 깃발 켬: [`wn_hand`](../10_World_State_and_Flags/flags_wxyz.md#wn_hand)

### node dog

`data/dialogues/sq_winny.json:16` · 화자 위니 · **대화 끝**

> 아이가 벌떡 일어섭니다. 「[surprise]콩이 봤어?![/surprise]」 멀리서 개 한 마리가 짖자, 아이가 두 손을 모아 소리칩니다. 「[shout]콩이야아![/shout]」 짖는 소리가 두 배로 커집니다. 다리 서쪽, 개울가입니다.

도착 효과: 깃발 켬: [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) / 깃발 켬: [`wn_dogled`](../10_World_State_and_Flags/flags_wxyz.md#wn_dogled)

### node alone

`data/dialogues/sq_winny.json:17` · 화자 위니 · **대화 끝**

> 아이는 당신의 얼굴을 한참 보다가 돌에서 내려옵니다. 「…응.」 그러고는 길을 따라 걸어갑니다. 갈림길에서 한 번 멈추고, 당신이 아는 한 틀린 쪽으로 갑니다.

도착 효과: 깃발 켬: [`wn_alone`](../10_World_State_and_Flags/flags_wxyz.md#wn_alone)

### node busy

`data/dialogues/sq_winny.json:18` · 화자 위니 · **대화 끝**

> 「응. 나 [b]여기[/b] 있을게.」 아이가 돌을 손바닥으로 탁탁 두드립니다. 당신이 잊어버릴까 봐 그러는 것 같습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [carry](#node-carry) | again「(아이를 안아 든다) 같이 찾아보자.」 | 깃발 켬: [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk)<br>깃발 켬: [`wn_carry`](../10_World_State_and_Flags/flags_wxyz.md#wn_carry) |
| [hand](#node-hand) | again「손 잡아. 네가 앞장서.」 | 깃발 켬: [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk)<br>깃발 켬: [`wn_hand`](../10_World_State_and_Flags/flags_wxyz.md#wn_hand) |
| [dog](#node-dog) | again「콩이가 길을 안대. 저 녀석을 따라가자.」 | 깃발 켬: [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk)<br>깃발 켬: [`wn_dogled`](../10_World_State_and_Flags/flags_wxyz.md#wn_dogled) |
| [alone](#node-alone) | again「혼자서도 갈 수 있잖아. 가 봐.」 | 깃발 켬: [`wn_alone`](../10_World_State_and_Flags/flags_wxyz.md#wn_alone) |
| [busy](#node-busy) | again「조금만 더 기다려.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wn_met`](../10_World_State_and_Flags/flags_wxyz.md#wn_met) | 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 2 — 선택지 조건<br>대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 3 — 선택지 조건<br>대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 시작<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 lost |
| [`wn_walk`](../10_World_State_and_Flags/flags_wxyz.md#wn_walk) | 대화 [sq_winny_home](../04_Dialogue_Database/sq_winny_home.md) — 구역 진입 대화 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [위니](../03_NPC_Database/ashbrook_vale__winny_shrine.md)(`winny_door`) — 인물·적 등장 조건<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md)(`winny`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 walk |
| [`wn_carry`](../10_World_State_and_Flags/flags_wxyz.md#wn_carry) | ⚠ 쓰는 곳 없음 |
| [`wn_hand`](../10_World_State_and_Flags/flags_wxyz.md#wn_hand) | ⚠ 쓰는 곳 없음 |
| [`wn_dogled`](../10_World_State_and_Flags/flags_wxyz.md#wn_dogled) | ⚠ 쓰는 곳 없음 |
| [`wn_alone`](../10_World_State_and_Flags/flags_wxyz.md#wn_alone) | 대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 1 — 선택지 조건<br>대화 [sq_winny_market/alone](../04_Dialogue_Database/sq_winny_market.md#node-alone) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [숨어 있는 여자](../03_NPC_Database/ashbrook_vale__mariel_cellar.md)(`mariel_cellar`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [길 잃은 아이](../03_NPC_Database/ashbrook_vale__winny.md)(`winny`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [집이 어느 쪽이야](../05_Quest_Database/sq_red_door.md) — 퀘스트 단계 alone (실패) |
