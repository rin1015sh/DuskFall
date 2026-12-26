# db_pim — 뱃사공 핌

| 항목 | 내용 |
|---|---|
| 화자 | 뱃사공 핌 / Pim the Ferrier |
| 인물 | [뱃사공 핌](../03_NPC_Database/pim.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 13(조건 2, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 6/7 방문 |
| 원본 | `data/dialogues/db_pim.json` |
| 기획 메모(원본 note_ko) | 뱃사공 아이(열두 살). 2막 하루장터·3막에 다시 나온다. 숨은 길 둘을 알려 준다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)에게 말 걸기(칸 24,25) | 꺼짐(`db_hagen_done`) 그리고 꺼짐(`dead_pim`) | `data/maps/drowned_bells.json:43` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/db_pim.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>열두어 살쯤 된 아이가 부두에 매달려 물…"]
  n1["who<br/>「하겐 할아버지요. 나는 못 봤는데 다들…"]
  n2["way<br/>「비밀인데요. 북서쪽 벼랑 위에 옛날 채…"]
  n3["lasko<br/>「라스코는 나쁜 사람 아니에요. 화난 사…"]
  n4["greet2<br/>핌이 발끝으로 물을 톡 찹니다. 동그란 …"]
  n5(["bye<br/>「물 빠지면 나도 부르세요. 건너편까지 …"])
  class n5 fin
  n6(["heir<br/>「베틀은 손대지 말래요. 다들요. 그래서…<br/>상점"])
  class n6 fin
  n0 -->|"1. 누가 친다고 생각해?"| n1
  n0 -->|"🔒2. 레나 아주머니 가게는?"| n6
  n0 -->|"3. 아래로 내려가는 길이 있니?"| n2
  n0 -->|"4. 인양꾼들 말이야. 어떤 사람들이야…"| n3
  n0 -->|"5. 조심해. 그러다 빠지겠다."| n5
  n1 -->|"1. 아직도 하고 있다고… 그럴 수도 …"| n4
  n2 -->|"1. 부두에서 공방으로 가는 밧줄도 네…"| n4
  n2 -->|"2. 너 거길 혼자 올라갔어? 다음엔 …"| n4
  n3 -->|"1. 고마워. 그물 밑이라 이거지."| n4
  n4 -->|"🔒1. 누가 친다고 생각해?"| n1
  n4 -->|"2. 아래로 내려가는 길이 있니?"| n2
  n4 -->|"3. 인양꾼들은 어떤 사람들이야?"| n3
  n4 -->|"4. 또 올게."| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/db_pim.json:9` · 화자 뱃사공 핌

> 열두어 살쯤 된 아이가 부두에 매달려 물속을 들여다봅니다. 손가락으로 난간을 톡톡 두드리는데, 뭔가를 세고 있는 모양입니다. 「들려요? 한 번 치고 다음에 칠 때까지, 셀 때마다 똑같아요. 저절로 울리는 거면 안 그래요. [b]사람이 치는 거예요.[/b]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누가 친다고 생각해? | — | → [who](#node-who) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `9` |
| 2 | 레나 아주머니 가게는? | `dead_renna` | → [heir](#node-heir) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 아래로 내려가는 길이 있니? | — | → [way](#node-way) | 구현 완료 — 엔진 실행 | `9` |
| 4 | 인양꾼들 말이야. 어떤 사람들이야? | — | → [lasko](#node-lasko) | 구현 완료 — 엔진 실행 | `9` |
| 5 | 조심해. 그러다 빠지겠다. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `9` |

### node who

`data/dialogues/db_pim.json:10` · 화자 뱃사공 핌

> 「하겐 할아버지요. 나는 못 봤는데 다들 그래요. 추를 떼러 내려갔다고. 떼러 간 사람이 왜 치겠어요? 못 떼서 그러는 거예요. [slow]아직도 하고 있는 거예요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아직도 하고 있다고… 그럴 수도 있겠다. | — | → [greet2](#node-greet2)<br>깃발 켬: [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |

### node way

`data/dialogues/db_pim.json:11` · 화자 뱃사공 핌

> 「[grin][whisper]비밀인데요.[/whisper] 북서쪽 벼랑 위에 옛날 채석장이 있어요. 거기 돌 고리에 내가 밧줄을 매 놨어요. 종루까지 가요. 꼭대기에서 치면 아래서 대답해요. …대답만 하는 건 아니지만.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 부두에서 공방으로 가는 밧줄도 네 솜씨구나. | — | → [greet2](#node-greet2)<br>깃발 켬: [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `11` |
| 2 | 너 거길 혼자 올라갔어? 다음엔 어른이랑 가. | — | → [greet2](#node-greet2)<br>깃발 켬: [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `11` |

### node lasko

`data/dialogues/db_pim.json:12` · 화자 뱃사공 핌

> 「라스코는 나쁜 사람 아니에요. 화난 사람이에요. 아버지가 도둑이라고 여기서 쫓겨났거든요. 수문 손잡이 가져간 것도 그래서예요. 물 빠지면 다 볼 거 아니냐고. 근데 막상 겁나서 못 돌려요. 궤짝에 넣어 놨어요. 그물 밑에.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워. 그물 밑이라 이거지. | — | → [greet2](#node-greet2)<br>깃발 켬: [`db_salvage_known`](../10_World_State_and_Flags/flags_def.md#db_salvage_known) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node greet2

`data/dialogues/db_pim.json:13` · 화자 뱃사공 핌

> 핌이 발끝으로 물을 톡 찹니다. 동그란 물결이 종소리가 났던 쪽으로 퍼져 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누가 친다고 생각해? | 꺼짐(`db_bell_heard`) | → [who](#node-who) | 구현 완료 — 엔진 실행 | `13` |
| 2 | 아래로 내려가는 길이 있니? | — | → [way](#node-way) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 3 | 인양꾼들은 어떤 사람들이야? | — | → [lasko](#node-lasko) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |
| 4 | 또 올게. | — | → [bye](#node-bye) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node bye

`data/dialogues/db_pim.json:14` · 화자 뱃사공 핌 · **대화 끝**

> 「[smile]물 빠지면 나도 부르세요. 건너편까지 노를 몇 번 저어야 되는지 다 세 놨어요.[/smile]」

### node heir

`data/dialogues/db_pim.json:15` · 화자 뱃사공 핌 · **대화 끝**

> 「베틀은 손대지 말래요. 다들요. 그래서 나는 물건만 지켜요. 몇 개 있는지 세 놨으니까 슬쩍하면 알아요. …짜다 만 게 하나 걸려 있는데, 어느 쪽이 위인지 아는 사람이 없어요.」

도착 효과: 상점 열기: 레나의 베틀 가게

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye](#node-bye) | greet「조심해. 그러다 빠지겠다.」 | 변화 없음 |
| [heir](#node-heir) | greet「레나 아주머니 가게는?」 | 상점 열기: 레나의 베틀 가게 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_bell_heard`](../10_World_State_and_Flags/flags_def.md#db_bell_heard) | [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_bell_heard` — 맵 변화: mark<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 시작<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 heard |
| [`db_pim_rope`](../10_World_State_and_Flags/flags_def.md#db_pim_rope) | 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 rope |
| [`db_salvage_known`](../10_World_State_and_Flags/flags_def.md#db_salvage_known) | [종골](../02_World_and_Maps/drowned_bells.md) 맵 변화 `db_salvage_known` — 맵 변화: mark<br>퀘스트 [건져 올린 몫](../05_Quest_Database/sq_salvage.md) — 퀘스트 시작 |
