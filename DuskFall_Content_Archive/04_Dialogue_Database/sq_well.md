# sq_well — 오래된 우물

| 항목 | 내용 |
|---|---|
| 화자 | 오래된 우물 / The Old Well |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 25(조건 6, 판정 4) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 25/25 실행, 줄거리 시뮬레이션이 노드 5/17 방문 |
| 원본 | `data/dialogues/sq_well.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '우는 우물' — 명부에 오른 아이 로완이 아흐레째 숨어 있다. 구하기 전에 긴 휴식을 하면(night_well) 노래가 멎고, 아이는 누이를 찾으러 나갔다가 헌납 행렬에 끌려간다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 「old_well」(`old_well`) · 조건이 맞는 동안 되풀이 · 우선순위 15 | 꺼짐(`wl_done`) 그리고 꺼짐(`wl_out`) | `data/dialogues/sq_well.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `wl_gone` | [silent](#node-silent) | `data/dialogues/sq_well.json:6` |
| 2 | `wl_fed` | [fedgreet](#node-fedgreet) | `data/dialogues/sq_well.json:6` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_well.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" wl_gone "| n13
  S -->|" wl_fed "| n12
  n0["greet<br/>길에서 떨어진 낡은 우물입니다. 두레박은…<br/>⚑wl_heard"]
  n1["ask<br/>노래가 뚝 끊깁니다. 한참 뒤에 아주 작…"]
  n2["joke<br/>아래에서 웃음을 참는 소리가 납니다. 참…"]
  n3["trust<br/>「다들 그렇게 말해요.」 물이 찰랑이는 …"]
  n4["slip<br/>젖은 밧줄에서 손이 미끄러집니다. 풍덩.…"]
  n5["sour<br/>노래라고 하기에는 조금 모자란 소리가 났…"]
  n6["sung<br/>당신이 다음 소절을 부르자, 아래에서 그…<br/>⚑wl_song"]
  n7["down<br/>열네 살쯤 된 아이가 벽의 턱에 웅크리고…"]
  n8(["out<br/>아이가 밧줄을 잡습니다. 손에 힘이 없어…<br/>⚑wl_out"])
  class n8 fin
  n9(["out2<br/>아이를 거의 업다시피 해서 올라옵니다. …<br/>⚑wl_out<br/>⚑wl_saved<br/>⚑wl_done"])
  class n9 fin
  n10(["fed<br/>아이가 빵을 반으로 나눠 한쪽을 옷 속에…<br/>⚑wl_fed"])
  class n10 fin
  n11(["stay<br/>「…네.」 아이는 순순히 고개를 끄덕입니…"])
  class n11 fin
  n12["fedgreet<br/>노래가 조금 커졌습니다. 이제 두 소절을…"]
  n13["silent<br/>우물이 조용합니다. 밧줄은 위로 끌어 올…"]
  n14["empty<br/>벽의 턱에 반쯤 먹은 빵이 천에 곱게 싸…"]
  n15(["tracks<br/>맨발 자국이 동쪽으로 이어지다가, 장화 …<br/>⚑wl_done<br/>⚑wl_taken"])
  class n15 fin
  n16(["leave<br/>몇 걸음 떼자 노래가 다시 시작됩니다. …"])
  class n16 fin
  n0 -->|"1. (아래에 대고 묻는다) 거기 누구…"| n1
  n0 -->|"2. 성공: (밧줄을 타고 내려간다)  운동 근력 DC 10 "| n7
  n0 -.->|"2. 실패: (밧줄을 타고 내려간다)"| n4
  n0 -->|"3. 성공: (끊어진 소절의 다음을 이어 부른…  공연 매력 DC 11 "| n6
  n0 -.->|"3. 실패: (끊어진 소절의 다음을 이어 부른…"| n5
  n0 -->|"🔒4. (그 노래, 뒤 소절을 알고 있다…"| n6
  n0 -->|"5. (못 들은 척하고 간다)"| n16
  n1 -->|"1. 없는 사람치고는 노래를 잘하네."| n2
  n1 -->|"2. 나는 헌납 관리가 아니야."| n3
  n1 -->|"3. 성공: (밧줄을 타고 내려간다)  운동 근력 DC 10 "| n7
  n1 -.->|"3. 실패: (밧줄을 타고 내려간다)"| n4
  n1 -->|"4. (그대로 둔다)"| n16
  n2 -->|"1. 내려갈게. 거기 있어."| n7
  n3 -->|"1. 내려갈게. 얼굴 보고 얘기하자."| n7
  n3 -->|"2. 성공: (그 노래를 이어 불러 본다)  공연 매력 DC 11 "| n6
  n3 -.->|"2. 실패: (그 노래를 이어 불러 본다)"| n5
  n4 -->|"1. 괜찮아. 나도 놀랐어."| n7
  n5 -->|"1. 그럼 내려가서 배울게."| n7
  n6 -->|"1. 아니. 하지만 너를 데리러 왔어."| n7
  n7 -->|"🔒1. 나와. 숨을 곳을 알아."| n8
  n7 -->|"🔒2. 나와. 캠프에 자리를 알아봐 줄게…"| n9
  n7 -->|"🔒3. (빵과 마른 담요를 준다) 조금만…"| n10
  n7 -->|"4. 여기 있는 게 나을지도 몰라."| n11
  n12 -->|"🔒1. 이제 나와. 숨을 곳을 알아."| n8
  n12 -->|"🔒2. 이제 나와. 캠프에 자리를 알아봐…"| n9
  n12 -->|"3. (손만 흔들고 간다)"| n16
  n13 -->|"1. (밧줄을 타고 내려가 본다)"| n14
  n13 -->|"2. (발자국을 살핀다)"| n15
  n14 -->|"1. (발자국을 살핀다)"| n15
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_well.json:11` · 화자 오래된 우물

> 길에서 떨어진 낡은 우물입니다. 두레박은 없는데 밧줄은 새것입니다. 아래에서 노래가 들립니다. [whisper]한 소절을 부르고, 멈추고, 같은 소절을 다시 부릅니다.[/whisper]

도착 효과: 깃발 켬: [`wl_heard`](../10_World_State_and_Flags/flags_wxyz.md#wl_heard)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (아래에 대고 묻는다) 거기 누구 있어요? | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | (밧줄을 타고 내려간다) | 🎲 운동(근력) DC 10 | 성공 → [down](#node-down)<br>실패 → [slip](#node-slip) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (끊어진 소절의 다음을 이어 부른다) | 🎲 공연(매력) DC 11 | 성공 → [sung](#node-sung)<br>실패 → [sour](#node-sour) | 구현 완료 — 엔진 실행 | `11` |
| 4 | (그 노래, 뒤 소절을 알고 있다. 이어 부른다) | ([직업: bard] 또는 [동행: bruna]) | → [sung](#node-sung) | 구현 완료 — 엔진 실행 | `11` |
| 5 | (못 들은 척하고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node ask

`data/dialogues/sq_well.json:12` · 화자 오래된 우물

> 노래가 뚝 끊깁니다. 한참 뒤에 아주 작은 목소리가 올라옵니다. 「[fear]…없어요.[/fear]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 없는 사람치고는 노래를 잘하네. | — | → [joke](#node-joke) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 2 | 나는 헌납 관리가 아니야. | — | → [trust](#node-trust) | 구현 완료 — 엔진 실행 | `12` |
| 3 | (밧줄을 타고 내려간다) | 🎲 운동(근력) DC 10 | 성공 → [down](#node-down)<br>실패 → [slip](#node-slip) | 구현 완료 — 엔진 실행 | `12` |
| 4 | (그대로 둔다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node joke

`data/dialogues/sq_well.json:13` · 화자 오래된 우물

> 아래에서 웃음을 참는 소리가 납니다. 참다가 [shake]훌쩍이는 소리[/shake]가 됩니다. 「…올라가면 안 돼요. 이름이 적혔어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내려갈게. 거기 있어. | — | → [down](#node-down) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node trust

`data/dialogues/sq_well.json:14` · 화자 오래된 우물

> 「[wary]다들 그렇게 말해요.[/wary]」 물이 찰랑이는 소리가 납니다. 「누나가 그랬어요. 아는 노래를 부르는 사람이 아니면 대답하지 말라고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내려갈게. 얼굴 보고 얘기하자. | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (그 노래를 이어 불러 본다) | 🎲 공연(매력) DC 11 | 성공 → [sung](#node-sung)<br>실패 → [sour](#node-sour) | 구현 완료 — 엔진 실행 | `14` |

### node slip

`data/dialogues/sq_well.json:15` · 화자 오래된 우물

> 젖은 밧줄에서 손이 미끄러집니다. [drop]풍덩.[/drop] 물은 허리까지 오고, 몹시 차갑습니다. 어둠 속에서 누군가 숨을 죽입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 괜찮아. 나도 놀랐어. | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `15` |

### node sour

`data/dialogues/sq_well.json:16` · 화자 오래된 우물

> 노래라고 하기에는 조금 모자란 소리가 났습니다. 우물이 그 소리를 세 번 되돌려 줍니다. 아래에서 작은 목소리가 말합니다. 「…[smile]거기, 음 틀렸어요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 내려가서 배울게. | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `16` |

### node sung

`data/dialogues/sq_well.json:17` · 화자 오래된 우물

> 당신이 다음 소절을 부르자, 아래에서 그다음 소절이 올라옵니다. 끝까지 부르고 나서야 아이가 묻습니다. 「[shake]누나가 보냈어요?[/shake]」

도착 효과: 깃발 켬: [`wl_song`](../10_World_State_and_Flags/flags_wxyz.md#wl_song)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아니. 하지만 너를 데리러 왔어. | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `17` |

### node down

`data/dialogues/sq_well.json:18` · 화자 오래된 우물

> 열네 살쯤 된 아이가 벽의 턱에 웅크리고 있습니다. 입술이 파랗습니다. 「로완이요. 아흐레 됐어요. 누나가 밤마다 빵을 내려 줬는데, [sad]이틀째 안 와요.[/sad] 노래를 부르면 찾아올까 봐요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나와. 숨을 곳을 알아. | `cr_done` 그리고 꺼짐(`cr_lie`) | → [out](#node-out) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 나와. 캠프에 자리를 알아봐 줄게. | 모두 꺼짐(`cr_done` 또는 `cr_lie`) | → [out2](#node-out2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `18` |
| 3 | (빵과 마른 담요를 준다) 조금만 더 버텨. | ([소지품: white_bread] 또는 [소지품: supply_pack]) | → [fed](#node-fed) | 구현 완료 — 엔진 실행 | `18` |
| 4 | 여기 있는 게 나을지도 몰라. | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `18` |

### node out

`data/dialogues/sq_well.json:19` · 화자 오래된 우물 · **대화 끝**

> 아이가 밧줄을 잡습니다. 손에 힘이 없어서 당신이 거의 업다시피 해서 올라옵니다. 밖으로 나온 아이는 한참 눈을 뜨지 못합니다. 「[slow]…해가 아직 저기 있네요.[/slow]」 간장독 할머니의 천막으로 데려가면 되겠습니다.

도착 효과: 깃발 켬: [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out)

### node out2

`data/dialogues/sq_well.json:20` · 화자 오래된 우물 · **대화 끝**

> 아이를 거의 업다시피 해서 올라옵니다. 밖으로 나온 아이는 한참 눈을 뜨지 못합니다. 「[slow]…해가 아직 저기 있네요.[/slow]」 캠프 배급대 옆의 천막이 하나 비어 있습니다. 아이는 그리로 들어가며 자꾸 뒤를 돌아봅니다.

도착 효과: 깃발 켬: [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) / 깃발 켬: [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved) / 깃발 켬: [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) / 경험치 +200(맵별 배율 적용) / 공동체 평판 +2: 순례자들 — 명부에 오른 아이를 숨겨 줬다

### node fed

`data/dialogues/sq_well.json:21` · 화자 오래된 우물 · **대화 끝**

> 아이가 빵을 반으로 나눠 한쪽을 옷 속에 넣습니다. 「누나 거요.」 담요를 두르자 떨림이 조금 줄어듭니다. 「[smile]아는 노래 부르는 사람이 오면, 이제 두 명이네요.[/smile]」

도착 효과: 깃발 켬: [`wl_fed`](../10_World_State_and_Flags/flags_wxyz.md#wl_fed) / 동료 관계(본 일의 표식): 자비(`mercy`)

### node stay

`data/dialogues/sq_well.json:22` · 화자 오래된 우물 · **대화 끝**

> 「…네.」 아이는 순순히 고개를 끄덕입니다. 당신이 밧줄을 다 올라갈 때까지 노래는 다시 시작되지 않습니다.

### node fedgreet

`data/dialogues/sq_well.json:23` · 화자 오래된 우물

> 노래가 조금 커졌습니다. 이제 두 소절을 부릅니다. 당신의 발소리를 듣고 아이가 먼저 묻습니다. 「[smile]빵 아저씨예요? 아줌마? 아무튼 빵 준 사람이요?[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제 나와. 숨을 곳을 알아. | `cr_done` 그리고 꺼짐(`cr_lie`) | → [out](#node-out) | 구현 완료 — 엔진 실행 | `23` |
| 2 | 이제 나와. 캠프에 자리를 알아봐 줄게. | 모두 꺼짐(`cr_done` 또는 `cr_lie`) | → [out2](#node-out2) | 구현 완료 — 엔진 실행 | `23` |
| 3 | (손만 흔들고 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `23` |

### node silent

`data/dialogues/sq_well.json:24` · 화자 오래된 우물

> 우물이 조용합니다. 밧줄은 위로 끌어 올려져 있고, 물기가 말랐습니다. 누군가 제힘으로 올라온 자국입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (밧줄을 타고 내려가 본다) | — | → [empty](#node-empty) | 구현 완료 — 엔진 실행 | `24` |
| 2 | (발자국을 살핀다) | — | → [tracks](#node-tracks) | 구현 완료 — 엔진 실행 | `24` |

### node empty

`data/dialogues/sq_well.json:25` · 화자 오래된 우물

> 벽의 턱에 반쯤 먹은 빵이 천에 곱게 싸여 있습니다. 벽에는 못으로 긁은 글이 있습니다. 「누나, 내가 찾으러 갈게. 로완.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (발자국을 살핀다) | — | → [tracks](#node-tracks) | 구현 완료 — 엔진 실행 | `25` |

### node tracks

`data/dialogues/sq_well.json:26` · 화자 오래된 우물 · **대화 끝**

> 맨발 자국이 동쪽으로 이어지다가, 장화 자국 둘 사이로 들어갑니다. 거기서부터는 발끝이 끌린 자국입니다. 헌납 행렬이 모이는 동쪽 문 쪽입니다.

도착 효과: 깃발 켬: [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) / 깃발 켬: [`wl_taken`](../10_World_State_and_Flags/flags_wxyz.md#wl_taken) / 경험치 +60(맵별 배율 적용)

### node leave

`data/dialogues/sq_well.json:27` · 화자 오래된 우물 · **대화 끝**

> 몇 걸음 떼자 노래가 다시 시작됩니다. 같은 소절입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [out](#node-out) | fedgreet「이제 나와. 숨을 곳을 알아.」 | 깃발 켬: [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) |
| [out2](#node-out2) | fedgreet「이제 나와. 캠프에 자리를 알아봐 줄게.」 | 깃발 켬: [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out)<br>깃발 켬: [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved)<br>깃발 켬: [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done)<br>경험치 +200(맵별 배율 적용)<br>공동체 평판 +2: 순례자들 — 명부에 오른 아이를 숨겨 줬다 |
| [fed](#node-fed) | greet「(밧줄을 타고 내려간다)」(성공) → down「(빵과 마른 담요를 준다) 조금만 더 버텨.」 | 깃발 켬: [`wl_fed`](../10_World_State_and_Flags/flags_wxyz.md#wl_fed)<br>동료 관계(본 일의 표식): 자비(`mercy`) |
| [stay](#node-stay) | greet「(밧줄을 타고 내려간다)」(성공) → down「여기 있는 게 나을지도 몰라.」 | 변화 없음 |
| [tracks](#node-tracks) | silent「(발자국을 살핀다)」 | 깃발 켬: [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done)<br>깃발 켬: [`wl_taken`](../10_World_State_and_Flags/flags_wxyz.md#wl_taken)<br>경험치 +60(맵별 배율 적용) |
| [leave](#node-leave) | fedgreet「(손만 흔들고 간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`wl_heard`](../10_World_State_and_Flags/flags_wxyz.md#wl_heard) | 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 시작<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 heard |
| [`wl_song`](../10_World_State_and_Flags/flags_wxyz.md#wl_song) | ⚠ 쓰는 곳 없음 |
| [`wl_out`](../10_World_State_and_Flags/flags_wxyz.md#wl_out) | 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>대화 [sq_denna/after](../04_Dialogue_Database/sq_denna.md#node-after) 선택지 2 — 선택지 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [로완](../03_NPC_Database/vartan_march__rowan_boy.md)(`rowan_boy`) — 인물·적 등장 조건<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 out |
| [`wl_saved`](../10_World_State_and_Flags/flags_wxyz.md#wl_saved) | 대화 [sq_denna/after](../04_Dialogue_Database/sq_denna.md#node-after) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완의 누이 리스](../03_NPC_Database/amber_fields__lis_mill.md)(`lis_mill`) — 인물·적 등장 조건<br>[호박 평원](../02_World_and_Maps/amber_fields.md)의 [로완](../03_NPC_Database/amber_fields__rowan_mill.md)(`rowan_mill`) — 인물·적 등장 조건 |
| [`wl_done`](../10_World_State_and_Flags/flags_wxyz.md#wl_done) | 대화 [night_well](../04_Dialogue_Database/night_well.md) — 긴 휴식 장면 조건(꺼져 있어야 함)<br>퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 done (완료) |
| [`wl_fed`](../10_World_State_and_Flags/flags_wxyz.md#wl_fed) | 퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 fed |
| [`wl_taken`](../10_World_State_and_Flags/flags_wxyz.md#wl_taken) | 퀘스트 [우는 우물](../05_Quest_Database/sq_weeping_well.md) — 퀘스트 단계 taken |
