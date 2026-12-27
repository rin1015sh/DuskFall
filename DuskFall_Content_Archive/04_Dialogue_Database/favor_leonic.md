# favor_leonic — 레오닉

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 / Leonic |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_leonic.json` |
| 기획 메모(원본 note_ko) | 레오닉의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_leonic_3` | [last](#node-last) | `data/dialogues/favor_leonic.json:13` |
| 2 | `favor_leonic_2` | [second](#node-second) | `data/dialogues/favor_leonic.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_leonic.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_leonic_3 "| n9
  S -->|" favor_leonic_2 "| n4
  n0["first<br/>레오닉이 모자를 벗어 들고 곁으로 옵니다…"]
  n1(["first_0<br/>레오닉이 눈을 크게 뜹니다. 「…말해도 …"])
  class n1 fin
  n2(["first_1<br/>레오닉은 손가락을 하나씩 꼽으며 말합니다…"])
  class n2 fin
  n3(["first_2<br/>「예.」 레오닉이 모자를 깊이 눌러씁니다…"])
  class n3 fin
  n4["second<br/>레오닉이 당신을 기다리고 서 있습니다. …"]
  n5(["second_0<br/>레오닉이 참고 있던 숨을 내쉽니다. 「그…"])
  class n5 fin
  n6(["second_0_no<br/>「…말씀이 매끄러우시군요.」 레오닉이 한…"])
  class n6 fin
  n7(["second_1<br/>「장부를 꺼내지 않으셨으니, 우선은 그것…"])
  class n7 fin
  n8(["second_2<br/>레오닉의 얼굴에서 표정이 사라집니다. 「…"])
  class n8 fin
  n9["last<br/>레오닉이 모자를 쓰지 않은 채 길 한가운…"]
  n10(["last_0<br/>「예. 어렵습니다.」 레오닉이 웃습니다.…<br/>⚑leonic_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「아니요. 셈하지 않는 집을 찾아볼 생각…<br/>⚑leonic_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 말해 줘서 고마워요. 새겨들을게요…"| n1
  n0 -->|"2. 그 집이랑 뭐가 닮았는지 말해 봐…"| n2
  n0 -->|"3. 귀족 아가씨한테는 어려운 얘기겠죠…"| n3
  n4 -->|"1. 성공: 아니요. 안 그래도 됐어요.  설득 매력 DC 13 "| n5
  n4 -.->|"1. 실패: 아니요. 안 그래도 됐어요."| n6
  n4 -->|"2. 모르겠어요. 나도 계속 생각해요."| n7
  n4 -->|"3. 그래야 했어요. 셈이 그래요."| n8
  n9 -->|"1. 그쪽이 더 어려운 거예요. 잘 가…"| n10
  n9 -->|"2. 아버지한테 돌아갈 거예요?"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_leonic.json:27` · 화자 레오닉

> 레오닉이 모자를 벗어 들고 곁으로 옵니다. 「[wary]드릴 말씀이 있습니다. 듣기 좋은 말은 아니어서, 어떻게 시작해야 예에 어긋나지 않을지 한참 생각했습니다만…[/wary] 요즘 하신 일들이, 제가 아는 어떤 집의 셈과 닮았습니다. 저는 그 집에서 도망쳐 나온 사람입니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 말해 줘서 고마워요. 새겨들을게요. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 그 집이랑 뭐가 닮았는지 말해 봐요. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 귀족 아가씨한테는 어려운 얘기겠죠. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_leonic.json:66` · 화자 레오닉 · **대화 끝**

> 레오닉이 눈을 크게 뜹니다. 「…말해도 되는 거였군요.」 모자를 다시 쓰려다 그만두고, 그대로 손에 들고 걷습니다.

### node first_1

`data/dialogues/favor_leonic.json:74` · 화자 레오닉 · **대화 끝**

> 레오닉은 손가락을 하나씩 꼽으며 말합니다. 당신이 잊고 있던 일까지 들어 있습니다. 「세는 버릇은 집에서 배웠습니다. 달리 쓸 데가 있어 다행입니다.」

### node first_2

`data/dialogues/favor_leonic.json:82` · 화자 레오닉 · **대화 끝**

> 「[drop]예.[/drop]」 레오닉이 모자를 깊이 눌러씁니다. 그날은 그 한마디뿐입니다.

### node second

`data/dialogues/favor_leonic.json:90` · 화자 레오닉

> 레오닉이 당신을 기다리고 서 있습니다. 모자는 쓰지 않았습니다. 「아버지께도 한 번은 여쭈었습니다. 꼭 그래야 하느냐고요. 아버지는 장부를 보여 주셨습니다.」 목소리가 떨리는데 눈은 피하지 않습니다. 「[tremble]당신께도 여쭙겠습니다. 꼭 그래야 했습니까.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아니요. 안 그래도 됐어요. | 🎲 설득(매력) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 모르겠어요. 나도 계속 생각해요. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 그래야 했어요. 셈이 그래요. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_leonic.json:132` · 화자 레오닉 · **대화 끝**

> 레오닉이 참고 있던 숨을 내쉽니다. 「그 대답을 열한 해 기다렸습니다. 다른 분께 듣게 될 줄은 몰랐지만요.」 그러고는 서툴게, 악수를 청합니다.

도착 효과: {"type": "favor", "who": "leonic", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_leonic.json:147` · 화자 레오닉 · **대화 끝**

> 「…말씀이 매끄러우시군요.」 레오닉이 한 걸음 물러납니다. 「아버지도 그러셨습니다.」

### node second_1

`data/dialogues/favor_leonic.json:155` · 화자 레오닉 · **대화 끝**

> 「장부를 꺼내지 않으셨으니, 우선은 그것으로 됐습니다.」 레오닉이 고개를 숙입니다.

### node second_2

`data/dialogues/favor_leonic.json:163` · 화자 레오닉 · **대화 끝**

> 레오닉의 얼굴에서 표정이 사라집니다. 「예. 저도 그 말로 배웠습니다.」

### node last

`data/dialogues/favor_leonic.json:171` · 화자 레오닉

> 레오닉이 모자를 쓰지 않은 채 길 한가운데 서 있습니다. 「예의상 드리는 말씀이 아닙니다.」 문장이 짧습니다. 「[drop]떠나겠습니다.[/drop] 그 집을 나올 때는 밤에 몰래 나왔습니다. 이번에는 말씀드리고, 낮에 나갑니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그쪽이 더 어려운 거예요. 잘 가요. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 아버지한테 돌아갈 거예요? | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_leonic.json:194` · 화자 레오닉 · **대화 끝**

> 「예. 어렵습니다.」 레오닉이 웃습니다. 손가락 끝이 떨립니다. 「그래도 숨은 쉬어지는군요.」 그녀의 그림자가 반 박자 늦게 따라갑니다.

도착 효과: 깃발 켬: [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out) / 파티 이탈: 레오닉 바르탄

### node last_1

`data/dialogues/favor_leonic.json:212` · 화자 레오닉 · **대화 끝**

> 「아니요. 셈하지 않는 집을 찾아볼 생각입니다. 없으면, 하나 지어 보지요.」 레오닉이 깊이 허리를 숙이고, 돌아서서 걷기 시작합니다.

도착 효과: 깃발 켬: [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out) / 파티 이탈: 레오닉 바르탄

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「말해 줘서 고마워요. 새겨들을게요.」 | 변화 없음 |
| [first_1](#node-first_1) | first「그 집이랑 뭐가 닮았는지 말해 봐요.」 | 변화 없음 |
| [first_2](#node-first_2) | first「귀족 아가씨한테는 어려운 얘기겠죠.」 | 변화 없음 |
| [second_0](#node-second_0) | second「아니요. 안 그래도 됐어요.」(성공) | {"type": "favor", "who": "leonic", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「아니요. 안 그래도 됐어요.」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「모르겠어요. 나도 계속 생각해요.」 | 변화 없음 |
| [second_2](#node-second_2) | second「그래야 했어요. 셈이 그래요.」 | 변화 없음 |
| [last_0](#node-last_0) | last「그쪽이 더 어려운 거예요. 잘 가요.」 | 깃발 켬: [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out)<br>파티 이탈: 레오닉 바르탄 |
| [last_1](#node-last_1) | last「아버지한테 돌아갈 거예요?」 | 깃발 켬: [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out)<br>파티 이탈: 레오닉 바르탄 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out) | 에필로그 `leonic/leonic_walked` — 에필로그 장면<br>에필로그 `love_leonic` — 에필로그 묶음 love_leonic(꺼져 있어야 함) |
