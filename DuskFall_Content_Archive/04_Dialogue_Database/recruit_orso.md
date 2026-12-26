# recruit_orso — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 10(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 10/10 실행, 줄거리 시뮬레이션이 노드 2/7 방문 |
| 원본 | `data/dialogues/recruit_orso.json` |
| 기획 메모(원본 note_ko) | [1-S06] 기회주의 루트 전용 영입 — 오드릭을 협박해 얻은 서고 열쇠(act1_odric_blackmailed)로 장원 지하실을 연다. 갇힌 도굴꾼 오르소. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 60,23) | `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) | `data/maps/vartan_march.json:365` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_orso.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>지하실 철창 안에서 짧은 엄니가 솟은 회…"]
  n1["who<br/>「오르소 케인! 가수, 수집가, 법적으로…"]
  n2["relics<br/>「유물 창고. 헌납된 사람들 물건이야. …<br/>⚑knows_relic_trade"]
  n3["mark<br/>「해가 흔들린 밤에 생겼어. 경계 근처에…"]
  n4["scared<br/>콧노래가 뚝 멎습니다. 「…들켰네. 사흘…"]
  n5(["join<br/>「거래! 난 거래가 좋아. 손님은 문을 …<br/>⚑orso_recruited<br/>＋동료"])
  class n5 fin
  n6(["leave<br/>「열쇠는 두고 가면 안 될까? 빵은? ……"])
  class n6 fin
  n0 -->|"1. 넌 누구야?"| n1
  n0 -->|"2. 뭘 했길래 갇혔어?"| n2
  n0 -->|"3. 그 손등. 나도 같은 거 있어."| n3
  n0 -->|"🔒4. 농담 그만하고, 마지막으로 먹은 …"| n4
  n0 -->|"5. 꺼내 줄게. 대신 같이 가자."| n5
  n0 -->|"6. 공연 잘 봤어. 다음에 올게."| n6
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_orso.json:13` · 화자 오르소 케인

> 지하실 철창 안에서 짧은 엄니가 솟은 회녹색 하프오크가 콧노래를 부르고 있습니다. 손목에는 사슬이 감겼고, 손등에는 [gold]반쪽 해[/gold]가 있습니다. 「[grin][shout]오, 손님![/shout] 열쇠 소리 좋네. 영주님 서고 열쇠는 금고 열쇠보다 반음 높거든. 이런 귀를 여기다 가둬 두다니, 음악계의 손실이야.[/grin]」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`orso_scared`](../10_World_State_and_Flags/flags_opqr.md#orso_scared), 덧붙는 글:

> 사내는 잠시도 쉬지 않고 떠드는데, 눈은 당신 허리에 달린 빵 주머니에서 떨어지지 않습니다. 배가 어지간히 고픈 모양입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 넌 누구야? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `32` |
| 2 | 뭘 했길래 갇혔어? | — | → [relics](#node-relics) | 구현 완료 — 엔진 실행 | `39` |
| 3 | 그 손등. 나도 같은 거 있어. | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `46` |
| 4 | 농담 그만하고, 마지막으로 먹은 게 언제야? | `orso_scared` | → [scared](#node-scared) | 구현 완료 — 엔진 실행 | `53` |
| 5 | 꺼내 줄게. 대신 같이 가자. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `63` |
| 6 | 공연 잘 봤어. 다음에 올게. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `70` |

### node who

`data/dialogues/recruit_orso.json:79` · 화자 오르소 케인

> 「[grin]오르소 케인! 가수, 수집가, 법적으로는 도둑. 영주님 유물 창고에서 '수집'을 좀 하다가 앙코르 도중에 잡혔지. 관객 매너가 형편없더라고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `86` |

### node relics

`data/dialogues/recruit_orso.json:95` · 화자 오르소 케인

> 「유물 창고. 헌납된 사람들 물건이야. 반지, 편지, 아이 신발. 저녁의 집이 '쉬러 가는 분들은 물건이 필요 없다'면서 영주한테 팔아. 11년 치를. …나? 나도 같은 장사야. 경계 안에서 굳은 손님들 물건을 팔거든. 근데 그걸 남이 하니까, [shake]염병, 화가 나더라고.[/shake]」

도착 효과: 깃발 켬: [`knows_relic_trade`](../10_World_State_and_Flags/flags_klmn.md#knows_relic_trade)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `108` |

### node mark

`data/dialogues/recruit_orso.json:117` · 화자 오르소 케인

> 「[grin]해가 흔들린 밤에 생겼어. 경계 근처에서 '수집' 중이었지. 영주가 이걸 보더니 눈이 반짝! 저녁의 집이 낙인자를 비싸게 쳐준대서, 날 진열대에 올릴 생각이었던 거야. 수집가가 수집품이 되다니, 이거 노래로 만들면 팔린다니까.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `124` |

### node scared

`data/dialogues/recruit_orso.json:133` · 화자 오르소 케인

> 콧노래가 뚝 멎습니다. 「[tired][whisper]…들켰네. 사흘째 물만 먹었어.[/whisper] 배고플 때 노래가 더 잘 나온다고들 하지. 그 말 한 새끼는 배불렀을 거야.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `140` |

### node join

`data/dialogues/recruit_orso.json:149` · 화자 오르소 케인 · **대화 끝**

> 「[grin]거래! 난 거래가 좋아. 손님은 문을 열고, 나는 목청을 대고, 내 몫은… 아, 창고 얘기는 나가서 하자. 여긴 음향이 나빠.[/grin]」

도착 효과: 깃발 켬: [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) / 동료 영입: 오르소 케인

### node leave

`data/dialogues/recruit_orso.json:166` · 화자 오르소 케인 · **대화 끝**

> 「[tired]열쇠는 두고 가면 안 될까? 빵은? …그래, 뭐. 공연은 매일 저녁이야. 저녁밖에 없으니까.[/tired]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「꺼내 줄게. 대신 같이 가자.」 | 깃발 켬: [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited)<br>동료 영입: 오르소 케인 |
| [leave](#node-leave) | greet「공연 잘 봤어. 다음에 올게.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_scared`](../10_World_State_and_Flags/flags_opqr.md#orso_scared) | 이 대화 안에서만 쓰임 |
| [`knows_relic_trade`](../10_World_State_and_Flags/flags_klmn.md#knows_relic_trade) | 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 trade |
| [`orso_recruited`](../10_World_State_and_Flags/flags_opqr.md#orso_recruited) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 시작<br>퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 end_unvisited (완료)<br>에필로그 `orso` — 에필로그 묶음 orso |
