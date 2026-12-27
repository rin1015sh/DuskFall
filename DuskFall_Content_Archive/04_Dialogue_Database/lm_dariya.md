# lm_dariya — 빚꾼 다리야

| 항목 | 내용 |
|---|---|
| 화자 | 빚꾼 다리야 / Dariya, a Debtor |
| 인물 | [다리야](../03_NPC_Database/dariya.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 17(조건 2, 판정 1) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 3/12 방문 |
| 원본 | `data/dialogues/lm_dariya.json` |
| 기획 메모(원본 note_ko) | 7 빌린 하루. 갚음(paid)·계약의 구멍(loophole)·장부(stolen)·투기장(won)·조합이 사라짐(voided) — 어느 길이든 lm_dariya_free. 3막 칼레단에 온다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [다리야](../03_NPC_Database/dariya.md)에게 말 걸기(칸 23,29) | 꺼짐(`lm_dariya_lost`) 그리고 꺼짐(`dead_dariya`) | `data/maps/lent_market.json:242` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_dariya_free` 그리고 꺼짐(`lm_day_repaid`) | [thanks](#node-thanks) | `data/dialogues/lm_dariya.json:8` |
| 2 | `lm_dariya_free` 그리고 `lm_sand_burned` | [still](#node-still) | `data/dialogues/lm_dariya.json:8` |
| 3 | `lm_dariya_free` | [later](#node-later) | `data/dialogues/lm_dariya.json:8` |
| 4 | `lm_market_freed` | [void](#node-void) | `data/dialogues/lm_dariya.json:8` |
| 5 | `lm_dariya_met` | [again](#node-again) | `data/dialogues/lm_dariya.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_dariya.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_dariya_free  그리고 꺼짐( lm_day_repaid )"| n8
  S -->|" lm_dariya_free  그리고  lm_sand_burned "| n10
  S -->|" lm_dariya_free "| n9
  S -->|" lm_market_freed "| n7
  S -->|" lm_dariya_met "| n5
  n0["greet<br/>다리야가 누워 있는 동생의 발을 주무르고…"]
  n1["pulse<br/>맥이 한 번 뛰고, 끊겼나 싶을 때 다시…"]
  n2["debt<br/>다리야가 이야기를 꺼내며 동생의 이불을 …<br/>⚑lm_dariya_met"]
  n3["ways<br/>「돈으로 갚으면 금화 삼백이요. 계약서는…"]
  n4["know<br/>다리야는 말없이 유스의 손을 끌어다 손톱…"]
  n5["again<br/>다리야는 고개도 들지 않습니다. 동생이 …"]
  n6["burn<br/>다리야는 장부를 펴 보지도 않고 통째로 …<br/>⚑lm_dariya_free<br/>⚑lm_dariya_stolen"]
  n7["void<br/>「조합이 없으면 빚도 없대요. 삼천 하루…<br/>⚑lm_dariya_free<br/>⚑lm_dariya_voided"]
  n8["thanks<br/>다리야가 작은 유리병을 내밉니다. 안에 …"]
  n9["later<br/>유스가 일어나 앉아 물을 마시고 있습니다…"]
  n10["still<br/>유스는 물그릇을 든 채 그대로 멈춰 있습…"]
  n11(["bye<br/>다리야는 다시 동생 쪽으로 몸을 돌려 숨…<br/>⚑lm_dariya_met"])
  class n11 fin
  n0 -->|"1. 무슨 일이 있었어요?"| n2
  n0 -->|"2. 성공: (유스의 맥을 짚는다)  의학 지혜 DC 12 "| n1
  n0 -.->|"2. 실패: (유스의 맥을 짚는다)"| n2
  n0 -->|"3. 쉬어요. 나중에 올게요."| n11
  n1 -->|"1. 어쩌다 이렇게 됐어요?"| n2
  n2 -->|"1. 조합장하고 얘기해 볼게요."| n3
  n2 -->|"2. 딱 하루가 삼천? 계약서는 있어요…"| n3
  n2 -->|"🔒3. 모래를 뭘로 만드는지 알아요. 손…"| n4
  n3 -->|"1. 기다려요. 그중 하나는 될 거예요…"| n11
  n4 -->|"1. 그러려면 빚부터 풀어야죠. 방법이…"| n3
  n5 -->|"🔒1. (빚 장부를 건넨다)"| n6
  n5 -->|"2. 방법이 뭐가 있다고 했죠?"| n3
  n5 -->|"3. 금방 올게요."| n11
  n6 -->|"1. 망은 봐 줄게요."| n8
  n7 -->|"1. 하나면 갚을 만하네요."| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_dariya.json:11` · 화자 빚꾼 다리야

> 다리야가 누워 있는 동생의 발을 주무르고 있습니다. 동생 입가에 물그릇이 닿아 있는데, 물은 아직 넘어가지 않았습니다. 「유스가 어제 '물'이라고 했어요. 그제 시작한 말이에요. 살 거 없어요. 팔 것도 없고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 무슨 일이 있었어요? | — | → [debt](#node-debt) | 구현 완료 — 엔진 실행 | `11` |
| 2 | (유스의 맥을 짚는다) | 🎲 의학(지혜) DC 12 | 성공 → [pulse](#node-pulse)<br>실패 → [debt](#node-debt)<br>실패 대답: 손목을 짚어 보지만 당신은 맥을 찾지 못합니다. 다리야가 당신 손을 조용히 밀어내고 이불을 고쳐 덮어 줍니다. 「뛰어요. 느려서 그래요. 유스가 밀밭에서 넘어졌어요. 업고 오느라 하루를 빌렸죠. [b]딱 하루[/b]요. 갚으러 갔더니 삼천 하루래요. 해가 안 져서 날짜를 자기들이 센다나. 못 갚으면 유스를 '맡아 준대요'. 맡아서 뭘 하느냐고 세 번 물었는데 세 번 다 웃기만 했어요.」 | 구현 완료 — 엔진 실행 | `11` |
| 3 | 쉬어요. 나중에 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node pulse

`data/dialogues/lm_dariya.json:12` · 화자 빚꾼 다리야

> 맥이 한 번 뛰고, 끊겼나 싶을 때 다시 한 번 뜁니다. 유스는 죽은 것도 아니고 굳은 것도 아닙니다. 곁에 모래등 하나만 있으면 돌아올 수 있는 빠르기입니다. 옆에서는 다리야가 손가락을 꼽으며 같이 세고 있었습니다. 「스물둘이죠? 어제는 스물이었어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어쩌다 이렇게 됐어요? | — | → [debt](#node-debt)<br>경험치 +20(맵별 배율 적용) | 구현 완료 — 엔진 실행 | `12` |

### node debt

`data/dialogues/lm_dariya.json:13` · 화자 빚꾼 다리야

> 다리야가 이야기를 꺼내며 동생의 이불을 고쳐 덮어 줍니다. 「유스가 밀밭에서 넘어졌어요. 업고 오느라 하루를 빌렸죠. [b]딱 하루[/b]요. 갚으러 갔더니 삼천 하루래요. 해가 안 져서 날짜를 자기들이 센다나. 못 갚으면 유스를 '맡아 준대요'. 맡아서 뭘 하느냐고 세 번 물었는데 세 번 다 웃기만 했어요.」

도착 효과: 깃발 켬: [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 조합장하고 얘기해 볼게요. | — | → [ways](#node-ways) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 딱 하루가 삼천? 계약서는 있어요? | — | → [ways](#node-ways) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 모래를 뭘로 만드는지 알아요. 손 놓고, 앉아서 들어요. | (`lm_nail` 또는 `lm_sift_seen` 또는 `lm_bern_told`) | → [know](#node-know) | 구현 완료 — 엔진 실행 | `13` |

### node ways

`data/dialogues/lm_dariya.json:14` · 화자 빚꾼 다리야

> 「[smile]돈으로 갚으면 금화 삼백이요. 계약서는 회관 위층에 있대요. 빚 장부는 지하 금고에 있고. 투기장에서 세 판을 이기면 뭐든 하나 준다는데, 제가 이기겠어요?[/smile]」 다리야는 말해 놓고 스스로도 우스운지 웃고 맙니다. 「도와준 사람 이름은 적어 둘게요. 저는 빌린 건 갚아요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 기다려요. 그중 하나는 될 거예요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `14` |

### node know

`data/dialogues/lm_dariya.json:15` · 화자 빚꾼 다리야

> 다리야는 말없이 유스의 손을 끌어다 손톱을 하나하나 만져 봅니다. 「[sad][slow]…그럼 저는 뭘 빌린 거예요.[/slow][/sad]」 그러고는 그 손을 이불 밑에 넣고, 누가 꺼내 갈까 봐 겁나는 사람처럼 이불 끝을 꼭 여밉니다. 「[stern]갚을게요. 조합 말고, 그 사람들한테요.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그러려면 빚부터 풀어야죠. 방법이 뭐가 있어요? | — | → [ways](#node-ways) | 구현 완료 — 엔진 실행 | `15` |

### node again

`data/dialogues/lm_dariya.json:16` · 화자 빚꾼 다리야

> 다리야는 고개도 들지 않습니다. 동생이 숨을 한 번 쉬고 다음 숨을 쉴 때까지를 세고 있습니다. 「스물넷이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (빚 장부를 건넨다) | `lm_ledger` 그리고 꺼짐(`lm_dariya_free`) | → [burn](#node-burn) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 방법이 뭐가 있다고 했죠? | — | → [ways](#node-ways) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 금방 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `16` |

### node burn

`data/dialogues/lm_dariya.json:17` · 화자 빚꾼 다리야

> 다리야는 장부를 펴 보지도 않고 통째로 난로에 넣습니다. 여인숙이 조용해지더니, 사람들이 하나씩 난롯가로 모여듭니다. 조합이 쓴 글씨도 빚꾼이 쓴 글씨도 똑같이 타들어 갑니다. 다 타는 것을 보고 다리야가 일어섭니다. 「모래등 하나 훔쳐 올게요. 이제 도둑 소리 들어도 되니까.」

도착 효과: 깃발 켬: [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) / 깃발 켬: [`lm_dariya_stolen`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_stolen)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 망은 봐 줄게요. | — | → [thanks](#node-thanks) | 구현 완료 — 엔진 실행 | `17` |

### node void

`data/dialogues/lm_dariya.json:18` · 화자 빚꾼 다리야

> 「[sad]조합이 없으면 빚도 없대요. 삼천 하루가 없어졌어요. 하나도 안 가벼워요. 이상하죠. 그래도 [b]하나[/b]는 진짜로 빌렸으니까.[/sad]」

도착 효과: 깃발 켬: [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) / 깃발 켬: [`lm_dariya_voided`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_voided)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 하나면 갚을 만하네요. | — | → [thanks](#node-thanks) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `18` |

### node thanks

`data/dialogues/lm_dariya.json:19` · 화자 빚꾼 다리야

> 다리야가 작은 유리병을 내밉니다. 안에 호박빛 모래가 한 줌 들어 있는데, 받아 드니 거의 무게가 없습니다. 「제가 품삯으로 모은 거예요. [gold]제 하루[/gold]요. 아무한테서도 안 깎았어요. 이걸로 다 갚은 건 아니에요. 어디로 가요? 칼레단? 알았어요. 거기로 갈게요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 깃발 켬: [`lm_day_repaid`](../10_World_State_and_Flags/flags_klmn.md#lm_day_repaid) / 아이템 얻음: [빌린 하루](../07_Item_and_Equipment_Database/item_potion.md#lent_day) ×1 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `19` |

### node later

`data/dialogues/lm_dariya.json:20` · 화자 빚꾼 다리야

> 유스가 일어나 앉아 물을 마시고 있습니다. 다리야는 그 모습을 보느라 제 물이 쏟아지는 줄도 모릅니다. 「[smile]사흘만 더 있다 갈 거예요. 걷는 연습 시키고요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 천천히 해요. 이제 시간 있잖아요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `20` |

### node still

`data/dialogues/lm_dariya.json:21` · 화자 빚꾼 다리야

> 유스는 물그릇을 든 채 그대로 멈춰 있습니다. 곁에 앉은 다리야가 그릇에 앉은 먼지를 닦아 냅니다. 「[sad]등이 꺼지고 나서 반나절은 버텼어요. 마지막 말이 '괜찮아'였어요. 하루 반 걸려서 했어요. 원망 안 해요. [tremble]…아니, 해요.[/tremble] 그래도 거기 있던 사람들이 밭으로 돌아가는 건 봤어요. 칼레단에는 갈 거예요. 해가 지면 애가 물을 마저 마실 테니까.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 꼭 지게 할게요. 물 식기 전에요. | — | 깃발 켬: [`lm_yus_promise`](../10_World_State_and_Flags/flags_klmn.md#lm_yus_promise) / 대화 끝 | 구현 완료 — 엔진 실행 | `21` |

### node bye

`data/dialogues/lm_dariya.json:22` · 화자 빚꾼 다리야 · **대화 끝**

> 다리야는 다시 동생 쪽으로 몸을 돌려 숨을 세기 시작합니다.

도착 효과: 깃발 켬: [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | again「금방 올게요.」 | 깃발 켬: [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met) |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 티스 마르로우 | 꺼짐(`lm_dariya_free`) | 봤어? 또 세고 있어. 포기한 손님은 안 세거든. 저 사람, 아직 안 졌어. | `data/dialogues/lm_dariya.json:9` |
| 레오닉 바르탄 | `lm_day_repaid` | 저희 이름을 적어 두시겠답니다. 갚으시려고요. 저희 집 장부에는 저희에게 갚을 사람의 이름만 있었습니다. | `data/dialogues/lm_dariya.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_dariya_met`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_met) | 대화 [lm_arrive](../04_Dialogue_Database/lm_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건<br>대화 [lm_orven/later](../04_Dialogue_Database/lm_orven.md#node-later) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건<br>대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 맵 변화 `lm_dariya_met` — 맵 변화: mark<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 시작<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 met |
| [`lm_dariya_free`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_free) | 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_square`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [다리야](../03_NPC_Database/dariya.md)(`dariya_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [장터에서 온 빚꾼](../03_NPC_Database/calledan__lm_debtor_square.md)(`lm_debtor_gate`) — 인물·적 등장 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `gate_square` — 아군 참전 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md) 아군 참전 `square` — 아군 참전 조건<br>[하루장터](../02_World_and_Maps/lent_market.md)의 [유스](../03_NPC_Database/yus.md)(`yus_well`) — 인물·적 등장 조건<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_slow` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `yus_still` — 굳은 사람·장면 인물 등장 조건 |
| [`lm_dariya_stolen`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_stolen) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 stolen (완료)<br>사건 장부 `d_lm_dariya_stolen` — 사건 장부 |
| [`lm_dariya_voided`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_voided) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 voided (완료) |
| [`lm_day_repaid`](../10_World_State_and_Flags/flags_klmn.md#lm_day_repaid) | 이 대화 안에서만 쓰임 |
| [`lm_yus_promise`](../10_World_State_and_Flags/flags_klmn.md#lm_yus_promise) | ⚠ 쓰는 곳 없음 |
