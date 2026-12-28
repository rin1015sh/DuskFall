# camp_torvan_act2 — 토르방 하르크

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 하르크 / Torvan Hark |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 13 · 선택지 17(조건 7, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 17/17 실행, 줄거리 시뮬레이션이 노드 6/13 방문 |
| 원본 | `data/dialogues/camp_torvan_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(토르방). '그 밤' = [C-토르방-2] 직후. 저녁의 집을 차지하면 리네 때문에 떠남. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 20 | `act2_started` | `data/dialogues/camp_torvan_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_torvan_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>토르방이 칼끝으로 나무를 깎고 있습니다.…"]
  n1["woken<br/>「'아저씨.'」 그 말을 하면서 토르방의…"]
  n2["woken2<br/>「…안 괜찮다.」 토르방은 무릎에 쌓인 …<br/>⚑torvan_accepts_rine"]
  n3["woken3<br/>「괜찮다고 했다.」"]
  n4["left<br/>「15년째. 누가 잡아 주길.」 토르방은…"]
  n5["marok<br/>「늙었더군. 15년 동안 그 서명만 봤다…"]
  n6(["leave_seized<br/>「이 집은 사람을 닳게 한다. 그걸 너희…<br/>⚑torvan_left<br/>－동료"])
  class n6 fin
  n7["bitter<br/>「딸 때문에 있다. 그 얘긴 끝났다.」 …"]
  n8["daily<br/>「애들 입맛은 모르겠다. 그 짠 걸.」 …"]
  n9(["leave<br/>「그래.」"])
  class n9 fin
  n10["close<br/>토르방이 주위를 둘러보고, 아무도 없는 …"]
  n11(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n11 fin
  n12(["close_end<br/>토르방은 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_torvan"])
  class n12 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n10
  n0 -->|"🔒2. 리네가 당신을 뭐라고 불러요?"| n1
  n0 -->|"🔒3. 리네는 아직도 손을 뻗고 있겠죠."| n4
  n0 -->|"🔒4. 마로크를 만나니 어땠어요?"| n5
  n0 -->|"🔒5. 짐을 쌌네요. 저녁의 집 때문이에…"| n6
  n0 -->|"🔒6. 아직도 나랑은 말하기 싫어요?"| n7
  n0 -->|"🔒7. 리네가 스튜를 두 그릇이나 먹던데…"| n8
  n0 -->|"8. 쉬어요."| n9
  n1 -->|"1. 성공: 괜찮은 사람은 칼을 멈추지 않아요…  통찰 지혜 DC 12 "| n2
  n1 -.->|"1. 실패: 괜찮은 사람은 칼을 멈추지 않아요…"| n3
  n2 -->|"1. (더 묻지 않는다)"| n0
  n3 -->|"1. (더 묻지 않는다)"| n0
  n4 -->|"1. (더 묻지 않는다)"| n0
  n5 -->|"1. (다른 걸 묻는다)"| n0
  n7 -->|"1. (더 묻지 않는다)"| n0
  n8 -->|"1. (다른 걸 묻는다)"| n0
  n10 -->|"1. (그대로 조금 더 있는다)"| n11
  n10 -->|"2. …할 말이 있어요. 우리, 그만해…"| n12
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_torvan_act2.json:10` · 화자 토르방 하르크

> 토르방이 칼끝으로 나무를 깎고 있습니다. 가만 보니 말 다리 하나가 조금씩 모양을 갖춰 갑니다. 「뭐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: torvan] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 리네가 당신을 뭐라고 불러요? | `torvan_daughter_woken` | → [woken](#node-woken) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `10` |
| 3 | 리네는 아직도 손을 뻗고 있겠죠. | `torvan_daughter_left` 그리고 꺼짐(`torvan_daughter_woken`) | → [left](#node-left) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 마로크를 만나니 어땠어요? | `torvan_met_marok` | → [marok](#node-marok) | 구현 완료 — 줄거리 시뮬레이션(black, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `10` |
| 5 | 짐을 쌌네요. 저녁의 집 때문이에요? | `house_seized` 그리고 `torvan_daughter_woken` | → [leave_seized](#node-leave_seized) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 아직도 나랑은 말하기 싫어요? | `torvan_stays_bitter` | → [bitter](#node-bitter) | 구현 완료 — 엔진 실행 | `10` |
| 7 | 리네가 스튜를 두 그릇이나 먹던데요. | `torvan_daughter_woken` | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `10` |
| 8 | 쉬어요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, min, min_fight, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |

### node woken

`data/dialogues/camp_torvan_act2.json:11` · 화자 토르방 하르크

> 「'아저씨.'」 그 말을 하면서 토르방의 칼이 멈춥니다. 「[sad]…괜찮다. 아저씨면 됐다. 살아만 있으면.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 괜찮은 사람은 칼을 멈추지 않아요. | 🎲 통찰(지혜) DC 12 | 성공 → [woken2](#node-woken2)<br>실패 → [woken3](#node-woken3) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `11` |

### node woken2

`data/dialogues/camp_torvan_act2.json:12` · 화자 토르방 하르크

> 「[sad]…[b]안[/b] 괜찮다.[/sad]」 토르방은 무릎에 쌓인 나무 부스러기를 털어 냅니다. 「그래도 신발은 사 줘야 한다. 발이 시리더라. 아저씨가 사 줘도 신발은 신발이지.」

도착 효과: 깃발 켬: [`torvan_accepts_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_accepts_rine)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `12` |

### node woken3

`data/dialogues/camp_torvan_act2.json:13` · 화자 토르방 하르크

> 「괜찮다고 했다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node left

`data/dialogues/camp_torvan_act2.json:14` · 화자 토르방 하르크

> 「15년째. 누가 잡아 주길.」 토르방은 말하면서도 칼을 놓지 않습니다. 한마디 할 때마다 나무가 한 겹씩 벗겨집니다. 「내가 잡으면 서른일곱 살 먹은 놈이랑 살아야 한다. 기다리면 언젠가 해가 지고, 아빠를 만난다. [slow]늙은 아빠를.[/slow] 그때까지 이건 다 깎는다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `14` |

### node marok

`data/dialogues/camp_torvan_act2.json:15` · 화자 토르방 하르크

> 「늙었더군. 15년 동안 그 서명만 봤다. 글씨가 크고 반듯해서 덩치 큰 놈일 줄 알았지.」 토르방이 모아 둔 나무 부스러기를 불에 던져 넣습니다. 「…끈을 [b]두 번[/b] 확인하더라. 나처럼.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(black, fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `15` |

### node leave_seized

`data/dialogues/camp_torvan_act2.json:16` · 화자 토르방 하르크 · **대화 끝**

> 「[stern]이 집은 사람을 닳게 한다. 그걸 너희가 차지했다. 애를 여기 못 둔다.[/stern]」 토르방이 리네의 손을 잡습니다. 당신이 붙잡을 틈은 없어 보입니다. 「[stern]피난처로 간다. 잘 있어라.[/stern]」

도착 효과: 깃발 켬: [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) / 파티 이탈: 토르방 하르크

### node bitter

`data/dialogues/camp_torvan_act2.json:17` · 화자 토르방 하르크

> 「[stern]딸 때문에 있다. 그 얘긴 끝났다.[/stern]」 토르방은 당신과 말하면서도 칼을 쉬지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (더 묻지 않는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `17` |

### node daily

`data/dialogues/camp_torvan_act2.json:18` · 화자 토르방 하르크

> 「애들 입맛은 모르겠다. 그 짠 걸.」 토르방이 리네가 비운 그릇을 제 그릇 밑에 포개 놓습니다. 툴툴대기는 해도 싫지 않은 눈치입니다. 「[smile]…맛있다더라.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(fight, king, seat, talk, x_erase, x_rite) · 엔진 실행 | `18` |

### node leave

`data/dialogues/camp_torvan_act2.json:19` · 화자 토르방 하르크 · **대화 끝**

> 「그래.」

### node close

`data/dialogues/camp_torvan_act2.json:20` · 화자 토르방 하르크

> 토르방이 주위를 둘러보고, 아무도 없는 것을 두 번 확인합니다. 그러고 나서야 당신을 끌어안습니다. 갑옷이 배겨서 조금 아픕니다. 「[smile]…벗고 안을 걸 그랬군.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `20` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `20` |

### node close_stay

`data/dialogues/camp_torvan_act2.json:21` · 화자 토르방 하르크 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_torvan_act2.json:22` · 화자 토르방 하르크 · **대화 끝**

> 토르방은 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan) / {"type": "favor", "who": "torvan", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave_seized](#node-leave_seized) | greet「짐을 쌌네요. 저녁의 집 때문이에요?」 | 깃발 켬: [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left)<br>파티 이탈: 토르방 하르크 |
| [leave](#node-leave) | greet「쉬어요.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan)<br>{"type": "favor", "who": "torvan", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`torvan_accepts_rine`](../10_World_State_and_Flags/flags_stuv.md#torvan_accepts_rine) | 퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 accepts |
| [`torvan_left`](../10_World_State_and_Flags/flags_stuv.md#torvan_left) | [숲속 캠프](../02_World_and_Maps/camp.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [리네](../03_NPC_Database/rine_child.md)(`rine`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[일곱째 관문](../02_World_and_Maps/seventh_gate.md)의 [토르방 하르크](../03_NPC_Database/torvan.md)(`torvan_waiting`) — 인물·적 등장 조건<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 left<br>퀘스트 [일곱째 관문](../05_Quest_Database/cq_torvan.md) — 퀘스트 단계 end_torvan_left (완료)<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>에필로그 `torvan/torvan_2` — 에필로그 장면<br>에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |
| [`ended_torvan`](../10_World_State_and_Flags/flags_def.md#ended_torvan) | 에필로그 `love_torvan` — 에필로그 묶음 love_torvan(꺼져 있어야 함) |
