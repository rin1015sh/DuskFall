# favor_torvan — 토르방

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 / Torvan |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_torvan.json` |
| 기획 메모(원본 note_ko) | 토르방의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_torvan_3` | [last](#node-last) | `data/dialogues/favor_torvan.json:13` |
| 2 | `favor_torvan_2` | [second](#node-second) | `data/dialogues/favor_torvan.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_torvan.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_torvan_3 "| n9
  S -->|" favor_torvan_2 "| n4
  n0["first<br/>토르방이 앞서가다 멈춰 서서 당신을 기다…"]
  n1(["first_0<br/>「됐다. 부끄러우면 됐어.」 토르방은 그…"])
  class n1 fin
  n2(["first_1<br/>토르방은 끝까지 듣고 나서 턱수염을 문지…"])
  class n2 fin
  n3(["first_2<br/>「그래. 너희가 앞이다.」 토르방이 길을…"])
  class n3 fin
  n4["second<br/>토르방이 모닥불도 없는 길가에 짐을 내려…"]
  n5(["second_0<br/>토르방이 오랫동안 당신을 봅니다. 「…그…"])
  class n5 fin
  n6(["second_0_no<br/>「말은 좋다. 관문에서도 말은 좋았어.」…"])
  class n6 fin
  n7(["second_1<br/>「두고 보지.」 토르방은 짧게 고개를 끄…"])
  class n7 fin
  n8(["second_2<br/>「그것도 생각 중이다.」 토르방이 짐의 …"])
  class n8 fin
  n9["last<br/>토르방의 짐이 벌써 다 싸여 있습니다. …"]
  n10(["last_0<br/>「그래야지.」 토르방이 솥을 당신 발치에…<br/>⚑torvan_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「안 잡힐 거였다.」 토르방은 돌아보지 …<br/>⚑torvan_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 당신 말이 맞아요. 부끄러워요."| n1
  n0 -->|"2. 까닭은 있었어요. 다 말할게요."| n2
  n0 -->|"3. 세지 말고 따라오기나 해요."| n3
  n4 -->|"1. 성공: 내가 틀리면 멈춰 줘요. 그 말은…  설득 매력 DC 13 "| n5
  n4 -.->|"1. 실패: 내가 틀리면 멈춰 줘요. 그 말은…"| n6
  n4 -->|"2. 미안해요. 달라질게요."| n7
  n4 -->|"3. 싫으면 뽑지 말든가요."| n8
  n9 -->|"1. 리네를 꼭 찾아요."| n10
  n9 -->|"2. 가요. 안 잡아요."| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_torvan.json:27` · 화자 토르방

> 토르방이 앞서가다 멈춰 서서 당신을 기다립니다. 칼은 칼집에 있고, 끈은 두 번 확인한 뒤입니다. 「[stern]요즘 너희가 한 일을 세어 봤다. 좋은 쪽보다 나쁜 쪽이 많더군.[/stern] 까닭이 있으면 들어 두지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신 말이 맞아요. 부끄러워요. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 까닭은 있었어요. 다 말할게요. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 세지 말고 따라오기나 해요. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_torvan.json:66` · 화자 토르방 · **대화 끝**

> 「됐다. 부끄러우면 됐어.」 토르방은 그 말만 하고 다시 앞장섭니다. 이번에는 당신이 따라오는지 한 번 돌아봅니다.

### node first_1

`data/dialogues/favor_torvan.json:74` · 화자 토르방 · **대화 끝**

> 토르방은 끝까지 듣고 나서 턱수염을 문지릅니다. 「까닭은 까닭이군. [drop]나도 까닭은 있었다.[/drop]」 그러고는 물통을 건넵니다.

### node first_2

`data/dialogues/favor_torvan.json:82` · 화자 토르방 · **대화 끝**

> 「그래. 너희가 앞이다.」 토르방이 길을 비켜 줍니다. 지금까지는 늘 토르방이 앞이었습니다.

### node second

`data/dialogues/favor_torvan.json:90` · 화자 토르방

> 토르방이 모닥불도 없는 길가에 짐을 내려놓습니다. 「[stern]두 번째로 묻는다.[/stern] 네가 시키면 나는 칼을 뽑는다. 그런데 요즘은 뽑고 나서 네 얼굴을 보게 돼. 관문에서도 그랬다. 명령한 놈 얼굴을 봤어야 했는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 틀리면 멈춰 줘요. 그 말은 들을게요. | 🎲 설득(매력) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 미안해요. 달라질게요. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 싫으면 뽑지 말든가요. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_torvan.json:132` · 화자 토르방 · **대화 끝**

> 토르방이 오랫동안 당신을 봅니다. 「…그 말, 외워 둬라. 나도 외워 두마.」 짐을 다시 지는 동안 당신이 끈을 잡아 주자, 그는 손을 치우지 않습니다.

도착 효과: {"type": "favor", "who": "torvan", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_torvan.json:147` · 화자 토르방 · **대화 끝**

> 「말은 좋다. 관문에서도 말은 좋았어.」 토르방은 짐을 지고 먼저 걸음을 옮깁니다.

### node second_1

`data/dialogues/favor_torvan.json:155` · 화자 토르방 · **대화 끝**

> 「두고 보지.」 토르방은 짧게 고개를 끄덕입니다. 믿는다는 뜻은 아닙니다. 기다려 보겠다는 뜻 같습니다.

### node second_2

`data/dialogues/favor_torvan.json:163` · 화자 토르방 · **대화 끝**

> 「그것도 생각 중이다.」 토르방이 짐의 끈을 확인하고, 또 확인합니다.

### node last

`data/dialogues/favor_torvan.json:171` · 화자 토르방

> 토르방의 짐이 벌써 다 싸여 있습니다. 칼은 등에 메었고, 손에는 솥 하나만 들려 있습니다. 「[drop]여기까지다.[/drop] 나는 한 번, 시키는 대로 문을 닫았다. 두 번은 안 한다. 리네를 찾아도 너희 옆에서는 못 보겠더군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 리네를 꼭 찾아요. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 가요. 안 잡아요. | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_torvan.json:194` · 화자 토르방 · **대화 끝**

> 「그래야지.」 토르방이 솥을 당신 발치에 내려놓습니다. 「너희가 써라. 소금은 반만.」 그는 돌아서서, 이번에는 끈을 확인하지 않고 걸어갑니다.

도착 효과: 깃발 켬: [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out) / 파티 이탈: 토르방 하르크

### node last_1

`data/dialogues/favor_torvan.json:212` · 화자 토르방 · **대화 끝**

> 「안 잡힐 거였다.」 토르방은 돌아보지 않습니다. 모퉁이를 돌기 전에 딱 한 번 걸음이 느려졌다가, 그대로 갑니다.

도착 효과: 깃발 켬: [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out) / 파티 이탈: 토르방 하르크

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「당신 말이 맞아요. 부끄러워요.」 | 변화 없음 |
| [first_1](#node-first_1) | first「까닭은 있었어요. 다 말할게요.」 | 변화 없음 |
| [first_2](#node-first_2) | first「세지 말고 따라오기나 해요.」 | 변화 없음 |
| [second_0](#node-second_0) | second「내가 틀리면 멈춰 줘요. 그 말은 들을게요.」(성공) | {"type": "favor", "who": "torvan", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「내가 틀리면 멈춰 줘요. 그 말은 들을게요.」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「미안해요. 달라질게요.」 | 변화 없음 |
| [second_2](#node-second_2) | second「싫으면 뽑지 말든가요.」 | 변화 없음 |
| [last_0](#node-last_0) | last「리네를 꼭 찾아요.」 | 깃발 켬: [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out)<br>파티 이탈: 토르방 하르크 |
| [last_1](#node-last_1) | last「가요. 안 잡아요.」 | 깃발 켬: [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out)<br>파티 이탈: 토르방 하르크 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out) | 에필로그 `torvan/torvan_walked` — 에필로그 장면<br>에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |
