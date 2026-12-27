# clash_orso_iren — 오르소와 이렌

| 항목 | 내용 |
|---|---|
| 화자 | 오르소와 이렌 / Orso and Iren |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 10(조건 2, 판정 3) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 0/11 방문 |
| 원본 | `data/dialogues/clash_orso_iren.json` |
| 기획 메모(원본 note_ko) | 동료의 갈등(w9_clash.py) — orso_iren |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 40 | [동행: orso] 그리고 [동행: iren] 그리고 꺼짐(`clash_orso_iren_ok`) 그리고 꺼짐(`wait_clash_orso_iren`) 그리고 `act2_started` | `data/dialogues/clash_orso_iren.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `clash_orso_iren_2` | [last](#node-last) | `data/dialogues/clash_orso_iren.json:13` |
| 2 | `clash_orso_iren_1` | [again](#node-again) | `data/dialogues/clash_orso_iren.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/clash_orso_iren.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" clash_orso_iren_2 "| n8
  S -->|" clash_orso_iren_1 "| n5
  n0["greet<br/>오르소가 줄을 퉁기는데 셋째 줄이 오늘따…"]
  n1(["with_leaver<br/>이렌이 조심스럽게 입을 엽니다. 이렌: …<br/>⚑clash_orso_iren_ok"])
  class n1 fin
  n2(["with_other<br/>오르소가 활짝 웃습니다. 손님한테 물건 …<br/>⚑clash_orso_iren_1<br/>⚑wait_clash_orso_iren"])
  class n2 fin
  n3(["ignored<br/>오르소는 말없이 류트를 자루에 넣습니다.…<br/>⚑clash_orso_iren_1<br/>⚑wait_clash_orso_iren"])
  class n3 fin
  n4(["calmed<br/>이렌이 종이를 펴고 펜을 쥡니다. 그러고…<br/>⚑clash_orso_iren_ok"])
  class n4 fin
  n5["again<br/>오르소가 오늘은 불가에 와서 앉지 않습니…"]
  n6(["calmed2<br/>오르소가 갈까 말까 하다가 엉거주춤 앉습…<br/>⚑clash_orso_iren_ok"])
  class n6 fin
  n7(["warned<br/>오르소: 「그래, 그럴 줄 알았어.」 오…<br/>⚑clash_orso_iren_2<br/>⚑wait_clash_orso_iren"])
  class n7 fin
  n8["last<br/>오르소의 자리가 비어 있고 류트 자루만 …"]
  n9(["stays<br/>덤불 속에서 셋째 줄이 한 번 울립니다.…<br/>⚑clash_orso_iren_ok"])
  class n9 fin
  n10(["goes<br/>류트는 어느새 오르소의 품에 안겨 있습니…<br/>⚑clash_orso_iren_ok<br/>⚑orso_walked_out<br/>－동료"])
  class n10 fin
  n0 -->|"1. 오르소 말이 맞아요. 남은 사람도…"| n1
  n0 -->|"2. 이렌은 몰랐어요. 이렌도 남겨진 …"| n2
  n0 -->|"3. 성공: 그럼 칸을 만들어요. 남은 사람,…  설득 매력 DC 13 "| n4
  n0 -.->|"3. 실패: 그럼 칸을 만들어요. 남은 사람,…"| n3
  n0 -->|"4. (끼어들지 않는다)"| n3
  n5 -->|"1. 너희 엄마 얘기, 내가 들을게. …"| n6
  n5 -->|"2. 그건 둘이 풀어."| n7
  n5 -->|"3. (불만 뒤적인다)"| n7
  n8 -->|"🔒1. 성공: 화난 거 알아. 셋째 줄 한 번만…  설득 매력 DC 16 "| n9
  n8 -.->|"🔒1. 실패: 화난 거 알아. 셋째 줄 한 번만…"| n10
  n8 -->|"🔒2. 성공: 셋째 줄, 이렌이 고쳐 놨어. 한…  설득 매력 DC 10 "| n9
  n8 -.->|"🔒2. 실패: 셋째 줄, 이렌이 고쳐 놨어. 한…"| n10
  n8 -->|"3. (류트를 던져 준다) 가."| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/clash_orso_iren.json:38` · 화자 오르소와 이렌

> 오르소가 줄을 퉁기는데 셋째 줄이 오늘따라 더 낮게 울립니다. 오르소: 「어이, 흰 천 손님. 우리 엄마는 열다섯 해째 길 한복판에 서 계셔. 너희 집에선 그걸 '쉰다'고 부르더라? [shake]그럼 두고 온 놈은 뭐라고 불러 주나?[/shake]」 이렌은 바로 대답하지 못하고 숨부터 고릅니다. 이렌: 「[sad]…저희는 떠나는 분만 적었어요. 남은 분을 적는 칸은, 없었어요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오르소 말이 맞아요. 남은 사람도 사람이에요. | — | → [with_leaver](#node-with_leaver) | 구현 완료 — 엔진 실행 | `38` |
| 2 | 이렌은 몰랐어요. 이렌도 남겨진 사람이고요. | — | → [with_other](#node-with_other) | 구현 완료 — 엔진 실행 | `38` |
| 3 | 그럼 칸을 만들어요. 남은 사람, 오르소부터. | 🎲 설득(매력) DC 13 | 성공 → [calmed](#node-calmed)<br>실패 → [ignored](#node-ignored)<br>실패 대답: 이렌이 얼른 종이를 꺼내는데, 오르소가 손바닥으로 그 종이를 덮어 버립니다. 오르소: 「[angry]칸? 우리 엄마를 너희 장부에 올리라고? 됐어, 거기 올라간 사람치고 돌아온 사람이 없더라.[/angry]」 오르소는 류트를 자루에 넣고 요란하게 끈을 묶습니다. 이렌은 숨을 멈춘 채 그 끈만 보고 있습니다. | 구현 완료 — 엔진 실행 | `38` |
| 4 | (끼어들지 않는다) | — | → [ignored](#node-ignored) | 구현 완료 — 엔진 실행 | `38` |

### node with_leaver

`data/dialogues/clash_orso_iren.json:39` · 화자 오르소와 이렌 · **대화 끝**

> 이렌이 조심스럽게 입을 엽니다. 이렌: 「[wary]…어머님 성함을, 여쭤봐도 될까요?[/wary]」 오르소는 대답 대신 줄만 퉁깁니다. 그런데 듣고 있자니, 그 소리가 어느새 노래가 되어 있습니다.

도착 효과: 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok)

### node with_other

`data/dialogues/clash_orso_iren.json:53` · 화자 오르소와 이렌 · **대화 끝**

> 오르소가 활짝 웃습니다. 손님한테 물건 팔 때 짓는 웃음입니다. 오르소: 「[grin]그럼, 그럼! 다들 몰랐대. 나도 상자에 뭐가 들었는지 몰랐고. 몰랐다는 놈들끼리 합창이나 할까?[/grin]」

도착 효과: 깃발 켬: [`clash_orso_iren_1`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_1) / 깃발 켬: [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren)

### node ignored

`data/dialogues/clash_orso_iren.json:71` · 화자 오르소와 이렌 · **대화 끝**

> 오르소는 말없이 류트를 자루에 넣습니다. 끈 묶는 소리가 유난히 큽니다. 이렌은 숨을 멈춘 채 그 끈만 보고 있습니다.

도착 효과: 깃발 켬: [`clash_orso_iren_1`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_1) / 깃발 켬: [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren)

### node calmed

`data/dialogues/clash_orso_iren.json:89` · 화자 오르소와 이렌 · **대화 끝**

> 이렌이 종이를 펴고 펜을 쥡니다. 그러고는 재촉하지 않고 기다립니다. 오르소: 「…성은 케인. 이름은 내가 부를 테니까 쓰지 말고 들어. 공짜야, 오늘은.」 오르소가 어머니의 이름을 노래로 부릅니다. 늘 낮던 셋째 줄이 이번에는 맞습니다.

도착 효과: 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok) / 경험치 +100(맵별 배율 적용)

### node again

`data/dialogues/clash_orso_iren.json:107` · 화자 오르소와 이렌

> 오르소가 오늘은 불가에 와서 앉지 않습니다. 오르소: 「[stern]저 천 쓴 친구 옆에선 노래가 안 나와. 나 도망 잘 치는 거 알지? 이번엔 특별히 예고편까지 해 주는 거야. 다음엔 자리가 비어 있을 거다.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 너희 엄마 얘기, 내가 들을게. 끝까지. | — | → [calmed2](#node-calmed2) | 구현 완료 — 엔진 실행 | `114` |
| 2 | 그건 둘이 풀어. | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `122` |
| 3 | (불만 뒤적인다) | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `130` |

### node calmed2

`data/dialogues/clash_orso_iren.json:140` · 화자 오르소와 이렌 · **대화 끝**

> 오르소가 갈까 말까 하다가 엉거주춤 앉습니다. 오르소: 「…그거 긴데. 노래로 하면 짧고. 어느 쪽?」 결국 당신은 그날 밤 이야기도 듣고 노래도 듣습니다.

도착 효과: 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok) / 경험치 +100(맵별 배율 적용)

### node warned

`data/dialogues/clash_orso_iren.json:158` · 화자 오르소와 이렌 · **대화 끝**

> 오르소: 「[tired]그래, 그럴 줄 알았어.[/tired]」 오르소는 손님에게 보여 주는 그 웃음조차 꺼내지 않습니다.

도착 효과: 깃발 켬: [`clash_orso_iren_2`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_2) / 깃발 켬: [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren)

### node last

`data/dialogues/clash_orso_iren.json:176` · 화자 오르소와 이렌

> 오르소의 자리가 비어 있고 류트 자루만 남아 있습니다. 그때 덤불 뒤에서 목소리가 들립니다. 오르소: 「[surprise]…빌어먹을, 류트를 두고 갈 수가 있어야지. 못 본 걸로 해, 응?[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 화난 거 알아. 셋째 줄 한 번만 쳐 보고 가. 이렌이 고쳐 놨어. | [동료 반감 −3 이하: orso]<br>🎲 설득(매력) DC 16 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 덤불에서 손 하나가 나와 류트 자루를 끌고 들어갑니다. 줄은 울리지 않습니다. 오르소: 「[angry]화난 거 알면, 그날 알았어야지. 줄 하나 고쳤다고 퉁치는 거래는 안 해. 진짜로 간다고 했잖아.[/angry]」 노래가 어둠 속으로 멀어집니다. 끝까지 반음이 낮습니다. | 구현 완료 — 엔진 실행 | `183` |
| 2 | 셋째 줄, 이렌이 고쳐 놨어. 한 번만 쳐 봐. | 꺼짐([동료 반감 −3 이하: orso])<br>🎲 설득(매력) DC 10 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 덤불에서 손 하나가 나와 류트 자루를 끌고 들어갑니다. 한동안 기다려 봐도 줄은 울리지 않습니다. 오르소: 「[sad]…안 쳐. 쳤다가 맞으면 못 가잖아. 진짜로 간다고 했지, 나.[/sad]」 노래가 어둠 속으로 멀어집니다. [fade]끝까지 반음이 낮습니다.[/fade] | 구현 완료 — 엔진 실행 | `200` |
| 3 | (류트를 던져 준다) 가. | — | → [goes](#node-goes) | 구현 완료 — 엔진 실행 | `217` |

### node stays

`data/dialogues/clash_orso_iren.json:227` · 화자 오르소와 이렌 · **대화 끝**

> 덤불 속에서 셋째 줄이 한 번 울립니다. 정말로 음이 맞습니다. 그러고는 덤불이 조용해집니다. 오르소: 「…누가 고쳐 놓으면 도망간다고 했는데.」 잠시 뒤 오르소가 머리에 잎을 붙인 채 걸어 나옵니다. 오르소: 「[smile]늙었나 봐.[/smile]」

도착 효과: 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok)

### node goes

`data/dialogues/clash_orso_iren.json:241` · 화자 오르소와 이렌 · **대화 끝**

> 류트는 어느새 오르소의 품에 안겨 있습니다. 그런데 줄은 한 번도 퉁기지 않습니다. 오르소: 「[sad]거 봐, 진짜로 간다고 했지.[/sad]」 어둠 속으로 노래가 멀어집니다. [fade]끝까지 반음이 낮습니다.[/fade]

도착 효과: 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok) / 깃발 켬: [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out) / 파티 이탈: 오르소 케인

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [with_leaver](#node-with_leaver) | greet「오르소 말이 맞아요. 남은 사람도 사람이에요.」 | 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok) |
| [with_other](#node-with_other) | greet「이렌은 몰랐어요. 이렌도 남겨진 사람이고요.」 | 깃발 켬: [`clash_orso_iren_1`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_1)<br>깃발 켬: [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren) |
| [ignored](#node-ignored) | greet「그럼 칸을 만들어요. 남은 사람, 오르소부터.」(실패) | 깃발 켬: [`clash_orso_iren_1`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_1)<br>깃발 켬: [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren) |
| [calmed](#node-calmed) | greet「그럼 칸을 만들어요. 남은 사람, 오르소부터.」(성공) | 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok)<br>경험치 +100(맵별 배율 적용) |
| [calmed2](#node-calmed2) | again「너희 엄마 얘기, 내가 들을게. 끝까지.」 | 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok)<br>경험치 +100(맵별 배율 적용) |
| [warned](#node-warned) | again「그건 둘이 풀어.」 | 깃발 켬: [`clash_orso_iren_2`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_2)<br>깃발 켬: [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren) |
| [stays](#node-stays) | last「화난 거 알아. 셋째 줄 한 번만 쳐 보고 가.…」(성공) | 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok) |
| [goes](#node-goes) | last「화난 거 알아. 셋째 줄 한 번만 쳐 보고 가.…」(실패) | 깃발 켬: [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok)<br>깃발 켬: [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out)<br>파티 이탈: 오르소 케인 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`clash_orso_iren_ok`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_ok) | 이 대화 안에서만 쓰임 |
| [`clash_orso_iren_1`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_1) | 이 대화 안에서만 쓰임 |
| [`wait_clash_orso_iren`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_orso_iren) | 이 대화 안에서만 쓰임 |
| [`clash_orso_iren_2`](../10_World_State_and_Flags/flags_abc.md#clash_orso_iren_2) | 이 대화 안에서만 쓰임 |
| [`orso_walked_out`](../10_World_State_and_Flags/flags_opqr.md#orso_walked_out) | 에필로그 `orso/orso_walked` — 에필로그 장면<br>에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함) |
