# favor_iren — 이렌

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 / Iren |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_iren.json` |
| 기획 메모(원본 note_ko) | 이렌의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_iren_3` | [last](#node-last) | `data/dialogues/favor_iren.json:13` |
| 2 | `favor_iren_2` | [second](#node-second) | `data/dialogues/favor_iren.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_iren.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_iren_3 "| n9
  S -->|" favor_iren_2 "| n4
  n0["first<br/>이렌이 조용히 다가와 당신의 짐 한쪽을 …"]
  n1(["first_0<br/>「보셨으면, 됐어요. 거기서부터예요.」 …"])
  class n1 fin
  n2(["first_1<br/>「같이 가요. 물은 제가 데울게요.」 이…"])
  class n2 fin
  n3(["first_2<br/>「…네. 그렇네요. 미안해요.」 이렌이 …"])
  class n3 fin
  n4["second<br/>이렌이 당신 앞에 앉아 두 손을 폅니다.…"]
  n5(["second_0<br/>이렌의 손은 차갑고, 끝이 조금 비칩니다…"])
  class n5 fin
  n6(["second_0_no<br/>이렌이 당신 얼굴을 살피다가 가만히 손을…"])
  class n6 fin
  n7(["second_1<br/>「저한테 하실 말은 아니에요. 그래도, …"])
  class n7 fin
  n8(["second_2<br/>「제 원장님도 그러셨어요.」 이렌이 미안…"])
  class n8 fin
  n9["last<br/>이렌이 흰 천을 개어 당신 앞에 내려놓습…"]
  n10(["last_0<br/>「네. 당신 몫까지 볼게요.」 이렌이 천…<br/>⚑iren_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「…고마워요. 추운 분이 계시면, 덮어 …<br/>⚑iren_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 못 본 척했어요. 맞아요."| n1
  n0 -->|"2. 돌아가서 살펴볼게요."| n2
  n0 -->|"3. 당신이 할 말은 아니죠."| n3
  n4 -->|"1. 성공: (그 손을 잡는다) 무거워할게요.  통찰 지혜 DC 13 "| n5
  n4 -.->|"1. 실패: (그 손을 잡는다) 무거워할게요."| n6
  n4 -->|"2. 그렇게 보였군요. 미안해요."| n7
  n4 -->|"3. 무거워한다고 달라질 건 없어요."| n8
  n9 -->|"1. 밤이 오면, 별을 봐요."| n10
  n9 -->|"2. (천을 돌려준다)"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_iren.json:27` · 화자 이렌

> 이렌이 조용히 다가와 당신의 짐 한쪽을 나눠 듭니다. 「힘드시죠. 요즘, 손이 많이 바쁘셨으니까.」 한동안 말이 없습니다. 「[sad]미안해요, 이런 말. 그런데 그 손이 지나간 자리에, 아파하는 분들이 계셨어요.[/sad] 저는 그런 걸 못 본 척하는 데 오래 있었거든요. 그래서 알아요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 못 본 척했어요. 맞아요. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 돌아가서 살펴볼게요. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 당신이 할 말은 아니죠. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_iren.json:66` · 화자 이렌 · **대화 끝**

> 「보셨으면, 됐어요. 거기서부터예요.」 이렌이 웃으며 짐을 조금 더 자기 쪽으로 옮깁니다.

### node first_1

`data/dialogues/favor_iren.json:74` · 화자 이렌 · **대화 끝**

> 「같이 가요. 물은 제가 데울게요.」 이렌의 숨이 고르게 이어집니다.

### node first_2

`data/dialogues/favor_iren.json:82` · 화자 이렌 · **대화 끝**

> 「…네. 그렇네요. 미안해요.」 이렌이 짐을 돌려주고 물러납니다. 끝까지 부드러운 목소리였습니다.

### node second

`data/dialogues/favor_iren.json:90` · 화자 이렌

> 이렌이 당신 앞에 앉아 두 손을 폅니다. 「여기, 이 손으로 일흔 분을 묶었어요. 저는 그때, 친절했어요. [slow]끝까지 친절했어요.[/slow]」 숨이 한 번 멎었다가 돌아옵니다. 「당신도 요즘 그래요. 하는 일은 무거운데, 얼굴이 가벼워요. 저는 그게 무서워요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그 손을 잡는다) 무거워할게요. | 🎲 통찰(지혜) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 그렇게 보였군요. 미안해요. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 무거워한다고 달라질 건 없어요. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_iren.json:132` · 화자 이렌 · **대화 끝**

> 이렌의 손은 차갑고, 끝이 조금 비칩니다. 그가 마주 쥡니다. 「네. 무거워야, 멈출 수 있어요.」

도착 효과: {"type": "favor", "who": "iren", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_iren.json:147` · 화자 이렌 · **대화 끝**

> 이렌이 당신 얼굴을 살피다가 가만히 손을 뺍니다. 「[whisper]…아직 가벼워요.[/whisper]」

### node second_1

`data/dialogues/favor_iren.json:155` · 화자 이렌 · **대화 끝**

> 「저한테 하실 말은 아니에요. 그래도, 들었어요.」 이렌이 담요를 당신 쪽으로 밀어 줍니다.

### node second_2

`data/dialogues/favor_iren.json:163` · 화자 이렌 · **대화 끝**

> 「제 원장님도 그러셨어요.」 이렌이 미안하다는 듯 웃습니다. 그 웃음이 더 멀게 느껴집니다.

### node last

`data/dialogues/favor_iren.json:171` · 화자 이렌

> 이렌이 흰 천을 개어 당신 앞에 내려놓습니다. 저녁의 집을 나올 때 벗은 천입니다. 「이걸 벗을 때, 다시는 그런 줄 옆에 서지 않겠다고 했어요. [sad]그런데 어느새, 또 서 있네요.[/sad] 미안해요. 저, 숨이 붙어 있는 동안은 다른 데 서 있을게요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밤이 오면, 별을 봐요. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | (천을 돌려준다) | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_iren.json:194` · 화자 이렌 · **대화 끝**

> 「네. 당신 몫까지 볼게요.」 이렌이 천천히 멀어집니다. 걸음마다 숨을 한 번씩, 일부러 쉬고 있습니다.

도착 효과: 깃발 켬: [`iren_walked_out`](../10_World_State_and_Flags/flags_ghij.md#iren_walked_out) / 파티 이탈: 이렌 콜

### node last_1

`data/dialogues/favor_iren.json:212` · 화자 이렌 · **대화 끝**

> 「…고마워요. 추운 분이 계시면, 덮어 드릴게요.」 이렌이 천을 받아 들고 고개를 숙입니다. 끝까지 원망하는 말은 하지 않습니다.

도착 효과: 깃발 켬: [`iren_walked_out`](../10_World_State_and_Flags/flags_ghij.md#iren_walked_out) / 파티 이탈: 이렌 콜

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「못 본 척했어요. 맞아요.」 | 변화 없음 |
| [first_1](#node-first_1) | first「돌아가서 살펴볼게요.」 | 변화 없음 |
| [first_2](#node-first_2) | first「당신이 할 말은 아니죠.」 | 변화 없음 |
| [second_0](#node-second_0) | second「(그 손을 잡는다) 무거워할게요.」(성공) | {"type": "favor", "who": "iren", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「(그 손을 잡는다) 무거워할게요.」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「그렇게 보였군요. 미안해요.」 | 변화 없음 |
| [second_2](#node-second_2) | second「무거워한다고 달라질 건 없어요.」 | 변화 없음 |
| [last_0](#node-last_0) | last「밤이 오면, 별을 봐요.」 | 깃발 켬: [`iren_walked_out`](../10_World_State_and_Flags/flags_ghij.md#iren_walked_out)<br>파티 이탈: 이렌 콜 |
| [last_1](#node-last_1) | last「(천을 돌려준다)」 | 깃발 켬: [`iren_walked_out`](../10_World_State_and_Flags/flags_ghij.md#iren_walked_out)<br>파티 이탈: 이렌 콜 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_walked_out`](../10_World_State_and_Flags/flags_ghij.md#iren_walked_out) | 에필로그 `iren/iren_walked` — 에필로그 장면<br>에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함) |
