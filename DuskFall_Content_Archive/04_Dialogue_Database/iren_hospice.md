# iren_hospice — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 8(조건 1, 판정 2) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 5/8 방문 |
| 원본 | `data/dialogues/iren_hospice.json` |
| 기획 메모(원본 note_ko) | [C-이렌-2] 저녁의 집 지하 쉼터. 닳아 가는 사람들. 믿음 지키기·돌아서기·깨우기. 선 루트(iren_withdrew)에서도 NPC로 같은 대화. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 62,15) | `iren_withdrew` 그리고 꺼짐(`iren_recruited`) | `data/maps/house_of_evening.json:581` |
| 구역 진입: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 구역 「shelter_old」(`shelter_old`) · 필요한 인물 `iren` | (`iren_recruited` 또는 `iren_withdrew`) | `data/dialogues/iren_hospice.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`iren_turned` 또는 `iren_freed_kept`) | [after_turned](#node-after_turned) | `data/dialogues/iren_hospice.json:20` |
| 2 | `iren_faith_kept` | [after_faith](#node-after_faith) | `data/dialogues/iren_hospice.json:26` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/iren_hospice.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( iren_turned  또는  iren_freed_kept )"| n6
  S -->|" iren_faith_kept "| n7
  n0["greet<br/>이렌이 반쯤 비쳐 보이는 첫 줄 앞에 서…"]
  n1["fading<br/>이렌이 자기 손을 들어 봅니다. 손끝이 …"]
  n2["truth<br/>등 뒤에서 원장의 상냥한 목소리가 들려옵…"]
  n3(["faith<br/>이렌은 첫 줄 할머니의 소매를 가만히 여…<br/>⚑iren_faith_kept"])
  class n3 fin
  n4(["turned<br/>이렌이 두르고 있던 흰 천을 벗어 첫 줄…<br/>⚑iren_turned"])
  class n4 fin
  n5(["freed<br/>이렌이 첫 줄 할머니의 손을 두 손으로 …<br/>⚑iren_freed_kept"])
  class n5 fin
  n6(["after_turned<br/>이렌이 첫 줄에 앉아 한 사람씩 이름을 …"])
  class n6 fin
  n7(["after_faith<br/>이렌이 눈을 감고 기도하고 있습니다. 모…"])
  class n7 fin
  n0 -->|"1. 저녁의 집은 아이를 받지 않았어요…"| n1
  n0 -->|"2. 이분들은 닳고 있어요. 당신이 데…"| n2
  n0 -->|"3. (곁에서 그 얼굴을 같이 본다)"| n2
  n1 -->|"1. 숨 쉬어요."| n2
  n2 -->|"1. 믿음을 지켜요, 이렌."| n3
  n2 -->|"2. 성공: 이건 자비가 아니라 저장고예요.  설득 매력 DC 16 "| n4
  n2 -.->|"2. 실패: 이건 자비가 아니라 저장고예요."| n3
  n2 -->|"🔒3. 성공: 하스킨 씨 손은 놓았잖아요. 놓아…  설득 매력 DC 13 "| n4
  n2 -.->|"🔒3. 실패: 하스킨 씨 손은 놓았잖아요. 놓아…"| n3
  n2 -->|"4. 깨워요. 당신이 앞장서요."| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/iren_hospice.json:35` · 화자 이렌 콜

> 이렌이 반쯤 비쳐 보이는 첫 줄 앞에 서서 한 사람의 얼굴을 들여다봅니다. 「[surprise]…이분. 제가 처음 모셔 온 분이에요. 열 살쯤 된 여자아이— 아니, 아니에요. 할머니였어요. 제가 손을 잡았어요. 이렇게 흐렸나요? [tremble]이렇게… 비쳐 보였나요?[/tremble][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 저녁의 집은 아이를 받지 않았어요. 당신 기억이 흐려지는 거예요. | — | → [fading](#node-fading) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `42` |
| 2 | 이분들은 닳고 있어요. 당신이 데려온 분들이요. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `51` |
| 3 | (곁에서 그 얼굴을 같이 본다) | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `60` |

### node fading

`data/dialogues/iren_hospice.json:71` · 화자 이렌 콜

> 이렌이 자기 손을 들어 봅니다. 손끝이 아주 조금 비쳐 보입니다. 「…저도요? [tremble]저도 이렇게 되고 있어요?[/tremble]」 그 말을 끝으로 이렌의 숨이 멎습니다. 그렇게 서 있으니 첫 줄 사람들과 구별이 되지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숨 쉬어요. | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `78` |

### node truth

`data/dialogues/iren_hospice.json:89` · 화자 이렌 콜

> 등 뒤에서 원장의 상냥한 목소리가 들려옵니다. 원장 세레이 담: 「[smile]멈춘 게 아니란다, 이렌. 기다리는 거야. 왕께서 해를 잡으시는 날, 이분들 남은 시간이 그 손이 되고, 왕께서 모두 돌려주실 거야. [slow]너도.[/slow][/smile]」 그 말에 이렌이 숨을 들이쉽니다. 「[surprise]…저도요? 제 시간도요?[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 믿음을 지켜요, 이렌. | — | → [faith](#node-faith) | 구현 완료 — 엔진 실행 | `96` |
| 2 | 이건 자비가 아니라 저장고예요. | 🎲 설득(매력) DC 16 | 성공 → [turned](#node-turned)<br>실패 → [faith](#node-faith)<br>실패 대답: 이렌은 당신의 말을 듣고 원장을 돌아봅니다. 원장은 그저 고개를 끄덕여 줍니다. 「[fear]저장고라면… 저는 창고지기예요? 아니에요. 왕께서 돌려주실 거예요. 그렇게 말씀하셨어요.[/fear]」 이렌은 첫 줄 할머니의 소매를 여며 줍니다. 「[sad]저는… 믿어야 해요. 안 믿으면, [tremble]제가 이분들한테 한 게 뭐가 돼요?[/tremble][/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, king, leave, seat, solo, talk, x_rite, x_walk)* · 엔진 실행 | `105` |
| 3 | 하스킨 씨 손은 놓았잖아요. 놓아도 된다는 걸 당신은 알아요. | `iren_let_one_go`<br>🎲 설득(매력) DC 13 | 성공 → [turned](#node-turned)<br>실패 → [faith](#node-faith)<br>실패 대답: 이렌은 하스킨의 손을 놓았던 제 손을 내려다봅니다. 「[sad]그분은 돌아갈 데가 있었어요. 손녀가 있었고요. 이분들은… 놓아 드리면 어디로 가세요? 왕께서 돌려주실 거예요.[/sad]」 이렌은 그 손으로 첫 줄 할머니의 소매를 여며 줍니다. 「[sad]저는… 믿어야 해요. 안 믿으면, [tremble]제가 이분들한테 한 게 뭐가 돼요?[/tremble][/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, king, leave, seat, solo, talk, x_rite, x_walk)* · 엔진 실행 | `120` |
| 4 | 깨워요. 당신이 앞장서요. | — | → [freed](#node-freed) | 구현 완료 — 엔진 실행 | `138` |

### node faith

`data/dialogues/iren_hospice.json:149` · 화자 이렌 콜 · **대화 끝**

> 이렌은 첫 줄 할머니의 소매를 가만히 여며 줍니다. 「[sad]왕께서 돌려주실 거예요. 그렇게 말씀하셨어요. 저는… 믿어야 해요. 안 믿으면, [tremble]제가 이분들한테 한 게 뭐가 돼요?[/tremble][/sad]」

도착 효과: 깃발 켬: [`iren_faith_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_faith_kept)

### node turned

`data/dialogues/iren_hospice.json:163` · 화자 이렌 콜 · **대화 끝**

> 이렌이 두르고 있던 흰 천을 벗어 첫 줄 할머니의 발치에 놓습니다. 반듯하게 접으려는데 모서리가 자꾸 어긋납니다. 「[sad]원장님. 저는 이제 이분들 손을 못 잡겠어요. 잡으면, 무게가 느껴져요. [slow]15년 치가요.[/slow] …죄송해요.[/sad]」

도착 효과: 깃발 켬: [`iren_turned`](../10_World_State_and_Flags/flags_ghij.md#iren_turned) / 경험치 +200(맵별 배율 적용)

### node freed

`data/dialogues/iren_hospice.json:181` · 화자 이렌 콜 · **대화 끝**

> 이렌이 첫 줄 할머니의 손을 두 손으로 감쌉니다. 「[stern]아프시겠죠. 남은 시간만큼. …그래도 그 시간은 이분들 거예요. 제가 모셔 왔으니까, [drop]제가 깨울게요.[/drop] 말리지 말아 주세요, 원장님.[/stern]」

도착 효과: 깃발 켬: [`iren_freed_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_freed_kept)

### node after_turned

`data/dialogues/iren_hospice.json:195` · 화자 이렌 콜 · **대화 끝**

> 이렌이 첫 줄에 앉아 한 사람씩 이름을 묻고 있습니다. 대답이 없으면 조금 더 기다렸다가, 옆 사람에게 다시 묻습니다.

### node after_faith

`data/dialogues/iren_hospice.json:203` · 화자 이렌 콜 · **대화 끝**

> 이렌이 눈을 감고 기도하고 있습니다. 모은 손끝으로 빛이 비쳐 나옵니다. 「[sad]…믿어야 해요.[/sad]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [faith](#node-faith) | greet「이분들은 닳고 있어요. 당신이 데려온 분들이요.」 → truth「믿음을 지켜요, 이렌.」 | 깃발 켬: [`iren_faith_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_faith_kept) |
| [turned](#node-turned) | greet「이분들은 닳고 있어요. 당신이 데려온 분들이요.」 → truth「이건 자비가 아니라 저장고예요.」(성공) | 깃발 켬: [`iren_turned`](../10_World_State_and_Flags/flags_ghij.md#iren_turned)<br>경험치 +200(맵별 배율 적용) |
| [freed](#node-freed) | greet「이분들은 닳고 있어요. 당신이 데려온 분들이요.」 → truth「깨워요. 당신이 앞장서요.」 | 깃발 켬: [`iren_freed_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_freed_kept) |
| [after_turned](#node-after_turned) | 바로 | 변화 없음 |
| [after_faith](#node-after_faith) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_faith_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_faith_kept) | 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건<br>대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건<br>대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 4 — 선택지 조건<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 faith |
| [`iren_turned`](../10_World_State_and_Flags/flags_ghij.md#iren_turned) | 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건<br>대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건<br>대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 2 — 선택지 조건<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 turned<br>에필로그 `iren` — 에필로그 묶음 iren<br>에필로그 `iren/iren_9` — 에필로그 장면 |
| [`iren_freed_kept`](../10_World_State_and_Flags/flags_ghij.md#iren_freed_kept) | 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건<br>대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건<br>대화 [camp_iren_act2/greet](../04_Dialogue_Database/camp_iren_act2.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 freed<br>에필로그 `iren` — 에필로그 묶음 iren<br>에필로그 `iren/iren_10` — 에필로그 장면 |
