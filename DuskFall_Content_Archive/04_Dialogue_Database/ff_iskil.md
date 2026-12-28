# ff_iskil — 흰 이빨 이스킬

| 항목 | 내용 |
|---|---|
| 화자 | 흰 이빨 이스킬 / Iskil Whitefang |
| 인물 | [흰 이빨 이스킬](../03_NPC_Database/iskil.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 17 · 선택지 21(조건 3, 판정 2) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 21/21 실행, 줄거리 시뮬레이션이 노드 7/17 방문 |
| 원본 | `data/dialogues/ff_iskil.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 열다섯 해째 자라지 못한 어린 용. 고블린 아이 모그의 이야기를 듣고 있다. 키 잰 줄을 알아보면 얼음을 푸는 데 찬성한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [흰 이빨 이스킬](../03_NPC_Database/iskil.md)에게 말 걸기(칸 9,7) | 꺼짐(`dead_iskil`) | `data/maps/frozen_ford.json:102` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ff_thaw` 그리고 `ff_iskil_yes` | [grown](#node-grown) | `data/dialogues/ff_iskil.json:5` |
| 2 | `ff_thaw` | [sulk](#node-sulk) | `data/dialogues/ff_iskil.json:5` |
| 3 | `ff_iskil_yes` | [friend](#node-friend) | `data/dialogues/ff_iskil.json:5` |
| 4 | `ff_mog_home` | [alone](#node-alone) | `data/dialogues/ff_iskil.json:5` |
| 5 | `ff_iskil_met` | [again](#node-again) | `data/dialogues/ff_iskil.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_iskil.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ff_thaw  그리고  ff_iskil_yes "| n13
  S -->|" ff_thaw "| n14
  S -->|" ff_iskil_yes "| n12
  S -->|" ff_mog_home "| n10
  S -->|" ff_iskil_met "| n11
  n0["greet<br/>얼어붙은 보물 사이에 용이 엎드려 있습니…<br/>⚑ff_iskil_met"]
  n1["wait<br/>이야기는 길고 앞뒤가 안 맞습니다. 버섯…<br/>⚑ff_iskil_liked"]
  n2["demand<br/>「내놓으라니. 제 발로 왔고, 제 발로 …"]
  n3["why<br/>「내 것이다. 여기서는 아무것도 변하지 …"]
  n4["angry<br/>「보지 마!」 용이 날개를 펼치자 눈이 …"]
  n5["grow<br/>용이 날개로 바위를 가립니다. 늦었습니다…"]
  n6["mother<br/>「모른다. 바깥은 열다섯 해가 갔겠지.」…"]
  n7["thaw<br/>용은 오래 대답하지 않습니다. 아이가 용…<br/>⚑ff_iskil_yes<br/>⚑ff_mog_home"]
  n8(["gift<br/>「이거. 우는 소리가 나서 잠을 못 잤다…<br/>＋grieving_frost_staff"])
  class n8 fin
  n9(["letgo<br/>「가고 싶으면 가라. 잡은 적 없다.」 …<br/>⚑ff_mog_home"])
  class n9 fin
  n10["alone<br/>용이 혼자 엎드려 있습니다. 「그 애가 …"]
  n11["again<br/>「또 왔나. 내 눈을 다 밟아 놓고.」"]
  n12(["friend<br/>용이 바위 앞에 똑바로 서서 목을 있는 …"])
  class n12 fin
  n13(["grown<br/>바위에 열여섯 번째 줄이 있습니다. 열다…"])
  class n13 fin
  n14(["sulk<br/>용이 흐르는 강을 내려다보고 있습니다. …"])
  class n14 fin
  n15(["war<br/>「내 거야!」 용이 아이를 날개로 밀어내…<br/>⚔ 전투"])
  class n15 fight
  n16(["leave<br/>용은 벌써 당신을 잊은 척하고 있습니다."])
  class n16 fin
  n0 -->|"1. (이야기가 끝날 때까지 기다린다)"| n1
  n0 -->|"2. 아이를 내놔."| n2
  n0 -->|"3. (조용히 물러난다)"| n16
  n1 -->|"1. 네 겨울이라고?"| n3
  n2 -->|"1. 네 겨울이라고?"| n3
  n2 -->|"2. 그럼 힘으로 데려가지."| n15
  n3 -->|"🔒1. 바위에 그은 줄을 봤어. 열다섯 …"| n5
  n3 -->|"🔒2. 성공: (날개로 무엇을 가리고 있는지 살…  통찰 지혜 DC 15 "| n5
  n3 -.->|"🔒2. 실패: (날개로 무엇을 가리고 있는지 살…"| n4
  n3 -->|"🔒3. 성공: 아이는 할머니한테 돌려보내자. 기…  설득 매력 DC 15 "| n9
  n3 -.->|"🔒3. 실패: 아이는 할머니한테 돌려보내자. 기…"| n4
  n3 -->|"4. 그 겨울, 우리가 끝낼 거야."| n15
  n3 -->|"5. (물러난다)"| n16
  n4 -->|"1. (물러난다)"| n16
  n4 -->|"2. (무기를 든다)"| n15
  n5 -->|"1. 얼음이 풀리면 너도 자랄 거야."| n7
  n5 -->|"2. 어머니는 지금 어디 있는데?"| n6
  n6 -->|"1. 그럼 자라야지. 알아보게."| n7
  n7 -->|"1. 강이 풀리면 하늘에서 봐."| n8
  n10 -->|"1. 이 겨울이 왜 네 거라는 거야?"| n3
  n10 -->|"2. (물러난다)"| n16
  n11 -->|"1. 이 겨울이 왜 네 거라는 거야?"| n3
  n11 -->|"2. (물러난다)"| n16
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_iskil.json:10` · 화자 흰 이빨 이스킬

> 얼어붙은 보물 사이에 용이 엎드려 있습니다. 고블린 아이가 그 앞발에 기대앉아 한창 떠드는 중입니다. 「[stern]쉿. 지금 중요한 대목이다.[/stern]」 용이 당신을 흘겨봅니다. 「…그래서, 그 버섯이 뭐라고 했다고?」

도착 효과: 깃발 켬: [`ff_iskil_met`](../10_World_State_and_Flags/flags_def.md#ff_iskil_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (이야기가 끝날 때까지 기다린다) | — | → [wait](#node-wait) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 아이를 내놔. | — | → [demand](#node-demand) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (조용히 물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node wait

`data/dialogues/ff_iskil.json:11` · 화자 흰 이빨 이스킬

> 이야기는 길고 앞뒤가 안 맞습니다. 버섯이 세 번 죽고 네 번 살아납니다. 용이 아주 깊은 한숨을 쉽니다. 「좋은 이야기였다. 그런데 너희는 뭐냐. [stern]내 겨울에 발자국을 냈구나.[/stern]」

도착 효과: 깃발 켬: [`ff_iskil_liked`](../10_World_State_and_Flags/flags_def.md#ff_iskil_liked)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네 겨울이라고? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node demand

`data/dialogues/ff_iskil.json:12` · 화자 흰 이빨 이스킬

> 「내놓으라니. 제 발로 왔고, [b]제 발로 안 가는 거다.[/b]」 아이가 고개를 끄덕입니다. 용이 턱을 듭니다. 「너희야말로 누구 허락을 받고 내 겨울에 들어왔지?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네 겨울이라고? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 그럼 힘으로 데려가지. | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `12` |

### node why

`data/dialogues/ff_iskil.json:13` · 화자 흰 이빨 이스킬

> 「내 것이다. 여기서는 아무것도 변하지 않는다. 눈송이 하나까지 [slow]전부 내 것이다.[/slow] 누가 저 얼음을 녹이겠다면, 나는 그놈부터 얼릴 거다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 바위에 그은 줄을 봤어. 열다섯 해 동안 한 번도 안 자랐더라. | `ff_tally` | → [grow](#node-grow) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `13` |
| 2 | (날개로 무엇을 가리고 있는지 살핀다) | 꺼짐(`ff_tally`)<br>🎲 통찰(지혜) DC 15 | 성공 → [grow](#node-grow)<br>실패 → [angry](#node-angry) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `13` |
| 3 | 아이는 할머니한테 돌려보내자. 기다리고 있어. | 꺼짐(`ff_mog_home`)<br>🎲 설득(매력) DC 15 | 성공 → [letgo](#node-letgo)<br>실패 → [angry](#node-angry) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 그 겨울, 우리가 끝낼 거야. | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `13` |
| 5 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `13` |

### node angry

`data/dialogues/ff_iskil.json:14` · 화자 흰 이빨 이스킬

> 「[angry]보지 마![/angry]」 용이 날개를 펼치자 눈이 쏟아집니다. 「한 걸음만 더 오면 저 조각들 옆에 세워 주지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `14` |
| 2 | (무기를 든다) | — | → [war](#node-war) | 구현 완료 — 엔진 실행 | `14` |

### node grow

`data/dialogues/ff_iskil.json:15` · 화자 흰 이빨 이스킬

> 용이 날개로 바위를 가립니다. 늦었습니다. 「…어미가 그랬다. 내 키가 저 고드름에 닿으면 [drop]데리러 온다고.[/drop] 고드름도 안 자라고, 나도 안 자란다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 얼음이 풀리면 너도 자랄 거야. | — | → [thaw](#node-thaw) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | 어머니는 지금 어디 있는데? | — | → [mother](#node-mother) | 구현 완료 — 엔진 실행 | `15` |

### node mother

`data/dialogues/ff_iskil.json:16` · 화자 흰 이빨 이스킬

> 「모른다. 바깥은 열다섯 해가 갔겠지.」 용의 꼬리가 보물 하나를 끌어당깁니다. 「[whisper]왔다가, 내가 너무 작아서 못 알아본 걸지도.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 자라야지. 알아보게. | — | → [thaw](#node-thaw) | 구현 완료 — 엔진 실행 | `16` |

### node thaw

`data/dialogues/ff_iskil.json:17` · 화자 흰 이빨 이스킬

> 용은 오래 대답하지 않습니다. 아이가 용의 발톱을 톡톡 두드립니다. 「너 커도 얘기해 줄게.」 「[grin]…네가 커 봤자지.[/grin]」 용이 일어나 눈을 텁니다. 「강이 풀리는 날까지만 여기 있겠다. 저 애는 데려가라. [whisper]버섯 이야기는 이제 다 떨어졌더군.[/whisper]」

도착 효과: 깃발 켬: [`ff_iskil_yes`](../10_World_State_and_Flags/flags_def.md#ff_iskil_yes) / 깃발 켬: [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) / 경험치 +125(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 2, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 2}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 강이 풀리면 하늘에서 봐. | — | → [gift](#node-gift) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `17` |

### node gift

`data/dialogues/ff_iskil.json:18` · 화자 흰 이빨 이스킬 · **대화 끝**

> 「이거. 우는 소리가 나서 잠을 못 잤다.」 용이 지팡이 하나를 발로 밀어 줍니다. 「상자는 열어 보든지. [slow]자라면 어차피 작아질 보물이다.[/slow]」

도착 효과: 아이템 얻음: [애도의 서리 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#grieving_frost_staff) ×1

### node letgo

`data/dialogues/ff_iskil.json:19` · 화자 흰 이빨 이스킬 · **대화 끝**

> 「가고 싶으면 가라. 잡은 적 없다.」 아이가 아주 천천히 일어납니다. 용이 꼬리 끝을 내려다봅니다. 「…내일 또 와도 된다. 오라는 게 아니라, [whisper]와도 된다는 말이다.[/whisper]」

도착 효과: 깃발 켬: [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) / 경험치 +60(맵별 배율 적용)

### node alone

`data/dialogues/ff_iskil.json:20` · 화자 흰 이빨 이스킬

> 용이 혼자 엎드려 있습니다. 「그 애가 앉던 자리는 [stern]밟지 마라.[/stern] 아직 따뜻하다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 겨울이 왜 네 거라는 거야? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `20` |
| 2 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `20` |

### node again

`data/dialogues/ff_iskil.json:21` · 화자 흰 이빨 이스킬

> 「또 왔나. [stern]내 눈을 다 밟아 놓고.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 겨울이 왜 네 거라는 거야? | — | → [why](#node-why) | 구현 완료 — 엔진 실행 | `21` |
| 2 | (물러난다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `21` |

### node friend

`data/dialogues/ff_iskil.json:22` · 화자 흰 이빨 이스킬 · **대화 끝**

> 용이 바위 앞에 똑바로 서서 목을 있는 힘껏 뽑고 있습니다. 「…연습이다. 보지 마라.」

### node grown

`data/dialogues/ff_iskil.json:23` · 화자 흰 이빨 이스킬 · **대화 끝**

> 바위에 열여섯 번째 줄이 있습니다. 열다섯 줄보다 손가락 하나만큼 높습니다. 「[proud]봐라. 봐라![/proud] 저 애는 아직 못 봤다. 말하지 마라. 내가 말할 거다.」

### node sulk

`data/dialogues/ff_iskil.json:24` · 화자 흰 이빨 이스킬 · **대화 끝**

> 용이 흐르는 강을 내려다보고 있습니다. 「내 것이었는데. [drop]전부 떠내려간다.[/drop]」 그러다가 발밑의 바위에서 무언가를 보고, 황급히 날개로 가립니다. 줄이 하나 늘었습니다.

### node war

`data/dialogues/ff_iskil.json:25` · 화자 흰 이빨 이스킬 · **대화 끝**

> 「[shout]내 거야![/shout]」 용이 아이를 날개로 밀어내고, 겨울을 통째로 들이마십니다.

도착 효과: **전투 시작/적대**: 흰 이빨 이스킬와 그 세력

### node leave

`data/dialogues/ff_iskil.json:26` · 화자 흰 이빨 이스킬 · **대화 끝**

> 용은 벌써 당신을 잊은 척하고 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [gift](#node-gift) | alone「이 겨울이 왜 네 거라는 거야?」 → why「바위에 그은 줄을 봤어. 열다섯 해 동안 한 번…」 → grow「얼음이 풀리면 너도 자랄 거야.」 → thaw「강이 풀리면 하늘에서 봐.」 | 아이템 얻음: [애도의 서리 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#grieving_frost_staff) ×1 |
| [letgo](#node-letgo) | again「이 겨울이 왜 네 거라는 거야?」 → why「아이는 할머니한테 돌려보내자. 기다리고 있어.」(성공) | 깃발 켬: [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home)<br>경험치 +60(맵별 배율 적용) |
| [friend](#node-friend) | 바로 | 변화 없음 |
| [grown](#node-grown) | 바로 | 변화 없음 |
| [sulk](#node-sulk) | 바로 | 변화 없음 |
| [war](#node-war) ⚔ | alone「이 겨울이 왜 네 거라는 거야?」 → why「그 겨울, 우리가 끝낼 거야.」 | **전투 시작/적대**: 흰 이빨 이스킬와 그 세력 |
| [leave](#node-leave) | alone「(물러난다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_iskil_met`](../10_World_State_and_Flags/flags_def.md#ff_iskil_met) | 이 대화 안에서만 쓰임 |
| [`ff_iskil_liked`](../10_World_State_and_Flags/flags_def.md#ff_iskil_liked) | ⚠ 쓰는 곳 없음 |
| [`ff_iskil_yes`](../10_World_State_and_Flags/flags_def.md#ff_iskil_yes) | 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)<br>에필로그 `byroads/ff_wings` — 에필로그 장면 |
| [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) | 대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent2)<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent)<br>대화 [ff_mog](../04_Dialogue_Database/ff_mog.md) — 시작 노드 갈림(tent0)<br>대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)<br>대화 [ff_mup/spring](../04_Dialogue_Database/ff_mup.md#node-spring) 선택지 1 — 선택지 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md)(`mog_rock`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [모그](../03_NPC_Database/frozen_ford__mog_tent.md)(`mog_tent`) — 인물·적 등장 조건<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home (완료)<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home_quiet (완료) |
