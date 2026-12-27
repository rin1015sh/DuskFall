# camp_sayra_act2 — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 11 · 선택지 16(조건 6, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 5/11 방문 |
| 원본 | `data/dialogues/camp_sayra_act2.json` |
| 기획 메모(원본 note_ko) | 2막 캠프 대화(사이라). '그 밤' = [C-사이라-2] 직후. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 20 | `act2_started` 그리고 꺼짐(`act3_started`) | `data/dialogues/camp_sayra_act2.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_sayra_act2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>사이라가 화살 깃을 고르고 있습니다. 그…"]
  n1["forgiven<br/>「아침에 깃을 같이 손질했어. 말은 한마…"]
  n2["cold<br/>「응. 괜찮아. 나라도 그래. 15년 동…"]
  n3["kept<br/>「언젠가는. …열다섯 해째 그 소리네. …"]
  n4["exiled<br/>「재망토가 집이었는데. 집에서 쫓겨난 거…"]
  n5["accepted<br/>「'번지지 않는 한.' 단장님은 꼭 조건…"]
  n6["daily<br/>「요리. 못해. 바느질도. 노래는… 안 …"]
  n7(["leave<br/>「잘 자.」"])
  class n7 fin
  n8["close<br/>사이라가 말없이 옆으로 조금 비킵니다. …"]
  n9(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n9 fin
  n10(["close_end<br/>사이라는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_sayra"])
  class n10 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n8
  n0 -->|"🔒2. 토르방이랑은 어때?"| n1
  n0 -->|"🔒3. 토르방이 아직 말 안 걸지?"| n2
  n0 -->|"🔒4. 리네 일, 아직 아무한테도 말 안…"| n3
  n0 -->|"🔒5. 야영지에서 쫓겨난 거, 괜찮아?"| n4
  n0 -->|"🔒6. 단장이 받아 줬네."| n5
  n0 -->|"7. 쏘는 거 말고 할 줄 아는 거 있…"| n6
  n0 -->|"8. 쉬어."| n7
  n1 -->|"1. …"| n0
  n2 -->|"1. …"| n0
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

`data/dialogues/camp_sayra_act2.json:10` · 화자 사이라 벨

> 사이라가 화살 깃을 고르고 있습니다. 그런데 당신이 보기에는 성한 깃도 몇 개 버리고 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: sayra] | → [close](#node-close) | 구현 완료 — 줄거리 시뮬레이션(side, x_rite) · 엔진 실행 | `10` |
| 2 | 토르방이랑은 어때? | `sayra_forgiven` | → [forgiven](#node-forgiven) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 토르방이 아직 말 안 걸지? | `sayra_confessed_torvan` | → [cold](#node-cold) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 리네 일, 아직 아무한테도 말 안 했지? | `sayra_kept_rine_secret` | → [kept](#node-kept) | 구현 완료 — 엔진 실행 | `10` |
| 5 | 야영지에서 쫓겨난 거, 괜찮아? | `sayra_exiled` | → [exiled](#node-exiled) | 구현 완료 — 엔진 실행 | `10` |
| 6 | 단장이 받아 줬네. | `sayra_marok_accepts` | → [accepted](#node-accepted) | 구현 완료 — 엔진 실행 | `10` |
| 7 | 쏘는 거 말고 할 줄 아는 거 있어? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 8 | 쉬어. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `10` |

### node forgiven

`data/dialogues/camp_sayra_act2.json:11` · 화자 사이라 벨

> 「[smile]아침에 깃을 같이 손질했어. 말은 한마디도 안 하고. 근데 그게… 좋더라.[/smile]」 사이라가 깃 하나를 들어 빛에 비춰 봅니다. 이번 것은 버리지 않습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `11` |

### node cold

`data/dialogues/camp_sayra_act2.json:12` · 화자 사이라 벨

> 「[sad]응. 괜찮아. 나라도 그래. 15년 동안 미워할 사람이 필요했던 건… 나도니까.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `12` |

### node kept

`data/dialogues/camp_sayra_act2.json:13` · 화자 사이라 벨

> 「[tired]언젠가는. …열다섯 해째 그 소리네. 젠장.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node exiled

`data/dialogues/camp_sayra_act2.json:14` · 화자 사이라 벨

> 「재망토가 집이었는데. 집에서 쫓겨난 거, 두 번째야. 첫 번째는 문이었고. [fade]이번엔…[/fade]」 사이라는 말을 맺지 못하고 다시 깃을 고르기 시작합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `14` |

### node accepted

`data/dialogues/camp_sayra_act2.json:15` · 화자 사이라 벨

> 「[smile]'번지지 않는 한.' 단장님은 꼭 조건을 달아. 근데 조건이 있으면… 지킬 수 있잖아. 고맙더라, 그게.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `15` |

### node daily

`data/dialogues/camp_sayra_act2.json:16` · 화자 사이라 벨

> 「요리. 못해. 바느질도. 노래는… 안 해. 토르방이 웃을걸.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `16` |

### node leave

`data/dialogues/camp_sayra_act2.json:17` · 화자 사이라 벨 · **대화 끝**

> 「잘 자.」

### node close

`data/dialogues/camp_sayra_act2.json:18` · 화자 사이라 벨

> 사이라가 말없이 옆으로 조금 비킵니다. 엉덩이 반쪽만큼입니다. 「…앉아. [whisper]넓으면 떨어지잖아.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `18` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 줄거리 시뮬레이션(side, x_rite) · 엔진 실행 | `18` |

### node close_stay

`data/dialogues/camp_sayra_act2.json:19` · 화자 사이라 벨 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_sayra_act2.json:20` · 화자 사이라 벨 · **대화 끝**

> 사이라는 까닭을 묻지 않습니다. 물어도 되는지 한참 생각하는 얼굴입니다. 그러고는 고개를 끄덕입니다. 모닥불 곁의 자리가 [sad]한 뼘 넓어집니다.[/sad]

도착 효과: 깃발 켬: [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) / {"type": "favor", "who": "sayra", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「쉬어.」 | 변화 없음 |
| [close_stay](#node-close_stay) | greet「(가까이 다가간다)」 → close「(그대로 조금 더 있는다)」 | 변화 없음 |
| [close_end](#node-close_end) | greet「(가까이 다가간다)」 → close「…할 말이 있어요. 우리, 그만해요.」 | 깃발 켬: [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra)<br>{"type": "favor", "who": "sayra", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) | 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |
