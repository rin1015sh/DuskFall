# bond_torvan_2 — 토르방

| 항목 | 내용 |
|---|---|
| 화자 | 토르방 / Torvan |
| 인물 | [토르방 하르크](../03_NPC_Database/torvan.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_torvan_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `torvan` · 우선순위 8 | [favor: torvan_40] 그리고 `bond_torvan_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_torvan_2`) | `data/dialogues/bond_torvan_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `torvan` · 우선순위 60 | [favor: torvan_40] 그리고 `bond_torvan_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_torvan_2`) | `data/dialogues/bond_torvan_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_torvan` | [heart](#node-heart) | `data/dialogues/bond_torvan_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_torvan_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_torvan "| n1
  n0["greet<br/>토르방이 당신의 갑옷을 무릎에 올려놓고 …"]
  n1["heart<br/>토르방이 끈을 묶던 손을 멈춥니다. 「말…"]
  n2["yes<br/>토르방이 당신의 손을 잡습니다. 굳은살 …<br/>⚑love_torvan"]
  n3(["dark<br/>토르방이 보초를 남에게 맡깁니다. 당신은…<br/>⚑bond_torvan_2"])
  class n3 fin
  n4(["held<br/>두 사람은 문도 없는 들판에 나란히 앉아…<br/>⚑bond_torvan_2"])
  class n4 fin
  n5(["no<br/>「그래.」 토르방은 갑옷을 당신에게 건넵…<br/>⚑bond_torvan_2"])
  class n5 fin
  n6(["taken<br/>「안다. 눈은 있다.」 토르방이 끈의 매…<br/>⚑bond_torvan_2"])
  class n6 fin
  n7(["pal<br/>「나도 처음이다.」 토르방이 매듭을 한 …<br/>⚑bond_torvan_2"])
  class n7 fin
  n0 -->|"1. (그의 손 위에 손을 얹는다)"| n1
  n0 -->|"2. 고마워요. 이런 걸 해 준 사람은…"| n7
  n1 -->|"1. 나도 당신 쪽을 보고 자요."| n2
  n1 -->|"🔒2. 곁에 이미 누가 있어요. 알고 있…"| n6
  n1 -->|"3. 당신은 소중한 사람이에요. 하지만…"| n5
  n2 -->|"1. (보초를 바꿔 달라고 한다)"| n3
  n2 -->|"2. (손만 잡고 나란히 앉는다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_torvan_2.json:12` · 화자 토르방

> 토르방이 당신의 갑옷을 무릎에 올려놓고 끈을 갈고 있습니다. 낡은 끈은 벌써 불 속에 있군요. 「해졌더라. 싸움 중에 끊어지면 죽는다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그의 손 위에 손을 얹는다) | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 고마워요. 이런 걸 해 준 사람은 처음이에요. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_torvan_2.json:13` · 화자 토르방

> 토르방이 끈을 묶던 손을 멈춥니다. 「말은 잘 못한다. 열다섯 해를 문 쪽으로 누워 잤다. 돌아누운 적이 없다.」 그가 새 끈을 한 번 당겨 봅니다. 「그런데 요 며칠은, [slow]네 쪽으로 돌아눕는다.[/slow] …그 말이다.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나도 당신 쪽을 보고 자요. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 곁에 이미 누가 있어요. 알고 있죠? | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 당신은 소중한 사람이에요. 하지만 벗으로 있고 싶어요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_torvan_2.json:14` · 화자 토르방

> 토르방이 당신의 손을 잡습니다. 굳은살 때문에 나무껍질 같은 손입니다. 「[tremble]떨지 마라.[/tremble]」 잠깐 뒤에 그가 고쳐 말합니다. 「[smile]…아니군. 내 손이다. 떠는 건.[/smile]」

도착 효과: 깃발 켬: [`love_torvan`](../10_World_State_and_Flags/flags_klmn.md#love_torvan) / {"type": "favor", "who": "torvan", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (보초를 바꿔 달라고 한다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(alt, black, fight, king, leave, seat, side, side_fight, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | (손만 잡고 나란히 앉는다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_torvan_2.json:15` · 화자 토르방 · **대화 끝**

> 토르방이 보초를 남에게 맡깁니다. 당신은 그런 모습을 처음 봅니다. 두 사람은 모포 하나로 불빛을 가립니다. [fade]그가 끈을 두 번 확인하지 않은 밤이었습니다.[/fade]

도착 효과: 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2)

### node held

`data/dialogues/bond_torvan_2.json:16` · 화자 토르방 · **대화 끝**

> 두 사람은 문도 없는 들판에 나란히 앉아 있습니다. 토르방은 밤새 손을 놓지 않습니다. 새벽에 보니 그는 앉은 채로 잠들었고, 얼굴은 당신 쪽을 향해 있습니다.

도착 효과: 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2)

### node no

`data/dialogues/bond_torvan_2.json:17` · 화자 토르방 · **대화 끝**

> 「그래.」 토르방은 갑옷을 당신에게 건넵니다. 「끈은 갈아 놨다. 그건 그거고 이건 이거다.」 그 뒤로도 당신의 그릇에는 뚜껑이 덮여 있습니다.

도착 효과: 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2) / {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"}

### node taken

`data/dialogues/bond_torvan_2.json:18` · 화자 토르방 · **대화 끝**

> 「안다. 눈은 있다.」 토르방이 끈의 매듭을 마저 조입니다. 「그래도 말은 해 두려고 했다. 닫아 놓고 사는 건 그만하려고. …됐다. 입어 봐라.」

도착 효과: 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2) / {"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"}

### node pal

`data/dialogues/bond_torvan_2.json:19` · 화자 토르방 · **대화 끝**

> 「나도 처음이다.」 토르방이 매듭을 한 번 더 당겨 봅니다. 「남의 끈을 묶어 준 거. 늘 묶으라고 소리만 질렀지.」 그가 어깨를 툭 칩니다. 꽤 아픕니다.

도착 효과: 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2) / {"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「나도 당신 쪽을 보고 자요.」 → yes「(보초를 바꿔 달라고 한다)」 | 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2) |
| [held](#node-held) | heart「나도 당신 쪽을 보고 자요.」 → yes「(손만 잡고 나란히 앉는다)」 | 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2) |
| [no](#node-no) | heart「당신은 소중한 사람이에요. 하지만 벗으로 있고 …」 | 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2)<br>{"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"} |
| [taken](#node-taken) | heart「곁에 이미 누가 있어요. 알고 있죠?」 | 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2)<br>{"type": "favor", "who": "torvan", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 1}"} |
| [pal](#node-pal) | greet「고마워요. 이런 걸 해 준 사람은 처음이에요.」 | 깃발 켬: [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2)<br>{"type": "favor", "who": "torvan", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"torvan\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_torvan`](../10_World_State_and_Flags/flags_klmn.md#love_torvan) | 에필로그 `love_torvan` — 에필로그 묶음 love_torvan |
| [`bond_torvan_2`](../10_World_State_and_Flags/flags_abc.md#bond_torvan_2) | 대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 긴 휴식 장면 조건<br>대화 [bond_torvan_3](../04_Dialogue_Database/bond_torvan_3.md) — 캠프 대화 조건 |
