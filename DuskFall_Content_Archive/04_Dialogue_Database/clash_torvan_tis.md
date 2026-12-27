# clash_torvan_tis — 토르방과 티스

| 항목 | 내용 |
|---|---|
| 화자 | 토르방과 티스 / Torvan and Tis |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 10(조건 2, 판정 3) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 0/11 방문 |
| 원본 | `data/dialogues/clash_torvan_tis.json` |
| 기획 메모(원본 note_ko) | 동료의 갈등(w9_clash.py) — torvan_tis |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 40 | [동행: torvan] 그리고 [동행: tis] 그리고 꺼짐(`clash_torvan_tis_ok`) 그리고 꺼짐(`wait_clash_torvan_tis`) 그리고 [동료가 세 번 이상 본 표식: torvan_deceit] | `data/dialogues/clash_torvan_tis.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `clash_torvan_tis_2` | [last](#node-last) | `data/dialogues/clash_torvan_tis.json:13` |
| 2 | `clash_torvan_tis_1` | [again](#node-again) | `data/dialogues/clash_torvan_tis.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/clash_torvan_tis.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" clash_torvan_tis_2 "| n8
  S -->|" clash_torvan_tis_1 "| n5
  n0["greet<br/>토르방이 솥을 쾅 소리가 나게 내려놓습니…"]
  n1(["with_leaver<br/>토르방: 「…그래.」 토르방이 솥을 다시…<br/>⚑clash_torvan_tis_ok"])
  class n1 fin
  n2(["with_other<br/>토르방: 「…알았다.」 토르방이 국자를 …<br/>⚑clash_torvan_tis_1<br/>⚑wait_clash_torvan_tis"])
  class n2 fin
  n3(["ignored<br/>토르방: 「걱정은 걱정이고. 거짓말은 거…<br/>⚑clash_torvan_tis_1<br/>⚑wait_clash_torvan_tis"])
  class n3 fin
  n4(["calmed<br/>먼저 그릇을 내민 쪽은 티스입니다. 티스…<br/>⚑clash_torvan_tis_ok"])
  class n4 fin
  n5["again<br/>토르방: 「또다.」 토르방은 이번에는 솥…"]
  n6(["calmed2<br/>토르방: 「편하지. 문 닫는 것도 편했다…<br/>⚑clash_torvan_tis_ok"])
  class n6 fin
  n7(["warned<br/>토르방은 짐의 끈을 확인하고, 같은 끈을…<br/>⚑clash_torvan_tis_2<br/>⚑wait_clash_torvan_tis"])
  class n7 fin
  n8["last<br/>토르방의 짐이 벌써 싸여 있습니다. 솥은…"]
  n9(["stays<br/>토르방이 짐을 진 채로 가만히 서 있습니…<br/>⚑clash_torvan_tis_ok"])
  class n9 fin
  n10(["goes<br/>토르방: 「스튜는 소금 반만 넣어라.」 …<br/>⚑clash_torvan_tis_ok<br/>⚑torvan_walked_out<br/>－동료"])
  class n10 fin
  n0 -->|"1. 토르방이 맞아요. 다음엔 그냥 말…"| n1
  n0 -->|"2. 티스가 맞아요. 거짓말이 칼보다 …"| n2
  n0 -->|"3. 성공: 둘이 같은 걱정을 하면서 왜 싸워…  설득 매력 DC 13 "| n4
  n0 -.->|"3. 실패: 둘이 같은 걱정을 하면서 왜 싸워…"| n3
  n0 -->|"4. (끼어들지 않고 불을 뒤적인다)"| n3
  n5 -->|"1. …미안해요. 편해서 그랬어요."| n6
  n5 -->|"2. 필요하면 또 할 거예요. 미안하지…"| n7
  n5 -->|"3. (대답하지 않는다)"| n7
  n8 -->|"🔒1. 성공: 가지 말아요. 당신이 부르는 소리…  설득 매력 DC 16 "| n9
  n8 -.->|"🔒1. 실패: 가지 말아요. 당신이 부르는 소리…"| n10
  n8 -->|"🔒2. 성공: 가지 말아요. 당신이 부르는 소리…  설득 매력 DC 10 "| n9
  n8 -.->|"🔒2. 실패: 가지 말아요. 당신이 부르는 소리…"| n10
  n8 -->|"3. …못 잡겠네요. 조심히 가요."| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/clash_torvan_tis.json:38` · 화자 토르방과 티스

> 토르방이 솥을 쾅 소리가 나게 내려놓습니다. 아무래도 단단히 화가 난 것 같습니다. 토르방: 「[angry]어제 그 사람한테 한 말. [b]거짓말[/b]이었지.[/angry]」 티스는 대수롭지 않다는 듯 동전을 튕깁니다. 티스: 「[grin]그 거짓말 덕에 아무도 안 죽었잖아요, 아저씨. 남는 장사 아니에요?[/grin]」 토르방은 웃지 않습니다. 토르방: 「[stern]나도 그런 말 들으면서 문을 닫았다. 열다섯 해 전에.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 토르방이 맞아요. 다음엔 그냥 말할게요. | — | → [with_leaver](#node-with_leaver) | 구현 완료 — 엔진 실행 | `45` |
| 2 | 티스가 맞아요. 거짓말이 칼보다 싸요. | — | → [with_other](#node-with_other) | 구현 완료 — 엔진 실행 | `53` |
| 3 | 둘이 같은 걱정을 하면서 왜 싸워요. 사람 다칠까 봐 그러는 거잖아요. | 🎲 설득(매력) DC 13 | 성공 → [calmed](#node-calmed)<br>실패 → [ignored](#node-ignored) | 구현 완료 — 엔진 실행 | `61` |
| 4 | (끼어들지 않고 불을 뒤적인다) | — | → [ignored](#node-ignored)<br>대답(도착 글 대신): 당신이 불만 뒤적이자, 토르방이 당신을 한 번 보고 먼저 일어납니다. 토르방: 「[stern]너도 할 말이 없나 보군. …됐다. 거짓말은 거짓말이다.[/stern]」 티스는 어깨를 으쓱하고 제 그릇을 챙깁니다. 결국 둘은 불의 양쪽 끝으로 가서 따로 앉습니다. | 구현 완료 — 엔진 실행 | `75` |

### node with_leaver

`data/dialogues/clash_torvan_tis.json:84` · 화자 토르방과 티스 · **대화 끝**

> 토르방: 「…그래.」 토르방이 솥을 다시 불에 겁니다. 이번에는 큰 소리가 나지 않습니다. 토르방: 「짜면 말해라. 그것도 거짓말하지 말고.」

도착 효과: 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok)

### node with_other

`data/dialogues/clash_torvan_tis.json:98` · 화자 토르방과 티스 · **대화 끝**

> 토르방: 「[sad]…알았다.[/sad]」 토르방이 국자를 당신 쪽에 놓고 물러납니다. 티스는 동전을 손에 쥔 채 튕기지 않습니다. 편을 들어 줬는데도 이긴 사람의 얼굴이 아닙니다.

도착 효과: 깃발 켬: [`clash_torvan_tis_1`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_1) / 깃발 켬: [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis)

### node ignored

`data/dialogues/clash_torvan_tis.json:116` · 화자 토르방과 티스 · **대화 끝**

> 토르방: 「걱정은 걱정이고. 거짓말은 거짓말이다.」 토르방이 먼저 일어나고, 티스는 어깨를 으쓱하더니 제 그릇을 챙깁니다. 결국 둘은 불의 양쪽 끝으로 가서 따로 앉습니다.

도착 효과: 깃발 켬: [`clash_torvan_tis_1`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_1) / 깃발 켬: [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis)

### node calmed

`data/dialogues/clash_torvan_tis.json:134` · 화자 토르방과 티스 · **대화 끝**

> 먼저 그릇을 내민 쪽은 티스입니다. 티스: 「[smile]…아저씨 거짓말 못 하는 거, 그거 재능이에요. 비싼 재능. 부러워서 그래요, 됐죠?[/smile]」 토르방이 말없이 그 그릇에 국을 떠 줍니다. 토르방: 「[smile]…네 거짓말도 쓸 데가 있더라. 세 번에 한 번쯤.[/smile]」

도착 효과: 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok) / 경험치 +100(맵별 배율 적용)

### node again

`data/dialogues/clash_torvan_tis.json:152` · 화자 토르방과 티스

> 토르방: 「[angry]또다.[/angry]」 토르방은 이번에는 솥을 살살 내려놓고 목소리도 높이지 않습니다. 저번보다 더 화가 난 것이 분명합니다. 토르방: 「[stern]두 번은 참는다. 문지기는 두 번까지 부르거든. 누구냐, 하고. [slow]세 번째는 안 부른다.[/slow][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …미안해요. 편해서 그랬어요. | — | → [calmed2](#node-calmed2) | 구현 완료 — 엔진 실행 | `159` |
| 2 | 필요하면 또 할 거예요. 미안하지만. | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `168` |
| 3 | (대답하지 않는다) | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `176` |

### node calmed2

`data/dialogues/clash_torvan_tis.json:186` · 화자 토르방과 티스 · **대화 끝**

> 토르방: 「[sad]편하지. 문 닫는 것도 편했다.[/sad]」 토르방이 당신의 어깨를 툭 한 번 칩니다. 토르방: 「됐다. 말했으면 됐어.」

도착 효과: 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok) / 경험치 +100(맵별 배율 적용)

### node warned

`data/dialogues/clash_torvan_tis.json:204` · 화자 토르방과 티스 · **대화 끝**

> 토르방은 짐의 끈을 확인하고, 같은 끈을 한 번 더 확인합니다. 토르방: 「[b]두 번[/b]이다.」

도착 효과: 깃발 켬: [`clash_torvan_tis_2`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_2) / 깃발 켬: [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis)

### node last

`data/dialogues/clash_torvan_tis.json:222` · 화자 토르방과 티스

> 토르방의 짐이 벌써 싸여 있습니다. 솥은 깨끗이 닦아서 엎어 놓았습니다. 토르방: 「[stern]셋째는 안 부른다고 했지.[/stern]」 불가에 있던 티스가 일어섭니다. 이번에는 티스도 웃지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 가지 말아요. 당신이 부르는 소리가 있어야 우리가 멈춰요. | [동료 반감 −3 이하: torvan]<br>🎲 설득(매력) DC 16 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 토르방: 「[tired]불렀다. [b]두 번.[/b] 너희는 안 멈췄고. 세 번 부른다고 멈추겠나.[/tired]」 토르방이 짐을 지고 걸음을 옮깁니다. 토르방: 「[sad]스튜는 소금 반만 넣어라.[/sad]」 여기에는 문이 없습니다. 그런데도 토르방은 나가면서 뒤로 손을 뻗어 문을 닫는 시늉을 합니다. | 구현 완료 — 엔진 실행 | `229` |
| 2 | 가지 말아요. 당신이 부르는 소리가 있어야 우리가 멈춰요. | 꺼짐([동료 반감 −3 이하: torvan])<br>🎲 설득(매력) DC 10 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 토르방: 「[tired]이제 너희끼리 불러라. 할 줄 알잖나. …난 더 부를 목이 없다.[/tired]」 토르방이 짐을 지고 걸음을 옮깁니다. 토르방: 「[sad]스튜는 소금 반만 넣어라.[/sad]」 여기에는 문이 없습니다. 그런데도 토르방은 나가면서 뒤로 손을 뻗어 문을 닫는 시늉을 합니다. | 구현 완료 — 엔진 실행 | `246` |
| 3 | …못 잡겠네요. 조심히 가요. | — | → [goes](#node-goes) | 구현 완료 — 엔진 실행 | `263` |

### node stays

`data/dialogues/clash_torvan_tis.json:273` · 화자 토르방과 티스 · **대화 끝**

> 토르방이 짐을 진 채로 가만히 서 있습니다. 토르방: 「…끈이 풀렸군.」 당신이 보기에 끈은 멀쩡합니다. 그래도 토르방은 짐을 내려놓고, 티스는 조용히 솥을 다시 겁니다.

도착 효과: 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok)

### node goes

`data/dialogues/clash_torvan_tis.json:287` · 화자 토르방과 티스 · **대화 끝**

> 토르방: 「[sad]스튜는 소금 반만 넣어라.[/sad]」 여기에는 문이 없습니다. 그런데도 토르방은 나가면서 뒤로 손을 뻗어 문을 닫는 시늉을 합니다.

도착 효과: 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok) / 깃발 켬: [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out) / 파티 이탈: 토르방 하르크

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [with_leaver](#node-with_leaver) | greet「토르방이 맞아요. 다음엔 그냥 말할게요.」 | 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok) |
| [with_other](#node-with_other) | greet「티스가 맞아요. 거짓말이 칼보다 싸요.」 | 깃발 켬: [`clash_torvan_tis_1`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_1)<br>깃발 켬: [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis) |
| [ignored](#node-ignored) | greet「둘이 같은 걱정을 하면서 왜 싸워요. 사람 다칠…」(실패) | 깃발 켬: [`clash_torvan_tis_1`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_1)<br>깃발 켬: [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis) |
| [calmed](#node-calmed) | greet「둘이 같은 걱정을 하면서 왜 싸워요. 사람 다칠…」(성공) | 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok)<br>경험치 +100(맵별 배율 적용) |
| [calmed2](#node-calmed2) | again「…미안해요. 편해서 그랬어요.」 | 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok)<br>경험치 +100(맵별 배율 적용) |
| [warned](#node-warned) | again「필요하면 또 할 거예요. 미안하지만.」 | 깃발 켬: [`clash_torvan_tis_2`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_2)<br>깃발 켬: [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis) |
| [stays](#node-stays) | last「가지 말아요. 당신이 부르는 소리가 있어야 우리…」(성공) | 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok) |
| [goes](#node-goes) | last「가지 말아요. 당신이 부르는 소리가 있어야 우리…」(실패) | 깃발 켬: [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok)<br>깃발 켬: [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out)<br>파티 이탈: 토르방 하르크 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`clash_torvan_tis_ok`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_ok) | 이 대화 안에서만 쓰임 |
| [`clash_torvan_tis_1`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_1) | 이 대화 안에서만 쓰임 |
| [`wait_clash_torvan_tis`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_torvan_tis) | 이 대화 안에서만 쓰임 |
| [`clash_torvan_tis_2`](../10_World_State_and_Flags/flags_abc.md#clash_torvan_tis_2) | 이 대화 안에서만 쓰임 |
| [`torvan_walked_out`](../10_World_State_and_Flags/flags_stuv.md#torvan_walked_out) | 에필로그 `torvan/torvan_walked` — 에필로그 장면<br>에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |
