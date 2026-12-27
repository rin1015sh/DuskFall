# camp_bruna_act1 — 브루나 오스케

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 오스케 / Bruna Oske |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 17(조건 5, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 11/12 방문 |
| 원본 | `data/dialogues/camp_bruna_act1.json` |
| 기획 메모(원본 note_ko) | 1막 캠프 대화(브루나). 악 루트 이탈 포함. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_bruna_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_bruna_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>브루나가 허리에 찬 작은 종을 닦고 있습…"]
  n1["voice<br/>브루나가 닦던 종을 신발 옆에 내려놓습니…"]
  n2["refused<br/>브루나는 멀쩡한 신발 끈을 풀었다가 고쳐…"]
  n3["olune<br/>「하루 닫아 주는 엄마요. 일 끝내고 신…"]
  n4["dream<br/>「양조장이요. 동생 헤다랑. 이름도 정했…<br/>⚑bruna_told_brewery"]
  n5["bell<br/>브루나가 종을 손바닥에 올려놓고 무게를 …"]
  n6(["leaving<br/>브루나는 벌써 길 떠나는 옷으로 갈아입고…<br/>⚑bruna_left<br/>－동료"])
  class n6 fin
  n7(["leave<br/>「잘 자요. 아침까지 일어나지 마요. 아…"])
  class n7 fin
  n8["names<br/>브루나는 아무것도 묻지 않고 책을 받아 …"]
  n9["close<br/>브루나가 두 팔을 활짝 벌립니다. 「어서…"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>브루나는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_bruna"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"🔒2. (이름의 책을 내민다) 읽어 줄 …"| n8
  n0 -->|"🔒3. 브루나, 짐은 왜 싸요?"| n6
  n0 -->|"🔒4. 그 목소리, 누구예요?"| n1
  n0 -->|"🔒5. 부르지 말라고 해서 미안해요. 힘…"| n2
  n0 -->|"6. 올루네는 어떤 신이에요?"| n3
  n0 -->|"7. 사제 말고, 하고 싶은 거 있어요…"| n4
  n0 -->|"8. 종은 왜 안 울려요?"| n5
  n0 -->|"9. 잘 자요."| n7
  n1 -->|"1. 애는 나았어요."| n0
  n2 -->|"1. 욕은 하셔도 돼요."| n0
  n3 -->|"1. 그래서 신고 자는군요."| n0
  n4 -->|"1. 쓴 걸로 한 잔 예약할게요."| n0
  n5 -->|"1. 칠 날이 오겠죠."| n0
  n8 -->|"1. 고마워요, 브루나."| n0
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_bruna_act1.json:10` · 화자 브루나 오스케

> 브루나가 허리에 찬 작은 종을 닦고 있습니다. 소리가 나지 않게 엄지로 추를 꼭 누르고 있습니다. 「왜요. 장례 예약이면 다음 달까지 꽉 찼어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: bruna] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | (이름의 책을 내민다) 읽어 줄 이름이 있어요. | [이름의 책: unread] | → [names](#node-names) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `10` |
| 3 | 브루나, 짐은 왜 싸요? | `act1_refugees_given` | → [leaving](#node-leaving) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `10` |
| 4 | 그 목소리, 누구예요? | `bruna_voice_answered` | → [voice](#node-voice) | 구현 완료 — 줄거리 시뮬레이션(leave, x_walk) · 엔진 실행 | `10` |
| 5 | 부르지 말라고 해서 미안해요. 힘들었죠? | `bruna_voice_refused` | → [refused](#node-refused) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_erase, x_rite) · 엔진 실행 | `10` |
| 6 | 올루네는 어떤 신이에요? | — | → [olune](#node-olune) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 7 | 사제 말고, 하고 싶은 거 있어요? | — | → [dream](#node-dream) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 8 | 종은 왜 안 울려요? | — | → [bell](#node-bell) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 9 | 잘 자요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, min, min_fight, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node voice

`data/dialogues/camp_bruna_act1.json:11` · 화자 브루나 오스케

> 브루나가 닦던 종을 신발 옆에 내려놓습니다. 「[wary]몰라요. 안 물어봤어요, [whisper]물으면 바로 대답할 것 같아서.[/whisper] 들어 보고 마음에 안 들면요, 그 애 열은 누가 내려 준 게 되는 거예요? 도로 물러요?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 애는 나았어요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(leave, x_walk) · 엔진 실행 | `11` |

### node refused

`data/dialogues/camp_bruna_act1.json:12` · 화자 브루나 오스케

> 브루나는 멀쩡한 신발 끈을 풀었다가 고쳐 맵니다. 「[smile]힘들었죠. 애는 끙끙대지, 나는 해 줄 게 없지, 이런 염— 아니, 죄송해요, 입이. 근데 고마워요. 한 번 불렀으면 계속 불렀을 거예요. 쉽거든요. 삽질보다 훨씬.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 욕은 하셔도 돼요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_erase, x_rite) · 엔진 실행 | `12` |

### node olune

`data/dialogues/camp_bruna_act1.json:13` · 화자 브루나 오스케

> 「[smile]하루 닫아 주는 엄마요. 일 끝내고 신발 벗을 때 있죠, 발가락 쫙 펴지고, 아, 오늘은 끝났다. 그게 올루네예요. …요즘은 다들 신발을 못 벗어요. 하루가 안 끝나서.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서 신고 자는군요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node dream

`data/dialogues/camp_bruna_act1.json:14` · 화자 브루나 오스케

> 「[smile]양조장이요. 동생 헤다랑. 이름도 정했어요, '하루 끝'. 장례 끝나면 다들 한잔하잖아요, 난 평생 남이 따라 주는 것만 봤거든.[/smile]」 그러더니 신이 나서 손가락까지 꼽아 가며 술을 셉니다. 「[grin]흑맥주 하나, 꿀술 하나, 그리고 아주 쓴 거 하나. 쓴 건 장례용.[/grin]」

도착 효과: 깃발 켬: [`bruna_told_brewery`](../10_World_State_and_Flags/flags_abc.md#bruna_told_brewery)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 쓴 걸로 한 잔 예약할게요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node bell

`data/dialogues/camp_bruna_act1.json:15` · 화자 브루나 오스케

> 브루나가 종을 손바닥에 올려놓고 무게를 달아 보듯 까딱거립니다. 「해가 딱 넘어갈 때 치는 종이거든요, 이게. 해가 안 넘어가니 칠 일이 있나요. 올루네 사제들 종이 15년째 다 이래요. 광만 나요. 거울로 써도 돼, 이제.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 칠 날이 오겠죠. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `15` |

### node leaving

`data/dialogues/camp_bruna_act1.json:16` · 화자 브루나 오스케 · **대화 끝**

> 브루나는 벌써 길 떠나는 옷으로 갈아입고 허리에 종을 달고 있습니다. 「난 사람을 묻는 사람이에요. 산 사람을 묶어서 보내는 사람이 아니라. [shake]당신들한텐 종도 안—[/shake]」 거기까지 말하고는 입을 꾹 다뭅니다. 「[sad]…아니에요. 그 말은 안 할래요. 잘 있어요.[/sad]」

도착 효과: 깃발 켬: [`bruna_left`](../10_World_State_and_Flags/flags_abc.md#bruna_left) / 파티 이탈: 브루나 오스케

### node leave

`data/dialogues/camp_bruna_act1.json:17` · 화자 브루나 오스케 · **대화 끝**

> 「[smile]잘 자요. 아침까지 일어나지 마요. 아, 아침이 없지.[/smile]」

### node names

`data/dialogues/camp_bruna_act1.json:18` · 화자 브루나 오스케

> 브루나는 아무것도 묻지 않고 책을 받아 펴더니, 종을 한 번 울립니다. 그러고는 이름과, 무엇을 하던 사람인지만 하나씩 읽어 줍니다. 좋은 사람이었는지는 말하지 않습니다. 다 읽은 이름에는 줄을 긋습니다. 「…됐어요. 이제 이건 당신만 아는 이름이 아니에요. 그게 장례예요. 별거 아니죠. 별거 아닌 걸 안 하면 별일이 돼요.」

도착 효과: 이름의 책 의식

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 고마워요, 브루나. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, x_erase) · 엔진 실행 | `18` |

### node close

`data/dialogues/camp_bruna_act1.json:19` · 화자 브루나 오스케

> 브루나가 두 팔을 활짝 벌립니다. 「[smile]어서 와요, 어서 와. 아이고, 살아 있네. 따뜻한 거 봐.[/smile]」 매번 하는 말인데 매번 정말로 기뻐합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `19` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, x_erase, x_rite, x_walk) · 엔진 실행 | `19` |

### node close_stay

`data/dialogues/camp_bruna_act1.json:20` · 화자 브루나 오스케 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_bruna_act1.json:21` · 화자 브루나 오스케 · **대화 끝**

> 브루나는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna) / {"type": "favor", "who": "bruna", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leaving](#node-leaving) | greet「브루나, 짐은 왜 싸요?」 | 깃발 켬: [`bruna_left`](../10_World_State_and_Flags/flags_abc.md#bruna_left)<br>파티 이탈: 브루나 오스케 |
| [leave](#node-leave) | greet「잘 자요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna)<br>{"type": "favor", "who": "bruna", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bruna_told_brewery`](../10_World_State_and_Flags/flags_abc.md#bruna_told_brewery) | 대화 [bruna_high_priest/greet](../04_Dialogue_Database/bruna_high_priest.md#node-greet) 선택지 1 — 선택지 조건<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 brewery |
| [`bruna_left`](../10_World_State_and_Flags/flags_abc.md#bruna_left) | 퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 left<br>퀘스트 [하루를 닫는 노래](../05_Quest_Database/cq_bruna.md) — 퀘스트 단계 end_bruna_left (완료)<br>에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함) |
| [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna) | 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함) |
