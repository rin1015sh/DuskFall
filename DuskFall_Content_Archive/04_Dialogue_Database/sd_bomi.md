# sd_bomi — 보미

| 항목 | 내용 |
|---|---|
| 화자 | 보미 / Bomi |
| 인물 | [보미](../03_NPC_Database/lent_market__sd_bomi.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 7 · 선택지 3(조건 0, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/7 방문 |
| 원본 | `data/dialogues/sd_bomi.json` |
| 기획 메모(원본 note_ko) | 팔아 버린 하루 — 빚꾼 카야의 딸. 어제의 나에게 고맙다고 한다 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [보미](../03_NPC_Database/lent_market__sd_bomi.md)에게 말 걸기(칸 37,45) | `sd_sold` | `data/maps/lent_market.json:617` |
| [하루장터](../02_World_and_Maps/lent_market.md) 그 자리의 사람에게 말 걸기(칸 38,45) | `sd_sold` 그리고 꺼짐(`sd_given_kaya`) | `data/maps/lent_market.json:717` |
| [하루장터](../02_World_and_Maps/lent_market.md) 그 자리의 사람에게 말 걸기(칸 38,45) | `sd_given_kaya` | `data/maps/lent_market.json:718` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sd_given_kaya` | [happy](#node-happy) | `data/dialogues/sd_bomi.json:13` |
| 2 | (`sd_given_guild` 또는 `sd_given_harl`) | [cold](#node-cold) | `data/dialogues/sd_bomi.json:19` |
| 3 | `sd_bottle` | [bottle](#node-bottle) | `data/dialogues/sd_bomi.json:25` |
| 4 | `sd_c_bomi` | [wait](#node-wait) | `data/dialogues/sd_bomi.json:31` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sd_bomi.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sd_given_kaya "| n5
  S -->|"( sd_given_guild  또는  sd_given_harl )"| n6
  S -->|" sd_bottle "| n3
  S -->|" sd_c_bomi "| n2
  n0["greet<br/>「어제 그 목마!」 아이가 손을 흔들며 …"]
  n1(["sold<br/>「하루 팔았구나.」 아이는 놀라지 않습니…<br/>⚑sd_c_bomi"])
  class n1 fin
  n2(["wait<br/>보미가 어머니의 손가락을 하나씩 펴 주고…"])
  class n2 fin
  n3["bottle<br/>아이가 당신 손의 병을 봅니다. 종이에 …"]
  n4(["give<br/>아이가 두 손으로 병을 기울입니다. 한 …<br/>⚑sd_given_kaya<br/>⚑sd_done"])
  class n4 fin
  n5(["happy<br/>보미가 손가락을 꼽습니다. 「하루치니까 …"])
  class n5 fin
  n6(["cold<br/>보미가 어머니 앞을 막아섭니다. 「어제 …"])
  class n6 fin
  n0 -->|"1. 미안. 어제 일이 기억 안 나."| n1
  n3 -->|"1. (병을 준다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sd_bomi.json:39` · 화자 보미

> 「어제 그 목마!」 아이가 손을 흔들며 뛰어오다가 당신 얼굴을 보고 멈춥니다. 「…왜 모르는 척해요? 어제 우리 엄마 업어다 등 밑에 놔줬잖아요. 나는 목에 태우고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 미안. 어제 일이 기억 안 나. | — | → [sold](#node-sold) | 구현 완료 — 엔진 실행 | `46` |

### node sold

`data/dialogues/sd_bomi.json:55` · 화자 보미 · **대화 끝**

> 「하루 팔았구나.」 아이는 놀라지 않습니다. 「괜찮아요. 어제 그랬어요. 내일 모른 척해도 화내지 말라고. 그리고 문패에 '[b]집에 없음[/b]'이라고 써 줬어요.」 아이 뒤에서 여자 하나가 눈을 반쯤 감은 채 서 있습니다.

도착 효과: 깃발 켬: [`sd_c_bomi`](../10_World_State_and_Flags/flags_stuv.md#sd_c_bomi)

### node wait

`data/dialogues/sd_bomi.json:69` · 화자 보미 · **대화 끝**

> 보미가 어머니의 손가락을 하나씩 펴 주고 있습니다. 「오늘은 눈꺼풀이 조금 움직였어요. 어제보다요. 아마도.」

### node bottle

`data/dialogues/sd_bomi.json:77` · 화자 보미

> 아이가 당신 손의 병을 봅니다. 종이에 적힌 이름을 소리 내어 읽습니다. 「…카야. 우리 엄마 거예요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (병을 준다) | — | → [give](#node-give) | 구현 완료 — 엔진 실행 | `84` |
| 2 | (병을 도로 넣는다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `91` |

### node give

`data/dialogues/sd_bomi.json:104` · 화자 보미 · **대화 끝**

> 아이가 두 손으로 병을 기울입니다. 한 알도 흘리지 않습니다. 여자의 가슴이 천천히 올라갔다가 내려옵니다. 카야: 「…보미야. 머리 누가 묶어 줬어?」 보미: 「어제 이 사람이요. 되게 못 묶어요.」

도착 효과: 깃발 켬: [`sd_given_kaya`](../10_World_State_and_Flags/flags_stuv.md#sd_given_kaya) / 깃발 켬: [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) / 경험치 +200(맵별 배율 적용)

### node happy

`data/dialogues/sd_bomi.json:126` · 화자 보미 · **대화 끝**

> 보미가 손가락을 꼽습니다. 「하루치니까 다 말하려면 빨리 해야 돼요. 서른두 개 적어 놨어요. 지금 아홉 개째.」 카야가 아이의 머리를 풀어 다시 묶습니다.

### node cold

`data/dialogues/sd_bomi.json:134` · 화자 보미 · **대화 끝**

> 보미가 어머니 앞을 막아섭니다. 「[sad]어제 그 사람은 안 이랬어요.[/sad]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [sold](#node-sold) | greet「미안. 어제 일이 기억 안 나.」 | 깃발 켬: [`sd_c_bomi`](../10_World_State_and_Flags/flags_stuv.md#sd_c_bomi) |
| [wait](#node-wait) | 바로 | 변화 없음 |
| [give](#node-give) | bottle「(병을 준다)」 | 깃발 켬: [`sd_given_kaya`](../10_World_State_and_Flags/flags_stuv.md#sd_given_kaya)<br>깃발 켬: [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done)<br>경험치 +200(맵별 배율 적용) |
| [happy](#node-happy) | 바로 | 변화 없음 |
| [cold](#node-cold) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sd_c_bomi`](../10_World_State_and_Flags/flags_stuv.md#sd_c_bomi) | 퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 bomi |
| [`sd_given_kaya`](../10_World_State_and_Flags/flags_stuv.md#sd_given_kaya) | [하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya_still` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[하루장터](../02_World_and_Maps/lent_market.md) 장면 인물 `sd_kaya` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 kaya (완료) |
| [`sd_done`](../10_World_State_and_Flags/flags_stuv.md#sd_done) | 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [sd_harl/after](../04_Dialogue_Database/sd_harl.md#node-after) 선택지 2 — 선택지 조건(꺼져 있어야 함)<br>대화 [sd_wall](../04_Dialogue_Database/sd_wall.md) — 자리 대화 조건(꺼져 있어야 함) |
