# bond_orso_2 — 오르소

| 항목 | 내용 |
|---|---|
| 화자 | 오르소 / Orso |
| 인물 | [오르소 케인](../03_NPC_Database/orso.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_orso_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `orso` · 우선순위 8 | [favor: orso_30] 그리고 `bond_orso_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_orso_2`) | `data/dialogues/bond_orso_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `orso` · 우선순위 60 | [favor: orso_30] 그리고 `bond_orso_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_orso_2`) | `data/dialogues/bond_orso_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_orso` | [heart](#node-heart) | `data/dialogues/bond_orso_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_orso_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_orso "| n1
  n0["greet<br/>오르소가 장부를 펴 놓고 있습니다. 「너…"]
  n1["heart<br/>오르소가 농담을 하나 시작합니다. 끝내지…"]
  n2["yes<br/>반음 낮은 줄로, 이번에는 다섯째 마디까…<br/>⚑love_orso"]
  n3(["dark<br/>「앙코르는 없는데.」 「있을걸요.」 그날…<br/>⚑bond_orso_2"])
  class n3 fin
  n4(["held<br/>오르소는 당신이 깰까 봐 마지막 음을 치…<br/>⚑bond_orso_2"])
  class n4 fin
  n5(["no<br/>「동업자! 그럼 지분은 반반.」 오르소가…<br/>⚑bond_orso_2"])
  class n5 fin
  n6(["taken<br/>「매진이야? 이런. 입석은?」 그가 웃다…<br/>⚑bond_orso_2"])
  class n6 fin
  n7(["pal<br/>오르소가 0을 한참 들여다봅니다. 「…이…<br/>⚑bond_orso_2"])
  class n7 fin
  n0 -->|"1. 갚지 말고 그냥 있어요. 내 옆에…"| n1
  n0 -->|"2. (장부에 '친구값'이라고 적고 0…"| n7
  n1 -->|"1. 그럼 노래로 해요. 들을게요."| n2
  n1 -->|"🔒2. 내 옆자리는 이미 찼어요, 오르소…"| n6
  n1 -->|"3. 동업자로 있어요, 우리. 아주 오…"| n5
  n2 -->|"1. (류트를 상자에 넣어 준다)"| n3
  n2 -->|"2. (한 곡 더 듣다가 어깨에 기대 …"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_orso_2.json:12` · 화자 오르소

> 오르소가 장부를 펴 놓고 있습니다. 「너한테 받을 게 얼마인지 셈해 봤어. 물 두 모금, 목숨 세 번, 웃긴 얘기 하나. 근데 내가 줄 게 더 많네? [grin]이런 거래는 처음이라 기분이 더러워.[/grin]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 갚지 말고 그냥 있어요. 내 옆에. | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (장부에 '친구값'이라고 적고 0을 쓴다) | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_orso_2.json:13` · 화자 오르소

> 오르소가 농담을 하나 시작합니다. 끝내지 못합니다. 하나 더 시작합니다. 점점 빨라지다가, 뚝 멎습니다. 「…야. 나 지금 겁먹었어. 티 나지?」 그가 장부를 덮습니다. 「[drop]거래 아니야.[/drop] 값 안 붙어. 나 너 좋아해. [whisper]아, 이거 노래로 하면 쉬운데.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 노래로 해요. 들을게요. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `13` |
| 2 | 내 옆자리는 이미 찼어요, 오르소. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 동업자로 있어요, 우리. 아주 오래요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_orso_2.json:14` · 화자 오르소

> 반음 낮은 줄로, 이번에는 다섯째 마디까지 있습니다. 가사는 당신의 이름 하나뿐입니다. 후렴도 그것입니다. 「[smile]…가사가 좀 단순하지? 거장의 후기작이라 그래.[/smile]」

도착 효과: 깃발 켬: [`love_orso`](../10_World_State_and_Flags/flags_klmn.md#love_orso) / {"type": "favor", "who": "orso", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (류트를 상자에 넣어 준다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(black) · 엔진 실행 | `14` |
| 2 | (한 곡 더 듣다가 어깨에 기대 잠든다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_orso_2.json:15` · 화자 오르소 · **대화 끝**

> 「[whisper]앙코르는 없는데.[/whisper]」 「있을걸요.」 [fade]그날 밤 솥은 관객 노릇을 그만두었습니다.[/fade] 아침에 일어나니 장부에 새 줄이 있습니다. '받을 것: 없음. 줄 것: 전부.'

도착 효과: 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2)

### node held

`data/dialogues/bond_orso_2.json:16` · 화자 오르소 · **대화 끝**

> 오르소는 당신이 깰까 봐 마지막 음을 치지 못합니다. 손가락을 줄 위에 얹은 채로 아침까지 앉아 있었다고, 그가 두고두고 생색을 냅니다.

도착 효과: 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2)

### node no

`data/dialogues/bond_orso_2.json:17` · 화자 오르소 · **대화 끝**

> 「동업자! 그럼 지분은 반반.」 오르소가 손을 내밀어 악수합니다. 조금 오래 잡고 있습니다. 「[smile]…좋은 거래야. 진짜로.[/smile]」 그날 밤 류트 소리는 늦게까지 들립니다.

도착 효과: 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2) / {"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"}

### node taken

`data/dialogues/bond_orso_2.json:18` · 화자 오르소 · **대화 끝**

> 「[grin]매진이야? 이런. 입석은?[/grin]」 그가 웃다가, 웃음을 내려놓습니다. 「…괜찮아. 팔리지도 않을 걸 들고 있었는데, 말하니까 짐이 줄었네. 노래는 남았고.」

도착 효과: 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2) / {"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"}

### node pal

`data/dialogues/bond_orso_2.json:19` · 화자 오르소 · **대화 끝**

> 오르소가 0을 한참 들여다봅니다. 「…이거 무한정 외상이라는 뜻이야, 공짜라는 뜻이야?」 둘 다라고 하자 그가 장부를 가슴에 안습니다. 「[smile]제일 비싼 0이네.[/smile]」

도착 효과: 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2) / {"type": "favor", "who": "orso", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「그럼 노래로 해요. 들을게요.」 → yes「(류트를 상자에 넣어 준다)」 | 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2) |
| [held](#node-held) | heart「그럼 노래로 해요. 들을게요.」 → yes「(한 곡 더 듣다가 어깨에 기대 잠든다)」 | 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2) |
| [no](#node-no) | heart「동업자로 있어요, 우리. 아주 오래요.」 | 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2)<br>{"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"} |
| [taken](#node-taken) | heart「내 옆자리는 이미 찼어요, 오르소.」 | 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2)<br>{"type": "favor", "who": "orso", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 1}"} |
| [pal](#node-pal) | greet「(장부에 '친구값'이라고 적고 0을 쓴다)」 | 깃발 켬: [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2)<br>{"type": "favor", "who": "orso", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"orso\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_orso`](../10_World_State_and_Flags/flags_klmn.md#love_orso) | 에필로그 `love_orso` — 에필로그 묶음 love_orso |
| [`bond_orso_2`](../10_World_State_and_Flags/flags_abc.md#bond_orso_2) | 대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 긴 휴식 장면 조건<br>대화 [bond_orso_3](../04_Dialogue_Database/bond_orso_3.md) — 캠프 대화 조건 |
