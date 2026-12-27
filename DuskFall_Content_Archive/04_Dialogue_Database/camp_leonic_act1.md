# camp_leonic_act1 — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 16(조건 4, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 4/12 방문 |
| 원본 | `data/dialogues/camp_leonic_act1.json` |
| 기획 메모(원본 note_ko) | [C-레오닉-1] 헌납 뒤 캠프 대화. 아버지에게 맞섰는지·남았는지에 따라. leonic_dark 판정. 계약 첫 고백. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_leonic_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_leonic_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레오닉이 모자를 무릎에 올려놓고 앉아 있…"]
  n1["defied<br/>레오닉은 눈을 내리깔고 모자만 만지작거립…<br/>⚑leonic_hat_off"]
  n2["stood<br/>레오닉이 모자를 깊이 눌러써서 이제 눈이…"]
  n3["doubts<br/>레오닉이 예의에 맞는 대답을 고르는 듯하…<br/>⚑leonic_doubts_father"]
  n4["hardens<br/>「…아버지의 뜻이 곧 제 뜻이었다고, 그…"]
  n5["dark<br/>그 말을 듣자 레오닉의 얼굴에서 불이 꺼…<br/>⚑leonic_dark"]
  n6["ledger<br/>「'그 애는 이걸로 경계가 멈춘 줄 안다…<br/>⚑leonic_pact_mentioned"]
  n7["daily<br/>「덥습니다. 예의상, 안 덥다고 하겠습니…"]
  n8(["leave<br/>「편히 쉬십시오. 불은 제가 보고 있겠습…"])
  class n8 fin
  n9["close<br/>레오닉이 모자를 벗어 옆에 놓고 기다립니…"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>레오닉은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_leonic"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"🔒2. 아버지한테 그렇게 맞서고 나서, …"| n1
  n0 -->|"🔒3. 끝까지 아버지 편에 섰네요."| n2
  n0 -->|"🔒4. 장부에 이런 줄이 있었어요. '레…"| n6
  n0 -->|"5. 모자 안 더워요?"| n7
  n0 -->|"6. 쉬어요."| n8
  n1 -->|"1. …"| n0
  n2 -->|"1. 성공: 도리 말고요. 당신은 뭘 원했어요…  설득 매력 DC 13 "| n3
  n2 -.->|"1. 실패: 도리 말고요. 당신은 뭘 원했어요…"| n4
  n2 -->|"2. 잘한 거예요. 셈할 줄 아는 게 …"| n5
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n5 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  n7 -->|"1. …"| n0
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_leonic_act1.json:10` · 화자 레오닉 바르탄

> 레오닉이 모자를 무릎에 올려놓고 앉아 있습니다. 모닥불에 뿔 그림자가 길게 늘어졌는데, 가만 보니 그 그림자만 반 박자 늦게 흔들립니다. 「[surprise]아, 예. 마땅한 자리를 권해 드려야 하는데 보시다시피 통나무밖에 없어서… 아니, 그냥 앉으세요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: leonic] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 아버지한테 그렇게 맞서고 나서, 괜찮아요? | `leonic_defied_father` | → [defied](#node-defied) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 끝까지 아버지 편에 섰네요. | `leonic_stood_by_father` | → [stood](#node-stood) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 장부에 이런 줄이 있었어요. '레오닉에게는 말하지 말 것.' | `tithe_ledger_found` | → [ledger](#node-ledger) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 5 | 모자 안 더워요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node defied

`data/dialogues/camp_leonic_act1.json:11` · 화자 레오닉 바르탄

> 레오닉은 눈을 내리깔고 모자만 만지작거립니다. 「[sad]괜찮다고 말씀드리는 것이 옳겠지만, 괜찮지 않습니다. 사람들 앞에 모자를 벗고 선 적이 없었습니다. 다들 제 뿔을 봤는데 아무도 웃지 않았어요. …아버지만 저를 보지 않으셨습니다. 줄 선 사람들만 보고 계셨어요. [whisper]끝까지요.[/whisper][/sad]」

도착 효과: 깃발 켬: [`leonic_hat_off`](../10_World_State_and_Flags/flags_klmn.md#leonic_hat_off)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `11` |

### node stood

`data/dialogues/camp_leonic_act1.json:12` · 화자 레오닉 바르탄

> 레오닉이 모자를 깊이 눌러써서 이제 눈이 보이지 않습니다. 「예. 아버지께서 영지를 지키신 덕에 제가 지금껏 먹고 입었으니, 그 편에 서는 것이 도리라고 생각했습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 도리 말고요. 당신은 뭘 원했어요? | 🎲 설득(매력) DC 13 | 성공 → [doubts](#node-doubts)<br>실패 → [hardens](#node-hardens) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 잘한 거예요. 셈할 줄 아는 게 죄는 아니에요. | — | → [dark](#node-dark) | 구현 완료 — 엔진 실행 | `12` |

### node doubts

`data/dialogues/camp_leonic_act1.json:13` · 화자 레오닉 바르탄

> 레오닉이 예의에 맞는 대답을 고르는 듯하더니 그만둡니다. 「[sad]…모르겠습니다. 열두 살 때부터 아버지의 땅은 제가 지키는 줄로 알았습니다. 그게 아니라는 것은 오늘 알았습니다만, 아는 것과 아버지께 맞서는 것은 다른 일이더군요.[/sad]」 그러고는 모자를 벗어 듭니다. 「다음에는 벗고 서 보겠습니다. 아마도요.」

도착 효과: 깃발 켬: [`leonic_doubts_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_doubts_father)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node hardens

