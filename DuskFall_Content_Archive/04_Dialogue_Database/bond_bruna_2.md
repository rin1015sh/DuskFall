# bond_bruna_2 — 브루나

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 / Bruna |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_bruna_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `bruna` · 우선순위 8 | [favor: bruna_30] 그리고 `bond_bruna_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_bruna_2`) | `data/dialogues/bond_bruna_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 60 | [favor: bruna_30] 그리고 `bond_bruna_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_bruna_2`) | `data/dialogues/bond_bruna_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_bruna` | [heart](#node-heart) | `data/dialogues/bond_bruna_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_bruna_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_bruna "| n1
  n0["greet<br/>브루나가 술병 하나와 잔 두 개를 들고 …"]
  n1["heart<br/>브루나가 잔을 채우다가 넘칩니다. 「나는…"]
  n2["yes<br/>브루나가 웃다가 울고, 울다가 딸꾹질을 …<br/>⚑love_bruna"]
  n3(["dark<br/>종은 신발 옆에 나란히 놓입니다. 「오늘…<br/>⚑bond_bruna_2"])
  class n3 fin
  n4(["held<br/>두 사람은 양조장 이야기를 합니다. 통을…<br/>⚑bond_bruna_2"])
  class n4 fin
  n5(["no<br/>「…네. 네, 그럼요.」 브루나가 넘친 …<br/>⚑bond_bruna_2"])
  class n5 fin
  n6(["taken<br/>「알죠, 알죠.」 브루나가 잔을 비우고 …<br/>⚑bond_bruna_2"])
  class n6 fin
  n7(["pal<br/>「살아 있는 사람들을 위하여!」 브루나가…<br/>⚑bond_bruna_2"])
  class n7 fin
  n0 -->|"1. 그럼 나는 당신한테 건배할게요. …"| n1
  n0 -->|"2. 살아 있는 사람들을 위해 건배해요…"| n7
  n1 -->|"1. 어떡하긴요. 내일 아침은 달걀로 …"| n2
  n1 -->|"🔒2. …이미 다른 사람과 아침을 먹고 …"| n6
  n1 -->|"3. 브루나, 나는 당신의 좋은 친구로…"| n5
  n2 -->|"1. (허리의 종을 풀어 준다)"| n3
  n2 -->|"2. (남은 술을 나눠 마시며 밤을 새…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_bruna_2.json:12` · 화자 브루나

> 브루나가 술병 하나와 잔 두 개를 들고 옵니다. 「[smile]장례 끝나고 마시는 거 말고, 그냥 마시는 술. 나 그거 한 번도 안 해 봤어요. 오늘 할래요.[/smile]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 나는 당신한테 건배할게요. 당신이 좋아요. | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 살아 있는 사람들을 위해 건배해요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_bruna_2.json:13` · 화자 브루나

> 브루나가 잔을 채우다가 넘칩니다. 「나는요, 사람 끝을 하도 많이 봐서, 좋은 사람을 보면 관 치수부터 떠올라요. 병이죠. 근데 당신은…」 그가 술 묻은 손을 앞치마에 닦습니다. 「[drop]안 떠올라요.[/drop] 자꾸 내일 아침에 뭐 먹을지만 떠올라. [whisper]나 당신 좋아하나 봐요. 어떡해.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 어떡하긴요. 내일 아침은 달걀로 해요. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | …이미 다른 사람과 아침을 먹고 있어요. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 브루나, 나는 당신의 좋은 친구로 있고 싶어요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_bruna_2.json:14` · 화자 브루나

> 브루나가 웃다가 울고, 울다가 딸꾹질을 합니다. 「[smile]두 개? 두 개씩? 아, 세상에. 나 달걀 진짜 잘 부쳐요.[/smile]」 허리의 종이 흔들립니다. 그는 처음으로 추를 누르지 않습니다. 종소리는 아주 작습니다.

도착 효과: 깃발 켬: [`love_bruna`](../10_World_State_and_Flags/flags_klmn.md#love_bruna) / {"type": "favor", "who": "bruna", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (허리의 종을 풀어 준다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | (남은 술을 나눠 마시며 밤을 새운다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_bruna_2.json:15` · 화자 브루나 · **대화 끝**

> 종은 신발 옆에 나란히 놓입니다. 「[whisper]오늘 하루 끝.[/whisper]」 브루나가 속삭입니다. [fade]그리고 정말로 하루가 끝났습니다.[/fade] 아침에는 달걀이 세 개씩 있습니다.

도착 효과: 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2)

### node held

`data/dialogues/bond_bruna_2.json:16` · 화자 브루나 · **대화 끝**

> 두 사람은 양조장 이야기를 합니다. 통을 몇 개 둘지, 간판을 무슨 색으로 할지. 브루나는 의자를 하나 더 그려 넣습니다. 「[smile]당신 자리. 카운터 안쪽이요.[/smile]」

도착 효과: 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2)

### node no

`data/dialogues/bond_bruna_2.json:17` · 화자 브루나 · **대화 끝**

> 「…네. 네, 그럼요.」 브루나가 넘친 술을 닦고 또 닦습니다. 「[smile]친구도 달걀은 먹잖아요. 그쵸? 내일 두 개 부칠게요.[/smile]」

도착 효과: 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2) / {"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"}

### node taken

`data/dialogues/bond_bruna_2.json:18` · 화자 브루나 · **대화 끝**

> 「알죠, 알죠.」 브루나가 잔을 비우고 숨을 크게 내쉽니다. 「[smile]아, 시원하다. 묻어 두면 냄새나거든요, 이런 건. 묻는 게 직업인데 내 건 안 묻을래요.[/smile]」

도착 효과: 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2) / {"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"}

### node pal

`data/dialogues/bond_bruna_2.json:19` · 화자 브루나 · **대화 끝**

> 「살아 있는 사람들을 위하여!」 브루나가 너무 크게 외쳐서 누군가 모포 속에서 투덜댑니다. 「[grin]들었죠? 살아 있네.[/grin]」

도착 효과: 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2) / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「어떡하긴요. 내일 아침은 달걀로 해요.」 → yes「(허리의 종을 풀어 준다)」 | 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2) |
| [held](#node-held) | heart「어떡하긴요. 내일 아침은 달걀로 해요.」 → yes「(남은 술을 나눠 마시며 밤을 새운다)」 | 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2) |
| [no](#node-no) | heart「브루나, 나는 당신의 좋은 친구로 있고 싶어요.」 | 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2)<br>{"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"} |
| [taken](#node-taken) | heart「…이미 다른 사람과 아침을 먹고 있어요.」 | 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2)<br>{"type": "favor", "who": "bruna", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 1}"} |
| [pal](#node-pal) | greet「살아 있는 사람들을 위해 건배해요.」 | 깃발 켬: [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2)<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_bruna`](../10_World_State_and_Flags/flags_klmn.md#love_bruna) | 에필로그 `love_bruna` — 에필로그 묶음 love_bruna |
| [`bond_bruna_2`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_2) | 대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 긴 휴식 장면 조건<br>대화 [bond_bruna_3](../04_Dialogue_Database/bond_bruna_3.md) — 캠프 대화 조건 |
