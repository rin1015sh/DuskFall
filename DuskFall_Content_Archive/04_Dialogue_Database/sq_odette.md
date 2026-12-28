# sq_odette — 오데트

| 항목 | 내용 |
|---|---|
| 화자 | 오데트 / Odette |
| 인물 | [오데트](../03_NPC_Database/lent_market__odette.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 20 · 선택지 24(조건 8, 판정 0) · 끝 11 |
| 실행 확인 | 엔진에서 선택지 24/24 실행, 줄거리 시뮬레이션이 노드 2/20 방문 |
| 원본 | `data/dialogues/sq_odette.json` |
| 기획 메모(원본 note_ko) | '열어 보지 마시오' 2단 — 상자의 주인. 아침 하나를 사려고 제 하루를 15년 팔았다(마흔다섯인데 여든으로 보인다). 칼레단의 페렌에게 마저 전해 달라고 한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [오데트](../03_NPC_Database/lent_market__odette.md)에게 말 걸기(칸 23,38) | 조건 없음(항상) | `data/maps/lent_market.json:209` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `rw_shut` | [shut](#node-shut) | `data/dialogues/sq_odette.json:5` |
| 2 | `rw_sent` | [after](#node-after) | `data/dialogues/sq_odette.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_odette.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" rw_shut "| n18
  S -->|" rw_sent "| n16
  n0["greet<br/>처마 밑 의자에 백발의 여자가 앉아 있습…<br/>⚑rw_met"]
  n1["sealed<br/>오데트가 봉인을 손끝으로 더듬습니다. 뜯…<br/>⚑rw_given"]
  n2["story<br/>「아침 하나요. 진짜 아침.」 오데트가 …"]
  n3["why<br/>「그 사람 때문에 판 게 아니에요. 화가…"]
  n4["ask<br/>「당신들, 칼레단으로 가는 사람들이죠. …"]
  n5["whose<br/>오데트의 손이 멈춥니다. 「…내 것만은 …"]
  n6(["duncan<br/>오데트가 상자를 한참 내려다봅니다. 그러…<br/>⚑rw_sent<br/>⚑rw_choice"])
  class n6 fin
  n7(["yes<br/>「고마워요. 만나면 이렇게 전해요. '늦…<br/>⚑rw_sent"])
  class n7 fin
  n8(["own<br/>오데트가 당신을 빤히 보다가 상자를 무릎…<br/>－sealed_box<br/>＋odette_ring<br/>⚑rw_sent<br/>⚑rw_own"])
  class n8 fin
  n9["confess<br/>오데트가 빈 상자의 바닥을 손끝으로 쓸어…<br/>⚑rw_given"]
  n10(["told<br/>오데트가 눈을 감고 듣습니다. 다 듣고도…<br/>－empty_box<br/>＋odette_ring<br/>⚑rw_sent<br/>⚑rw_told"])
  class n10 fin
  n11(["pay<br/>오데트가 금화를 세지도 않고 밀어냈다가,…<br/>－empty_box<br/>＋odette_ring<br/>금화+90<br/>⚑rw_sent"])
  class n11 fin
  n12(["nothing<br/>「…그래요.」 오데트가 빈 상자를 의자 …<br/>－empty_box<br/>⚑rw_shut"])
  class n12 fin
  n13["liebox<br/>오데트가 상자를 코에 대 봅니다. 「빵 …<br/>⚑rw_given"]
  n14(["lost<br/>「길에서.」 오데트가 고개를 끄덕입니다.…<br/>⚑rw_shut"])
  class n14 fin
  n15(["sold<br/>오데트가 짧게 웃습니다. 「얼마 받았어요…<br/>＋odette_ring<br/>⚑rw_sent<br/>⚑rw_given"])
  class n15 fin
  n16["after<br/>오데트가 의자에 기대어 당신에게 손을 흔…"]
  n17(["gave<br/>오데트는 오래 말이 없습니다. 「…웃던가…<br/>＋odette_ring<br/>⚑rw_know"])
  class n17 fin
  n18(["shut<br/>오데트는 눈을 감고 있습니다. 눈꺼풀이 …"])
  class n18 fin
  n19(["leave<br/>「천천히 다녀요. 장터에서 그런 말 하는…"])
  class n19 fin
  n0 -->|"🔒1. (봉한 상자를 건넨다) 전령 룬드…"| n1
  n0 -->|"🔒2. (빈 상자를 건넨다) …열어 봤어…"| n9
  n0 -->|"🔒3. (빈 상자를 건넨다) 받을 때부터…"| n13
  n0 -->|"🔒4. 상자는 길에서 잃어버렸어요."| n14
  n0 -->|"🔒5. 상자는 팔았어요. 조합에."| n15
  n0 -->|"6. (인사만 하고 간다)"| n19
  n1 -->|"🔒1. 안에 아침이 들었죠."| n2
  n1 -->|"2. 뭐가 들었어요?"| n2
  n1 -->|"3. 난 전했으니 이만."| n4
  n2 -->|"1. 그걸로 뭘 하려고요?"| n4
  n2 -->|"2. 그 사람을 위해 다 팔았어요?"| n3
  n3 -->|"1. 그래서, 그 아침을 어쩌려고요?"| n4
  n4 -->|"1. 전할게요. 이번에도 열지 않고."| n7
  n4 -->|"2. 당신이 써요. 그 아침은 당신 거…"| n8
  n4 -->|"🔒3. 이걸 만든 하루들은 누구 거였는데…"| n5
  n5 -->|"1. 둔칸이요. 하루치 품삯을 못 받았…"| n6
  n5 -->|"2. 이제 와서 돌려줄 수도 없죠. 전…"| n7
  n9 -->|"1. 흰색이요. 새가 스무 마리쯤 날아…"| n10
  n9 -->|"2. 미안해요. 값은 치를게요. (금화…"| n11
  n9 -->|"3. 별거 없었어요."| n12
  n13 -->|"1. …열어 봤어요. 흰 빛이었어요."| n10
  n13 -->|"2. (상자를 두고 간다)"| n12
  n16 -->|"🔒1. 상자는 둔칸에게 줬어요. 품삯을 …"| n17
  n16 -->|"2. 곧 떠나요."| n19
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_odette.json:10` · 화자 오데트

> 처마 밑 의자에 백발의 여자가 앉아 있습니다. 손등에는 검버섯이 가득한데, 목소리는 이상할 만큼 젊군요. 「[smile]오데트를 찾는다면 나예요.[/smile] 놀란 얼굴이네. 괜찮아요. 나도 거울 볼 때마다 놀라니까.」

도착 효과: 깃발 켬: [`rw_met`](../10_World_State_and_Flags/flags_opqr.md#rw_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (봉한 상자를 건넨다) 전령 룬드가 보냈어요. | [소지품: sealed_box] | → [sealed](#node-sealed) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (빈 상자를 건넨다) …열어 봤어요. | [소지품: empty_box] | → [confess](#node-confess) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (빈 상자를 건넨다) 받을 때부터 비어 있었어요. | [소지품: empty_box] | → [liebox](#node-liebox) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 상자는 길에서 잃어버렸어요. | `bx_sold` | → [lost](#node-lost) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 상자는 팔았어요. 조합에. | `bx_sold` | → [sold](#node-sold) | 구현 완료 — 엔진 실행 | `10` |
| 6 | (인사만 하고 간다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |

### node sealed

`data/dialogues/sq_odette.json:11` · 화자 오데트

> 오데트가 봉인을 손끝으로 더듬습니다. 뜯지 않은 것을 확인하더니 눈을 감습니다. 「[slow]안 열었네.[/slow] 열어 본 사람을 탓할 생각은 없었어요. 나라도 열었을 테니까.」

도착 효과: 깃발 켬: [`rw_given`](../10_World_State_and_Flags/flags_opqr.md#rw_given)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안에 아침이 들었죠. | `bx_heard` | → [story](#node-story) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 뭐가 들었어요? | — | → [story](#node-story) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 난 전했으니 이만. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `11` |

### node story

`data/dialogues/sq_odette.json:12` · 화자 오데트

> 「아침 하나요. 진짜 아침.」 오데트가 상자를 무릎에 올려놓습니다. 「열다섯 해 전에 결혼하기로 한 사람이 칼레단에 반지를 찾으러 갔어요. [b]페렌[/b]이라고. 그날 해가 멈췄죠. 나는 여기서 내 하루를 팔고, 또 팔고, 모아서 아침을 하나 샀어요. 병에 든 하루가 아니라 진짜 아침을. [slow]나 올해 마흔다섯이에요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그걸로 뭘 하려고요? | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그 사람을 위해 다 팔았어요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `12` |

### node why

`data/dialogues/sq_odette.json:13` · 화자 오데트

> 「[grin]그 사람 때문에 판 게 아니에요. 화가 나서 팔았지.[/grin] 해가 우리 것을 하나 가져갔잖아요. 하나는 돌려받아야죠. 하나면 돼요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서, 그 아침을 어쩌려고요? | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `13` |

### node ask

`data/dialogues/sq_odette.json:14` · 화자 오데트

> 「당신들, 칼레단으로 가는 사람들이죠. 얼굴에 써 있어요.」 오데트가 상자를 도로 당신에게 밀어 줍니다. 「나는 이제 언덕 하나도 못 넘어요. 운하 옆에 [b]'마지막 잔'[/b]이라는 술집이 있어요. 거기서 만나기로 했거든요. 그 사람은 늦으면 술집에서 기다리는 사람이에요. …[slow]전해 줄래요?[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 전할게요. 이번에도 열지 않고. | — | → [yes](#node-yes) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 당신이 써요. 그 아침은 당신 거예요. | — | → [own](#node-own) | 구현 완료 — 엔진 실행 | `14` |
| 3 | 이걸 만든 하루들은 누구 거였는데요? | `dn_asked` | → [whose](#node-whose) | 구현 완료 — 엔진 실행 | `14` |

### node whose

`data/dialogues/sq_odette.json:15` · 화자 오데트

> 오데트의 손이 멈춥니다. 「…내 것만은 아니에요. 모자라는 건 조합에서 샀어요. [slow]누구 거였는지는 묻지 않았고요.[/slow] 당신, 아는 얼굴이군요. 그중 하나의 주인을.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둔칸이요. 하루치 품삯을 못 받았어요. | — | → [duncan](#node-duncan) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 이제 와서 돌려줄 수도 없죠. 전할게요. | — | → [yes](#node-yes) | 구현 완료 — 엔진 실행 | `15` |

### node duncan

`data/dialogues/sq_odette.json:16` · 화자 오데트 · **대화 끝**

> 오데트가 상자를 한참 내려다봅니다. 그러고는 봉인을 뜯지 않은 채 당신의 손에 쥐여 줍니다. 「[b]당신이 정해요.[/b] 그 사람한테 주면 그 사람의 하루고, 페렌에게 주면 내 아침이에요. 어느 쪽이든 원망하지 않을게요. [slow]나는 이미 화를 다 썼어요.[/slow]」

도착 효과: 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) / 깃발 켬: [`rw_choice`](../10_World_State_and_Flags/flags_opqr.md#rw_choice) / 경험치 +60(맵별 배율 적용)

### node yes

`data/dialogues/sq_odette.json:17` · 화자 오데트 · **대화 끝**

> 「[smile]고마워요.[/smile] 만나면 이렇게 전해요. '늦은 건 너야.'」 오데트는 웃고 있지만, 상자에서 손을 떼는 데 시간이 걸립니다.

도착 효과: 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) / 경험치 +80(맵별 배율 적용)

### node own

`data/dialogues/sq_odette.json:18` · 화자 오데트 · **대화 끝**

> 오데트가 당신을 빤히 보다가 상자를 무릎으로 끌어당깁니다. 「…내 거라고요. [slow]그 생각을 한 번도 안 했네.[/slow]」 봉인이 뜯기고, 처마 밑에 흰 빛이 고입니다. 장터의 소음 사이로 새소리가 들립니다. 오데트는 손바닥으로 빛을 받으며 한동안 앉아 있습니다. 「따뜻하다. [b]맞아, 이런 거였어.[/b] …칼레단에 가거든 이 반지만 돌려줘요. 기다리지 말라고.」

도착 효과: 아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1 / 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1 / 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) / 깃발 켬: [`rw_own`](../10_World_State_and_Flags/flags_opqr.md#rw_own) / 경험치 +100(맵별 배율 적용)

### node confess

`data/dialogues/sq_odette.json:19` · 화자 오데트

> 오데트가 빈 상자의 바닥을 손끝으로 쓸어 봅니다. 「…어땠어요?」 당신이 대답할 때까지 기다립니다. 「빛 말이에요. 무슨 색이었어요?」

도착 효과: 깃발 켬: [`rw_given`](../10_World_State_and_Flags/flags_opqr.md#rw_given)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 흰색이요. 새가 스무 마리쯤 날아갔어요. 빵 냄새가 났고. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 미안해요. 값은 치를게요. (금화 100) | 금화 100 필요 | → [pay](#node-pay)<br>금화 -100 | 구현 완료 — 엔진 실행 | `19` |
| 3 | 별거 없었어요. | — | → [nothing](#node-nothing) | 구현 완료 — 엔진 실행 | `19` |

### node told

`data/dialogues/sq_odette.json:20` · 화자 오데트 · **대화 끝**

> 오데트가 눈을 감고 듣습니다. 다 듣고도 한동안 눈을 뜨지 않습니다. 「[slow]빵 냄새까지.[/slow] …비싸게 샀는데, 값은 했네.」 그녀가 손가락에서 가느다란 반지를 뽑습니다. 「칼레단에 '마지막 잔'이라는 술집이 있어요. 거기 페렌이라는 사람에게 이걸 돌려줘요. [b]그리고 방금 그 얘기를, 똑같이 해 줘요.[/b]」

도착 효과: 아이템 잃음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1 / 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1 / 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) / 깃발 켬: [`rw_told`](../10_World_State_and_Flags/flags_opqr.md#rw_told) / 경험치 +80(맵별 배율 적용)

### node pay

`data/dialogues/sq_odette.json:21` · 화자 오데트 · **대화 끝**

> 오데트가 금화를 세지도 않고 밀어냈다가, 마음을 바꿔 열 닢만 집습니다. 「[grin]내 하루가 이것밖에 안 해요. 나머지는 넣어 둬요.[/grin]」 그러고는 가느다란 반지를 뽑아 줍니다. 「칼레단의 '마지막 잔'이라는 술집에, 페렌이라는 사람이 있을 거예요. 이걸 돌려줘요.」

도착 효과: 아이템 잃음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1 / 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1 / 금화 +90 / 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) / 경험치 +80(맵별 배율 적용)

### node nothing

`data/dialogues/sq_odette.json:22` · 화자 오데트 · **대화 끝**

> 「[slow]…그래요.[/slow]」 오데트가 빈 상자를 의자 밑에 넣습니다. 더는 당신을 보지 않습니다.

도착 효과: 아이템 잃음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1 / 깃발 켬: [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut)

### node liebox

`data/dialogues/sq_odette.json:23` · 화자 오데트

> 오데트가 상자를 코에 대 봅니다. 「빵 냄새가 나네요.」 그러고는 당신을 봅니다. 화난 얼굴은 아닙니다. 「[slow]거짓말은 안 해도 돼요. 나는 이제 시간이 없어서, 거짓말은 못 사거든요.[/slow]」

도착 효과: 깃발 켬: [`rw_given`](../10_World_State_and_Flags/flags_opqr.md#rw_given)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …열어 봤어요. 흰 빛이었어요. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `23` |
| 2 | (상자를 두고 간다) | — | → [nothing](#node-nothing) | 구현 완료 — 엔진 실행 | `23` |

### node lost

`data/dialogues/sq_odette.json:24` · 화자 오데트 · **대화 끝**

> 「길에서.」 오데트가 고개를 끄덕입니다. 「조합 가게 안쪽 선반에 [b]새 물건[/b]이 들어왔다던데. 아침이 든 상자라더군요.」 그녀는 화를 내지 않습니다. 그게 더 견디기 어렵습니다.

도착 효과: 깃발 켬: [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut)

### node sold

`data/dialogues/sq_odette.json:25` · 화자 오데트 · **대화 끝**

> 오데트가 짧게 웃습니다. 「얼마 받았어요? [slow]…내가 산 값의 반도 안 되네.[/slow] 다음에는 나한테 먼저 와요. 더 쳐줄게.」 웃음이 가신 얼굴로 그녀는 가느다란 반지를 뽑아 줍니다. 「칼레단의 '마지막 잔'에 페렌이라는 사람이 있을 거예요. 이거나 돌려줘요.」

도착 효과: 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1 / 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) / 깃발 켬: [`rw_given`](../10_World_State_and_Flags/flags_opqr.md#rw_given)

### node after

`data/dialogues/sq_odette.json:26` · 화자 오데트

> 오데트가 의자에 기대어 당신에게 손을 흔듭니다. 「아직 안 갔어요? [grin]그 사람은 기다리는 걸 잘해요. 나는 못하고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상자는 둔칸에게 줬어요. 품삯을 못 받은 사람이에요. | `dn_box` 그리고 꺼짐(`rw_know`) | → [gave](#node-gave) | 구현 완료 — 엔진 실행 | `26` |
| 2 | 곧 떠나요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `26` |

### node gave

`data/dialogues/sq_odette.json:27` · 화자 오데트 · **대화 끝**

> 오데트는 오래 말이 없습니다. 「…웃던가요, 그 사람?」 당신이 그렇다고 하자, 그녀는 가느다란 반지를 뽑아 당신의 손에 올려놓습니다. 「[slow]그럼 됐어요.[/slow] 페렌한테는 이것만.」

도착 효과: 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1 / 깃발 켬: [`rw_know`](../10_World_State_and_Flags/flags_opqr.md#rw_know) / 경험치 +40(맵별 배율 적용)

### node shut

`data/dialogues/sq_odette.json:28` · 화자 오데트 · **대화 끝**

> 오데트는 눈을 감고 있습니다. 눈꺼풀이 이따금 움직입니다.

### node leave

`data/dialogues/sq_odette.json:29` · 화자 오데트 · **대화 끝**

> 「[smile]천천히 다녀요.[/smile] 장터에서 그런 말 하는 사람은 나밖에 없을걸요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [duncan](#node-duncan) | greet「(봉한 상자를 건넨다) 전령 룬드가 보냈어요.」 → sealed「난 전했으니 이만.」 → ask「이걸 만든 하루들은 누구 거였는데요?」 → whose「둔칸이요. 하루치 품삯을 못 받았어요.」 | 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent)<br>깃발 켬: [`rw_choice`](../10_World_State_and_Flags/flags_opqr.md#rw_choice)<br>경험치 +60(맵별 배율 적용) |
| [yes](#node-yes) | greet「(봉한 상자를 건넨다) 전령 룬드가 보냈어요.」 → sealed「난 전했으니 이만.」 → ask「전할게요. 이번에도 열지 않고.」 | 깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent)<br>경험치 +80(맵별 배율 적용) |
| [own](#node-own) | greet「(봉한 상자를 건넨다) 전령 룬드가 보냈어요.」 → sealed「난 전했으니 이만.」 → ask「당신이 써요. 그 아침은 당신 거예요.」 | 아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1<br>아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1<br>깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent)<br>깃발 켬: [`rw_own`](../10_World_State_and_Flags/flags_opqr.md#rw_own)<br>경험치 +100(맵별 배율 적용) |
| [told](#node-told) | greet「(빈 상자를 건넨다) …열어 봤어요.」 → confess「흰색이요. 새가 스무 마리쯤 날아갔어요. 빵 냄…」 | 아이템 잃음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1<br>아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1<br>깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent)<br>깃발 켬: [`rw_told`](../10_World_State_and_Flags/flags_opqr.md#rw_told)<br>경험치 +80(맵별 배율 적용) |
| [pay](#node-pay) | greet「(빈 상자를 건넨다) …열어 봤어요.」 → confess「미안해요. 값은 치를게요. (금화 100)」 | 아이템 잃음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1<br>아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1<br>금화 +90<br>깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent)<br>경험치 +80(맵별 배율 적용) |
| [nothing](#node-nothing) | greet「(빈 상자를 건넨다) …열어 봤어요.」 → confess「별거 없었어요.」 | 아이템 잃음: [빈 상자](../07_Item_and_Equipment_Database/item_misc.md#empty_box) ×1<br>깃발 켬: [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut) |
| [lost](#node-lost) | greet「상자는 길에서 잃어버렸어요.」 | 깃발 켬: [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut) |
| [sold](#node-sold) | greet「상자는 팔았어요. 조합에.」 | 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1<br>깃발 켬: [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent)<br>깃발 켬: [`rw_given`](../10_World_State_and_Flags/flags_opqr.md#rw_given) |
| [gave](#node-gave) | after「상자는 둔칸에게 줬어요. 품삯을 못 받은 사람이…」 | 아이템 얻음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1<br>깃발 켬: [`rw_know`](../10_World_State_and_Flags/flags_opqr.md#rw_know)<br>경험치 +40(맵별 배율 적용) |
| [shut](#node-shut) | 바로 | 변화 없음 |
| [leave](#node-leave) | after「곧 떠나요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`rw_met`](../10_World_State_and_Flags/flags_opqr.md#rw_met) | 대화 [sq_feren/years](../04_Dialogue_Database/sq_feren.md#node-years) 선택지 1 — 선택지 조건 |
| [`rw_given`](../10_World_State_and_Flags/flags_opqr.md#rw_given) | ⚠ 쓰는 곳 없음 |
| [`rw_sent`](../10_World_State_and_Flags/flags_opqr.md#rw_sent) | 대화 [sq_feren/say](../04_Dialogue_Database/sq_feren.md#node-say) 선택지 1 — 선택지 조건<br>퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 sent |
| [`rw_choice`](../10_World_State_and_Flags/flags_opqr.md#rw_choice) | 대화 [sq_duncan/again](../04_Dialogue_Database/sq_duncan.md#node-again) 선택지 2 — 선택지 조건 |
| [`rw_own`](../10_World_State_and_Flags/flags_opqr.md#rw_own) | 대화 [sq_feren/say](../04_Dialogue_Database/sq_feren.md#node-say) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [sq_feren/ring](../04_Dialogue_Database/sq_feren.md#node-ring) 선택지 2 — 선택지 조건<br>대화 [sq_feren/ring](../04_Dialogue_Database/sq_feren.md#node-ring) 선택지 3 — 선택지 조건(꺼져 있어야 함) |
| [`rw_told`](../10_World_State_and_Flags/flags_opqr.md#rw_told) | 대화 [sq_feren/ring](../04_Dialogue_Database/sq_feren.md#node-ring) 선택지 1 — 선택지 조건 |
| [`rw_shut`](../10_World_State_and_Flags/flags_opqr.md#rw_shut) | 퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 shut (실패) |
| [`rw_know`](../10_World_State_and_Flags/flags_opqr.md#rw_know) | 이 대화 안에서만 쓰임 |
