# gs_vesna — 베스나

| 항목 | 내용 |
|---|---|
| 화자 | 베스나 / Vesna |
| 인물 | [베스나](../03_NPC_Database/gs_vesna.md) |
| 상태 | **구현 완료** |
| 맵 | [거인의 돌계단](../02_World_and_Maps/giant_stair.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 21(조건 6, 판정 1) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 8/17 방문 |
| 원본 | `data/dialogues/gs_vesna.json` |
| 기획 메모(원본 note_ko) | 거인의 돌계단 — 꼭대기에 숨어 단을 밀어 떨어뜨리는 폭풍 거인. 보룬의 손이 탈까 봐서다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md)의 [베스나](../03_NPC_Database/gs_vesna.md)에게 말 걸기(칸 31,12) | 꺼짐(`dead_gs_vesna`) | `data/maps/giant_stair.json:73` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `dead_gs_borun` | [dead](#node-dead) | `data/dialogues/gs_vesna.json:5` |
| 2 | `gs_met` | [top](#node-top) | `data/dialogues/gs_vesna.json:5` |
| 3 | `gs_vesna_yes` | [wait](#node-wait) | `data/dialogues/gs_vesna.json:5` |
| 4 | `gs_vesna_met` | [again](#node-again) | `data/dialogues/gs_vesna.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/gs_vesna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" dead_gs_borun "| n12
  S -->|" gs_met "| n13
  S -->|" gs_vesna_yes "| n8
  S -->|" gs_vesna_met "| n9
  n0["greet<br/>거인이 단 끝에 엎드려 아래를 내려다보고…<br/>⚑gs_vesna_met"]
  n1["look<br/>한참 아래에서 거인 하나가 돌을 쓰다듬고…"]
  n2["push<br/>「맨 위 세 단만. 매일.」 베스나가 손…"]
  n3["down<br/>「내려가면 저 사람은 그만둘 거야. 나 …"]
  n4["foryou<br/>베스나의 머리카락이 천천히 떠오릅니다. …"]
  n5["knows<br/>「안다고?」 발밑에서 천둥이 한 번 굴러…"]
  n6(["notyet<br/>「그래. 양쪽 끝. 딱 좋은 거리야.」 …"])
  class n6 fin
  n7(["yes<br/>「…하루만.」 거인이 뒤로 물러나 앉아 …<br/>⚑gs_vesna_yes"])
  class n7 fin
  n8(["wait<br/>베스나가 똑바로 앉아 있습니다. 다리를 …"])
  class n8 fin
  n9["again<br/>「엎드려. 보인다.」"]
  n10["war0<br/>「끝내면 저 사람 손이 타.」 엎드려 있…"]
  n11(["war<br/>「바람이 세지!」 아래에서 들으라는 듯이…<br/>⚔ 전투"])
  class n11 fight
  n12(["dead<br/>베스나는 끌을 쥔 채 식은 손을 오래 잡…"])
  class n12 fin
  n13["top<br/>「올라오자마자 뭐랬는지 알아? '바람이 …"]
  n14(["gift<br/>「그럼 이거 가져가.」 거인에게는 포크만…<br/>＋stormcaller_trident<br/>⚑gs_trident"])
  class n14 fin
  n15(["leave2<br/>이슬비가 당신의 어깨에도 조금 떨어집니다…"])
  class n15 fin
  n16(["leave<br/>거인은 벌써 다시 아래를 보고 있습니다."])
  class n16 fin
  n0 -->|"1. 당신이 단을 밀었어요?"| n2
  n0 -->|"2. (함께 엎드려 내려다본다)"| n1
  n0 -->|"3. 왜 내려가지 않아요?"| n3
  n1 -->|"1. 당신이 단을 밀었어요?"| n2
  n1 -->|"2. 왜 내려가지 않아요?"| n3
  n2 -->|"1. 왜 직접 말하지 않아요?"| n3
  n2 -->|"🔒2. 당신을 위해서 쌓는 거예요."| n4
  n3 -->|"🔒1. 당신을 위해서 쌓는 거예요."| n4
  n3 -->|"🔒2. 당신이 단을 미는 걸 그 사람도 …"| n5
  n3 -->|"3. 성공: 열다섯 해 동안 같은 계단의 양쪽…  설득 매력 DC 15 "| n7
  n3 -.->|"3. 실패: 열다섯 해 동안 같은 계단의 양쪽…"| n6
  n4 -->|"1. 오늘 하루만 밀지 말아요. 올라오…"| n7
  n5 -->|"1. 오늘 하루만 밀지 말아요. 올라오…"| n7
  n9 -->|"🔒1. 당신을 위해서 쌓는 거예요."| n4
  n9 -->|"🔒2. 당신이 단을 미는 걸 그 사람도 …"| n5
  n9 -->|"3. 왜 내려가지 않아요?"| n3
  n9 -->|"4. 비켜요. 이 계단은 내가 끝내겠어…"| n10
  n9 -->|"5. (물러난다)"| n16
  n10 -->|"1. (무기를 든다)"| n11
  n10 -->|"2. (물러난다)"| n16
  n13 -->|"🔒1. 그럴게요."| n14
  n13 -->|"2. (고개를 끄덕인다)"| n15
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/gs_vesna.json:10` · 화자 베스나

> 거인이 단 끝에 엎드려 아래를 내려다보고 있습니다. 당신을 보자 손가락을 입술에 댑니다. 「[whisper]쉿. 지금 먼지 불 차례야.[/whisper]」 아래에서 후, 하는 소리가 올라옵니다. 거인이 [smile]소리 없이[/smile] 웃습니다.

도착 효과: 깃발 켬: [`gs_vesna_met`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 단을 밀었어요? | — | → [push](#node-push) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (함께 엎드려 내려다본다) | — | → [look](#node-look) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 왜 내려가지 않아요? | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `10` |

### node look

`data/dialogues/gs_vesna.json:11` · 화자 베스나

> 한참 아래에서 거인 하나가 돌을 쓰다듬고 있습니다. 「저 사람은 돌한테 말을 걸어. 돌은 대답을 안 하는데, [slow]꼭 대답할 틈을 줘.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 단을 밀었어요? | — | → [push](#node-push) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 왜 내려가지 않아요? | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `11` |

### node push

`data/dialogues/gs_vesna.json:12` · 화자 베스나

> 「맨 위 세 단만. 매일.」 베스나가 손을 폅니다. 손금에서 작은 번개가 기어 다닙니다. 「다 쌓으면 저 바보가 맨손으로 해를 밀 거야. [drop]열을 셀 때까지 버틴다고 자랑하더라.[/drop] 해는 열을 세어 주지 않아.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 직접 말하지 않아요? | — | → [down](#node-down) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 당신을 위해서 쌓는 거예요. | `gs_borun_why` | → [foryou](#node-foryou) | 구현 완료 — 엔진 실행 | `12` |

### node down

`data/dialogues/gs_vesna.json:13` · 화자 베스나

> 「내려가면 저 사람은 그만둘 거야. 나 때문에.」 거인이 턱을 괴고 있습니다. 「그럼 내가 [slow]저 사람한테서 계단을 뺏은 게[/slow] 되잖아. 바람이 뺏는 건 괜찮아. 바람은 미워해도 되니까. [whisper]근데 미워하지도 않더라.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신을 위해서 쌓는 거예요. | `gs_borun_why` | → [foryou](#node-foryou) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 당신이 단을 미는 걸 그 사람도 알아요. | (`gs_borun_knows` 또는 `gs_pushed`) | → [knows](#node-knows) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 열다섯 해 동안 같은 계단의 양쪽 끝에 앉아 있었던 거네요. | 🎲 설득(매력) DC 15 | 성공 → [yes](#node-yes)<br>실패 → [notyet](#node-notyet) | 구현 완료 — 엔진 실행 | `13` |

### node foryou

`data/dialogues/gs_vesna.json:14` · 화자 베스나

> 베스나의 머리카락이 천천히 떠오릅니다. 비가 오기 직전의 냄새가 납니다. 「내가 뭐라고 했는데.」 「'한 번만 더 뜨는 걸 봤으면.'」 「[surprise]…그건 그냥, 졸려서 한 말이야.[/surprise]」 거인이 두 손으로 얼굴을 덮습니다. 「[tremble]졸려서 한 말로 열다섯 해를….[/tremble]」

도착 효과: {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오늘 하루만 밀지 말아요. 올라오게. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `14` |

### node knows

`data/dialogues/gs_vesna.json:15` · 화자 베스나

> 「[surprise]안다고?[/surprise]」 발밑에서 천둥이 한 번 굴러갑니다. 아래의 망치 소리가 잠깐 멈췄다가 다시 이어집니다. 「…알면서 '바람이 세군' 그랬어? 매일?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오늘 하루만 밀지 말아요. 올라오게. | — | → [yes](#node-yes) | 구현 완료 — 엔진 실행 | `15` |

### node notyet

`data/dialogues/gs_vesna.json:16` · 화자 베스나 · **대화 끝**

> 「그래. 양쪽 끝. [slow]딱 좋은 거리야.[/slow]」 거인이 다시 엎드립니다. 「저 사람이 왜 저러는지 알게 되면 말해 줘. 해가 뭐가 그렇게 좋다고.」

### node yes

`data/dialogues/gs_vesna.json:17` · 화자 베스나 · **대화 끝**

> 「…하루만.」 거인이 뒤로 물러나 앉아 머리를 매만집니다. 정전기 때문에 [grin]더 엉망이 됩니다.[/grin] 「하나 더한테 시켜. 돌은 걔가 놓으니까. 그리고, 나 여기 있다고… [whisper]말하지 마. 아니, 말해. 아니….[/whisper]」

도착 효과: 깃발 켬: [`gs_vesna_yes`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_yes) / 경험치 +125(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}

### node wait

`data/dialogues/gs_vesna.json:18` · 화자 베스나 · **대화 끝**

> 베스나가 똑바로 앉아 있습니다. 다리를 꼬았다가, 풀었다가, 다시 꼽니다. 「[whisper]오고 있어?[/whisper]」

### node again

`data/dialogues/gs_vesna.json:19` · 화자 베스나

> 「[whisper]엎드려. 보인다.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신을 위해서 쌓는 거예요. | `gs_borun_why` | → [foryou](#node-foryou) | 구현 완료 — 엔진 실행 | `19` |
| 2 | 당신이 단을 미는 걸 그 사람도 알아요. | (`gs_borun_knows` 또는 `gs_pushed`) | → [knows](#node-knows) | 구현 완료 — 엔진 실행 | `19` |
| 3 | 왜 내려가지 않아요? | — | → [down](#node-down) | 구현 완료 — 엔진 실행 | `19` |
| 4 | 비켜요. 이 계단은 내가 끝내겠어요. | — | → [war0](#node-war0) | 구현 완료 — 엔진 실행 | `19` |
| 5 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `19` |

### node war0

`data/dialogues/gs_vesna.json:20` · 화자 베스나

> 「끝내면 저 사람 손이 타.」 엎드려 있던 거인이 일어섭니다. 하늘이 그만큼 낮아집니다. 「그건 안 돼.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `20` |

### node war

`data/dialogues/gs_vesna.json:21` · 화자 베스나 · **대화 끝**

> 「[shout]바람이 세지![/shout]」 아래에서 들으라는 듯이, 거인이 천둥으로 외칩니다.

도착 효과: **전투 시작/적대**: 베스나와 그 세력

### node dead

`data/dialogues/gs_vesna.json:22` · 화자 베스나 · **대화 끝**

> 베스나는 끌을 쥔 채 식은 손을 오래 잡고 있습니다. 비가 그치지 않습니다. 「[drop]가. 나는 이제 밀 것도 없어.[/drop]」

### node top

`data/dialogues/gs_vesna.json:23` · 화자 베스나

> 「[grin]올라오자마자 뭐랬는지 알아? '바람이 세군.'[/grin]」 베스나는 아직도 웃고 있습니다. 「뜨는 건 나중에 같이 보기로 했어. 너희가 [slow]꺼내 준다며.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럴게요. | 꺼짐(`gs_trident`) | → [gift](#node-gift) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `23` |
| 2 | (고개를 끄덕인다) | — | → [leave2](#node-leave2) | 구현 완료 — 엔진 실행 | `23` |

### node gift

`data/dialogues/gs_vesna.json:24` · 화자 베스나 · **대화 끝**

> 「그럼 이거 가져가.」 거인에게는 포크만 한 삼지창이 당신에게는 장창입니다. 「번개 부르는 거야. 나는 이제 [smile]비만 부르면 돼.[/smile]」

도착 효과: 아이템 얻음: [폭풍 부름 삼지창](../07_Item_and_Equipment_Database/magic_weapons.md#stormcaller_trident) ×1 / 깃발 켬: [`gs_trident`](../10_World_State_and_Flags/flags_ghij.md#gs_trident) / 경험치 +100(맵별 배율 적용)

### node leave2

`data/dialogues/gs_vesna.json:25` · 화자 베스나 · **대화 끝**

> 이슬비가 당신의 어깨에도 조금 떨어집니다. 따뜻합니다.

### node leave

`data/dialogues/gs_vesna.json:26` · 화자 베스나 · **대화 끝**

> 거인은 벌써 다시 아래를 보고 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [notyet](#node-notyet) | again「왜 내려가지 않아요?」 → down「열다섯 해 동안 같은 계단의 양쪽 끝에 앉아 있…」(실패) | 변화 없음 |
| [yes](#node-yes) | again「당신을 위해서 쌓는 거예요.」 → foryou「오늘 하루만 밀지 말아요. 올라오게.」 | 깃발 켬: [`gs_vesna_yes`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_yes)<br>경험치 +125(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"} |
| [wait](#node-wait) | 바로 | 변화 없음 |
| [war](#node-war) ⚔ | again「비켜요. 이 계단은 내가 끝내겠어요.」 → war0「(무기를 든다)」 | **전투 시작/적대**: 베스나와 그 세력 |
| [dead](#node-dead) | 바로 | 변화 없음 |
| [gift](#node-gift) | top「그럴게요.」 | 아이템 얻음: [폭풍 부름 삼지창](../07_Item_and_Equipment_Database/magic_weapons.md#stormcaller_trident) ×1<br>깃발 켬: [`gs_trident`](../10_World_State_and_Flags/flags_ghij.md#gs_trident)<br>경험치 +100(맵별 배율 적용) |
| [leave2](#node-leave2) | top「(고개를 끄덕인다)」 | 변화 없음 |
| [leave](#node-leave) | again「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`gs_vesna_met`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_met) | 대화 [gs_borun/whom](../04_Dialogue_Database/gs_borun.md#node-whom) 선택지 2 — 선택지 조건<br>대화 [gs_borun/wind](../04_Dialogue_Database/gs_borun.md#node-wind) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/again](../04_Dialogue_Database/gs_borun.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [gs_borun/again](../04_Dialogue_Database/gs_borun.md#node-again) 선택지 3 — 선택지 조건<br>대화 [gs_borun/stop](../04_Dialogue_Database/gs_borun.md#node-stop) 선택지 1 — 선택지 조건<br>대화 [gs_borun/stopped](../04_Dialogue_Database/gs_borun.md#node-stopped) 선택지 1 — 선택지 조건<br>대화 [gs_wida/again](../04_Dialogue_Database/gs_wida.md#node-again) 선택지 2 — 선택지 조건<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 시작<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 vesna |
| [`gs_vesna_yes`](../10_World_State_and_Flags/flags_ghij.md#gs_vesna_yes) | 대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 1 — 선택지 조건<br>대화 [gs_golem/right](../04_Dialogue_Database/gs_golem.md#node-right) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>퀘스트 [마지막 단](../05_Quest_Database/sq_last_step.md) — 퀘스트 단계 vesna_yes |
| [`gs_trident`](../10_World_State_and_Flags/flags_ghij.md#gs_trident) | 이 대화 안에서만 쓰임 |
