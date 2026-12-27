# bond_isern_2 — 이세른

| 항목 | 내용 |
|---|---|
| 화자 | 이세른 / Isern |
| 인물 | [이세른 몰라스](../03_NPC_Database/isern.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_isern_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `isern` · 우선순위 8 | [favor: isern_40] 그리고 `bond_isern_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_isern_2`) | `data/dialogues/bond_isern_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `isern` · 우선순위 60 | [favor: isern_40] 그리고 `bond_isern_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_isern_2`) | `data/dialogues/bond_isern_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_isern` | [heart](#node-heart) | `data/dialogues/bond_isern_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_isern_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_isern "| n1
  n0["greet<br/>이세른이 흙바닥에 별자리를 그려 놓고 당…"]
  n1["heart<br/>이세른이 흙 묻은 손가락을 내려다봅니다.…"]
  n2["yes<br/>이세른은 대답할 말을 찾다가 포기합니다.…<br/>⚑love_isern"]
  n3(["dark<br/>이세른이 등불의 심지를 직접 내립니다. …<br/>⚑bond_isern_2"])
  class n3 fin
  n4(["held<br/>두 사람은 흙에 그린 하늘을 베고 눕습니…<br/>⚑bond_isern_2"])
  class n4 fin
  n5(["no<br/>「알겠어요. 가설 기각.」 이세른이 별들…<br/>⚑bond_isern_2"])
  class n5 fin
  n6(["taken<br/>「알고 있어요. 관측 자료는 충분했으니까…<br/>⚑bond_isern_2"])
  class n6 fin
  n7(["pal<br/>그 별의 이름은 '거꾸로 읽은 지도'가 …<br/>⚑bond_isern_2"])
  class n7 fin
  n0 -->|"1. 그 별에 우리 이름을 같이 붙여요…"| n1
  n0 -->|"2. 오늘 우리가 한 일 중에 제일 바…"| n7
  n1 -->|"1. 검산해 봤는데 맞아요. 나도 그래…"| n2
  n1 -->|"🔒2. 나는 이미 다른 사람과 함께예요."| n6
  n1 -->|"3. 당신은 내 가장 똑똑한 친구예요.…"| n5
  n2 -->|"1. (수첩을 덮어 준다)"| n3
  n2 -->|"2. (별 옆에 나란히 눕는다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_isern_2.json:12` · 화자 이세른

> 이세른이 흙바닥에 별자리를 그려 놓고 당신을 부릅니다. 뜨지 않은 지 열다섯 해가 된 별들입니다. 손가락 하나만큼 빈자리가 있군요. 이름이 아직 없는 별이라고 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 별에 우리 이름을 같이 붙여요. | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 오늘 우리가 한 일 중에 제일 바보 같은 걸로 붙여요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_isern_2.json:13` · 화자 이세른

> 이세른이 흙 묻은 손가락을 내려다봅니다. 「146년 동안 저는 확인된 것만 말했어요. 이건 확인할 수가 없어요. 잴 단위도 없고, 반복하면 값이 매번 커져요.」 그가 숨을 고릅니다. 「[tremble]그래도 말하겠어요. 당신을 사랑하는 것 같아요.[/tremble] '같아요'는 빼겠어요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른이 흙 묻은 손가락을 내려다봅니다. 「146년 동안 난 확인된 것만 말했어. 이건 확인할 수가 없어. 잴 단위도 없고, 반복하면 값이 매번 커져.」 그가 숨을 고릅니다. 「[tremble]그래도 말할래. 당신을 사랑하는 것 같아.[/tremble] '같아'는 뺄게.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 검산해 봤는데 맞아요. 나도 그래요. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 나는 이미 다른 사람과 함께예요. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 당신은 내 가장 똑똑한 친구예요. 그대로였으면 해요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_isern_2.json:14` · 화자 이세른

> 이세른은 대답할 말을 찾다가 포기합니다. 대신 당신의 손목을 잡고 맥을 짚습니다. 하나, 둘. 그러다 세는 것을 잊습니다. 「[smile]…처음이에요. 세다가 놓친 건.[/smile]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 이세른은 대답할 말을 찾다가 포기합니다. 대신 당신의 손목을 잡고 맥을 짚습니다. 하나, 둘. 그러다 세는 것을 잊습니다. 「[smile]…처음이야. 세다가 놓친 건.[/smile]」

