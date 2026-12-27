# camp_bruna_act3 — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 10(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 7/8 방문 |
| 원본 | `data/dialogues/camp_bruna_act3.json` |
| 기획 메모(원본 note_ko) | 3막 캠프(브루나). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 30 | `act3_started` | `data/dialogues/camp_bruna_act3.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_bruna_act3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 맨발로 앉아 종을 닦고 있습니다…"]
  n1["after<br/>「장례요. 아주 큰 거, 15년 치. 그…"]
  n2["scared<br/>「에이, 장례 사제는 남들 무서운 날이 …"]
  n3(["leave<br/>「잘 자요. 내일 해 지면, 그땐 진짜 …"])
  class n3 fin
  n4["names<br/>당신이 말을 꺼내기도 전에 브루나가 손부…"]
  n5["close<br/>브루나가 두 팔을 활짝 벌립니다. 「어서…"]
  n6(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n6 fin
  n7(["close_end<br/>브루나는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_bruna"])
  class n7 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n5
  n0 -->|"🔒2. (이름의 책을 내민다) 읽어 줄 …"| n4
  n0 -->|"3. 내일 끝나면 뭐 할 거예요?"| n1
  n0 -->|"4. 무서워요?"| n2
  n0 -->|"5. 잘 자요."| n3
  n1 -->|"1. 삽은 같이 들어요."| n0
  n2 -->|"1. (종을 주워 준다)"| n0
  n4 -->|"1. 빈칸으로 둬요."| n0
  n5 -->|"1. (그대로 조금 더 있는다)"| n6
  n5 -->|"2. …할 말이 있어요. 우리, 그만해…"| n7
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_bruna_act3.json:10` · 화자 브루나 오스케

> 브루나가 맨발로 앉아 종을 닦고 있습니다. 오늘은 보이지 않는 안쪽까지 닦습니다. 「왔어요? 내일 입을 옷이 없어서 이거라도 닦네요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: bruna] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `10` |
| 2 | (이름의 책을 내민다) 읽어 줄 이름이 있어요. | [이름의 책: unread] | → [names](#node-names) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, talk, x_erase) · 엔진 실행 | `10` |
| 3 | 내일 끝나면 뭐 할 거예요? | — | → [after](#node-after) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `10` |
| 4 | 무서워요? | — | → [scared](#node-scared) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `10` |
| 5 | 잘 자요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite) · 엔진 실행 | `10` |

### node after

`data/dialogues/camp_bruna_act3.json:11` · 화자 브루나 오스케

> 「[smile]장례요. 아주 큰 거, 15년 치. 그다음에 술. 흑맥주, 꿀술, 쓴 거, 순서대로 다. 그다음에… 잘 거예요. 맨발로.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 삽은 같이 들어요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `11` |

### node scared

`data/dialogues/camp_bruna_act3.json:12` · 화자 브루나 오스케

> 「[smile]에이, 장례 사제는 남들 무서운 날이 일하는 날인데.[/smile]」 브루나는 그렇게 말하며 웃다가 종을 놓칩니다. 「…아, 시발. [tremble]무서워. 무서워 죽겠어.[/tremble]」 말해 놓고는 숨을 길게 내쉽니다. 「[smile]와. 이십 년 참은 건데. 시원하네요, 이거.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (종을 주워 준다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `12` |

### node leave

`data/dialogues/camp_bruna_act3.json:13` · 화자 브루나 오스케 · **대화 끝**

> 「[smile]잘 자요. 내일 해 지면, 그땐 진짜 밤이에요. 이불 덮는 밤.[/smile]」

### node names

`data/dialogues/camp_bruna_act3.json:14` · 화자 브루나 오스케

> 당신이 말을 꺼내기도 전에 브루나가 손부터 내밉니다. 책을 받아 종을 울리고, 하나씩 읽어 나갑니다. 목이 쉬어 가는데도 한 이름도 건너뛰지 않고, 마지막 이름까지 줄을 긋습니다. 「…됐다. 다들 누웠어요. 내일은 새로 쓸 이름 없게 해요, 우리. 난 빈칸 좋아해요.」

도착 효과: 이름의 책 의식

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 빈칸으로 둬요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, talk, x_erase) · 엔진 실행 | `14` |

### node close

`data/dialogues/camp_bruna_act3.json:15` · 화자 브루나 오스케

> 브루나가 두 팔을 활짝 벌립니다. 「[smile]어서 와요, 어서 와. 아이고, 살아 있네. 따뜻한 거 봐.[/smile]」 매번 하는 말인데 매번 정말로 기뻐합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `15` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(talk) · 엔진 실행 | `15` |

### node close_stay

`data/dialogues/camp_bruna_act3.json:16` · 화자 브루나 오스케 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_bruna_act3.json:17` · 화자 브루나 오스케 · **대화 끝**

> 브루나는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna) / {"type": "favor", "who": "bruna", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「잘 자요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna)<br>{"type": "favor", "who": "bruna", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna) | 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함) |
