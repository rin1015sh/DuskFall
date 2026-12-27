# camp_bruna_act2 — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 16(조건 5, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 10/12 방문 |
| 원본 | `data/dialogues/camp_bruna_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(브루나). '그 밤' = [C-브루나-2] 직후. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_bruna_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_bruna_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 종을 닦지도 않고 그냥 쥐고 있…"]
  n1["released<br/>브루나가 웃으면서 이야기를 시작합니다. …"]
  n2["released2<br/>「섬기긴 뭘 섬겨요. 사람 묻고, 사람 …"]
  n3["mantle<br/>브루나가 빛나는 손을 이리저리 뒤집어 봅…"]
  n4["mantle2<br/>「모르겠어요. 올루네도 좋아서 맡은 건 …"]
  n5["serei<br/>브루나는 대답하면서 종을 꼭 쥡니다. 「…"]
  n6["daily<br/>「썼어요. '양조장 터 알아봐 놔, 물 …"]
  n7(["leave<br/>「잘 자요. 신발은 벗고요.」"])
  class n7 fin
  n8["names<br/>브루나는 책을 받아 불빛 쪽으로 기울이고…"]
  n9["close<br/>브루나가 두 팔을 활짝 벌립니다. 「어서…"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>브루나는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_bruna"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"🔒2. (이름의 책을 내민다) 읽어 줄 …"| n8
  n0 -->|"🔒3. 그 종소리, 아직 귀에 있어요."| n1
  n0 -->|"🔒4. 브루나, 손이 빛나요."| n3
  n0 -->|"🔒5. 세레이 원장, 어땠어요?"| n5
  n0 -->|"6. 헤다한테 편지는 썼어요?"| n6
  n0 -->|"7. 잘 자요."| n7
  n1 -->|"1. 이제는 뭘 섬겨요?"| n2
  n2 -->|"1. 첫 손님은 나예요."| n0
  n3 -->|"1. 싫으면 내려놓을 수 있어요?"| n4
  n4 -->|"1. 뒤쪽은 내가 들게요."| n0
  n5 -->|"1. 당신은 멈췄잖아요."| n0
  n6 -->|"1. 나가서 직접 줘요."| n0
  n8 -->|"1. (그은 줄을 본다)"| n0
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_bruna_act2.json:10` · 화자 브루나 오스케

> 브루나가 종을 닦지도 않고 그냥 쥐고 있습니다. 옆에 둔 헝겊은 접힌 그대로입니다. 「앉아요. 신발 말리는 중이에요.」 그런데 당신이 보기에 신발은 벌써 말라 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: bruna] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(dead, side, side_fight) · 엔진 실행 | `10` |
| 2 | (이름의 책을 내민다) 읽어 줄 이름이 있어요. | [이름의 책: unread] | → [names](#node-names) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, x_erase) · 엔진 실행 | `10` |
| 3 | 그 종소리, 아직 귀에 있어요. | `bruna_goddess_released` | → [released](#node-released) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat) · 엔진 실행 | `10` |
| 4 | 브루나, 손이 빛나요. | `bruna_mantle_taken` | → [mantle](#node-mantle) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `10` |
| 5 | 세레이 원장, 어땠어요? | `serei_met_bruna` | → [serei](#node-serei) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 헤다한테 편지는 썼어요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 7 | 잘 자요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node released

`data/dialogues/camp_bruna_act2.json:11` · 화자 브루나 오스케

> 브루나가 웃으면서 이야기를 시작합니다. 「[smile]칠 일이 생기긴 하더라고요. 딱 한 번. 내가 내 신 장례를 치렀어요. 사제 이십 년에 이런 장례는 또 처음이네. 노래도 끝까지 안 틀리고, [fade]나 진짜 잘했—[/fade][/smile]」 웃던 얼굴 그대로, 뒷말이 나오지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이제는 뭘 섬겨요? | — | → [released2](#node-released2) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat) · 엔진 실행 | `11` |

### node released2

`data/dialogues/camp_bruna_act2.json:12` · 화자 브루나 오스케

> 「섬기긴 뭘 섬겨요. 사람 묻고, 사람 고치고, 술 팔 거예요. 원래 하던 거. 신이 계실 때도 삽은 내가 들었어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 첫 손님은 나예요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, dead, fight, king, seat) · 엔진 실행 | `12` |

### node mantle

`data/dialogues/camp_bruna_act2.json:13` · 화자 브루나 오스케

> 브루나가 빛나는 손을 이리저리 뒤집어 봅니다. 「[tired]뜨겁죠. 이게 신 되는 느낌이면 별로예요, 새 신발보다 별로야. 다들 나한테 기도 안 했으면 좋겠어요. 들리거든요. 다. 지금도 누가 신발 한 짝을 찾아 달래.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 싫으면 내려놓을 수 있어요? | — | → [mantle2](#node-mantle2) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `13` |

### node mantle2

`data/dialogues/camp_bruna_act2.json:14` · 화자 브루나 오스케

> 「모르겠어요. 올루네도 좋아서 맡은 건 아니었을걸요. 관 앞쪽은 꼭 남더라고. 다들 눈치만 보다가, 그냥, 누가 드는 거죠.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뒤쪽은 내가 들게요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `14` |

### node serei

`data/dialogues/camp_bruna_act2.json:15` · 화자 브루나 오스케

> 브루나는 대답하면서 종을 꼭 쥡니다. 「[sad]그 사람이 나예요. 그 목소리를 계속 불렀으면 딱 그렇게 됐을 나. 근데 [whisper]손이 따뜻하더라고요.[/whisper] 이런 젠— …나빠 보였으면 얼마나 좋아요.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 당신은 멈췄잖아요. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `15` |

### node daily

`data/dialogues/camp_bruna_act2.json:16` · 화자 브루나 오스케

> 「썼어요. '양조장 터 알아봐 놔, 물 좋은 데로.' 답장 올 리는 없죠, 우린 경계 안이잖아. 부칠 데도 없는데 봉투까지 붙였네.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나가서 직접 줘요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |

### node leave

`data/dialogues/camp_bruna_act2.json:17` · 화자 브루나 오스케 · **대화 끝**

> 「잘 자요. 신발은 벗고요.」

### node names

`data/dialogues/camp_bruna_act2.json:18` · 화자 브루나 오스케

> 브루나는 책을 받아 불빛 쪽으로 기울이고 [gold]종을 한 번 울립니다.[/gold] 이름과 무엇을 하던 사람인지만 읽는데, 가끔 아는 사람에게 하듯 말을 건넵니다. 「[sad]…고생했다. 누워. 너는, 아이고, [whisper]너는 왜 벌써 여기 있냐.[/whisper][/sad]」 다 읽은 이름에는 줄을 긋습니다. 「됐어요. 이제 당신 혼자 아는 이름 아니에요.」

도착 효과: 이름의 책 의식

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그은 줄을 본다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, x_erase) · 엔진 실행 | `18` |

### node close

`data/dialogues/camp_bruna_act2.json:19` · 화자 브루나 오스케

> 브루나가 두 팔을 활짝 벌립니다. 「[smile]어서 와요, 어서 와. 아이고, 살아 있네. 따뜻한 거 봐.[/smile]」 매번 하는 말인데 매번 정말로 기뻐합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `19` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(dead, side, side_fight) · 엔진 실행 | `19` |

### node close_stay

`data/dialogues/camp_bruna_act2.json:20` · 화자 브루나 오스케 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_bruna_act2.json:21` · 화자 브루나 오스케 · **대화 끝**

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
