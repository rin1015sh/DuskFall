# favor_isern — 이세른

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 / Isern |
| 인물 | — (장소·장면 대화) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 8(조건 0, 판정 1) · 끝 9 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 0/12 방문 |
| 원본 | `data/dialogues/favor_isern.json` |
| 기획 메모(원본 note_ko) | 이세른의 호감도가 바닥에 닿을 때(−20 · −40 · −50) — scripts/rules/favor.gd가 연다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 호감도가 바닥나거나 돌아설 때 | 조건 없음(항상) | `scripts/rules/favor.gd` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `favor_isern_3` | [last](#node-last) | `data/dialogues/favor_isern.json:13` |
| 2 | `favor_isern_2` | [second](#node-second) | `data/dialogues/favor_isern.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [first](#node-first) | `data/dialogues/favor_isern.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" favor_isern_3 "| n9
  S -->|" favor_isern_2 "| n4
  n0["first<br/>이세른이 수첩을 펴 든 채 당신을 불러 …"]
  n1(["first_0<br/>이세른이 놀란 얼굴로 수첩을 건넵니다. …"])
  class n1 fin
  n2(["first_1<br/>「그 단서는 적어 둘게요.」 이세른이 여…"])
  class n2 fin
  n3(["first_2<br/>이세른이 수첩을 덮습니다. 「맞아요. 별…"])
  class n3 fin
  n4["second<br/>이세른의 수첩이 다시 나와 있습니다. 이…"]
  n5(["second_0<br/>이세른이 한참 만에 고개를 끄덕입니다. …"])
  class n5 fin
  n6(["second_0_no<br/>「좋은 문장이에요. 증명은 없지만요.」 …"])
  class n6 fin
  n7(["second_1<br/>「사과는 값이 아니라 방향이에요. 다음 …"])
  class n7 fin
  n8(["second_2<br/>「그랬죠. 정확한 지적이에요.」 이세른의…"])
  class n8 fin
  n9["last<br/>이세른이 짐을 정리해 두었습니다. 편지지…"]
  n10(["last_0<br/>이세른이 망설이다 수첩을 내밀지만, 마지…<br/>⚑isern_walked_out<br/>－동료"])
  class n10 fin
  n11(["last_1<br/>「…네. 첫 줄에 쓸게요.」 이세른이 편…<br/>⚑isern_walked_out<br/>－동료"])
  class n11 fin
  n0 -->|"1. 보여 주세요. 어디가 틀렸는지 볼…"| n1
  n0 -->|"2. 그때 아는 것만으로 고른 거예요."| n2
  n0 -->|"3. 사람은 별이 아니에요. 적지 말아…"| n3
  n4 -->|"1. 성공: 내가 어긋나면 고쳐 줘요. 나도 …  통찰 지능 DC 13 "| n5
  n4 -.->|"1. 실패: 내가 어긋나면 고쳐 줘요. 나도 …"| n6
  n4 -->|"2. 흔들린 거 알아요. 미안해요."| n7
  n4 -->|"3. 나를 기준으로 삼으라고 한 적 없…"| n8
  n9 -->|"1. 그 수첩, 저한테 주고 가요. 읽…"| n10
  n9 -->|"2. 마렌에게 안부 전해요."| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node first

`data/dialogues/favor_isern.json:27` · 화자 이세른

> 이세른이 수첩을 펴 든 채 당신을 불러 세웁니다. 「당신의 판단을 기록해 두고 있었어요. 정확히는, 어긋난 판단을요. 처음에는 오차라고 생각했는데 [stern]오차는 양쪽으로 흩어지거든요. 이건 한쪽으로만 가요.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 보여 주세요. 어디가 틀렸는지 볼게요. | — | → [first_0](#node-first_0) | 구현 완료 — 엔진 실행 | `34` |
| 2 | 그때 아는 것만으로 고른 거예요. | — | → [first_1](#node-first_1) | 구현 완료 — 엔진 실행 | `44` |
| 3 | 사람은 별이 아니에요. 적지 말아요. | — | → [first_2](#node-first_2) | 구현 완료 — 엔진 실행 | `54` |

### node first_0

`data/dialogues/favor_isern.json:66` · 화자 이세른 · **대화 끝**

> 이세른이 놀란 얼굴로 수첩을 건넵니다. 줄마다 날짜와 시각이 있습니다. 「…보여 달라고 한 사람은 당신이 처음이에요. 보통은 수첩을 빼앗거든요.」

### node first_1

`data/dialogues/favor_isern.json:74` · 화자 이세른 · **대화 끝**

> 「그 단서는 적어 둘게요.」 이세른이 여백에 한 줄을 더합니다. 「다만 정확히 하자면, 모른다는 것도 알고 있었어요.」

### node first_2

`data/dialogues/favor_isern.json:82` · 화자 이세른 · **대화 끝**

> 이세른이 수첩을 덮습니다. 「맞아요. 별은 적어 두면 돌아오는데.」 그 뒤로 수첩은 보이지 않습니다. 적기를 멈췄는지는 알 수 없습니다.

### node second

`data/dialogues/favor_isern.json:90` · 화자 이세른

> 이세른의 수첩이 다시 나와 있습니다. 이번에는 펴지 않습니다. 「내가 셈을 지운 사람이라는 건 당신도 알 거예요. 무엇을 지웠는지 모르니까, 옆에 있는 사람을 기준점으로 삼을 수밖에 없어요. [slow]그런데 기준점이 움직이고 있어요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 내가 어긋나면 고쳐 줘요. 나도 당신을 고칠게요. | 🎲 통찰(지능) DC 13 | 성공 → [second_0](#node-second_0)<br>실패 → [second_0_no](#node-second_0_no) | 확인 필요 — 엔진 실행 | `97` |
| 2 | 흔들린 거 알아요. 미안해요. | — | → [second_1](#node-second_1) | 확인 필요 — 엔진 실행 | `110` |
| 3 | 나를 기준으로 삼으라고 한 적 없어요. | — | → [second_2](#node-second_2) | 확인 필요 — 엔진 실행 | `120` |

### node second_0

`data/dialogues/favor_isern.json:132` · 화자 이세른 · **대화 끝**

> 이세른이 한참 만에 고개를 끄덕입니다. 「두 점이 서로를 재면, 적어도 거리는 알 수 있죠.」 그러고는 수첩의 새 장을 폅니다. 첫 줄에 날짜만 적고, 나머지는 비워 둡니다.

도착 효과: {"type": "favor", "who": "isern", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 10}"}

### node second_0_no

`data/dialogues/favor_isern.json:147` · 화자 이세른 · **대화 끝**

> 「좋은 문장이에요. 증명은 없지만요.」 이세른이 수첩을 품에 넣습니다.

### node second_1

`data/dialogues/favor_isern.json:155` · 화자 이세른 · **대화 끝**

> 「사과는 값이 아니라 방향이에요. 다음 관측까지 기다려 볼게요.」

### node second_2

`data/dialogues/favor_isern.json:163` · 화자 이세른 · **대화 끝**

> 「그랬죠. 정확한 지적이에요.」 이세른의 문장은 흠잡을 데가 없습니다.

### node last

`data/dialogues/favor_isern.json:171` · 화자 이세른

> 이세른이 짐을 정리해 두었습니다. 편지지 묶음이 맨 위에 있습니다. 「결론이 나왔어요. 내가 예전에 어떤 사람이었는지는 몰라도, 당신 곁에 계속 있으면 [drop]그 사람이 될 것 같아요.[/drop] 그건 피하고 싶어요. 근거는 이 수첩 한 권이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 수첩, 저한테 주고 가요. 읽을게요. | — | → [last_0](#node-last_0) | 확인 필요 — 엔진 실행 | `178` |
| 2 | 마렌에게 안부 전해요. | — | → [last_1](#node-last_1) | 확인 필요 — 엔진 실행 | `185` |

### node last_0

`data/dialogues/favor_isern.json:194` · 화자 이세른 · **대화 끝**

> 이세른이 망설이다 수첩을 내밀지만, 마지막 장은 찢어서 가져갑니다. 「거기에는 맞은 것도 몇 개 있어요. 그건 내가 가질게요.」

도착 효과: 깃발 켬: [`isern_walked_out`](../10_World_State_and_Flags/flags_ghij.md#isern_walked_out) / 파티 이탈: 이세른 몰라스

### node last_1

`data/dialogues/favor_isern.json:212` · 화자 이세른 · **대화 끝**

> 「…네. 첫 줄에 쓸게요.」 이세른이 편지지를 품에 안고 걸어갑니다. 한 번 멈춰 서서 무언가를 고쳐 적고, 다시 걷습니다.

도착 효과: 깃발 켬: [`isern_walked_out`](../10_World_State_and_Flags/flags_ghij.md#isern_walked_out) / 파티 이탈: 이세른 몰라스

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [first_0](#node-first_0) | first「보여 주세요. 어디가 틀렸는지 볼게요.」 | 변화 없음 |
| [first_1](#node-first_1) | first「그때 아는 것만으로 고른 거예요.」 | 변화 없음 |
| [first_2](#node-first_2) | first「사람은 별이 아니에요. 적지 말아요.」 | 변화 없음 |
| [second_0](#node-second_0) | second「내가 어긋나면 고쳐 줘요. 나도 당신을 고칠게요…」(성공) | {"type": "favor", "who": "isern", "add": 10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 10}"} |
| [second_0_no](#node-second_0_no) | second「내가 어긋나면 고쳐 줘요. 나도 당신을 고칠게요…」(실패) | 변화 없음 |
| [second_1](#node-second_1) | second「흔들린 거 알아요. 미안해요.」 | 변화 없음 |
| [second_2](#node-second_2) | second「나를 기준으로 삼으라고 한 적 없어요.」 | 변화 없음 |
| [last_0](#node-last_0) | last「그 수첩, 저한테 주고 가요. 읽을게요.」 | 깃발 켬: [`isern_walked_out`](../10_World_State_and_Flags/flags_ghij.md#isern_walked_out)<br>파티 이탈: 이세른 몰라스 |
| [last_1](#node-last_1) | last「마렌에게 안부 전해요.」 | 깃발 켬: [`isern_walked_out`](../10_World_State_and_Flags/flags_ghij.md#isern_walked_out)<br>파티 이탈: 이세른 몰라스 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_walked_out`](../10_World_State_and_Flags/flags_ghij.md#isern_walked_out) | 에필로그 `isern/isern_walked` — 에필로그 장면<br>에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
