# camp_tis_act2 — 티스 마르로우

| 항목 | 내용 |
|---|---|
| 화자 | 티스 마르로우 / Tis Marrow |
| 인물 | [티스 마르로우](../03_NPC_Database/tis.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 15(조건 4, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 10/12 방문 |
| 원본 | `data/dialogues/camp_tis_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(티스). '그 밤' = [C-티스-2] 직후 — 동전을 처음 떨어뜨림. 자기 목소리(tis_own_voice). 폭로하면 떠남. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `tis` · 우선순위 20 | `act2_started` | `data/dialogues/camp_tis_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_tis_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>티스가 손가락 사이로 동전을 굴리고 있습…"]
  n1["night<br/>동전이 티스의 손에서 떨어져 바닥에 구릅…"]
  n2["own<br/>티스가 입을 열었다가 그냥 다물고, 다시…<br/>⚑tis_own_voice"]
  n3["not_yet<br/>「다음에. 오늘은 남의 목소리도 안 나와…"]
  n4["per<br/>티스는 동전을 굴리지 않고 손안에 꼭 쥐…"]
  n5["tricked<br/>「'아빠 아직 버티니?' '그럼, 버티지…"]
  n6(["expose<br/>티스가 웃습니다. 그런데 끝나야 할 데서…<br/>⚑tis_left<br/>－동료"])
  class n6 fin
  n7["daily<br/>「'내 말투 흉내 내지 마.' …어때, …"]
  n8(["leave<br/>「잘 자.」"])
  class n8 fin
  n9["close<br/>티스가 당신의 손바닥에 동전을 놓고, 그…"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>티스는 까닭을 묻지 않습니다. 물어도 되…<br/>⚑ended_tis"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"🔒2. 티스. 고요골에서 나온 뒤로 농담…"| n1
  n0 -->|"🔒3. 아버지는 좀 어때?"| n4
  n0 -->|"🔒4. 엄마가 계속 물어보지? 아빠 괜찮…"| n5
  n0 -->|"5. 다들 모아 놓고 말할 거야. 네가…"| n6
  n0 -->|"6. 내 말투 흉내 내지 마."| n7
  n0 -->|"7. 잘 자."| n8
  n1 -->|"1. 성공: 엄마 목소리 말고. 네 목소리로 …  설득 매력 DC 13 "| n2
  n1 -.->|"1. 실패: 엄마 목소리 말고. 네 목소리로 …"| n3
  n2 -->|"1. (동전을 주워 건넨다)"| n0
  n3 -->|"1. (더 묻지 않는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. (더 묻지 않는다)"| n0
  n7 -->|"1. (다른 걸 묻는다)"| n0
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_tis_act2.json:10` · 화자 티스 마르로우

> 티스가 손가락 사이로 동전을 굴리고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: tis] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(alt, black) · 엔진 실행 | `10` |
| 2 | 티스. 고요골에서 나온 뒤로 농담을 한 번도 안 했어. | `met_rowena` | → [night](#node-night) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `10` |
| 3 | 아버지는 좀 어때? | `per_in_camp` | → [per](#node-per) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `10` |
| 4 | 엄마가 계속 물어보지? 아빠 괜찮냐고. | `tis_mother_tricked` | → [tricked](#node-tricked) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `10` |
| 5 | 다들 모아 놓고 말할 거야. 네가 그동안 뭘 팔고 다녔는지. | — | → [expose](#node-expose) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `10` |
| 6 | 내 말투 흉내 내지 마. | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 7 | 잘 자. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node night

`data/dialogues/camp_tis_act2.json:11` · 화자 티스 마르로우

> 동전이 티스의 손에서 떨어져 바닥에 구릅니다. 한 번도 놓친 적이 없던 동전인데, 티스는 주울 생각도 하지 않습니다. 「…떨어뜨렸네. 처음이야. 웃긴 게 뭔지 알아? 8년 동안 내가 흉내 낸 그 목소리, 그거 아빠한테 쓰던 목소리야. 나한테 쓰던 게 아니라. 엄마가 날 어떻게 불렀는지는… [fade]기억도 안 나.[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 엄마 목소리 말고. 네 목소리로 네 이름을 불러 봐. | 🎲 설득(매력) DC 13 | 성공 → [own](#node-own)<br>실패 → [not_yet](#node-not_yet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `11` |

### node own

`data/dialogues/camp_tis_act2.json:12` · 화자 티스 마르로우

> 티스가 입을 열었다가 그냥 다물고, 다시 엽니다. 이번에 나온 것은 누구의 흉내도 아닙니다. 「…[drop]티스.[/drop]」 티스는 코를 훌쩍이면서 웃습니다. 「[smile]이상하다. 내 목소리가 제일 어색해.[/smile]」

도착 효과: 깃발 켬: [`tis_own_voice`](../10_World_State_and_Flags/flags_stuv.md#tis_own_voice)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (동전을 주워 건넨다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `12` |

### node not_yet

`data/dialogues/camp_tis_act2.json:13` · 화자 티스 마르로우

> 「[tired]다음에. 오늘은 남의 목소리도 안 나와.[/tired]」 티스는 떨어진 동전을 줍는 대신 발로 슬슬 끌어옵니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node per

`data/dialogues/camp_tis_act2.json:14` · 화자 티스 마르로우

> 티스는 동전을 굴리지 않고 손안에 꼭 쥐고 있습니다. 「[smile]오늘은 나를 '로웨나'라고 불렀어. 커튼도 없는데. …그냥 '응' 했어. 내 목소리로. 근데 그것도 통하더라.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `14` |

### node tricked

`data/dialogues/camp_tis_act2.json:15` · 화자 티스 마르로우

> 「[tired]'[wave]아빠 아직 버티니?[/wave]' '그럼, 버티지.' 이걸 하루에 여섯 번. 여섯 번이면 단골인데, 단골 할인도 없이.[/tired]」 티스는 동전을 튕기려다가 그만둡니다. 「[tired]나 원래 이 일 잘했는데. 요즘은 [fade]숨이 차.[/fade][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, talk, x_erase) · 엔진 실행 | `15` |

### node expose

`data/dialogues/camp_tis_act2.json:16` · 화자 티스 마르로우 · **대화 끝**

> 티스가 웃습니다. 그런데 끝나야 할 데서 웃음이 끝나지 않습니다. 「[smile]아. 그래. 다들 알게 되는 거네. …그럼 난 갈게. 손님들이 다 알면 그 장사는 끝이야.[/smile]」 티스는 정말로 짐을 싸더니, 가기 전에 당신 손에 동전 하나를 쥐여 줍니다. 「거스름돈.」

도착 효과: 깃발 켬: [`tis_left`](../10_World_State_and_Flags/flags_stuv.md#tis_left) / 파티 이탈: 티스 마르로우

### node daily

`data/dialogues/camp_tis_act2.json:17` · 화자 티스 마르로우

> 「[grin]'[wave]내 말투 흉내 내지 마.[/wave]' …어때, 똑같지? 끝에서 턱 드는 것까지. 안 할게. 아마.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `17` |

### node leave

`data/dialogues/camp_tis_act2.json:18` · 화자 티스 마르로우 · **대화 끝**

> 「잘 자.」

### node close

`data/dialogues/camp_tis_act2.json:19` · 화자 티스 마르로우

> 티스가 당신의 손바닥에 동전을 놓고, 그 위에 제 손을 덮습니다. 「[smile]앞이면 네가 안고, 뒤면 내가 안고.[/smile]」 동전은 확인하지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `19` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(alt, black) · 엔진 실행 | `19` |

### node close_stay

`data/dialogues/camp_tis_act2.json:20` · 화자 티스 마르로우 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_tis_act2.json:21` · 화자 티스 마르로우 · **대화 끝**

> 티스는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis) / {"type": "favor", "who": "tis", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [expose](#node-expose) | greet「다들 모아 놓고 말할 거야. 네가 그동안 뭘 팔…」 | 깃발 켬: [`tis_left`](../10_World_State_and_Flags/flags_stuv.md#tis_left)<br>파티 이탈: 티스 마르로우 |
| [leave](#node-leave) | greet「잘 자.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis)<br>{"type": "favor", "who": "tis", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tis_own_voice`](../10_World_State_and_Flags/flags_stuv.md#tis_own_voice) | 대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 긴 휴식 장면 조건<br>대화 [bond_tis_3](../04_Dialogue_Database/bond_tis_3.md) — 캠프 대화 조건<br>대화 [tis_last_night/greet](../04_Dialogue_Database/tis_last_night.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 own |
| [`tis_left`](../10_World_State_and_Flags/flags_stuv.md#tis_left) | 퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 tis_left<br>퀘스트 [마지막 인사](../05_Quest_Database/cq_tis.md) — 퀘스트 단계 end_tis_left (완료)<br>에필로그 `tis/tis_1` — 에필로그 장면<br>에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함) |
| [`ended_tis`](../10_World_State_and_Flags/flags_def.md#ended_tis) | 에필로그 `love_tis` — 에필로그 묶음 love_tis(꺼져 있어야 함) |
