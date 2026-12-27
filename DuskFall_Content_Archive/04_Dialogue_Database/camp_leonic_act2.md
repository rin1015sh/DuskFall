# camp_leonic_act2 — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 14(조건 5, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 6/10 방문 |
| 원본 | `data/dialogues/camp_leonic_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(레오닉). '그 밤' = [C-레오닉-2] 직후. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_leonic_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_leonic_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레오닉이 모닥불 곁에 앉아 있습니다. 통…"]
  n1["broken<br/>「그림자가 이제 제때 움직입니다. 열한 …"]
  n2["reneg<br/>레오닉이 발을 한 걸음 옮겨 보입니다. …"]
  n3["paid<br/>「하나와 이천을 놓고 셈했습니다. 남는 …"]
  n4["daily<br/>「…배고픕니다. 엄청.」 레오닉은 말해 …"]
  n5(["leave<br/>「편히 쉬십시오.」"])
  class n5 fin
  n6["eye<br/>모자챙을 만지던 레오닉의 손이 멎습니다.…"]
  n7["close<br/>레오닉이 모자를 벗어 옆에 놓고 기다립니…"]
  n8(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n8 fin
  n9(["close_end<br/>레오닉은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_leonic"])
  class n9 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n7
  n0 -->|"🔒2. 모자, 안 썼네요."| n1
  n0 -->|"🔒3. 그림자가 조용하네요."| n2
  n0 -->|"🔒4. 그 값, 치르고 나니 어때요?"| n3
  n0 -->|"🔒5. 그 눈, 돌려받는 길을 물어봤어요…"| n6
  n0 -->|"6. 예의 차리지 말고요. 지금 어때요…"| n4
  n0 -->|"7. 쉬어요."| n5
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  n7 -->|"1. (그대로 조금 더 있는다)"| n8
  n7 -->|"2. …할 말이 있어요. 우리, 그만해…"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_leonic_act2.json:10` · 화자 레오닉 바르탄

> 레오닉이 모닥불 곁에 앉아 있습니다. 통나무 한쪽 끝이 비어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: leonic] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `10` |
| 2 | 모자, 안 썼네요. | `leonic_pact_broken` | → [broken](#node-broken) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `10` |
| 3 | 그림자가 조용하네요. | `leonic_pact_renegotiated` | → [reneg](#node-reneg) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 그 값, 치르고 나니 어때요? | `leonic_paid_with_ally` | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 그 눈, 돌려받는 길을 물어봤어요. | `leonic_paid_with_ally` 그리고 `eye_lent` | → [eye](#node-eye) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 예의 차리지 말고요. 지금 어때요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 7 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node broken

`data/dialogues/camp_leonic_act2.json:11` · 화자 레오닉 바르탄

> 「그림자가 이제 제때 움직입니다. 열한 해를 늦기만 하던 놈이라 도리어 어색하네요. 아버지의 땅은 이제 경계가 덮칠 거예요. 제가 그렇게 만들었습니다. 미안해야 하는데… [tremble]미안하지가 않아서, 그게 무서워요.[/tremble] 빌어먹을.」 제 입에서 나온 말에 놀랐는지, 레오닉이 얼른 손으로 입을 가립니다. 「[surprise][whisper]…이럴 때 쓰는 말이 맞나요?[/whisper][/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `11` |

### node reneg

`data/dialogues/camp_leonic_act2.json:12` · 화자 레오닉 바르탄

> 레오닉이 발을 한 걸음 옮겨 보입니다. 그림자는 따라오지 않고 땅에 그대로 붙어 있습니다. 「[smile]제 그림자는 이제 움직이지 않습니다. 걸어도 뛰어도 저렇습니다. 열두 살 때부터 한 발 늦게나마 오던 놈이, 이제는 아예 따라오지를 않아요. 거짓말이라는 것을 태어나서 처음 해 봤는데, [tremble]잘했지요?[/tremble][/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `12` |

### node paid

`data/dialogues/camp_leonic_act2.json:13` · 화자 레오닉 바르탄

> 「하나와 이천을 놓고 셈했습니다. 남는 셈이었습니다.」 말하는 사이에 레오닉의 모자가 점점 더 깊이 내려옵니다. 「아버지라면 칭찬하셨을 겁니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node daily

`data/dialogues/camp_leonic_act2.json:14` · 화자 레오닉 바르탄

> 「[wary][whisper]…배고픕니다. 엄청.[/whisper][/wary]」 레오닉은 말해 놓고, 누가 들었을까 봐 주위를 살핍니다. 「장원에서는 식탁에 앉아서도 배고프다는 말을 해서는 안 됐습니다. 귀족은 음식을 보고 반가워하는 법이 아니라고 배웠거든요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node leave

`data/dialogues/camp_leonic_act2.json:15` · 화자 레오닉 바르탄 · **대화 끝**

> 「편히 쉬십시오.」

### node eye

`data/dialogues/camp_leonic_act2.json:16` · 화자 레오닉 바르탄

> 모자챙을 만지던 레오닉의 손이 멎습니다. 눈은 당신이 아니라 모닥불 쪽을 봅니다. 「[sad]…길만 찾아 주십시오. 걷는 것은 제가 하겠습니다. 제가 가리킨 사람이 매일 밤 저한테 등불을 건네줍니다. 어두우면 안 보이니 자기는 불 쪽에 앉겠다고요. 화를 내지 않습니다. 예의상이라도 한 번은 내 주셨으면 좋겠는데요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `16` |

### node close

`data/dialogues/camp_leonic_act2.json:17` · 화자 레오닉 바르탄

> 레오닉이 모자를 벗어 옆에 놓고 기다립니다. 언제부터인가 그것이 신호가 되었습니다. 「[smile]오늘도 함께 계시겠습니까?[/smile]」 당신은 오늘 몫의 대답을 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `17` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(alt) · 엔진 실행 | `17` |

### node close_stay

`data/dialogues/camp_leonic_act2.json:18` · 화자 레오닉 바르탄 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_leonic_act2.json:19` · 화자 레오닉 바르탄 · **대화 끝**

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
| [`ended_leonic`](../10_World_State_and_Flags/flags_def.md#ended_leonic) | 에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함) |
