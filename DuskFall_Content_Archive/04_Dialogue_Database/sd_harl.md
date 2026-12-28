# sd_harl — 하를

| 항목 | 내용 |
|---|---|
| 화자 | 하를 / Harl |
| 인물 | [하를](../03_NPC_Database/lent_market__sd_harl.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 8 · 선택지 6(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/8 방문 |
| 원본 | `data/dialogues/sd_harl.json` |
| 기획 메모(원본 note_ko) | 팔아 버린 하루 — 문을 뜯기고 두 병을 빼앗긴 목수 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [하를](../03_NPC_Database/lent_market__sd_harl.md)에게 말 걸기(칸 40,30) | `sd_sold` | `data/maps/lent_market.json:615` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`sd_harl_paid` 또는 `sd_given_harl`) | [done](#node-done) | `data/dialogues/sd_harl.json:13` |
| 2 | `sd_c_harl` | [after](#node-after) | `data/dialogues/sd_harl.json:19` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sd_harl.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( sd_harl_paid  또는  sd_given_harl )"| n7
  S -->|" sd_c_harl "| n4
  n0["greet<br/>문짝 없는 문틀을 어깨에 멘 남자가 당신…"]
  n1["tell<br/>「문을 잠갔더니 어깨로 받더라. 떡갈나문…<br/>⚑sd_c_harl"]
  n2(["sorry<br/>하를이 문틀을 내려놓습니다. 「…어제는 …<br/>⚑sd_sorry"])
  class n2 fin
  n3(["notme<br/>하를이 당신의 까진 손마디를 턱으로 가리…"])
  class n3 fin
  n4["after<br/>하를이 문틀에 못을 박고 있습니다. 「모…"]
  n5(["paid<br/>하를이 금화를 세지 않고 앞치마에 넣습니…"])
  class n5 fin
  n6(["kaya<br/>하를이 종이에 적힌 이름을 읽습니다. 못…<br/>⚑sd_given_harl<br/>⚑sd_done"])
  class n6 fin
  n7(["done<br/>새 문짝에 대패질이 한창입니다. 하를이 …"])
  class n7 fin
  n0 -->|"1. 제가 뭘 했는지 말해 주세요."| n1
  n1 -->|"1. 미안해요."| n2
  n1 -->|"2. 그건 제가 아니었어요."| n3
  n4 -->|"1. (금화 마흔 닢을 준다)"| n5
  n4 -->|"🔒2. (카야의 모래병을 준다)"| n6
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sd_harl.json:27` · 화자 하를

> 문짝 없는 문틀을 어깨에 멘 남자가 당신을 보고 한 발 물러섭니다. 「[angry]또 왔냐. 남은 거 없다.[/angry] 어제 [b]두 병[/b] 다 가져갔잖아.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 제가 뭘 했는지 말해 주세요. | — | → [tell](#node-tell) | 구현 완료 — 엔진 실행 | `34` |

### node tell

`data/dialogues/sd_harl.json:43` · 화자 하를

> 「문을 잠갔더니 어깨로 받더라. 떡갈나문데. 그러고는 영수증을 써 줬어. 글씨를 얼마나 꾹꾹 누르던지.」 하를이 종이를 내밉니다. 두 병. 당신 글씨입니다. 「나가면서 뭐라는 줄 알아? '사과는 내일 하겠다'고. 그래, 내일이다.」

도착 효과: 깃발 켬: [`sd_c_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_c_harl)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 미안해요. | — | → [sorry](#node-sorry) | 구현 완료 — 엔진 실행 | `56` |
| 2 | 그건 제가 아니었어요. | — | → [notme](#node-notme) | 구현 완료 — 엔진 실행 | `63` |

### node sorry

`data/dialogues/sd_harl.json:72` · 화자 하를 · **대화 끝**

> 하를이 문틀을 내려놓습니다. 「…어제는 울더라. 문 받을 때는 안 울더니, 영수증 쓰면서.」

도착 효과: 깃발 켬: [`sd_sorry`](../10_World_State_and_Flags/flags_stuv.md#sd_sorry)

### node notme

`data/dialogues/sd_harl.json:86` · 화자 하를 · **대화 끝**

> 하를이 당신의 까진 손마디를 턱으로 가리킵니다. 「문은 그 손을 기억할 거다.」

### node after

`data/dialogues/sd_harl.json:94` · 화자 하를

> 하를이 문틀에 못을 박고 있습니다. 「모래 두 병이면 금화 마흔이다. 문값은 안 받아. 내 손으로 달 거니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 마흔 닢을 준다) | 금화 40 필요 | → [paid](#node-paid)<br>금화 -40 / 깃발 켬: [`sd_harl_paid`](../10_World_State_and_Flags/flags_stuv.md#sd_harl_paid) / 경험치 +60(맵별 배율 적용) | 구현 완료 — 엔진 실행 | `101` |
| 2 | (카야의 모래병을 준다) | `sd_bottle` 그리고 꺼짐(`sd_done`) | → [kaya](#node-kaya) | 구현 완료 — 엔진 실행 | `123` |
| 3 | (물러난다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `134` |

### node paid

`data/dialogues/sd_harl.json:147` · 화자 하를 · **대화 끝**

> 하를이 금화를 세지 않고 앞치마에 넣습니다. 「문 다 달면 두드려 봐라. 이번엔 손등으로.」

### node kaya

`data/dialogues/sd_harl.json:155` · 화자 하를 · **대화 끝**

> 하를이 종이에 적힌 이름을 읽습니다. 못 두 개를 입에 문 채로 한참 그대로 있습니다. 「…이건 내 게 아닌데.」 그래도 병은 받습니다. 하를에게도 식구가 있습니다.

도착 효과: 깃발 켬: [`sd_given_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_given_harl) / 깃발 켬: [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) / 경험치 +100(맵별 배율 적용)

### node done

`data/dialogues/sd_harl.json:177` · 화자 하를 · **대화 끝**

> 새 문짝에 대패질이 한창입니다. 하를이 고개만 까딱합니다. 「덜 말랐다. 만지지 마.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sorry](#node-sorry) | greet「제가 뭘 했는지 말해 주세요.」 → tell「미안해요.」 | 깃발 켬: [`sd_sorry`](../10_World_State_and_Flags/flags_stuv.md#sd_sorry) |
| [notme](#node-notme) | greet「제가 뭘 했는지 말해 주세요.」 → tell「그건 제가 아니었어요.」 | 변화 없음 |
| [paid](#node-paid) | after「(금화 마흔 닢을 준다)」 | 변화 없음 |
| [kaya](#node-kaya) | after「(카야의 모래병을 준다)」 | 깃발 켬: [`sd_given_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_given_harl)<br>깃발 켬: [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done)<br>경험치 +100(맵별 배율 적용) |
| [done](#node-done) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sd_c_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_c_harl) | 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 harl |
| [`sd_sorry`](../10_World_State_and_Flags/flags_stuv.md#sd_sorry) | ⚠ 쓰는 곳 없음 |
| [`sd_harl_paid`](../10_World_State_and_Flags/flags_stuv.md#sd_harl_paid) | 이 대화 안에서만 쓰임 |
| [`sd_given_harl`](../10_World_State_and_Flags/flags_stuv.md#sd_given_harl) | 대화 [sd_bomi](../04_Dialogue_Database/sd_bomi.md) — 시작 노드 갈림(cold)<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 harl_end (완료) |
| [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) | 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건(꺼져 있어야 함) |
