# clash_sayra_bruna — 사이라와 브루나

| 항목 | 내용 |
|---|---|
| 화자 | 사이라와 브루나 / Sayra and Bruna |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 10(조건 2, 판정 3) · 끝 8 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 2/11 방문 |
| 원본 | `data/dialogues/clash_sayra_bruna.json` |
| 기획 메모(원본 note_ko) | 동료의 갈등(w9_clash.py) — sayra_bruna |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 40 | [동행: sayra] 그리고 [동행: bruna] 그리고 꺼짐(`clash_sayra_bruna_ok`) 그리고 꺼짐(`wait_clash_sayra_bruna`) 그리고 [동료가 세 번 이상 본 표식: bruna_mercy] | `data/dialogues/clash_sayra_bruna.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `clash_sayra_bruna_2` | [last](#node-last) | `data/dialogues/clash_sayra_bruna.json:13` |
| 2 | `clash_sayra_bruna_1` | [again](#node-again) | `data/dialogues/clash_sayra_bruna.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/clash_sayra_bruna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" clash_sayra_bruna_2 "| n8
  S -->|" clash_sayra_bruna_1 "| n5
  n0["greet<br/>사이라는 화살을 세고, 브루나는 그 옆에…"]
  n1(["with_leaver<br/>사이라는 화살통을 내려놓지 않고 등에 멘…<br/>⚑clash_sayra_bruna_ok"])
  class n1 fin
  n2(["with_other<br/>사이라: 「그때면 늦—」 사이라는 말을 …<br/>⚑clash_sayra_bruna_1<br/>⚑wait_clash_sayra_bruna"])
  class n2 fin
  n3(["ignored<br/>두 사람 다 더는 말이 없습니다. 삽날 …<br/>⚑clash_sayra_bruna_1<br/>⚑wait_clash_sayra_bruna"])
  class n3 fin
  n4(["calmed<br/>브루나가 삽을 땅에 세우며 말합니다. 브…<br/>⚑clash_sayra_bruna_ok"])
  class n4 fin
  n5["again<br/>사이라가 장갑을 벗었다가 다시 낍니다. …"]
  n6(["calmed2<br/>사이라: 「…원래 안 자.」 그렇게 말하…<br/>⚑clash_sayra_bruna_ok"])
  class n6 fin
  n7(["warned<br/>사이라: 「알았어.」 사이라는 그 한마디…<br/>⚑clash_sayra_bruna_2<br/>⚑wait_clash_sayra_bruna"])
  class n7 fin
  n8["last<br/>사이라가 떠날 채비를 마쳤습니다. 짐이라…"]
  n9(["stays<br/>떠나려던 사이라의 발이 멈춥니다. 사이라…<br/>⚑clash_sayra_bruna_ok"])
  class n9 fin
  n10(["goes<br/>사이라: 「벗을 망토도 없고. 편하네.」…<br/>⚑clash_sayra_bruna_ok<br/>⚑sayra_walked_out<br/>－동료"])
  class n10 fin
  n0 -->|"1. 사이라 말이 맞아. 뒤를 더 볼게…"| n1
  n0 -->|"2. 브루나 말이 맞아. 돌아오면 그때…"| n2
  n0 -->|"3. 성공: 놓아주는 사람, 지켜보는 사람. …  설득 매력 DC 13 "| n4
  n0 -.->|"3. 실패: 놓아주는 사람, 지켜보는 사람. …"| n3
  n0 -->|"4. (끼어들지 않는다)"| n3
  n5 -->|"1. 너 요즘 못 자는 거, 이제 알았…"| n6
  n5 -->|"2. 그래도 난 놓아줄 거야."| n7
  n5 -->|"3. (활시위만 본다)"| n7
  n8 -->|"🔒1. 성공: 돌아온 놈 때문에 이러는 거 알아…  설득 매력 DC 16 "| n9
  n8 -.->|"🔒1. 실패: 돌아온 놈 때문에 이러는 거 알아…"| n10
  n8 -->|"🔒2. 성공: 돌아온 놈은 네가 봤잖아. 안 돌…  설득 매력 DC 10 "| n9
  n8 -.->|"🔒2. 실패: 돌아온 놈은 네가 봤잖아. 안 돌…"| n10
  n8 -->|"3. 말해 줘서 고마워. 가."| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/clash_sayra_bruna.json:38` · 화자 사이라와 브루나

> 사이라는 화살을 세고, 브루나는 그 옆에서 삽날에 묻은 흙을 긁어내고 있습니다. 사이라: 「[stern]놓아준 게 몇이지. 그중 하나는 돌아와서 쏴. 내가 봤어, 그런 놈.[/stern]」 브루나: 「묻어 준 게 몇인지는 안 세요?」 그 말에 화살을 세던 사이라의 손이 멎습니다. 사이라: 「[sad]…세.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 사이라 말이 맞아. 뒤를 더 볼게. | — | → [with_leaver](#node-with_leaver) | 구현 완료 — 엔진 실행 | `45` |
| 2 | 브루나 말이 맞아. 돌아오면 그때 생각해. | — | → [with_other](#node-with_other) | 구현 완료 — 엔진 실행 | `53` |
| 3 | 놓아주는 사람, 지켜보는 사람. 둘 다 있어야 돼. | 🎲 설득(매력) DC 13 | 성공 → [calmed](#node-calmed)<br>실패 → [ignored](#node-ignored)<br>실패 대답: 사이라가 코웃음을 칩니다. 사이라: 「[tired]지켜보다 늦은 게 나야. 둘이면, 뭐. 둘 다 늦지.[/tired]」 브루나는 뭐라고 말하려다가 삽날로 눈을 내립니다. 그 뒤로는 삽날 긁는 소리와 화살 세는 소리만 들립니다. | 구현 완료 — 줄거리 시뮬레이션(x_walk)* · 엔진 실행 | `61` |
| 4 | (끼어들지 않는다) | — | → [ignored](#node-ignored) | 구현 완료 — 엔진 실행 | `75` |

### node with_leaver

`data/dialogues/clash_sayra_bruna.json:84` · 화자 사이라와 브루나 · **대화 끝**

> 사이라는 화살통을 내려놓지 않고 등에 멘 채로 앉습니다. 사이라: 「…보는 건 내가 해. 너는 자.」

도착 효과: 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok)

### node with_other

`data/dialogues/clash_sayra_bruna.json:98` · 화자 사이라와 브루나 · **대화 끝**

> 사이라: 「[surprise][shake]그때면 늦—[/shake][/surprise]」 사이라는 말을 하다 말고 화살 하나를 부러뜨립니다. 아마 못 쓰는 화살이었을 겁니다. 그렇게 믿어 두는 편이 좋겠습니다.

도착 효과: 깃발 켬: [`clash_sayra_bruna_1`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_1) / 깃발 켬: [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna)

### node ignored

`data/dialogues/clash_sayra_bruna.json:116` · 화자 사이라와 브루나 · **대화 끝**

> 두 사람 다 더는 말이 없습니다. 삽날 긁는 소리와 화살 세는 소리만 들립니다.

도착 효과: 깃발 켬: [`clash_sayra_bruna_1`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_1) / 깃발 켬: [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna)

### node calmed

`data/dialogues/clash_sayra_bruna.json:134` · 화자 사이라와 브루나 · **대화 끝**

> 브루나가 삽을 땅에 세우며 말합니다. 브루나: 「그럼 돌아오는 놈은 그쪽이 쏴요, 묻는 건 내가 할 테니까.」 사이라: 「…그거 좀 웃기네.」 웃기다면서 사이라는 웃지 않습니다. 하지만 화살 세던 손은 멈췄습니다.

도착 효과: 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok) / 경험치 +100(맵별 배율 적용)

### node again

`data/dialogues/clash_sayra_bruna.json:152` · 화자 사이라와 브루나

> 사이라가 장갑을 벗었다가 다시 낍니다. 사이라: 「[stern]또 놓아줬지. 재망토에선 세 번이면 망토 벗어. 한 번 벗어 봤어, 나. 두 번은 쉽더라. …[b]한 번 더 보면 갈게.[/b] 이번엔 말하고 가는 거야.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 너 요즘 못 자는 거, 이제 알았어. 미안해. | — | → [calmed2](#node-calmed2) | 구현 완료 — 엔진 실행 | `159` |
| 2 | 그래도 난 놓아줄 거야. | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `167` |
| 3 | (활시위만 본다) | — | → [warned](#node-warned) | 구현 완료 — 엔진 실행 | `175` |

### node calmed2

`data/dialogues/clash_sayra_bruna.json:185` · 화자 사이라와 브루나 · **대화 끝**

> 사이라: 「…원래 안 자.」 그렇게 말하면서도 사이라는 활시위를 풉니다. 사이라: 「오늘은 뭐. 자 볼게.」

도착 효과: 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok) / 경험치 +100(맵별 배율 적용)

### node warned

`data/dialogues/clash_sayra_bruna.json:203` · 화자 사이라와 브루나 · **대화 끝**

> 사이라: 「[stern]알았어.[/stern]」 사이라는 그 한마디만 하고 돌아눕습니다. 활시위는 아직 풀지 않았습니다.

도착 효과: 깃발 켬: [`clash_sayra_bruna_2`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_2) / 깃발 켬: [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna)

### node last

`data/dialogues/clash_sayra_bruna.json:221` · 화자 사이라와 브루나

> 사이라가 떠날 채비를 마쳤습니다. 짐이라고는 활과 화살통뿐입니다. 브루나는 삽을 짚고 길을 막은 채 꿈쩍도 하지 않습니다. 사이라: 「[stern]비켜, 사제. 말하고 간다고 했잖아.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 돌아온 놈 때문에 이러는 거 알아. 안 돌아온 놈들도 보고 가. | [동료 반감 −3 이하: sayra]<br>🎲 설득(매력) DC 16 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 사이라: 「[tired]알면. 알면서 또 놓아줬네.[/tired]」 사이라는 삽을 피해 브루나 옆을 지나갑니다. 사이라: 「[sad]안 돌아온 놈은 안 세. [b]쏜 놈만 세지.[/b] 벗을 망토도 없고. 편하네.[/sad]」 한 걸음은 들렸는데, [fade]두 걸음째부터는 소리가 없습니다.[/fade] | 구현 완료 — 엔진 실행 | `228` |
| 2 | 돌아온 놈은 네가 봤잖아. 안 돌아온 놈들도 봐 줘. | 꺼짐([동료 반감 −3 이하: sayra])<br>🎲 설득(매력) DC 10 | 성공 → [stays](#node-stays)<br>실패 → [goes](#node-goes)<br>실패 대답: 사이라의 발이 멈칫하지만, 끝내 돌아보지는 않습니다. 사이라: 「[sad]…안 돌아온 게 아니라, 아직 안 온 거면. 난 그 생각만 해. 밤새. 벗을 망토도 없고, 편하네.[/sad]」 사이라는 삽을 피해 어둠 속으로 들어갑니다. [fade]두 걸음째부터는 소리가 없습니다.[/fade] | 구현 완료 — 엔진 실행 | `245` |
| 3 | 말해 줘서 고마워. 가. | — | → [goes](#node-goes) | 구현 완료 — 엔진 실행 | `262` |

### node stays

`data/dialogues/clash_sayra_bruna.json:272` · 화자 사이라와 브루나 · **대화 끝**

> 떠나려던 사이라의 발이 멈춥니다. 사이라: 「…몇이나 되는데.」 브루나: 「[stern]세어 봐요.[/stern]」 브루나가 막고 섰던 삽을 눕힙니다. 사이라는 그 자리에 앉아 손가락을 꼽아 보는데, 한 손으로는 모자랍니다.

도착 효과: 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok)

### node goes

`data/dialogues/clash_sayra_bruna.json:286` · 화자 사이라와 브루나 · **대화 끝**

> 사이라: 「[sad]벗을 망토도 없고. 편하네.[/sad]」 사이라가 어둠 속으로 걸어 들어갑니다. 한 걸음은 들렸는데, [fade]두 걸음째부터는 소리가 없습니다.[/fade]

도착 효과: 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok) / 깃발 켬: [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out) / 파티 이탈: 사이라 벨

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [with_leaver](#node-with_leaver) | greet「사이라 말이 맞아. 뒤를 더 볼게.」 | 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok) |
| [with_other](#node-with_other) | greet「브루나 말이 맞아. 돌아오면 그때 생각해.」 | 깃발 켬: [`clash_sayra_bruna_1`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_1)<br>깃발 켬: [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna) |
| [ignored](#node-ignored) | greet「놓아주는 사람, 지켜보는 사람. 둘 다 있어야 …」(실패) | 깃발 켬: [`clash_sayra_bruna_1`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_1)<br>깃발 켬: [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna) |
| [calmed](#node-calmed) | greet「놓아주는 사람, 지켜보는 사람. 둘 다 있어야 …」(성공) | 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok)<br>경험치 +100(맵별 배율 적용) |
| [calmed2](#node-calmed2) | again「너 요즘 못 자는 거, 이제 알았어. 미안해.」 | 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok)<br>경험치 +100(맵별 배율 적용) |
| [warned](#node-warned) | again「그래도 난 놓아줄 거야.」 | 깃발 켬: [`clash_sayra_bruna_2`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_2)<br>깃발 켬: [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna) |
| [stays](#node-stays) | last「돌아온 놈 때문에 이러는 거 알아. 안 돌아온 …」(성공) | 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok) |
| [goes](#node-goes) | last「돌아온 놈 때문에 이러는 거 알아. 안 돌아온 …」(실패) | 깃발 켬: [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok)<br>깃발 켬: [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out)<br>파티 이탈: 사이라 벨 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`clash_sayra_bruna_ok`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_ok) | 이 대화 안에서만 쓰임 |
| [`clash_sayra_bruna_1`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_1) | 이 대화 안에서만 쓰임 |
| [`wait_clash_sayra_bruna`](../10_World_State_and_Flags/flags_wxyz.md#wait_clash_sayra_bruna) | 이 대화 안에서만 쓰임 |
| [`clash_sayra_bruna_2`](../10_World_State_and_Flags/flags_abc.md#clash_sayra_bruna_2) | 이 대화 안에서만 쓰임 |
| [`sayra_walked_out`](../10_World_State_and_Flags/flags_stuv.md#sayra_walked_out) | 에필로그 `sayra/sayra_walked` — 에필로그 장면<br>에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |
