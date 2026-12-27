# camp_isern_act1 — 이세른 몰라스

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 몰라스 / Isern Molas |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 15(조건 4, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 15/15 실행, 줄거리 시뮬레이션이 노드 9/11 방문 |
| 원본 | `data/dialogues/camp_isern_act1.json` |
| 기획 메모(원본 note_ko) | 1막 캠프 대화(이세른) + [C-이세른-1] 낯익은 글자(불탄 마차 계산서 — 조사 태그 wreck_calc_found). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_isern_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_isern_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이세른이 무릎에 편지지를 올려 두고 무언…"]
  n1["calc<br/>「흔한 머리글자예요. 이반 메르, 이솔 …"]
  n2(["pressed<br/>이세른이 쓰던 편지지를 계산서 옆에 나란…<br/>⚑isern_pressed"])
  class n2 fin
  n3["spared<br/>이세른이 당신 말을 고쳐 주려는 듯 입을…<br/>⚑isern_spared_doubt"]
  n4["maren<br/>이세른이 쓰던 편지를 접으며 대답합니다.…<br/>⚑isern_told_maren"]
  n5["corrected<br/>「당신 덕분에 하루 두 번으로 줄었어요.…"]
  n6["daily<br/>「잠이 아니라 명상이고, 정확히는 네 시…"]
  n7(["leave<br/>당신이 물러나자 펜 소리가 다시 이어집니…"])
  class n7 fin
  n8["close<br/>이세른이 당신의 맥을 짚습니다. 하나, …"]
  n9(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n9 fin
  n10(["close_end<br/>이세른은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_isern"])
  class n10 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n8
  n0 -->|"🔒2. 불탄 마차에서 계산서가 나왔어요.…"| n1
  n0 -->|"3. 누구한테 쓰는 편지예요?"| n4
  n0 -->|"🔒4. 요즘은 하루에 몇 번이나 틀려요?"| n5
  n0 -->|"5. 엘프는 잠을 안 잔다던데, 밤새 …"| n6
  n0 -->|"6. 방해했네요. 마저 써요."| n7
  n1 -->|"🔒1. 베스페론 이름이 나왔을 때 펜을 …"| n2
  n1 -->|"2. 필체가 당신 편지랑 같아요. 나란…"| n2
  n1 -->|"3. 그럼 다른 I. M.이겠네요. 넘…"| n3
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n5 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  n8 -->|"1. (그대로 조금 더 있는다)"| n9
  n8 -->|"2. …할 말이 있어요. 우리, 그만해…"| n10
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_isern_act1.json:10` · 화자 이세른 몰라스

> 이세른이 무릎에 편지지를 올려 두고 무언가를 쓰고 있습니다. 언제 봐도 첫 줄은 똑같이 '마렌에게.'입니다. 「말해도 돼요. 쓰면서 듣는 건 어렵지 않고, 정확히는 쓰는 쪽이 더 더디니까요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: isern] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `10` |
| 2 | 불탄 마차에서 계산서가 나왔어요. 서명이 I. M.이던데요. | `wreck_calc_found` | → [calc](#node-calc) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 누구한테 쓰는 편지예요? | — | → [maren](#node-maren) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | 요즘은 하루에 몇 번이나 틀려요? | `isern_corrected` | → [corrected](#node-corrected) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 엘프는 잠을 안 잔다던데, 밤새 뭐 해요? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | 방해했네요. 마저 써요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node calc

`data/dialogues/camp_isern_act1.json:11` · 화자 이세른 몰라스

> 「흔한 머리글자예요. 이반 메르, 이솔 마크, 내가 이름을 댈 수 있는 사람만 세어도 천문원에 I. M.이 열은 있었을 거예요.」 대답은 막힘이 없는데, 펜은 아까부터 종이 한 자리에 멈춰 있습니다. 그 밑으로 잉크가 번져 갑니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 베스페론 이름이 나왔을 때 펜을 떨어뜨렸죠. 그리고 이 필체, 당신 편지랑 같아요. | `isern_flinched` | → [pressed](#node-pressed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `11` |
| 2 | 필체가 당신 편지랑 같아요. 나란히 놓고 볼래요? | — | → [pressed](#node-pressed) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk)* · 엔진 실행 | `11` |
| 3 | 그럼 다른 I. M.이겠네요. 넘어가요. | — | → [spared](#node-spared) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `11` |

### node pressed

`data/dialogues/camp_isern_act1.json:12` · 화자 이세른 몰라스 · **대화 끝**

> 이세른이 쓰던 편지지를 계산서 옆에 나란히 놓습니다. 손이 떨리자 다른 손으로 꾹 눌러 둡니다. 「[fear]…같은 필체네요. 그런데 나는 해의 길을 일곱 점에 묶는 계산 같은 건 해 본 적이 없고, 했다면 그런 걸 잊었을 리도 없어요. [slow]기억은 없다는데 손은 안다고 하면,[/slow] 둘 중 어느 쪽을 고쳐야 하는 걸까요. …오늘은 여기까지만 할게요.[/fear]」

도착 효과: 깃발 켬: [`isern_pressed`](../10_World_State_and_Flags/flags_ghij.md#isern_pressed)

### node spared

`data/dialogues/camp_isern_act1.json:13` · 화자 이세른 몰라스

> 이세른이 당신 말을 고쳐 주려는 듯 입을 열었다가 그만둡니다. 남의 말을 고칠 기회를 그냥 보내다니, 이 사람답지 않은 일입니다. 「…고마워요. 무엇이 고마운지는 정확히 말하지 못하겠지만, 틀린 인사는 아닐 거예요.」

도착 효과: 깃발 켬: [`isern_spared_doubt`](../10_World_State_and_Flags/flags_ghij.md#isern_spared_doubt)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |

### node maren

`data/dialogues/camp_isern_act1.json:14` · 화자 이세른 몰라스

> 이세른이 쓰던 편지를 접으며 대답합니다. 「[sad]수도에 두고 온 동반자예요. 류트를 탔고, 내가 별 이야기를 하면 그걸 곡으로 만들었는데, 틀린 데를 고쳐 주면 곡이 망가진다고 화를 냈어요. 부칠 데가 없으니 부치지는 않아요. [slow]얼굴이 자꾸 흐려져서,[/slow] 쓰는 동안만이라도 붙잡아 두려는 거예요.[/sad]」

도착 효과: 깃발 켬: [`isern_told_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_told_maren)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |

### node corrected

`data/dialogues/camp_isern_act1.json:15` · 화자 이세른 몰라스

> 「당신 덕분에 하루 두 번으로 줄었어요. 목표는 한 번인데, 영영 이루지 못할 목표라서 오히려 마음에 들어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `15` |

### node daily

`data/dialogues/camp_isern_act1.json:16` · 화자 이세른 몰라스

> 「잠이 아니라 명상이고, 정확히는 네 시간이에요. 그동안 당신들 코 고는 소리를 세는데 토르방이 일등, 놀랍게도 티스가 이등이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `16` |

### node leave

`data/dialogues/camp_isern_act1.json:17` · 화자 이세른 몰라스 · **대화 끝**

> 당신이 물러나자 펜 소리가 다시 이어집니다.

### node close

`data/dialogues/camp_isern_act1.json:18` · 화자 이세른 몰라스

> 이세른이 당신의 맥을 짚습니다. 하나, 둘. 요즘은 늘 셋에서 그만둡니다. 이유를 물으니 [whisper]충분한 표본이라서[/whisper]라고 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `18` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(leave) · 엔진 실행 | `18` |

### node close_stay

`data/dialogues/camp_isern_act1.json:19` · 화자 이세른 몰라스 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_isern_act1.json:20` · 화자 이세른 몰라스 · **대화 끝**

> 이세른은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) / {"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pressed](#node-pressed) | greet「불탄 마차에서 계산서가 나왔어요. 서명이 I. …」 → calc「베스페론 이름이 나왔을 때 펜을 떨어뜨렸죠. 그…」 | 깃발 켬: [`isern_pressed`](../10_World_State_and_Flags/flags_ghij.md#isern_pressed) |
| [leave](#node-leave) | greet「방해했네요. 마저 써요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern)<br>{"type": "favor", "who": "isern", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`isern_pressed`](../10_World_State_and_Flags/flags_ghij.md#isern_pressed) | 대화 [isern_letter](../04_Dialogue_Database/isern_letter.md) — 구역 진입 대화 조건<br>퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 pressed |
| [`isern_spared_doubt`](../10_World_State_and_Flags/flags_ghij.md#isern_spared_doubt) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 spared |
| [`isern_told_maren`](../10_World_State_and_Flags/flags_ghij.md#isern_told_maren) | 퀘스트 [부치지 못한 편지](../05_Quest_Database/cq_isern.md) — 퀘스트 단계 maren |
| [`ended_isern`](../10_World_State_and_Flags/flags_def.md#ended_isern) | 에필로그 `love_isern` — 에필로그 묶음 love_isern(꺼져 있어야 함) |
