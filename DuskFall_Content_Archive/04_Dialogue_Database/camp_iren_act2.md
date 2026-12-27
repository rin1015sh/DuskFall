# camp_iren_act2 — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 14(조건 5, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 7/10 방문 |
| 원본 | `data/dialogues/camp_iren_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(이렌, 악 루트). '그 밤' = [C-이렌-2] 직후. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_iren_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_iren_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이렌이 두 손을 펴서 불을 쬐고 있다가,…"]
  n1["turned<br/>이렌은 웃으면서 이야기하는데, 말 사이마…"]
  n2["stars<br/>「…우리 별은 반짝이지 않아요. 깜빡여요…"]
  n3["faith<br/>「원장님이 그러셨어요. 다 돌려받는다고.…"]
  n4["bargain<br/>이렌이 불빛에 손을 대고 있는데, 손끝으…"]
  n5["daily<br/>「다시 첫 한 입 맛만 나요. 경계 밖에…"]
  n6(["leave<br/>「잘 주무세요. 불은 제가 볼게요.」"])
  class n6 fin
  n7["close<br/>이렌이 당신의 어깨에 기대어 눈을 감습니…"]
  n8(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n8 fin
  n9(["close_end<br/>이렌은 까닭을 묻지 않습니다. 물어도 되…<br/>⚑ended_iren"])
  class n9 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n7
  n0 -->|"🔒2. 흰 천이 없으니 추워 보여요."| n1
  n0 -->|"🔒3. 다들 깨웠네요. 당신은 괜찮아요?"| n1
  n0 -->|"🔒4. 원장님 말, 아직 믿어요?"| n3
  n0 -->|"🔒5. 왕이 당신을 먼저 고쳐 준댔어요."| n4
  n0 -->|"6. 여기 음식은 어때요?"| n5
  n0 -->|"7. 잘 자요."| n6
  n1 -->|"1. 숨 말고 별 얘기 해요. 고향 별…"| n2
  n2 -->|"1. 같이 봐요. 그 별."| n0
  n3 -->|"1. 숨 쉬어요. 지금."| n0
  n4 -->|"1. 값은 안 물어봐요?"| n0
  n5 -->|"1. 나가면 또 먹어요."| n0
  n7 -->|"1. (그대로 조금 더 있는다)"| n8
  n7 -->|"2. …할 말이 있어요. 우리, 그만해…"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_iren_act2.json:10` · 화자 이렌 콜

> 이렌이 두 손을 펴서 불을 쬐고 있다가, 당신을 보고 옆자리를 내줍니다. 「[smile]앉으세요. 이쪽이 연기가 덜 와요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: iren] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 2 | 흰 천이 없으니 추워 보여요. | `iren_turned` | → [turned](#node-turned) | 구현 완료 — 줄거리 시뮬레이션(dead)* · 엔진 실행 | `10` |
| 3 | 다들 깨웠네요. 당신은 괜찮아요? | `iren_freed_kept` | → [turned](#node-turned) | 구현 완료 — 줄거리 시뮬레이션(dead)* · 엔진 실행 | `10` |
| 4 | 원장님 말, 아직 믿어요? | `iren_faith_kept` | → [faith](#node-faith) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 왕이 당신을 먼저 고쳐 준댔어요. | `bargain_for_iren` | → [bargain](#node-bargain) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 여기 음식은 어때요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |
| 7 | 잘 자요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `10` |

### node turned

`data/dialogues/camp_iren_act2.json:11` · 화자 이렌 콜

> 이렌은 웃으면서 이야기하는데, 말 사이마다 일부러 숨을 쉬는 것이 보입니다. 「[smile]괜찮아요. …오늘은 숨을 안 멈추려고요. 멈추면, 세게 될까 봐. [whisper]남은 숨을.[/whisper] 웃기죠. 평생 시간이 멈추길 바랐는데, 이제 하나 쉴 때마다 하나 줄어요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숨 말고 별 얘기 해요. 고향 별. | — | → [stars](#node-stars) | 구현 완료 — 줄거리 시뮬레이션(dead) · 엔진 실행 | `11` |

### node stars

`data/dialogues/camp_iren_act2.json:12` · 화자 이렌 콜

> 「…우리 별은 반짝이지 않아요. 깜빡여요. 숨 쉬듯이. 어릴 때는 별이 정말 숨을 쉬는 줄 알고, 저도 숨을 참았어요. 그러면, 기다려 줄 줄 알고요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 봐요. 그 별. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead) · 엔진 실행 | `12` |

### node faith

`data/dialogues/camp_iren_act2.json:13` · 화자 이렌 콜

> 「원장님이 그러셨어요. 다 돌려받는다고. 이분들도, [fade]저도—[/fade]」 말을 하던 도중에 이렌의 숨이 뚝 멎습니다. 당신이 기다리는 동안 장작 하나가 무너지고, 그제야 숨이 돌아옵니다. 「…놀라셨죠. 요즘 조금, 길어져요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 숨 쉬어요. 지금. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node bargain

`data/dialogues/camp_iren_act2.json:14` · 화자 이렌 콜

> 이렌이 불빛에 손을 대고 있는데, 손끝으로 빛이 조금 비쳐 나옵니다. 「[smile]첫 번째로요. 그 말, 좋네요. 저는 첫 번째였던 적이 없어서요. 원정대에서도… 마지막까지 남았을 뿐이에요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 값은 안 물어봐요? | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `14` |

### node daily

`data/dialogues/camp_iren_act2.json:15` · 화자 이렌 콜

> 「[sad]다시 첫 한 입 맛만 나요. 경계 밖에서 먹은 그 스튜, 짠 거. 그게 자꾸 생각나요. 혀가 아릴 만큼 짰는데.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나가면 또 먹어요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `15` |

### node leave

`data/dialogues/camp_iren_act2.json:16` · 화자 이렌 콜 · **대화 끝**

> 「잘 주무세요. 불은 제가 볼게요.」

### node close

`data/dialogues/camp_iren_act2.json:17` · 화자 이렌 콜

> 이렌이 당신의 어깨에 기대어 눈을 감습니다. 「[whisper]잠깐만요. 숨 쉬는 거예요. …진짜로, 그냥 쉬는 거예요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `17` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `17` |

### node close_stay

`data/dialogues/camp_iren_act2.json:18` · 화자 이렌 콜 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_iren_act2.json:19` · 화자 이렌 콜 · **대화 끝**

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
| [`ended_iren`](../10_World_State_and_Flags/flags_def.md#ended_iren) | 에필로그 `love_iren` — 에필로그 묶음 love_iren(꺼져 있어야 함) |
