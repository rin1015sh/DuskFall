# camp_orso_act1 — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 10 · 선택지 14(조건 3, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 7/10 방문 |
| 원본 | `data/dialogues/camp_orso_act1.json` |
| 기획 메모(원본 note_ko) | 1막 캠프 대화(오르소). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_orso_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_orso_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>오르소가 류트 줄을 고르고 있는데, 한 …"]
  n1["origin<br/>「칼레단! 큰 해넘이제 날 아침에 엄마랑…<br/>⚑orso_told_mother"]
  n2["trade<br/>「죽은 게 아니라 멈춘 거고, 멈춘 손님…"]
  n3["bruna<br/>브루나가 아까부터 오르소의 손을 노려보다…"]
  n4["returned<br/>「받더니 울더라. 돈 받을 때보다 기분이…"]
  n5["daily<br/>「유료야! 첫 곡은 외상, 둘째 곡부터는…"]
  n6(["leave<br/>「잘 자, 동업자. 내 짐은 뒤지지 말고…"])
  class n6 fin
  n7["close<br/>오르소가 류트로 당신의 발소리를 흉내 냅…"]
  n8(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n8 fin
  n9(["close_end<br/>오르소는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_orso"])
  class n9 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n7
  n0 -->|"2. 어디 출신이야?"| n1
  n0 -->|"3. 굳은 사람 물건 파는 거, 아무렇…"| n2
  n0 -->|"🔒4. (브루나가 오르소를 노려본다)"| n3
  n0 -->|"🔒5. 이다 아주머니가 반지를 받았다며."| n4
  n0 -->|"6. 노래 하나 해 줘."| n5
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

`data/dialogues/camp_orso_act1.json:10` · 화자 오르소 케인

> 오르소가 류트 줄을 고르고 있는데, 한 줄은 아무리 고쳐도 늘 반음이 낮습니다. 당신을 보자 얼굴부터 무대에 올라갑니다. 「[grin][shout]자, 손님![/shout] 앉는 건 공짜, 듣는 건 외상, 박수는 선불.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: orso] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 어디 출신이야? | — | → [origin](#node-origin) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 3 | 굳은 사람 물건 파는 거, 아무렇지도 않아? | — | → [trade](#node-trade) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 4 | (브루나가 오르소를 노려본다) | [동행: bruna] | → [bruna](#node-bruna) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 5 | 이다 아주머니가 반지를 받았다며. | `orso_returned_relics` | → [returned](#node-returned) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 6 | 노래 하나 해 줘. | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |
| 7 | 쉬어. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `10` |

### node origin

`data/dialogues/camp_orso_act1.json:11` · 화자 오르소 케인

> 「[grin]칼레단! 큰 해넘이제 날 아침에 엄마랑 대판 싸우고 나왔지. 엄마는 나를 올루네 성가대에 세우고 싶었고, 나는 술집 탁자에 서고 싶었거든. [gold]그날 저녁에 해가 멈췄어.[/gold][/grin]」 신나게 떠들며 줄을 고르던 손이 거기서 멎습니다. 「그 거리 어디에 서 있을 거야, 꽃 들고. 매년 '수집'하면서 조금씩 그쪽으로 가는데, [fade]15년째 도착을 못 했네.[/fade]」

도착 효과: 깃발 켬: [`orso_told_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_told_mother)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `11` |

### node trade

`data/dialogues/camp_orso_act1.json:12` · 화자 오르소 케인

> 「[grin]죽은 게 아니라 멈춘 거고, 멈춘 손님은 반지를 안 껴. 양쪽 다 손해 없는 거래지![/grin]」 오르소가 두 팔을 활짝 벌리고 박수를 기다립니다. 물론 박수는 나오지 않습니다. 「[tired]…백 번쯤 한 대사인데 객석이 늘 이래. 하긴, 내 귀에도 별로야.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `12` |

### node bruna

`data/dialogues/camp_orso_act1.json:13` · 화자 오르소 케인

> 브루나가 아까부터 오르소의 손을 노려보다가 기어이 한마디 합니다. 브루나: 「[angry]그 손으로 무덤 파 본 적은 있어요?[/angry]」 오르소: 「[grin]무덤엔 손님이 없어. 다들 서 있잖아.[/grin]」 브루나: 「그게 더 나쁜 거잖아요, [shake]이런 염—[/shake] 아니, 됐어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `13` |

### node returned

`data/dialogues/camp_orso_act1.json:14` · 화자 오르소 케인

> 「[smile]받더니 울더라. 돈 받을 때보다 기분이 이상한데, 좋은 쪽으로 이상해. 이거 어디 적어 둬. 오르소 케인, 물건을 공짜로 돌려줌. 초연이야.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `14` |

### node daily

`data/dialogues/camp_orso_act1.json:15` · 화자 오르소 케인

> 「[grin]유료야! 첫 곡은 외상, 둘째 곡부터는 이자. 장례식 노래만 빼고 다 돼. 그건 내 손님들이 싫어하셔.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `15` |

### node leave

`data/dialogues/camp_orso_act1.json:16` · 화자 오르소 케인 · **대화 끝**

> 「[grin]잘 자, 동업자. 내 짐은 뒤지지 말고. 아무것도 없어. 정말 없다니까?[/grin]」

### node close

`data/dialogues/camp_orso_act1.json:17` · 화자 오르소 케인

> 오르소가 류트로 당신의 발소리를 흉내 냅니다. 「[grin]네 등장 음악이야. 저작권은 우리 둘 거.[/grin]」 그가 마지막 음을 치는 대신 당신을 끌어당깁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `17` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `17` |

### node close_stay

`data/dialogues/camp_orso_act1.json:18` · 화자 오르소 케인 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_orso_act1.json:19` · 화자 오르소 케인 · **대화 끝**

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
| [`orso_told_mother`](../10_World_State_and_Flags/flags_opqr.md#orso_told_mother) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 mother |
| [`ended_orso`](../10_World_State_and_Flags/flags_def.md#ended_orso) | 에필로그 `love_orso` — 에필로그 묶음 love_orso(꺼져 있어야 함) |
