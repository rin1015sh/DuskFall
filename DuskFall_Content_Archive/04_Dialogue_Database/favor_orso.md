# favor_orso — 오르소

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 / Orso |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_orso.json` |
| 기획 메모(원본 note_ko) | 오르소의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_orso_3` | [last](#node-last) | `data/dialogues/favor_orso.json:13` |
| 2 | `favor_orso_2` | [second](#node-second) | `data/dialogues/favor_orso.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_orso.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_orso_3 "| n9
  S -->|" favor_orso_2 "| n4
  n0["first<br/>오르소가 류트를 튕기며 따라옵니다. 「자…"]
  n1(["first_0<br/>「오, 후원자가 직접 결말을 고치시겠다?…"])
  class n1 fin
  n2(["first_1<br/>오르소는 손가락을 꼽다가 이름을 셋이나 …"])
  class n2 fin
  n3(["first_2<br/>「예, 손님! 환불은 안 됩니다!」 오르…"])
  class n3 fin
  n4["second<br/>오르소가 류트를 뒤집어 놓고 그 위에 팔…"]
  n5(["second_0<br/>「…들었어? 방금 들었지, 셋째 줄?」 …"])
  class n5 fin
  n6(["second_0_no<br/>「대사는 좋은데 박자가 안 맞아.」 오르…"])
  class n6 fin
  n7(["second_1<br/>「내 얘기로 넘기지 마. …뭐, 조금.」…"])
  class n7 fin
  n8(["second_2<br/>「그럼, 도둑이 제일 잘 알지. 뭘 훔치…"])
  class n8 fin
  n9["last<br/>오르소가 류트를 메고 서 있습니다. 무대…"]
  n10(["last_0<br/>오르소가 한참 줄을 고르다가, 노래 대신…<br/>⚑orso_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「됐어. 네 돈은 좀 무거워.」 오르소가…<br/>⚑orso_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 그 노래, 끝은 다르게 만들어 볼…"| n1
  n0 -->|"2. 누가 나갔는데?"| n2
  n0 -->|"3. 웃기지도 않는 노래는 집어치워."| n3
  n4 -->|"1. 성공: 네 말이 맞아. 갚을 건 갚자.  설득 매력 DC 13 "| n5
  n4 -.->|"1. 실패: 네 말이 맞아. 갚을 건 갚자."| n6
  n4 -->|"2. 너도 힘들었겠네."| n7
  n4 -->|"3. 도둑이 장사를 가르치네."| n8
  n9 -->|"1. 한 곡만 하고 가."| n10
  n9 -->|"2. 몫은 챙겨 가."| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_orso.json:27` · 화자 오르소

> 오르소가 류트를 튕기며 따라옵니다. 「[grin]자, 여러분! 오늘의 공연은 '우리 대장이 요즘 왜 이러나'입니다![/grin]」 한 소절을 치더니 줄을 손바닥으로 덮습니다. 「박수가 없네. …나도 웃자고 한 소린데 웃기질 않더라고. 객석이 자꾸 비어서.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 노래, 끝은 다르게 만들어 볼게. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 누가 나갔는데? | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 웃기지도 않는 노래는 집어치워. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_orso.json:66` · 화자 오르소 · **대화 끝**

> 「[smile]오, 후원자가 직접 결말을 고치시겠다?[/smile]」 오르소가 줄을 고릅니다. 셋째 줄은 여전히 반음 낮습니다. 「좋아, 거래 성립. 악보는 비워 둘게.」

### node first_1

`data/dialogues/favor_orso.json:74` · 화자 오르소 · **대화 끝**

> 오르소는 손가락을 꼽다가 이름을 셋이나 댑니다. 장난기가 하나도 없습니다. 「…내가 이름을 다 외우고 있더라. 나도 놀랐어.」

### node first_2

`data/dialogues/favor_orso.json:82` · 화자 오르소 · **대화 끝**

> 「[grin]예, 손님! 환불은 안 됩니다![/grin]」 오르소의 농담이 평소보다 훨씬 빠릅니다. 그날은 류트 소리가 들리지 않습니다.

### node second

`data/dialogues/favor_orso.json:90` · 화자 오르소

> 오르소가 류트를 뒤집어 놓고 그 위에 팔을 괴고 있습니다. 「장사 얘기 하나 할까. 나 열다섯 해 동안 굳은 사람들 주머니를 털었어. 그 손님들은 화를 안 내거든. 그래서 [slow]괜찮은 줄 알았어.[/slow] 근데 넌 화낼 수 있는 사람들한테 그러더라. 난 그거, 밑지는 장사로 보여.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네 말이 맞아. 갚을 건 갚자. | 🎲 설득(매력) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 너도 힘들었겠네. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 도둑이 장사를 가르치네. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_orso.json:132` · 화자 오르소 · **대화 끝**

> 「[proud]…들었어? 방금 들었지, 셋째 줄?[/proud]」 오르소가 류트를 바로 세웁니다. 「좋아. 외상 장부 하나 만들자. 우리 둘 이름으로.」

도착 효과: {"type": "favor", "who": "orso", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_orso.json:147` · 화자 오르소 · **대화 끝**

> 「대사는 좋은데 박자가 안 맞아.」 오르소가 류트를 메고 일어섭니다.

### node second_1

`data/dialogues/favor_orso.json:155` · 화자 오르소 · **대화 끝**

> 「내 얘기로 넘기지 마. …뭐, 조금.」 오르소가 목을 만집니다. 방울이 있던 자리입니다.

### node second_2

`data/dialogues/favor_orso.json:163` · 화자 오르소 · **대화 끝**

> 「그럼, 도둑이 제일 잘 알지. 뭘 훔치면 안 되는지.」 오르소는 웃지 않습니다.

### node last

`data/dialogues/favor_orso.json:171` · 화자 오르소

> 오르소가 류트를 메고 서 있습니다. 무대에 오르는 얼굴이 아닙니다. 농담도 없습니다. 「나 갈게.」 그러고는 어색한지 뒷머리를 긁습니다. 「[sad]마지막 공연은 멋지게 하려고 했는데, 할 말이 이것밖에 없네.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 한 곡만 하고 가. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 몫은 챙겨 가. | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_orso.json:194` · 화자 오르소 · **대화 끝**

> 오르소가 한참 줄을 고르다가, 노래 대신 셋째 줄 하나만 튕깁니다. 반음 낮은 소리가 길게 남습니다. 「…이게 오늘 치야.」 그는 그 소리가 다 사라지기 전에 떠납니다.

도착 효과: 깃발 켬: [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out) / 파티 이탈: 오르소 케인

### node last_1

`data/dialogues/favor_orso.json:212` · 화자 오르소 · **대화 끝**

> 「됐어. 네 돈은 좀 무거워.」 오르소가 빈손을 털어 보입니다. 그러고는 주머니에 손을 넣고 갑니다.

도착 효과: 깃발 켬: [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out) / 파티 이탈: 오르소 케인

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「그 노래, 끝은 다르게 만들어 볼게.」 | 변화 없음 |
| [first_1](#node-first_1) | first「누가 나갔는데?」 | 변화 없음 |
| [first_2](#node-first_2) | first「웃기지도 않는 노래는 집어치워.」 | 변화 없음 |
| [second_0](#node-second_0) | second「네 말이 맞아. 갚을 건 갚자.」(성공) | {"type": "favor", "who": "orso", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「네 말이 맞아. 갚을 건 갚자.」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「너도 힘들었겠네.」 | 변화 없음 |
| [second_2](#node-second_2) | second「도둑이 장사를 가르치네.」 | 변화 없음 |
| [last_0](#node-last_0) | last「한 곡만 하고 가.」 | 깃발 켬: [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out)<br>파티 이탈: 오르소 케인 |
| [last_1](#node-last_1) | last「몫은 챙겨 가.」 | 깃발 켬: [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out)<br>파티 이탈: 오르소 케인 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out) | 에필로그 `orso/orso_walked` — 에필로그 장면<br>에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함) |
