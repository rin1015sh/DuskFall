# clash_leonic_isern — 레오닉과 이세른

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉과 이세른 / Leonic and Isern |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 10(조건 2, 판정 3) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 0/11 방문 |
| 원본 | `data/dialogues/clash_leonic_isern.json` |
| 기획 메모(원본 note_ko) | 동료의 갈등(w9_clash.py) — leonic_isern |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 40 | [동행: leonic] 그리고 [동행: isern] 그리고 꺼짐(`clash_leonic_isern_ok`) 그리고 꺼짐(`wait_clash_leonic_isern`) 그리고 `isern_memory_restored` | `data/dialogues/clash_leonic_isern.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `clash_leonic_isern_2` | [last](#node-last) | `data/dialogues/clash_leonic_isern.json:13` |
| 2 | `clash_leonic_isern_1` | [again](#node-again) | `data/dialogues/clash_leonic_isern.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/clash_leonic_isern.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" clash_leonic_isern_2 "| n8
  S -->|" clash_leonic_isern_1 "| n5
  n0["greet<br/>레오닉이 이세른 앞에 섰는데, 그림자는 …"]
  n1(["with_leaver<br/>이세른: 「…같이 세어 줄래? 혼자 세면…<br/>⚑clash_leonic_isern_ok"])
  class n1 fin
  n2(["with_other<br/>레오닉의 모자챙이 내려와 눈을 가립니다.…<br/>⚑clash_leonic_isern_1<br/>⚑wait_clash_leonic_isern"])
  class n2 fin
  n3(["ignored<br/>누구도 말리지 않자 이세른이 편지지를 반…<br/>⚑clash_leonic_isern_1<br/>⚑wait_clash_leonic_isern"])
  class n3 fin
  n4(["calmed<br/>이세른: 「네 아버지 장부, 지금도 있어…<br/>⚑clash_leonic_isern_ok"])
  class n4 fin
  n5["again<br/>레오닉의 그림자가 레오닉보다 먼저 일어섭…"]
  n6(["calmed2<br/>이번에도 그림자가 먼저입니다. 그림자가 …<br/>⚑clash_leonic_isern_ok"])
  class n6 fin
  n7(["warned<br/>레오닉: 「…말씀 감사합니다.」 인사할 …<br/>⚑clash_leonic_isern_2<br/>⚑wait_clash_leonic_isern"])
  class n7 fin
  n8["last<br/>레오닉이 모자를 쓰고 장갑을 끼고 작은 …"]
  n9(["stays<br/>길에 나가 있던 그림자가 되돌아와서 레오…<br/>⚑clash_leonic_isern_ok"])
  class n9 fin
  n10(["goes<br/>레오닉: 「바르탄은 빼 주십시오.」 레오…<br/>⚑clash_leonic_isern_ok<br/>⚑leonic_walked_out<br/>－동료"])
  class n10 fin
  n0 -->|"1. 레오닉 말이 맞아요. 누군가는 세…"| n1
  n0 -->|"2. 이세른은 이미 알아요. 벌은 그걸…"| n2
  n0 -->|"3. 성공: 두 사람 다 남의 장부를 물려받았…  설득 매력 DC 13 "| n4
  n0 -.->|"3. 실패: 두 사람 다 남의 장부를 물려받았…"| n3
  n0 -->|"4. (끼어들지 않는다)"| n3
  n5 -->|"1. 용서한 적 없어요. 다만 이세른은…"| n6
  n5 -->|"2. 그건 아버지한테 가서 따져요. 이…"| n7
  n5 -->|"3. (대답하지 못한다)"| n7
  n8 -->|"🔒1. 성공: 하나만 더 달라져 봐요. 남아요.  설득 매력 DC 16 "| n9
  n8 -.->|"🔒1. 실패: 하나만 더 달라져 봐요. 남아요."| n10
  n8 -->|"🔒2. 성공: 하나만 더 달라져 봐요. 남아요.  설득 매력 DC 10 "| n9
  n8 -.->|"🔒2. 실패: 하나만 더 달라져 봐요. 남아요."| n10
  n8 -->|"3. 잘 가요, 레오닉 바르탄."| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/clash_leonic_isern.json:38` · 화자 레오닉과 이세른

> 레오닉이 이세른 앞에 섰는데, 그림자는 벌써 이세른 쪽으로 바짝 기울어 있습니다. 레오닉: 「[stern]무례인 줄 압니다만 여쭙겠습니다. 그 계산으로 몇 사람이 죽었는지, 세어 보신 적이 있으십니까.[/stern]」 이세른이 쓰던 펜을 내려놓습니다. 이세른: 「일곱 도시. 그 뒤로는 안 셌어.」 레오닉: 「[stern]제 아버지는 [b]백열둘[/b]을 세셨습니다. [shake]적어도, 세기는 하셨습니다.[/shake][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 레오닉 말이 맞아요. 누군가는 세야 해요. | — | → [with_leaver](#node-with_leaver) | 구현 완료 — 엔진 실행 | `45` |
| 2 | 이세른은 이미 알아요. 벌은 그걸로 충분해요. | — | → [with_other](#node-with_other) | 구현 완료 — 엔진 실행 | `52` |
| 3 | 두 사람 다 남의 장부를 물려받았잖아요. 서로 겨눌 일이 아니에요. | 🎲 설득(매력) DC 13 | 성공 → [calmed](#node-calmed)<br>실패 → [ignored](#node-ignored)<br>실패 대답: 이세른이 편지지를 접으며 고개를 젓습니다. 이세른: 「난 물려받은 게 아니야. 내 손으로 썼어.」 레오닉: 「예. 그래서 여쭌 것입니다. 저는 제 것이 아닌 줄도 세고 있으니까요.」 두 사람을 한데 묶은 말이 오히려 둘을 갈라놓은 모양입니다. 레오닉이 자리를 뜨고, 그림자는 한 박자 늦게 물러납니다. | 구현 완료 — 엔진 실행 | `59` |
| 4 | (끼어들지 않는다) | — | → [ignored](#node-ignored) | 구현 완료 — 엔진 실행 | `72` |

### node with_leaver

`data/dialogues/clash_leonic_isern.json:81` · 화자 레오닉과 이세른 · **대화 끝**

> 이세른: 「[sad]…같이 세어 줄래? [slow]혼자 세면 숫자가 자꾸 얼굴이 돼.[/slow][/sad]」 레오닉은 대답 대신 모자를 벗고 이세른 옆에 앉습니다.

도착 효과: 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok)

### node with_other

`data/dialogues/clash_leonic_isern.json:95` · 화자 레오닉과 이세른 · **대화 끝**

> 레오닉의 모자챙이 내려와 눈을 가립니다. 레오닉: 「[stern]충분하다. 저희 집 식탁에서도 자주 듣던 말씀입니다. 대개는 누가 더 묻지 못하게 하실 때였습니다.[/stern]」

도착 효과: 깃발 켬: [`clash_leonic_isern_1`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_1) / 깃발 켬: [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern)

### node ignored

`data/dialogues/clash_leonic_isern.json:113` · 화자 레오닉과 이세른 · **대화 끝**

> 누구도 말리지 않자 이세른이 편지지를 반듯하게 접습니다. 이세른: 「…그러면 각자의 장부는 각자 덮는 것으로 하겠습니다.」 레오닉이 자리를 뜨고, 그림자는 한 박자 늦게 물러납니다.

도착 효과: 깃발 켬: [`clash_leonic_isern_1`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_1) / 깃발 켬: [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern)

### node calmed

`data/dialogues/clash_leonic_isern.json:131` · 화자 레오닉과 이세른 · **대화 끝**

> 이세른: 「네 아버지 장부, 지금도 있어?」 레오닉: 「…있습니다.」 이세른: 「내 것도 있어. 둘 다 펴 놓자. 끝까지.」

도착 효과: 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok) / 경험치 +100(맵별 배율 적용)

### node again

`data/dialogues/clash_leonic_isern.json:149` · 화자 레오닉과 이세른

> 레오닉의 그림자가 레오닉보다 먼저 일어섭니다. 이번에는 이세른이 아니라 당신에게 묻습니다. 레오닉: 「[stern]한 번 더 여쭙겠습니다. 예의는 이번까지 갖추겠습니다. 저 사람은 용서를 받고 제 아버지는 그러지 못하는 까닭이 무엇인지, 말씀해 주시지 못하면 [b]다음에는 여쭙지 않고 떠나겠습니다.[/b][/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 용서한 적 없어요. 다만 이세른은 지금 고치러 가고 있어요. 차이는 그거 하나예요. | — | → [calmed2](#node-calmed2) | 구현 완료 — 엔진 실행 | `156` |
| 2 | 그건 아버지한테 가서 따져요. 이세른 말고. | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `163` |
| 3 | (대답하지 못한다) | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `170` |

### node calmed2

`data/dialogues/clash_leonic_isern.json:179` · 화자 레오닉과 이세른 · **대화 끝**

> 이번에도 그림자가 먼저입니다. 그림자가 자리에 앉고 나서야 레오닉이 이세른을 봅니다. 레오닉: 「고치러 간다. …그건 셀 수 있겠군요. 그러면 저는 가시는 걸음을 세겠습니다.」

도착 효과: 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok) / 경험치 +100(맵별 배율 적용)

### node warned

`data/dialogues/clash_leonic_isern.json:197` · 화자 레오닉과 이세른 · **대화 끝**

> 레오닉: 「…말씀 감사합니다.」 인사할 때면 늘 모자챙으로 가던 손이 이번에는 움직이지 않습니다. 고개를 숙인 것은 그림자뿐입니다.

도착 효과: 깃발 켬: [`clash_leonic_isern_2`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_2) / 깃발 켬: [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern)

### node last

`data/dialogues/clash_leonic_isern.json:215` · 화자 레오닉과 이세른

> 레오닉이 모자를 쓰고 장갑을 끼고 작은 가방까지 챙겨 들었습니다. 그림자는 벌써 길에 나가 있습니다. 레오닉: 「[stern]여쭙지 않겠다고 했지요. 약속은 지킵니다. 그것 하나는 아버지와 달라서.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나만 더 달라져 봐요. 남아요. | [동료 반감 −3 이하: leonic]<br>🎲 설득(매력) DC 16 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 레오닉이 가방을 고쳐 듭니다. 레오닉: 「[tired]이번에도 달라져야 하는 쪽은 저로군요. 여쭌 것에는 끝내 답이 없으셨고요. …[drop]바르탄은 빼 주십시오.[/drop][/tired]」 레오닉은 돌아보지 않고 떠납니다. 그림자만 한 박자 늦게 손을 흔드는데, 그쪽은 섭섭했던 모양입니다. | 구현 완료 — 엔진 실행 | `222` |
| 2 | 하나만 더 달라져 봐요. 남아요. | 꺼짐([동료 반감 −3 이하: leonic])<br>🎲 설득(매력) DC 10 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 레오닉이 잠깐 망설이다가 고개를 젓습니다. 레오닉: 「[sad]붙잡아 주셔서 감사합니다. 하지만 간다고 해 놓고 남으면, [slow]약속을 지킨다는 그 하나마저 없어집니다.[/slow] …바르탄은 빼고 기억해 주십시오.[/sad]」 레오닉이 길로 나서고, 그림자가 한 박자 늦게 손을 흔듭니다. 그쪽은 섭섭했던 모양입니다. | 구현 완료 — 엔진 실행 | `238` |
| 3 | 잘 가요, 레오닉 바르탄. | — | → [goes](#node-goes) | 구현 완료 — 엔진 실행 | `254` |

### node stays

`data/dialogues/clash_leonic_isern.json:263` · 화자 레오닉과 이세른 · **대화 끝**

> 길에 나가 있던 그림자가 되돌아와서 레오닉보다 먼저 자리에 앉습니다. 레오닉이 그것을 내려다보더니 모자를 벗습니다. 레오닉: 「…저것이 저보다 솔직하군요.」

도착 효과: 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok)

### node goes

`data/dialogues/clash_leonic_isern.json:277` · 화자 레오닉과 이세른 · **대화 끝**

> 레오닉: 「[stern][drop]바르탄은 빼 주십시오.[/drop][/stern]」 레오닉은 그 말만 남기고 떠납니다. 그림자가 한 박자 늦게 손을 흔드는데, 그쪽은 섭섭했던 모양입니다.

도착 효과: 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok) / 깃발 켬: [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out) / 파티 이탈: 레오닉 바르탄

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [with_leaver](#node-with_leaver) | greet「레오닉 말이 맞아요. 누군가는 세야 해요.」 | 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok) |
| [with_other](#node-with_other) | greet「이세른은 이미 알아요. 벌은 그걸로 충분해요.」 | 깃발 켬: [`clash_leonic_isern_1`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_1)<br>깃발 켬: [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern) |
| [ignored](#node-ignored) | greet「두 사람 다 남의 장부를 물려받았잖아요. 서로 …」(실패) | 깃발 켬: [`clash_leonic_isern_1`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_1)<br>깃발 켬: [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern) |
| [calmed](#node-calmed) | greet「두 사람 다 남의 장부를 물려받았잖아요. 서로 …」(성공) | 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok)<br>경험치 +100(맵별 배율 적용) |
| [calmed2](#node-calmed2) | again「용서한 적 없어요. 다만 이세른은 지금 고치러 …」 | 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok)<br>경험치 +100(맵별 배율 적용) |
| [warned](#node-warned) | again「그건 아버지한테 가서 따져요. 이세른 말고.」 | 깃발 켬: [`clash_leonic_isern_2`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_2)<br>깃발 켬: [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern) |
| [stays](#node-stays) | last「하나만 더 달라져 봐요. 남아요.」(성공) | 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok) |
| [goes](#node-goes) | last「하나만 더 달라져 봐요. 남아요.」(실패) | 깃발 켬: [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok)<br>깃발 켬: [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out)<br>파티 이탈: 레오닉 바르탄 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`clash_leonic_isern_ok`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_ok) | 이 대화 안에서만 쓰임 |
| [`clash_leonic_isern_1`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_1) | 이 대화 안에서만 쓰임 |
| [`wait_clash_leonic_isern`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_leonic_isern) | 이 대화 안에서만 쓰임 |
| [`clash_leonic_isern_2`](../10_World_State_and_Flags/flags_abc.md#clash_leonic_isern_2) | 이 대화 안에서만 쓰임 |
| [`leonic_walked_out`](../10_World_State_and_Flags/flags_klmn.md#leonic_walked_out) | 에필로그 `leonic/leonic_walked` — 에필로그 장면 |