도착 효과: 깃발 켬: [`love_isern`](../10_World_State_and_Flags/flags_klmn.md#love_isern) / {"type": "favor", "who": "isern", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (수첩을 덮어 준다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(fight, king, leave, seat, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | (별 옆에 나란히 눕는다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_isern_2.json:15` · 화자 이세른 · **대화 끝**

> 이세른이 등불의 심지를 직접 내립니다. [fade]흙에 그린 별들은 아침까지 아무도 밟지 않았습니다.[/fade] 다음 날 수첩에는 한 줄이 있습니다. '기록 없음. 이유: 바빴음.'

도착 효과: 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2)

### node held

`data/dialogues/bond_isern_2.json:16` · 화자 이세른 · **대화 끝**

> 두 사람은 흙에 그린 하늘을 베고 눕습니다. 이세른이 없는 별을 하나씩 가리킵니다. 당신은 그가 가리키는 대로 봅니다. 정말로 있는 것 같습니다.

도착 효과: 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2)

### node no

`data/dialogues/bond_isern_2.json:17` · 화자 이세른 · **대화 끝**

> 「알겠어요. 가설 기각.」 이세른이 별들을 하나도 지우지 않고 일어섭니다. 「[sad]다만 자료는 버리지 않겠어요. 좋은 자료였어요.[/sad]」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 「알았어. 가설 기각.」 이세른이 별들을 하나도 지우지 않고 일어섭니다. 「[sad]근데 자료는 안 버릴래. 좋은 자료였어.[/sad]」

도착 효과: 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2) / {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}

### node taken

`data/dialogues/bond_isern_2.json:18` · 화자 이세른 · **대화 끝**

> 「알고 있어요. 관측 자료는 충분했으니까요.」 이세른이 흙 위의 빈자리를 손바닥으로 지웁니다. 「그래도 가설은 말해 두어야 해요. 말하지 않은 가설은 틀릴 수도 없으니까요.」

조건부 대사 — `isern_memory_restored`일 때 위 글 대신:

> 「알아. 관측 자료는 충분했으니까.」 이세른이 흙 위의 빈자리를 손바닥으로 지웁니다. 「그래도 가설은 말해 둬야 해. 말 안 한 가설은 틀릴 수도 없거든.」

도착 효과: 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2) / {"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"}

### node pal

`data/dialogues/bond_isern_2.json:19` · 화자 이세른 · **대화 끝**

> 그 별의 이름은 '거꾸로 읽은 지도'가 됩니다. 이세른은 정식 명칭으로 적기를 거부하다가, 결국 아주 작은 글씨로 적습니다.

도착 효과: 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2) / {"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「검산해 봤는데 맞아요. 나도 그래요.」 → yes「(수첩을 덮어 준다)」 | 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2) |
| [held](#node-held) | heart「검산해 봤는데 맞아요. 나도 그래요.」 → yes「(별 옆에 나란히 눕는다)」 | 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2) |
| [no](#node-no) | heart「당신은 내 가장 똑똑한 친구예요. 그대로였으면 …」 | 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2)<br>{"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"} |
| [taken](#node-taken) | heart「나는 이미 다른 사람과 함께예요.」 | 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2)<br>{"type": "favor", "who": "isern", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 1}"} |
| [pal](#node-pal) | greet「오늘 우리가 한 일 중에 제일 바보 같은 걸로 …」 | 깃발 켬: [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2)<br>{"type": "favor", "who": "isern", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"isern\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_isern`](../10_World_State_and_Flags/flags_klmn.md#love_isern) | 에필로그 `love_isern` — 에필로그 묶음 love_isern |
| [`bond_isern_2`](../10_World_State_and_Flags/flags_abc.md#bond_isern_2) | 대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 긴 휴식 장면 조건<br>대화 [bond_isern_3](../04_Dialogue_Database/bond_isern_3.md) — 캠프 대화 조건 |
