# sq_vasco — 감독 바스코

| 항목 | 내용 |
|---|---|
| 화자 | 감독 바스코 / Vasco the Foreman |
| 인물 | [감독 바스코](../03_NPC_Database/lent_market__vasco.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 12 · 선택지 19(조건 8, 판정 2) · 끝 6 |
| 실행 확인 | 엔진에서 선택지 19/19 실행, 줄거리 시뮬레이션이 노드 3/12 방문 |
| 원본 | `data/dialogues/sq_vasco.json` |
| 기획 메모(원본 note_ko) | '받지 못한 품삯' — 하루를 빼돌린 감독. 설득·협박·장부·내기(vasco_eye). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [감독 바스코](../03_NPC_Database/lent_market__vasco.md)에게 말 걸기(칸 48,38) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | `data/maps/lent_market.json:177` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `dn_won` | [won](#node-won) | `data/dialogues/sq_vasco.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_vasco.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" dn_won "| n9
  n0["greet<br/>감독이 책상 위에서 주사위를 굴리고 있습…<br/>⚑vs_met"]
  n1["dun<br/>「줬어. 장부에 있다.」 감독이 책상 위…"]
  n2["name<br/>감독이 병을 뒤집어 이름이 안 보이게 합…"]
  n3(["give<br/>감독이 코로 숨을 길게 내쉬더니 병을 떼…<br/>＋wage_day<br/>⚑dn_won"])
  class n3 fin
  n4["caught<br/>바스코의 손이 장부 위에서 굳습니다. 모…"]
  n5(["all<br/>바스코가 책상 서랍을 엽니다. 작은 모래…<br/>＋wage_day<br/>⚑dn_won<br/>⚑dn_all"])
  class n5 fin
  n6(["bribe<br/>금화 마흔 닢과 모래병이 책상 위를 미끄…<br/>＋wage_day<br/>금화+40<br/>⚑dn_won"])
  class n6 fin
  n7["deny<br/>「할 말 끝났어? 뒤에 줄 섰다.」 뒤에…"]
  n8(["dice<br/>감독의 눈이 반짝입니다. 「병을 걸자고?…"])
  class n8 fin
  n9["won<br/>감독이 빈 허리띠를 만지작거립니다. 「주…"]
  n10(["dice2<br/>「돈이라면야.」 주사위가 벌써 굴러가고 …"])
  class n10 fin
  n11(["leave<br/>「바빠. 하루가 짧거든.」"])
  class n11 fin
  n0 -->|"🔒1. 둔칸이라는 일꾼이 하루치를 못 받…"| n1
  n0 -->|"2. 허리에 찬 그 병, 이름이 적혀 …"| n2
  n0 -->|"🔒3. 혼자 굴리면 재미없죠. 한 판 할…"| n8
  n0 -->|"4. 됐어요."| n11
  n1 -->|"🔒1. 장부에 적힌 서명이 전부 같은 글…"| n4
  n1 -->|"2. 성공: 두 명이요? 열이 되면 조합이 물…  설득 매력 DC 14 "| n3
  n1 -.->|"2. 실패: 두 명이요? 열이 되면 조합이 물…"| n7
  n1 -->|"3. 성공: (책상에 손을 짚고 몸을 숙인다)…  위협 매력 DC 13 "| n3
  n1 -.->|"3. 실패: (책상에 손을 짚고 몸을 숙인다)…"| n7
  n1 -->|"🔒4. 그럼 그 하루, 걸고 한 판 해요…"| n8
  n1 -->|"5. 됐어요."| n11
  n1 -->|"🔒6. 우리 얼굴 봐서 하루만 돌려줘요.…"| n3
  n2 -->|"🔒1. '둔칸'이라고 적혀 있는데요."| n1
  n2 -->|"🔒2. 그럼 그걸 걸고 한 판 해요."| n8
  n2 -->|"3. 됐어요."| n11
  n4 -->|"1. 둔칸의 하루. 그리고 그동안 빼돌…"| n5
  n4 -->|"2. 하루하고, 입 다무는 값으로 금화…"| n6
  n7 -->|"🔒1. 그럼 한 판 해요. 그 병을 걸고…"| n8
  n7 -->|"2. (물러난다)"| n11
  n9 -->|"1. 한 판 더 해요. 이번에는 돈으로…"| n10
  n9 -->|"2. 끝났어요."| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_vasco.json:10` · 화자 감독 바스코

> 감독이 책상 위에서 주사위를 굴리고 있습니다. 허리에는 [b]작은 모래병[/b] 하나가 매달려 있습니다. 병에 붙은 종이가 떨어지려고 하는군요. 「일자리? 하루 일하면 하루 준다. 밥은 네가 알아서 먹고.」

도착 효과: 깃발 켬: [`vs_met`](../10_World_State_and_Flags/flags_stuv.md#vs_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둔칸이라는 일꾼이 하루치를 못 받았다던데요. | `dn_asked` | → [dun](#node-dun) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 허리에 찬 그 병, 이름이 적혀 있네요. | — | → [name](#node-name) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 3 | 혼자 굴리면 재미없죠. 한 판 할까요? | 꺼짐(`dn_won`) | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 됐어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node dun

`data/dialogues/sq_vasco.json:11` · 화자 감독 바스코

> 「줬어. 장부에 있다.」 감독이 책상 위의 장부를 손바닥으로 덮습니다. 「못 받았다는 놈이 하루에 [b]둘[/b]씩은 있지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 장부에 적힌 서명이 전부 같은 글씨던데요. | [소지품: foreman_ledger] | → [caught](#node-caught) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 두 명이요? 열이 되면 조합이 물어볼 텐데요. | 🎲 설득(매력) DC 14 | 성공 → [give](#node-give)<br>실패 → [deny](#node-deny) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (책상에 손을 짚고 몸을 숙인다) 하루치. 지금. | 🎲 위협(매력) DC 13 | 성공 → [give](#node-give)<br>실패 → [deny](#node-deny) | 구현 완료 — 엔진 실행 | `11` |
| 4 | 그럼 그 하루, 걸고 한 판 해요. | 꺼짐(`dn_won`) | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `11` |
| 5 | 됐어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |
| 6 | 우리 얼굴 봐서 하루만 돌려줘요. 하루잖아요. | `charmed` | → [give](#node-give) | 구현 완료 — 엔진 실행 | `11` |

### node name

`data/dialogues/sq_vasco.json:12` · 화자 감독 바스코

> 감독이 병을 뒤집어 이름이 안 보이게 합니다. 「내 거야. [wary]이름이 비슷한 놈이 있는 거지.[/wary]」 종이에 적힌 이름은 '바스코'와는 조금도 비슷하지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | '둔칸'이라고 적혀 있는데요. | `dn_met` | → [dun](#node-dun) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그럼 그걸 걸고 한 판 해요. | 꺼짐(`dn_won`) | → [dice](#node-dice) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 3 | 됐어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `12` |

### node give

`data/dialogues/sq_vasco.json:13` · 화자 감독 바스코 · **대화 끝**

> 감독이 코로 숨을 길게 내쉬더니 병을 떼어 책상에 던집니다. 「가져가. [angry]다음부터는 제때 와서 받으라고 해.[/angry]」 제때 못 온 것은 굳었기 때문이라는 말은, 하지 않아도 알 것 같습니다.

도착 효과: 아이템 얻음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1 / 깃발 켬: [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) / 경험치 +40(맵별 배율 적용)

### node caught

`data/dialogues/sq_vasco.json:14` · 화자 감독 바스코

> 바스코의 손이 장부 위에서 굳습니다. 모래가 모자라서 굳은 것은 아닙니다. 「[whisper]…얼마면 돼.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 둔칸의 하루. 그리고 그동안 빼돌린 것도 전부. | — | → [all](#node-all) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 하루하고, 입 다무는 값으로 금화 마흔. | — | → [bribe](#node-bribe) | 구현 완료 — 엔진 실행 | `14` |

### node all

`data/dialogues/sq_vasco.json:15` · 화자 감독 바스코 · **대화 끝**

> 바스코가 책상 서랍을 엽니다. 작은 모래병 아홉 개가 굴러다닙니다. 전부 다른 이름입니다. 「[shake]내가 다 쓴 건 아니야. 반은 남아 있잖아.[/shake]」 그날 오후, 장터의 짐꾼 여덟이 갑자기 뛰어다니기 시작합니다.

도착 효과: 아이템 얻음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1 / 깃발 켬: [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) / 깃발 켬: [`dn_all`](../10_World_State_and_Flags/flags_def.md#dn_all) / 경험치 +80(맵별 배율 적용) / 공동체 평판 +4: lent_market — 빼돌린 하루를 돌려받아 줌

### node bribe

`data/dialogues/sq_vasco.json:16` · 화자 감독 바스코 · **대화 끝**

> 금화 마흔 닢과 모래병이 책상 위를 미끄러져 옵니다. 바스코는 벌써 장부의 그 쪽을 찢고 있습니다.

도착 효과: 아이템 얻음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1 / 금화 +40 / 깃발 켬: [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won)

### node deny

`data/dialogues/sq_vasco.json:17` · 화자 감독 바스코

> 「[grin]할 말 끝났어?[/grin] 뒤에 줄 섰다.」 뒤에는 아무도 없습니다. 감독은 다시 주사위를 굴립니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 한 판 해요. 그 병을 걸고. | 꺼짐(`dn_won`) | → [dice](#node-dice) | 구현 완료 — 엔진 실행 | `17` |
| 2 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `17` |

### node dice

`data/dialogues/sq_vasco.json:18` · 화자 감독 바스코 · **대화 끝**

> 감독의 눈이 반짝입니다. 「[grin]병을 걸자고? 나야 어차피 공짜로 얻은…[/grin] 크흠. 앉아. 스물하나 넘으면 지는 거야.」

도착 효과: {"type": "play_table", "table": "vasco_eye", "ko": "{\"type\": \"play_table\", \"table\": \"vasco_eye\"}"}

### node won

`data/dialogues/sq_vasco.json:19` · 화자 감독 바스코

> 감독이 빈 허리띠를 만지작거립니다. 「[tired]주사위가 나를 싫어해.[/tired] 볼일 끝났지?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 판 더 해요. 이번에는 돈으로. | — | → [dice2](#node-dice2) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 끝났어요. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node dice2

`data/dialogues/sq_vasco.json:20` · 화자 감독 바스코 · **대화 끝**

> 「[grin]돈이라면야.[/grin]」 주사위가 벌써 굴러가고 있습니다.

도착 효과: {"type": "play_table", "table": "vasco_eye", "ko": "{\"type\": \"play_table\", \"table\": \"vasco_eye\"}"}

### node leave

`data/dialogues/sq_vasco.json:21` · 화자 감독 바스코 · **대화 끝**

> 「바빠. 하루가 [b]짧거든.[/b]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [give](#node-give) | greet「둔칸이라는 일꾼이 하루치를 못 받았다던데요.」 → dun「두 명이요? 열이 되면 조합이 물어볼 텐데요.」(성공) | 아이템 얻음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1<br>깃발 켬: [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won)<br>경험치 +40(맵별 배율 적용) |
| [all](#node-all) | greet「둔칸이라는 일꾼이 하루치를 못 받았다던데요.」 → dun「장부에 적힌 서명이 전부 같은 글씨던데요.」 → caught「둔칸의 하루. 그리고 그동안 빼돌린 것도 전부.」 | 아이템 얻음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1<br>깃발 켬: [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won)<br>깃발 켬: [`dn_all`](../10_World_State_and_Flags/flags_def.md#dn_all)<br>경험치 +80(맵별 배율 적용)<br>공동체 평판 +4: lent_market — 빼돌린 하루를 돌려받아 줌 |
| [bribe](#node-bribe) | greet「둔칸이라는 일꾼이 하루치를 못 받았다던데요.」 → dun「장부에 적힌 서명이 전부 같은 글씨던데요.」 → caught「하루하고, 입 다무는 값으로 금화 마흔.」 | 아이템 얻음: [이름이 적힌 하루](../07_Item_and_Equipment_Database/item_misc.md#wage_day) ×1<br>금화 +40<br>깃발 켬: [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) |
| [dice](#node-dice) | greet「혼자 굴리면 재미없죠. 한 판 할까요?」 | {"type": "play_table", "table": "vasco_eye", "ko": "{\"type\": \"play_table\", \"table\": \"vasco_eye\"}"} |
| [dice2](#node-dice2) | won「한 판 더 해요. 이번에는 돈으로.」 | {"type": "play_table", "table": "vasco_eye", "ko": "{\"type\": \"play_table\", \"table\": \"vasco_eye\"}"} |
| [leave](#node-leave) | won「끝났어요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`vs_met`](../10_World_State_and_Flags/flags_stuv.md#vs_met) | ⚠ 쓰는 곳 없음 |
| [`dn_won`](../10_World_State_and_Flags/flags_def.md#dn_won) | 퀘스트 [받지 못한 품삯](../05_Quest_Database/sq_wages.md) — 퀘스트 단계 won |
| [`dn_all`](../10_World_State_and_Flags/flags_def.md#dn_all) | ⚠ 쓰는 곳 없음 |
