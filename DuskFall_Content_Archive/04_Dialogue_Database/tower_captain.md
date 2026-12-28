# tower_captain — 두목 하르트 벤

| 항목 | 내용 |
|---|---|
| 화자 | 두목 하르트 벤 / Captain Hart Venn |
| 인물 | [두목 하르트 벤](../03_NPC_Database/tower_captain.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | hostile |
| 규모 | 노드 10 · 선택지 18(조건 4, 판정 3) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 18/18 실행, 줄거리 시뮬레이션이 노드 6/10 방문 |
| 원본 | `data/dialogues/tower_captain.json` |
| 기획 메모(원본 note_ko) | 잿개울 고원 탑의 산적 두목 하르트 벤. 옛 국경 수비대 하사. 말로 끝내면 싸움에서 나올 검을 제 손으로 준다(두 번 주지 않는다). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [두목 하르트 벤](../03_NPC_Database/tower_captain.md)에게 말 걸기(칸 82,21) | 조건 없음(항상) | `data/maps/ashbrook_vale.json:731` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/tower_captain.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>탑 그늘에 사내 하나가 앉아 칼날을 갈고…"]
  n1["bluffed<br/>「내가?」 칼을 갈던 사내가 웃음을 터뜨…"]
  n2["why<br/>「여기가 내 초소였다. 스무 해. 저 석…"]
  n3["no_rule<br/>「그런 규정 없어. 규정집은 내가 다 외…"]
  n4["money<br/>「밀린 봉급. 여섯 사람분. 셋은 뒈졌으…"]
  n5["song<br/>칼 가는 소리가 뚝 멎습니다. 그가 쉰 …"]
  n6(["stand_down<br/>그가 일어서서 옷깃을 여밉니다. 단추가 …<br/>⚑tower_stood_down<br/>＋longsword_plus_1<br/>☮ 평화"])
  class n6 fin
  n7(["paid<br/>그는 돈을 세지도 않고 자루 하나에 쓸어…<br/>금화-60<br/>⚑tower_paid_off<br/>☮ 평화"])
  class n7 fin
  n8(["leave_cold<br/>그가 부하들을 돌아봅니다. 하나는 많아야…<br/>⚑tower_driven_off<br/>☮ 평화"])
  class n8 fin
  n9(["fight<br/>「그래. 말은 다 했다.」 그가 숫돌을 …<br/>⚔ 전투"])
  class n9 fight
  n0 -->|"🔒1. 당신이 불렀다고 했더니 비켜 주던…"| n1
  n0 -->|"🔒2. (옛 순찰 노래의 첫 줄을 흥얼거…"| n5
  n0 -->|"3. 왜 하필 이 탑이에요?"| n2
  n0 -->|"4. 성공: 부하가 둘 남았네. 셈해 봐.  위협 매력 DC 15 "| n8
  n0 -.->|"4. 실패: 부하가 둘 남았네. 셈해 봐."| n9
  n0 -->|"5. 칼 다 갈았으면 일어나."| n9
  n0 -->|"🔒6. 애들 데리고 내려가요. 여기서 죽…"| n8
  n1 -->|"1. 왜 하필 이 탑이에요?"| n2
  n1 -->|"2. (다른 걸 묻는다)"| n0
  n2 -->|"🔒1. 해산하세요. 여태 그 말을 해 준…"| n6
  n2 -->|"2. 성공: 규정에는 있어요. 삼 년 동안 명…  역사 지능 DC 13 "| n6
  n2 -.->|"2. 실패: 규정에는 있어요. 삼 년 동안 명…"| n3
  n2 -->|"3. 다리에서 받은 돈으로 뭘 하려고요…"| n4
  n2 -->|"4. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (금화 60닢을 내려놓는다) 이걸…"| n7
  n4 -->|"2. 성공: 돈은 벌써 다 찼죠? 그런데도 못…  통찰 지혜 DC 14 "| n6
  n4 -.->|"2. 실패: 돈은 벌써 다 찼죠? 그런데도 못…"| n9
  n4 -->|"3. (다른 걸 묻는다)"| n0
  n5 -->|"1. 종이 울리면 문을 열어라."| n6
  n5 -->|"2. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/tower_captain.json:9` · 화자 두목 하르트 벤

> 탑 그늘에 사내 하나가 앉아 칼날을 갈고 있습니다. 당신들을 보고도 일어서지는 않습니다. 「[wary]다리에서 막혔어야 할 놈들이군. 우리 새끼들이 졸았거나, 너희 주둥이가 좋거나.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신이 불렀다고 했더니 비켜 주던데요. | `tower_bluff` | → [bluffed](#node-bluffed) | 구현 완료 — 엔진 실행 | `10` |
| 2 | (옛 순찰 노래의 첫 줄을 흥얼거린다) 일곱째 순찰, 해 기우는 쪽을… | (`captain_was_guard` 또는 [직업: bard] 또는 [배경: soldier]) | → [song](#node-song) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |
| 3 | 왜 하필 이 탑이에요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `12` |
| 4 | 부하가 둘 남았네. 셈해 봐. | 🎲 위협(매력) DC 15 | 성공 → [leave_cold](#node-leave_cold)<br>실패 → [fight](#node-fight)<br>실패 대답: 하르트가 정말로 부하들을 한 번 돌아봅니다. 그런데 겁먹은 얼굴이 아닙니다. 「[proud]둘이나 남았네. [b]혼자서도 지켰던 자리야.[/b][/proud]」 숫돌을 아주 조심스럽게 내려놓고 일어섭니다. 「스무 해다, 시발. 머릿수 모자란다고 비운 적은 없어. …[shout]다들 일어나! 근무다![/shout]」 | 구현 완료 — 엔진 실행 | `13` |
| 5 | 칼 다 갈았으면 일어나. | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `14` |
| 6 | 애들 데리고 내려가요. 여기서 죽을 나이들이 아니잖아요. | `charmed` | → [leave_cold](#node-leave_cold) | 구현 완료 — 엔진 실행 | `15` |

### node bluffed

`data/dialogues/tower_captain.json:17` · 화자 두목 하르트 벤

> 「[grin]내가?[/grin]」 칼을 갈던 사내가 웃음을 터뜨립니다. 「[grin]그 말에 비켜섰다고. 석 달을 가르쳤는데, 염병. …배짱은 마음에 든다. 앉아. 칼은 손 닿는 데 둬. 나도 그럴 거니까.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 하필 이 탑이에요? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `18` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `19` |

### node why

`data/dialogues/tower_captain.json:21` · 화자 두목 하르트 벤

> 「여기가 내 초소였다. 스무 해. 저 석상 보이나? 머리는 내가 떼었어. 해가 멈춘 이듬해에 봉급이 끊기고, 그다음 해엔 명령이 끊겼다. 해산하란 말도 없었어. 그 새끼들은 그냥, [shake]우릴 잊어 먹은 거야.[/shake]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해산하세요. 여태 그 말을 해 준 사람이 없었다면, 제가 할게요. | ([직업: fighter] 또는 [직업: paladin] 또는 [배경: soldier] 또는 [배경: noble]) | → [stand_down](#node-stand_down) | 구현 완료 — 엔진 실행 | `22` |
| 2 | 규정에는 있어요. 삼 년 동안 명령이 없으면, 초소의 마지막 하사가 스스로 해산을 명한다. | 🎲 역사(지능) DC 13 | 성공 → [stand_down](#node-stand_down)<br>실패 → [no_rule](#node-no_rule) | 구현 완료 — 엔진 실행 | `23` |
| 3 | 다리에서 받은 돈으로 뭘 하려고요? | — | → [money](#node-money) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `24` |
| 4 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `25` |

### node no_rule

`data/dialogues/tower_captain.json:27` · 화자 두목 하르트 벤

> 「그런 규정 없어. 규정집은 내가 다 외웠다.」 그는 다시 칼을 갈기 시작합니다. 그래도 화가 난 것 같지는 않습니다. 「[smile]…그래도 지어 준 놈은 네가 처음이군.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `28` |

### node money

`data/dialogues/tower_captain.json:30` · 화자 두목 하르트 벤

> 「밀린 봉급. 여섯 사람분. 셋은 뒈졌으니까 그 집에 보내야지. …계산은 정확해. 이자는 안 붙였어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 60닢을 내려놓는다) 이걸로 끝내요. | 금화 60 필요 | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `31` |
| 2 | 돈은 벌써 다 찼죠? 그런데도 못 떠나는 거잖아요. | 🎲 통찰(지혜) DC 14 | 성공 → [stand_down](#node-stand_down)<br>실패 → [fight](#node-fight)<br>실패 대답: 칼 가는 소리가 멎습니다. 아무래도 건드리면 안 될 데를 건드린 것 같습니다. 「[shake]네가 뭘 안다고 지껄여.[/shake] 못 떠나? 지키는 거다. 스무 해 지킨 자리야, 시발.」 하르트가 숫돌을 아주 조심스럽게 내려놓습니다. 「…[shout]다들 일어나! 근무다![/shout]」 | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `32` |
| 3 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `33` |

### node song

`data/dialogues/tower_captain.json:35` · 화자 두목 하르트 벤

> 칼 가는 소리가 뚝 멎습니다. 그가 쉰 목소리로 둘째 줄을 이어 부르고, 탑 위의 부하가 셋째 줄을 받습니다. 음은 하나도 맞지 않습니다. 「[sad][wave]…저녁이 오면 문을 닫고. 종이 울리면.[/wave][/sad]」 노래는 거기서 끊깁니다. 아직 [b]끝줄[/b]이 남았는데, 아무래도 당신이 부르기를 기다리는 것 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 종이 울리면 문을 열어라. | — | → [stand_down](#node-stand_down) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk, x_rite, x_walk) · 엔진 실행 | `36` |
| 2 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `37` |

### node stand_down

`data/dialogues/tower_captain.json:39` · 화자 두목 하르트 벤 · **대화 끝**

> 그가 일어서서 옷깃을 여밉니다. 단추가 두 개 떨어지고 없습니다. 「[stern]일곱째 초소, [drop]해산.[/drop][/stern]」 그런데 누구도 움직이지 않습니다. 「[sad]…해산이라니까, 이 새끼들아. [tremble]집에 가라고.[/tremble][/sad]」 갈라진 목소리로 그렇게 말하고, 그는 검을 칼집째 당신에게 내밉니다. 「관물이다. 반납할 데가 없으니 네가 받아.」

도착 효과: 깃발 켬: [`tower_stood_down`](../10_World_State_and_Flags/flags_stuv.md#tower_stood_down) / 아이템 얻음: [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) ×1 / 평화: 두목 하르트 벤이(가) 중립이 됨

### node paid

`data/dialogues/tower_captain.json:40` · 화자 두목 하르트 벤 · **대화 끝**

> 그는 돈을 세지도 않고 자루 하나에 쓸어 넣어 묶습니다. 「여섯 집에 열 닢씩. 됐군. …탑은 비울 테니 석상이나 잘 봐 줘. 머리는 [b]우물[/b]에 있다.」

도착 효과: 금화 -60 / 깃발 켬: [`tower_paid_off`](../10_World_State_and_Flags/flags_stuv.md#tower_paid_off) / 경험치 +50(맵별 배율 적용) / 평화: 두목 하르트 벤이(가) 중립이 됨

### node leave_cold

`data/dialogues/tower_captain.json:41` · 화자 두목 하르트 벤 · **대화 끝**

> 그가 부하들을 돌아봅니다. 하나는 많아야 열아홉쯤 되어 보입니다. 「[tired]…셈은 됐다. 너희가 이겼어. 이 새끼들 등은 찌르지 마라. [slow]아직 수염도 안 난 놈이야.[/slow][/tired]」 그들은 북쪽 비탈로 내려갑니다. 맨 뒤에 가던 그가 숫돌을 풀숲에 던져 버립니다.

도착 효과: 깃발 켬: [`tower_driven_off`](../10_World_State_and_Flags/flags_stuv.md#tower_driven_off) / 평화: 두목 하르트 벤이(가) 중립이 됨

### node fight

`data/dialogues/tower_captain.json:42` · 화자 두목 하르트 벤 · **대화 끝**

> 「[stern]그래. 말은 다 했다.[/stern]」 그가 숫돌을 내려놓습니다. 이상할 만큼 조심스러운 손길입니다. 「스무 해 지킨 자리야, 시발. 내주고 싶으면 진작 내줬지. …[shout]다들 일어나! 근무다![/shout]」

도착 효과: **전투 시작/적대**: 두목 하르트 벤와 그 세력

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [stand_down](#node-stand_down) | greet「(옛 순찰 노래의 첫 줄을 흥얼거린다) 일곱째 …」 → song「종이 울리면 문을 열어라.」 | 깃발 켬: [`tower_stood_down`](../10_World_State_and_Flags/flags_stuv.md#tower_stood_down)<br>아이템 얻음: [롱소드 +1](../07_Item_and_Equipment_Database/magic_weapons.md#longsword_plus_1) ×1<br>평화: 두목 하르트 벤이(가) 중립이 됨 |
| [paid](#node-paid) | greet「왜 하필 이 탑이에요?」 → why「다리에서 받은 돈으로 뭘 하려고요?」 → money「(금화 60닢을 내려놓는다) 이걸로 끝내요.」 | 금화 -60<br>깃발 켬: [`tower_paid_off`](../10_World_State_and_Flags/flags_stuv.md#tower_paid_off)<br>경험치 +50(맵별 배율 적용)<br>평화: 두목 하르트 벤이(가) 중립이 됨 |
| [leave_cold](#node-leave_cold) | greet「부하가 둘 남았네. 셈해 봐.」(성공) | 깃발 켬: [`tower_driven_off`](../10_World_State_and_Flags/flags_stuv.md#tower_driven_off)<br>평화: 두목 하르트 벤이(가) 중립이 됨 |
| [fight](#node-fight) ⚔ | greet「부하가 둘 남았네. 셈해 봐.」(실패) | **전투 시작/적대**: 두목 하르트 벤와 그 세력 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tower_stood_down`](../10_World_State_and_Flags/flags_stuv.md#tower_stood_down) | 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tower_dismissed<br>에필로그 `regions/seventh_post` — 에필로그 장면<br>사건 장부 `d_tower_stood_down` — 사건 장부 |
| [`tower_paid_off`](../10_World_State_and_Flags/flags_stuv.md#tower_paid_off) | 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tower_paid<br>사건 장부 `d_tower_paid_off` — 사건 장부 |
| [`tower_driven_off`](../10_World_State_and_Flags/flags_stuv.md#tower_driven_off) | 퀘스트 [다리 통행소의 산적](../05_Quest_Database/ashbrook_toll.md) — 퀘스트 단계 tower_ran<br>사건 장부 `d_tower_driven_off` — 사건 장부 |
