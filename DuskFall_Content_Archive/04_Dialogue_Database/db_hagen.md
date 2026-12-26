# db_hagen — 물에 묻힌 종장이 하겐

| 항목 | 내용 |
|---|---|
| 화자 | 물에 묻힌 종장이 하겐 / Hagen Rote, the Drowned Bellfounder |
| 인물 | [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | hostile |
| 규모 | 노드 6 · 선택지 13(조건 5, 판정 6) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 13/13 실행, 줄거리 시뮬레이션이 노드 4/6 방문 |
| 원본 | `data/dialogues/db_hagen.json` |
| 기획 메모(원본 note_ko) | 보스. 증거나 말로 재우거나 싸운다. 바닥의 종이 그의 십오 년이다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)에게 말 걸기(칸 148,16) | 꺼짐(`db_hagen_done`) | `data/maps/drowned_bells.json:129` |
| 구역 진입: [종골](../02_World_and_Maps/drowned_bells.md) 구역 「종 구덩이」(`bell_pit`) · 필요한 인물 `hagen_rote` | 꺼짐(`db_hagen_done`) | `data/dialogues/db_hagen.json:8` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/db_hagen.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>구덩이 바닥에 커다란 종이 기울어져 있고…"]
  n1["pull<br/>쇠는 얼음처럼 차갑습니다. 그래도 둘이 …"]
  n2["peace<br/>노인의 굽은 손가락이 하나씩 펴지더니, …"]
  n3(["rage<br/>「아니야. 수문은 아직 열려 있어. 애들…<br/>⚔ 전투"])
  class n3 fight
  n4["tl_last_note<br/>노인의 손이 당신의 음을 따라 천천히 내…<br/>⚑tl_last_note_said"]
  n5["tl_hold<br/>쇠가 당신의 가슴을 밀어붙입니다. 버티면…<br/>⚑tl_hold_said"]
  n0 -->|"🔒1. 오다가 마을 사람들 앞에서 말했어…"| n2
  n0 -->|"🔒2. 성공: (편지를 읽어 준다) 답장이 왔어…  설득 매력 DC 13 "| n2
  n0 -.->|"🔒2. 실패: (편지를 읽어 준다) 답장이 왔어…"| n3
  n0 -->|"3. 성공: (하루 닫는 말을 왼다)  종교 지능 DC 14 "| n2
  n0 -.->|"3. 실패: (하루 닫는 말을 왼다)"| n3
  n0 -->|"🔒4. 성공: 위에 백서른 명이 살아 있어요. …  통찰 지혜 DC 14 "| n2
  n0 -.->|"🔒4. 실패: 위에 백서른 명이 살아 있어요. …"| n3
  n0 -->|"5. (함께 추를 붙든다)"| n1
  n0 -->|"6. 비켜, 영감. 당신은 벌써 죽었어…"| n3
  n0 -->|"🔒7. 성공: (종소리를 입으로 받는다. 한 음…  공연 매력 DC 13 "| n4
  n0 -.->|"🔒7. 실패: (종소리를 입으로 받는다. 한 음…"| n3
  n1 -->|"1. 성공: 오다가 닫았어요. 위에 있던 백서…  설득 매력 DC 12 "| n2
  n1 -.->|"1. 실패: 오다가 닫았어요. 위에 있던 백서…"| n3
  n1 -->|"2. (아무 말도 하지 않는다)"| n3
  n1 -->|"🔒3. 성공: (추를 두 팔로 안아 버틴다)  운동 근력 DC 15 "| n5
  n1 -.->|"🔒3. 실패: (추를 두 팔로 안아 버틴다)"| n3
  n4 -->|"1. (숨이 다할 때까지 음을 놓지 않…"| n2
  n5 -->|"1. (추를 천천히 내려놓는다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/db_hagen.json:11` · 화자 물에 묻힌 종장이 하겐

