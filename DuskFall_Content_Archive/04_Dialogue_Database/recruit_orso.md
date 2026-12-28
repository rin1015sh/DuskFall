# recruit_orso — 오르소 케인

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 케인 / Orso Kane |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 12(조건 1, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 12/12 실행, 줄거리 시뮬레이션이 노드 4/9 방문 |
| 원본 | `data/dialogues/recruit_orso.json` |
| 기획 메모(원본 note_ko) | [1-S06] 기회주의 루트 전용 — 오드릭을 협박해 얻은 서고 열쇠(act1_odric_blackmailed)로 장원 지하실을 연다. 갇힌 도굴꾼 오르소. 문을 열어 줘도 합류하지 않는다(orso_freed) — 유물 창고까지만 동업(orso_relics), 그날 밤 캠프로 찾아온다(recruit_orso_camp). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)에게 말 걸기(칸 60,23) | `act1_odric_blackmailed` 그리고 꺼짐(`orso_recruited`) 그리고 꺼짐(`orso_came`) | `data/maps/vartan_march.json:212` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `orso_freed` | [freed](#node-freed) | `data/dialogues/recruit_orso.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_orso.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" orso_freed "| n7
  n0["greet<br/>지하실 철창 안에서 짧은 엄니가 솟은 회…<br/>⚑orso_met"]
  n1["who<br/>「오르소 케인! 가수, 수집가, 법적으로…"]
  n2["relics<br/>「유물 창고. 헌납된 사람들 물건이야. …<br/>⚑knows_relic_trade"]
  n3["mark<br/>「해가 흔들린 밤에 생겼어. 경계 근처에…"]
  n4["scared<br/>콧노래가 뚝 멎습니다. 「…들켰네. 사흘…"]
  n5["free<br/>철창이 열리자 오르소는 손목을 문지르고,…<br/>⚑orso_freed"]
  n6(["vault<br/>「바로 저기 유물 창고. 앙코르를 하다 …"])
  class n6 fin
  n7(["freed<br/>「아직 안 갔어? 창고는 저쪽이야. 이름…"])
  class n7 fin
  n8(["leave<br/>「열쇠는 두고 가면 안 될까? 빵은? ……"])
  class n8 fin
  n0 -->|"1. 넌 누구야?"| n1
  n0 -->|"2. 뭘 했길래 갇혔어?"| n2
  n0 -->|"3. 그 손등. 나도 같은 거 있어."| n3
  n0 -->|"🔒4. 농담 그만하고, 마지막으로 먹은 …"| n4
  n0 -->|"5. 꺼내 줄게. 대신 같이 가자."| n5
  n0 -->|"6. 공연 잘 봤어. 다음에 올게."| n8
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  n4 -->|"1. (다른 걸 묻는다)"| n0
  n5 -->|"1. 그래서, 이제 어디로 갈 건데?"| n6
  n5 -->|"2. 마음대로 해. 문은 열렸으니까."| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_orso.json:10` · 화자 오르소 케인

> 지하실 철창 안에서 짧은 엄니가 솟은 회녹색 하프오크가 콧노래를 부르고 있습니다. 손목에는 사슬이 감겼고, 손등에는 [gold]반쪽 해[/gold]가 있습니다. 「[grin][shout]오, 손님![/shout] 열쇠 소리 좋네. 영주님 서고 열쇠는 금고 열쇠보다 반음 높거든. 이런 귀를 여기다 가둬 두다니, 음악계의 손실이야.[/grin]」

자동 판정(숨은 굴림) 통찰 DC 12 성공 → 태그 [`orso_scared`](../10_World_State_and_Flags/flags_opqr.md#orso_scared), 덧붙는 글:

> 사내는 잠시도 쉬지 않고 떠드는데, 눈은 당신 허리에 달린 빵 주머니에서 떨어지지 않습니다.

도착 효과: 깃발 켬: [`orso_met`](../10_World_State_and_Flags/flags_opqr.md#orso_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 넌 누구야? | — | → [who](#node-who) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 뭘 했길래 갇혔어? | — | → [relics](#node-relics) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 그 손등. 나도 같은 거 있어. | — | → [mark](#node-mark) | 구현 완료 — 엔진 실행 | `13` |
| 4 | 농담 그만하고, 마지막으로 먹은 게 언제야? | `orso_scared` | → [scared](#node-scared) | 구현 완료 — 엔진 실행 | `14` |
| 5 | 꺼내 줄게. 대신 같이 가자. | — | → [free](#node-free) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `15` |
| 6 | 공연 잘 봤어. 다음에 올게. | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `16` |

### node who

`data/dialogues/recruit_orso.json:18` · 화자 오르소 케인

> 「[grin]오르소 케인! 가수, 수집가, 법적으로는 도둑. 영주님 유물 창고에서 '수집'을 좀 하다가 앙코르 도중에 잡혔지. 관객 매너가 형편없더라고.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `19` |

### node relics

`data/dialogues/recruit_orso.json:21` · 화자 오르소 케인

> 「유물 창고. 헌납된 사람들 물건이야. 반지, 편지, 아이 신발. 저녁의 집이 '쉬러 가는 분들은 물건이 필요 없다'면서 영주한테 팔아. 11년 치를. …나? 나도 같은 장사야. 경계 안에서 굳은 손님들 물건을 팔거든. 근데 그걸 남이 하니까, [shake]염병, 화가 나더라고.[/shake]」

도착 효과: 깃발 켬: [`knows_relic_trade`](../10_World_State_and_Flags/flags_klmn.md#knows_relic_trade)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `22` |

### node mark

`data/dialogues/recruit_orso.json:24` · 화자 오르소 케인

> 「[grin]해가 흔들린 밤에 생겼어. 경계 근처에서 '수집' 중이었지. 영주가 이걸 보더니 눈이 반짝! 저녁의 집이 낙인자를 비싸게 쳐준대서, 날 진열대에 올릴 생각이었던 거야. 수집가가 수집품이 되다니, 이거 노래로 만들면 팔린다니까.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `25` |

### node scared

`data/dialogues/recruit_orso.json:27` · 화자 오르소 케인

> 콧노래가 뚝 멎습니다. 「[tired][whisper]…들켰네. 사흘째 물만 먹었어.[/whisper] 배고플 때 노래가 더 잘 나온다고들 하지. 그 말 한 새끼는 배불렀을 거야.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `28` |

### node free

`data/dialogues/recruit_orso.json:30` · 화자 오르소 케인

> 철창이 열리자 오르소는 손목을 문지르고, 당신을 위아래로 훑어보고, 두 걸음 물러섭니다. 「[grin]고마워, 손님! 근데 '대신'은 빼자. 나 방금 '대신'에 팔릴 뻔했거든.[/grin] 영주 목을 쥐고 열쇠를 딴 사람들이잖아, 너희. [wary]솜씨는 박수 칠 만한데, 나는 객석에서 치고 싶어.[/wary]」

도착 효과: 깃발 켬: [`orso_freed`](../10_World_State_and_Flags/flags_opqr.md#orso_freed)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그래서, 이제 어디로 갈 건데? | — | → [vault](#node-vault) | 구현 완료 — 줄거리 시뮬레이션(black)* · 엔진 실행 | `31` |
| 2 | 마음대로 해. 문은 열렸으니까. | — | → [vault](#node-vault) | 구현 완료 — 줄거리 시뮬레이션(black)* · 엔진 실행 | `32` |

### node vault

`data/dialogues/recruit_orso.json:34` · 화자 오르소 케인 · **대화 끝**

> 「바로 저기 [b]유물 창고[/b]. 앙코르를 하다 말았거든.」 오르소가 벽 너머를 턱으로 가리킵니다. 「열쇠는 너희 거고, 상자 순서는 내가 알아. 거기까지만 동업이야. [smile]거기까지만.[/smile]」

### node freed

`data/dialogues/recruit_orso.json:35` · 화자 오르소 케인 · **대화 끝**

> 「[grin]아직 안 갔어? 창고는 저쪽이야. 이름표 붙은 상자가 줄줄이 있는 방.[/grin]」 오르소는 벽에 걸려 있던 제 류트를 내려 먼지를 붑니다. 「난 한숨 돌리고. 사흘 만에 펴는 허리라 음이 안 맞아.」

### node leave

`data/dialogues/recruit_orso.json:36` · 화자 오르소 케인 · **대화 끝**

> 「[tired]열쇠는 두고 가면 안 될까? 빵은? …그래, 뭐. 공연은 매일 저녁이야. 저녁밖에 없으니까.[/tired]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [vault](#node-vault) | greet「꺼내 줄게. 대신 같이 가자.」 → free「그래서, 이제 어디로 갈 건데?」 | 변화 없음 |
| [freed](#node-freed) | 바로 | 변화 없음 |
| [leave](#node-leave) | greet「공연 잘 봤어. 다음에 올게.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`orso_met`](../10_World_State_and_Flags/flags_opqr.md#orso_met) | ⚠ 쓰는 곳 없음 |
| [`orso_scared`](../10_World_State_and_Flags/flags_opqr.md#orso_scared) | 이 대화 안에서만 쓰임 |
| [`knows_relic_trade`](../10_World_State_and_Flags/flags_klmn.md#knows_relic_trade) | 퀘스트 [입장료](../05_Quest_Database/cq_orso.md) — 퀘스트 단계 trade |
| [`orso_freed`](../10_World_State_and_Flags/flags_opqr.md#orso_freed) | 대화 [orso_relics](../04_Dialogue_Database/orso_relics.md) — 구역 진입 대화 조건<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [오르소 케인](../03_NPC_Database/orso.md)(`orso`) — 인물·적 등장 조건 |
