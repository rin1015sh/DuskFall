# bond_leonic_2 — 레오닉

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 / Leonic |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_leonic_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `leonic` · 우선순위 8 | [favor: leonic_20] 그리고 `bond_leonic_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_leonic_2`) | `data/dialogues/bond_leonic_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `leonic` · 우선순위 60 | [favor: leonic_20] 그리고 `bond_leonic_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_leonic_2`) | `data/dialogues/bond_leonic_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_leonic` | [heart](#node-heart) | `data/dialogues/bond_leonic_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_leonic_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_leonic "| n1
  n0["greet<br/>레오닉이 모자를 벗어 무릎에 놓고 있습니…"]
  n1["heart<br/>레오닉이 자리에서 벌떡 일어났다가 갈 곳…"]
  n2["yes<br/>레오닉이 모자를 찾아 더듬다가, 손에 잡…<br/>⚑love_leonic"]
  n3(["dark<br/>「예의상…」 레오닉이 습관처럼 입을 열었…<br/>⚑bond_leonic_2"])
  class n3 fin
  n4(["held<br/>레오닉은 처음에 뿔이 닿을까 봐 목에 힘…<br/>⚑bond_leonic_2"])
  class n4 fin
  n5(["no<br/>「예. 분명한 답을 주셔서 감사합니다. …<br/>⚑bond_leonic_2"])
  class n5 fin
  n6(["taken<br/>「알고 있습니다. 약속을 지키는 분이라서…<br/>⚑bond_leonic_2"])
  class n6 fin
  n7(["pal<br/>「저 같다…」 레오닉이 그 말을 조심스럽…<br/>⚑bond_leonic_2"])
  class n7 fin
  n0 -->|"1. 예뻐요. 두 쪽 다. 당신이요."| n1
  n0 -->|"2. 모자 없는 쪽이 훨씬 당신 같아요…"| n7
  n1 -->|"1. 값은 안 받을게요. 나도 그러니까…"| n2
  n1 -->|"🔒2. 내게는 이미 약속한 사람이 있어요…"| n6
  n1 -->|"3. 영광이에요. 그래도 벗으로 대답할…"| n5
  n2 -->|"1. (그의 손을 잡고 불가를 떠난다)"| n3
  n2 -->|"2. (그의 머리를 어깨에 기대게 한다…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_leonic_2.json:12` · 화자 레오닉

> 레오닉이 모자를 벗어 무릎에 놓고 있습니다. 뿔 하나가 다른 쪽보다 조금 짧습니다. 「어릴 때 난간에서 떨어졌습니다. 아버지께서 보기 흉하다 하셔서 그 뒤로 모자를 썼지요. …당신께는 보여 드려도 될 것 같았습니다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 예뻐요. 두 쪽 다. 당신이요. | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 모자 없는 쪽이 훨씬 당신 같아요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_leonic_2.json:13` · 화자 레오닉

> 레오닉이 자리에서 벌떡 일어났다가 갈 곳이 없어 도로 앉습니다. 「저는 칭찬을 받으면 값을 치르는 집에서 자랐습니다. 그러니 이것은 빚을 갚으려는 말이 아니라… 예의상도 아니고… [shout]빌어먹을.[/shout]」 그가 숨을 들이쉽니다. 「[tremble]사모합니다. 오래되었습니다.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 값은 안 받을게요. 나도 그러니까. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `13` |
| 2 | 내게는 이미 약속한 사람이 있어요. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 영광이에요. 그래도 벗으로 대답할게요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_leonic_2.json:14` · 화자 레오닉

> 레오닉이 모자를 찾아 더듬다가, 손에 잡힌 모자를 멀리 던져 버립니다. 「[surprise]…던졌습니다.[/surprise]」 스스로도 놀란 얼굴입니다. 「[smile]주우러 가지 않아도 됩니까?[/smile]」

도착 효과: 깃발 켬: [`love_leonic`](../10_World_State_and_Flags/flags_klmn.md#love_leonic) / {"type": "favor", "who": "leonic", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그의 손을 잡고 불가를 떠난다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(alt, x_rite) · 엔진 실행 | `14` |
| 2 | (그의 머리를 어깨에 기대게 한다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_leonic_2.json:15` · 화자 레오닉 · **대화 끝**

> 「[whisper]예의상…[/whisper]」 레오닉이 습관처럼 입을 열었다가 웃어 버립니다. 「[whisper]아니군요. 전혀요.[/whisper]」 [fade]모자는 아침까지 풀밭에 있었습니다.[/fade] 이슬에 젖어서 며칠은 쓰지 못합니다.

도착 효과: 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2)

### node held

`data/dialogues/bond_leonic_2.json:16` · 화자 레오닉 · **대화 끝**

> 레오닉은 처음에 뿔이 닿을까 봐 목에 힘을 주고 있습니다. 한참 뒤에야 무게가 내려옵니다. 생각보다 가볍고, 따뜻합니다.

도착 효과: 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2)

### node no

`data/dialogues/bond_leonic_2.json:17` · 화자 레오닉 · **대화 끝**

> 「예. 분명한 답을 주셔서 감사합니다. 저희 집에서는 아무도 그래 주지 않았습니다.」 그가 허리를 굽혀 인사합니다. 모자는 쓰지 않습니다. 「[sad]벗 앞에서는, 벗고 있어도 되겠지요.[/sad]」

도착 효과: 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2) / {"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"}

### node taken

`data/dialogues/bond_leonic_2.json:18` · 화자 레오닉 · **대화 끝**

> 「알고 있습니다. 약속을 지키는 분이라서 사모했으니, 지키셔야 맞습니다.」 레오닉이 모자를 무릎 위에서 한 바퀴 돌립니다. 「[smile]다만 뿔은, 보여 드리길 잘했습니다.[/smile]」

도착 효과: 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2) / {"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"}

### node pal

`data/dialogues/bond_leonic_2.json:19` · 화자 레오닉 · **대화 끝**

> 「저 같다…」 레오닉이 그 말을 조심스럽게 되풀이합니다. 「[smile]칭찬으로 들어도 됩니까? 들었습니다. 이미.[/smile]」

도착 효과: 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2) / {"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「값은 안 받을게요. 나도 그러니까.」 → yes「(그의 손을 잡고 불가를 떠난다)」 | 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2) |
| [held](#node-held) | heart「값은 안 받을게요. 나도 그러니까.」 → yes「(그의 머리를 어깨에 기대게 한다)」 | 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2) |
| [no](#node-no) | heart「영광이에요. 그래도 벗으로 대답할게요.」 | 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2)<br>{"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"} |
| [taken](#node-taken) | heart「내게는 이미 약속한 사람이 있어요.」 | 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2)<br>{"type": "favor", "who": "leonic", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 1}"} |
| [pal](#node-pal) | greet「모자 없는 쪽이 훨씬 당신 같아요.」 | 깃발 켬: [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2)<br>{"type": "favor", "who": "leonic", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"leonic\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_leonic`](../10_World_State_and_Flags/flags_klmn.md#love_leonic) | 에필로그 `love_leonic` — 에필로그 묶음 love_leonic |
| [`bond_leonic_2`](../10_World_State_and_Flags/flags_abc.md#bond_leonic_2) | 대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 긴 휴식 장면 조건<br>대화 [bond_leonic_3](../04_Dialogue_Database/bond_leonic_3.md) — 캠프 대화 조건 |
