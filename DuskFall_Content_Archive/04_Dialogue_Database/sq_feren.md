# sq_feren — 페렌

| 항목 | 내용 |
|---|---|
| 화자 | 페렌 / Feren |
| 인물 | [페렌](../03_NPC_Database/calledan__lc_feren.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 15 · 선택지 16(조건 7, 판정 2) · 끝 10 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 6/15 방문 |
| 원본 | `data/dialogues/sq_feren.json` |
| 기획 메모(원본 note_ko) | 마지막 손님 ② 새신랑 — 오데트를 기다린다. 봉한 상자·반지·들은 이야기. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [페렌](../03_NPC_Database/calledan__lc_feren.md)에게 말 걸기(칸 44,107) | 조건 없음(항상) | `data/maps/calledan.json:639` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lc_b` | [done](#node-done) | `data/dialogues/sq_feren.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sq_feren.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lc_b "| n13
  n0["greet<br/>젊은 남자가 문을 보고 앉아 있습니다. …"]
  n1["who<br/>「오데트요. 내일 결혼해요. 반지를 찾아…"]
  n2["say<br/>「'늦었네.'」 그가 웃습니다. 「그 사…"]
  n3(["same<br/>페렌이 웃음을 터뜨렸다가, 그대로 울기 …<br/>⚑lc_b"])
  class n3 fin
  n4["years<br/>「…알아요.」 그가 문에서 눈을 떼지 않…"]
  n5(["cost<br/>「…뭘 팔았다고요?」 당신이 이야기를 하…<br/>⚑lc_b"])
  class n5 fin
  n6(["watch<br/>그가 당신을 보고, 문을 보고, 다시 당…<br/>⚑lc_b"])
  class n6 fin
  n7(["practice<br/>「지금요?」 그가 목을 가다듬고, 빈 의…<br/>⚑lc_b"])
  class n7 fin
  n8(["box<br/>페렌이 봉인을 뜯자 술집 안에 아침이 듭…<br/>⚑lc_b<br/>⚑lc_b_morning"])
  class n8 fin
  n9["ring<br/>페렌이 자기 주머니에서 반지를 꺼내 나란…"]
  n10(["story<br/>당신은 그 아침을 처음부터 끝까지 이야기…<br/>⚑lc_b"])
  class n10 fin
  n11(["dont<br/>「기다리지 말라고.」 그가 두 반지를 겹…<br/>⚑lc_b"])
  class n11 fin
  n12(["leave2<br/>「…다음에요.」 그의 눈은 다시 문으로 …"])
  class n12 fin
  n13(["done<br/>페렌은 이제 문을 등지고 앉아 있습니다.…"])
  class n13 fin
  n14(["leave<br/>문 쪽에서 바람 소리가 나자 그가 고개를…"])
  class n14 fin
  n0 -->|"🔒1. (봉한 상자를 건넨다) 오데트가 …"| n8
  n0 -->|"🔒2. (반지를 건넨다) 오데트가 보냈어…"| n9
  n0 -->|"3. 누구를 기다려요?"| n1
  n0 -->|"4. (자리를 뜬다)"| n14
  n1 -->|"1. 뭐라고 할 건데요?"| n2
  n1 -->|"2. 해가 멈춘 지 열다섯 해예요."| n4
  n1 -->|"3. (자리를 뜬다)"| n14
  n2 -->|"🔒1. 오데트도 그랬어요. '늦은 건 너…"| n3
  n2 -->|"2. 해가 멈춘 지 열다섯 해예요."| n4
  n2 -->|"3. 성공: 그 말, 지금 해 봐요. 연습 삼…  설득 매력 DC 15 "| n7
  n2 -.->|"3. 실패: 그 말, 지금 해 봐요. 연습 삼…"| n12
  n4 -->|"🔒1. 오데트는 당신을 기다리면서 자기 …"| n5
  n4 -->|"2. 성공: (문 쪽 의자에 앉는다) 내가 대…  통찰 지혜 DC 14 "| n6
  n4 -.->|"2. 실패: (문 쪽 의자에 앉는다) 내가 대…"| n12
  n4 -->|"3. (자리를 뜬다)"| n14
  n9 -->|"🔒1. 흰 아침이었대요. 새가 스무 마리…"| n10
  n9 -->|"🔒2. 기다리지 말래요."| n11
  n9 -->|"🔒3. 늦은 건 너래요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sq_feren.json:10` · 화자 페렌

> 젊은 남자가 문을 보고 앉아 있습니다. 머리에는 기름을 발랐고, 주머니 위에 손을 얹고 있군요. 「늦네요. 원래 [b]늦는 사람이 아닌데.[/b] 내가 늘 늦었지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (봉한 상자를 건넨다) 오데트가 보냈어요. | [소지품: sealed_box] | → [box](#node-box)<br>아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1 | 구현 완료 — 엔진 실행 | `10` |
| 2 | (반지를 건넨다) 오데트가 보냈어요. | [소지품: odette_ring] | → [ring](#node-ring)<br>아이템 잃음: [오데트의 가느다란 반지](../07_Item_and_Equipment_Database/item_misc.md#odette_ring) ×1 | 구현 완료 — 엔진 실행 | `10` |
| 3 | 누구를 기다려요? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node who

`data/dialogues/sq_feren.json:11` · 화자 페렌

> 「오데트요. 내일 결혼해요. 반지를 찾아서 여기서 만나기로 했어요.」 그가 주머니에서 반지를 꺼내 보입니다. 촛불에 비춰 보고 다시 넣습니다. 「[slow]오면 무슨 말부터 할지 다 정해 놨어요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭐라고 할 건데요? | — | → [say](#node-say) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 2 | 해가 멈춘 지 열다섯 해예요. | — | → [years](#node-years) | 구현 완료 — 엔진 실행 | `11` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `11` |

### node say

`data/dialogues/sq_feren.json:12` · 화자 페렌

> 「'늦었네.'」 그가 웃습니다. 「그 사람이 맨날 나한테 하던 말이에요. 한 번은 [grin]내가 해 보고 싶어서.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오데트도 그랬어요. '늦은 건 너야'라고 전하래요. | `rw_sent` 그리고 꺼짐(`rw_own`) | → [same](#node-same) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 해가 멈춘 지 열다섯 해예요. | — | → [years](#node-years) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |
| 3 | 그 말, 지금 해 봐요. 연습 삼아. | 🎲 설득(매력) DC 15 | 성공 → [practice](#node-practice)<br>실패 → [leave2](#node-leave2) | 구현 완료 — 엔진 실행 | `12` |

### node same

`data/dialogues/sq_feren.json:13` · 화자 페렌 · **대화 끝**

> 페렌이 웃음을 터뜨렸다가, 그대로 울기 시작합니다. 「[sad]그 말은 내가 하려고 했는데.[/sad] …아직 화를 낸다는 거죠. 그럼 아직 [b]나를[/b] 기억한다는 거고.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 경험치 +60(맵별 배율 적용)

### node years

`data/dialogues/sq_feren.json:14` · 화자 페렌

> 「[slow]…알아요.[/slow]」 그가 문에서 눈을 떼지 않고 말합니다. 「초가 안 줄잖아요. 바보가 아니면 알죠. 그래도 문을 안 보고 있으면, 그 사람이 올 때 [b]내가 딴 데를 보고 있던 게[/b] 되니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오데트는 당신을 기다리면서 자기 하루를 다 팔았어요. | `rw_met` | → [cost](#node-cost) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (문 쪽 의자에 앉는다) 내가 대신 볼게요. 좀 쉬어요. | 🎲 통찰(지혜) DC 14 | 성공 → [watch](#node-watch)<br>실패 → [leave2](#node-leave2) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 3 | (자리를 뜬다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |

### node cost

`data/dialogues/sq_feren.json:15` · 화자 페렌 · **대화 끝**

> 「[tremble]…뭘 팔았다고요?[/tremble]」 당신이 이야기를 하는 동안 그는 한 번도 말을 끊지 않습니다. 다 듣고 나서 기름 바른 머리를 두 손으로 헝클어 버립니다. 「그럼 나는 [slow]늦은 게 아니라 비싼 거네.[/slow] 가면 평생 갚아야겠다.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 경험치 +60(맵별 배율 적용)

### node watch

`data/dialogues/sq_feren.json:16` · 화자 페렌 · **대화 끝**

> 그가 당신을 보고, 문을 보고, 다시 당신을 봅니다. 그러고는 열다섯 해 만에 등받이에 기댑니다. 눈을 감자마자 잠이 듭니다. 잔에 [gold]호박빛 술[/gold]이 차오릅니다. 당신은 약속대로 문을 지켜봅니다. 문은 열리지 않지만, 그가 깰 때까지 당신이 보고 있었습니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 경험치 +60(맵별 배율 적용)

### node practice

`data/dialogues/sq_feren.json:17` · 화자 페렌 · **대화 끝**

> 「지금요?」 그가 목을 가다듬고, 빈 의자를 보고 앉습니다. 「[slow]…늦었네.[/slow]」 말하고 나서 스스로 놀란 얼굴이 됩니다. 「[b]보고 싶었어.[/b] 이게 먼저였네. 순서를 잘못 정했어요.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 경험치 +60(맵별 배율 적용)

### node box

`data/dialogues/sq_feren.json:18` · 화자 페렌 · **대화 끝**

> 페렌이 봉인을 뜯자 술집 안에 [gold]아침[/gold]이 듭니다. 덧문은 닫혀 있는데 식탁마다 흰 빛이 놓이고, 새 한 마리가 셀마의 어깨에 앉습니다. 셀마가 닦던 잔을 떨어뜨립니다. 셀마: 「[surprise]…보여.[/surprise] 빛이, 밝은 게 보여요.」 페렌은 쪽지를 읽고 또 읽습니다. 「못 산 아침 가운데 하나. [slow]그럼 나머지도 있다는 거죠.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 깃발 켬: [`lc_b_morning`](../10_World_State_and_Flags/flags_klmn.md#lc_b_morning) / 경험치 +150(맵별 배율 적용)

### node ring

`data/dialogues/sq_feren.json:19` · 화자 페렌

> 페렌이 자기 주머니에서 반지를 꺼내 나란히 놓습니다. 하나는 새것이고, 하나는 닳아서 가늘어졌습니다. 「…열다섯 해를 끼고 있었구나.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 흰 아침이었대요. 새가 스무 마리쯤, 빵 냄새가 나는. | (`rw_told` 또는 `bx_opened`) | → [story](#node-story) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 기다리지 말래요. | `rw_own` | → [dont](#node-dont) | 구현 완료 — 엔진 실행 | `19` |
| 3 | 늦은 건 너래요. | 꺼짐(`rw_own`) | → [same](#node-same) | 구현 완료 — 엔진 실행 | `19` |

### node story

`data/dialogues/sq_feren.json:20` · 화자 페렌 · **대화 끝**

> 당신은 그 아침을 처음부터 끝까지 이야기합니다. 이슬과 빵 냄새와 새 스무 마리까지. 페렌은 눈을 감고 듣습니다. 어느새 다른 손님들도 듣고 있군요. 「[slow]고마워요. 나도 거기 있었던 것 같아요.[/slow]」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 경험치 +100(맵별 배율 적용)

### node dont

`data/dialogues/sq_feren.json:21` · 화자 페렌 · **대화 끝**

> 「[slow]기다리지 말라고.[/slow]」 그가 두 반지를 겹쳐 봅니다. 가는 것이 새것 안에 쏙 들어갑니다. 「그럼 안 기다릴게요. [b]내가 갈게요.[/b] 원래 늦은 쪽이 뛰어가는 거니까.」 잔에 [gold]호박빛 술[/gold]이 차오릅니다.

도착 효과: 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) / 경험치 +100(맵별 배율 적용)

### node leave2

`data/dialogues/sq_feren.json:22` · 화자 페렌 · **대화 끝**

> 「…다음에요.」 그의 눈은 다시 문으로 돌아가 있습니다.

### node done

`data/dialogues/sq_feren.json:23` · 화자 페렌 · **대화 끝**

> 페렌은 이제 문을 등지고 앉아 있습니다. 머리는 엉망입니다. 「[smile]해 지면 제일 먼저 뛰어나갈 거예요.[/smile]」

### node leave

`data/dialogues/sq_feren.json:24` · 화자 페렌 · **대화 끝**

> 문 쪽에서 바람 소리가 나자 그가 고개를 듭니다. 바람이었습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [same](#node-same) | greet「(반지를 건넨다) 오데트가 보냈어요.」 → ring「늦은 건 너래요.」 | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>경험치 +60(맵별 배율 적용) |
| [cost](#node-cost) | greet「누구를 기다려요?」 → who「해가 멈춘 지 열다섯 해예요.」 → years「오데트는 당신을 기다리면서 자기 하루를 다 팔았…」 | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>경험치 +60(맵별 배율 적용) |
| [watch](#node-watch) | greet「누구를 기다려요?」 → who「해가 멈춘 지 열다섯 해예요.」 → years「(문 쪽 의자에 앉는다) 내가 대신 볼게요. 좀…」(성공) | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>경험치 +60(맵별 배율 적용) |
| [practice](#node-practice) | greet「누구를 기다려요?」 → who「뭐라고 할 건데요?」 → say「그 말, 지금 해 봐요. 연습 삼아.」(성공) | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>경험치 +60(맵별 배율 적용) |
| [box](#node-box) | greet「(봉한 상자를 건넨다) 오데트가 보냈어요.」 | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>깃발 켬: [`lc_b_morning`](../10_World_State_and_Flags/flags_klmn.md#lc_b_morning)<br>경험치 +150(맵별 배율 적용) |
| [story](#node-story) | greet「(반지를 건넨다) 오데트가 보냈어요.」 → ring「흰 아침이었대요. 새가 스무 마리쯤, 빵 냄새가…」 | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>경험치 +100(맵별 배율 적용) |
| [dont](#node-dont) | greet「(반지를 건넨다) 오데트가 보냈어요.」 → ring「기다리지 말래요.」 | 깃발 켬: [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b)<br>경험치 +100(맵별 배율 적용) |
| [leave2](#node-leave2) | greet「누구를 기다려요?」 → who「뭐라고 할 건데요?」 → say「그 말, 지금 해 봐요. 연습 삼아.」(실패) | 변화 없음 |
| [done](#node-done) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「(자리를 뜬다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lc_b`](../10_World_State_and_Flags/flags_klmn.md#lc_b) | 대화 [sq_selma](../04_Dialogue_Database/sq_selma.md) — 시작 노드 갈림(last)<br>퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 done (완료)<br>퀘스트 [마지막 손님](../05_Quest_Database/sq_last_cup.md) — 퀘스트 단계 b |
| [`lc_b_morning`](../10_World_State_and_Flags/flags_klmn.md#lc_b_morning) | ⚠ 쓰는 곳 없음 |
