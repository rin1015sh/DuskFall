# sq_felik — 펠릭

| 항목 | 내용 |
|---|---|
| 화자 | 펠릭 / Felik |
| 인물 | [맨발의 농부](../03_NPC_Database/ashbrook_vale__felik.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 24(조건 8, 판정 2) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 24/24 실행, 줄거리 시뮬레이션이 노드 7/17 방문 |
| 원본 | `data/dialogues/sq_felik.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '왼짝 장화' — 농부의 거짓말. 뒤축에 불탄 농가 주인의 반지가 들어 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [맨발의 농부](../03_NPC_Database/ashbrook_vale__felik.md)에게 말 걸기(칸 56,101) | 꺼짐(`bt_done`) | `data/maps/ashbrook_vale.json:568` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bt_met` | [again](#node-again) | `data/dialogues/sq_felik.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/sq_felik.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bt_met "| n7
  n0["ask<br/>농부 하나가 길가에 앉아 맨발을 주무르고…<br/>⚑bt_met"]
  n1["mag<br/>「반짝이는 걸 좋아하잖소. 버클이 놋쇠거…"]
  n2["see<br/>농부는 장화 이야기를 할 때마다 불탄 농…<br/>⚑bt_doubt"]
  n3["nosee<br/>농부는 발바닥의 가시를 뽑느라 얼굴을 찡…"]
  n4["heel<br/>「뒤축? 뒤축이야 뭐… 굽이지. 장화에 …"]
  n5(["ok<br/>「고맙소! 사례는 하리다. 열… 아니, …"])
  class n5 fin
  n6(["sell<br/>「한 짝짜리 장화를 누가 사오?」 농부가…"])
  class n6 fin
  n7["again<br/>「찾았소? 까치 둥지는 올라가 봤고?」 …"]
  n8(["back<br/>농부가 장화를 낚아채 품에 안더니, 등을…<br/>금화+5<br/>⚑bt_done<br/>⚑bt_fooled"])
  class n8 fin
  n9["lie<br/>농부의 웃음이 천천히 지워집니다. 「…그…<br/>⚑bt_truth"]
  n10["know<br/>뒤축이 돌아가고, 은반지 하나가 당신과 …"]
  n11["lie2<br/>「불탄 집 안주인 손에서. 이미 죽어 있…<br/>⚑bt_truth"]
  n12(["names<br/>농부가 입을 열었다가 닫고, 다시 엽니다…<br/>⚑bt_done<br/>⚑bt_buried"])
  class n12 fin
  n13(["bury<br/>농부는 고개를 끄덕이고 장화 끈을 맵니다…<br/>⚑bt_done<br/>⚑bt_buried"])
  class n13 fin
  n14(["pity<br/>농부가 장화를 끌어안고 고개를 숙입니다.…<br/>⚑bt_done<br/>⚑bt_let"])
  class n14 fin
  n15(["ring<br/>당신의 손바닥에 놓인 반지는 아직 미지근…<br/>＋farm_ring<br/>⚑bt_done<br/>⚑bt_ring"])
  class n15 fin
  n16(["mine<br/>「허, 이런 날강도를 봤나!」 농부가 하…<br/>⚑bt_done<br/>⚑bt_kept"])
  class n16 fin
  n0 -->|"1. 까치가 장화를 물어 가요?"| n1
  n0 -->|"2. 성공: (농부가 어디를 보며 말하는지 살…  통찰 지혜 DC 12 "| n2
  n0 -.->|"2. 실패: (농부가 어디를 보며 말하는지 살…"| n3
  n0 -->|"3. 보면 가져다줄게요."| n5
  n0 -->|"4. 남은 한 짝을 팔지 그래요."| n6
  n1 -->|"1. 성공: (농부가 어디를 보며 말하는지 살…  통찰 지혜 DC 12 "| n2
  n1 -.->|"1. 실패: (농부가 어디를 보며 말하는지 살…"| n3
  n1 -->|"2. 보면 가져다줄게요."| n5
  n2 -->|"1. 뒤축에 뭐가 들었어요?"| n4
  n2 -->|"2. 보면 가져다줄게요."| n5
  n3 -->|"1. 보면 가져다줄게요."| n5
  n4 -->|"1. 알았어요. 찾으면 말하죠."| n5
  n7 -->|"🔒1. (그 앞에서 장화의 뒤축을 비틀어…"| n10
  n7 -->|"🔒2. (장화를 돌려준다) 여기, 찾았어…"| n8
  n7 -->|"🔒3. 그 장화, 당신 거 맞아요?"| n9
  n7 -->|"🔒4. 장화는 내가 신기로 했어요."| n16
  n7 -->|"5. 아직이요."| n5
  n9 -->|"🔒1. 반지는 농가에 묻어 줘요. 장화는…"| n13
  n9 -->|"🔒2. (장화를 통째로 준다) 못 들은 …"| n14
  n9 -->|"🔒3. 도둑질은 도둑질이에요. 둘 다 내…"| n16
  n9 -->|"🔒4. 장화를 찾으면 그때 얘기해요."| n5
  n10 -->|"1. 어디서 난 거예요?"| n11
  n10 -->|"2. 이유는 안 물을게요. 잘 가요."| n14
  n11 -->|"1. 당신이 묻어 줘요. 주인 곁에."| n13
  n11 -->|"2. (반지를 받는다)"| n15
  n11 -->|"3. 애들 이름이 뭐였어요?"| n12
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/sq_felik.json:10` · 화자 펠릭

> 농부 하나가 길가에 앉아 맨발을 주무르고 있습니다. 오른발에만 장화를 신었군요. 「아, 여보시오. 혹시 [b]왼짝 장화[/b] 못 봤소? 까치가 물어 갔어. 진짜요. 이만한 까치가.」 농부가 두 팔을 벌려 보입니다.

도착 효과: 깃발 켬: [`bt_met`](../10_World_State_and_Flags/flags_abc.md#bt_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 까치가 장화를 물어 가요? | — | → [mag](#node-mag) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | (농부가 어디를 보며 말하는지 살핀다) | 🎲 통찰(지혜) DC 12 | 성공 → [see](#node-see)<br>실패 → [nosee](#node-nosee) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 보면 가져다줄게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 남은 한 짝을 팔지 그래요. | — | → [sell](#node-sell) | 구현 완료 — 엔진 실행 | `10` |

### node mag

`data/dialogues/sq_felik.json:11` · 화자 펠릭

> 「반짝이는 걸 좋아하잖소. 버클이 놋쇠거든. 저기 [b]고블린 놈들 땅 서쪽[/b], 좁은 골짜기 바위 꼭대기에 둥지가 있어요. 내가 올라가 보려 했는데, 보시다시피 발이 이래서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (농부가 어디를 보며 말하는지 살핀다) | 🎲 통찰(지혜) DC 12 | 성공 → [see](#node-see)<br>실패 → [nosee](#node-nosee) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 보면 가져다줄게요. | — | → [ok](#node-ok) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node see

`data/dialogues/sq_felik.json:12` · 화자 펠릭

> 농부는 장화 이야기를 할 때마다 불탄 농가 쪽을 흘끔거립니다. 그리고 버클보다 [b]뒤축[/b] 이야기를 먼저 하려다 말을 삼켰습니다. 잃어버린 것이 정말 장화일까요?

도착 효과: 깃발 켬: [`bt_doubt`](../10_World_State_and_Flags/flags_abc.md#bt_doubt)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뒤축에 뭐가 들었어요? | — | → [heel](#node-heel) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 보면 가져다줄게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `12` |

### node nosee

`data/dialogues/sq_felik.json:13` · 화자 펠릭

> 농부는 발바닥의 가시를 뽑느라 얼굴을 찡그리고 있습니다. 하지만 이야기는 어딘가 매끄럽지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 보면 가져다줄게요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `13` |

### node heel

`data/dialogues/sq_felik.json:14` · 화자 펠릭

> 「[wary]뒤축? 뒤축이야 뭐… 굽이지.[/wary] 장화에 굽 말고 뭐가 있겠소.」 농부가 하나 남은 장화를 엉덩이 밑으로 밀어 넣습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 알았어요. 찾으면 말하죠. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `14` |

### node ok

`data/dialogues/sq_felik.json:15` · 화자 펠릭 · **대화 끝**

> 「고맙소! 사례는 하리다. 열… 아니, [b]다섯[/b] 닢.」

### node sell

`data/dialogues/sq_felik.json:16` · 화자 펠릭 · **대화 끝**

> 「한 짝짜리 장화를 누가 사오?」 농부가 코웃음을 치다가 진지해집니다. 「…혹시 아는 사람 있소?」

### node again

`data/dialogues/sq_felik.json:17` · 화자 펠릭

> 「찾았소? 까치 둥지는 올라가 봤고?」 농부가 맨발을 탈탈 텁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그 앞에서 장화의 뒤축을 비틀어 본다) | [소지품: left_boot] | → [know](#node-know)<br>아이템 잃음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |
| 2 | (장화를 돌려준다) 여기, 찾았어요. | [소지품: left_boot] | → [back](#node-back)<br>아이템 잃음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 | 구현 완료 — 엔진 실행 | `17` |
| 3 | 그 장화, 당신 거 맞아요? | (`bt_doubt` 또는 `bt_kid`) | → [lie](#node-lie) | 구현 완료 — 엔진 실행 | `17` |
| 4 | 장화는 내가 신기로 했어요. | [소지품: left_boot] | → [mine](#node-mine) | 구현 완료 — 엔진 실행 | `17` |
| 5 | 아직이요. | — | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `17` |

### node back

`data/dialogues/sq_felik.json:18` · 화자 펠릭 · **대화 끝**

> 농부가 장화를 낚아채 품에 안더니, 등을 돌리고 뒤축부터 만져 봅니다. 어깨가 눈에 띄게 내려앉습니다. 「[smile]아이고, 고맙소. 정말로.[/smile] 자, 다섯 닢. 약속은 약속이니까.」 농부는 한 번도 돌아보지 않고 남쪽으로 절뚝이며 갑니다.

도착 효과: 금화 +5 / 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) / 깃발 켬: [`bt_fooled`](../10_World_State_and_Flags/flags_abc.md#bt_fooled) / 경험치 +40(맵별 배율 적용)

### node lie

`data/dialogues/sq_felik.json:19` · 화자 펠릭

> 농부의 웃음이 천천히 지워집니다. 「…그 집 사람들은 이미 다 죽어 있었소. [slow]불난 다음 날 갔지.[/slow] 안주인 손에 반지가 있더군. 그 사람은 이제 쓸 데가 없고, 나는 겨울에 애가 둘 죽었고. [shake]그래서 뺐소.[/shake] 뒤축에 넣고 뛰다가 고블린 땅에서 벗겨졌고. 까치는… 까치는 그냥 내가 싫어하는 새요.」

도착 효과: 깃발 켬: [`bt_truth`](../10_World_State_and_Flags/flags_abc.md#bt_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 반지는 농가에 묻어 줘요. 장화는 가져가고. | [소지품: left_boot] | → [bury](#node-bury)<br>아이템 잃음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 | 구현 완료 — 엔진 실행 | `19` |
| 2 | (장화를 통째로 준다) 못 들은 걸로 하죠. | [소지품: left_boot] | → [pity](#node-pity)<br>아이템 잃음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 | 구현 완료 — 엔진 실행 | `19` |
| 3 | 도둑질은 도둑질이에요. 둘 다 내가 갖죠. | [소지품: left_boot] | → [mine](#node-mine) | 구현 완료 — 엔진 실행 | `19` |
| 4 | 장화를 찾으면 그때 얘기해요. | 꺼짐([소지품: left_boot]) | → [ok](#node-ok) | 구현 완료 — 엔진 실행 | `19` |

### node know

`data/dialogues/sq_felik.json:20` · 화자 펠릭

> 뒤축이 돌아가고, 은반지 하나가 당신과 농부 사이의 흙 위에 떨어집니다. 농부는 줍지 않습니다. 당신이 건넨 장화를 안고 가만히 있습니다. 「…열었군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어디서 난 거예요? | — | → [lie2](#node-lie2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `20` |
| 2 | 이유는 안 물을게요. 잘 가요. | — | → [pity](#node-pity) | 구현 완료 — 엔진 실행 | `20` |

### node lie2

`data/dialogues/sq_felik.json:21` · 화자 펠릭

> 「불탄 집 안주인 손에서. 이미 죽어 있었소. [slow]나는 겨울에 애가 둘 죽었고.[/slow]」 농부가 반지를 주워 당신 쪽으로 내밉니다. 손이 떨립니다. 「가져가시오. 이걸 넣고 걸으면 발이 아파.」

도착 효과: 깃발 켬: [`bt_truth`](../10_World_State_and_Flags/flags_abc.md#bt_truth)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 묻어 줘요. 주인 곁에. | — | → [bury](#node-bury) | 구현 완료 — 엔진 실행 | `21` |
| 2 | (반지를 받는다) | — | → [ring](#node-ring) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `21` |
| 3 | 애들 이름이 뭐였어요? | — | → [names](#node-names) | 구현 완료 — 엔진 실행 | `21` |

### node names

`data/dialogues/sq_felik.json:22` · 화자 펠릭 · **대화 끝**

> 농부가 입을 열었다가 닫고, 다시 엽니다. 「…[slow]리스하고, 톰.[/slow]」 그는 한 번 더, 이번에는 조금 크게 말합니다. 「리스하고 톰. 겨울 뒤로 소리 내어 말한 적이 없었소.」 농부가 반지를 꽉 쥡니다. 「이건 제자리에 갖다 놓으리다.」

도착 효과: 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) / 깃발 켬: [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried) / 경험치 +75(맵별 배율 적용)

### node bury

`data/dialogues/sq_felik.json:23` · 화자 펠릭 · **대화 끝**

> 농부는 고개를 끄덕이고 장화 끈을 맵니다. 두 짝을 다 신고 서니 생각보다 키가 큰 사람이군요. 「무덤은 내가 파리다. 삽질은 할 줄 아니까. …[slow]고맙소.[/slow] 욕을 할 줄 알았는데.」

도착 효과: 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) / 깃발 켬: [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried) / 경험치 +75(맵별 배율 적용)

### node pity

`data/dialogues/sq_felik.json:24` · 화자 펠릭 · **대화 끝**

> 농부가 장화를 끌어안고 고개를 숙입니다. 무슨 말을 하려다가 끝내 하지 못하고, 남쪽으로 절뚝이며 갑니다. 몇 걸음 만에 멈춰 서서 맨발로 땅을 한 번 문지릅니다. 부끄러워하는 것 같습니다.

도착 효과: 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) / 깃발 켬: [`bt_let`](../10_World_State_and_Flags/flags_abc.md#bt_let) / 경험치 +50(맵별 배율 적용)

### node ring

`data/dialogues/sq_felik.json:25` · 화자 펠릭 · **대화 끝**

> 당신의 손바닥에 놓인 반지는 아직 미지근합니다. 농부는 장화를 신고 일어나, 이번에는 절뚝이지 않고 걸어갑니다.

도착 효과: 아이템 얻음: [농가 안주인의 은반지](../07_Item_and_Equipment_Database/item_misc.md#farm_ring) ×1 / 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) / 깃발 켬: [`bt_ring`](../10_World_State_and_Flags/flags_abc.md#bt_ring) / 경험치 +40(맵별 배율 적용)

### node mine

`data/dialogues/sq_felik.json:26` · 화자 펠릭 · **대화 끝**

> 「[angry]허, 이런 날강도를 봤나![/angry]」 농부가 하나 남은 장화를 벗어 치켜들었다가, 도로 신습니다. 던지고 나면 맨발이 둘이 됩니다.

도착 효과: 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) / 깃발 켬: [`bt_kept`](../10_World_State_and_Flags/flags_abc.md#bt_kept) / 경험치 +40(맵별 배율 적용)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [ok](#node-ok) | again「아직이요.」 | 변화 없음 |
| [sell](#node-sell) | ask「남은 한 짝을 팔지 그래요.」 | 변화 없음 |
| [back](#node-back) | again「(장화를 돌려준다) 여기, 찾았어요.」 | 금화 +5<br>깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done)<br>깃발 켬: [`bt_fooled`](../10_World_State_and_Flags/flags_abc.md#bt_fooled)<br>경험치 +40(맵별 배율 적용) |
| [names](#node-names) | again「(그 앞에서 장화의 뒤축을 비틀어 본다)」 → know「어디서 난 거예요?」 → lie2「애들 이름이 뭐였어요?」 | 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done)<br>깃발 켬: [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried)<br>경험치 +75(맵별 배율 적용) |
| [bury](#node-bury) | again「그 장화, 당신 거 맞아요?」 → lie「반지는 농가에 묻어 줘요. 장화는 가져가고.」 | 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done)<br>깃발 켬: [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried)<br>경험치 +75(맵별 배율 적용) |
| [pity](#node-pity) | again「(그 앞에서 장화의 뒤축을 비틀어 본다)」 → know「이유는 안 물을게요. 잘 가요.」 | 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done)<br>깃발 켬: [`bt_let`](../10_World_State_and_Flags/flags_abc.md#bt_let)<br>경험치 +50(맵별 배율 적용) |
| [ring](#node-ring) | again「(그 앞에서 장화의 뒤축을 비틀어 본다)」 → know「어디서 난 거예요?」 → lie2「(반지를 받는다)」 | 아이템 얻음: [농가 안주인의 은반지](../07_Item_and_Equipment_Database/item_misc.md#farm_ring) ×1<br>깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done)<br>깃발 켬: [`bt_ring`](../10_World_State_and_Flags/flags_abc.md#bt_ring)<br>경험치 +40(맵별 배율 적용) |
| [mine](#node-mine) | again「장화는 내가 신기로 했어요.」 | 깃발 켬: [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done)<br>깃발 켬: [`bt_kept`](../10_World_State_and_Flags/flags_abc.md#bt_kept)<br>경험치 +40(맵별 배율 적용) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bt_met`](../10_World_State_and_Flags/flags_abc.md#bt_met) | [하루장터](../02_World_and_Maps/lent_market.md)의 [펠릭](../03_NPC_Database/lent_market__felik_market.md)(`felik_market`) — 인물·적 등장 조건<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 시작<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 ask |
| [`bt_doubt`](../10_World_State_and_Flags/flags_abc.md#bt_doubt) | 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 doubt |
| [`bt_done`](../10_World_State_and_Flags/flags_abc.md#bt_done) | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [맨발의 농부](../03_NPC_Database/ashbrook_vale__felik.md)(`felik`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 done (완료) |
| [`bt_fooled`](../10_World_State_and_Flags/flags_abc.md#bt_fooled) | 대화 [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) — 시작 노드 갈림(let) |
| [`bt_truth`](../10_World_State_and_Flags/flags_abc.md#bt_truth) | 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 truth |
| [`bt_buried`](../10_World_State_and_Flags/flags_abc.md#bt_buried) | 대화 [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) — 시작 노드 갈림(buried)<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 buried (완료) |
| [`bt_let`](../10_World_State_and_Flags/flags_abc.md#bt_let) | 대화 [sq_felik_market](../04_Dialogue_Database/sq_felik_market.md) — 시작 노드 갈림(let) |
| [`bt_ring`](../10_World_State_and_Flags/flags_abc.md#bt_ring) | ⚠ 쓰는 곳 없음 |
| [`bt_kept`](../10_World_State_and_Flags/flags_abc.md#bt_kept) | ⚠ 쓰는 곳 없음 |
