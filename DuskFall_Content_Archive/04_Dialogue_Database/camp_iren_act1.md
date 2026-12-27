# camp_iren_act1 — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 9 · 선택지 12(조건 2, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 6/9 방문 |
| 원본 | `data/dialogues/camp_iren_act1.json` |
| 기획 메모(원본 note_ko) | 1막 캠프 대화(이렌, 악 루트). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_iren_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_iren_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이렌이 불 곁에 등을 곧게 펴고 앉아 있…"]
  n1["breath<br/>「멈추는 게 아니라 쉬는 거예요. 아팠을…"]
  n2["stars<br/>「여기서는 안 보여요. 별이 뜨려면 밤이…<br/>⚑iren_mentioned_stars"]
  n3["oldman<br/>「당신이 그러자고 하셔서요. …아니, 거…"]
  n4["daily<br/>이렌은 그제야 숟가락을 들어 스튜를 한 …"]
  n5(["leave<br/>「잘 주무세요. 일어나셔도 저녁일 거예요…"])
  class n5 fin
  n6["close<br/>이렌이 당신의 어깨에 기대어 눈을 감습니…"]
  n7(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n7 fin
  n8(["close_end<br/>이렌은 까닭을 묻지 않습니다. 물어도 되…<br/>⚑ended_iren"])
  class n8 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n6
  n0 -->|"2. 왜 숨을 멈춰요?"| n1
  n0 -->|"3. 고향 별은 어떤 곳이에요?"| n2
  n0 -->|"🔒4. 하스킨 씨는 왜 보내 줬어요?"| n3
  n0 -->|"5. 그릇이 그대로네요. 먹기는 해요?"| n4
  n0 -->|"6. 잘 자요."| n5
  n1 -->|"1. 안 숨겨도 돼요."| n0
  n2 -->|"1. 다음은 있어요."| n0
  n3 -->|"1. 말 안 할게요."| n0
  n4 -->|"1. 식기 전에 먹어요."| n0
  n6 -->|"1. (그대로 조금 더 있는다)"| n7
  n6 -->|"2. …할 말이 있어요. 우리, 그만해…"| n8
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_iren_act1.json:10` · 화자 이렌 콜

> 이렌이 불 곁에 등을 곧게 펴고 앉아 있습니다. 가만 보니 숨 쉬던 가슴이 뚝 멎었다가, 조금 뒤에야 다시 움직입니다. 「아, 앉으세요. 불은 좋네요. 저녁 안에서는 불도 멈춰 있거든요. 타는데, 줄지를 않아요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: iren] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 왜 숨을 멈춰요? | — | → [breath](#node-breath) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 3 | 고향 별은 어떤 곳이에요? | — | → [stars](#node-stars) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 4 | 하스킨 씨는 왜 보내 줬어요? | `iren_let_one_go` | → [oldman](#node-oldman) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 5 | 그릇이 그대로네요. 먹기는 해요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 6 | 잘 자요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |

### node breath

`data/dialogues/camp_iren_act1.json:11` · 화자 이렌 콜

> 「[smile]멈추는 게 아니라 쉬는 거예요. 아팠을 때는 한 번 들이쉬는 데 손을 꼭 쥐어야 했거든요. 그래서 가끔, 보는 분이 없을 때 쉬어요. …들켰네요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 숨겨도 돼요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `11` |

### node stars

`data/dialogues/camp_iren_act1.json:12` · 화자 이렌 콜

> 「여기서는 안 보여요. 별이 뜨려면 밤이 와야 하는데, [fade]밤이 오면 저는…[/fade]」 이렌은 말을 맺지 않고, 대신 담요를 당신 쪽으로 밀어 줍니다. 「춥지 않으세요? 별 얘기는 다음에 해요. 다음이 있으면.」

도착 효과: 깃발 켬: [`iren_mentioned_stars`](../10_World_State_and_Flags/flags_ghij.md#iren_mentioned_stars)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 다음은 있어요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `12` |

### node oldman

`data/dialogues/camp_iren_act1.json:13` · 화자 이렌 콜

> 「[sad]당신이 그러자고 하셔서요. …아니, 거짓말이네요. 그분 손이 저 아팠을 때처럼 떨렸어요. 데려가지 않은 분은, 그분이 처음이에요. [whisper]원장님께는 말하지 말아 주세요.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 말 안 할게요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `13` |

### node daily

`data/dialogues/camp_iren_act1.json:14` · 화자 이렌 콜

> 이렌은 그제야 숟가락을 들어 스튜를 한 입 떠먹습니다. 「[smile]먹어요. 경계 밖에서는 맛이 나거든요. 저녁 안에서는 뭘 먹어도 처음 한 입 맛만 계속 나요. 아. 우르사 님 스튜는… 소금이 많네요. 좋아요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 식기 전에 먹어요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `14` |

### node leave

`data/dialogues/camp_iren_act1.json:15` · 화자 이렌 콜 · **대화 끝**

> 「잘 주무세요. 일어나셔도 저녁일 거예요. 놀라지 마세요.」

### node close

`data/dialogues/camp_iren_act1.json:16` · 화자 이렌 콜

> 이렌이 당신의 어깨에 기대어 눈을 감습니다. 「[whisper]잠깐만요. 숨 쉬는 거예요. …진짜로, 그냥 쉬는 거예요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `16` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `16` |

### node close_stay

`data/dialogues/camp_iren_act1.json:17` · 화자 이렌 콜 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_iren_act1.json:18` · 화자 이렌 콜 · **대화 끝**

> 이렌은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren) / {"type": "favor", "who": "iren", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「잘 자요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren)<br>{"type": "favor", "who": "iren", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_mentioned_stars`](../10_World_State_and_Flags/flags_ghij.md#iren_mentioned_stars) | 퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 stars |
| [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren) | 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함) |
