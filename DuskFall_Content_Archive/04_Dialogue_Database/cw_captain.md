# cw_captain — 카락 검은손

| 항목 | 내용 |
|---|---|
| 화자 | 카락 검은손 / Karak Blackhand |
| 인물 | [카락 검은손](../03_NPC_Database/cw_captain.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 14 · 선택지 29(조건 5, 판정 4) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 29/29 실행, 줄거리 시뮬레이션이 노드 7/14 방문 |
| 원본 | `data/dialogues/cw_captain.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 우두머리 — 얼어붙은 여울의 아이들에게 보낼 숯이 필요하다. 흥정·위협·싸움. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)에게 말 걸기(칸 15,13) | 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_cw_captain`) | `data/maps/charcoal_wood.json:123` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_deal` | [after](#node-after) | `data/dialogues/cw_captain.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_captain.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_deal "| n13
  n0["greet<br/>홉고블린이 불 옆에서 털실과 싸우고 있습…"]
  n1["yarn<br/>「아무것도 아니다.」 털실이 등 뒤에서 …"]
  n2["why<br/>「겨울.」 카락이 불에 장작을 하나 넣습…"]
  n3["truth<br/>한참 불만 봅니다. 「북쪽 여울이 얼었다…<br/>⚑cw_truth<br/>⚑cw_mittens"]
  n4["mirror<br/>불똥이 튑니다. 카락은 피하지 않습니다.…"]
  n5["bargain<br/>「사람이 고블린한테 숯을 판다고.」 비웃…"]
  n6["doubt<br/>「못 믿는다. 믿었다가 둘을 잃었다.」 …"]
  n7["empty<br/>카락이 아무 말도 하지 않습니다. 병사 …"]
  n8["threat<br/>「끝이라고.」 카락이 웃지 않고 말합니다…"]
  n9(["deal<br/>카락이 새까만 손을 내밉니다. 잡고 나니…<br/>⚑cw_deal<br/>⚑cw_free"])
  class n9 fin
  n10(["drove<br/>카락이 주위를 봅니다. 남은 병사를 세는…<br/>⚑cw_drove<br/>⚑cw_free"])
  class n10 fin
  n11(["war<br/>「그래. 그럼 셈은 이걸로 하지.」 도끼…<br/>⚔ 전투"])
  class n11 fight
  n12(["leave<br/>「문은 들어온 데로.」 등 뒤에서 털실 …"])
  class n12 fin
  n13(["after<br/>「마고라는 여자.」 카락이 불을 봅니다.…"])
  class n13 fin
  n0 -->|"1. 등 뒤에 그건 뭐지?"| n1
  n0 -->|"2. 숯이 왜 그렇게 많이 필요하지?"| n2
  n0 -->|"🔒3. 썰매에서 장갑을 봤어. 마흔 켤레…"| n3
  n0 -->|"🔒4. 숯광이 비었을 텐데. 내려가 봤나…"| n7
  n0 -->|"5. 사람들을 풀어 줘. 아니면 여기서…"| n8
  n0 -->|"6. (물러난다)"| n12
  n1 -->|"1. 누구한테 줄 건데?"| n3
  n1 -->|"2. 숯도 그 사람들한테 가는 거야?"| n3
  n2 -->|"1. 여기는 겨울이 아닌데."| n3
  n2 -->|"2. 사람들부터 풀어 줘."| n8
  n3 -->|"1. 그럼 처음부터 그렇게 말했어야지.…"| n5
  n3 -->|"2. 남의 아이를 가두고 네 아이를 살…"| n4
  n3 -->|"3. 그래도 네가 한 일은 끝이 있어야…"| n11
  n4 -->|"1. 풀어 주고, 품삯을 줘. 마고는 …"| n5
  n4 -->|"2. 그 말은 갇힌 사람들한테 해."| n5
  n5 -->|"1. 성공: 팔 거야. 내가 가서 말할게.  설득 매력 DC 13 "| n9
  n5 -.->|"1. 실패: 팔 거야. 내가 가서 말할게."| n6
  n5 -->|"🔒2. (벙어리장갑의 엄지 하나를 풀어 …"| n9
  n5 -->|"3. 싫으면 싸우든가."| n11
  n6 -->|"1. 그럼 내가 보증을 서지. (금화 …"| n9
  n6 -->|"🔒2. 숯광은 벌써 비었어. 셈을 다시 …"| n9
  n6 -->|"3. 성공: 셈을 하나 빼먹었네. 네가 여기서…  위협 매력 DC 14 "| n10
  n6 -.->|"3. 실패: 셈을 하나 빼먹었네. 네가 여기서…"| n11
  n6 -->|"4. (물러난다)"| n12
  n7 -->|"1. 아무도. 이제 왜 숯이 필요한지 …"| n3
  n7 -->|"2. 이제 네 차례야."| n11
  n7 -->|"3. 성공: 짐 싸. 숯은 반만 가져가고.  위협 매력 DC 13 "| n10
  n7 -.->|"3. 실패: 짐 싸. 숯은 반만 가져가고."| n11
  n8 -->|"1. 성공: 네 편 오우거도 배가 고프던데.  위협 매력 DC 15 "| n10
  n8 -.->|"1. 실패: 네 편 오우거도 배가 고프던데."| n11
  n8 -->|"2. 거기가 어딘데?"| n3
  n8 -->|"3. (무기를 뽑는다)"| n11
  n8 -->|"🔒4. 사흘 뒤 일은 사흘 뒤에 생각해.…"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_captain.json:10` · 화자 카락 검은손

> 홉고블린이 불 옆에서 털실과 싸우고 있습니다. 당신을 보자 아주 천천히 등 뒤로 감춥니다. 손이 손목까지 새까맣습니다. 「사러 왔다고. 숯은 안 판다. 사람도 안 팔고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 등 뒤에 그건 뭐지? | — | → [yarn](#node-yarn) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 숯이 왜 그렇게 많이 필요하지? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 썰매에서 장갑을 봤어. 마흔 켤레. | `cw_mittens` | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 숯광이 비었을 텐데. 내려가 봤나? | `cw_free` | → [empty](#node-empty) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 사람들을 풀어 줘. 아니면 여기서 끝이야. | — | → [threat](#node-threat) | 구현 완료 — 엔진 실행 | `10` |
| 6 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node yarn

`data/dialogues/cw_captain.json:11` · 화자 카락 검은손

> 「[stern]아무것도 아니다.[/stern]」 털실이 등 뒤에서 굴러 나옵니다. 뜨다 만 벙어리장갑입니다. 엄지가 두 개입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누구한테 줄 건데? | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `11` |
| 2 | 숯도 그 사람들한테 가는 거야? | — | → [truth](#node-truth) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `11` |

### node why

`data/dialogues/cw_captain.json:12` · 화자 카락 검은손

> 「겨울.」 카락이 불에 장작을 하나 넣습니다. 더 말할 생각이 없어 보입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 여기는 겨울이 아닌데. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 사람들부터 풀어 줘. | — | → [threat](#node-threat) | 구현 완료 — 엔진 실행 | `12` |

### node truth

`data/dialogues/cw_captain.json:13` · 화자 카락 검은손

> 한참 불만 봅니다. 「북쪽 여울이 얼었다. 열다섯 해 전에. 안 녹는다. 우리는 거기서 태어난 놈들을 거기에 두고 왔다. 걸을 만큼 크지 못해서.」 카락이 손을 폅니다. 「[drop]마흔하나.[/drop] 숯 한 썰매가 닷새다.」

도착 효과: 깃발 켬: [`cw_truth`](../10_World_State_and_Flags/flags_abc.md#cw_truth) / 깃발 켬: [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 처음부터 그렇게 말했어야지. 값을 치르고 사. | — | → [bargain](#node-bargain) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 2 | 남의 아이를 가두고 네 아이를 살리겠다고? | — | → [mirror](#node-mirror) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 그래도 네가 한 일은 끝이 있어야 해. (무기를 뽑는다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `13` |

### node mirror

`data/dialogues/cw_captain.json:14` · 화자 카락 검은손

> 불똥이 튑니다. 카락은 피하지 않습니다. 「…매일 내려가서 손을 봤다. [slow]안 텄더군.[/slow] 그걸 보고 나면 밥이 안 넘어갔다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 풀어 주고, 품삯을 줘. 마고는 셈이 되는 사람이야. | — | → [bargain](#node-bargain) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 그 말은 갇힌 사람들한테 해. | — | → [bargain](#node-bargain) | 구현 완료 — 엔진 실행 | `14` |

### node bargain

`data/dialogues/cw_captain.json:15` · 화자 카락 검은손

> 「사람이 고블린한테 숯을 판다고.」 비웃는 말인데 끝이 올라갑니다. 묻는 말입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 팔 거야. 내가 가서 말할게. | 🎲 설득(매력) DC 13 | 성공 → [deal](#node-deal)<br>실패 → [doubt](#node-doubt) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `15` |
| 2 | (벙어리장갑의 엄지 하나를 풀어 준다) | `cw_hands` | → [deal](#node-deal) | 구현 완료 — 줄거리 시뮬레이션(side)* · 엔진 실행 | `15` |
| 3 | 싫으면 싸우든가. | — | → [war](#node-war) | 구현 완료 — 줄거리 시뮬레이션(side_fight) · 엔진 실행 | `15` |

### node doubt

`data/dialogues/cw_captain.json:16` · 화자 카락 검은손

> 「못 믿는다. [slow]믿었다가 둘을 잃었다.[/slow]」 카락이 고개를 젓습니다. 「사람을 풀면 숯이 끊긴다. 그게 셈이다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 내가 보증을 서지. (금화 50닢) | 금화 50 필요 | → [deal](#node-deal)<br>금화 -50 | 구현 완료 — 엔진 실행 | `16` |
| 2 | 숯광은 벌써 비었어. 셈을 다시 해. | `cw_free` | → [deal](#node-deal) | 구현 완료 — 엔진 실행 | `16` |
| 3 | 셈을 하나 빼먹었네. 네가 여기서 죽으면 썰매는 누가 끌지? | 🎲 위협(매력) DC 14 | 성공 → [drove](#node-drove)<br>실패 → [war](#node-war) | 구현 완료 — 엔진 실행 | `16` |
| 4 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `16` |

### node empty

`data/dialogues/cw_captain.json:17` · 화자 카락 검은손

> 카락이 아무 말도 하지 않습니다. 병사 하나가 뛰어 내려갔다가, 고개를 젓고 올라옵니다. 「[slow]…다친 놈은 없었나.[/slow]」 이상한 질문입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아무도. 이제 왜 숯이 필요한지 말해. | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `17` |
| 2 | 이제 네 차례야. | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `17` |
| 3 | 짐 싸. 숯은 반만 가져가고. | 🎲 위협(매력) DC 13 | 성공 → [drove](#node-drove)<br>실패 → [war](#node-war) | 구현 완료 — 엔진 실행 | `17` |

### node threat

`data/dialogues/cw_captain.json:18` · 화자 카락 검은손

> 「[grin]끝이라고.[/grin]」 카락이 웃지 않고 말합니다. 「우리는 끝에서 왔다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네 편 오우거도 배가 고프던데. | 🎲 위협(매력) DC 15 | 성공 → [drove](#node-drove)<br>실패 → [war](#node-war) | 구현 완료 — 엔진 실행 | `18` |
| 2 | 거기가 어딘데? | — | → [truth](#node-truth) | 구현 완료 — 엔진 실행 | `18` |
| 3 | (무기를 뽑는다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `18` |
| 4 | 사흘 뒤 일은 사흘 뒤에 생각해. 지금은 짐을 싸고. | `suggested` | → [drove](#node-drove) | 구현 완료 — 엔진 실행 | `18` |

### node deal

`data/dialogues/cw_captain.json:19` · 화자 카락 검은손 · **대화 끝**

> 카락이 새까만 손을 내밉니다. 잡고 나니 [smile]당신 손도 새까맣습니다.[/smile] 「한 썰매에 은화 마흔. 이틀 굽고 하루 쉬고. [slow]숯광은 숯만 넣는 데다.[/slow]」 병사가 뚜껑을 열러 뛰어갑니다.

도착 효과: 깃발 켬: [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal) / 깃발 켬: [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) / 경험치 +100(맵별 배율 적용) / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"} / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} / {"type": "favor", "who": "sayra", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 2}"}

### node drove

`data/dialogues/cw_captain.json:20` · 화자 카락 검은손 · **대화 끝**

> 카락이 주위를 봅니다. 남은 병사를 세는 눈입니다. 「…반.」 그가 일어섭니다. 「반이면 사흘이다. [slow]사흘 뒤 일은 사흘 뒤에.[/slow]」 진영이 소리 없이 짐을 싸기 시작합니다.

도착 효과: 깃발 켬: [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) / 깃발 켬: [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) / 경험치 +100(맵별 배율 적용) / {"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"}

### node war

`data/dialogues/cw_captain.json:21` · 화자 카락 검은손 · **대화 끝**

> 「[drop]그래. 그럼 셈은 이걸로 하지.[/drop]」 도끼날이 불에서 나옵니다.

도착 효과: **전투 시작/적대**: 카락 검은손와 그 세력

### node leave

`data/dialogues/cw_captain.json:22` · 화자 카락 검은손 · **대화 끝**

> 「문은 들어온 데로.」 등 뒤에서 털실 굴러가는 소리가 납니다.

### node after

`data/dialogues/cw_captain.json:23` · 화자 카락 검은손 · **대화 끝**

> 「마고라는 여자.」 카락이 불을 봅니다. 「한 자루에 두 푼을 더 부르더군. [slow]줬다.[/slow]」 벙어리장갑은 이제 [smile]엄지가 하나입니다.[/smile]

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [deal](#node-deal) | greet「썰매에서 장갑을 봤어. 마흔 켤레.」 → truth「그럼 처음부터 그렇게 말했어야지. 값을 치르고 …」 → bargain「팔 거야. 내가 가서 말할게.」(성공) | 깃발 켬: [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal)<br>깃발 켬: [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free)<br>경험치 +100(맵별 배율 적용)<br>{"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}<br>{"type": "favor", "who": "sayra", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 2}"} |
| [drove](#node-drove) | greet「숯광이 비었을 텐데. 내려가 봤나?」 → empty「짐 싸. 숯은 반만 가져가고.」(성공) | 깃발 켬: [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove)<br>깃발 켬: [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free)<br>경험치 +100(맵별 배율 적용)<br>{"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"} |
| [war](#node-war) ⚔ | greet「썰매에서 장갑을 봤어. 마흔 켤레.」 → truth「그래도 네가 한 일은 끝이 있어야 해. (무기를…」 | **전투 시작/적대**: 카락 검은손와 그 세력 |
| [leave](#node-leave) | greet「(물러난다)」 | 변화 없음 |
| [after](#node-after) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_truth`](../10_World_State_and_Flags/flags_abc.md#cw_truth) | 대화 [ff_karak/deal](../04_Dialogue_Database/ff_karak.md#node-deal) 선택지 1 — 선택지 조건<br>대화 [ff_karak/drove](../04_Dialogue_Database/ff_karak.md#node-drove) 선택지 1 — 선택지 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작 |
| [`cw_mittens`](../10_World_State_and_Flags/flags_abc.md#cw_mittens) | 대화 [cw_gate/greet](../04_Dialogue_Database/cw_gate.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [cw_mago/slain](../04_Dialogue_Database/cw_mago.md#node-slain) 선택지 1 — 선택지 조건<br>대화 [ff_karak/deal](../04_Dialogue_Database/ff_karak.md#node-deal) 선택지 1 — 선택지 조건<br>대화 [ff_karak/drove](../04_Dialogue_Database/ff_karak.md#node-drove) 선택지 1 — 선택지 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 mittens |
| [`cw_deal`](../10_World_State_and_Flags/flags_abc.md#cw_deal) | 대화 [cw_gate](../04_Dialogue_Database/cw_gate.md) — 시작 노드 갈림(deal)<br>대화 [cw_guard](../04_Dialogue_Database/cw_guard.md) — 시작 노드 갈림(deal)<br>대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(deal)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 deal<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_deal (완료)<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_slain (완료)(꺼져 있어야 함)<br>에필로그 `byroads/cw_receipt` — 에필로그 장면 |
| [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) | 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(freed)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 freed |
| [`cw_drove`](../10_World_State_and_Flags/flags_abc.md#cw_drove) | 대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(drove)<br>대화 [cw_rud](../04_Dialogue_Database/cw_rud.md) — 시작 노드 갈림(yard)<br>대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [ff_karak](../04_Dialogue_Database/ff_karak.md) — 시작 노드 갈림(drove)<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [ff_mup/greet](../04_Dialogue_Database/ff_mup.md#node-greet) 선택지 4 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 1 — 선택지 조건<br>대화 [ff_mup/again](../04_Dialogue_Database/ff_mup.md#node-again) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 1 — 선택지 조건<br>대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 1 — 선택지 조건<br>대화 [ff_mup/found2](../04_Dialogue_Database/ff_mup.md#node-found2) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`cw_captain`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [문지기 우그](../03_NPC_Database/charcoal_wood__cw_gate.md)(`cw_gate`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯을 세는 병사](../03_NPC_Database/charcoal_wood__cw_guard_a.md)(`cw_guard_a`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [진영을 지키는 병사](../03_NPC_Database/charcoal_wood__cw_guard_b.md)(`cw_guard_b`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯마당 병사](../03_NPC_Database/charcoal_wood__cw_yard_guard.md)(`cw_yard_guard`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [바느질하는 고블린 니트](../03_NPC_Database/charcoal_wood__cw_goblin_sew.md)(`cw_goblin_sew`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 출입 제한 구역 `war_camp` — 출입 허락 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [카락 검은손](../03_NPC_Database/cw_captain.md)(`karak_ford`) — 인물·적 등장 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 drove<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_drove (완료)<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 done_slain (완료)(꺼져 있어야 함) |