> 구덩이 바닥에 커다란 [gold]종[/gold]이 기울어져 있고, 물에 불은 노인이 두 손으로 추를 붙들고 당깁니다. 노인이 추를 놓칠 때마다 종이 웁니다. 뒤꿈치로 버틴 자리는 돌인데도 움푹 파였으니, 아주 오랫동안 이러고 있었던 게 분명합니다. 「[tired]…오다? 수문, 아직인가? 조금만. [slow]조금만 더 붙들어.[/slow][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오다가 마을 사람들 앞에서 말했어요. 수문을 닫은 건 자기라고. | `db_oda_confessed` | → [peace](#node-peace) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (편지를 읽어 준다) 답장이 왔어요. '미안해요.' | `db_letter` 그리고 꺼짐(`db_oda_confessed`)<br>🎲 설득(매력) DC 13 | 성공 → [peace](#node-peace)<br>실패 → [rage](#node-rage)<br>실패 대답: 당신이 편지를 읽어 주자, 추를 당기던 손이 잠깐 느려집니다. 「[fear]…미안하다니. 뭐가 미안해. [shake]수문을 못 붙들었단 말이야?[/shake] 아니야, 아직 열려 있어. 애들이 계단에 있다고![/fear]」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 일제히 고개를 듭니다. | 구현 완료 — 엔진 실행 | `13` |
| 3 | (하루 닫는 말을 왼다) | 🎲 종교(지능) DC 14 | 성공 → [peace](#node-peace)<br>실패 → [rage](#node-rage)<br>실패 대답: 당신은 하루를 닫는 말을 외다가 한 구절에서 더듬습니다. 노인이 그걸 놓치지 않고 고개를 홱 돌립니다. 「닫긴 뭘 닫아! 아직 다 안 올라왔어. [shout]염병할, 아직 시간이 있어![/shout]」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 고개를 듭니다. | 구현 완료 — 엔진 실행 | `14` |
| 4 | 위에 백서른 명이 살아 있어요. 당신이 벌어 준 시간으로요. | `db_doorways`<br>🎲 통찰(지혜) DC 14 | 성공 → [peace](#node-peace)<br>실패 → [rage](#node-rage)<br>실패 대답: 노인은 '백서른'이라는 말에 손가락을 꼽다가 멈춥니다. 「[surprise]백서른? 그거밖에 안 돼? [shake]그럼 나머지는.[/shake] 애들이 아직 계단에 있잖아! 수문 닫지 마![/surprise]」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 고개를 듭니다. | 구현 완료 — 엔진 실행 | `15` |
| 5 | (함께 추를 붙든다) | — | → [pull](#node-pull) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `16` |
| 6 | 비켜, 영감. 당신은 벌써 죽었어. | — | → [rage](#node-rage)<br>대답(도착 글 대신): 「[surprise]죽어? 내가?[/surprise]」 노인은 물에 불은 제 손을 내려다보더니, 추를 더 세게 움켜쥡니다. 「죽을 틈이 어디 있어, 애들이 계단에 있는데! [shout]너나 비켜![/shout]」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 고개를 듭니다. | 구현 완료 — 엔진 실행 | `17` |
| 7 | (종소리를 입으로 받는다. 한 음 낮게, 길게. 끝나는 소리로) | ([직업: bard] 또는 [배경: entertainer] 또는 [숙련: performance]) 그리고 꺼짐(`tl_last_note_said`)<br>🎲 공연(매력) DC 13 | 성공 → [tl_last_note](#node-tl_last_note)<br>실패 → [rage](#node-rage)<br>실패 대답: 당신은 종소리를 받아 부르지만, 음이 끝나지 못하고 위로 들립니다. 종장이의 귀에는 그게 다르게 들린 모양입니다. 「누가 또 쳤어! [shout]치지 말라니까![/shout] 애들이 느려진다고, 애들이!」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 고개를 듭니다. | 구현 완료 — 엔진 실행 | `18` |

### node pull

`data/dialogues/db_hagen.json:20` · 화자 물에 묻힌 종장이 하겐

> 쇠는 얼음처럼 차갑습니다. 그래도 둘이 당기니 추가 한 뼘쯤 움직입니다. 노인이 고개를 돌려 당신의 얼굴을 보는데, 아무래도 기다리던 얼굴이 아닌 것 같습니다. 「[surprise]…그럼, 오다는? 물은? [fade]저 물은 누가—[/fade][/surprise]」 노인은 천장을 올려다봅니다. 전에는 물이 차 있던 자리입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오다가 닫았어요. 위에 있던 백서른 명을 살리려고. | 🎲 설득(매력) DC 12 | 성공 → [peace](#node-peace)<br>실패 → [rage](#node-rage)<br>실패 대답: 노인의 입술이 당신의 말을 따라 움직이다가 멈춥니다. 「오다가 닫아? 오다는 안 닫아. [shake]내가 붙들라고 했어.[/shake] 내가 올라갈 때까지 붙들고 있겠다고 했다고!」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 고개를 듭니다. | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `21` |
| 2 | (아무 말도 하지 않는다) | — | → [rage](#node-rage) | 구현 완료 — 줄거리 시뮬레이션(side_fight)* · 엔진 실행 | `22` |
| 3 | (추를 두 팔로 안아 버틴다) | ([직업: barbarian] 또는 [직업: monk] 또는 [종족: half_orc] 또는 [종족: dragonborn]) 그리고 꺼짐(`tl_hold_said`)<br>🎲 운동(근력) DC 15 | 성공 → [tl_hold](#node-tl_hold)<br>실패 → [rage](#node-rage)<br>실패 대답: 당신은 추를 끌어안고 버텨 보지만, 젖은 쇠가 팔 안에서 미끄러져 빠져나갑니다. 「놓쳤잖아! [shout]놓치면 또 운다고![/shout] 아직이야, 아직 시간이 있어!」 추가 벽을 치자, 말라 있던 구덩이에 물소리가 차오릅니다. 망자들이 고개를 듭니다. | 구현 완료 — 줄거리 시뮬레이션(side_fight)* · 엔진 실행 | `23` |

### node peace

`data/dialogues/db_hagen.json:25` · 화자 물에 묻힌 종장이 하겐

> 노인의 굽은 손가락이 하나씩 펴지더니, 마침내 손이 추에서 떨어집니다. 「…[slow]그럼 다 올라갔나.[/slow]」 노인은 대답을 기다리지 않습니다. 구덩이 안에 서 있던 이들이 차례로 바닥에 앉고, 하겐이 맨 마지막으로 앉습니다. 종에 등을 기댄 모습이, 꼭 하루 일을 마친 사람 같습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (눈을 감겨 준다) | — | 평화: 세력 `db_pit` 전체이(가) 중립이 됨 / 깃발 켬: [`db_hagen_rests`](../10_World_State_and_Flags/flags_def.md#db_hagen_rests) / 깃발 켬: [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) / 경험치 +110(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node rage

`data/dialogues/db_hagen.json:28` · 화자 물에 묻힌 종장이 하겐 · **대화 끝**

> 「아니야. 수문은 아직 열려 있어. [shake]애들이 계단에 있다고![/shake] [shout]염병할, 아직 시간이 있어![/shout]」 추가 벽을 치자, 물 한 방울 없는 구덩이에 물소리가 차오릅니다. 망자들이 하나둘 고개를 듭니다.

도착 효과: **전투 시작/적대**: 세력 `db_pit` / 대화 끝

### node tl_last_note

`data/dialogues/db_hagen.json:29` · 화자 물에 묻힌 종장이 하겐

> 노인의 손이 당신의 음을 따라 천천히 내려옵니다. 평생 종을 만든 사람이니, 그것이 종이 멎을 때 나는 소리라는 걸 귀가 먼저 알아들었을 겁니다. 추는 저 혼자 한 번 흔들리지만, [slow]이번에는 벽에 닿지 않습니다.[/slow]

도착 효과: 깃발 켬: [`tl_last_note_said`](../10_World_State_and_Flags/flags_stuv.md#tl_last_note_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (숨이 다할 때까지 음을 놓지 않는다) | — | → [peace](#node-peace) | 구현 완료 — 엔진 실행 | `30` |

### node tl_hold

`data/dialogues/db_hagen.json:32` · 화자 물에 묻힌 종장이 하겐

> 쇠가 당신의 가슴을 밀어붙입니다. 버티면 또 밀고, 그래도 버티자 마침내 더는 밀지 않습니다. 종소리가 빠져나간 구덩이는 조용합니다. 노인이 당신의 어깨를 툭툭 두드려 줍니다. 일 잘하는 일꾼에게 하던 버릇인 모양입니다.

도착 효과: 깃발 켬: [`tl_hold_said`](../10_World_State_and_Flags/flags_stuv.md#tl_hold_said)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (추를 천천히 내려놓는다) | — | → [peace](#node-peace) | 구현 완료 — 엔진 실행 | `33` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [rage](#node-rage) ⚔ | greet「(편지를 읽어 준다) 답장이 왔어요. '미안해요…」(실패) | **전투 시작/적대**: 세력 `db_pit`<br>대화 끝 |

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 토르방 하르크 | `db_hagen_rests` | 하던 일이 안 끝나서 못 앉은 거다. 이제 앉았다. 됐다. | `data/dialogues/db_hagen.json:9` |
| 브루나 오스케 | `db_hagen_rests` | 할배, 누워. 아니, 됐다, 앉아서 자. 오늘은 아무도 안 깨워. 깨우는 놈 있으면 내가 삽으로 때려 줄게. | `data/dialogues/db_hagen.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_hagen_rests`](../10_World_State_and_Flags/flags_def.md#db_hagen_rests) | 퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 rests<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 fought(꺼져 있어야 함)<br>사건 장부 `d_db_hagen_rests` — 사건 장부 |
| [`db_hagen_done`](../10_World_State_and_Flags/flags_def.md#db_hagen_done) | 대화 [db_arrive](../04_Dialogue_Database/db_arrive.md) — 구역 진입 대화 조건(꺼져 있어야 함)<br>대화 [db_oda](../04_Dialogue_Database/db_oda.md) — 시작 노드 갈림(quiet)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [물에 묻힌 종장이 하겐](../03_NPC_Database/hagen_rote.md)(`hagen_rote`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_a`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 물에 묻힌 사람(`pit_drowned_b`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 종 울리는 망자(`pit_crier`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 fought<br>마을 사람 말 `gossip_drowned_bells_10` — 마을 사람 말(꺼져 있어야 함)<br>마을 사람 말 `gossip_drowned_bells_11` — 마을 사람 말 |
| [`tl_last_note_said`](../10_World_State_and_Flags/flags_stuv.md#tl_last_note_said) | 이 대화 안에서만 쓰임 |
| [`tl_hold_said`](../10_World_State_and_Flags/flags_stuv.md#tl_hold_said) | 이 대화 안에서만 쓰임 |
