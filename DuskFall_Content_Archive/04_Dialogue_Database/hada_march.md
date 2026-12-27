# hada_march — 하다

| 항목 | 내용 |
|---|---|
| 화자 | 하다 / Hada |
| 인물 | [하다](../03_NPC_Database/vartan_march__hada.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 14(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 6/8 방문 |
| 원본 | `data/dialogues/hada_march.json` |
| 기획 메모(원본 note_ko) | 바르탄 피난민 천막 — 감방 봉기의 하다를 다시 만난다(tc_rebels_free). 장부를 챙겨 갔으면 이름을 찾아 주고 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [하다](../03_NPC_Database/vartan_march__hada.md)에게 말 걸기(칸 68,95) | `tc_rebels_free` | `data/maps/vartan_march.json:544` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `hada_met` | [again](#node-again) | `data/dialogues/hada_march.json:5` |
| 2 | `tc_rebels_ledger` | [ledger](#node-ledger) | `data/dialogues/hada_march.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [plain](#node-plain) | `data/dialogues/hada_march.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n1
  S -->|" hada_met "| n2
  S -->|" tc_rebels_ledger "| n0
  n0["ledger<br/>여자가 상자 위에 장부를 펴 놓고 사람들…<br/>⚑hada_met"]
  n1["plain<br/>여자가 천막 말뚝을 박다가 망치를 든 채…<br/>⚑hada_met"]
  n2["again<br/>「왔어?」 하다가 손등으로 이마를 닦습니…"]
  n3["others<br/>「오빈은 저녁마다 불어. 못 불어. 근데…"]
  n4["seal<br/>하다의 목소리가 낮아집니다. 「저 언덕 …<br/>⚑hada_seal<br/>＋potion_of_healing"]
  n5(["keep<br/>하다가 병을 받아 들고 한참 봅니다. 「…"])
  class n5 fin
  n6(["thanks<br/>「직접 말해. 저기 있잖아.」 그러면서도…"])
  class n6 fin
  n7(["bye<br/>「잘 가, 열일곱 번째. 이제 이름으로 …"])
  class n7 fin
  n0 -->|"1. 오빈하고 젠트는요?"| n3
  n0 -->|"2. 그 도장, 밀 이삭 셋이요. 여기…"| n4
  n0 -->|"3. 잘 지내요, 하다."| n7
  n1 -->|"1. 오빈하고 젠트는요?"| n3
  n1 -->|"2. 밀 이삭 셋을 묶은 도장, 본 적…"| n4
  n1 -->|"3. 잘 지내요, 하다."| n7
  n2 -->|"🔒1. 밀 이삭 셋을 묶은 도장, 본 적…"| n4
  n2 -->|"2. 오빈하고 젠트는요?"| n3
  n2 -->|"3. 잘 지내요, 하다."| n7
  n3 -->|"🔒1. 밀 이삭 셋을 묶은 도장, 본 적…"| n4
  n3 -->|"2. 전해 줘요. 잘 싸웠다고."| n6
  n3 -->|"3. 잘 지내요."| n7
  n4 -->|"1. 고마워요. 이걸로 빚은 끝이에요."| n7
  n4 -->|"2. 당신이 갖고 있어요. 여기도 다치…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ledger

`data/dialogues/hada_march.json:10` · 화자 하다

> 여자가 상자 위에 장부를 펴 놓고 사람들에게 이름을 읽어 주고 있습니다. 당신을 보더니 손가락으로 읽던 줄을 짚은 채 웃습니다. 「[smile]열일곱 번째![/smile] 살아 있었네. 이거 봐. 열넷 중에 여섯은 식구가 여기 있어. [slow]어디로 끌려갔는지는 몰라도, 끌려갔다는 건 알게 됐지.[/slow]」

도착 효과: 깃발 켬: [`hada_met`](../10_World_State_and_Flags/flags_ghij.md#hada_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오빈하고 젠트는요? | — | → [others](#node-others) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 그 도장, 밀 이삭 셋이요. 여기서 봤어요? | — | → [seal](#node-seal) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 잘 지내요, 하다. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node plain

`data/dialogues/hada_march.json:11` · 화자 하다

> 여자가 천막 말뚝을 박다가 망치를 든 채 당신을 봅니다. 「[surprise]어. 열일곱 번째.[/surprise] 나 기억나? 의자 다리.」 손바닥에 앉은 딱지를 보여 줍니다. 「거기서 나와서 이틀 걸었어. 그랬더니 또 천막이네.」

도착 효과: 깃발 켬: [`hada_met`](../10_World_State_and_Flags/flags_ghij.md#hada_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오빈하고 젠트는요? | — | → [others](#node-others) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 밀 이삭 셋을 묶은 도장, 본 적 있어요? | — | → [seal](#node-seal) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 잘 지내요, 하다. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node again

`data/dialogues/hada_march.json:12` · 화자 하다

> 「왔어?」 하다가 손등으로 이마를 닦습니다. 「여긴 별일 없어. 별일 있으면 의자 다리부터 찾을 거야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밀 이삭 셋을 묶은 도장, 본 적 있어요? | 꺼짐(`hada_seal`) | → [seal](#node-seal) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 오빈하고 젠트는요? | — | → [others](#node-others) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 잘 지내요, 하다. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `12` |

### node others

`data/dialogues/hada_march.json:13` · 화자 하다

> 「오빈은 저녁마다 불어. 못 불어. [grin]근데 아무도 그만하라고 안 해.[/grin]」 하다가 천막 하나를 가리킵니다. 짐을 나르던 젊은이가 이쪽을 보고 손을 번쩍 듭니다. 「젠트는 밤에 아직 불을 못 꺼. 그래도 낮에는 남의 짐을 들어 줘. 안 무서운 척하는 건 이제 잘해.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밀 이삭 셋을 묶은 도장, 본 적 있어요? | 꺼짐(`hada_seal`) | → [seal](#node-seal) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 전해 줘요. 잘 싸웠다고. | — | → [thanks](#node-thanks) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 3 | 잘 지내요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `13` |

### node seal

`data/dialogues/hada_march.json:14` · 화자 하다

> 하다의 목소리가 낮아집니다. 「[whisper]저 언덕 위 장원. 부엌으로 들어가는 자루마다 그게 찍혀 있어.[/whisper] 그 부엌에서 나온 빵을 나도 먹었어. 배고프니까. [angry]날 자루에 넣은 놈들 빵을.[/angry]」 하다는 허리춤에서 작은 병을 꺼내 당신에게 밀어 줍니다. 「올라갈 거면 이거 가져가. 갚는다고 했잖아.」

도착 효과: 깃발 켬: [`hada_seal`](../10_World_State_and_Flags/flags_ghij.md#hada_seal) / 아이템 얻음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요. 이걸로 빚은 끝이에요. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | 당신이 갖고 있어요. 여기도 다치는 사람이 있잖아요. | — | → [keep](#node-keep)<br>아이템 잃음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1 | 구현 완료 — 엔진 실행 | `14` |

### node keep

`data/dialogues/hada_march.json:15` · 화자 하다 · **대화 끝**

> 하다가 병을 받아 들고 한참 봅니다. 「…거기서도 그러더니.」 그러고는 병을 젠트 쪽으로 던집니다. 젠트가 기적처럼 받습니다.

### node thanks

`data/dialogues/hada_march.json:16` · 화자 하다 · **대화 끝**

> 「직접 말해. 저기 있잖아.」 그러면서도 하다는 천막 쪽으로 소리칩니다. 「[shout]야! 잘 싸웠대![/shout]」 하모니카 소리가 잠깐 멎었다가, 훨씬 크게 다시 납니다.

### node bye

`data/dialogues/hada_march.json:17` · 화자 하다 · **대화 끝**

> 「[slow]잘 가, 열일곱 번째.[/slow] 이제 이름으로 부를까? 싫으면 말고.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [keep](#node-keep) | again「밀 이삭 셋을 묶은 도장, 본 적 있어요?」 → seal「당신이 갖고 있어요. 여기도 다치는 사람이 있잖…」 | 변화 없음 |
| [thanks](#node-thanks) | again「오빈하고 젠트는요?」 → others「전해 줘요. 잘 싸웠다고.」 | 변화 없음 |
| [bye](#node-bye) | again「잘 지내요, 하다.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`hada_met`](../10_World_State_and_Flags/flags_ghij.md#hada_met) | 이 대화 안에서만 쓰임 |
| [`hada_seal`](../10_World_State_and_Flags/flags_ghij.md#hada_seal) | 이 대화 안에서만 쓰임 |
