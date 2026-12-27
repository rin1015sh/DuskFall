# bond_sayra_2 — 사이라

| 항목 | 내용 |
|---|---|
| 화자 | 사이라 / Sayra |
| 인물 | [사이라 벨](../03_NPC_Database/sayra.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_sayra_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `sayra` · 우선순위 8 | [favor: sayra_30] 그리고 `bond_sayra_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_sayra_2`) | `data/dialogues/bond_sayra_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `sayra` · 우선순위 60 | [favor: sayra_30] 그리고 `bond_sayra_1` 그리고 (`act1_refugees_saved` 또는 `act1_refugees_given` 또는 `act1_odric_blackmailed` 또는 `act2_started`) 그리고 꺼짐(`bond_sayra_2`) | `data/dialogues/bond_sayra_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_sayra` | [heart](#node-heart) | `data/dialogues/bond_sayra_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_sayra_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_sayra "| n1
  n0["greet<br/>사이라가 활을 당신에게 내밉니다. 「잡아…"]
  n1["heart<br/>사이라가 입을 열었다가 닫습니다. 활을 …"]
  n2["yes<br/>사이라의 손이 주먹을 쥐려다가 멈춥니다.…<br/>⚑love_sayra"]
  n3(["dark<br/>사이라가 열다섯 해 만에 보초를 거릅니다…<br/>⚑bond_sayra_2"])
  class n3 fin
  n4(["held<br/>한 손으로는 활을 쏠 수 없습니다. 둘 …<br/>⚑bond_sayra_2"])
  class n4 fin
  n5(["no<br/>「…그래. 옆이면 됐어.」 사이라가 장갑…<br/>⚑bond_sayra_2"])
  class n5 fin
  n6(["taken<br/>「응. 봤어. 밤에 다 보인다니까, 여기…<br/>⚑bond_sayra_2"])
  class n6 fin
  n7(["pal<br/>「어깨 내려. 숨은 반만 쉬고. 그다음엔…<br/>⚑bond_sayra_2"])
  class n7 fin
  n0 -->|"1. 활 말고, 당신을 잡아도 돼요?"| n1
  n0 -->|"2. (자세를 가르쳐 달라고 한다)"| n7
  n1 -->|"1. (활을 내려놓고 맨손을 잡는다)"| n2
  n1 -->|"🔒2. 다른 사람의 손을 이미 잡고 있어…"| n6
  n1 -->|"3. 옆에는 있을게요. 하지만 그런 뜻…"| n5
  n2 -->|"1. 오늘 보초는 남한테 맡겨요."| n3
  n2 -->|"2. (손을 잡은 채 같이 보초를 선다…"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_sayra_2.json:12` · 화자 사이라

> 사이라가 활을 당신에게 내밉니다. 「잡아 봐. 남한테 준 적 없어. 단장님한테도.」 시위에 손때가 까맣게 배어 있습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 활 말고, 당신을 잡아도 돼요? | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | (자세를 가르쳐 달라고 한다) | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_sayra_2.json:13` · 화자 사이라

> 사이라가 입을 열었다가 닫습니다. 활을 닦으려고 손을 뻗었는데, 활은 당신이 들고 있습니다. 「…나는, 손을 놓은 적이 있어. 언제 얘기인지는… 말할게. 언젠가.」 그가 장갑을 벗습니다. 「[tremble]근데 너는, 놓기 싫어. 그게… 무서울 만큼. 그래.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (활을 내려놓고 맨손을 잡는다) | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `13` |
| 2 | 다른 사람의 손을 이미 잡고 있어요. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 옆에는 있을게요. 하지만 그런 뜻으로는 아니에요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_sayra_2.json:14` · 화자 사이라

> 사이라의 손이 주먹을 쥐려다가 멈춥니다. 하나씩, 손가락이 펴집니다. 「[whisper]…폈다.[/whisper]」 자기 손을 보면서 하는 말입니다. 「[smile]야. 이거 봐. 폈어.[/smile]」

도착 효과: 깃발 켬: [`love_sayra`](../10_World_State_and_Flags/flags_klmn.md#love_sayra) / {"type": "favor", "who": "sayra", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 오늘 보초는 남한테 맡겨요. | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(alt, king, min, seat, side, talk, x_rite, x_walk) · 엔진 실행 | `14` |
| 2 | (손을 잡은 채 같이 보초를 선다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_sayra_2.json:15` · 화자 사이라 · **대화 끝**

> 사이라가 열다섯 해 만에 보초를 거릅니다. [fade]활은 손 닿지 않는 데 있었습니다.[/fade] 아침에 일어나 보니 그는 아직 자고 있습니다. 손을 펴고서.

도착 효과: 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2)

### node held

`data/dialogues/bond_sayra_2.json:16` · 화자 사이라 · **대화 끝**

> 한 손으로는 활을 쏠 수 없습니다. 둘 다 그것을 알고, 둘 다 말하지 않습니다. 다행히 그날 밤에는 아무도 오지 않습니다.

도착 효과: 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2)

### node no

`data/dialogues/bond_sayra_2.json:17` · 화자 사이라 · **대화 끝**

> 「…그래. 옆이면 됐어.」 사이라가 장갑을 다시 낍니다. 한 번에 제대로 낍니다. 「[sad]말하니까 좀 낫다. 진짜로.[/sad]」

도착 효과: 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2) / {"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"}

### node taken

`data/dialogues/bond_sayra_2.json:18` · 화자 사이라 · **대화 끝**

> 「응. 봤어. 밤에 다 보인다니까, 여기서.」 사이라가 활을 돌려받습니다. 「그 손… 놓지 마. 놓으면, 내가 쏜다. [smile]농담이야. 반은.[/smile]」

도착 효과: 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2) / {"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"}

### node pal

`data/dialogues/bond_sayra_2.json:19` · 화자 사이라 · **대화 끝**

> 「어깨 내려. 숨은 반만 쉬고. 그다음엔… 놓으면 돼.」 화살은 과녁에서 한참 벗어나 솥을 맞힙니다. 토르방이든 누구든 고함을 지르기 전에, 사이라가 [smile]소리 내어 웃습니다.[/smile]

도착 효과: 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2) / {"type": "favor", "who": "sayra", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「(활을 내려놓고 맨손을 잡는다)」 → yes「오늘 보초는 남한테 맡겨요.」 | 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2) |
| [held](#node-held) | heart「(활을 내려놓고 맨손을 잡는다)」 → yes「(손을 잡은 채 같이 보초를 선다)」 | 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2) |
| [no](#node-no) | heart「옆에는 있을게요. 하지만 그런 뜻으로는 아니에요…」 | 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2)<br>{"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"} |
| [taken](#node-taken) | heart「다른 사람의 손을 이미 잡고 있어요.」 | 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2)<br>{"type": "favor", "who": "sayra", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 1}"} |
| [pal](#node-pal) | greet「(자세를 가르쳐 달라고 한다)」 | 깃발 켬: [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2)<br>{"type": "favor", "who": "sayra", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"sayra\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_sayra`](../10_World_State_and_Flags/flags_klmn.md#love_sayra) | 에필로그 `love_sayra` — 에필로그 묶음 love_sayra |
| [`bond_sayra_2`](../10_World_State_and_Flags/flags_abc.md#bond_sayra_2) | 대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 긴 휴식 장면 조건<br>대화 [bond_sayra_3](../04_Dialogue_Database/bond_sayra_3.md) — 캠프 대화 조건 |
