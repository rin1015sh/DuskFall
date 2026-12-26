# calledan_house_asks — 젊은 수사

| 항목 | 내용 |
|---|---|
| 화자 | 젊은 수사 / A Young Brother |
| 인물 | [젊은 수사](../03_NPC_Database/calledan__house_asks.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 3(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/calledan_house_asks.json` |
| 기획 메모(원본 note_ko) | 저녁의 집을 차지한 뒤(C13) — 집이 주인에게 묻는다. house_told_wake · house_told_wait · house_told_free |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [젊은 수사](../03_NPC_Database/calledan__house_asks.md)에게 말 걸기(칸 92,74) | `house_seized` 그리고 꺼짐(`house_orders_given`) 그리고 꺼짐(`square_blocked`) | `data/maps/calledan.json:1498` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_house_asks.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「저… 이제 이 집은 당신들 거라고 들었…"]
  n1(["wake<br/>수사는 소매를 걷어붙이고 손바닥에 물, …<br/>⚑house_orders_given<br/>⚑house_told_wake"])
  class n1 fin
  n2(["wait<br/>「네. 그대로. 원장님도 늘 그렇게 말씀…<br/>⚑house_orders_given<br/>⚑house_told_wait"])
  class n2 fin
  n3(["free<br/>「…저희가요?」 수사가 뒤를 돌아보고, …<br/>⚑house_orders_given<br/>⚑house_told_wake"])
  class n3 fin
  n0 -->|"1. 해가 지면 등을 꺼요. 그 전에 …"| n1
  n0 -->|"2. 건드리지 말고 그대로 둬요. 우리…"| n2
  n0 -->|"3. 여긴 우리 집이 아니에요. 당신들…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_house_asks.json:13` · 화자 젊은 수사

> 「[wary]저… 이제 이 집은 당신들 거라고 들었습니다. 그럼 여쭤봐도 됩니까. 아침 기도는 뭐라고 하면 됩니까? 아침이 없어서 안 했는데, 주인이 바뀌면 하는 건지. 그리고 쉼터의 사람들은요. 등에 기름은 계속 채웁니까?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 해가 지면 등을 꺼요. 그 전에 물을 데우고 담요를 개 둬요. | — | → [wake](#node-wake) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 건드리지 말고 그대로 둬요. 우리가 내려올 때까지. | — | → [wait](#node-wait) | 구현 완료 — 엔진 실행 | `27` |
| 3 | 여긴 우리 집이 아니에요. 당신들이 정해요. | — | → [free](#node-free) | 구현 완료 — 줄거리 시뮬레이션(x_erase, x_walk) · 엔진 실행 | `34` |

### node wake

`data/dialogues/calledan_house_asks.json:43` · 화자 젊은 수사 · **대화 끝**

> 수사는 소매를 걷어붙이고 손바닥에 물, 담요, 등이라고 받아 적습니다. 「몇 명분입니까. …전부요. 네. [b]전부.[/b]」 그러고는 걸어서 나가는가 싶더니, 두 걸음 만에 뛰기 시작합니다.

도착 효과: 깃발 켬: [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given) / 깃발 켬: [`house_told_wake`](../10_World_State_and_Flags/flags_ghij.md#house_told_wake) / 공동체 평판 +1: 물방앗간 사람들 — 쉼터 사람들이 깨어날 준비를 시켰다 / 경험치 +150(맵별 배율 적용)

### node wait

`data/dialogues/calledan_house_asks.json:44` · 화자 젊은 수사 · **대화 끝**

> 「네. 그대로. 원장님도 늘 그렇게 말씀하셨습니다.」 수사가 고개를 숙입니다. 물으러 올 때는 한참 머뭇거리더니, 물러가는 것은 금방입니다.

도착 효과: 깃발 켬: [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given) / 깃발 켬: [`house_told_wait`](../10_World_State_and_Flags/flags_ghij.md#house_told_wait)

### node free

`data/dialogues/calledan_house_asks.json:45` · 화자 젊은 수사 · **대화 끝**

> 「[surprise]…저희가요?[/surprise]」 수사가 뒤를 돌아보고, 뒤에 선 수사들도 덩달아 자기 뒤를 돌아봅니다. 수사는 애꿎은 빈 물통만 들었다 놓습니다. 「정해 본 적이 없어서요. 저는, [slow]저는 물을 데우고 싶습니다.[/slow]」

도착 효과: 깃발 켬: [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given) / 깃발 켬: [`house_told_wake`](../10_World_State_and_Flags/flags_ghij.md#house_told_wake) / 동료 관계(본 일의 표식): 자유(`freedom`) / 경험치 +200(맵별 배율 적용)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [wake](#node-wake) | greet「해가 지면 등을 꺼요. 그 전에 물을 데우고 담…」 | 깃발 켬: [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given)<br>깃발 켬: [`house_told_wake`](../10_World_State_and_Flags/flags_ghij.md#house_told_wake)<br>공동체 평판 +1: 물방앗간 사람들 — 쉼터 사람들이 깨어날 준비를 시켰다<br>경험치 +150(맵별 배율 적용) |
| [wait](#node-wait) | greet「건드리지 말고 그대로 둬요. 우리가 내려올 때까…」 | 깃발 켬: [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given)<br>깃발 켬: [`house_told_wait`](../10_World_State_and_Flags/flags_ghij.md#house_told_wait) |
| [free](#node-free) | greet「여긴 우리 집이 아니에요. 당신들이 정해요.」 | 깃발 켬: [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given)<br>깃발 켬: [`house_told_wake`](../10_World_State_and_Flags/flags_ghij.md#house_told_wake)<br>동료 관계(본 일의 표식): 자유(`freedom`)<br>경험치 +200(맵별 배율 적용) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`house_orders_given`](../10_World_State_and_Flags/flags_ghij.md#house_orders_given) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [젊은 수사](../03_NPC_Database/calledan__house_asks.md)(`house_asks`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`house_told_wake`](../10_World_State_and_Flags/flags_ghij.md#house_told_wake) | ⚠ 쓰는 곳 없음 |
| [`house_told_wait`](../10_World_State_and_Flags/flags_ghij.md#house_told_wait) | ⚠ 쓰는 곳 없음 |
