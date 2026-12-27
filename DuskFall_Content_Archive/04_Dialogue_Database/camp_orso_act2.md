# camp_orso_act2 — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 14(조건 5, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 6/10 방문 |
| 원본 | `data/dialogues/camp_orso_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(오르소). '그 밤' = [C-오르소-2] 직후. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_orso_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_orso_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>오르소가 류트를 무릎에 올려놓고도 치지 …"]
  n1["confessed<br/>「열여섯 살 생일에 엄마가 달아 준 거야…"]
  n2["lied<br/>「그럼, 본업인데! 표정 좋고, 박자 좋…"]
  n3["paid<br/>「끝내긴. 돈은 외상을 미루는 거야. 장…"]
  n4["took<br/>「반은 팔았고 반은 가방에 있어. 값이 …"]
  n5["daily<br/>「그러게! 매년 찔끔찔끔 가던 길을 이번…"]
  n6(["leave<br/>「잘 자, 동업자.」"])
  class n6 fin
  n7["close<br/>오르소가 류트로 당신의 발소리를 흉내 냅…"]
  n8(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n8 fin
  n9(["close_end<br/>오르소는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_orso"])
  class n9 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n7
  n0 -->|"🔒2. 엄마가 준 방울을 내줬네."| n1
  n0 -->|"🔒3. 거짓말, 잘하던데."| n2
  n0 -->|"🔒4. 금화로 끝냈네."| n3
  n0 -->|"🔒5. 창고에서 챙긴 거, 후회 안 해?"| n4
  n0 -->|"6. 수도가 가까워지네."| n5
  n0 -->|"7. 쉬어."| n6
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n5 -->|"1. …"| n0
  n7 -->|"1. (그대로 조금 더 있는다)"| n8
  n7 -->|"2. …할 말이 있어요. 우리, 그만해…"| n9
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_orso_act2.json:10` · 화자 오르소 케인

> 오르소가 류트를 무릎에 올려놓고도 치지 않습니다. 이 사람이 이렇게 조용한 것은 드문 일입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: orso] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 2 | 엄마가 준 방울을 내줬네. | `orso_confessed` | → [confessed](#node-confessed) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 3 | 거짓말, 잘하던데. | `orso_lied` | → [lied](#node-lied) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 금화로 끝냈네. | `orso_paid_off` | → [paid](#node-paid) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 창고에서 챙긴 거, 후회 안 해? | `orso_took_loot` | → [took](#node-took) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 수도가 가까워지네. | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 7 | 쉬어. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |

### node confessed

`data/dialogues/camp_orso_act2.json:11` · 화자 오르소 케인

> 「[smile]열여섯 살 생일에 엄마가 달아 준 거야. 노래하는 놈은 목에 방울 하나쯤 있어야 한다고, 성가대 종 대신이라고. 15년 동안 별걸 다 팔았는데 그거 하나는 안 팔았거든.[/smile]」 오르소의 손이 목으로 올라가지만, 만져 볼 방울이 이제 거기 없습니다. 「[sad][slow]…가볍네.[/slow] 이상하게.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `11` |

### node lied

`data/dialogues/camp_orso_act2.json:12` · 화자 오르소 케인

> 「[grin]그럼, 본업인데! 표정 좋고, 박자 좋고.[/grin]」 오르소가 웃으며 류트 줄 하나를 눌렀다 놓는데, 소리가 가라앉도록 다음 농담이 나오지 않습니다. 「…그 사람이 '노래는 좋았다'고 전해 달라잖아. 내 거짓말은 벌써 잊었는데 [fade]그 말이 안 잊혀.[/fade]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `12` |

### node paid

`data/dialogues/camp_orso_act2.json:13` · 화자 오르소 케인

> 「[proud]끝내긴. 돈은 외상을 미루는 거야. 장사꾼이 그걸 모를까 봐? 그 여자는 금화를 쥐고 몇 년을 더 서 있을 거고, 이자는 나한테 붙겠지.[/proud]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node took

`data/dialogues/camp_orso_act2.json:14` · 화자 오르소 케인

> 「[wary]반은 팔았고 반은 가방에 있어. 값이 안 맞아서 그래, 값이.[/wary]」 오르소가 가방을 발로 슬쩍 밀어 놓습니다. 곁에 두기 싫은 눈치입니다. 「털실 모자는 내 손으로 도로 놓고 왔잖아. 장사꾼이 왜 그랬을까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `14` |

### node daily

`data/dialogues/camp_orso_act2.json:15` · 화자 오르소 케인

> 「[grin]그러게! 매년 찔끔찔끔 가던 길을 이번엔 한 번에 가네. 뭐라고 하지? '나 왔어'? 15년 늦었으니까 꽃이라도… 아니다, [fade]꽃은 엄마가 들고 있지.[/fade][/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `15` |

### node leave

`data/dialogues/camp_orso_act2.json:16` · 화자 오르소 케인 · **대화 끝**

> 「잘 자, 동업자.」

### node close

`data/dialogues/camp_orso_act2.json:17` · 화자 오르소 케인

> 오르소가 류트로 당신의 발소리를 흉내 냅니다. 「[grin]네 등장 음악이야. 저작권은 우리 둘 거.[/grin]」 그가 마지막 음을 치는 대신 당신을 끌어당깁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `17` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `17` |

### node close_stay

`data/dialogues/camp_orso_act2.json:18` · 화자 오르소 케인 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_orso_act2.json:19` · 화자 오르소 케인 · **대화 끝**

> 오르소는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso) / {"type": "favor", "who": "orso", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso)<br>{"type": "favor", "who": "orso", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso) | 에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함) |
