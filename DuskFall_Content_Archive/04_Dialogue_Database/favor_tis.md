# favor_tis — 티스

| 항목 | 내용 |
|---|---|
| 화자 | 티스 / Tis |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_tis.json` |
| 기획 메모(원본 note_ko) | 티스의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_tis_3` | [last](#node-last) | `data/dialogues/favor_tis.json:13` |
| 2 | `favor_tis_2` | [second](#node-second) | `data/dialogues/favor_tis.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_tis.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_tis_3 "| n9
  S -->|" favor_tis_2 "| n4
  n0["first<br/>티스가 옆으로 와서 나란히 걷습니다. 동…"]
  n1(["first_0<br/>「…와. 변명 안 하는 손님은 처음이네.…"])
  class n1 fin
  n2(["first_1<br/>「그거 내 대사야.」 티스가 웃습니다. …"])
  class n2 fin
  n3(["first_2<br/>「그럼, 그럼. 손님 말이 맞지.」 티스…"])
  class n3 fin
  n4["second<br/>티스가 당신 앞을 막아섭니다. 웃고 있지…"]
  n5(["second_0<br/>티스가 당신 얼굴을 요모조모 뜯어봅니다.…"])
  class n5 fin
  n6(["second_0_no<br/>「…반 박자 늦었어.」 티스가 고개를 젓…"])
  class n6 fin
  n7(["second_1<br/>「무섭긴, 누가.」 티스가 손을 겨드랑이…"])
  class n7 fin
  n8(["second_2<br/>「귀로 듣는 게 아니라니까.」 티스는 그…"])
  class n8 fin
  n9["last<br/>티스가 벌써 가방을 메고 있습니다. 가방…"]
  n10(["last_0<br/>「…응. 하필 지금.」 티스가 당신 손에…<br/>⚑tis_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「벌써 뒀어. 네 베개 밑에.」 티스가 …<br/>⚑tis_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 아니야. 네 코가 맞아. 미안."| n1
  n0 -->|"2. 먹고살려면 어쩔 수 없잖아."| n2
  n0 -->|"3. 사기꾼한테 설교 들을 생각 없어."| n3
  n4 -->|"1. 성공: 나도 듣기 싫었어. 이제 안 할게…  설득 매력 DC 13 "| n5
  n4 -.->|"1. 실패: 나도 듣기 싫었어. 이제 안 할게…"| n6
  n4 -->|"2. 무서웠겠다. 미안해."| n7
  n4 -->|"3. 그럼 귀를 막든가."| n8
  n9 -->|"1. 그 목소리, 네 목소리네."| n10
  n9 -->|"2. 금화는 두고 가."| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_tis.json:27` · 화자 티스

> 티스가 옆으로 와서 나란히 걷습니다. 동전은 굴리지 않습니다. 「있잖아, 나 사기꾼이거든. 나쁜 놈 냄새는 내가 제일 잘 맡아. [wary]근데 요즘 그 냄새가 자꾸 우리 쪽에서 나.[/wary] 바람 방향이 바뀐 거지? 그치?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아니야. 네 코가 맞아. 미안. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 먹고살려면 어쩔 수 없잖아. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 사기꾼한테 설교 들을 생각 없어. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_tis.json:66` · 화자 티스 · **대화 끝**

> 「…와. 변명 안 하는 손님은 처음이네.」 티스가 그제야 동전을 꺼냅니다. 「[smile]깎아 줄게. 이번 건 반값.[/smile]」

### node first_1

`data/dialogues/favor_tis.json:74` · 화자 티스 · **대화 끝**

> 「그거 내 대사야.」 티스가 웃습니다. 반 박자 늦게요. 「내가 하면 귀엽거든. 네가 하니까 좀 무섭다.」

### node first_2

`data/dialogues/favor_tis.json:82` · 화자 티스 · **대화 끝**

> 「그럼, 그럼. 손님 말이 맞지.」 티스가 장사할 때 쓰는 웃음을 짓습니다. 당신에게 그 얼굴을 보인 것은 오랜만입니다.

### node second

`data/dialogues/favor_tis.json:90` · 화자 티스

> 티스가 당신 앞을 막아섭니다. 웃고 있지 않습니다. 「나 요새 잠을 못 자. 네가 어제 한 말이 자꾸 들려. [fear]근데 그게 네 목소리가 아니라 내 입에서 나와.[/fear] 나 그거 배우기 싫어. 다른 건 다 배웠는데 그건 싫어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나도 듣기 싫었어. 이제 안 할게. | 🎲 설득(매력) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 무서웠겠다. 미안해. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 그럼 귀를 막든가. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_tis.json:132` · 화자 티스 · **대화 끝**

> 티스가 당신 얼굴을 요모조모 뜯어봅니다. 「…거짓말 아니네.」 그러더니 주머니에서 사탕 하나를 꺼내 당신 손에 쥐여 줍니다. 「[drop]외상이야.[/drop] 갚아.」

도착 효과: {"type": "favor", "who": "tis", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_tis.json:147` · 화자 티스 · **대화 끝**

> 「…반 박자 늦었어.」 티스가 고개를 젓습니다. 「나 그거 전문이잖아. 다음엔 좀 더 연습하고 와.」

### node second_1

`data/dialogues/favor_tis.json:155` · 화자 티스 · **대화 끝**

> 「무섭긴, 누가.」 티스가 손을 겨드랑이에 끼웁니다. 그래도 옆에서 떨어지지는 않습니다.

### node second_2

`data/dialogues/favor_tis.json:163` · 화자 티스 · **대화 끝**

> 「[whisper]귀로 듣는 게 아니라니까.[/whisper]」 티스는 그 말을 하고 뒤로 처집니다. 그날은 농담을 한 번도 하지 않습니다.

### node last

`data/dialogues/favor_tis.json:171` · 화자 티스

> 티스가 벌써 가방을 메고 있습니다. 가방이 평소보다 홀쭉합니다. 「도망치는 거 내 특기잖아. 근데 이번엔 말하고 가려고. [sad]너한테는 말하고 가고 싶더라. 웃기지.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 목소리, 네 목소리네. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 금화는 두고 가. | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_tis.json:194` · 화자 티스 · **대화 끝**

> 「…응. 하필 지금.」 티스가 당신 손에 동전을 쥐여 줍니다. 한 번도 남에게 준 적이 없던 동전입니다. 「[drop]거스름돈이야.[/drop]」 그러고는 뛰어갑니다.

도착 효과: 깃발 켬: [`tis_walked_out`](../10_World_State_and_Flags/flags_stuv.md#tis_walked_out) / 파티 이탈: 티스 마르로우

### node last_1

`data/dialogues/favor_tis.json:212` · 화자 티스 · **대화 끝**

> 「벌써 뒀어. 네 베개 밑에.」 티스가 손을 흔듭니다. 「[grin]한 닢은 수고비.[/grin]」 웃는 얼굴이 이번에도 반 박자 늦습니다.

도착 효과: 깃발 켬: [`tis_walked_out`](../10_World_State_and_Flags/flags_stuv.md#tis_walked_out) / 파티 이탈: 티스 마르로우

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「아니야. 네 코가 맞아. 미안.」 | 변화 없음 |
| [first_1](#node-first_1) | first「먹고살려면 어쩔 수 없잖아.」 | 변화 없음 |
| [first_2](#node-first_2) | first「사기꾼한테 설교 들을 생각 없어.」 | 변화 없음 |
| [second_0](#node-second_0) | second「나도 듣기 싫었어. 이제 안 할게.」(성공) | {"type": "favor", "who": "tis", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「나도 듣기 싫었어. 이제 안 할게.」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「무서웠겠다. 미안해.」 | 변화 없음 |
| [second_2](#node-second_2) | second「그럼 귀를 막든가.」 | 변화 없음 |
| [last_0](#node-last_0) | last「그 목소리, 네 목소리네.」 | 깃발 켬: [`tis_walked_out`](../10_World_State_and_Flags/flags_stuv.md#tis_walked_out)<br>파티 이탈: 티스 마르로우 |
| [last_1](#node-last_1) | last「금화는 두고 가.」 | 깃발 켬: [`tis_walked_out`](../10_World_State_and_Flags/flags_stuv.md#tis_walked_out)<br>파티 이탈: 티스 마르로우 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_walked_out`](../10_World_State_and_Flags/flags_stuv.md#tis_walked_out) | 에필로그 `tis/tis_walked` — 에필로그 장면<br>에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함) |
