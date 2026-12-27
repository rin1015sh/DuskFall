# camp_isern_act3 — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 8(조건 1, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 6/7 방문 |
| 원본 | `data/dialogues/camp_isern_act3.json` |
| 기획 메모(원본 note_ko) | 3막 캠프(이세른) — 계산의 방 전. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 30 | `act3_started` | `data/dialogues/camp_isern_act3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_isern_act3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이세른이 분필 하나를 손안에서 굴리고 있…"]
  n1["maren<br/>「'고맙다'부터 하려고 연습하고 있어요.…"]
  n2["chalk<br/>「15년 전의 식을 고치려면 지워지는 것…"]
  n3(["leave<br/>내내 구르던 분필이 이세른의 손안에서 멈…"])
  class n3 fin
  n4["close<br/>이세른이 당신의 맥을 짚습니다. 하나, …"]
  n5(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n5 fin
  n6(["close_end<br/>이세른은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_isern"])
  class n6 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n4
  n0 -->|"2. 마렌을 만나면 뭐라고 할 거예요?"| n1
  n0 -->|"3. 분필은 왜 들고 있어요?"| n2
  n0 -->|"4. 쉬어요."| n3
  n1 -->|"1. 틀리면 고쳐 달라고 해요."| n0
  n2 -->|"1. 못 지우면 옆에 이어 써요."| n0
  n4 -->|"1. (그대로 조금 더 있는다)"| n5
  n4 -->|"2. …할 말이 있어요. 우리, 그만해…"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_isern_act3.json:10` · 화자 이세른 몰라스

> 이세른이 분필 하나를 손안에서 굴리고 있습니다. 무언가 쓰려는 것은 아니고, 손이 가만있지를 못하는 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: isern] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(x_erase) · 엔진 실행 | `10` |
| 2 | 마렌을 만나면 뭐라고 할 거예요? | — | → [maren](#node-maren) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 분필은 왜 들고 있어요? | — | → [chalk](#node-chalk) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node maren

`data/dialogues/camp_isern_act3.json:11` · 화자 이세른 몰라스

> 「'고맙다'부터 하려고 연습하고 있어요. 그래도 그 사람은 분명히 순서가 틀렸다고, 미안하다가 먼저라고 할 거예요. 내 순서를 고치는 사람은 늘 그 사람이었으니까요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 「'고맙다'부터. 연습했어. 그 애는 순서가 틀렸다고 하겠지. 미안하다가 먼저라고.」 이세른의 손안에서 분필이 한 바퀴 돕니다. 「맞는 말이라서 더 싫어.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 틀리면 고쳐 달라고 해요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node chalk

`data/dialogues/camp_isern_act3.json:12` · 화자 이세른 몰라스

> 「15년 전의 식을 고치려면 지워지는 것으로 써야 해요. 잉크로 쓴 건 지울 수 없으니까요.」 이세른이 손끝에 묻은 하얀 가루를 가만히 들여다봅니다. 「…사람도 그런지는 아직 증명하지 못했어요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 「[stern]내 식을 고치러 가니까. 지워지는 걸로 써야지. 잉크로 썼다가 15년이 갔어.[/stern]」 이세른이 손끝에 묻은 가루를 탁탁 털어 냅니다. 「…사람도 고쳐지는지는 몰라. [b]증명 안 됐어.[/b]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 못 지우면 옆에 이어 써요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `12` |

### node leave

`data/dialogues/camp_isern_act3.json:13` · 화자 이세른 몰라스 · **대화 끝**

> 내내 구르던 분필이 이세른의 손안에서 멈춥니다.

### node close

`data/dialogues/camp_isern_act3.json:14` · 화자 이세른 몰라스

> 이세른이 당신의 맥을 짚습니다. 하나, 둘. 요즘은 늘 셋에서 그만둡니다. 이유를 물으니 [whisper]충분한 표본이라서[/whisper]라고 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `14` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(x_erase) · 엔진 실행 | `14` |

### node close_stay

`data/dialogues/camp_isern_act3.json:15` · 화자 이세른 몰라스 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_isern_act3.json:16` · 화자 이세른 몰라스 · **대화 끝**

> 이세른은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) / {"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern)<br>{"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) | 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
