# camp_sayra_act1 — 사이라 벨

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 벨 / Sayra Bell |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | friendly |
| 규모 | 노드 12 · 선택지 16(조건 2, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 16/16 실행, 줄거리 시뮬레이션이 노드 7/12 방문 |
| 원본 | `data/dialogues/camp_sayra_act1.json` |
| 기획 메모(원본 note_ko) | [C-사이라-1] 1막 캠프 대화. 장갑의 비밀(단장에게 말할지), 관문 마을 출신, 토르방을 알아봄. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 10 | 꺼짐(`act2_started`) | `data/dialogues/camp_sayra_act1.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/camp_sayra_act1.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>사이라가 모닥불 곁에서 활을 닦고 있습니…"]
  n1["secret<br/>「몰라. 단장님이 나 열네 살 때 주워서…"]
  n2["will_tell<br/>사이라가 닦던 활을 내려놓습니다. 「…경…<br/>⚑sayra_will_tell"]
  n3["not_yet<br/>「맞는 말이야. 근데 넌 단장님이 활 드…"]
  n4["kept<br/>「고마워. 그런 말 처음 들어. 재망토에…<br/>⚑sayra_secret_kept"]
  n5["origin<br/>「일곱째 관문 마을. 열네 살까지. 그날…<br/>⚑sayra_told_origin"]
  n6["torvan<br/>활을 닦던 천이 멎습니다. 사이라가 모닥…<br/>⚑sayra_recognized_torvan"]
  n7["daily<br/>「닦고 있으면 말 안 걸거든, 다들. ……"]
  n8(["leave<br/>「자. 보초는 내가 서. 어차피 잠 없어…"])
  class n8 fin
  n9["close<br/>사이라가 말없이 옆으로 조금 비킵니다. …"]
  n10(["close_stay<br/>모닥불이 한 번 무너졌다가 다시 자리를 …"])
  class n10 fin
  n11(["close_end<br/>사이라는 까닭을 묻지 않습니다. 물어도 …<br/>⚑ended_sayra"])
  class n11 fin
  n0 -->|"🔒1. (가까이 다가간다)"| n9
  n0 -->|"2. 장갑 일, 단장한테 언제 말할 거…"| n1
  n0 -->|"3. 어디 출신이야?"| n5
  n0 -->|"🔒4. 토르방이 일곱째 관문 경비병이었대…"| n6
  n0 -->|"5. 활은 왜 그렇게 닦아?"| n7
  n0 -->|"6. 쉬어."| n8
  n1 -->|"1. 성공: 네 입으로 말해. 숨기다 들키면 …  설득 매력 DC 13 "| n2
  n1 -.->|"1. 실패: 네 입으로 말해. 숨기다 들키면 …"| n3
  n1 -->|"2. 말하지 마. 네 일이잖아."| n4
  n2 -->|"1. …"| n0
  n3 -->|"1. …"| n0
  n4 -->|"1. …"| n0
  n5 -->|"1. …"| n0
  n6 -->|"1. …"| n0
  n7 -->|"1. …"| n0
  n9 -->|"1. (그대로 조금 더 있는다)"| n10
  n9 -->|"2. …할 말이 있어요. 우리, 그만해…"| n11
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/camp_sayra_act1.json:10` · 화자 사이라 벨

> 사이라가 모닥불 곁에서 활을 닦고 있습니다. 가만 보니 다 닦은 데를 또 닦습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (가까이 다가간다) | [love: sayra] | → [close](#node-close) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 장갑 일, 단장한테 언제 말할 거야? | — | → [secret](#node-secret) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 3 | 어디 출신이야? | — | → [origin](#node-origin) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 4 | 토르방이 일곱째 관문 경비병이었대. | [동행: torvan] 그리고 `sayra_told_origin` | → [torvan](#node-torvan) | 구현 완료 — 줄거리 시뮬레이션(king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 5 | 활은 왜 그렇게 닦아? | — | → [daily](#node-daily) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |
| 6 | 쉬어. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `10` |

### node secret

`data/dialogues/camp_sayra_act1.json:11` · 화자 사이라 벨

> 「[sad]몰라. 단장님이 나 열네 살 때 주워서, 밥 먹이고 활 쥐여 주고… 그런 사람한테 뭐라고 해. '저도 쏘셔야 돼요', 그래?[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 네 입으로 말해. 숨기다 들키면 더 아파. | 🎲 설득(매력) DC 13 | 성공 → [will_tell](#node-will_tell)<br>실패 → [not_yet](#node-not_yet) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 말하지 마. 네 일이잖아. | — | → [kept](#node-kept) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `11` |

### node will_tell

`data/dialogues/camp_sayra_act1.json:12` · 화자 사이라 벨

> 사이라가 닦던 활을 내려놓습니다. 「[stern]…경계 안에서 만나면, 말할게. 남한테 듣는 것보단… 응. [drop]내 입으로.[/drop][/stern]」

도착 효과: 깃발 켬: [`sayra_will_tell`](../10_World_State_and_Flags/flags_stuv.md#sayra_will_tell)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `12` |

### node not_yet

`data/dialogues/camp_sayra_act1.json:13` · 화자 사이라 벨

> 「맞는 말이야. 근데 넌 단장님이 활 드는 거 못 봤잖아. 표식 있는 사람한테. 난… 생각해 볼게.」 사이라는 다시 활을 닦기 시작합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `13` |

### node kept

`data/dialogues/camp_sayra_act1.json:14` · 화자 사이라 벨

> 「[smile]고마워. 그런 말 처음 들어. 재망토에선 다들 맹세가 먼저라고… 됐어. 아무튼.[/smile]」 사이라가 왼손 장갑을 당겨 고쳐 낍니다.

도착 효과: 깃발 켬: [`sayra_secret_kept`](../10_World_State_and_Flags/flags_stuv.md#sayra_secret_kept)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `14` |

### node origin

`data/dialogues/camp_sayra_act1.json:15` · 화자 사이라 벨

> 「일곱째 관문 마을. 열네 살까지. 그날 저녁에 빠져나왔어. 문 닫히기 [fade]직전에…[/fade] 다음에.」 사이라가 내려놓았던 활을 도로 집어 듭니다. 오늘은 여기까지인 것 같습니다.

도착 효과: 깃발 켬: [`sayra_told_origin`](../10_World_State_and_Flags/flags_stuv.md#sayra_told_origin)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `15` |

### node torvan

`data/dialogues/camp_sayra_act1.json:16` · 화자 사이라 벨

> 활을 닦던 천이 멎습니다. 사이라가 모닥불 건너, 열두 걸음쯤 떨어진 토르방의 얼굴을 뜯어봅니다. 「[surprise]…뭐? 그 문 닫던 사람, 나 얼굴 기억해. 근데… 아니야. 수염이 없었어. [whisper]아닐 거야.[/whisper][/surprise]」

도착 효과: 깃발 켬: [`sayra_recognized_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_recognized_torvan)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(king, seat, talk, x_rite, x_walk) · 엔진 실행 | `16` |

### node daily

`data/dialogues/camp_sayra_act1.json:17` · 화자 사이라 벨

> 「닦고 있으면 말 안 걸거든, 다들. …너 빼고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, king, seat, talk, x_rite, x_walk) · 엔진 실행 | `17` |

### node leave

`data/dialogues/camp_sayra_act1.json:18` · 화자 사이라 벨 · **대화 끝**

> 「자. 보초는 내가 서. 어차피 잠 없어.」

### node close

`data/dialogues/camp_sayra_act1.json:19` · 화자 사이라 벨

> 사이라가 말없이 옆으로 조금 비킵니다. 엉덩이 반쪽만큼입니다. 「…앉아. [whisper]넓으면 떨어지잖아.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그대로 조금 더 있는다) | — | → [close_stay](#node-close_stay) | 구현 완료 — 엔진 실행 | `19` |
| 2 | …할 말이 있어요. 우리, 그만해요. | — | → [close_end](#node-close_end) | 구현 완료 — 엔진 실행 | `19` |

### node close_stay

`data/dialogues/camp_sayra_act1.json:20` · 화자 사이라 벨 · **대화 끝**

> 모닥불이 한 번 무너졌다가 다시 자리를 잡습니다. 아무도 두 사람을 부르지 않습니다.

### node close_end

`data/dialogues/camp_sayra_act1.json:21` · 화자 사이라 벨 · **대화 끝**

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
| [`sayra_will_tell`](../10_World_State_and_Flags/flags_stuv.md#sayra_will_tell) | 대화 [marok_camp/sayra](../04_Dialogue_Database/marok_camp.md#node-sayra) 선택지 1 — 선택지 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 will_tell |
| [`sayra_secret_kept`](../10_World_State_and_Flags/flags_stuv.md#sayra_secret_kept) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 secret |
| [`sayra_told_origin`](../10_World_State_and_Flags/flags_stuv.md#sayra_told_origin) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 origin |
| [`sayra_recognized_torvan`](../10_World_State_and_Flags/flags_stuv.md#sayra_recognized_torvan) | 퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 face |
| [`ended_sayra`](../10_World_State_and_Flags/flags_def.md#ended_sayra) | 에필로그 `love_sayra` — 에필로그 묶음 love_sayra(꺼져 있어야 함) |
