# vesperon_last — 베스페론

| 항목 | 내용 |
|---|---|
| 화자 | 베스페론 / Vesperon |
| 인물 | [베스페론](../03_NPC_Database/vesperon.md) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | indifferent |
| 규모 | 노드 19 · 선택지 45(조건 25, 판정 3) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 45/45 실행, 줄거리 시뮬레이션이 노드 14/19 방문 |
| 원본 | `data/dialogues/vesperon_last.json` |
| 기획 메모(원본 note_ko) | [3-11] 해시계탑 꼭대기 — 베스페론과 말로 겨루기(진실 12·반전 3). B3-3: 내려놓음(yielded)·전투(fell)·편듦(sided)·자리 요구(claimed). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md)의 [베스페론](../03_NPC_Database/vesperon.md)에게 말 걸기(칸 183,43) | 조건 없음(항상) | `data/maps/gnomon.json:1221` |
| 구역 진입: [해시계탑](../02_World_and_Maps/gnomon.md) 구역 「gnomon_top」(`gnomon_top`) · 필요한 인물 `vesperon` · 조건이 맞는 동안 되풀이 | 꺼짐(`vesperon_fight`) 그리고 꺼짐(`act3_vesperon_fell`) 그리고 꺼짐(`act3_vesperon_yielded`) 그리고 꺼짐(`act3_sided_with_vesperon`) 그리고 꺼짐(`act3_claimed_seat`) | `data/dialogues/vesperon_last.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/vesperon_last.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>당신은 해시계 바늘의 꼭대기에 섰습니다.…"]
  n1["defied<br/>「그래, 정원에서도 그렇게 말했지. 그래…"]
  n2["talk<br/>「해가 이대로 지면 열다섯 해 치 끝이 …<br/>⚑knows_sunset_cost"]
  n3(["yield<br/>베스페론의 두 손이 천천히 내려옵니다. …<br/>⚑act3_vesperon_yielded"])
  class n3 fin
  n4(["sided<br/>왕이 웃습니다. 정원에서 당신을 맞아 주…<br/>⚑act3_sided_with_vesperon"])
  class n4 fin
  n5(["claim<br/>왕이 당신 손등의 반원을 바라봅니다. 「…<br/>⚑act3_claimed_seat"])
  class n5 fin
  n6(["fight<br/>왕이 한숨을 쉽니다. 「그래도 된단다. …<br/>⚑vesperon_fight<br/>⚑act3_vesperon_fell(전투 뒤)<br/>⚔ 전투"])
  class n6 fight
  n7["q1<br/>왕은 여전히 해에서 눈을 떼지 않습니다.…"]
  n8["q1_yes<br/>왕의 손끝이 흔들립니다. 그와 함께 해도…<br/>⚑king_q1"]
  n9["q1_no<br/>「너도 잘 모르겠다는 얼굴이구나. 괜찮다…"]
  n10["q2<br/>「열다섯 해 미뤄 둔 장례가 한꺼번에 들…"]
  n11["q2_yes<br/>왕의 눈이 해를 떠나 당신에게로 옵니다.…<br/>⚑king_q2"]
  n12["q2_no<br/>「결국 네가 치르는 것이 아니라 그 아이…"]
  n13["q3<br/>왕이 당신의 손을 바라봅니다. 「너도 여…"]
  n14["q3_ash<br/>낙인이 재가 되어 당신의 손등에서 떨어집…<br/>⚑king_q3<br/>⚑mark_ash_fallen"]
  n15["q3_yes<br/>왕은 대꾸하지 않습니다. 바늘 끝을 스치…<br/>⚑king_q3"]
  n16["q3_no<br/>「그러면 너와 나는 다르지 않은 게로구나…"]
  n17["weigh<br/>종이 한 번 웁니다. 왕은 두 손을 해를…"]
  n18(["shaken<br/>해를 쥐고 있던 왕의 손 하나가 벌써 조…<br/>⚑vesperon_fight<br/>⚑act3_vesperon_fell(전투 뒤)<br/>⚔ 전투"])
  class n18 fight
  n0 -->|"🔒1. 정원에서 당신 말을 끝까지 들었어…"| n2
  n0 -->|"2. 칼은 넣어 둘게요. 이야기부터 해…"| n2
  n0 -->|"🔒3. 내 답은 정원에서랑 같아요. 당신…"| n1
  n0 -->|"4. 당신을 도울게요. 같이 멈춰요, …"| n4
  n0 -->|"🔒5. 그 손 내려요. 심지는 내 손에 …"| n5
  n0 -->|"6. 더 들을 말 없어. (칼을 뽑는다…"| n6
  n1 -->|"1. …듣기만 할게요."| n2
  n2 -->|"1. 그럼 물어보세요. 당신이 묻고 내…"| n7
  n2 -->|"2. 그 장례는 치르게 두지 않을게요.…"| n4
  n2 -->|"3. 그 이름들은 내가 읽을게. 당신 …"| n6
  n7 -->|"🔒1. 리네가 자라고 싶대요. 다섯 살은…"| n8
  n7 -->|"🔒2. 테반이 전해 달랬어요. 울어도 된…"| n8
  n7 -->|"🔒3. 백마흔 해 동안 이름을 읽었다고 …"| n8
  n7 -->|"🔒4.  토르방  (토르방이 앞으로 나온…"| n8
  n7 -->|"🔒5.  이렌  (이렌이 숨을 한 번 고…"| n8
  n7 -->|"6. 성공: 내세울 증거는 없어요. 그래도 끝…  설득 매력 DC 20 "| n8
  n7 -.->|"6. 실패: 내세울 증거는 없어요. 그래도 끝…"| n9
  n7 -->|"7. (입을 열었지만 할 말이 없다)"| n9
  n8 -->|"1. (다음 물음을 기다린다)"| n10
  n9 -->|"1. (다음 물음을 기다린다)"| n10
  n10 -->|"🔒1. (하스트의 인장이 찍힌 판결문을 …"| n11
  n10 -->|"🔒2. (로엔의 판결문을 편다) 왕은 백…"| n11
  n10 -->|"🔒3. 쉼터에서 깨어난 사람들이 벌써 치…"| n11
  n10 -->|"🔒4. 이렌이 당신 대신 물어봤어요, 몇…"| n11
  n10 -->|"🔒5. (페넬의 장부를 편다) 여기 다 …"| n11
  n10 -->|"🔒6. 우리는 우리 중 누구도 닻으로 내…"| n11
  n10 -->|"🔒7.  브루나  (브루나가 뜨거운 손을…"| n11
  n10 -->|"8. 성공: 당신도 나도 대신 정할 수 없어요…  설득 매력 DC 20 "| n11
  n10 -.->|"8. 실패: 당신도 나도 대신 정할 수 없어요…"| n12
  n10 -->|"9. (누구라고도 말하지 못한다)"| n12
  n11 -->|"1. (마지막 물음을 기다린다)"| n13
  n12 -->|"1. (마지막 물음을 기다린다)"| n13
  n13 -->|"🔒1. (손을 펴 보인다) 당신이 내민 …"| n14
  n13 -->|"🔒2. (광장에서 글 읽는 소리가 올라온…"| n15
  n13 -->|"🔒3. 당신한테 온 편지가 여섯 통 있어…"| n15
  n13 -->|"🔒4. (이름을 적은 책을 편다. 줄이 …"| n15
  n13 -->|"🔒5. 이름의 책 마지막 장이 비어 있었…"| n15
  n13 -->|"6. 성공: 별로 안 다를지도 몰라요. 그래도…  설득 매력 DC 20 "| n15
  n13 -.->|"6. 실패: 별로 안 다를지도 몰라요. 그래도…"| n16
  n13 -->|"7. (내 손을 내려다본다. 대답하지 …"| n16
  n14 -->|"1. (재가 떨어진 손등을 문질러 본다…"| n17
  n15 -->|"1. (그의 손을 지켜본다)"| n17
  n16 -->|"1. (그의 손을 지켜본다)"| n17
  n17 -->|"🔒1. (그의 손이 내려오기를 기다린다)"| n3
  n17 -->|"🔒2. (왜 끝나야 하는지, 그 답만 닿…"| n18
  n17 -->|"🔒3. (누가 값을 치르는지, 그 답만 …"| n18
  n17 -->|"🔒4. (무엇이 다른지, 그 답만 닿았다…"| n18
  n17 -->|"🔒5. (하나도 닿지 않았다. 칼을 뽑는…"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/vesperon_last.json:26` · 화자 베스페론

