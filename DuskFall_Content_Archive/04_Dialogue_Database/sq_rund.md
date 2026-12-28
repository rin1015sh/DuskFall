# sq_rund — 룬드

| 항목 | 내용 |
|---|---|
| 화자 | 룬드 / Rund |
| 인물 | [다친 전령](../03_NPC_Database/ember_road__rund.md) |
| 상태 | **구현 완료** |
| 맵 | [언덕길](../02_World_and_Maps/ember_road.md) |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 22(조건 1, 판정 2) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 22/22 실행, 줄거리 시뮬레이션이 노드 4/12 방문 |
| 원본 | `data/dialogues/sq_rund.json` |
| 기획 메모(원본 note_ko) | 작은 퀘스트 '열어 보지 마시오' 1단 — 다리가 부러진 전령. 봉한 상자(sealed_box)를 하루장터의 오데트에게. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [언덕길](../02_World_and_Maps/ember_road.md)의 [다친 전령](../03_NPC_Database/ember_road__rund.md)에게 말 걸기(칸 18,68) | 조건 없음(항상) | `data/maps/ember_road.json:554` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bx_taken` | [after](#node-after) | `data/dialogues/sq_rund.json:5` |
| 2 | `bx_met` | [again](#node-again) | `data/dialogues/sq_rund.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [ask](#node-ask) | `data/dialogues/sq_rund.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bx_taken "| n11
  S -->|" bx_met "| n1
  n0["ask<br/>사당 옆에 젊은 전령이 다리를 뻗고 앉아…<br/>⚑bx_met"]
  n1["again<br/>전령이 상자를 끌어안고 졸다가 눈을 뜹니…"]
  n2["what<br/>「몰라요. 전령은 안 물어봐요.」 뚜껑에…"]
  n3["hear<br/>안에서 나는 것은 똑딱거리는 소리가 아닙…<br/>⚑bx_heard"]
  n4["nohear<br/>무언가 사각거리는 소리가 나는 것도 같고…"]
  n5["leg<br/>당신이 숨을 셋 셀 때까지 참으라고 하고…<br/>⚑bx_healed"]
  n6["leg_no<br/>당신이 손을 대자 전령의 얼굴이 하얘집니…"]
  n7["potion<br/>전령이 물약을 단숨에 비웁니다. 정강이가…<br/>⚑bx_healed"]
  n8["fee<br/>전령이 주머니를 뒤집어 보입니다. 동전 …"]
  n9(["take<br/>전령이 상자를 두 손으로 건넵니다. 「똑…<br/>＋sealed_box<br/>⚑bx_taken"])
  class n9 fin
  n10(["no<br/>「네… 다들 바쁘죠. 해도 안 지는데.」…"])
  class n10 fin
  n11(["after<br/>전령이 부목을 댄 다리를 두드려 보입니다…"])
  class n11 fin
  n0 -->|"1. 안에 뭐가 들었어요?"| n2
  n0 -->|"2. 성공: (부러진 다리를 맞춘다)  의학 지혜 DC 12 "| n5
  n0 -.->|"2. 실패: (부러진 다리를 맞춘다)"| n6
  n0 -->|"🔒3. (치유 물약을 건넨다)"| n7
  n0 -->|"4. 맡을게요."| n9
  n0 -->|"5. 심부름값은 내가 받아야겠는데요."| n8
  n0 -->|"6. 다른 사람한테 부탁해요."| n10
  n1 -->|"1. 상자, 내가 맡을게요."| n9
  n1 -->|"2. 안에 뭐가 들었어요?"| n2
  n1 -->|"3. 몸조리 잘해요."| n10
  n2 -->|"1. 성공: (상자를 들고 귀를 대 본다)  비전학 지능 DC 13 "| n3
  n2 -.->|"1. 실패: (상자를 들고 귀를 대 본다)"| n4
  n2 -->|"2. 맡을게요."| n9
  n2 -->|"3. 다른 사람한테 부탁해요."| n10
  n3 -->|"1. 맡을게요."| n9
  n3 -->|"2. 다른 사람한테 부탁해요."| n10
  n4 -->|"1. 맡을게요."| n9
  n4 -->|"2. 다른 사람한테 부탁해요."| n10
  n5 -->|"1. 상자는 내가 맡을게요. 쉬어요."| n9
  n6 -->|"1. 상자는 내가 맡을게요."| n9
  n6 -->|"2. 몸조리 잘해요."| n10
  n7 -->|"1. 상자는 내가 맡을게요. 쉬어요."| n9
  n8 -->|"1. (여섯 닢을 받는다) 단추는 됐어…"| n9
  n8 -->|"2. 됐어요. 그냥 맡을게요."| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node ask

`data/dialogues/sq_rund.json:10` · 화자 룬드

> 사당 옆에 젊은 전령이 다리를 뻗고 앉아 있습니다. 한쪽 정강이가 있어서는 안 될 자리에서 꺾여 있군요. 무릎 위에는 봉한 상자 하나가 놓여 있습니다. 「[tired]하루장터 가는 길이면… 이것 좀. [b]오데트[/b]라는 분한테요. 값은 다 받았어요.[/tired]」

도착 효과: 깃발 켬: [`bx_met`](../10_World_State_and_Flags/flags_abc.md#bx_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안에 뭐가 들었어요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (부러진 다리를 맞춘다) | 🎲 의학(지혜) DC 12 | 성공 → [leg](#node-leg)<br>실패 → [leg_no](#node-leg_no) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (치유 물약을 건넨다) | [소지품: potion_of_healing] | → [potion](#node-potion)<br>아이템 잃음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×1 | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 심부름값은 내가 받아야겠는데요. | — | → [fee](#node-fee) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 다른 사람한테 부탁해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `10` |

### node again

`data/dialogues/sq_rund.json:11` · 화자 룬드

> 전령이 상자를 끌어안고 졸다가 눈을 뜹니다. 「[tired]아… 다시 오셨네요.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상자, 내가 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 안에 뭐가 들었어요? | — | → [what](#node-what) | 구현 완료 — 엔진 실행 | `11` |
| 3 | 몸조리 잘해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `11` |

### node what

`data/dialogues/sq_rund.json:12` · 화자 룬드

> 「몰라요. 전령은 안 물어봐요.」 뚜껑에는 큼직하게 '[b]열어 보지 마시오[/b]'라고 적혀 있습니다. 「[whisper]근데 밤에 귀를 대 보면요. 소리가 나요.[/whisper] 동료 녀석이 그랬어요. 열어 보자고. 그 녀석은 재망토한테 걸렸고, 저는 뛰다가 이 꼴이고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (상자를 들고 귀를 대 본다) | 🎲 비전학(지능) DC 13 | 성공 → [hear](#node-hear)<br>실패 → [nohear](#node-nohear) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 다른 사람한테 부탁해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `12` |

### node hear

`data/dialogues/sq_rund.json:13` · 화자 룬드

> 안에서 나는 것은 똑딱거리는 소리가 아닙니다. 새소리입니다. 아침에만 우는 새들이 스무 마리쯤, 아주 멀리서 웁니다. 이 상자에는 누군가의 [b]아침[/b]이 들어 있습니다.

도착 효과: 깃발 켬: [`bx_heard`](../10_World_State_and_Flags/flags_abc.md#bx_heard)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 다른 사람한테 부탁해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node nohear

`data/dialogues/sq_rund.json:14` · 화자 룬드

> 무언가 사각거리는 소리가 나는 것도 같고, 당신의 귀에서 피가 도는 소리 같기도 합니다. 상자는 크기에 비해 이상할 만큼 가볍습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 다른 사람한테 부탁해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `14` |

### node leg

`data/dialogues/sq_rund.json:15` · 화자 룬드

> 당신이 숨을 셋 셀 때까지 참으라고 하고는 [b]둘[/b]에 당깁니다. 뚝 소리가 나고, 전령이 욕을 하다가, 웃기 시작합니다. 「[grin]셋이라면서요![/grin] 아, 발가락이 움직여요. 이거 보세요.」

도착 효과: 깃발 켬: [`bx_healed`](../10_World_State_and_Flags/flags_abc.md#bx_healed) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상자는 내가 맡을게요. 쉬어요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `15` |

### node leg_no

`data/dialogues/sq_rund.json:16` · 화자 룬드

> 당신이 손을 대자 전령의 얼굴이 하얘집니다. 「[tremble]그, 그만. 그냥 둘래요. 숯쟁이 아저씨가 부목을 만들어 준댔어요.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상자는 내가 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 몸조리 잘해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `16` |

### node potion

`data/dialogues/sq_rund.json:17` · 화자 룬드

> 전령이 물약을 단숨에 비웁니다. 정강이가 제자리를 찾아 가는 소리가 듣기 좋지는 않군요. 「[surprise]이거 비싼 거잖아요![/surprise] 저 한 달 벌이인데.」

도착 효과: 깃발 켬: [`bx_healed`](../10_World_State_and_Flags/flags_abc.md#bx_healed) / 경험치 +40(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 상자는 내가 맡을게요. 쉬어요. | — | → [take](#node-take) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node fee

`data/dialogues/sq_rund.json:18` · 화자 룬드

> 전령이 주머니를 뒤집어 보입니다. 동전 여섯 닢과 단추 하나가 나옵니다. 「이게 다예요. 단추는… 그것도 드릴까요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (여섯 닢을 받는다) 단추는 됐어요. | — | → [take](#node-take)<br>금화 +6 | 구현 완료 — 엔진 실행 | `18` |
| 2 | 됐어요. 그냥 맡을게요. | — | → [take](#node-take) | 구현 완료 — 엔진 실행 | `18` |

### node take

`data/dialogues/sq_rund.json:19` · 화자 룬드 · **대화 끝**

> 전령이 상자를 두 손으로 건넵니다. 「[b]똑바로 들고 가세요.[/b] 그리고 정말로, 열지 마시고요. 저도 궁금해 죽겠어요. 나중에 알게 되면… 아니다, 안 들을래요.」

도착 효과: 아이템 얻음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1 / 깃발 켬: [`bx_taken`](../10_World_State_and_Flags/flags_abc.md#bx_taken)

### node no

`data/dialogues/sq_rund.json:20` · 화자 룬드 · **대화 끝**

> 「[tired]네… 다들 바쁘죠. 해도 안 지는데.[/tired]」 전령은 상자의 먼지를 소매로 닦습니다.

### node after

`data/dialogues/sq_rund.json:21` · 화자 룬드 · **대화 끝**

> 전령이 부목을 댄 다리를 두드려 보입니다. 「오데트 씨가 좋아하던가요? 아, 안 들을래요. [grin]아니, 들을래요.[/grin] 아니에요.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [take](#node-take) | again「상자, 내가 맡을게요.」 | 아이템 얻음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1<br>깃발 켬: [`bx_taken`](../10_World_State_and_Flags/flags_abc.md#bx_taken) |
| [no](#node-no) | again「몸조리 잘해요.」 | 변화 없음 |
| [after](#node-after) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bx_met`](../10_World_State_and_Flags/flags_abc.md#bx_met) | 퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 시작<br>퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 ask |
| [`bx_heard`](../10_World_State_and_Flags/flags_abc.md#bx_heard) | 대화 [sq_odette/sealed](../04_Dialogue_Database/sq_odette.md#node-sealed) 선택지 1 — 선택지 조건 |
| [`bx_healed`](../10_World_State_and_Flags/flags_abc.md#bx_healed) | ⚠ 쓰는 곳 없음 |
| [`bx_taken`](../10_World_State_and_Flags/flags_abc.md#bx_taken) | 퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 taken |
