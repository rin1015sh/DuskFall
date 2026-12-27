# bond_bruna_3 — 브루나

| 항목 | 내용 |
|---|---|
| 화자 | 브루나 / Bruna |
| 인물 | [브루나 오스케](../03_NPC_Database/bruna.md) |
| 상태 | **구현 완료** |
| 맵 | 맵과 무관 |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 4(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 2/6 방문 |
| 원본 | `data/dialogues/bond_bruna_3.json` |
| 기획 메모(원본 note_ko) | 동료와의 밤 3 — 고비. 그 사람의 이야기가 갈린 뒤. 연인이면 true_/ended_, 아니면 벗으로. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 긴 휴식 · 필요한 인물 `bruna` · 우선순위 8 | `bond_bruna_2` 그리고 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced`) 그리고 꺼짐(`bond_bruna_3`) | `data/dialogues/bond_bruna_3.json:5` |
| 캠프·동행 중 동료에게 말 걸기 · 필요한 인물 `bruna` · 우선순위 60 | `bond_bruna_2` 그리고 (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced`) 그리고 꺼짐(`bond_bruna_3`) | `data/dialogues/bond_bruna_3.json:6` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | [love: bruna] | [love](#node-love) | `data/dialogues/bond_bruna_3.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/bond_bruna_3.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" love: bruna "| n3
  n0["greet<br/>브루나가 빈 하늘을 보고 있습니다. 「이…"]
  n1(["pal<br/>「와, 대답하는 신은 처음이네.」 브루나…<br/>⚑bond_bruna_3"])
  class n1 fin
  n2(["off<br/>별은 없습니다. 브루나가 작게 콧노래를 …<br/>⚑bond_bruna_3"])
  class n2 fin
  n3["love<br/>브루나가 손을 불빛에 뒤집어 봅니다. 「…"]
  n4(["good<br/>브루나가 이름의 책을 꺼내 맨 뒷장을 펼…<br/>⚑bond_bruna_3<br/>⚑true_bruna"])
  class n4 fin
  n5(["over<br/>「…네.」 브루나가 종의 추를 엄지로 누…<br/>⚑bond_bruna_3<br/>⚑ended_bruna"])
  class n5 fin
  n0 -->|"1. 나한테요. 대답도 해 줄게요."| n1
  n0 -->|"2. (곁에서 같이 하늘을 본다)"| n2
  n3 -->|"1. 끝은 당신이 잘하니까 맡길게요. …"| n4
  n3 -->|"2. 그 약속은 못 하겠어요. 우리 여…"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/bond_bruna_3.json:12` · 화자 브루나

> 브루나가 빈 하늘을 보고 있습니다. 「이십 년을 누가 듣고 있다고 생각하고 살았어요. 근데 이제 아니까요. 그 자리에 아무도 없거나, [sad]아니면 내가 있거나.[/sad] 그럼 난 누구한테 투덜대죠?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 나한테요. 대답도 해 줄게요. | — | → [pal](#node-pal) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, seat, x_rite) · 엔진 실행 | `12` |
| 2 | (곁에서 같이 하늘을 본다) | — | → [off](#node-off) | 구현 완료 — 엔진 실행 | `12` |

### node pal

`data/dialogues/bond_bruna_3.json:13` · 화자 브루나 · **대화 끝**

> 「[smile]와, 대답하는 신은 처음이네.[/smile]」 브루나는 그 자리에서 신발이 아프다, 죽이 묽다, 비가 온다고 투덜댑니다. 비는 오지 않습니다. 당신은 하나하나 대답해 줍니다.

도착 효과: 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3) / {"type": "favor", "who": "bruna", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 4}"}

### node off

`data/dialogues/bond_bruna_3.json:14` · 화자 브루나 · **대화 끝**

> 별은 없습니다. 브루나가 작게 콧노래를 부릅니다. 장례 때 부르는 노래인데 어쩐지 자장가 같습니다.

도착 효과: 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3)

### node love

`data/dialogues/bond_bruna_3.json:15` · 화자 브루나

> 브루나가 손을 불빛에 뒤집어 봅니다. 「나는 끝을 맡은 사람이에요. 그건 신이 있든 없든 안 바뀌더라고. 언젠가 당신 이름도 내가 읽을지 몰라요.」 그가 당신을 봅니다. 「[tremble]그 생각만 하면 도망가고 싶어. 근데 도망가면 아침을 못 먹잖아.[/tremble] 나랑 있어 줄 거예요? 끝까지?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 끝은 당신이 잘하니까 맡길게요. 그 전까지는 나한테 맡겨요. | — | → [good](#node-good) | 구현 완료 — 엔진 실행 | `15` |
| 2 | 그 약속은 못 하겠어요. 우리 여기까지 해요. | — | → [over](#node-over) | 구현 완료 — 엔진 실행 | `15` |

### node good

`data/dialogues/bond_bruna_3.json:16` · 화자 브루나 · **대화 끝**

> 브루나가 이름의 책을 꺼내 맨 뒷장을 펼칩니다. 빈 줄 둘을 자로 대고 긋습니다. 「[smile]당신 거, 내 거. 붙여 놨어요. 아주 [b]한참[/b] 뒤에 쓸 거예요.[/smile]」 그러고는 책을 깔고 앉습니다.

도착 효과: 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3) / 깃발 켬: [`true_bruna`](../10_World_State_and_Flags/flags_stuv.md#true_bruna) / {"type": "favor", "who": "bruna", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 8}"}

### node over

`data/dialogues/bond_bruna_3.json:17` · 화자 브루나 · **대화 끝**

> 「…네.」 브루나가 종의 추를 엄지로 누릅니다. 「[sad]제가요, 작별 인사는 잘하거든요. 직업이니까. 근데 산 사람한테 하는 건… 이게 처음이네.[/sad] 고마웠어요.」

도착 효과: 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3) / 깃발 켬: [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna) / {"type": "favor", "who": "bruna", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -10}"}

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [pal](#node-pal) | greet「나한테요. 대답도 해 줄게요.」 | 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3)<br>{"type": "favor", "who": "bruna", "add": 4, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 4}"} |
| [off](#node-off) | greet「(곁에서 같이 하늘을 본다)」 | 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3) |
| [good](#node-good) | love「끝은 당신이 잘하니까 맡길게요. 그 전까지는 나…」 | 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3)<br>깃발 켬: [`true_bruna`](../10_World_State_and_Flags/flags_stuv.md#true_bruna)<br>{"type": "favor", "who": "bruna", "add": 8, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 8}"} |
| [over](#node-over) | love「그 약속은 못 하겠어요. 우리 여기까지 해요.」 | 깃발 켬: [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3)<br>깃발 켬: [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna)<br>{"type": "favor", "who": "bruna", "add": -10, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": -10}"} |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bond_bruna_3`](../10_World_State_and_Flags/flags_abc.md#bond_bruna_3) | 이 대화 안에서만 쓰임 |
| [`true_bruna`](../10_World_State_and_Flags/flags_stuv.md#true_bruna) | 에필로그 `love_bruna` — 에필로그 묶음 love_bruna |
| [`ended_bruna`](../10_World_State_and_Flags/flags_def.md#ended_bruna) | 에필로그 `love_bruna` — 에필로그 묶음 love_bruna(꺼져 있어야 함) |