> 당신은 해시계 바늘의 꼭대기에 섰습니다. 지평선에 반쯤 걸린 해가 손을 뻗으면 닿을 것처럼 큽니다. 베스페론은 그 해를 향해 두 손을 뻗고 있습니다. 당신이 온 것을 알면서도 돌아보지 않습니다. 「왔구나. 앉을 자리도 없는 데로 불러서 미안하다. [wave]정원보다 바람이 세지.[/wave]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 정원에서 당신 말을 끝까지 들었어요. 이번엔 당신 차례예요. | `vesperon_heard_out` | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `33` |
| 2 | 칼은 넣어 둘게요. 이야기부터 해요. | — | → [talk](#node-talk) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `43` |
| 3 | 내 답은 정원에서랑 같아요. 당신을 막으러 왔어요. | `vesperon_defied` | → [defied](#node-defied) | 구현 완료 — 엔진 실행 | `50` |
| 4 | 당신을 도울게요. 같이 멈춰요, 영영. | — | → [sided](#node-sided) | 구현 완료 — 줄거리 시뮬레이션(king, min, side, x_rite) · 엔진 실행 | `60` |
| 5 | 그 손 내려요. 심지는 내 손에 있어요. 해는 내가 잡을게요. | `knows_wick` 그리고 `mark_spread_3` | → [claim](#node-claim) | 구현 완료 — 줄거리 시뮬레이션(black, seat, x_erase) · 엔진 실행 | `67` |
| 6 | 더 들을 말 없어. (칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, leave, min_fight, side_fight) · 엔진 실행 | `78` |

### node defied

`data/dialogues/vesperon_last.json:87` · 화자 베스페론

> 「그래, 정원에서도 그렇게 말했지. 그래도 한 번만 더 들어 주지 않겠느냐. [slow]이제 다음은 없으니 말이다.[/slow]」 그렇게 말하면서도 왕은 해를 향한 손을 거두지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …듣기만 할게요. | — | → [talk](#node-talk) | 구현 완료 — 엔진 실행 | `94` |

### node talk

`data/dialogues/vesperon_last.json:103` · 화자 베스페론

> 「[sad]해가 이대로 지면 열다섯 해 치 끝이 한꺼번에 온단다. 죽기 직전에 멈춘 아이들, 오래 닳은 아이들, 그 절반은 눈을 뜨자마자 죽을 게다. 그 이름은 누가 읽어 주겠느냐. [slow]네가 읽겠느냐.[/slow][/sad]」 늘 잔잔하던 왕의 목소리가 떨리고 있습니다. 「[sad]너희는 그걸 해방이라 부르더구나. 나는 [tremble]미뤄 둔 장례[/tremble]라고 부른단다.[/sad]」

도착 효과: 깃발 켬: [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 물어보세요. 당신이 묻고 내가 답할게요. | — | → [q1](#node-q1) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk) · 엔진 실행 | `103` |
| 2 | 그 장례는 치르게 두지 않을게요. 당신을 도울게요. | — | → [sided](#node-sided) | 구현 완료 — 엔진 실행 | `103` |
| 3 | 그 이름들은 내가 읽을게. 당신 이름까지. (칼을 뽑는다) | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `103` |

### node yield

`data/dialogues/vesperon_last.json:104` · 화자 베스페론 · **대화 끝**

> 베스페론의 두 손이 천천히 내려옵니다. 해도 그 손을 따라 한 뼘 내려앉습니다. 「[sad][slow]…리세아. 첫째. 둘째. 셋째.[/slow][/sad]」 백마흔 해 동안 이름을 읽어 온 목소리가 갈라집니다. 「[sad]끝에 내 이름을 붙이마. 그게 맞겠지. 너는 젊어서— 아니. 너는 젊어서, [slow]옳구나.[/slow][/sad]」

도착 효과: 깃발 켬: [`act3_vesperon_yielded`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_yielded) / 경험치 +2000(맵별 배율 적용)

### node sided

`data/dialogues/vesperon_last.json:122` · 화자 베스페론 · **대화 끝**

> 왕이 웃습니다. 정원에서 당신을 맞아 주던 그 웃음입니다. 「[smile]고맙구나. 그럼 네 손을 빌려주렴. 마지막 종이 울리거든 둘이서 함께 당기자꾸나. [wave]다시는 누구도 저 많은 이름을 혼자 읽지 않아도 되도록.[/wave][/smile]」

도착 효과: 깃발 켬: [`act3_sided_with_vesperon`](../10_World_State_and_Flags/flags_abc.md#act3_sided_with_vesperon)

### node claim

`data/dialogues/vesperon_last.json:136` · 화자 베스페론 · **대화 끝**

> 왕이 당신 손등의 반원을 바라봅니다. 「[slow]…그래, 너라면 되겠구나.[/slow] 내 손이 아니어도 좋다고 한 말은 거짓이 아니었단다.」 그러고는 해를 향해 뻗고 있던 손을 거두고 한 걸음 물러납니다. 「끝을 남길지 없앨지는 네가 정하렴. 다만 놓치지는 말거라.」

조건부 대사 — `mark_spread_3`일 때 위 글 대신:

> 왕이 당신의 손등을 바라봅니다. 이제는 꽉 찬 [gold]원[/gold]입니다. 「[slow]…그래, 너라면 되겠구나.[/slow] 내 손이 아니어도 좋다고 한 말은 거짓이 아니었단다.」 그러고는 해를 향해 뻗고 있던 손을 거두고 한 걸음 물러납니다. 「끝을 남길지 없앨지는 네가 정하렴. 다만 놓치지는 말거라.」

도착 효과: 깃발 켬: [`act3_claimed_seat`](../10_World_State_and_Flags/flags_abc.md#act3_claimed_seat)

### node fight

`data/dialogues/vesperon_last.json:137` · 화자 베스페론 · **대화 끝**

> 왕이 한숨을 쉽니다. 「[tired]그래도 된단다. 문은 늘— 아니, [slow]이번에는 닫혀 있구나.[/slow][/tired]」 그의 손에서 햇빛이 칼처럼 길어집니다. 「[stern]금방 끝— 아니지. [wave]끝나지 않게 해 주마.[/wave][/stern]」

도착 효과: 깃발 켬: [`vesperon_fight`](../10_World_State_and_Flags/flags_stuv.md#vesperon_fight) / 전투 결과 깃발(베스페론이 쓰러지거나 물러나면): [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) / **전투 시작/적대**: 베스페론와 그 세력

### node q1

`data/dialogues/vesperon_last.json:161` · 화자 베스페론

> 왕은 여전히 해에서 눈을 떼지 않습니다. 「그러면 셋을 물으마. 백마흔 해 동안 내가 묻고도 답을 듣지 못한 것들이란다. [slow]사랑하는 것들이 왜 꼭 끝나야만 하느냐.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 리네가 자라고 싶대요. 다섯 살은 이제 그만하고 싶다고요. 끝이 없는 데서는 아이가 안 자라요. | `torvan_daughter_woken` | → [q1_yes](#node-q1_yes)<br>대답(도착 글 대신): 왕의 손끝이 흔들립니다. 그와 함께 해도 아주 조금 내려앉았다가 멈춥니다. 「[surprise]그 아이가, [slow]자라고 싶다고 했느냐.[/slow] 나는 그 아이를 다섯 살로 지켜 준다고만 생각했지, 다섯 살에 붙들어 두었다고는 생각해 본 적이 없구나. …다음 것을 물으마.[/surprise]」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `161` |
| 2 | 테반이 전해 달랬어요. 울어도 된다고. | `first_anchor_cut` | → [q1_yes](#node-q1_yes)<br>대답(도착 글 대신): 테반의 이름을 듣고 왕의 손끝이 흔들립니다. 해도 아주 조금 내려앉았다가 멈춥니다. 「[sad][slow]테반이, 울어도 된다고.[/slow] …백마흔 해 동안 이름을 읽으면서 나는 한 번도 목이 메지 않으려고 애썼단다. 그러면 안 되는 줄 알았거든. 다음 것을 물으마.[/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `161` |
| 3 | 백마흔 해 동안 이름을 읽었다고 했죠. 끝난 이름만 읽을 수 있어요. 안 끝난 사람은 불러 줄 수도 없고요. | `vesperon_heard_out` | → [q1_yes](#node-q1_yes)<br>대답(도착 글 대신): 왕의 입술이 소리 없이 움직입니다. 아마 이름 하나를 불러 본 모양입니다. 손끝이 흔들리고, 해가 아주 조금 내려앉았다가 멈춥니다. 「[slow]…부를 수 없다는 말이로구나.[/slow] 내가 붙들어 둔 아이들은 누구도 그 이름을 읽어 줄 수가 없겠어. 다음 것을 물으마.」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `161` |
| 4 | [토르방] (토르방이 앞으로 나온다) 다섯 살 그대로라고 했지. 싫다. 리네는 늙어야 된다. 나는 그걸 못 보고 먼저 가고. 그게 맞다. | `bargain_for_torvan` 그리고 [동행: torvan] | → [q1_yes](#node-q1_yes)<br>대답(도착 글 대신): 왕이 토르방의 말을 끝까지 듣습니다. 손끝이 흔들리고, 해가 아주 조금 내려앉았다가 멈춥니다. 「[sad]네가 먼저 가고, 그 아이가 남는다. [slow]…나는 그 차례로 보내 본 적이 없단다.[/slow] 늘 내가 남았지. 그게 맞는 차례였다면 좋았을 것을. 다음 것을 물으마.[/sad]」 토르방은 고개만 한 번 끄덕입니다. | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `161` |
| 5 | [이렌] (이렌이 숨을 한 번 고른다) 저를 첫 번째로 고쳐 주신다고 하셨죠. 안 고쳐 주셔도 돼요. 별을 보고 싶거든요. 그건 해가 져야 보이잖아요. | `bargain_for_iren` 그리고 [동행: iren] | → [q1_yes](#node-q1_yes)<br>대답(도착 글 대신): 왕의 손끝이 흔들립니다. 그와 함께 해도 아주 조금 내려앉았다가 멈춥니다. 「별이라. [slow]너는 별을 보고 싶었던 게로구나.[/slow] …그런데 이렌, 나도 그것이 어떻게 생겼는지 이제는 잘 떠오르지 않는단다. 다음 것을 물으마.」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `161` |
| 6 | 내세울 증거는 없어요. 그래도 끝이 있으니까 오늘 저 사람 손을 잡는 거잖아요. 내일로 안 미루고. | 🎲 설득(매력) DC 20 | 성공 → [q1_yes](#node-q1_yes)<br>실패 → [q1_no](#node-q1_no)<br>실패 대답: 왕은 다정하게 고개를 젓습니다. 「[sad]나도 그렇게 손을 잡았단다. 내일이 없을 줄 알고, 하루도 미루지 않고. [slow]그런데 그 손이 식더구나.[/slow] 오늘 잡았다고 해서 덜 아프지는 않았어. 다음 것을 물으마.[/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `161` |
| 7 | (입을 열었지만 할 말이 없다) | — | → [q1_no](#node-q1_no) | 구현 완료 — 엔진 실행 | `161` |

### node q1_yes

`data/dialogues/vesperon_last.json:162` · 화자 베스페론

> 왕의 손끝이 흔들립니다. 그와 함께 해도 아주 조금 내려앉았다가 멈춥니다. 「[surprise][slow]…오래 물어 왔는데, 그런 답은 들어 본 적이 없구나.[/slow] 그러면 다음 것을 물으마.[/surprise]」

도착 효과: 깃발 켬: [`king_q1`](../10_World_State_and_Flags/flags_klmn.md#king_q1)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다음 물음을 기다린다) | — | → [q2](#node-q2) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk) · 엔진 실행 | `162` |

### node q1_no

`data/dialogues/vesperon_last.json:163` · 화자 베스페론

> 「[smile]너도 잘 모르겠다는 얼굴이구나. 괜찮다. 백마흔 해를 물은 나도 아직 몰라서 이렇게 또 묻는 거란다. 다음 것을 물으마.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다음 물음을 기다린다) | — | → [q2](#node-q2) | 구현 완료 — 엔진 실행 | `163` |

### node q2

`data/dialogues/vesperon_last.json:164` · 화자 베스페론

> 「열다섯 해 미뤄 둔 장례가 한꺼번에 들이닥치는 날에, 그 값은 누가 치러야 하겠느냐. 묻는 나도 아니고, 대답하는 너도 아닐 텐데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (하스트의 인장이 찍힌 판결문을 편다) 왕은 백성의 끝을 세금이라 부를 수 없다. 여기 그렇게 적혀 있어요. 태우라고 할 수도 있었는데 못 했죠. 옳은 줄 아니까. | `lg_verdict` 그리고 `lg_verdict_sealed` 그리고 꺼짐(`lg_sold`) | → [q2_yes](#node-q2_yes)<br>대답(도착 글 대신): 왕의 눈이 해를 떠나 판결문의 인장에 머뭅니다. 「[tired]하스트의 글씨로구나. 태우라고 했으면 태웠을 게다. …네 말대로, [slow]그 말이 나오지 않더구나.[/slow] 옳은 줄 알면서 읽지 않고 덮어 두었으니, 값을 정한 것은 나였어. 이제 하나 남았다.[/tired]」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 2 | (로엔의 판결문을 편다) 왕은 백성의 끝을 세금이라 부를 수 없다. 이걸 쓴 판사가 아직 기다려요. 당신이 읽어 주기를. | `lg_verdict` 그리고 꺼짐(`lg_verdict_sealed`) 그리고 꺼짐(`lg_sold`) | → [q2_yes](#node-q2_yes)<br>대답(도착 글 대신): 왕의 눈이 해를 떠나 판결문으로 옵니다. 그는 한 줄씩, 끝까지 읽습니다. 「[slow]'왕은 백성의 끝을 세금이라 부를 수 없다.'[/slow] …기다리게 했구나. 내가 세금이라 원망하던 것을, 나도 묻지 않고 거두고 있었어. 이제 하나 남았다.」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 3 | 쉼터에서 깨어난 사람들이 벌써 치렀어요. 아파도 살고 싶대요. 물어봤거든요. | `house_kept_freed` | → [q2_yes](#node-q2_yes) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 4 | 이렌이 당신 대신 물어봤어요, 몇이나 원했느냐고. 그 많은 사람 중에 셋이었어요. | `iren_withdrew` | → [q2_yes](#node-q2_yes) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 5 | (페넬의 장부를 편다) 여기 다 적혀 있어요. 값은 벌써 나갔어요. 빚진 적도 없는 사람들한테서요. | `fenel_ledger_given` | → [q2_yes](#node-q2_yes)<br>대답(도착 글 대신): 왕의 눈이 해를 떠나 장부로 옵니다. 백마흔 해 동안 이름을 읽어 온 사람답게, 한 줄도 건너뛰지 않습니다. 「…이름 옆에 값이 적혀 있구나. 내가 읽던 책에는 [slow]이름만[/slow] 있었는데. 빚진 적도 없는 아이들이 벌써 치르고 있었어. 이제 하나 남았다.」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 6 | 우리는 우리 중 누구도 닻으로 내주지 않았어요. 당신은 당신 사람을 묶었고요. 값 이야기는 거기서부터 다시 해요. | `anchors_left` | → [q2_yes](#node-q2_yes)<br>대답(도착 글 대신): 왕의 눈이 해를 떠나 당신과 당신 곁의 사람들에게 옵니다. 한 사람씩, 빠진 자리가 없는지 세는 것 같습니다. 「[slow]…다 데리고 왔구나.[/slow] 나는 내 사람을 묶어 해를 붙들었는데. 값을 말할 자리에 선 것은 내가 아니었어. 이제 하나 남았다.」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 7 | [브루나] (브루나가 뜨거운 손을 든다) 내가 치를게요, 이름마다 하나씩, 밤을 새워서라도요. 장례 사제 손이 원래 그러라고 달려 있는 거예요. | `bruna_mantle_taken` 그리고 [동행: bruna] | → [q2_yes](#node-q2_yes)<br>대답(도착 글 대신): 왕의 눈이 해를 떠나 브루나의 뜨거운 손으로 옵니다. 「[sad]이름마다 하나씩, 밤을 새워서. …그래, [slow]장례는 그렇게 치르는 것이었지.[/slow] 나는 한 해 치를 하루에 다 읽고는, 그걸로 내가 다 짊어진 줄 알았단다. 이제 하나 남았다.[/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 8 | 당신도 나도 대신 정할 수 없어요. 치를 사람들한테 물어봐야죠. 물어봤어요, 한 번이라도? | 🎲 설득(매력) DC 20 | 성공 → [q2_yes](#node-q2_yes)<br>실패 → [q2_no](#node-q2_no)<br>실패 대답: 왕은 해에서 눈을 떼지 않은 채 대답합니다. 「물어보지 않았단다. [slow]죽고 싶으냐고, 아이에게 어떻게 묻겠느냐.[/slow] 대답은 듣지 않아도 알지. 네가 해를 지게 두면 그 아이들이 치르는 거란다. 늘 그래 왔어. 이제 하나 남았다.」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `164` |
| 9 | (누구라고도 말하지 못한다) | — | → [q2_no](#node-q2_no) | 구현 완료 — 엔진 실행 | `164` |

### node q2_yes

`data/dialogues/vesperon_last.json:165` · 화자 베스페론

> 왕의 눈이 해를 떠나 당신에게로 옵니다. 「[surprise]…값을 치르는 이들에게도 저마다 제 목소리가 있었는데, [slow]내가 한 번도 물어본 적이 없다는 말이로구나.[/slow] 이제 하나 남았다.[/surprise]」

도착 효과: 깃발 켬: [`king_q2`](../10_World_State_and_Flags/flags_klmn.md#king_q2)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (마지막 물음을 기다린다) | — | → [q3](#node-q3) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk) · 엔진 실행 | `165` |

### node q2_no

`data/dialogues/vesperon_last.json:166` · 화자 베스페론

> 「결국 네가 치르는 것이 아니라 그 아이들이 치르는 거란다. 늘 그래 왔지. 이제 하나 남았다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (마지막 물음을 기다린다) | — | → [q3](#node-q3) | 구현 완료 — 엔진 실행 | `166` |

### node q3

`data/dialogues/vesperon_last.json:167` · 화자 베스페론

> 왕이 당신의 손을 바라봅니다. 「너도 여기까지 오는 동안 여러 사람에게 끝을 나눠 주지 않았느냐. [slow]그 손이 내 손과 무엇이 다른지, 말해 줄 수 있겠느냐.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손을 펴 보인다) 당신이 내민 손, 세 번 다 뿌리쳤어요. 이 손은 한 번도 당신 것이었던 적이 없어요. | `mark_refused_1` 그리고 `mark_refused_2` 그리고 `mark_refused_3` | → [q3_ash](#node-q3_ash) | 구현 완료 — 엔진 실행 | `167` |
| 2 | (광장에서 글 읽는 소리가 올라온다) 들려요? 하스트 판사예요. 당신한테 하나만 물어 달랬어요. 그 사람들에게 물었느냐고. 나는 물었어요. | `lg_judge_free` 그리고 `lg_home` | → [q3_yes](#node-q3_yes) | 구현 완료 — 줄거리 시뮬레이션(alt, talk)* · 엔진 실행 | `167` |
| 3 | 당신한테 온 편지가 여섯 통 있어요. 부치지도 못한 거예요. 나는 다 읽었어요. 당신도 읽어야 해요. | `tl_roen_letters` | → [q3_yes](#node-q3_yes)<br>대답(도착 글 대신): 왕은 대꾸하지 않습니다. 해를 향해 뻗은 두 손 가운데 하나가, 편지를 받으려는 것처럼 당신 쪽으로 조금 움직였다가 멈춥니다. 「[sad]여섯 통을. [slow]…부치지도 못하고.[/slow][/sad]」 | 구현 완료 — 줄거리 시뮬레이션(alt, talk)* · 엔진 실행 | `167` |
| 4 | (이름을 적은 책을 편다. 줄이 모두 그어져 있다) 내가 끝낸 사람은 다 여기 있어요. 하나씩 소리 내서 읽었어요. 세금이라고 부른 적은 없고요. | [이름의 책: read] | → [q3_yes](#node-q3_yes) | 구현 완료 — 줄거리 시뮬레이션(alt, talk)* · 엔진 실행 | `167` |
| 5 | 이름의 책 마지막 장이 비어 있었죠. 나는 거기 쓸 이름을 하나도 안 가져왔어요. 여기까지 오면서, 하나도요. | [이름의 책: none] 그리고 `read_book_of_names` | → [q3_yes](#node-q3_yes)<br>대답(도착 글 대신): 왕이 당신의 빈손을 바라봅니다. 바늘 끝에는 바람 소리뿐입니다. 「[surprise][slow]…하나도 없다고.[/slow] 나는 그 마지막 장을 비워 두면서, 누구든 결국 채우게 될 거라고 생각했단다. 그렇구나. 비워 둘 수도 있는 것이었구나.[/surprise]」 | 구현 완료 — 줄거리 시뮬레이션(alt, talk)* · 엔진 실행 | `167` |
| 6 | 별로 안 다를지도 몰라요. 그래도 나는 누가 틀렸다고 하면 이 손을 멈출 거예요. 당신은 그 말을 들어 본 지 얼마나 됐어요? | 🎲 설득(매력) DC 20 | 성공 → [q3_yes](#node-q3_yes)<br>실패 → [q3_no](#node-q3_no)<br>대답(도착 글 대신): 왕이 대답하려고 입을 엽니다. 그런데 떠오르는 것이 없는지, 그대로 다뭅니다. 「[tired][slow]…모르겠구나.[/slow] 틀렸다고 말해 줄 사람들을 나는 이름으로만 읽고 있었으니. 그래, 오래되었어.[/tired]」<br>실패 대답: 왕이 부드럽게 웃습니다. 「[smile]방금 네게서 들었단다. [slow]그런데도 나는 멈추지 않는구나.[/slow] 너도 여기까지 오는 동안 그 말을 들었을 테고, 멈추지 않았지 않느냐. 조금은 다르기를 바랐단다, 나도.[/smile]」 | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk)* · 엔진 실행 | `167` |
| 7 | (내 손을 내려다본다. 대답하지 못한다) | — | → [q3_no](#node-q3_no) | 구현 완료 — 줄거리 시뮬레이션(solo)* · 엔진 실행 | `167` |

### node q3_ash

`data/dialogues/vesperon_last.json:168` · 화자 베스페론

> 낙인이 재가 되어 당신의 손등에서 떨어집니다. 재는 바람에 흩어지고, 왕은 그것이 다 사라질 때까지 눈으로 따라갑니다. 「[tired]…그래. [slow]남의 손으로는 안 되는 일이었구나.[/slow] 백마흔 해 동안 내 손으로도 못 한 일인데, 네게 시키려 했어.[/tired]」

도착 효과: 깃발 켬: [`king_q3`](../10_World_State_and_Flags/flags_klmn.md#king_q3) / 깃발 켬: [`mark_ash_fallen`](../10_World_State_and_Flags/flags_klmn.md#mark_ash_fallen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (재가 떨어진 손등을 문질러 본다. 맨살이다) | — | → [weigh](#node-weigh) | 구현 완료 — 엔진 실행 | `168` |

### node q3_yes

`data/dialogues/vesperon_last.json:169` · 화자 베스페론

> 왕은 대꾸하지 않습니다. 바늘 끝을 스치는 바람이, 당신 귀에는 누군가 이름을 읽는 소리처럼 들립니다. 「[slow]…그렇구나.[/slow]」

도착 효과: 깃발 켬: [`king_q3`](../10_World_State_and_Flags/flags_klmn.md#king_q3)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그의 손을 지켜본다) | — | → [weigh](#node-weigh) | 구현 완료 — 줄거리 시뮬레이션(alt, talk) · 엔진 실행 | `169` |

### node q3_no

`data/dialogues/vesperon_last.json:170` · 화자 베스페론

> 「[sad]그러면 너와 나는 다르지 않은 게로구나. [slow]조금은 다르기를 바랐단다, 나도.[/slow][/sad]」 왕의 목소리에 이겼다는 기색은 조금도 없습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그의 손을 지켜본다) | — | → [weigh](#node-weigh) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `170` |

### node weigh

`data/dialogues/vesperon_last.json:171` · 화자 베스페론

> [gold]종[/gold]이 한 번 웁니다. 왕은 두 손을 해를 향해 뻗은 채, 세 물음과 당신의 세 대답을 입속으로 되짚어 봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그의 손이 내려오기를 기다린다) | (`king_q1` 또는 `king_q2`) 그리고 (`king_q2` 또는 `king_q3`) 그리고 (`king_q1` 또는 `king_q3`) | → [yield](#node-yield) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk) · 엔진 실행 | `171` |
| 2 | (왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑는다) | `king_q1` 그리고 꺼짐(`king_q2`) 그리고 꺼짐(`king_q3`) | → [shaken](#node-shaken) | 구현 완료 — 엔진 실행 | `171` |
| 3 | (누가 값을 치르는지, 그 답만 닿았다. 칼을 뽑는다) | 꺼짐(`king_q1`) 그리고 `king_q2` 그리고 꺼짐(`king_q3`) | → [shaken](#node-shaken) | 구현 완료 — 엔진 실행 | `171` |
| 4 | (무엇이 다른지, 그 답만 닿았다. 칼을 뽑는다) | 꺼짐(`king_q1`) 그리고 꺼짐(`king_q2`) 그리고 `king_q3` | → [shaken](#node-shaken) | 구현 완료 — 엔진 실행 | `171` |
| 5 | (하나도 닿지 않았다. 칼을 뽑는다) | 꺼짐(`king_q1`) 그리고 꺼짐(`king_q2`) 그리고 꺼짐(`king_q3`) | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `171` |

### node shaken

`data/dialogues/vesperon_last.json:172` · 화자 베스페론 · **대화 끝**

> 해를 쥐고 있던 왕의 손 하나가 벌써 조금 풀려 있습니다. 「[sad]하나는 네 말이 맞았단다. 하나로 접기에는 [slow]내가 읽은 이름이 너무 많구나.[/slow] …이리 오너라.[/sad]」 그의 손에서 빛이 칼처럼 길어집니다. 그런데 그 칼끝이 흔들리고 있습니다.

도착 효과: 베스페론의 HP를 75%로 깎고 시작 / 깃발 켬: [`vesperon_fight`](../10_World_State_and_Flags/flags_stuv.md#vesperon_fight) / 전투 결과 깃발(베스페론이 쓰러지거나 물러나면): [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) / **전투 시작/적대**: 베스페론와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [yield](#node-yield) | greet「정원에서 당신 말을 끝까지 들었어요. 이번엔 당…」 → talk「그럼 물어보세요. 당신이 묻고 내가 답할게요.」 → q1「리네가 자라고 싶대요. 다섯 살은 이제 그만하고…」 → q1_yes「(다음 물음을 기다린다)」 → q2「(하스트의 인장이 찍힌 판결문을 편다) 왕은 백…」 → q2_yes「(마지막 물음을 기다린다)」 → q3「(손을 펴 보인다) 당신이 내민 손, 세 번 다…」 → q3_ash「(재가 떨어진 손등을 문질러 본다. 맨살이다)」 → weigh「(그의 손이 내려오기를 기다린다)」 | 깃발 켬: [`act3_vesperon_yielded`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_yielded)<br>경험치 +2000(맵별 배율 적용) |
| [sided](#node-sided) | greet「당신을 도울게요. 같이 멈춰요, 영영.」 | 깃발 켬: [`act3_sided_with_vesperon`](../10_World_State_and_Flags/flags_abc.md#act3_sided_with_vesperon) |
| [claim](#node-claim) | greet「그 손 내려요. 심지는 내 손에 있어요. 해는 …」 | 깃발 켬: [`act3_claimed_seat`](../10_World_State_and_Flags/flags_abc.md#act3_claimed_seat) |
| [fight](#node-fight) ⚔ | greet「더 들을 말 없어. (칼을 뽑는다)」 | 깃발 켬: [`vesperon_fight`](../10_World_State_and_Flags/flags_stuv.md#vesperon_fight)<br>전투 결과 깃발(베스페론이 쓰러지거나 물러나면): [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell)<br>**전투 시작/적대**: 베스페론와 그 세력 |
| [shaken](#node-shaken) ⚔ | greet「정원에서 당신 말을 끝까지 들었어요. 이번엔 당…」 → talk「그럼 물어보세요. 당신이 묻고 내가 답할게요.」 → q1「리네가 자라고 싶대요. 다섯 살은 이제 그만하고…」 → q1_yes「(다음 물음을 기다린다)」 → q2「당신도 나도 대신 정할 수 없어요. 치를 사람들…」(실패) → q2_no「(마지막 물음을 기다린다)」 → q3「별로 안 다를지도 몰라요. 그래도 나는 누가 틀…」(실패) → q3_no「(그의 손을 지켜본다)」 → weigh「(왜 끝나야 하는지, 그 답만 닿았다. 칼을 뽑…」 | 베스페론의 HP를 75%로 깎고 시작<br>깃발 켬: [`vesperon_fight`](../10_World_State_and_Flags/flags_stuv.md#vesperon_fight)<br>전투 결과 깃발(베스페론이 쓰러지거나 물러나면): [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell)<br>**전투 시작/적대**: 베스페론와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`knows_sunset_cost`](../10_World_State_and_Flags/flags_klmn.md#knows_sunset_cost) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 cost |
| [`act3_vesperon_yielded`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_yielded) | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 2 — 선택지 조건<br>컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 yielded<br>에필로그 `world/names_read` — 에필로그 장면<br>종 `bell_7` — 종이 울리는 조건 |
| [`act3_sided_with_vesperon`](../10_World_State_and_Flags/flags_abc.md#act3_sided_with_vesperon) | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 5 — 선택지 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 5 — 선택지 조건<br>컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 sided<br>종 `bell_7` — 종이 울리는 조건 |
| [`act3_claimed_seat`](../10_World_State_and_Flags/flags_abc.md#act3_claimed_seat) | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [sayra_last](../04_Dialogue_Database/sayra_last.md) — 이어지는 장면 조건<br>컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 claimed<br>종 `bell_7` — 종이 울리는 조건 |
| [`vesperon_fight`](../10_World_State_and_Flags/flags_stuv.md#vesperon_fight) | [해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 사용 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 사용 조건<br>컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함) |
| [`act3_vesperon_fell`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_fell) | 대화 [bruna_bell](../04_Dialogue_Database/bruna_bell.md) — 이어지는 장면 조건<br>대화 [iren_last](../04_Dialogue_Database/iren_last.md) — 이어지는 장면 조건<br>대화 [last_bell](../04_Dialogue_Database/last_bell.md) — 이어지는 장면 조건<br>대화 [last_bell/greet](../04_Dialogue_Database/last_bell.md#node-greet) 선택지 1 — 선택지 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_a` — 장치 작동 무리 진정 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_b` — 장치 작동 무리 진정 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_c` — 장치 작동 무리 진정 조건<br>[해시계탑](../02_World_and_Maps/gnomon.md) 물체·장치 `mirror_d` — 장치 작동 무리 진정 조건<br>컷신 `gnomon_king`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건(꺼져 있어야 함)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 fell<br>종 `bell_7` — 종이 울리는 조건 |
| [`king_q1`](../10_World_State_and_Flags/flags_klmn.md#king_q1) | 이 대화 안에서만 쓰임 |
| [`king_q2`](../10_World_State_and_Flags/flags_klmn.md#king_q2) | 이 대화 안에서만 쓰임 |
| [`king_q3`](../10_World_State_and_Flags/flags_klmn.md#king_q3) | 이 대화 안에서만 쓰임 |
| [`mark_ash_fallen`](../10_World_State_and_Flags/flags_klmn.md#mark_ash_fallen) | 퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 ash<br>에필로그 `last/ash` — 에필로그 장면 |
