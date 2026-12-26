# recruit_leonic — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 8(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 6/6 방문 |
| 원본 | `data/dialogues/recruit_leonic.json` |
| 기획 메모(원본 note_ko) | [1-15] 바르탄 피난민 캠프의 레오닉. 낙인 공유로 먼저 다가옴. 그림자 떡밥(점등인 계약). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [레오닉 바르탄](../03_NPC_Database/leonic.md)에게 말 걸기(칸 71,92) | 꺼짐(`leonic_recruited`) | `data/maps/vartan_march.json:300` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/recruit_leonic.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>한 아가씨가 당신의 손등을 보고 다가옵니…"]
  n1["mark<br/>레오닉이 장갑을 벗자 손등에 반원이 드러…"]
  n2["shadow<br/>레오닉의 웃음이 그대로 굳습니다. 「빛 …<br/>⚑leonic_pact_glimpsed"]
  n3["camp<br/>「잿개울 쪽에서 오신 분들입니다. 아버지…"]
  n4(["join<br/>레오닉이 자기 말고 누가 또 있나 싶었는…<br/>⚑leonic_recruited<br/>＋동료"])
  class n4 fin
  n5(["leave<br/>「살펴 가십시오. 밤길이 어두울 테니… …"])
  class n5 fin
  n0 -->|"1. 같은 거라니요? 이 손등 말이에요…"| n1
  n0 -->|"🔒2. 그림자가 늦게 움직이네요. 당신 …"| n2
  n0 -->|"3. 이 캠프는 뭐예요? 영주님이 만든…"| n3
  n0 -->|"4. 같이 다닐래요? 손등 얘기할 사람…"| n4
  n0 -->|"5. 인사는 다음에 제대로 할게요."| n5
  n1 -->|"1. (다른 걸 묻는다)"| n0
  n2 -->|"1. (다른 걸 묻는다)"| n0
  n3 -->|"1. (다른 걸 묻는다)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/recruit_leonic.json:13` · 화자 레오닉 바르탄

> 한 아가씨가 당신의 손등을 보고 다가옵니다. 모자를 들어 인사하려다가, 뿔이 보일까 봐 얼른 도로 눌러씁니다. 「같은 걸 지니셨군요. 레오닉 바르탄이라고 합니다. 이 영지를 맡고 계신 분의… [whisper]둘째 딸이고요.[/whisper] 예의상 먼저 말씀드리자면, 후계자는 아닙니다.」

자동 판정(숨은 굴림) 감지 DC 13 성공 → 태그 [`leonic_shadow_lag`](../10_World_State_and_Flags/flags_klmn.md#leonic_shadow_lag), 덧붙는 글:

> 레오닉이 고개를 숙일 때 당신은 이상한 것을 봅니다. 발밑의 그림자가 반 박자 늦게 고개를 숙입니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같은 거라니요? 이 손등 말이에요? | — | → [mark](#node-mark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `32` |
| 2 | 그림자가 늦게 움직이네요. 당신 것만. | `leonic_shadow_lag` | → [shadow](#node-shadow) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `39` |
| 3 | 이 캠프는 뭐예요? 영주님이 만든 거예요? | — | → [camp](#node-camp) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `49` |
| 4 | 같이 다닐래요? 손등 얘기할 사람도 필요하잖아요. | — | → [join](#node-join) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `56` |
| 5 | 인사는 다음에 제대로 할게요. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(solo) · 엔진 실행 | `63` |

### node mark

`data/dialogues/recruit_leonic.json:72` · 화자 레오닉 바르탄

> 레오닉이 장갑을 벗자 손등에 [gold]반원[/gold]이 드러납니다. 「어젯밤에 생겼습니다. 아버지께는 아직 말씀드리지 못했습니다. 말씀드리면 아마 걱정하실 테고, 걱정하시면 또 여러 가지를 살피셔야 할 테니까요. [whisper]…예. 걱정하시겠지요.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `79` |

### node shadow

`data/dialogues/recruit_leonic.json:88` · 화자 레오닉 바르탄

> 레오닉의 웃음이 그대로 굳습니다. 「[wary]빛 때문입니다. 이 지방의 빛은 어디서나 조금씩 이상하니까요.[/wary]」 모자를 고쳐 쓰는데, 시간을 벌려는 듯 손이 느립니다. 「[sad][tremble]…그렇다고 해 주시겠습니까.[/tremble] 부탁드립니다.[/sad]」

도착 효과: 깃발 켬: [`leonic_pact_glimpsed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_glimpsed)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `101` |

### node camp

`data/dialogues/recruit_leonic.json:110` · 화자 레오닉 바르탄

> 「[sad]잿개울 쪽에서 오신 분들입니다. 아버지께서 먹을 것과 잠자리를 내주고 계시지요. 엄격하다는 말씀은 많이 듣는 분입니다만, 그래도 이 영지를 지켜 내신 분입니다. 그건… 사실입니다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (다른 걸 묻는다) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `117` |

### node join

`data/dialogues/recruit_leonic.json:126` · 화자 레오닉 바르탄 · **대화 끝**

> 레오닉이 자기 말고 누가 또 있나 싶었는지 뒤를 돌아봅니다. 뒤에는 다른 사람이 없습니다. 「[surprise]저와 말씀입니까? 캠프 일을 맡은 몸이라 사양하는 것이 도리입니다만… 이 손 이야기를 나눌 분은 여러분뿐이군요. 따라가겠습니다. 우선은, 영지 안에서만요.[/surprise]」

도착 효과: 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) / 동료 영입: 레오닉 바르탄

### node leave

`data/dialogues/recruit_leonic.json:127` · 화자 레오닉 바르탄 · **대화 끝**

> 「살펴 가십시오. 밤길이 어두울 테니… 아, 밤이 없지요. 그래도 살펴 가십시오.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [join](#node-join) | greet「같이 다닐래요? 손등 얘기할 사람도 필요하잖아요…」 | 깃발 켬: [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited)<br>동료 영입: 레오닉 바르탄 |
| [leave](#node-leave) | greet「인사는 다음에 제대로 할게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_shadow_lag`](../10_World_State_and_Flags/flags_klmn.md#leonic_shadow_lag) | 이 대화 안에서만 쓰임 |
| [`leonic_pact_glimpsed`](../10_World_State_and_Flags/flags_klmn.md#leonic_pact_glimpsed) | 퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 단계 shadow |
| [`leonic_recruited`](../10_World_State_and_Flags/flags_klmn.md#leonic_recruited) | [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [레오닉 바르탄](../03_NPC_Database/leonic.md)(`leonic`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [등불 값](../05_Quest_Database/cq_leonic.md) — 퀘스트 시작<br>에필로그 `leonic` — 에필로그 묶음 leonic |
