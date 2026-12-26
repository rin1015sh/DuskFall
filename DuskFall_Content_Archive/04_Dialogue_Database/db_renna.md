# db_renna — 베 짜는 레나

| 항목 | 내용 |
|---|---|
| 화자 | 베 짜는 레나 / Renna the Weaver |
| 인물 | [베 짜는 레나](../03_NPC_Database/renna.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 11(조건 2, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 11/11 실행, 줄거리 시뮬레이션이 노드 7/7 방문 |
| 원본 | `data/dialogues/db_renna.json` |
| 기획 메모(원본 note_ko) | 베 짜는 사람 겸 가게. 둑 위의 등불을 본 증인, 문패를 받는 사람. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)에게 말 걸기(칸 48,18) | 꺼짐(`db_bell_sold`) | `data/maps/drowned_bells.json:41` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`db_bell_right` 또는 `db_bell_broken`) | [calm](#node-calm) | `data/dialogues/db_renna.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/db_renna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( db_bell_right  또는  db_bell_broken )"| n5
  n0["greet<br/>부두 끝에 베틀이 하나 나와 있습니다. …"]
  n1(["shop<br/>「젖은 건 반값, 마른 건 제값. 만져 …<br/>상점"])
  class n1 fin
  n2["night<br/>레나가 베 짜던 손을 멈춥니다. 「종이 …"]
  n3["why<br/>「말하면 누군지 알게 되잖아요. 알면 미…"]
  n4["plates<br/>레나는 문패를 한 장씩 무릎에 올려 보다…"]
  n5["calm<br/>물가에 있던 베틀이 안쪽으로 돌려져 있습…"]
  n6(["bye<br/>레나는 다시 베를 짜기 시작합니다. 북이…"])
  class n6 fin
  n0 -->|"1. 뭐가 있는지 좀 볼게요."| n1
  n0 -->|"2. 이야기요. 그날 밤 얘기."| n2
  n0 -->|"🔒3. (문패를 건넨다) 종탑에 있던 거…"| n4
  n0 -->|"4. 다음에 올게요."| n6
  n2 -->|"1. 왜 여태 말 안 했어요?"| n3
  n2 -->|"2. 들려줘서 고마워요."| n6
  n3 -->|"1. 아무한테나 옮기진 않을게요."| n6
  n5 -->|"1. 오늘은 다 말랐어요?"| n1
  n5 -->|"🔒2. (문패를 건넨다) 이거, 주인이 …"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/db_renna.json:10` · 화자 베 짜는 레나

> 부두 끝에 베틀이 하나 나와 있습니다. 레나는 물에서 눈을 떼지 않은 채 베를 짜는데, 그래도 손은 한 번도 틀리지 않습니다. 「[smile]물건 보러 왔어요, 이야기 들으러 왔어요? 둘 다 싸게 드려요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭐가 있는지 좀 볼게요. | — | → [shop](#node-shop) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 이야기요. 그날 밤 얘기. | — | → [night](#node-night) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 3 | (문패를 건넨다) 종탑에 있던 거예요. | `db_nameplates` 그리고 꺼짐(`db_plates_given`) | → [plates](#node-plates) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 다음에 올게요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node shop

`data/dialogues/db_renna.json:11` · 화자 베 짜는 레나 · **대화 끝**

> 「젖은 건 반값, 마른 건 제값. 만져 보고 고르세요. 말랐다고 우기는 것도 있으니까.」

도착 효과: 상점 열기: 레나의 베틀 가게 / 대화 끝

### node night

`data/dialogues/db_renna.json:12` · 화자 베 짜는 레나

> 레나가 베 짜던 손을 멈춥니다. 「[sad]종이 안 멎던 밤요. 난 언덕으로 뛰었어요. 뒤를 한 번 돌아봤지. 둑 위에 [gold]등불[/gold]이 하나 있더라고. 도둑은 등불 안 들고 다니잖아요? 십오 년 동안 그 생각을 했어요. [whisper]말은 안 했고.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 왜 여태 말 안 했어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |
| 2 | 들려줘서 고마워요. | — | → [bye](#node-bye)<br>깃발 켬: [`db_renna_witness`](../10_World_State_and_Flags/flags_def.md#db_renna_witness) | 구현 완료 — 엔진 실행 | `12` |

### node why

`data/dialogues/db_renna.json:13` · 화자 베 짜는 레나

> 「[stern]말하면 누군지 알게 되잖아요. 알면 미워해야 하고. 여긴 백서른 명이 말뚝 위에 붙어사는 데예요. 말뚝 하나 뽑으면, 옆집까지 다 기울어요.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 아무한테나 옮기진 않을게요. | — | → [bye](#node-bye)<br>깃발 켬: [`db_renna_witness`](../10_World_State_and_Flags/flags_def.md#db_renna_witness) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node plates

`data/dialogues/db_renna.json:14` · 화자 베 짜는 레나

> 레나는 문패를 한 장씩 무릎에 올려 보다가 열두 번째에서 손을 멈춥니다. 그리고 그 문패를 뒤집어 가슴에 꼭 댑니다. 「[sad]…[tremble]우리 집 거예요.[/tremble] 이거 찾으러 물에 세 번 들어갔는데.[/sad]」 베 짜던 북이 바닥에 떨어져도 줍지 않습니다. 이윽고 레나는 베틀 밑에서 천에 싼 꾸러미를 꺼내 당신에게 건넵니다. 「짜 두고 못 팔던 거예요. 가져가요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (받는다) | — | 깃발 켬: [`db_plates_given`](../10_World_State_and_Flags/flags_def.md#db_plates_given) / 아이템 얻음: [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) ×2 / 아이템 얻음: [화염 저항의 영약](../07_Item_and_Equipment_Database/item_potion.md#elixir_of_fire_resistance) ×1 / 경험치 +30(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

### node calm

`data/dialogues/db_renna.json:15` · 화자 베 짜는 레나

> 물가에 있던 베틀이 안쪽으로 돌려져 있습니다. 이제 레나는 물을 보지 않고 베를 짭니다. 「[smile]이제 등지고 앉아도 되겠더라고요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오늘은 다 말랐어요? | — | → [shop](#node-shop) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 2 | (문패를 건넨다) 이거, 주인이 있을 것 같아서요. | `db_nameplates` 그리고 꺼짐(`db_plates_given`) | → [plates](#node-plates) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `15` |
| 3 | 잘 지내세요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `15` |

### node bye

`data/dialogues/db_renna.json:16` · 화자 베 짜는 레나 · **대화 끝**

> 레나는 다시 베를 짜기 시작합니다. 북이 오가는 소리가 당신 등 뒤로 이어집니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [shop](#node-shop) | calm「오늘은 다 말랐어요?」 | 상점 열기: 레나의 베틀 가게<br>대화 끝 |
| [bye](#node-bye) | greet「다음에 올게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_renna_witness`](../10_World_State_and_Flags/flags_def.md#db_renna_witness) | 퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 시작<br>퀘스트 [수문을 닫은 손](../05_Quest_Database/sq_who_closed.md) — 퀘스트 단계 lantern |
| [`db_plates_given`](../10_World_State_and_Flags/flags_def.md#db_plates_given) | 이 대화 안에서만 쓰임 |
