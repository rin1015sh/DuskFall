# bandit_toll — 통행소 산적

| 항목 | 내용 |
|---|---|
| 화자 | 통행소 산적 / Toll Bandit |
| 인물 | [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | hostile |
| 규모 | 노드 10 · 선택지 11(조건 6, 판정 4) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 11/11 실행, 줄거리 시뮬레이션이 노드 5/10 방문 |
| 원본 | `data/dialogues/bandit_toll.json` |
| 기획 메모(원본 note_ko) | 잿개울 골짜기 다리 통행소: 산적 우두머리가 통행세를 요구한다. 통찰(자동)로 감시탑 두목을 겁낸다는 것을 알면 위협·기만이 열린다. 평화 해결은 통행소 산적만 중립(pacify) — 감시탑 산적은 따로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [통행소 산적](../03_NPC_Database/ashbrook_vale__toll_boss.md)에게 말 걸기(칸 73,72) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:740` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bandit_toll_passed` | [settled](#node-settled) | `data/dialogues/bandit_toll.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bandit_toll.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" bandit_toll_passed "| n7
  n0["greet<br/>「어이, 거기 서. 이 다리가 공짜로 보…"]
  n1(["let_pass<br/>「…쳇. 재수가 없으려니까. 지나가. 마…<br/>⚑bandit_toll_passed<br/>☮ 평화"])
  class n1 fin
  n2(["scared_pass<br/>「두, 두목이? 시발, 그걸 왜 이제 말…<br/>⚑bandit_toll_passed<br/>⚑tower_bluff<br/>☮ 평화"])
  class n2 fin
  n3(["flee<br/>산적 하나가 창을 내리자 나머지도 눈치를…<br/>⚑bandit_toll_passed<br/>☮ 평화"])
  class n3 fin
  n4(["paid<br/>「진작 그럴 것이지. 탑 근처엔 얼씬도 …<br/>금화-40<br/>⚑bandit_toll_passed<br/>☮ 평화"])
  class n4 fin
  n5(["angry<br/>「주둥이 놀리는 값은 따로 받아야겠네. …<br/>⚔ 전투"])
  class n5 fight
  n6(["fight<br/>「야, 느그 어미가 너 다리 밑에서 주웠…<br/>⚔ 전투"])
  class n6 fight
  n7(["settled<br/>「또 왜. 지나가라고 했잖아.」"])
  class n7 fin
  n8["tl_spear<br/>산적은 귀까지 빨개져서 슬그머니 창을 고…<br/>⚑tl_spear_said<br/>⚑captain_was_guard"]
  n9["tl_sack<br/>옆에 섰던 산적이 자루를 하나 들어 보더…<br/>⚑tl_sack_said"]
  n0 -->|"1. 성공: 물이 이렇게 얕은데 다리값을 내라…  설득 매력 DC 15 "| n1
  n0 -.->|"1. 실패: 물이 이렇게 얕은데 다리값을 내라…"| n5
  n0 -->|"🔒2. 성공: 탑의 두목이 우리를 불렀어. 늦으…  기만 매력 DC 12 "| n2
  n0 -.->|"🔒2. 실패: 탑의 두목이 우리를 불렀어. 늦으…"| n5
  n0 -->|"🔒3. 성공: 탑 위 두목한테 맞는 게 무섭지?…  위협 매력 DC 12 "| n3
  n0 -.->|"🔒3. 실패: 탑 위 두목한테 맞는 게 무섭지?…"| n5
  n0 -->|"4. 자, 받아. (금화 40닢)"| n4
  n0 -->|"5. 통행세는 칼끝으로 낼게. 누가 먼…"| n6
  n0 -->|"🔒6. 창을 거꾸로 쥐었네. 수비대에서 …"| n8
  n0 -->|"🔒7. 성공: 자루 셋 중에 하나가 가볍네. 두…  조사 지능 DC 12 "| n9
  n0 -.->|"🔒7. 실패: 자루 셋 중에 하나가 가볍네. 두…"| n5
  n0 -->|"🔒8. 나야, 나. 우리한테까지 다리값을…"| n1
  n0 -->|"🔒9. (탑 패거리의 얼굴로) 두목이 찾…"| n2
  n8 -->|"1. 고마워. 창은 이제 맞게 쥐었네."| n1
  n9 -->|"1. 무슨 자루? 우린 다리도 못 봤는…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bandit_toll.json:10` · 화자 통행소 산적

> 「[grin][shout]어이, 거기 서.[/shout] 이 다리가 공짜로 보이냐? 혼자든 떼거리든 금화 마흔 닢. 깎아 달란 놈은 물에 던진다.[/grin]」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`fears_captain`](../10_World_State_and_Flags/flags_def.md#fears_captain), 덧붙는 글:

> 산적은 말을 한마디 할 때마다 북쪽 언덕 위의 탑을 힐끔거립니다. 그러고 나면 목소리가 조금씩 더 커집니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물이 이렇게 얕은데 다리값을 내라고? 하류로 돌아가면 한 푼도 못 받을 텐데. | 🎲 설득(매력) DC 15 | 성공 → [let_pass](#node-let_pass)<br>실패 → [angry](#node-angry)<br>실패 대답: 「하류? 그래, 가 봐. 물에 허리까지 잠겨서 창 피하는 재주 있으면. …아니다, 뭘 기다려. [shout]지금 털어 버려![/shout]」 | 구현 완료 — 엔진 실행 | `11` |
| 2 | 탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고 전할게. | `fears_captain`<br>🎲 기만(매력) DC 12 | 성공 → [scared_pass](#node-scared_pass)<br>실패 → [angry](#node-angry)<br>실패 대답: 「두목이 불렀다고? 그랬으면 우리한테 먼저 말이 내려왔지. 안 내려왔거든. 감히 두목 이름을 팔아? [shout]개자식들, 주머니째 털어 버려![/shout]」 | 구현 완료 — 줄거리 시뮬레이션(min, side)* · 엔진 실행 | `12` |
| 3 | 탑 위 두목한테 맞는 게 무섭지? 두목은 저 위에 있고, 우리는 여기 있어. | `fears_captain`<br>🎲 위협(매력) DC 12 | 성공 → [flee](#node-flee)<br>실패 → [angry](#node-angry)<br>성공하면 배경 목표 달성(영감): `intimidate_foe`<br>실패 대답: 산적의 눈이 또 탑으로 올라갔다가 내려옵니다. 「[fear]그래, 무섭다. 그러니까 너희를 그냥 못 보내지. 빈손으로 올라가면 맞는 건 나거든. [shout]뭐 해, 털어![/shout][/fear]」 | 구현 완료 — 엔진 실행 | `13` |
| 4 | 자, 받아. (금화 40닢) | 금화 40 필요 | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 통행세는 칼끝으로 낼게. 누가 먼저 받을래? | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(min_fight, side_fight) · 엔진 실행 | `15` |
| 6 | 창을 거꾸로 쥐었네. 수비대에서 며칠 있었어? | ([직업: fighter] 또는 [배경: soldier]) 그리고 꺼짐(`tl_spear_said`) | → [tl_spear](#node-tl_spear) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |
| 7 | 자루 셋 중에 하나가 가볍네. 두목이 세 보면 누가 맞을까? | ([직업: rogue] 또는 [배경: criminal] 또는 [배경: urchin]) 그리고 꺼짐(`tl_sack_said`)<br>🎲 조사(지능) DC 12 | 성공 → [tl_sack](#node-tl_sack)<br>실패 → [angry](#node-angry)<br>실패 대답: 「가볍다고? 어느 게? …봐, 말 못 하지. 남의 자루나 훔쳐보고 이간질까지 하네. [shout]개자식들, 주머니째 털어 버려![/shout]」 | 구현 완료 — 엔진 실행 | `17` |
| 8 | 나야, 나. 우리한테까지 다리값을 받을 거야? | `charmed` | → [let_pass](#node-let_pass) | 구현 완료 — 엔진 실행 | `18` |
| 9 | (탑 패거리의 얼굴로) 두목이 찾아. 누가 다리에서 놀고 있냐고. | `disguised` | → [scared_pass](#node-scared_pass) | 구현 완료 — 줄거리 시뮬레이션(min, side)* · 엔진 실행 | `19` |

### node let_pass

`data/dialogues/bandit_toll.json:21` · 화자 통행소 산적 · **대화 끝**

> 「[wary]…쳇. 재수가 없으려니까. 지나가. 마음 바뀌기 전에 빨리.[/wary]」

도착 효과: 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) / 평화: 통행소 산적이(가) 중립이 됨

### node scared_pass

`data/dialogues/bandit_toll.json:22` · 화자 통행소 산적 · **대화 끝**

> 「[tremble]두, 두목이?[/tremble] 시발, 그걸 왜 이제 말해! 올라가, 얼른. …우리가 붙잡았단 말은 하지 말고. 어?」

도착 효과: 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) / 깃발 켬: [`tower_bluff`](../10_World_State_and_Flags/flags_stuv.md#tower_bluff) / 평화: 통행소 산적이(가) 중립이 됨

### node flee

`data/dialogues/bandit_toll.json:23` · 화자 통행소 산적 · **대화 끝**

> 산적 하나가 창을 내리자 나머지도 눈치를 보며 따라 내립니다. 다리로 가는 길이 열렸습니다. 「[wary]…두목한텐 아무도 안 지나갔다고 할 거야. 그러니까 너희도 닥치고 가.[/wary]」

도착 효과: 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) / 평화: 통행소 산적이(가) 중립이 됨

### node paid

`data/dialogues/bandit_toll.json:24` · 화자 통행소 산적 · **대화 끝**

> 「[proud]진작 그럴 것이지. 탑 근처엔 얼씬도 하지 마라. 거긴 돈으로도 안 돼.[/proud]」

도착 효과: 금화 -40 / 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) / 평화: 통행소 산적이(가) 중립이 됨

### node angry

`data/dialogues/bandit_toll.json:25` · 화자 통행소 산적 · **대화 끝**

> 「주둥이 놀리는 값은 따로 받아야겠네. [shout]개자식들, 주머니째 털어 버려![/shout]」

도착 효과: **전투 시작/적대**: 통행소 산적와 그 세력

### node fight

`data/dialogues/bandit_toll.json:26` · 화자 통행소 산적 · **대화 끝**

> 「[stern]야, 느그 어미가 너 다리 밑에서 주웠다고 하디? 잘됐네. 거기 도로 처박아 줄게.[/stern]」 그런데 웃는 놈이 하나도 없습니다. 다들 창을 얼마나 세게 쥐었는지 손마디가 하얗습니다. 「…뭘 봐, 시발. [shout]쳐! 치라고![/shout]」

도착 효과: **전투 시작/적대**: 통행소 산적와 그 세력

### node settled

`data/dialogues/bandit_toll.json:27` · 화자 통행소 산적 · **대화 끝**

> 「[stern]또 왜. 지나가라고 했잖아.[/stern]」

### node tl_spear

`data/dialogues/bandit_toll.json:28` · 화자 통행소 산적

> 산적은 귀까지 빨개져서 슬그머니 창을 고쳐 쥡니다. 「[sad]…석 달. 밥이 끊겨서 나왔어. 우리 두목은 스무 해 있었고. 취하면 [b]옛 순찰 노래[/b]를 불러. 그 노래 아는 놈한테는 술도 줘. …가. 그냥 지나가.[/sad]」

도착 효과: 깃발 켬: [`tl_spear_said`](../10_World_State_and_Flags/flags_stuv.md#tl_spear_said) / 깃발 켬: [`captain_was_guard`](../10_World_State_and_Flags/flags_abc.md#captain_was_guard)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워. 창은 이제 맞게 쥐었네. | — | → [let_pass](#node-let_pass) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `29` |

### node tl_sack

`data/dialogues/bandit_toll.json:31` · 화자 통행소 산적

> 옆에 섰던 산적이 자루를 하나 들어 보더니 얼굴이 굳습니다. 「[fear]…이거 언제부터 이랬어. 염병, 두목이 알면— [whisper]너희는 여기 안 왔어. 나는 자루를 안 들어 봤고.[/whisper][/fear]」

도착 효과: 깃발 켬: [`tl_sack_said`](../10_World_State_and_Flags/flags_stuv.md#tl_sack_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 자루? 우린 다리도 못 봤는데. | — | → [let_pass](#node-let_pass) | 구현 완료 — 엔진 실행 | `32` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [let_pass](#node-let_pass) | greet「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌…」(성공) | 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed)<br>평화: 통행소 산적이(가) 중립이 됨 |
| [scared_pass](#node-scared_pass) | greet「탑의 두목이 우리를 불렀어. 늦으면 네 탓이라고…」(성공) | 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed)<br>깃발 켬: [`tower_bluff`](../10_World_State_and_Flags/flags_stuv.md#tower_bluff)<br>평화: 통행소 산적이(가) 중립이 됨 |
| [flee](#node-flee) | greet「탑 위 두목한테 맞는 게 무섭지? 두목은 저 위…」(성공) | 깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed)<br>평화: 통행소 산적이(가) 중립이 됨 |
| [paid](#node-paid) | greet「자, 받아. (금화 40닢)」 | 금화 -40<br>깃발 켬: [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed)<br>평화: 통행소 산적이(가) 중립이 됨 |
| [angry](#node-angry) ⚔ | greet「물이 이렇게 얕은데 다리값을 내라고? 하류로 돌…」(실패) | **전투 시작/적대**: 통행소 산적와 그 세력 |
| [fight](#node-fight) ⚔ | greet「통행세는 칼끝으로 낼게. 누가 먼저 받을래?」 | **전투 시작/적대**: 통행소 산적와 그 세력 |
| [settled](#node-settled) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`fears_captain`](../10_World_State_and_Flags/flags_def.md#fears_captain) | 이 대화 안에서만 쓰임 |
| [`bandit_toll_passed`](../10_World_State_and_Flags/flags_abc.md#bandit_toll_passed) | 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 시작<br>퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 passed |
| [`tower_bluff`](../10_World_State_and_Flags/flags_stuv.md#tower_bluff) | 대화 [tower_captain/greet](../04_Dialogue_Database/tower_captain.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 bluff |
| [`tl_spear_said`](../10_World_State_and_Flags/flags_stuv.md#tl_spear_said) | 이 대화 안에서만 쓰임 |
| [`captain_was_guard`](../10_World_State_and_Flags/flags_abc.md#captain_was_guard) | 대화 [tower_captain/greet](../04_Dialogue_Database/tower_captain.md#node-greet) 선택지 2 — 선택지 조건 |
| [`tl_sack_said`](../10_World_State_and_Flags/flags_stuv.md#tl_sack_said) | 이 대화 안에서만 쓰임 |