`data/dialogues/camp_leonic_act1.json:14` · 화자 레오닉 바르탄

> 「…아버지의 뜻이 곧 제 뜻이었다고, 그렇게 말씀드리겠습니다.」 모자챙이 한 뼘 내려와 레오닉의 얼굴을 가립니다. 그 챙은 그날 밤 내내 다시 올라가지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/camp_leonic_act1.json:15` · 화자 레오닉 바르탄

> 그 말을 듣자 레오닉의 얼굴에서 불이 꺼지듯 표정이 사라집니다. 「…그렇군요. 일흔과 이천이면, [drop]아버지가 옳으셨습니다.[/drop] 저도 셈을 배워야겠습니다.」 레오닉이 고개를 끄덕이자 그림자도 똑같이 끄덕입니다. 늘 반 박자 늦던 그림자가 이번에는 늦지 않습니다.

도착 효과: 깃발 켬: [`leonic_dark`](../10_World_State_and_Flags/flags_klmn.md#leonic_dark)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `15` |

### node ledger

`data/dialogues/camp_leonic_act1.json:16` · 화자 레오닉 바르탄

> 「[tired]'그 애는 이걸로 경계가 멈춘 줄 안다.' 그렇게 이어지지요. 예, 정말로 그런 줄 알았습니다. 열두 살 때 계약을 했습니다. 그림자하고요.[/tired]」 레오닉은 웃음 비슷한 소리를 내더니, 손을 들어 보이려다 도로 내립니다. 「[sad]그다음은… 죄송합니다. 아직은 말씀드리지 못하겠어요. 정말로요.[/sad]」

도착 효과: 깃발 켬: [`leonic_pact_mentioned`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_mentioned)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |

### node daily

`data/dialogues/camp_leonic_act1.json:17` · 화자 레오닉 바르탄

> 「덥습니다. 예의상, 안 덥다고 하겠습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node leave

`data/dialogues/camp_leonic_act1.json:18` · 화자 레오닉 바르탄 · **대화 끝**

> 「편히 쉬십시오. 불은 제가 보고 있겠습니다.」

### node close

`data/dialogues/camp_leonic_act1.json:19` · 화자 레오닉 바르탄

> 레오닉이 모자를 벗어 옆에 놓고 기다립니다. 언제부터인가 그것이 신호가 되었습니다. 「[smile]오늘도 함께 계시겠습니까?[/smile]」 당신은 오늘 몫의 대답을 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `19` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `19` |

### node close_stay

`data/dialogues/camp_leonic_act1.json:20` · 화자 레오닉 바르탄 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_leonic_act1.json:21` · 화자 레오닉 바르탄 · **대화 끝**

> 레오닉은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) / {"type": "favor", "who": "leonic", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic)<br>{"type": "favor", "who": "leonic", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_hat_off`](../10_World_State_and_Flags/flags_klmn.md#leonic_hat_off) | 대화 [lamplighter_bill/leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) 선택지 3 — 선택지 조건 |
| [`leonic_doubts_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_doubts_father) | 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 doubts |
| [`leonic_dark`](../10_World_State_and_Flags/flags_klmn.md#leonic_dark) | 대화 [gnomon_gate/leonic](../04_Dialogue_Database/gnomon_gate.md#node-leonic) 선택지 4 — 선택지 조건<br>대화 [lamplighter_bill/leonic](../04_Dialogue_Database/lamplighter_bill.md#node-leonic) 선택지 4 — 선택지 조건<br>대화 [lamplighter_bill/insist](../04_Dialogue_Database/lamplighter_bill.md#node-insist) 선택지 2 — 선택지 조건<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 dark<br>동료끼리의 말 `banter_bad_customer` — 동료끼리의 말 |
| [`leonic_pact_mentioned`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_mentioned) | 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 pact |
| [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) | 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함) |
