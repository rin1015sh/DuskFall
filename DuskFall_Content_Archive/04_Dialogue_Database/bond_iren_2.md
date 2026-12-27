# bond_iren_2 — 이렌

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 / Iren |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **부분 구현** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/8 방문 |
| 원본 | `data/dialogues/bond_iren_2.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 2 — 고백. 마음을 비친 적이 없어도 여기서 말할 수 있다. 밤은 어둠으로 넘긴다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `iren` · 우선순위 8 | [favor: iren_20] 그리고 `bond_iren_1` 그리고 `iren_recruited` 그리고 꺼짐(`bond_iren_2`) | `data/dialogues/bond_iren_2.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `iren` · 우선순위 60 | [favor: iren_20] 그리고 `bond_iren_1` 그리고 `iren_recruited` 그리고 꺼짐(`bond_iren_2`) | `data/dialogues/bond_iren_2.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `spark_iren` | [heart](#node-heart) | `data/dialogues/bond_iren_2.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_iren_2.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" spark_iren "| n1
  n0["greet<br/>이렌이 해가 걸린 하늘을 보고 있습니다.…"]
  n1["heart<br/>이렌이 천천히 숨을 쉽니다. 말 사이를 …"]
  n2["yes<br/>이렌이 두 손으로 당신의 얼굴을 감쌉니다…<br/>⚑love_iren"]
  n3(["dark<br/>이렌은 흰 천을 접어 멀리 둡니다. 그날…<br/>⚑bond_iren_2"])
  class n3 fin
  n4(["held<br/>사백을 넘기면서부터 두 사람은 숫자를 자…<br/>⚑bond_iren_2"])
  class n4 fin
  n5(["no<br/>「손이면 충분해요.」 이렌이 정말로 손을…<br/>⚑bond_iren_2"])
  class n5 fin
  n6(["taken<br/>「…네. 잘됐어요. 정말로요.」 이렌의 …<br/>⚑bond_iren_2"])
  class n6 fin
  n7(["pal<br/>「그 말, 요양원에 써 붙여야겠어요.」 …<br/>⚑bond_iren_2"])
  class n7 fin
  n0 -->|"1. 지금은요? 나를 보면요?"| n1
  n0 -->|"2. 고맙고 미안한 게 살아 있는 거죠…"| n7
  n1 -->|"1. 욕심내요. 나도 낼 테니까."| n2
  n1 -->|"🔒2. 내 욕심은 이미 다른 사람한테 가…"| n6
  n1 -->|"3. 당신의 손은 잡을게요. 하지만 벗…"| n5
  n2 -->|"1. (그의 숨소리를 들으며 곁에 눕는…"| n3
  n2 -->|"2. (밤새 그의 숨을 같이 센다)"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_iren_2.json:12` · 화자 이렌

> 이렌이 해가 걸린 하늘을 보고 있습니다. 「[whisper]저 해가 저를 살려요.[/whisper] 그래서 해를 보면 고맙고, 미안하고, 그래요. 사람을 보고 그런 적은 별로 없었는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 지금은요? 나를 보면요? | — | → [heart](#node-heart) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 고맙고 미안한 게 살아 있는 거죠, 뭐. | — | → [pal](#node-pal) | 구현 완료 — 엔진 실행 | `12` |

### node heart

`data/dialogues/bond_iren_2.json:13` · 화자 이렌

> 이렌이 천천히 숨을 쉽니다. 말 사이를 고르느라 쉬는 숨입니다. 「저는 칠십 년을 살았어요. 그중 십 년은 멈춰서 살았고요. 남은 게 얼마인지도 몰라요. 그런 사람이 이런 말을 하면 안 되는데… [tremble]당신이 좋아요. 욕심이 날 만큼.[/tremble]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 욕심내요. 나도 낼 테니까. | — | → [yes](#node-yes) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `13` |
| 2 | 내 욕심은 이미 다른 사람한테 가 있어요. | [love: any] | → [taken](#node-taken) | 확인 필요 — 엔진 실행 | `13` |
| 3 | 당신의 손은 잡을게요. 하지만 벗으로요. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `13` |

### node yes

`data/dialogues/bond_iren_2.json:14` · 화자 이렌

> 이렌이 두 손으로 당신의 얼굴을 감쌉니다. 죽어 가는 사람의 손만 잡던 손입니다. 「[smile]…따뜻하네요. [slow]식지 않는 손은 오랜만이에요.[/slow][/smile]」

도착 효과: 깃발 켬: [`love_iren`](../10_World_State_and_Flags/flags_klmn.md#love_iren) / {"type": "favor", "who": "iren", "add": 6, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 6}"}

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (그의 숨소리를 들으며 곁에 눕는다) | — | → [dark](#node-dark) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `14` |
| 2 | (밤새 그의 숨을 같이 센다) | — | → [held](#node-held) | 구현 완료 — 엔진 실행 | `14` |

### node dark

`data/dialogues/bond_iren_2.json:15` · 화자 이렌 · **대화 끝**

> 이렌은 흰 천을 접어 멀리 둡니다. [fade]그날 밤 그의 숨은 여러 번 멎었지만, 병 때문이었던 적은 한 번도 없었습니다.[/fade] 해는 밤새 떠 있었습니다. 아무도 보지 않았습니다.

도착 효과: 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2)

### node held

`data/dialogues/bond_iren_2.json:16` · 화자 이렌 · **대화 끝**

> 사백을 넘기면서부터 두 사람은 숫자를 자꾸 틀립니다. 틀릴 때마다 이렌이 웃고, 웃으면 처음부터 다시 셉니다. 「[smile]이러다 끝까지 못 세겠어요.[/smile]」 그것이 좋다는 얼굴입니다.

도착 효과: 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2)

### node no

`data/dialogues/bond_iren_2.json:17` · 화자 이렌 · **대화 끝**

> 「손이면 충분해요.」 이렌이 정말로 손을 내밉니다. 「[sad]…아주 조금만 아쉬워할게요. 그것도 살아 있는 거니까.[/sad]」

도착 효과: 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2) / {"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"}

### node taken

`data/dialogues/bond_iren_2.json:18` · 화자 이렌 · **대화 끝**

> 「…네. 잘됐어요. 정말로요.」 이렌의 숨은 고릅니다. 「말하고 나니 가볍네요. [slow]안고 가려고 했거든요.[/slow] 끝까지.」

도착 효과: 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2) / {"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"}

### node pal

`data/dialogues/bond_iren_2.json:19` · 화자 이렌 · **대화 끝**

> 「[smile]그 말, 요양원에 써 붙여야겠어요.[/smile]」 이렌이 숨을 깊이 들이쉽니다. 「거기 사람들은 고맙다고만 해요. 미안할 일을 못 하니까.」

도착 효과: 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2) / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [dark](#node-dark) | heart「욕심내요. 나도 낼 테니까.」 → yes「(그의 숨소리를 들으며 곁에 눕는다)」 | 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2) |
| [held](#node-held) | heart「욕심내요. 나도 낼 테니까.」 → yes「(밤새 그의 숨을 같이 센다)」 | 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2) |
| [no](#node-no) | heart「당신의 손은 잡을게요. 하지만 벗으로요.」 | 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2)<br>{"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"} |
| [taken](#node-taken) | heart「내 욕심은 이미 다른 사람한테 가 있어요.」 | 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2)<br>{"type": "favor", "who": "iren", "add": 1, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 1}"} |
| [pal](#node-pal) | greet「고맙고 미안한 게 살아 있는 거죠, 뭐.」 | 깃발 켬: [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2)<br>{"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`love_iren`](../10_World_State_and_Flags/flags_klmn.md#love_iren) | 에필로그 `love_iren` — 에필로그 묶음 love_iren |
| [`bond_iren_2`](../10_World_State_and_Flags/flags_abc.md#bond_iren_2) | 대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 긴 휴식 장면 조건<br>대화 [bond_iren_3](../04_Dialogue_Database/bond_iren_3.md) — 캠프 대화 조건 |
