# sq_midge — 꼬마 고블린 모기

| 항목 | 내용 |
|---|---|
| 화자 | 꼬마 고블린 모기 / Midge, a Goblin Child |
| 인물 | [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | indifferent |
| 규모 | 노드 16 · 선택지 23(조건 3, 판정 3) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 23/23 실행, 줄거리 시뮬레이션이 노드 5/16 방문 |
| 원본 | `data/dialogues/sq_midge.json` |
| 기획 메모(원본 note_ko) | 장화를 새 둥지로 쓰는 고블린 아이. 장화 속에 까치 새끼가 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [꼬마 고블린 모기](../03_NPC_Database/ashbrook_vale__midge.md)에게 말 걸기(칸 6,58) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:561` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bt_got` 그리고 꺼짐(`bt_scared`) | [done](#node-done) | `data/dialogues/sq_midge.json:5` |
| 2 | `bt_kid` | [again](#node-again) | `data/dialogues/sq_midge.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_midge.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bt_got  그리고 꺼짐( bt_scared )"| n14
  S -->|" bt_kid "| n1
  n0["greet<br/>바위 그늘에 고블린 아이가 장화 한 짝을…<br/>⚑bt_kid"]
  n1["again<br/>모기가 장화를 끌어안습니다. 장화가 짹 …"]
  n2["chick<br/>아이가 장화 목을 조금 벌려 보여 줍니다…"]
  n3["owner<br/>「거짓말. 임자 없었어. 땅에 있었어.」…"]
  n4(["nest<br/>아이가 한참 망설이다가 새끼를 두 손으로…<br/>＋magpie_chick<br/>⚑bt_chick"])
  class n4 fin
  n5(["trade<br/>「봤어! 다 봤어! 엄마 새가 빙글빙글 …<br/>＋left_boot<br/>⚑bt_got"])
  class n5 fin
  n6(["ankle<br/>당신이 천을 감아 주는 동안 아이는 숨도…<br/>＋left_boot<br/>⚑bt_got<br/>⚑bt_ankle"])
  class n6 fin
  n7["ankle_no<br/>당신이 건드리자마자 아이가 비명을 지르고…"]
  n8(["hat<br/>아이가 모자에 손을 넣어 봅니다. 볼에도…<br/>＋left_boot<br/>⚑bt_got"])
  class n8 fin
  n9["hat_no<br/>아이가 냄새를 맡아 보더니 코를 싸쥡니다…"]
  n10(["coin<br/>아이가 금화를 하나씩 깨물어 봅니다. 「…<br/>＋left_boot<br/>⚑bt_got"])
  class n10 fin
  n11(["food<br/>아이가 고기를 절반으로 찢습니다. 절반은…<br/>＋left_boot<br/>⚑bt_got"])
  class n11 fin
  n12(["scare<br/>아이가 장화를 떨어뜨리고 뒷걸음칩니다. …<br/>＋left_boot<br/>⚑bt_got<br/>⚑bt_scared"])
  class n12 fin
  n13["laugh<br/>아이가 눈을 동그랗게 떴다가 깔깔 웃습니…"]
  n14(["done<br/>「크르르르!」 아이가 반갑게 으르렁거립니…"])
  class n14 fin
  n15(["leave<br/>등 뒤에서 아이가 장화에 대고 속삭입니다…"])
  class n15 fin
  n0 -->|"1. 장화 안에 뭐가 들었어?"| n2
  n0 -->|"2. 그 장화, 임자가 찾고 있어."| n3
  n0 -->|"3. 성공: (이를 드러내고 마주 으르렁거린다…  위협 매력 DC 10 "| n12
  n0 -.->|"3. 실패: (이를 드러내고 마주 으르렁거린다…"| n13
  n0 -->|"4. (그냥 간다)"| n15
  n1 -->|"🔒1. 새끼를 둥지에 올려 줬어."| n5
  n1 -->|"🔒2. 그 새, 둥지에 데려다줄까?"| n4
  n1 -->|"🔒3. (먹을 것을 내민다) 바꿀래?"| n11
  n1 -->|"4. 금화 다섯 닢이면 어때?"| n10
  n1 -->|"5. (그냥 간다)"| n15
  n2 -->|"1. 내가 둥지에 올려 줄게."| n4
  n2 -->|"2. 성공: (발목부터 봐 준다)  의학 지혜 DC 10 "| n6
  n2 -.->|"2. 실패: (발목부터 봐 준다)"| n7
  n2 -->|"3. 새는 두고, 장화만 줘."| n3
  n3 -->|"1. 장화 안에 뭐가 들었는데?"| n2
  n3 -->|"2. 금화 다섯 닢이면 어때?"| n10
  n3 -->|"3. 성공: 집이 바뀌면 되지. 이 모자가 더…  설득 매력 DC 12 "| n8
  n3 -.->|"3. 실패: 집이 바뀌면 되지. 이 모자가 더…"| n9
  n3 -->|"4. (그냥 간다)"| n15
  n7 -->|"1. 알았어. 그럼 새를 둥지에 올려 …"| n4
  n7 -->|"2. (그냥 간다)"| n15
  n9 -->|"1. 금화 다섯 닢이면 어때?"| n10
  n9 -->|"2. 그럼 새를 둥지에 올려 줄게."| n4
  n9 -->|"3. (그냥 간다)"| n15
  n13 -->|"1. (배운 대로 해 본다) 크르르르."| n2
  n13 -->|"2. (그냥 간다)"| n15
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_midge.json:10` · 화자 꼬마 고블린 모기

> 바위 그늘에 고블린 아이가 장화 한 짝을 끌어안고 앉아 있습니다. 당신을 보더니 이빨을 드러내고 으르렁거립니다. 그러자 장화 안에서도 짹짹 소리가 납니다. 「[whisper]쉿! 너 말고.[/whisper] …이거 내 거야. 저리 가.」

도착 효과: 깃발 켬: [`bt_kid`](../10_World_State_and_Flags/flags_abc.md#bt_kid)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장화 안에 뭐가 들었어? | — | → [chick](#node-chick) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | 그 장화, 임자가 찾고 있어. | — | → [owner](#node-owner) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (이를 드러내고 마주 으르렁거린다) | 🎲 위협(매력) DC 10 | 성공 → [scare](#node-scare)<br>실패 → [laugh](#node-laugh) | 구현 완료 — 엔진 실행 | `10` |
| 4 | (그냥 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node again

`data/dialogues/sq_midge.json:11` · 화자 꼬마 고블린 모기

> 모기가 장화를 끌어안습니다. 장화가 짹 하고 웁니다. 「또 왔어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 새끼를 둥지에 올려 줬어. | `bt_nest` | → [trade](#node-trade) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 그 새, 둥지에 데려다줄까? | 꺼짐(`bt_nest`) 그리고 꺼짐([소지품: magpie_chick]) | → [nest](#node-nest) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (먹을 것을 내민다) 바꿀래? | [소지품: dried_beef_sausage] | → [food](#node-food)<br>아이템 잃음: [말린 소고기 소시지](../07_Item_and_Equipment_Database/item_food.md#dried_beef_sausage) ×1 | 구현 완료 — 엔진 실행 | `11` |
| 4 | 금화 다섯 닢이면 어때? | 금화 5 필요 | → [coin](#node-coin)<br>금화 -5 | 구현 완료 — 엔진 실행 | `11` |
| 5 | (그냥 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node chick

`data/dialogues/sq_midge.json:12` · 화자 꼬마 고블린 모기

> 아이가 장화 목을 조금 벌려 보여 줍니다. 깃털도 다 안 난 까치 새끼가 입을 쩍 벌리고 있습니다. 「떨어졌어. [b]저 위에서.[/b] 엄마 새가 못 데려가. 나도 못 올라가. 나 다리 아파.」 아이의 발목이 부어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 둥지에 올려 줄게. | — | → [nest](#node-nest) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (발목부터 봐 준다) | 🎲 의학(지혜) DC 10 | 성공 → [ankle](#node-ankle)<br>실패 → [ankle_no](#node-ankle_no) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 새는 두고, 장화만 줘. | — | → [owner](#node-owner) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |

### node owner

`data/dialogues/sq_midge.json:13` · 화자 꼬마 고블린 모기

> 「[angry]거짓말. 임자 없었어. 땅에 있었어.[/angry]」 아이가 장화를 더 꽉 안습니다. 「그리고 얘 집이야. 네 집 뺏으면 좋아?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장화 안에 뭐가 들었는데? | — | → [chick](#node-chick) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 금화 다섯 닢이면 어때? | 금화 5 필요 | → [coin](#node-coin)<br>금화 -5 | 구현 완료 — 엔진 실행 | `13` |
| 3 | 집이 바뀌면 되지. 이 모자가 더 따뜻해. | 🎲 설득(매력) DC 12 | 성공 → [hat](#node-hat)<br>실패 → [hat_no](#node-hat_no) | 구현 완료 — 엔진 실행 | `13` |
| 4 | (그냥 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node nest

`data/dialogues/sq_midge.json:14` · 화자 꼬마 고블린 모기 · **대화 끝**

> 아이가 한참 망설이다가 새끼를 두 손으로 떠서 건넵니다. 「[whisper]꽉 쥐면 안 돼. 숨 쉬게.[/whisper] 저기 바위 꼭대기야. 까치가 쪼아도 때리지 마. 엄마라서 그래.」

도착 효과: 아이템 얻음: [까치 새끼](../07_Item_and_Equipment_Database/item_misc.md#magpie_chick) ×1 / 깃발 켬: [`bt_chick`](../10_World_State_and_Flags/flags_abc.md#bt_chick)

### node trade

`data/dialogues/sq_midge.json:15` · 화자 꼬마 고블린 모기 · **대화 끝**

> 「[grin]봤어! 다 봤어![/grin] 엄마 새가 빙글빙글 돌았어!」 아이가 장화를 거꾸로 들고 탈탈 텁니다. 지푸라기와 새똥과, 덜그럭 소리가 나는 [b]뒤축[/b]. 「이제 빈집이야. 가져. 냄새나.」

도착 효과: 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 / 깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) / 경험치 +40(맵별 배율 적용)

### node ankle

`data/dialogues/sq_midge.json:16` · 화자 꼬마 고블린 모기 · **대화 끝**

> 당신이 천을 감아 주는 동안 아이는 숨도 쉬지 않습니다. 다 감자 발목을 이리저리 돌려 봅니다. 「…안 아프다. 너 고블린이야?」 그러더니 장화에서 새끼를 꺼내 제 모자에 옮겨 담습니다. 「가져. 나는 이제 올라갈 수 있어.」

도착 효과: 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 / 깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) / 깃발 켬: [`bt_ankle`](../10_World_State_and_Flags/flags_abc.md#bt_ankle) / 경험치 +50(맵별 배율 적용)

### node ankle_no

`data/dialogues/sq_midge.json:17` · 화자 꼬마 고블린 모기

> 당신이 건드리자마자 아이가 비명을 지르고, 장화도 비명을 지릅니다. 「[angry]아파! 만지지 마![/angry]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 알았어. 그럼 새를 둥지에 올려 줄게. | — | → [nest](#node-nest) | 구현 완료 — 엔진 실행 | `17` |
| 2 | (그냥 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node hat

`data/dialogues/sq_midge.json:18` · 화자 꼬마 고블린 모기 · **대화 끝**

> 아이가 모자에 손을 넣어 봅니다. 볼에도 대 봅니다. 「…[b]진짜[/b] 따뜻하다.」 이사는 금방 끝납니다. 새끼는 모자 속에서 두어 번 돌더니 잠들어 버립니다. 「장화는 가져. 모자가 더 좋은 집이야.」

도착 효과: 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 / 깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) / 경험치 +40(맵별 배율 적용)

### node hat_no

`data/dialogues/sq_midge.json:19` · 화자 꼬마 고블린 모기

> 아이가 냄새를 맡아 보더니 코를 싸쥡니다. 「[grin]네 머리 냄새 나. 얘 죽어.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 금화 다섯 닢이면 어때? | 금화 5 필요 | → [coin](#node-coin)<br>금화 -5 | 구현 완료 — 엔진 실행 | `19` |
| 2 | 그럼 새를 둥지에 올려 줄게. | — | → [nest](#node-nest) | 구현 완료 — 엔진 실행 | `19` |
| 3 | (그냥 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node coin

`data/dialogues/sq_midge.json:20` · 화자 꼬마 고블린 모기 · **대화 끝**

> 아이가 금화를 하나씩 깨물어 봅니다. 「[grin]안 달다.[/grin] 근데 반짝여.」 새끼는 풀로 엮은 둥지로 옮겨지고, 장화는 당신 것이 됩니다. 금화 하나는 새끼 옆에 놓입니다. 「까치는 이거 좋아해.」

도착 효과: 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 / 깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) / 경험치 +30(맵별 배율 적용)

### node food

`data/dialogues/sq_midge.json:21` · 화자 꼬마 고블린 모기 · **대화 끝**

> 아이가 고기를 절반으로 찢습니다. 절반은 제 입에, 절반은 잘게 뜯어 장화 속에. 「…얘가 다 먹었다. [b]배부르면 집이 좁대.[/b]」 새끼는 아이의 모자로 이사하고, 장화는 당신 것이 됩니다.

도착 효과: 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 / 깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) / 경험치 +40(맵별 배율 적용)

### node scare

`data/dialogues/sq_midge.json:22` · 화자 꼬마 고블린 모기 · **대화 끝**

> 아이가 장화를 떨어뜨리고 뒷걸음칩니다. 떨어진 장화에서 짹 소리가 한 번 나고 멎습니다. 아이가 새끼를 낚아채 품에 넣고 달아납니다. 다리를 절면서도 빠르군요. 장화만 남았습니다.

도착 효과: 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1 / 깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) / 깃발 켬: [`bt_scared`](../10_World_State_and_Flags/flags_abc.md#bt_scared)

### node laugh

`data/dialogues/sq_midge.json:23` · 화자 꼬마 고블린 모기

> 아이가 눈을 동그랗게 떴다가 깔깔 웃습니다. 「[grin]못한다! 이렇게 하는 거야. 크르르르![/grin]」 장화도 따라서 짹짹거립니다. 당신은 으르렁거리는 법을 배우고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (배운 대로 해 본다) 크르르르. | — | → [chick](#node-chick) | 구현 완료 — 엔진 실행 | `23` |
| 2 | (그냥 간다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `23` |

### node done

`data/dialogues/sq_midge.json:24` · 화자 꼬마 고블린 모기 · **대화 끝**

> 「[grin]크르르르![/grin]」 아이가 반갑게 으르렁거립니다. 머리 위로 까치 한 마리가 빙글빙글 돕니다.

### node leave

`data/dialogues/sq_midge.json:25` · 화자 꼬마 고블린 모기 · **대화 끝**

> 등 뒤에서 아이가 장화에 대고 속삭입니다. 「[whisper]갔어. 이제 울어도 돼.[/whisper]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [nest](#node-nest) | again「그 새, 둥지에 데려다줄까?」 | 아이템 얻음: [까치 새끼](../07_Item_and_Equipment_Database/item_misc.md#magpie_chick) ×1<br>깃발 켬: [`bt_chick`](../10_World_State_and_Flags/flags_abc.md#bt_chick) |
| [trade](#node-trade) | again「새끼를 둥지에 올려 줬어.」 | 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1<br>깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got)<br>경험치 +40(맵별 배율 적용) |
| [ankle](#node-ankle) | greet「장화 안에 뭐가 들었어?」 → chick「(발목부터 봐 준다)」(성공) | 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1<br>깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got)<br>깃발 켬: [`bt_ankle`](../10_World_State_and_Flags/flags_abc.md#bt_ankle)<br>경험치 +50(맵별 배율 적용) |
| [hat](#node-hat) | greet「그 장화, 임자가 찾고 있어.」 → owner「집이 바뀌면 되지. 이 모자가 더 따뜻해.」(성공) | 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1<br>깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got)<br>경험치 +40(맵별 배율 적용) |
| [coin](#node-coin) | again「금화 다섯 닢이면 어때?」 | 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1<br>깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got)<br>경험치 +30(맵별 배율 적용) |
| [food](#node-food) | again「(먹을 것을 내민다) 바꿀래?」 | 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1<br>깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got)<br>경험치 +40(맵별 배율 적용) |
| [scare](#node-scare) | greet「(이를 드러내고 마주 으르렁거린다)」(성공) | 아이템 얻음: [왼짝 장화](../07_Item_and_Equipment_Database/magic_accessories.md#left_boot) ×1<br>깃발 켬: [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got)<br>깃발 켬: [`bt_scared`](../10_World_State_and_Flags/flags_abc.md#bt_scared) |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | again「(그냥 간다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bt_kid`](../10_World_State_and_Flags/flags_abc.md#bt_kid) | 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 3 — 선택지 조건<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 시작<br>퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 kid |
| [`bt_chick`](../10_World_State_and_Flags/flags_abc.md#bt_chick) | ⚠ 쓰는 곳 없음 |
| [`bt_got`](../10_World_State_and_Flags/flags_abc.md#bt_got) | 퀘스트 [왼짝 장화](../05_Quest_Database/sq_left_boot.md) — 퀘스트 단계 got |
| [`bt_ankle`](../10_World_State_and_Flags/flags_abc.md#bt_ankle) | ⚠ 쓰는 곳 없음 |
| [`bt_scared`](../10_World_State_and_Flags/flags_abc.md#bt_scared) | 이 대화 안에서만 쓰임 |
