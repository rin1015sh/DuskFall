# lg_roen — 판사 로엔 하스트

| 항목 | 내용 |
|---|---|
| 화자 | 판사 로엔 하스트 / Judge Roen Hast |
| 인물 | [판사 로엔 하스트](../03_NPC_Database/lg_roen.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 16 · 선택지 28(조건 7, 판정 1) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 28/28 실행, 줄거리 시뮬레이션이 노드 9/16 방문 |
| 원본 | `data/dialogues/lg_roen.json` |
| 기획 메모(원본 note_ko) | sq_judge. 판결문을 완성(남는다) / 직접 데려감(광장에 선다) — 간수장에게 팔았으면 둘 다 못 한다. 판결문의 '모든 형을 멈춘다'가 타울을 푼다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)에게 말 걸기(칸 130,9) | 꺼짐(`lg_judge_free`) 그리고 꺼짐(`dead_lg_roen`) | `data/maps/lightless_gaol.json:182` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_sold` | [sold](#node-sold) | `data/dialogues/lg_roen.json:8` |
| 2 | `lg_roen_stay` | [waiting](#node-waiting) | `data/dialogues/lg_roen.json:8` |
| 3 | `lg_met_roen` | [again](#node-again) | `data/dialogues/lg_roen.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_roen.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_sold "| n10
  S -->|" lg_roen_stay "| n12
  S -->|" lg_met_roen "| n13
  n0["greet<br/>방에 촛불이 하나 켜져 있습니다. 이 감…"]
  n1["trial<br/>「피고 베스페론. 죄목은 하나였소. 백성…<br/>⚑lg_judge_known"]
  n2["rest<br/>판사가 손가락으로 제 이마를 톡톡 두드립…"]
  n3["out<br/>판사가 책에서 눈을 떼고 당신의 대답을 …"]
  n4["write<br/>판사는 반쪽을 촛불에 비춰 보더니, 그을…"]
  n5["seal<br/>판사가 인장을 받아 엄지로 자루를 쓸어 …"]
  n6["stays<br/>「형이 집행되기 전에 판사가 자리를 뜨면…"]
  n7["ask<br/>사각거리던 펜 소리가 멎습니다. 「내가 …"]
  n8["decline<br/>「듣기 좋은 말이오. 듣기 좋은 말을 믿…"]
  n9["come<br/>판사가 책을 탁 덮습니다. 십오 년 동안…"]
  n10["sold<br/>판사는 당신 얼굴을 보고, 빈손을 보고,…"]
  n11(["sold2<br/>판사가 그 액수를 종이에 받아 적습니다.…"])
  class n11 fin
  n12["waiting<br/>판사는 읽던 줄을 손가락으로 짚은 채 당…"]
  n13["again<br/>「방청인께서 돌아오셨군.」"]
  n14(["bye<br/>「서두를 것 없소. 여기서는 서른 줄이 …<br/>⚑lg_met_roen<br/>⚑lg_judge_known"])
  class n14 fin
  n15["tl_ink<br/>판사가 그제야 고개를 들어 당신을 봅니다…<br/>⚑tl_ink_said<br/>⚑tl_roen_letters"]
  n0 -->|"1. 왕을 재판하셨다면서요."| n1
  n0 -->|"2. 모시러 왔어요."| n3
  n0 -->|"🔒3. 서른 줄이면 종이 석 장에 잉크 …"| n15
  n1 -->|"1. 판결문의 나머지는 어디 있어요?"| n2
  n1 -->|"2. 그 얘기, 나가서 마저 해요. 모…"| n3
  n2 -->|"🔒1. (타다 만 반쪽을 내민다) 이거 …"| n4
  n2 -->|"2. 종이 말고, 직접 읽어 주세요. …"| n7
  n2 -->|"3. 찾아올게요."| n14
  n3 -->|"1. 판결문을 마저 써 주세요."| n2
  n3 -->|"2. 그 판결, 직접 읽어 주세요. 사…"| n7
  n4 -->|"🔒1. (보관실에서 가져온 인장을 건넨다…"| n5
  n4 -->|"2. (판결문을 받는다) 같이 가요."| n6
  n4 -->|"🔒3. 그걸 직접 읽어 주세요. 광장에서…"| n7
  n5 -->|"1. (봉인된 판결문을 받는다) 이제 …"| n6
  n7 -->|"🔒1. 도르나가 위에 있어요. 판사님이 …"| n9
  n7 -->|"2. 성공: 한 줄만 읽어도 돼요. 글이야 다…  설득 매력 DC 15 "| n9
  n7 -.->|"2. 실패: 한 줄만 읽어도 돼요. 글이야 다…"| n8
  n7 -->|"3. 그럼 써 주세요."| n2
  n8 -->|"🔒1. (타다 만 반쪽을 내민다)"| n4
  n8 -->|"2. 찾아올게요."| n14
  n10 -->|"1. 오백 골드요."| n11
  n13 -->|"🔒1. (그을린 반쪽을 촛불 옆에 내려놓…"| n4
  n13 -->|"2. 그 판결, 직접 읽어 주시면 안 …"| n7
  n13 -->|"3. 조금 더 찾아볼게요."| n14
  n15 -->|"1. (한 통을 펴 본다) 친구한테 쓰…"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_roen.json:11` · 화자 판사 로엔 하스트

> 방에 촛불이 하나 켜져 있습니다. 이 감옥에서 책을 읽으려고 켠 불은 이것뿐일 겁니다. 판사는 책에서 고개도 들지 않고 말합니다. 「앉으시오. 의자가 하나뿐이니 누가 앉을지는 그쪽에서 정하시고. 방청인은 오랜만이라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왕을 재판하셨다면서요. | — | → [trial](#node-trial) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 모시러 왔어요. | — | → [out](#node-out) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 서른 줄이면 종이 석 장에 잉크 반 병이에요. 나머지 반 병은 어디에 쓰셨어요? | ([직업: wizard] 또는 [직업: bard] 또는 [배경: sage]) 그리고 꺼짐(`tl_ink_said`) | → [tl_ink](#node-tl_ink) | 구현 완료 — 엔진 실행 | `14` |

### node trial

`data/dialogues/lg_roen.json:16` · 화자 판사 로엔 하스트

> 「[stern]피고 베스페론. 죄목은 하나였소. 백성의 끝을 세금으로 거두려 한 죄. 왕은 '내가 아니면 누가 갚느냐'고 물었지. 좋은 질문이오. 하지만 묻지 않고 거둔 순간, 그건 갚는 게 아니라 [b]빼앗는[/b] 거요. 의식 전날 그렇게 썼소. 그리고 여기.[/stern]」

도착 효과: 깃발 켬: [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 판결문의 나머지는 어디 있어요? | — | → [rest](#node-rest) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `17` |
| 2 | 그 얘기, 나가서 마저 해요. 모시러 왔어요. | — | → [out](#node-out) | 구현 완료 — 엔진 실행 | `18` |

### node rest

`data/dialogues/lg_roen.json:20` · 화자 판사 로엔 하스트

> 판사가 손가락으로 제 이마를 톡톡 두드립니다. 「여기. 하지만 종이가 있어야 판결이오. 머릿속에 있으면 의견이고. [b]앞 반쪽[/b]이 있으면 뒤는 지금이라도 쓰겠소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (타다 만 반쪽을 내민다) 이거 말씀이죠? | `lg_half` | → [write](#node-write) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `21` |
| 2 | 종이 말고, 직접 읽어 주세요. 광장에서. | — | → [ask](#node-ask) | 구현 완료 — 줄거리 시뮬레이션(side) · 엔진 실행 | `22` |
| 3 | 찾아올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `23` |

### node out

`data/dialogues/lg_roen.json:25` · 화자 판사 로엔 하스트

> 판사가 책에서 눈을 떼고 당신의 대답을 기다립니다. 「나가서 무엇을 하라고? 나는 걷는 것보다 쓰는 것을 잘하오. 밖은 아직 저녁이라지. 나 같은 사람은 몇 걸음 못 가 느려질 거요. 그걸 감수할 만한 일이면 말해 보시오.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 판결문을 마저 써 주세요. | — | → [rest](#node-rest)<br>대답(도착 글 대신): 판사가 그제야 책을 옆으로 밀어 둡니다. 「그건 걷지 않아도 되는 일이군. 뒷부분은 내 머릿속에 다 있소. 하지만 종이가 있어야 판결이오. 머릿속에 있으면 의견이고. [b]앞 반쪽[/b]이 있으면 뒤는 지금이라도 쓰겠소.」 | 구현 완료 — 엔진 실행 | `26` |
| 2 | 그 판결, 직접 읽어 주세요. 사람들 앞에서. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `27` |

### node write

`data/dialogues/lg_roen.json:29` · 화자 판사 로엔 하스트

> 판사는 반쪽을 촛불에 비춰 보더니, 그을음도 털지 않고 끊긴 자리부터 이어서 씁니다. 그사이에 십오 년이 지났는데도 글씨가 똑같습니다. 「…이에 본 법정은 왕이 거둔 것을 돌려줄 것을 명한다. 또한 이 판결이 읽히기까지 [gold]모든 형을 멈춘다.[/gold] [slow]로엔 하스트.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보관실에서 가져온 인장을 건넨다) | `lg_seal` | → [seal](#node-seal) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `30` |
| 2 | (판결문을 받는다) 같이 가요. | — | → [stays](#node-stays) | 구현 완료 — 엔진 실행 | `31` |
| 3 | 그걸 직접 읽어 주세요. 광장에서. | `lg_half` | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `32` |

### node seal

`data/dialogues/lg_roen.json:34` · 화자 판사 로엔 하스트

> 판사가 인장을 받아 엄지로 자루를 쓸어 봅니다. 얼마나 자주 쥐었는지 손때로 반들반들합니다. 「…이것까지 압수했더군. 물건이 무슨 죄라고.」 그러고는 촛농을 떨어뜨리고 인장을 꾹 누릅니다. 이제는 누구도 이것을 의견이라고 부르지 못할 겁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (봉인된 판결문을 받는다) 이제 같이 가요. | — | → [stays](#node-stays)<br>깃발 켬: [`lg_verdict_sealed`](../10_World_State_and_Flags/flags_klmn.md#lg_verdict_sealed) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `35` |

### node stays

`data/dialogues/lg_roen.json:37` · 화자 판사 로엔 하스트

> 「형이 집행되기 전에 판사가 자리를 뜨면 도망이 되오. 나는 여기서 기다리겠소. 읽거든 [b]문을 두드리시오. 세 번이면[/b] 알아듣지.」 판사는 그 말을 하고 다시 책을 폅니다. 초는 아직 반 넘게 남아 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (고개를 숙인다) | — | 깃발 켬: [`lg_verdict`](../10_World_State_and_Flags/flags_klmn.md#lg_verdict) / 깃발 켬: [`lg_roen_stay`](../10_World_State_and_Flags/flags_klmn.md#lg_roen_stay) / 경험치 +200(맵별 배율 적용) / 아이템 얻음: [로엔의 판결문](../07_Item_and_Equipment_Database/magic_accessories.md#roens_verdict) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `38` |

### node ask

`data/dialogues/lg_roen.json:40` · 화자 판사 로엔 하스트

> 사각거리던 펜 소리가 멎습니다. 「내가 느려지기 전에 끝까지 읽을 수 있겠소? 판결문은 [b]서른 줄[/b]이오.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 도르나가 위에 있어요. 판사님이 멈추면 그다음 줄부터 읽을 거예요. | (`lg_free_dorna` 또는 `lg_met_dorna`) | → [come](#node-come) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `41` |
| 2 | 한 줄만 읽어도 돼요. 글이야 다들 봤죠. 판사를 본 적이 없는 거예요. | 🎲 설득(매력) DC 15 | 성공 → [come](#node-come)<br>실패 → [decline](#node-decline) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `42` |
| 3 | 그럼 써 주세요. | — | → [rest](#node-rest) | 구현 완료 — 엔진 실행 | `43` |

### node decline

`data/dialogues/lg_roen.json:45` · 화자 판사 로엔 하스트

> 「[stern]듣기 좋은 말이오. 듣기 좋은 말을 믿고 내려온 사람이 이 층에 여럿 있소.[/stern]」 판사는 고개를 젓고 종이를 앞으로 당겨 놓습니다. 「반쪽을 가져오시오. 쓰는 건 할 수 있으니.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (타다 만 반쪽을 내민다) | `lg_half` | → [write](#node-write) | 구현 완료 — 엔진 실행 | `46` |
| 2 | 찾아올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `47` |

### node come

`data/dialogues/lg_roen.json:49` · 화자 판사 로엔 하스트

> 판사가 책을 탁 덮습니다. 십오 년 동안 늘 읽던 데를 접어 두었는데, 이번에는 접지 않았습니다. 「[stern][slow]…그렇다면 가야지.[/slow] 이건 두고 가겠소. 두드리면 조용해지는 물건인데, 광장은 조용할 필요가 없을 테니.[/stern]」 그러면서 당신 손에 묵직한 판사봉을 쥐여 줍니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 배수로에서 봬요. | — | 깃발 켬: [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) / 깃발 켬: [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) / 경험치 +200(맵별 배율 적용) / 아이템 얻음: [하스트의 판사봉](../07_Item_and_Equipment_Database/magic_weapons.md#judges_gavel) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `50` |

### node sold

`data/dialogues/lg_roen.json:52` · 화자 판사 로엔 하스트

> 판사는 당신 얼굴을 보고, 빈손을 보고, 촛불로 눈을 돌립니다. 「값을 받았군. [slow]얼마였소?[/slow] …기록해 두려는 거요. 판결이 얼마에 팔렸는지도 판결의 일부니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오백 골드요. | — | → [sold2](#node-sold2) | 구현 완료 — 엔진 실행 | `53` |
| 2 | (말없이 돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `54` |

### node sold2

`data/dialogues/lg_roen.json:56` · 화자 판사 로엔 하스트 · **대화 끝**

> 판사가 그 액수를 종이에 받아 적습니다. 「왕의 값치고는 싸군. 내 값치고는 비싸고.」

도착 효과: 대화 끝

### node waiting

`data/dialogues/lg_roen.json:57` · 화자 판사 로엔 하스트

> 판사는 읽던 줄을 손가락으로 짚은 채 당신을 맞습니다. 「아직이오? 괜찮소. 기다리는 데는 이력이 났으니.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 곧 읽을게요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `57` |

### node again

`data/dialogues/lg_roen.json:58` · 화자 판사 로엔 하스트

> 「방청인께서 돌아오셨군.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그을린 반쪽을 촛불 옆에 내려놓는다) | `lg_half` | → [write](#node-write) | 구현 완료 — 엔진 실행 | `59` |
| 2 | 그 판결, 직접 읽어 주시면 안 돼요? 사람들 앞에서. | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `60` |
| 3 | 조금 더 찾아볼게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `61` |

### node bye

`data/dialogues/lg_roen.json:63` · 화자 판사 로엔 하스트 · **대화 끝**

> 「서두를 것 없소. 여기서는 서른 줄이 하룻밤이니.」

도착 효과: 깃발 켬: [`lg_met_roen`](../10_World_State_and_Flags/flags_klmn.md#lg_met_roen) / 깃발 켬: [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) / 대화 끝

### node tl_ink

`data/dialogues/lg_roen.json:64` · 화자 판사 로엔 하스트

> 판사가 그제야 고개를 들어 당신을 봅니다. 「[sad][slow]…편지요.[/slow] 부치지 못할 것들. 왕에게 여섯 통.[/sad]」 그러고는 서랍을 드르륵 열어 보입니다. 「판결은 공문이고, 이건 사신이오. 읽으려거든 읽으시오.」

도착 효과: 깃발 켬: [`tl_ink_said`](../10_World_State_and_Flags/flags_stuv.md#tl_ink_said) / 깃발 켬: [`tl_roen_letters`](../10_World_State_and_Flags/flags_stuv.md#tl_roen_letters) / 경험치 +60(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (한 통을 펴 본다) 친구한테 쓰듯 쓰셨네요. 그런데도 재판을 하셨어요? | — | → [trial](#node-trial)<br>대답(도착 글 대신): 판사는 편지를 도로 접어 서랍에 넣습니다. 「친구한테 쓰듯 쓴다고 죄목이 빠지지는 않소. 피고 베스페론. 백성의 끝을 세금으로 거두려 한 죄. 왕은 '내가 아니면 누가 갚느냐'고 물었지. 좋은 질문이오. 하지만 묻지 않고 거둔 순간, 그건 갚는 게 아니라 [b]빼앗는[/b] 거요. 의식 전날 그렇게 썼소. 그리고 여기.」 | 구현 완료 — 엔진 실행 | `65` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sold2](#node-sold2) | sold「오백 골드요.」 | 대화 끝 |
| [bye](#node-bye) | again「조금 더 찾아볼게요.」 | 깃발 켬: [`lg_met_roen`](../10_World_State_and_Flags/flags_klmn.md#lg_met_roen)<br>깃발 켬: [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known)<br>대화 끝 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 이렌 콜 | 조건 없음(항상) | 묻지 않고 거두면 빼앗는 거라고 하시네요. …저도, 물은 적이 없어요. | `data/dialogues/lg_roen.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_judge_known`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_known) | 퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 시작<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 half |
| [`lg_verdict_sealed`](../10_World_State_and_Flags/flags_klmn.md#lg_verdict_sealed) | 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건(꺼져 있어야 함) |
| [`lg_verdict`](../10_World_State_and_Flags/flags_klmn.md#lg_verdict) | 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건<br>대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건<br>대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건<br>대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2 — 선택지 조건<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 written<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_written (완료) |
| [`lg_roen_stay`](../10_World_State_and_Flags/flags_klmn.md#lg_roen_stay) | 대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건<br>대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건<br>대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건 |
| [`lg_judge_free`](../10_World_State_and_Flags/flags_klmn.md#lg_judge_free) | 대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 1 — 선택지 조건(꺼져 있어야 함)<br>대화 [lg_bask/terms](../04_Dialogue_Database/lg_bask.md#node-terms) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [lg_taul/why](../04_Dialogue_Database/lg_taul.md#node-why) 선택지 1 — 선택지 조건<br>대화 [lg_taul/want](../04_Dialogue_Database/lg_taul.md#node-want) 선택지 2 — 선택지 조건<br>대화 [lg_taul/again](../04_Dialogue_Database/lg_taul.md#node-again) 선택지 1 — 선택지 조건<br>대화 [nl_cornel/what2](../04_Dialogue_Database/nl_cornel.md#node-what2) 선택지 1 — 선택지 조건<br>대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 2 — 선택지 조건<br>[왕도 칼레단](../02_World_and_Maps/calledan.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`lg_face_roen`) — 인물·적 등장 조건<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [판사 로엔 하스트](../03_NPC_Database/lg_roen.md)(`roen_wait`) — 인물·적 등장 조건<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 walks<br>퀘스트 [왕을 재판한 사람](../05_Quest_Database/sq_judge.md) — 퀘스트 단계 end_walks (완료) |
| [`lg_met_roen`](../10_World_State_and_Flags/flags_klmn.md#lg_met_roen) | 이 대화 안에서만 쓰임 |
| [`tl_ink_said`](../10_World_State_and_Flags/flags_stuv.md#tl_ink_said) | 이 대화 안에서만 쓰임 |
| [`tl_roen_letters`](../10_World_State_and_Flags/flags_stuv.md#tl_roen_letters) | 대화 [vesperon_last/q3](../04_Dialogue_Database/vesperon_last.md#node-q3) 선택지 3 — 선택지 조건 |
